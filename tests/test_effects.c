/* PCX Effects 1.03 effect 6 (Wipe) oracle test: execute the original DOS
   transition engine (0x1fce:0x8 -> 0x206b0/0x20805) under Unicorn with the
   VGA blitter and delay stubbed to log every 0x1a25:4 call and compare each
   rendered transition frame against the C gfx_transition engine. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "orig_vm.h"
#include "../src/gfx.c"

#ifndef NM_ORIGINAL_EXE
#define NM_ORIGINAL_EXE "re/work/NM_UNP.EXE"
#endif

#define SOURCE_DESC_OFF 0x7200u
#define DEST_DESC_OFF   0x7300u
#define BLIT_COUNT_OFF  0x7400u
#define BLIT_BUF_OFF    0x7402u
#define BLIT_STRIDE     32u
#define DELAY_COUNT_OFF 0x7f00u

static OrigVm *g_vm;
static int g_checks, g_failures;
static char g_case[64];

static void check_i32(const char *what, int got, int want)
{
    g_checks++;
    if (got != want) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] %s: got %d, expected %d\n",
                g_case, what, got, want);
    }
}

static void setup_orig_effect_vm(void)
{
    g_vm = orig_vm_open(NM_ORIGINAL_EXE);
    if (!g_vm) {
        fprintf(stderr, "Unable to load original executable: %s\n",
                NM_ORIGINAL_EXE);
        exit(2);
    }

    /* Synthetic source image descriptor: 8 bpp, 320x200 full bounds. */
    uint8_t desc[0x80];
    memset(desc, 0, sizeof(desc));
    desc[3] = 8;
    desc[4] = 0; desc[5] = 0;
    desc[6] = 0; desc[7] = 0;
    desc[8] = 0x3f; desc[9] = 0x01;      /* 319 */
    desc[10] = 0xc7; desc[11] = 0x00;    /* 199 */
    orig_vm_ds_write(g_vm, SOURCE_DESC_OFF, desc, sizeof(desc));

    /* Synthetic destination screen descriptor: 320x200. */
    memset(desc, 0, sizeof(desc));
    desc[0x18] = 0x40; desc[0x19] = 0x01; /* 320 */
    desc[0x1a] = 0xc8; desc[0x1b] = 0x00; /* 200 */
    orig_vm_ds_write(g_vm, DEST_DESC_OFF, desc, sizeof(desc));

    /* 0x16c9:0xde -> image id 0; 0x16c9:0x19f(id) -> destination descriptor. */
    static const uint8_t p1[] = { 0x31, 0xc0, 0xcb };
    orig_vm_write(g_vm, 0x16c90u + 0x0deu, p1, sizeof(p1));
    static const uint8_t p2[] = {
        0xb8, 0x00, 0x73,             /* mov ax,0x7300 */
        0xba, 0x34, 0x27,             /* mov dx,0x2734 */
        0xca, 0x02, 0x00              /* retf 2 */
    };
    orig_vm_write(g_vm, 0x16c90u + 0x19fu, p2, sizeof(p2));

    /* Remove the int 10h mode query (it only supplies the destination page
       number; VGA mode 13h page 0 is what the port renders). */
    static const uint8_t nop2[] = { 0x90, 0x90 };
    orig_vm_write(g_vm, 0x1fe5fu, nop2, sizeof(nop2));

    /* 0x20d5:0x92 delay(delay_count) -> count calls, return success/no abort. */
    static const uint8_t delay_stub[] = {
        0xff, 0x06, 0x00, 0x7f,       /* inc word [0x7f00] */
        0x31, 0xc0,                   /* xor ax,ax (CF=0) */
        0xca, 0x02, 0x00              /* retf 2 */
    };
    orig_vm_write(g_vm, 0x20d50u + 0x092u, delay_stub, sizeof(delay_stub));

    /* 0x1a25:4 VGA blit: log all 9 arguments (page, dy2, dx2, dy1, dx1,
       sy, sx, src_off, src_seg) into DGROUP BLIT_BUF. */
    static const uint8_t blit_log_stub[] = {
        0x55, 0x89, 0xe5,             /* push bp; mov bp,sp */
        0x56, 0x57,                   /* push si; push di */
        0x06, 0x1e,                   /* push es; push ds */
        0x8c, 0xd8, 0x8e, 0xc0,       /* mov ax,ds; mov es,ax */
        0x8b, 0x1e, 0x00, 0x74,       /* mov bx,[0x7400] */
        0x83, 0x06, 0x00, 0x74, 0x01, /* inc word [0x7400] */
        0xc1, 0xe3, 0x05,             /* shl bx,5 */
        0xbf, 0x02, 0x74,             /* mov di,0x7402 */
        0x01, 0xdf,                   /* add di,bx */
        0x16, 0x1f,                   /* push ss; pop ds */
        0x8d, 0x76, 0x06,             /* lea si,[bp+6] */
        0xb9, 0x09, 0x00,             /* mov cx,9 */
        0xfc, 0xf3, 0xa5,             /* cld; rep movsw */
        0x1f, 0x07,                   /* pop ds; pop es */
        0x5f, 0x5e, 0x5d,             /* pop di; pop si; pop bp */
        0xca, 0x12, 0x00              /* retf 0x12 */
    };
    orig_vm_write(g_vm, 0x1a254u, blit_log_stub, sizeof(blit_log_stub));

    orig_vm_ds_write16(g_vm, BLIT_COUNT_OFF, 0);
    orig_vm_ds_write16(g_vm, DELAY_COUNT_OFF, 0);

    if (orig_vm_call(g_vm, 0x1fce, 0x1c6, NULL, 0, NULL, NULL) != 0) {
        fprintf(stderr, "orig effect init failed\n");
        exit(2);
    }
    uint16_t a = 6;
    orig_vm_call(g_vm, 0x1faf, 0x0c, &a, 1, NULL, NULL);
    a = 2;
    orig_vm_call(g_vm, 0x1faf, 0xda, &a, 1, NULL, NULL);
}

typedef struct {
    int page, dy2, dx2, dy1, dx1, sy, sx;
} OrigBlit;

static int run_orig_wipe(int orientation, int speed, OrigBlit *out, int max)
{
    uint16_t a = (uint16_t)speed;
    if (orig_vm_call(g_vm, 0x1faf, 0x82, &a, 1, NULL, NULL) != 0)
        return -1;
    orig_vm_ds_write16(g_vm, BLIT_COUNT_OFF, 0);
    orig_vm_ds_write16(g_vm, DELAY_COUNT_OFF, 0);
    uint16_t args[5] = { (uint16_t)orientation, 0, 0,
                         SOURCE_DESC_OFF, 0x2734u };
    if (orig_vm_call(g_vm, 0x1fce, 0x08, args, 5, NULL, NULL) != 0)
        return -1;
    int n = (int)orig_vm_ds16(g_vm, BLIT_COUNT_OFF);
    if (n > max) n = max;
    for (int i = 0; i < n; i++) {
        uint16_t w[9];
        orig_vm_ds_read(g_vm, (uint16_t)(BLIT_BUF_OFF + i * BLIT_STRIDE),
                        w, sizeof(w));
        out[i].page = (int16_t)w[0];
        out[i].dy2 = (int16_t)w[1];
        out[i].dx2 = (int16_t)w[2];
        out[i].dy1 = (int16_t)w[3];
        out[i].dx1 = (int16_t)w[4];
        out[i].sy = (int16_t)w[5];
        out[i].sx = (int16_t)w[6];
    }
    return n;
}

static void apply_orig_blit_solid(uint8_t *fb, const OrigBlit *b, uint8_t color)
{
    int x1 = b->dx1, x2 = b->dx2, y1 = b->dy1, y2 = b->dy2;
    if (x1 < 0) x1 = 0;
    if (y1 < 0) y1 = 0;
    if (x2 >= SCREEN_W) x2 = SCREEN_W - 1;
    if (y2 >= SCREEN_H) y2 = SCREEN_H - 1;
    for (int y = y1; y <= y2; y++)
        for (int x = x1; x <= x2; x++)
            fb[y * SCREEN_W + x] = color;
}

static void apply_orig_blit_live(uint8_t *fb, const uint8_t *target,
                                 const OrigBlit *b)
{
    int x1 = b->dx1, x2 = b->dx2, y1 = b->dy1, y2 = b->dy2;
    int ox1 = x1, oy1 = y1;
    if (x1 < 0) x1 = 0;
    if (y1 < 0) y1 = 0;
    if (x2 >= SCREEN_W) x2 = SCREEN_W - 1;
    if (y2 >= SCREEN_H) y2 = SCREEN_H - 1;
    for (int y = y1; y <= y2; y++) {
        int sy = b->sy + (y - oy1);
        if (sy < 0 || sy >= SCREEN_H) continue;
        for (int x = x1; x <= x2; x++) {
            int sx = b->sx + (x - ox1);
            if (sx < 0 || sx >= SCREEN_W) continue;
            fb[y * SCREEN_W + x] = target[sy * SCREEN_W + sx];
        }
    }
}

static void fill_pattern(uint8_t *dst, int seed)
{
    for (int y = 0; y < SCREEN_H; y++)
        for (int x = 0; x < SCREEN_W; x++)
            dst[y * SCREEN_W + x] =
                (uint8_t)((x * (seed * 2 + 3) + y * (seed + 5) + seed) & 0xff);
}

static void test_solid_wipe(int orientation, int speed)
{
    snprintf(g_case, sizeof(g_case), "solid_o%d_s%d", orientation, speed);
    OrigBlit blits[256];
    int nb = run_orig_wipe(orientation, speed, blits, 256);
    if (nb < 0 || nb == 0 || (nb % 4) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] original returned %d blits\n", g_case, nb);
        return;
    }
    int frames = nb / 4;
    check_i32("delay calls", (int)orig_vm_ds16(g_vm, DELAY_COUNT_OFF), frames);

    uint8_t old[SCREEN_W * SCREEN_H];
    fill_pattern(old, orientation * 7 + speed);
    uint8_t expect[SCREEN_W * SCREEN_H];
    memcpy(expect, old, sizeof(expect));

    const uint8_t color = (uint8_t)(0x40 + orientation * 11 + speed);
    memcpy(g_fb, old, sizeof(g_fb));
    gfx_transition_begin_solid(color, orientation, speed);

    for (int f = 0; f < frames; f++) {
        for (int k = 0; k < 4; k++)
            apply_orig_blit_solid(expect, &blits[f * 4 + k], color);
        gfx_transition_apply();
        if (memcmp(g_fb, expect, sizeof(g_fb)) != 0) {
            int diff = 0;
            for (int i = 0; i < SCREEN_W * SCREEN_H; i++)
                if (g_fb[i] != expect[i]) { diff = i; break; }
            g_failures++;
            fprintf(stderr, "FAIL [%s] frame %d pixel mismatch at %d "
                    "(x=%d y=%d) C=%u orig=%u\n", g_case, f, diff,
                    diff % SCREEN_W, diff / SCREEN_W,
                    g_fb[diff], expect[diff]);
            return;
        }
        g_checks++;
        check_i32("active during frame", gfx_transition_active(), 1);
        gfx_transition_advance_ticks(1);
    }
    check_i32("inactive after final frame", gfx_transition_active(), 0);
    for (int i = 0; i < SCREEN_W * SCREEN_H; i++)
        if (expect[i] != color) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] original final frame not filled\n", g_case);
            return;
        }
    g_checks++;
}

static void test_live_wipe(int orientation, int speed)
{
    snprintf(g_case, sizeof(g_case), "live_o%d_s%d", orientation, speed);
    OrigBlit blits[256];
    int nb = run_orig_wipe(orientation, speed, blits, 256);
    if (nb < 0 || nb == 0 || (nb % 4) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] original returned %d blits\n", g_case, nb);
        return;
    }
    int frames = nb / 4;

    uint8_t old[SCREEN_W * SCREEN_H], target[SCREEN_W * SCREEN_H];
    fill_pattern(old, 3 + orientation);
    fill_pattern(target, 17 + speed);
    uint8_t expect[SCREEN_W * SCREEN_H];
    memcpy(expect, old, sizeof(expect));

    memcpy(g_fb, old, sizeof(g_fb));
    gfx_transition_begin_live(orientation, speed);
    memcpy(g_fb, target, sizeof(g_fb)); /* screen drawn behind transition */

    for (int f = 0; f < frames; f++) {
        for (int k = 0; k < 4; k++)
            apply_orig_blit_live(expect, target, &blits[f * 4 + k]);
        gfx_transition_apply();
        if (memcmp(g_fb, expect, sizeof(g_fb)) != 0) {
            int diff = 0;
            for (int i = 0; i < SCREEN_W * SCREEN_H; i++)
                if (g_fb[i] != expect[i]) { diff = i; break; }
            g_failures++;
            fprintf(stderr, "FAIL [%s] frame %d pixel mismatch at %d "
                    "(x=%d y=%d) C=%u orig=%u\n", g_case, f, diff,
                    diff % SCREEN_W, diff / SCREEN_W,
                    g_fb[diff], expect[diff]);
            return;
        }
        g_checks++;
        gfx_transition_advance_ticks(1);
    }
    check_i32("inactive after final frame", gfx_transition_active(), 0);
}

int main(int argc, char **argv)
{
    const char *exe = (argc > 1) ? argv[1] : NM_ORIGINAL_EXE;
    setup_orig_effect_vm();
    (void)exe;

    static const int orientations[] = { 1, 2 };
    static const int speeds[] = { 8, 9, 10, 16, 20, 40 };
    for (int oi = 0; oi < 2; oi++) {
        for (int si = 0; si < 6; si++) {
            test_solid_wipe(orientations[oi], speeds[si]);
            test_live_wipe(orientations[oi], speeds[si]);
        }
    }

    orig_vm_close(g_vm);
    g_vm = NULL;
    if (g_failures) {
        fprintf(stderr, "%d/%d checks failed\n", g_failures, g_checks);
        return 1;
    }
    printf("effects tests ok: %d checks matched original PCX Effects wipe\n",
           g_checks);
    return 0;
}
