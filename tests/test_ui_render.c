/* Original-vs-C UI rendering oracle.  Executes original UI drawing routines
   under Unicorn with low-level graphics primitives intercepted and replayed
   against the reconstructed framebuffer, then compares pixels byte-for-byte
   with src/ui.c. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "orig_vm.h"
#include "../src/game.h"
#include "../src/ui.c"

#ifndef NM_ORIGINAL_EXE
#define NM_ORIGINAL_EXE "re/work/NM_UNP.EXE"
#endif

static int g_checks, g_failures;
static const char *g_case = "init";

static int t_joy_present;
static int t_joy_x, t_joy_y;
static int t_joy_buttons[4];
static int g_orig_joy_present;
static int g_orig_joy_x = 512, g_orig_joy_y = 512;
int nm_joy_present(void) { return t_joy_present; }
void nm_joy_axes(int *x, int *y) { if (x) *x = t_joy_x; if (y) *y = t_joy_y; }
int nm_joy_button(int b) { return (b >= 0 && b < 4) ? t_joy_buttons[b] : 0; }
int nm_mouse_take_click(int *x, int *y) { if (x) *x = 0; if (y) *y = 0; return 0; }

static void check_i32(const char *what, int got, int want)
{
    g_checks++;
    if (got != want) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] %s: got %d, expected %d\n",
                g_case, what, got, want);
    }
}

static uint8_t g_ref_fb[SCREEN_W * SCREEN_H];
static uint8_t g_ref_pal[768];

typedef struct {
    int curx, cury;
    int fg, bg, bgi;
    int font; /* 8 or 5 */
    int transparent; /* original style bit 0x20: transparent text */
    int fill_style, fill_color;
    int clear_count;
} RefCtx;

static RefCtx g_ref;

/* --- low-level primitive hooks executing into the shared gfx framebuffer --- */
static void hook_gotoxy(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    g_ref.curx = orig_vm_stack16(vm, 2);
    g_ref.cury = orig_vm_stack16(vm, 3);
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_getmaxx(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    orig_vm_set_ax_dx(vm, 319, 0);
}
static void hook_getmaxy(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    orig_vm_set_ax_dx(vm, 199, 0);
}
static void hook_lineheight(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    orig_vm_set_ax_dx(vm, 9, 0);
}
static void hook_fontheight(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    orig_vm_set_ax_dx(vm, 8, 0);
}
static void hook_textwidth(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    uint16_t off = orig_vm_stack16(vm, 2);
    uint16_t seg = orig_vm_stack16(vm, 3);
    char buf[512];
    int n = 0;
    uint32_t p = (uint32_t)seg * 16u + off;
    for (; n < (int)sizeof(buf) - 1; n++) {
        uint8_t c = orig_vm_read8(vm, p + (uint32_t)n);
        if (!c) break;
        buf[n] = (char)c;
    }
    buf[n] = 0;
    int w = 0;
    if (g_ref.font == 5) {
        for (int i = 0; i < n; i++) {
            unsigned char c = (unsigned char)buf[i];
            w += nm_font5_width[c];
        }
    } else {
        for (int i = 0; i < n; i++)
            if (buf[i] != '\n' && buf[i] != '\r') w += 8;
    }
    orig_vm_set_ax_dx(vm, (uint16_t)w, 0);
}
static void hook_setfont(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    uint16_t h = orig_vm_stack16(vm, 2);
    g_ref.font = (h == 2) ? 5 : 8;
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_settextcolor(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    g_ref.bg = orig_vm_stack16(vm, 2) & 0xff;
    g_ref.fg = orig_vm_stack16(vm, 3) & 0xff;
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_setstyle(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    int style = orig_vm_stack16(vm, 2);
    /* 0x1dd1a tests style bit 0x20: set means transparent background,
       clear means opaque background using the current bg colour. */
    g_ref.transparent = (style & 0x20) != 0;
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_setcolor(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    g_ref.bgi = orig_vm_stack16(vm, 2) & 0xff;
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void ref_draw_text_with_bg(int x, int y, const char *buf,
                                  uint8_t fg, int font)
{
    int cx = x, cy = y;
    for (const unsigned char *p = (const unsigned char *)buf; *p; p++) {
        if (*p == '\n') { cy += 8; cx = x; continue; }
        if (*p == '\r') continue;
        int w = (font == 5) ? nm_font5_width[*p] : 8;
        if (!g_ref.transparent)
            gfx_fill_rect(cx, cy, cx + w - 1, cy + 7,
                          (uint8_t)g_ref.bg);
        gfx_draw_char(cx, cy, *p, fg, font);
        cx += w;
    }
}
static void hook_drawtext(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    uint16_t off = orig_vm_stack16(vm, 2);
    uint16_t seg = orig_vm_stack16(vm, 3);
    char buf[1024];
    int n = 0;
    uint32_t p = (uint32_t)seg * 16u + off;
    for (; n < (int)sizeof(buf) - 1; n++) {
        uint8_t c = orig_vm_read8(vm, p + (uint32_t)n);
        if (!c) break;
        buf[n] = (char)c;
    }
    buf[n] = 0;
    if (getenv("NM_HOOK_DEBUG"))
        fprintf(stderr, "TEXT x=%d y=%d fg=%d font=%d [%s]\n",
                g_ref.curx, g_ref.cury, g_ref.fg, g_ref.font, buf);
    int penx = g_ref.curx;
    ref_draw_text_with_bg(penx, g_ref.cury, buf, (uint8_t)g_ref.fg,
                          g_ref.font == 5 ? 5 : 8);
    /* Original outtext advances the graphics cursor past the text. */
    if (g_ref.font == 5) {
        for (int i = 0; i < n; i++) {
            unsigned char c = (unsigned char)buf[i];
            penx += nm_font5_width[c];
        }
    } else {
        penx += n * 8;
    }
    g_ref.curx = penx;
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_clear(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    if (g_ref.clear_count++ == 0) gfx_clear(0);
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_fill_black(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    int x1 = (int16_t)orig_vm_stack16(vm, 2);
    int y1 = (int16_t)orig_vm_stack16(vm, 3);
    int x2 = (int16_t)orig_vm_stack16(vm, 4);
    int y2 = (int16_t)orig_vm_stack16(vm, 5);
    gfx_fill_rect(x1, y1, x2, y2, 0);
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_rect(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    int x1 = (int16_t)orig_vm_stack16(vm, 2);
    int y1 = (int16_t)orig_vm_stack16(vm, 3);
    int x2 = (int16_t)orig_vm_stack16(vm, 4);
    int y2 = (int16_t)orig_vm_stack16(vm, 5);
    gfx_rect(x1, y1, x2, y2, (uint8_t)g_ref.bgi);
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_line(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    int x1 = (int16_t)orig_vm_stack16(vm, 2);
    int y1 = (int16_t)orig_vm_stack16(vm, 3);
    int x2 = (int16_t)orig_vm_stack16(vm, 4);
    int y2 = (int16_t)orig_vm_stack16(vm, 5);
    int dx = abs(x2 - x1), sx = x1 < x2 ? 1 : -1;
    int dy = -abs(y2 - y1), sy = y1 < y2 ? 1 : -1;
    int err = dx + dy;
    for (;;) {
        gfx_putpixel(x1, y1, (uint8_t)g_ref.bgi);
        if (x1 == x2 && y1 == y2) break;
        int e2 = 2 * err;
        if (e2 >= dy) { err += dy; x1 += sx; }
        if (e2 <= dx) { err += dx; y1 += sy; }
    }
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_pcx(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    int id = (int)orig_vm_stack16(vm, 2);
    if (getenv("NM_HOOK_DEBUG")) fprintf(stderr, "PCX id=%x sp=%x raw=%x,%x,%x,%x\n", id, orig_vm_get_sp(vm), orig_vm_stack16(vm,0),orig_vm_stack16(vm,1),orig_vm_stack16(vm,2),orig_vm_stack16(vm,3));
    gfx_draw_pcx_full(id);
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_noop(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_ret_neg1(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    orig_vm_set_ax_dx(vm, 0xffff, 0xffff);
}
static void hook_joy_present(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    orig_vm_set_ax_dx(vm, (uint16_t)(g_orig_joy_present ? 1 : 0), 0);
}
static void hook_joy_axis(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    int axis = orig_vm_stack16(vm, 2);
    orig_vm_set_ax_dx(vm, (uint16_t)(axis ? g_orig_joy_y : g_orig_joy_x), 0);
}
static void hook_joy_button(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    int b = orig_vm_stack16(vm, 2);
    int v = (b >= 0 && b < 4) ? t_joy_buttons[b] : 0;
    orig_vm_set_ax_dx(vm, (uint16_t)(v ? 0x10 : 0), 0);
}
static void hook_hof_load(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    int mode = (int16_t)orig_vm_stack16(vm, 2);
    if (mode < 0 || mode >= 6) mode = 0;
    orig_vm_ds_write(vm, 0x5cbe, g_cfg + 0x160 + mode * 0x132, 0x132);
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_help_resource(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    static const int hdr_size = 6;
    static const int page_size = 0x2c0;
    uint8_t buf[6 + 11 * 0x2c0];
    memset(buf, 0, sizeof(buf));
    buf[0] = 2; buf[1] = 0;
    buf[2] = hdr_size & 0xff; buf[3] = hdr_size >> 8;
    int off6 = hdr_size + 6 * page_size;
    buf[4] = (uint8_t)(off6 & 0xff);
    buf[5] = (uint8_t)(off6 >> 8);
    for (int p = 0; p < 11; p++) {
        uint8_t *dst = buf + hdr_size + p * page_size;
        memcpy(dst, nm_help_pages[p], 17 * 40);
        memcpy(dst + 680, nm_help_meta[p], 24);
    }
    orig_vm_write(vm, 0x80000, buf, sizeof(buf));
    orig_vm_set_ax_dx(vm, 0x0000, 0x8000);
}
static void hook_info_sprite(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    int entity = (int16_t)orig_vm_stack16(vm, 2);
    int y = (int16_t)orig_vm_stack16(vm, 3);
    int x = (int16_t)orig_vm_stack16(vm, 4);
    int sheet = 0x3ee + entity;
    const NmBtmp *bt = nm_get_btmp(sheet);
    if (bt && 15 < bt->count) {
        const NmBtmpEntry *e = &bt->entries[15];
        const NmPcx *p = nm_get_pcx((int)e->id);
        if (p) {
            /* 0x11f26: source entry +4/+6 are Y/X; draw rect is
               (x+4,y+1)-(x+44,y+29), clipping to the board rect. */
            int sx = e->b, sy = e->a;
            int left = x + 4, top = y + 1, right = x + 44, bottom = y + 29;
            if (left <= 0x14) {
                sx += 0x14 - left + 1;
                left = 0x15;
            }
            if (top < 0x1a) {
                sy += 0x1a - top + 1;
                top = 0x1b;
            }
            if (right > 0x134) right = 0x135;
            if (bottom > 0xb0) bottom = 0xb1;
            if (left < right && top < bottom)
                gfx_blit_pcx_region(p, sx, sy, left, top,
                                    right - left + 1, bottom - top + 1);
        }
    }
    orig_vm_set_ax_dx(vm, 0, 0);
}
static int g_capture_requested;
static int g_captured;
static int g_waitkey_skip_first;
static int g_cursor_script_enter;
static const char *g_cursor_script;
static int g_cursor_script_pos;
static const char *g_key_script;
static int g_key_script_pos;
static uint8_t g_cap_fb[SCREEN_W * SCREEN_H];
static uint8_t g_cap_pal[768];
static void hook_waitkey(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    if (g_waitkey_skip_first > 0) {
        g_waitkey_skip_first--;
        orig_vm_set_ax_dx(vm, 0x20, 0);
        return;
    }
    if (g_capture_requested && !g_captured) {
        memcpy(g_cap_fb, g_fb, sizeof(g_fb));
        memcpy(g_cap_pal, g_pal, sizeof(g_pal));
        g_captured = 1;
    }
    /* Return ESC so one-shot screen routines terminate after drawing. */
    orig_vm_set_ax_dx(vm, 0x1b, 0);
}

static void hook_key_event(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    if (g_key_script && g_key_script[g_key_script_pos]) {
        unsigned char c = (unsigned char)g_key_script[g_key_script_pos++];
        orig_vm_set_ax_dx(vm, c, 0);
        return;
    }
    if (getenv("NM_HOOK_DEBUG")) fprintf(stderr, "KEYEVENT capture=%d cap=%d\n", g_capture_requested, g_captured);
    if (g_capture_requested && !g_captured) {
        memcpy(g_cap_fb, g_fb, sizeof(g_fb));
        memcpy(g_cap_pal, g_pal, sizeof(g_pal));
        g_captured = 1;
    }
    /* Return ESC (the widget maps this through 0xb5f:0x3bb and exits). */
    orig_vm_set_ax_dx(vm, 0x1b, 0);
}
static void hook_clear_nop(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    /* Test pre-clears the framebuffer; ignore start/end clears. */
    orig_vm_set_ax_dx(vm, 0, 0);
}

/* Reference generic Yes/No dialog used by hooked 0x1218:0xdef callers.
   The original generic widget draws the two labels at table coords
   {y_yes,x_yes,y_no,x_no} with the selected one inverse-video. */
static void ref_yesno(OrigVm *vm, uint16_t ptr_off, uint16_t ptr_seg,
                      int selected, int ret_key)
{
    uint32_t p = (uint32_t)ptr_seg * 16u + ptr_off;
    int y1 = (int16_t)orig_vm_read16(vm, p);
    int x1 = (int16_t)orig_vm_read16(vm, p + 2);
    int y2 = (int16_t)orig_vm_read16(vm, p + 4);
    int x2 = (int16_t)orig_vm_read16(vm, p + 6);
    const char *yes = " Yes ", *no = " No ";
    int w1 = (int)strlen(yes) * 8, w2 = (int)strlen(no) * 8;
    if (selected == 1) {
        gfx_fill_rect(x1 - 2, y1 - 1, x1 + w1 + 2, y1 + 8, 3);
        gfx_draw_text(x1, y1, yes, 0, 8);
    } else {
        gfx_draw_text(x1, y1, yes, 3, 8);
    }
    if (selected == 2) {
        gfx_fill_rect(x2 - 2, y2 - 1, x2 + w2 + 2, y2 + 8, 3);
        gfx_draw_text(x2, y2, no, 0, 8);
    } else {
        gfx_draw_text(x2, y2, no, 3, 8);
    }
    orig_vm_set_ax_dx(vm, (uint16_t)ret_key, 0);
}
static void hook_yesno(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    uint16_t off = orig_vm_stack16(vm, 2);
    uint16_t seg = orig_vm_stack16(vm, 3);
    int selected = orig_vm_stack16(vm, 4);
    ref_yesno(vm, off, seg, selected, 'N');
    if (g_capture_requested && !g_captured) {
        memcpy(g_cap_fb, g_fb, sizeof(g_fb));
        memcpy(g_cap_pal, g_pal, sizeof(g_pal));
        g_captured = 1;
    }
}

static void hook_setfillstyle(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    g_ref.fill_style = (int16_t)orig_vm_stack16(vm, 2);
    g_ref.fill_color = (int16_t)orig_vm_stack16(vm, 3) & 0xff;
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_save_error_size(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    /* No screen save/restore needed in the render oracle. */
    orig_vm_set_ax_dx(vm, 0xffff, 0);
}
static void hook_ptr_zero6(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    uint16_t off = orig_vm_stack16(vm, 2);
    uint16_t seg = orig_vm_stack16(vm, 3);
    uint8_t z[6] = {0};
    orig_vm_write(vm, (uint32_t)seg * 16u + off, z, sizeof(z));
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_ptr_zero4(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    uint16_t off = orig_vm_stack16(vm, 2);
    uint16_t seg = orig_vm_stack16(vm, 3);
    uint8_t z[4] = {0};
    orig_vm_write(vm, (uint32_t)seg * 16u + off, z, sizeof(z));
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_getfont_zero(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_bar3d(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    int x1 = (int16_t)orig_vm_stack16(vm, 2);
    int y1 = (int16_t)orig_vm_stack16(vm, 3);
    int x2 = (int16_t)orig_vm_stack16(vm, 4);
    int y2 = (int16_t)orig_vm_stack16(vm, 5);
    if (getenv("NM_HOOK_DEBUG"))
        fprintf(stderr, "BAR3D (%d,%d)-(%d,%d) fill=%d/%d color=%d\n",
                x1, y1, x2, y2, g_ref.fill_style, g_ref.fill_color, g_ref.bgi);
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    if (y1 > y2) { int t = y1; y1 = y2; y2 = t; }
    if (g_ref.fill_style == 1)
        gfx_fill_rect(x1, y1, x2, y2, (uint8_t)g_ref.fill_color);
    gfx_rect(x1, y1, x2, y2, (uint8_t)g_ref.bgi);
    orig_vm_set_ax_dx(vm, 0, 0);
}
static void hook_save_error_wait(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    if (g_capture_requested && !g_captured) {
        memcpy(g_cap_fb, g_fb, sizeof(g_fb));
        memcpy(g_cap_pal, g_pal, sizeof(g_pal));
        g_captured = 1;
    }
    orig_vm_set_ax_dx(vm, 0x20, 0);
}

static void patch_original_retf(OrigVm *vm, uint32_t addr)
{
    /* Only 0x1cff:8 (font) and 0x1d79:0xc/e3 clean their stack arguments. */
    uint16_t imm = 0;
    if (addr == 0x1cff8u || addr == 0x1d873u) imm = 2;
    else if (addr == 0x1d79cu || addr == 0x1d7e6u) imm = 4;
    else if (addr == 0x1f41eu) imm = 8;
    if (imm) {
        uint8_t b[3] = { 0xca, (uint8_t)(imm & 0xff),
                         (uint8_t)(imm >> 8) };
        orig_vm_write(vm, addr, b, 3);
    } else {
        uint8_t cb = 0xcb;
        orig_vm_write(vm, addr, &cb, 1);
    }
}

/* 0xa7e:0xb04 inverts a screen rectangle through the VGA driver.  The
   original widget calls it to highlight the selected list row.  Replay that
   operation directly on the reconstructed framebuffer. */
static void hook_highlight_rect(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    int x = (int16_t)orig_vm_stack16(vm, 2);
    int y = (int16_t)orig_vm_stack16(vm, 3);
    int hspan = (int16_t)orig_vm_stack16(vm, 5);
    int vspan = (int16_t)orig_vm_stack16(vm, 4);
    if (getenv("NM_HOOK_DEBUG"))
        fprintf(stderr, "HILITE x=%d y=%d hspan=%d vspan=%d\n",
                x, y, hspan, vspan);
    int x2 = x + hspan, y2 = y + vspan;
    if (x < 0) x = 0;
    if (y < 0) y = 0;
    if (x2 > 319) x2 = 319;
    if (y2 > 199) y2 = 199;
    for (int yy = y; yy <= y2; yy++)
        for (int xx = x; xx <= x2; xx++) {
            uint8_t *p = &g_fb[yy * SCREEN_W + xx];
            *p = (uint8_t)(*p ^ 3);
        }
    orig_vm_set_ax_dx(vm, 0, 0);
}

static void hook_font_draw(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    int c1 = (int16_t)orig_vm_stack16(vm, 2);
    int c2 = (int16_t)orig_vm_stack16(vm, 3);
    uint16_t off = orig_vm_stack16(vm, 4);
    uint16_t seg = orig_vm_stack16(vm, 5);
    char buf[512];
    int n = 0;
    uint32_t p = (uint32_t)seg * 16u + off;
    for (; n < (int)sizeof(buf) - 1; n++) {
        uint8_t c = orig_vm_read8(vm, p + (uint32_t)n);
        if (!c) break;
        buf[n] = (char)c;
    }
    buf[n] = 0;
    if (getenv("NM_HOOK_DEBUG"))
        fprintf(stderr, "FONTDRAW c1=%d c2=%d font=%d [%s]\n",
                c1, c2, g_ref.font, buf);
    /* 0x1f3d:0x4e gets [bp+6] = y+fontheight (draws top at y) and
       [bp+8] = x. */
    ref_draw_text_with_bg(c2, c1 - 8, buf, (uint8_t)g_ref.fg,
                          g_ref.font == 5 ? 5 : 8);
    orig_vm_set_ax_dx(vm, 0, 0);
}

static void hook_cursor(OrigVm *vm, void *u, uint32_t a)
{
    (void)u; (void)a;
    if (g_cursor_script_enter > 0) {
        g_cursor_script_enter--;
        orig_vm_set_ax_dx(vm, 0x0d, 0);
        return;
    }
    if (g_cursor_script && g_cursor_script[g_cursor_script_pos]) {
        unsigned char c = (unsigned char)g_cursor_script[g_cursor_script_pos++];
        orig_vm_set_ax_dx(vm, c, 0);
        return;
    }
    int x = (int16_t)orig_vm_stack16(vm, 2);
    int y = (int16_t)orig_vm_stack16(vm, 3);
    int w = (int16_t)orig_vm_stack16(vm, 4);
    int h = (int16_t)orig_vm_stack16(vm, 5);
    if (getenv("NM_HOOK_DEBUG"))
        fprintf(stderr, "CURSOR x=%d y=%d w=%d h=%d\n", x, y, w, h);
    for (int yy = y; yy <= y + h; yy++)
        for (int xx = x; xx <= x + w; xx++)
            if ((unsigned)xx < SCREEN_W && (unsigned)yy < SCREEN_H)
                g_fb[yy * SCREEN_W + xx] ^= 3;
    if (g_capture_requested && !g_captured) {
        memcpy(g_cap_fb, g_fb, sizeof(g_fb));
        memcpy(g_cap_pal, g_pal, sizeof(g_pal));
        g_captured = 1;
    }
    /* ESC so the input editor exits after its initial render. */
    orig_vm_set_ax_dx(vm, 0x1b, 0);
}

static void hook_trace(OrigVm *vm, void *u, uint32_t a)
{
    (void)vm; (void)u;
    if (getenv("NM_TRACE")) fprintf(stderr, "TRACE %x\n", a);
}

static OrigVm *open_render_vm(void)
{
    OrigVm *vm = orig_vm_open(NM_ORIGINAL_EXE);
    if (!vm) { fprintf(stderr, "cannot open original exe\n"); exit(2); }
    /* Runtime globals expected by original UI code: VGA flag and fonts. */
    orig_vm_ds_write8(vm, 0x61be, 1);
    orig_vm_ds_write16(vm, 0x5aac, 1);
    orig_vm_ds_write16(vm, 0x5ab0, 2);
    orig_vm_add_hook(vm, 0x3685, 0x3685, hook_gotoxy, NULL);
    orig_vm_add_hook(vm, 0x36e0, 0x36e0, hook_getmaxx, NULL);
    orig_vm_add_hook(vm, 0x36ef, 0x36ef, hook_getmaxy, NULL);
    orig_vm_add_hook(vm, 0xaf30, 0xaf30, hook_lineheight, NULL);
    orig_vm_add_hook(vm, 0xa7eb, 0xa7eb, hook_fontheight, NULL);
    orig_vm_add_hook(vm, 0xb404, 0xb404, hook_textwidth, NULL);
    orig_vm_add_hook(vm, 0x1cff8, 0x1cff8, hook_setfont, NULL);
    orig_vm_add_hook(vm, 0x1d79c, 0x1d79c, hook_settextcolor, NULL);
    orig_vm_add_hook(vm, 0x1d873, 0x1d873, hook_setstyle, NULL);
    orig_vm_add_hook(vm, 0x43c1, 0x43c1, hook_setcolor, NULL);
    orig_vm_add_hook(vm, 0x1398f, 0x1398f, hook_drawtext, NULL);
    orig_vm_add_hook(vm, 0xa809, 0xa809, hook_clear_nop, NULL);
    orig_vm_add_hook(vm, 0xa82b, 0xa82b, hook_fill_black, NULL);
    orig_vm_add_hook(vm, 0xa89e, 0xa89e, hook_rect, NULL);
    orig_vm_add_hook(vm, 0x4234, 0x4234, hook_line, NULL);
    orig_vm_add_hook(vm, 0x12e80, 0x12e80, hook_pcx, NULL);
    orig_vm_add_hook(vm, 0xb416, 0xb416, hook_ret_neg1, NULL);
    orig_vm_add_hook(vm, 0xb060, 0xb060, hook_noop, NULL);
    orig_vm_add_hook(vm, 0xb389, 0xb389, hook_waitkey, NULL);
    orig_vm_add_hook(vm, 0x12f6f, 0x12f6f, hook_yesno, NULL);
    /* scheduler/sound/wipe boundaries */
    orig_vm_add_hook(vm, 0x10d2b, 0x10d2b, hook_noop, NULL);
    orig_vm_add_hook(vm, 0x10d20, 0x10d20, hook_noop, NULL);
    orig_vm_add_hook(vm, 0x12b1f, 0x12b1f, hook_noop, NULL);
    orig_vm_add_hook(vm, 0x1220d, 0x1220d, hook_noop, NULL);
    orig_vm_add_hook(vm, 0x166cf, 0x166cf, hook_noop, NULL);
    orig_vm_add_hook(vm, 0x167fb, 0x167fb, hook_noop, NULL);
    orig_vm_add_hook(vm, 0x16c2d, 0x16c2d, hook_noop, NULL);
    orig_vm_add_hook(vm, 0xb125, 0xb125, hook_key_event, NULL);
    orig_vm_add_hook(vm, 0xb2e4, 0xb2e4, hook_highlight_rect, NULL);
    orig_vm_add_hook(vm, 0xbe9a, 0xbe9a, hook_noop, NULL);
    orig_vm_add_hook(vm, 0x13a6a, 0x13a6a, hook_noop, NULL);
    orig_vm_add_hook(vm, 0x1f41e, 0x1f41e, hook_font_draw, NULL);
    orig_vm_add_hook(vm, 0x13d6e, 0x13d6e, hook_cursor, NULL);
    orig_vm_add_hook(vm, 0x0a2d7, 0x0a2d7, hook_hof_load, NULL);
    orig_vm_add_hook(vm, 0x16019, 0x16019, hook_help_resource, NULL);
    orig_vm_add_hook(vm, 0x1638f, 0x1638f, hook_noop, NULL);
    orig_vm_add_hook(vm, 0x120d2, 0x120d2, hook_info_sprite, NULL);
    orig_vm_add_hook(vm, 0x15d7a, 0x15d7a, hook_noop, NULL);
    orig_vm_add_hook(vm, 0x0a2c0, 0x0a2c0, hook_noop, NULL);
    orig_vm_add_hook(vm, 0x13244, 0x13244, hook_joy_present, NULL);
    orig_vm_add_hook(vm, 0x131f2, 0x131f2, hook_joy_axis, NULL);
    orig_vm_add_hook(vm, 0x131cb, 0x131cb, hook_joy_button, NULL);
    orig_vm_add_hook(vm, 0x3870, 0x3870, hook_setfillstyle, NULL);
    orig_vm_add_hook(vm, 0x3b4a, 0x3b4a, hook_save_error_size, NULL);
    orig_vm_add_hook(vm, 0x379e, 0x379e, hook_ptr_zero6, NULL);
    orig_vm_add_hook(vm, 0x3853, 0x3853, hook_ptr_zero4, NULL);
    orig_vm_add_hook(vm, 0x37bc, 0x37bc, hook_noop, NULL);
    orig_vm_add_hook(vm, 0x1d044, 0x1d044, hook_getfont_zero, NULL);
    orig_vm_add_hook(vm, 0x1d7e6, 0x1d7e6, hook_noop, NULL);
    orig_vm_add_hook(vm, 0x42ba, 0x42ba, hook_bar3d, NULL);
    orig_vm_add_hook(vm, 0x26063, 0x26063, hook_save_error_wait, NULL);
    if (getenv("NM_TRACE")) {
        orig_vm_add_hook(vm, 0xe000, 0xeaff, hook_trace, NULL);
        orig_vm_add_hook(vm, 0xdcc0, 0xddff, hook_trace, NULL);
        orig_vm_add_hook(vm, 0xb2e0, 0xb3ff, hook_trace, NULL);
        orig_vm_add_hook(vm, 0xe00b, 0xe00b, hook_trace, NULL);
        orig_vm_add_hook(vm, 0xe091, 0xe091, hook_trace, NULL);
        orig_vm_add_hook(vm, 0xe06c, 0xe06c, hook_trace, NULL);
        orig_vm_add_hook(vm, 0xe08d, 0xe08d, hook_trace, NULL);
        orig_vm_add_hook(vm, 0x15780, 0x15780, hook_trace, NULL);
        orig_vm_add_hook(vm, 0x157dc, 0x157dc, hook_trace, NULL);
        orig_vm_add_hook(vm, 0x15758, 0x15758, hook_trace, NULL);
        orig_vm_add_hook(vm, 0xe1e7, 0xe1e7, hook_trace, NULL);
        orig_vm_add_hook(vm, 0xe1ee, 0xe1ee, hook_trace, NULL);
        orig_vm_add_hook(vm, 0xe222, 0xe222, hook_trace, NULL);
        orig_vm_add_hook(vm, 0xe22e, 0xe22e, hook_trace, NULL);
        orig_vm_add_hook(vm, 0xe78c, 0xe78c, hook_trace, NULL);
        orig_vm_add_hook(vm, 0x1577b, 0x1577b, hook_trace, NULL);
        orig_vm_add_hook(vm, 0x157dc, 0x157dc, hook_trace, NULL);
    }
    static const uint32_t hooked[] = {
        0x3685, 0x36e0, 0x36ef, 0xaf30, 0xb404, 0x1cff8, 0x1d79c,
        0x1d873, 0x43c1, 0x1398f, 0xa809, 0xa82b, 0xa89e, 0x4234,
        0x12e80, 0xb416, 0xb060, 0xb389, 0x12f6f, 0x10d2b, 0x10d20,
        0x12b1f, 0x1220d, 0x166cf, 0x167fb, 0x16c2d, 0xb125, 0xb2e4,
        0xbe9a, 0x13a6a, 0x13d6e, 0x3870, 0xa7eb, 0x1f41e,
        0x0a2d7, 0x16019, 0x1638f, 0x120d2, 0x15d7a, 0x0a2c0,
        0x13244, 0x131f2, 0x131cb, 0x3b4a, 0x379e, 0x3853, 0x37bc,
        0x1d044, 0x1d7e6, 0x42ba, 0x26063
    };
    for (size_t i = 0; i < sizeof(hooked) / sizeof(hooked[0]); i++)
        patch_original_retf(vm, hooked[i]);
    memset(&g_ref, 0, sizeof(g_ref));
    g_ref.font = 8;
    g_ref.fg = 3; g_ref.bgi = 3;
    g_ref.transparent = 1;
    return vm;
}

/* Mirror the original 0x0bf91 config loader: copy C cfg fields into the
   original DGROUP runtime globals and rebuild the 0x1fea content table via
   0x141e:0x1a2c. */
static void orig_sync_cfg_current(OrigVm *vm)
{
    orig_vm_ds_write(vm, 0x5764, g_cfg + 0x53, 50);
    orig_vm_ds_write(vm, 0x598a, g_cfg + 0x153, 10);
    for (int i = 0; i < 6; i++) {
        orig_vm_ds_write8(vm, 0x5a5a + i, g_cfg[0x28 + i]);
        orig_vm_ds_write8(vm, 0x5a60 + i, g_cfg[0x2e + i]);
    }
    for (int i = 0; i < 5; i++) {
        orig_vm_ds_write16(vm, 0x5a66 + i * 2,
                           (uint16_t)cfg_get_word(0x34 + i * 2));
        orig_vm_ds_write16(vm, 0x5a70 + i * 2,
                           (uint16_t)cfg_get_word(0x3e + i * 2));
    }
    orig_vm_ds_write16(vm, 0x5a7a, (uint16_t)cfg_get_word(0x48));
    for (int i = 0; i < 4; i++) {
        orig_vm_ds_write8(vm, 0x5a7c + i, g_cfg[0x4a + i]);
        orig_vm_ds_write8(vm, 0x5a80 + i, g_cfg[0x4e + i]);
    }
    orig_vm_ds_write16(vm, 0x5aae, (uint16_t)cfg_get_word(0x26));
    orig_vm_ds_write16(vm, 0x5f5e, (uint16_t)cfg_get_word(0x26));
    orig_vm_ds_write16(vm, 0x596e, (uint16_t)cfg_get_word(0x15e));
    orig_vm_ds_write8(vm, 0x5aaa, g_cfg[0x52]);
    if (orig_vm_call(vm, 0x141eu, 0x1a2cu, NULL, 0, NULL, NULL) != 0) {
        fprintf(stderr, "orig_sync_cfg: 0x1a2c failed\n");
        exit(2);
    }
}

static void orig_sync_cfg(OrigVm *vm)
{
    cfg_set_defaults();
    orig_sync_cfg_current(vm);
}

static void save_ref(void)
{
    memcpy(g_ref_fb, g_fb, sizeof(g_fb));
    memcpy(g_ref_pal, g_pal, sizeof(g_pal));
}

static void compare_screen(const char *what)
{
    g_checks++;
    if (memcmp(g_fb, g_ref_fb, sizeof(g_fb)) != 0) {
        int diff = 0, fx = 0, fy = 0, minx = SCREEN_W, maxx = -1, miny = SCREEN_H, maxy = -1;
        for (int i = 0; i < SCREEN_W * SCREEN_H; i++)
            if (g_fb[i] != g_ref_fb[i]) {
                int x = i % SCREEN_W, y = i / SCREEN_W;
                if (!diff) { fx = x; fy = y; }
                if (x < minx) minx = x; if (x > maxx) maxx = x;
                if (y < miny) miny = y; if (y > maxy) maxy = y;
                diff++;
            }
        g_failures++;
        fprintf(stderr, "FAIL [%s] %s pixels differ: %d, first (%d,%d) C=%d ref=%d bbox (%d,%d)-(%d,%d)\n",
                g_case, what, diff, fx, fy, g_fb[fy * SCREEN_W + fx],
                g_ref_fb[fy * SCREEN_W + fx], minx, miny, maxx, maxy);
        if (getenv("NM_DUMP_DIFF")) {
            int y0 = getenv("NM_DUMP_ALL") ? 150 : miny;
            int y1 = getenv("NM_DUMP_ALL") ? 199 : (maxy < miny + 40 ? maxy : miny + 39);
            for (int y = y0; y <= y1; y++) {
                int cd=0, rd=0, fnz=320;
                for (int x=0; x<SCREEN_W; x++) {
                    if (g_fb[y*SCREEN_W+x]) cd++;
                    if (g_ref_fb[y*SCREEN_W+x]) rd++;
                    if (fnz==320 && (g_fb[y*SCREEN_W+x] || g_ref_fb[y*SCREEN_W+x])) fnz=x;
                }
                fprintf(stderr, "row %d nz C=%d ref=%d first=%d\n", y, cd, rd, fnz);
            }
        }
    }
    if (memcmp(g_pal, g_ref_pal, sizeof(g_pal)) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] %s palette differs\n", g_case, what);
    }
}

static void init_ui_palette(void)
{
    const NmPcx *menu = nm_get_pcx(0x1779);
    if (menu) memcpy(g_pal, menu->palette, 768);
}

static void test_save_error_dialog_oracle(void)
{
    g_case = "ui_save_error_dialog_oracle";
    OrigVm *vm = open_render_vm();
    init_ui_palette();
    for (int i = 0; i < SCREEN_W * SCREEN_H; i++)
        g_fb[i] = (uint8_t)(0x20 + (i % 13));
    g_capture_requested = 1;
    g_captured = 0;
    uint16_t args[10] = {
        0x1151, 0x2734, 0x1164, 0x2734, 0x117a, 0x2734,
        0x118d, 0x2734, 0x0370, 0x2734
    };
    if (orig_vm_call(vm, 0x07a9u, 0x0001u, args, 10, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM save error failed\n", g_case);
    }
    g_capture_requested = 0;
    if (!g_captured) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] no capture\n", g_case);
    }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    init_ui_palette();
    for (int i = 0; i < SCREEN_W * SCREEN_H; i++)
        g_fb[i] = (uint8_t)(0x20 + (i % 13));
    draw_save_error_dialog();
    compare_screen("configuration save error dialog");
}

static void test_textbox_oracle(void)
{
    g_case = "ui_textbox_oracle";
    struct TCase {
        int flags, top, fg, bg, color;
        const char *text;
    } cases[] = {
        { 0x140, 0x0fff, 0, 0, 0, "Press a key for Muncher Menu" },
        { 0x48, 0, 3, 0, 3, "Options" },
        { 0x04, 172, 3, 0, 3, "Use Arrows to move, then press Enter.\nEscape: Main Menu\n" },
        { 0xc3, 0, 3, 0, 3, "\n\nDo you really want to quit?\n\n\n" },
        { 0x00, 28, 3, 0, 3, "Line one\nLine two\n\nLine four" },
        { 0x10, 40, 3, 0, 3, "left margin\nsecond" },
        { 0xc0, 12, 3, 0, 3, "centered\nvertically" },
    };
    for (size_t ci = 0; ci < sizeof(cases) / sizeof(cases[0]); ci++) {
        OrigVm *vm = open_render_vm();
        const uint32_t desc_lin = 0x60000, str_lin = 0x60100;
        uint8_t desc[12] = {0};
        desc[0] = cases[ci].flags & 0xff;
        desc[1] = (cases[ci].flags >> 8) & 0xff;
        desc[2] = cases[ci].top & 0xff;
        desc[3] = (cases[ci].top >> 8) & 0xff;
        desc[4] = cases[ci].fg & 0xff;
        desc[6] = cases[ci].bg & 0xff;
        desc[8] = 0x20;
        desc[10] = cases[ci].color & 0xff;
        orig_vm_write(vm, desc_lin, desc, sizeof(desc));
        orig_vm_write(vm, str_lin, cases[ci].text,
                      strlen(cases[ci].text) + 1);
        init_ui_palette();
        gfx_clear(0);
        uint16_t args[4] = {
            (uint16_t)(desc_lin & 0xf), (uint16_t)(desc_lin >> 4),
            (uint16_t)(str_lin & 0xf), (uint16_t)(str_lin >> 4)
        };
        /* Call using arbitrary segment:offset for far data pointers; the
           function itself is entered at original 0xa7e:0x415. */
        if (orig_vm_call(vm, 0x0a7eu, 0x0415u, args, 4, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [ui_textbox_oracle] case %zu VM call failed\n", ci);
            orig_vm_close(vm);
            continue;
        }
        save_ref();
        orig_vm_close(vm);

        init_ui_palette();
        gfx_clear(0);
        draw_text_box(cases[ci].flags, cases[ci].top,
                      (uint8_t)cases[ci].fg, (uint8_t)cases[ci].bg,
                      (uint8_t)cases[ci].color, cases[ci].text);
        char label[64];
        snprintf(label, sizeof(label), "textbox case %zu", ci);
        compare_screen(label);
    }
}

static void test_title_oracle(void)
{
    g_case = "ui_title_oracle";
    OrigVm *vm = open_render_vm();
    init_ui_palette();
    gfx_clear(0);
    uint16_t act_args[1] = { 1 };
    if (orig_vm_call(vm, 0x1218u, 0x06b1u, act_args, 1, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM action1 failed\n", g_case);
    }
    save_ref();
    orig_vm_close(vm);

    cfg_set_defaults();
    ui_init();
    g_state = ST_TITLE;
    g_ui_wipe_mode = 0;
    gfx_transition_cancel();
    init_ui_palette();
    gfx_clear(0);
    draw_title();
    compare_screen("title screen");
}

static void test_erase_all_oracle(void)
{
    g_case = "ui_erase_all_oracle";
    OrigVm *vm = open_render_vm();
    init_ui_palette();
    gfx_clear(0);
    if (orig_vm_call(vm, 0x141eu, 0x0d22u, NULL, 0, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM erase-all failed\n", g_case);
    }
    save_ref();
    orig_vm_close(vm);

    cfg_set_defaults();
    ui_init();
    ui_enter_option_erase();
    g_erase_target = 99;
    g_erase_all_yes = 0;
    init_ui_palette();
    gfx_clear(0);
    draw_option_erase();
    compare_screen("erase-all confirmation");
}

static void test_play_again_oracle(void)
{
    g_case = "ui_play_again_oracle";
    OrigVm *vm = open_render_vm();
    orig_vm_ds_write16(vm, 0x6042, 3); /* Equality mode name */
    init_ui_palette();
    gfx_clear(0);
    if (orig_vm_call(vm, 0x0c5bu, 0x01a9u, NULL, 0, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM play-again failed\n", g_case);
    }
    save_ref();
    orig_vm_close(vm);

    cfg_set_defaults();
    ui_init();
    g_game.selected_mode = 3;
    g_prompt_return = 0; /* original initial selection is Yes (1) */
    init_ui_palette();
    gfx_clear(0);
    draw_play_again();
    compare_screen("play again prompt");
}

static void test_difficulty_oracle(void)
{
    g_case = "ui_difficulty_oracle";
    OrigVm *vm = open_render_vm();
    cfg_set_defaults();
    int d = cfg_get_word(0x26);
    if (d < 0 || d > 10) d = 0;
    orig_vm_ds_write16(vm, 0x5f5e, (uint16_t)d);
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    uint16_t args[1] = { (uint16_t)d };
    if (orig_vm_call(vm, 0x141eu, 0x14a3u, args, 1, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM difficulty failed\n", g_case);
    }
    g_capture_requested = 0;
    if (!g_captured) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] no capture\n", g_case);
    }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    ui_enter_option_difficulty();
    init_ui_palette();
    gfx_clear(0);
    draw_option_difficulty();
    compare_screen("difficulty screen");
}

static void test_prompt_instructions_oracle(void)
{
    g_case = "ui_prompt_instructions_oracle";
    OrigVm *vm = open_render_vm();
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    if (orig_vm_call(vm, 0x1218u, 0x08eau, NULL, 0, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM prompt failed\n", g_case);
    }
    g_capture_requested = 0;
    if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    ui_init();
    g_prompt_return = 1; /* No selected */
    init_ui_palette();
    gfx_clear(0);
    draw_prompt_instructions();
    compare_screen("instructions prompt");
}

static void test_options_oracle(void)
{
    for (int enabled = 0; enabled <= 1; enabled++) {
        g_case = "ui_options_oracle";
        OrigVm *vm = open_render_vm();
        cfg_set_defaults();
        if (enabled) cfg_set_byte(0x52, 1);
        orig_sync_cfg_current(vm);
        init_ui_palette();
        gfx_clear(0);
        g_capture_requested = 1;
        g_captured = 0;
        if (orig_vm_call(vm, 0x0ea2u, 0x03d1u, NULL, 0, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] VM options failed\n", g_case);
        }
        g_capture_requested = 0;
        if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
        memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
        memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
        orig_vm_close(vm);

        cfg_set_defaults();
        if (enabled) cfg_set_byte(0x52, 1);
        ui_init();
        ui_enter_options();
        init_ui_palette();
        gfx_clear(0);
        draw_options();
        compare_screen("options menu");
        cfg_set_defaults();
    }
}

static void test_erase_select_oracle(void)
{
    g_case = "ui_erase_select_oracle";
    OrigVm *vm = open_render_vm();
    for (int i = 0; i < 6; i++) orig_vm_ds_write8(vm, 0x5a5a + i, 1);
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    if (orig_vm_call(vm, 0x141eu, 0x160eu, NULL, 0, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM erase-select failed\n", g_case);
    }
    g_capture_requested = 0;
    if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    ui_init();
    ui_enter_option_erase();
    init_ui_palette();
    gfx_clear(0);
    draw_option_erase();
    compare_screen("erase Hall select");
}

static void test_main_menu_oracle(void)
{
    g_case = "ui_main_menu_oracle";
    OrigVm *vm = open_render_vm();
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    if (orig_vm_call(vm, 0x0d43u, 0x13b3u, NULL, 0, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM main-menu failed\n", g_case);
    }
    g_capture_requested = 0;
    if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    ui_init();
    init_ui_palette();
    gfx_clear(0);
    draw_main_menu();
    compare_screen("main menu");
}

static void test_mode_select_oracle(void)
{
    static const uint8_t masks[3][6] = {
        {1,1,1,1,1,1}, {1,0,1,0,1,0}, {0,1,1,0,0,0}
    };
    static const int inits[3] = { 0, 1, 1 };
    for (int c = 0; c < 3; c++) {
        g_case = "ui_mode_select_oracle";
        OrigVm *vm = open_render_vm();
        for (int i = 0; i < 6; i++) {
            orig_vm_ds_write8(vm, 0x5a5a + i, masks[c][i]);
            cfg_set_byte(0x28 + i, masks[c][i]);
        }
        orig_vm_ds_write16(vm, 0x6042, (uint16_t)inits[c]);
        init_ui_palette();
        gfx_clear(0);
        g_capture_requested = 1;
        g_captured = 0;
        uint16_t args[2] = { (uint16_t)inits[c], 0 };
        if (orig_vm_call(vm, 0x1218u, 0x09edu, args, 2, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] VM mode-select failed\n", g_case);
        }
        g_capture_requested = 0;
        if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
        memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
        memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
        orig_vm_close(vm);

        ui_init();
        ui_enter_mode_select(inits[c]);
        init_ui_palette();
        gfx_clear(0);
        draw_mode_select();
        compare_screen("mode select");
    }
}

static void test_hof_select_oracle(void)
{
    static const uint8_t masks[3][6] = {
        {1,1,1,1,1,1}, {1,0,1,0,1,0}, {0,1,1,0,0,0}
    };
    static const int inits[3] = { 0, 1, 1 };
    for (int c = 0; c < 3; c++) {
        g_case = "ui_hof_select_oracle";
        OrigVm *vm = open_render_vm();
        for (int i = 0; i < 6; i++) {
            orig_vm_ds_write8(vm, 0x5a5a + i, masks[c][i]);
            cfg_set_byte(0x28 + i, masks[c][i]);
        }
        orig_vm_ds_write16(vm, 0x6042, (uint16_t)inits[c]);
        init_ui_palette();
        gfx_clear(0);
        g_capture_requested = 1;
        g_captured = 0;
        uint16_t args[2] = { (uint16_t)inits[c], 1 };
        if (orig_vm_call(vm, 0x1218u, 0x09edu, args, 2, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] VM hof-select failed\n", g_case);
        }
        g_capture_requested = 0;
        if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
        memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
        memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
        orig_vm_close(vm);

        ui_init();
        ui_enter_hof_select();
        init_ui_palette();
        gfx_clear(0);
        draw_hof_select();
        compare_screen("Hall of Fame select");
        cfg_set_defaults();
    }
}

static void test_content_oracle(void)
{
    for (int variant = 0; variant < 2; variant++) {
        g_case = "ui_content_oracle";
        OrigVm *vm = open_render_vm();
        cfg_set_defaults();
        if (variant == 1) {
            for (int i = 0; i < 6; i++) cfg_set_byte(0x28 + i, i == 0);
            cfg_set_byte(0x2e, 1);
            cfg_set_word(0x34, 12);
            cfg_set_word(0x3e, 99);
            cfg_set_word(0x48, 10);
            cfg_set_byte(0x4a, 0); cfg_set_byte(0x4b, 1);
            cfg_set_byte(0x4c, 0); cfg_set_byte(0x4d, 1);
            cfg_set_byte(0x4e, 1); cfg_set_byte(0x4f, 1);
            cfg_set_byte(0x50, 1); cfg_set_byte(0x51, 0);
        }
        orig_sync_cfg_current(vm);
        init_ui_palette();
        gfx_clear(0);
        g_capture_requested = 1;
        g_captured = 0;
        if (orig_vm_call(vm, 0x141eu, 0x06bcu, NULL, 0, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] VM content failed\n", g_case);
        }
        g_capture_requested = 0;
        if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
        memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
        memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
        orig_vm_close(vm);

        ui_init();
        ui_enter_option_content();
        init_ui_palette();
        gfx_clear(0);
        draw_option_content();
        compare_screen("Set Content screen");
        cfg_set_defaults();
    }
}

static void test_content_range_oracle(void)
{
    g_case = "ui_content_range_oracle";
    OrigVm *vm = open_render_vm();
    orig_sync_cfg(vm);
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    uint16_t args[1] = { 0 };
    if (orig_vm_call(vm, 0x141eu, 0x0004u, args, 1, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM range dialog failed\n", g_case);
    }
    g_capture_requested = 0;
    if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    ui_init();
    ui_enter_option_content();
    g_content_row = 0;
    g_content_col = 1;
    g_content_dialog = 1;
    g_content_substage = 0;
    g_content_input[0] = 0;
    g_content_error = 0;
    init_ui_palette();
    gfx_clear(0);
    draw_content_range_dialog();
    compare_screen("content range dialog");
}

static void test_content_maxmult_oracle(void)
{
    g_case = "ui_content_maxmult_oracle";
    OrigVm *vm = open_render_vm();
    orig_sync_cfg(vm);
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    if (orig_vm_call(vm, 0x141eu, 0x1048u, NULL, 0, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM maxmult dialog failed\n", g_case);
    }
    g_capture_requested = 0;
    if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    ui_init();
    ui_enter_option_content();
    g_content_row = 0;
    g_content_dialog = 2;
    g_content_substage = 0;
    g_content_input[0] = 0;
    g_content_error = 0;
    init_ui_palette();
    gfx_clear(0);
    draw_content_maxmult_dialog();
    compare_screen("content maxmult dialog");
}

static void test_content_ops_oracle(void)
{
    g_case = "ui_content_ops_oracle";
    OrigVm *vm = open_render_vm();
    orig_sync_cfg(vm);
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    uint16_t args[1] = { 3 };
    if (orig_vm_call(vm, 0x141eu, 0x03ccu, args, 1, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM ops dialog failed\n", g_case);
    }
    g_capture_requested = 0;
    if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    ui_init();
    ui_enter_option_content();
    g_content_row = 3;
    g_content_dialog = 3;
    g_content_ops_row = 0;
    g_content_error = 0;
    init_ui_palette();
    gfx_clear(0);
    draw_content_ops_dialog();
    compare_screen("content ops dialog");
}

static void test_content_help_oracle(void)
{
    for (int page = 0; page < 2; page++) {
        g_case = page == 0 ? "ui_content_help_oracle" :
                             "ui_content_help2_oracle";
        OrigVm *vm = open_render_vm();
        orig_sync_cfg(vm);
        init_ui_palette();
        gfx_clear(0);
        g_capture_requested = 1;
        g_captured = 0;
        g_waitkey_skip_first = page;
        if (orig_vm_call(vm, 0x141eu, 0x0f01u, NULL, 0, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] VM help dialog failed\n", g_case);
        }
        g_waitkey_skip_first = 0;
        g_capture_requested = 0;
        if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
        memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
        memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
        orig_vm_close(vm);

        cfg_set_defaults();
        ui_init();
        ui_enter_option_content();
        g_content_dialog = 4;
        g_content_substage = page;
        init_ui_palette();
        gfx_clear(0);
        draw_content_help_dialog();
        compare_screen(page == 0 ? "content help page 1" :
                                   "content help page 2");
    }
}

static void test_password_prompt_oracle(void)
{
    g_case = "ui_password_prompt_oracle";
    OrigVm *vm = open_render_vm();
    cfg_set_defaults();
    cfg_set_string(0x153, "secret", 10);
    cfg_set_string(0x53, "My hint", 50);
    orig_sync_cfg_current(vm);
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    if (orig_vm_call(vm, 0x0ea2u, 0x02a4u, NULL, 0, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM password prompt failed\n", g_case);
    }
    g_capture_requested = 0;
    if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    cfg_set_string(0x153, "secret", 10);
    cfg_set_string(0x53, "My hint", 50);
    ui_init();
    ui_enter_option_password_prompt();
    init_ui_palette();
    gfx_clear(0);
    draw_option_password_prompt();
    compare_screen("password prompt");
}

static void test_password_editor_oracle(void)
{
    g_case = "ui_password_editor_oracle";
    OrigVm *vm = open_render_vm();
    cfg_set_defaults();
    cfg_set_string(0x153, "secret", 10);
    cfg_set_string(0x53, "My hint", 50);
    orig_sync_cfg_current(vm);
    /* Options setup 0xec8f copies the hint into DS:0xe2b before opening
       the password editor. */
    orig_vm_ds_write(vm, 0xe2b, g_cfg + 0x53, 50);
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    if (orig_vm_call(vm, 0x0ea2u, 0x0001u, NULL, 0, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM password editor failed\n", g_case);
    }
    g_capture_requested = 0;
    if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    cfg_set_string(0x153, "secret", 10);
    cfg_set_string(0x53, "My hint", 50);
    ui_init();
    ui_enter_option_password();
    init_ui_palette();
    gfx_clear(0);
    draw_option_password();
    compare_screen("password editor");
}

static void test_password_editor_hint_oracle(void)
{
    g_case = "ui_password_editor_hint_oracle";
    OrigVm *vm = open_render_vm();
    cfg_set_defaults();
    cfg_set_string(0x153, "secret", 10);
    cfg_set_string(0x53, "My hint", 50);
    orig_sync_cfg_current(vm);
    orig_vm_ds_write(vm, 0xe2b, g_cfg + 0x53, 50);
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    g_cursor_script = "\r";
    g_cursor_script_pos = 0;
    if (orig_vm_call(vm, 0x0ea2u, 0x0001u, NULL, 0, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM password hint editor failed\n", g_case);
    }
    g_cursor_script = NULL;
    g_cursor_script_pos = 0;
    g_capture_requested = 0;
    if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    cfg_set_string(0x153, "secret", 10);
    cfg_set_string(0x53, "My hint", 50);
    ui_init();
    ui_enter_option_password();
    g_pw_editing_hint = 1;
    init_ui_palette();
    gfx_clear(0);
    draw_option_password();
    compare_screen("password hint editor");
}

static void test_name_entry_typed_oracle(void)
{
    g_case = "ui_name_entry_typed_oracle";
    OrigVm *vm = open_render_vm();
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    g_cursor_script = "Bob";
    g_cursor_script_pos = 0;
    uint16_t args[3] = { 1, 0x0000, 0x6000 };
    if (orig_vm_call(vm, 0x0c5bu, 0x0323u, args, 3, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM typed name entry failed\n", g_case);
    }
    g_cursor_script = NULL;
    g_cursor_script_pos = 0;
    g_capture_requested = 0;
    if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    ui_init();
    g_game.selected_mode = 0;
    g_name_msg_kind = 1;
    strcpy(g_name_input, "Bob");
    g_name_len = 3;
    init_ui_palette();
    gfx_clear(0);
    draw_name_entry();
    compare_screen("Hall of Fame name entry with typed name");
}

static void test_name_entry_oracle(void)
{
    for (int kind = 1; kind <= 3; kind++) {
        g_case = "ui_name_entry_oracle";
        OrigVm *vm = open_render_vm();
        init_ui_palette();
        gfx_clear(0);
        g_capture_requested = 1;
        g_captured = 0;
        uint16_t args[3] = { (uint16_t)kind, 0x0000, 0x6000 };
        if (orig_vm_call(vm, 0x0c5bu, 0x0323u, args, 3, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] VM name entry failed\n", g_case);
        }
        g_capture_requested = 0;
        if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
        memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
        memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
        orig_vm_close(vm);

        cfg_set_defaults();
        ui_init();
        g_game.selected_mode = 0;
        g_name_msg_kind = kind;
        g_name_input[0] = 0;
        g_name_len = 0;
        init_ui_palette();
        gfx_clear(0);
        draw_name_entry();
        compare_screen(kind == 1 ? "Hall of Fame name entry" :
                       kind == 2 ? "Hall of Fame best-score name entry" :
                                   "Hall of Fame perfect name entry");
    }
}

static void test_calibration_oracle(void)
{
    for (int present = 0; present <= 1; present++) {
        for (int step = 0; step < (present ? 6 : 1); step++) {
            g_case = present ? "ui_calibrate_present_oracle" :
                               "ui_calibrate_attach_oracle";
            OrigVm *vm = open_render_vm();
            g_orig_joy_present = present;
            g_orig_joy_x = 512; g_orig_joy_y = 512;
            init_ui_palette();
            gfx_clear(0);
            g_capture_requested = 1;
            g_captured = 0;
            g_waitkey_skip_first = present ? step : 0;
            if (orig_vm_call(vm, 0x1305u, 0x000du, NULL, 0, NULL, NULL) != 0) {
                g_failures++;
                fprintf(stderr, "FAIL [%s] VM calibration failed\n", g_case);
            }
            g_waitkey_skip_first = 0;
            g_capture_requested = 0;
            if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
            memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
            memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
            orig_vm_close(vm);

            cfg_set_defaults();
            t_joy_present = present;
            ui_init();
            ui_enter_option_calibrate();
            g_cal_step = present ? step : -1;
            init_ui_palette();
            gfx_clear(0);
            draw_option_calibrate();
            compare_screen(present ? "calibration prompt" :
                                     "calibration attach prompt");
        }
    }
}

static void test_password_rejected_oracle(void)
{
    g_case = "ui_password_rejected_oracle";
    OrigVm *vm = open_render_vm();
    cfg_set_defaults();
    cfg_set_string(0x153, "secret", 10);
    cfg_set_string(0x53, "My hint", 50);
    orig_sync_cfg_current(vm);
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    g_cursor_script_enter = 1;
    if (orig_vm_call(vm, 0x0ea2u, 0x02a4u, NULL, 0, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM password rejected failed\n", g_case);
    }
    g_cursor_script_enter = 0;
    g_capture_requested = 0;
    if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    cfg_set_string(0x153, "secret", 10);
    cfg_set_string(0x53, "My hint", 50);
    ui_init();
    ui_enter_option_password_prompt();
    g_pw_rejected = 1;
    init_ui_palette();
    gfx_clear(0);
    draw_option_password_prompt();
    compare_screen("password rejected modal");
}

static void fill_hof_entries(HofEntry *e)
{
    static const char *names[10] = {
        "A", "BB", "CCC", "DDDD", "EEEEE",
        "FFFFFF", "GGGGGGG", "HHHHHHHH", "IIIIIIIII", "JJJJJJJJJJ"
    };
    static const uint32_t scores[10] = {
        50, 100, 500, 1000, 5000, 9999, 123456, 999999, 1000000, 1000001
    };
    memset(e, 0, sizeof(HofEntry) * 10);
    for (int i = 0; i < 10; i++) {
        strncpy(e[i].name, names[i], 25);
        e[i].score = scores[i];
    }
}

static void test_hall_oracle(void)
{
    for (int v = 0; v < 5; v++) {
        int mode = (v == 0) ? 2 : 0;
        int count = (v == 0) ? 0 : 10;
        int wait_space = (v == 4) ? 0 : 7;
        int hi = (v == 3) ? 8 : -1;
        g_case = "ui_hall_oracle";
        HofEntry entries[10];
        fill_hof_entries(entries);
        cfg_set_defaults();
        hof_save_mode(mode, entries, count);

        OrigVm *vm = open_render_vm();
        orig_vm_ds_write16(vm, 0x6042, (uint16_t)mode);
        if (hi >= 0) {
            orig_vm_ds_write(vm, 0x5970, entries[hi].name,
                             strlen(entries[hi].name) + 1);
            orig_vm_ds_write16(vm, 0x5864,
                               (uint16_t)(entries[hi].score & 0xffff));
            orig_vm_ds_write16(vm, 0x5866,
                               (uint16_t)(entries[hi].score >> 16));
        } else {
            orig_vm_ds_write8(vm, 0x5970, 0);
            orig_vm_ds_write16(vm, 0x5864, 0);
            orig_vm_ds_write16(vm, 0x5866, 0);
        }
        init_ui_palette();
        gfx_clear(0);
        g_capture_requested = 1;
        g_captured = 0;
        uint16_t args[1] = { (uint16_t)wait_space };
        if (orig_vm_call(vm, 0x1218u, 0x02f8u, args, 1, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] VM hall failed\n", g_case);
        }
        if (g_capture_requested && !g_captured) {
            memcpy(g_cap_fb, g_fb, sizeof(g_fb));
            memcpy(g_cap_pal, g_pal, sizeof(g_pal));
            g_captured = 1;
        }
        g_capture_requested = 0;
        if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
        memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
        memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
        orig_vm_close(vm);

        cfg_set_defaults();
        hof_save_mode(mode, entries, count);
        ui_init();
        ui_enter_hall(mode, wait_space);
        g_hof_highlight = hi;
        g_hof_highlight_mode = (hi >= 0) ? mode : -1;
        init_ui_palette();
        gfx_clear(0);
        draw_hall();
        compare_screen(v == 0 ? "empty Hall of Fame" :
                       v == 3 ? "Hall of Fame highlighted entry" :
                       v == 4 ? "Hall of Fame attract footer" :
                                "Hall of Fame entries");
        cfg_set_defaults();
    }
}

static void test_erase_mode_oracle(void)
{
    for (int v = 0; v < 3; v++) {
        int mode = (v == 0) ? 2 : (v == 1) ? 4 : 0;
        int count = (v == 0) ? 0 : (v == 1) ? 4 : 10;
        g_case = "ui_erase_mode_oracle";
        HofEntry entries[10];
        fill_hof_entries(entries);
        cfg_set_defaults();
        for (int i = 0; i < 6; i++) cfg_set_byte(0x28 + i, 1);
        hof_save_mode(mode, entries, count);

        OrigVm *vm = open_render_vm();
        init_ui_palette();
        gfx_clear(0);
        g_capture_requested = 1;
        g_captured = 0;
        static const char down_script[] = { (char)0xd0, (char)0xd0, 0 };
        if (v == 2) {
            g_key_script = down_script;
            g_key_script_pos = 0;
        }
        uint16_t args[1] = { (uint16_t)mode };
        if (orig_vm_call(vm, 0x0a20u, 0x00f1u, args, 1, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] VM erase mode failed\n", g_case);
        }
        g_key_script = NULL;
        g_key_script_pos = 0;
        g_capture_requested = 0;
        if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
        memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
        memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
        orig_vm_close(vm);

        cfg_set_defaults();
        for (int i = 0; i < 6; i++) cfg_set_byte(0x28 + i, 1);
        hof_save_mode(mode, entries, count);
        ui_init();
        ui_enter_option_erase();
        ui_enter_option_erase_mode(mode);
        if (v == 2) g_erase_entry_sel = 2;
        init_ui_palette();
        gfx_clear(0);
        draw_option_erase_mode();
        compare_screen(v == 0 ? "erase Hall mode empty" :
                       v == 1 ? "erase Hall mode entries" :
                                "erase Hall mode 10 entries selected 2");
        cfg_set_defaults();
    }
}

static void test_info_oracle(void)
{
    static const int pages[] = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
    for (size_t pi = 0; pi < sizeof(pages) / sizeof(pages[0]); pi++) {
        int page = pages[pi];
        g_case = "ui_info_oracle";
        OrigVm *vm = open_render_vm();
        init_ui_palette();
        gfx_clear(0);
        g_capture_requested = 1;
        g_captured = 0;
        int group = page >= 6 ? 1 : 0;
        g_waitkey_skip_first = page >= 6 ? page - 6 : page;
        uint16_t args[1] = { (uint16_t)group };
        if (orig_vm_call(vm, 0x1218u, 0x00bau, args, 1, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] VM info page %d failed\n", g_case, page);
        }
        g_waitkey_skip_first = 0;
        g_capture_requested = 0;
        if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture page %d\n", g_case, page); }
        memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
        memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
        orig_vm_close(vm);

        cfg_set_defaults();
        ui_init();
        ui_enter_info(page, 1, ST_MENU);
        init_ui_palette();
        gfx_clear(0);
        draw_info();
        char label[64];
        snprintf(label, sizeof(label), "information page %d", page);
        compare_screen(label);
    }
}

static void test_content_input_errors_oracle(void)
{
    static const struct {
        const char *label;
        int kind;       /* 1=range, 2=maxmult */
        int substage;
        const char *script;
        const char *input;
        int error;
    } cases[] = {
        { "content maxmult range error", 2, 0, "2\r", "2", 1 },
        { "content range low error", 1, 0, "1\r", "1", 1 },
        { "content range high error", 1, 1, "2\r99\r", "99", 1 },
        { "content range order error", 1, 1, "10\r5\r", "5", 2 },
    };
    for (size_t ci = 0; ci < sizeof(cases) / sizeof(cases[0]); ci++) {
        g_case = "ui_content_input_errors_oracle";
        OrigVm *vm = open_render_vm();
        orig_sync_cfg(vm);
        init_ui_palette();
        gfx_clear(0);
        g_capture_requested = 1;
        g_captured = 0;
        g_cursor_script = cases[ci].script;
        g_cursor_script_pos = 0;
        uint16_t args[1] = { 0 };
        int rc;
        if (cases[ci].kind == 1)
            rc = orig_vm_call(vm, 0x141eu, 0x0004u, args, 1, NULL, NULL);
        else
            rc = orig_vm_call(vm, 0x141eu, 0x1048u, NULL, 0, NULL, NULL);
        g_cursor_script = NULL;
        g_cursor_script_pos = 0;
        if (rc != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] VM %s failed\n", g_case,
                    cases[ci].label);
        }
        g_capture_requested = 0;
        if (!g_captured) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] no capture %s\n", g_case,
                    cases[ci].label);
        }
        memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
        memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
        orig_vm_close(vm);

        cfg_set_defaults();
        ui_init();
        ui_enter_option_content();
        if (cases[ci].kind == 1) {
            g_content_row = 0;
            g_content_col = 1;
            g_content_dialog = 1;
            g_content_substage = cases[ci].substage;
            g_content_range_lo_old = cfg_get_word(0x34);
            g_content_range_hi_old = cfg_get_word(0x3e);
            g_content_range_lo_new = 2;
        } else {
            g_content_row = 0;
            g_content_dialog = 2;
            g_content_substage = cases[ci].substage;
            g_content_old_val = cfg_get_word(0x48);
        }
        strcpy(g_content_input, cases[ci].input);
        g_content_error = cases[ci].error;
        init_ui_palette();
        gfx_clear(0);
        if (cases[ci].kind == 1)
            draw_content_range_dialog();
        else
            draw_content_maxmult_dialog();
        compare_screen(cases[ci].label);
        cfg_set_defaults();
    }
}

static void test_content_ops_error_oracle(void)
{
    g_case = "ui_content_ops_error_oracle";
    OrigVm *vm = open_render_vm();
    cfg_set_defaults();
    for (int k = 0; k < 4; k++) cfg_set_byte(0x4a + k, 0);
    orig_sync_cfg_current(vm);
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    g_key_script = "\r";
    g_key_script_pos = 0;
    uint16_t args[1] = { 3 };
    if (orig_vm_call(vm, 0x141eu, 0x03ccu, args, 1, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM ops error failed\n", g_case);
    }
    g_key_script = NULL;
    g_key_script_pos = 0;
    g_capture_requested = 0;
    if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    for (int k = 0; k < 4; k++) cfg_set_byte(0x4a + k, 0);
    ui_init();
    ui_enter_option_content();
    g_content_row = 3;
    g_content_dialog = 3;
    g_content_ops_row = 0;
    g_content_error = 1;
    init_ui_palette();
    gfx_clear(0);
    draw_content_ops_dialog();
    compare_screen("content ops error modal");
    cfg_set_defaults();
}

static void test_quit_confirm_oracle(void)
{
    g_case = "ui_quit_confirm_oracle";
    OrigVm *vm = open_render_vm();
    init_ui_palette();
    gfx_clear(0);
    g_capture_requested = 1;
    g_captured = 0;
    if (orig_vm_call(vm, 0x0c5bu, 0x0003u, NULL, 0, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] VM quit confirm failed\n", g_case);
    }
    g_capture_requested = 0;
    if (!g_captured) { g_failures++; fprintf(stderr, "FAIL [%s] no capture\n", g_case); }
    memcpy(g_ref_fb, g_cap_fb, sizeof(g_ref_fb));
    memcpy(g_ref_pal, g_cap_pal, sizeof(g_ref_pal));
    orig_vm_close(vm);

    cfg_set_defaults();
    ui_init();
    init_ui_palette();
    gfx_clear(0);
    ui_draw_quit_confirm(2);
    compare_screen("quit confirmation");
}

int main(int argc, char **argv)
{
    (void)argc; (void)argv;
    test_save_error_dialog_oracle();
    test_textbox_oracle();
    test_title_oracle();
    test_erase_all_oracle();
    test_play_again_oracle();
    test_quit_confirm_oracle();
    test_difficulty_oracle();
    test_prompt_instructions_oracle();
    test_options_oracle();
    test_erase_select_oracle();
    test_main_menu_oracle();
    test_mode_select_oracle();
    test_hof_select_oracle();
    test_content_oracle();
    test_content_range_oracle();
    test_content_maxmult_oracle();
    test_content_ops_oracle();
    test_content_help_oracle();
    test_content_input_errors_oracle();
    test_content_ops_error_oracle();
    test_password_prompt_oracle();
    test_password_rejected_oracle();
    test_password_editor_oracle();
    test_password_editor_hint_oracle();
    test_name_entry_oracle();
    test_name_entry_typed_oracle();
    test_calibration_oracle();
    test_hall_oracle();
    test_erase_mode_oracle();
    test_info_oracle();
    if (g_failures) {
        fprintf(stderr, "%d/%d checks failed\n", g_failures, g_checks);
        return 1;
    }
    printf("ui render tests ok: %d original-vs-C screen checks matched\n",
           g_checks);
    return 0;
}
