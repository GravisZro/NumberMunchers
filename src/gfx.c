#include "gfx.h"
#include <string.h>

uint8_t g_fb[SCREEN_W * SCREEN_H];
uint8_t g_pal[768];

/* Snapshot used by the PCX Effects 1.03 Wipe transition overlay. */
static uint8_t g_trans_old[SCREEN_W * SCREEN_H];
static uint8_t g_trans_target[SCREEN_W * SCREEN_H];
static int g_trans_active;
static int g_trans_solid;
static int g_trans_mode;
static int g_trans_color;
static int g_trans_speed;
static int g_trans_frames;
static int g_trans_elapsed;
static int g_trans_target_valid;

static void trans_init_speed(int speed)
{
    if (speed < 1) speed = 1;
    if (speed > 64) speed = 64;
    g_trans_speed = speed;
    /* Original handler at 0x206b0/0x20805 advances vertical strips for
       ceil((source_width/2)/step) frames (160 px half-width for VGA). */
    g_trans_frames = (SCREEN_W / 2 + speed - 1) / speed;
    if (g_trans_frames < 1) g_trans_frames = 1;
    g_trans_elapsed = 0;
}

void gfx_transition_begin_solid(uint8_t color, int mode, int speed) {
    memcpy(g_trans_old, g_fb, sizeof(g_fb));
    g_trans_active = 1;
    g_trans_solid = 1;
    g_trans_mode = (mode == 2) ? 2 : 1;
    g_trans_color = color;
    g_trans_target_valid = 0;
    trans_init_speed(speed);
}

void gfx_transition_begin_live(int mode, int speed) {
    memcpy(g_trans_old, g_fb, sizeof(g_fb));
    g_trans_active = 1;
    g_trans_solid = 0;
    g_trans_mode = (mode == 2) ? 2 : 1;
    g_trans_color = 0;
    g_trans_target_valid = 0;
    trans_init_speed(speed);
}

void gfx_transition_advance_ticks(int ticks) {
    if (!g_trans_active || ticks <= 0) return;
    g_trans_elapsed += ticks;
    if (g_trans_elapsed >= g_trans_frames) {
        g_trans_elapsed = g_trans_frames;
        g_trans_active = 0;
    }
}

int gfx_transition_active(void) { return g_trans_active; }
void gfx_transition_cancel(void) { g_trans_active = 0; }

/* One original 0x1a25:4 VGA blit (dest rect inclusive, source origin). */
static void trans_apply_blit(int dx1, int dy1, int dx2, int dy2,
                             int sx, int sy)
{
    if (dx1 > dx2) { int t = dx1; dx1 = dx2; dx2 = t; }
    if (dy1 > dy2) { int t = dy1; dy1 = dy2; dy2 = t; }
    int ox1 = dx1, oy1 = dy1;
    if (dx1 < 0) dx1 = 0;
    if (dy1 < 0) dy1 = 0;
    if (dx2 >= SCREEN_W) dx2 = SCREEN_W - 1;
    if (dy2 >= SCREEN_H) dy2 = SCREEN_H - 1;
    if (dx1 > dx2 || dy1 > dy2) return;
    if (g_trans_solid) {
        for (int y = dy1; y <= dy2; y++)
            memset(g_fb + y * SCREEN_W + dx1, (uint8_t)g_trans_color,
                   (size_t)(dx2 - dx1 + 1));
    } else {
        for (int y = dy1; y <= dy2; y++) {
            int syp = sy + (y - oy1);
            if (syp < 0 || syp >= SCREEN_H) continue;
            for (int x = dx1; x <= dx2; x++) {
                int sxp = sx + (x - ox1);
                if (sxp < 0 || sxp >= SCREEN_W) continue;
                g_fb[y * SCREEN_W + x] = g_trans_target[syp * SCREEN_W + sxp];
            }
        }
    }
}

/* Emit the four blits of one effect-6 handler iteration.  Rectangles and
   clamping mirror the original orientation-1/orientation-2 loops:
   mode 1 starts at the centre and expands outwards, mode 2 starts at the
   screen edges and contracts inwards; horizontal bands freeze once they
   reach the half-height while vertical bands continue to the centre. */
static void trans_apply_frame(int f)
{
    int W = SCREEN_W, H = SCREEN_H;
    int s = g_trans_speed;
    int halfW = W / 2, halfH = H / 2;
    if (f < 0) f = 0;
    if (f >= g_trans_frames) f = g_trans_frames - 1;
    if (g_trans_mode == 1) {
        int vx_r = halfW + f * s;
        int vx_l = halfW - s - f * s;
        int vy_d = halfH + f * s;
        int max_down = H - s - 1;
        if (vy_d > max_down) vy_d = max_down;
        int vy_u = halfH - 1 - f * s;
        if (vy_u < 0) vy_u = 0;
        trans_apply_blit(vx_r, 0, vx_r + s, H - 1, vx_r, 0);
        trans_apply_blit(vx_l, 0, vx_l + s, H - 1, vx_l, 0);
        trans_apply_blit(0, vy_d, W - 1, vy_d + s, 0, vy_d);
        trans_apply_blit(0, vy_u, W - 1, vy_u + s, 0, vy_u);
    } else {
        int voff = f * s;
        int hstep = s;
        int hmax = ((halfH - 1) / hstep) * hstep;
        int hoff = voff;
        if (hoff > hmax) hoff = hmax;
        int vx_l = voff;
        int vx_r = W - (f + 1) * s;
        trans_apply_blit(vx_l, 0, vx_l + s, H - 1, vx_l, 0);
        trans_apply_blit(vx_r, 0, vx_r + s, H - 1, vx_r, 0);
        trans_apply_blit(0, hoff, W - 1, hoff + s, 0, hoff);
        int yb = H - s - 1 - hoff;
        trans_apply_blit(0, yb, W - 1, yb + s, 0, yb);
    }
}

void gfx_transition_apply(void) {
    if (!g_trans_active) return;
    if (!g_trans_solid && !g_trans_target_valid) {
        memcpy(g_trans_target, g_fb, sizeof(g_fb));
        g_trans_target_valid = 1;
    }
    memcpy(g_fb, g_trans_old, sizeof(g_fb));
    int last = g_trans_elapsed;
    if (last < 0) last = 0;
    if (last >= g_trans_frames) last = g_trans_frames - 1;
    for (int f = 0; f <= last; f++)
        trans_apply_frame(f);
}

void gfx_set_palette(const uint8_t *rgb768) {
    memcpy(g_pal, rgb768, 768);
}

void gfx_set_palette_pcx(int pcx_id) {
    const NmPcx *p = nm_get_pcx(pcx_id);
    if (p) memcpy(g_pal, p->palette, 768);
}

void gfx_clear(uint8_t color) {
    memset(g_fb, color, sizeof(g_fb));
}

void gfx_putpixel(int x, int y, uint8_t color) {
    if ((unsigned)x < SCREEN_W && (unsigned)y < SCREEN_H)
        g_fb[y * SCREEN_W + x] = color;
}

void gfx_fill_rect(int x1, int y1, int x2, int y2, uint8_t color) {
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    if (y1 > y2) { int t = y1; y1 = y2; y2 = t; }
    if (x1 < 0) x1 = 0;
    if (y1 < 0) y1 = 0;
    if (x2 >= SCREEN_W) x2 = SCREEN_W - 1;
    if (y2 >= SCREEN_H) y2 = SCREEN_H - 1;
    if (x1 > x2 || y1 > y2) return;
    for (int y = y1; y <= y2; y++)
        memset(&g_fb[y * SCREEN_W + x1], color, (size_t)(x2 - x1 + 1));
}

void gfx_rect(int x1, int y1, int x2, int y2, uint8_t color) {
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    if (y1 > y2) { int t = y1; y1 = y2; y2 = t; }
    for (int x = x1; x <= x2; x++) {
        gfx_putpixel(x, y1, color);
        gfx_putpixel(x, y2, color);
    }
    for (int y = y1; y <= y2; y++) {
        gfx_putpixel(x1, y, color);
        gfx_putpixel(x2, y, color);
    }
}

void gfx_blit_pcx_region(const NmPcx *pcx, int sx, int sy,
                         int dx, int dy, int w, int h) {
    if (!pcx || w <= 0 || h <= 0) return;
    /* The original mode-13h VGA blitter (0x1a25:0x89d / 0x1aaed) performs a
       direct byte copy of the requested rectangle from the PCX pixel data to
       the framebuffer, clipped to the screen (0..319, 0..199).  There is no
       colour key or alpha channel: palette index 0 is copied verbatim as an
       opaque index.  Sprite sheets store their background as index 0 and the
       active screen palette maps index 0 to the background colour (dark blue
       on the game board, black on the information screen), so the background
       matches without masking.  Do NOT skip/blend index 0 here and do NOT
       switch to the sprite PCX palette. */
    for (int y = 0; y < h; y++) {
        int syy = sy + y;
        int dyy = dy + y;
        if (syy < 0 || syy >= pcx->h || dyy < 0 || dyy >= SCREEN_H) continue;
        for (int x = 0; x < w; x++) {
            int sxx = sx + x;
            int dxx = dx + x;
            if (sxx < 0 || sxx >= pcx->w || dxx < 0 || dxx >= SCREEN_W) continue;
            g_fb[dyy * SCREEN_W + dxx] = pcx->pixels[syy * pcx->w + sxx];
        }
    }
}

void gfx_draw_pcx(int pcx_id, int dx, int dy) {
    const NmPcx *p = nm_get_pcx(pcx_id);
    if (p) gfx_blit_pcx_region(p, 0, 0, dx, dy, p->w, p->h);
}

void gfx_draw_pcx_full(int pcx_id) {
    const NmPcx *p = nm_get_pcx(pcx_id);
    if (!p) return;
    gfx_set_palette(p->palette);
    gfx_clear(0);
    gfx_blit_pcx_region(p, 0, 0, 0, 0, p->w, p->h);
}

/* Original 0x138b:0x381 / 0x1a25:0x4 image blit: source rect is the same size
   as the destination rectangle, clipped to screen. */
void gfx_blit_pcx_rect(int pcx_id, int sx, int sy,
                       int dx, int dy, int dx2, int dy2) {
    const NmPcx *p = nm_get_pcx(pcx_id);
    if (!p) return;
    int w = dx2 - dx + 1;
    int h = dy2 - dy + 1;
    if (w <= 0 || h <= 0) return;
    gfx_blit_pcx_region(p, sx, sy, dx, dy, w, h);
}

void gfx_draw_btmp_frame(int sheet_id, int frame,
                         int dx, int dy, int dx2, int dy2) {
    const NmBtmp *bt = nm_get_btmp(sheet_id);
    if (!bt || frame < 0 || frame >= bt->count) return;
    const NmBtmpEntry *e = &bt->entries[frame];
    const NmPcx *p = nm_get_pcx((int)e->id);
    if (!p) return;
    /* BTMP entry +4 = source Y, +6 = source X (verified from 0x11f26 and
       0x1a5ba). */
    gfx_blit_pcx_rect((int)e->id, e->b, e->a, dx, dy, dx2, dy2);
}

int gfx_text_height(int font) {
    (void)font;
    return 8;
}

int gfx_text_width(const char *s, int font) {
    int w = 0;
    if (!s) return 0;
    if (font == 5) {
        for (const unsigned char *p = (const unsigned char *)s; *p; p++) {
            if (*p == '\n' || *p == '\r') continue;
            if (*p >= 0x20 && *p <= 0x7a) w += nm_font5_width[*p - 0x20];
        }
        return w;
    }
    for (const char *p = s; *p; p++) if (*p != '\n' && *p != '\r') w += 8;
    return w;
}

void gfx_draw_char(int x, int y, unsigned char c, uint8_t color, int font) {
    if (font == 5) {
        if (c < 0x20 || c > 0x7a) return;
        int idx = c - 0x20;
        int w = nm_font5_width[idx];
        for (int r = 0; r < 8; r++) {
            uint8_t bits = nm_font5[idx][r];
            for (int b = 0; b < w; b++)
                if (bits & (0x80 >> b)) gfx_putpixel(x + b, y + r, color);
        }
    } else {
        for (int r = 0; r < 8; r++) {
            uint8_t bits = nm_font8[c][r];
            for (int b = 0; b < 8; b++)
                if (bits & (0x80 >> b)) gfx_putpixel(x + b, y + r, color);
        }
    }
}

void gfx_draw_text(int x, int y, const char *s, uint8_t color, int font) {
    int cx = x;
    if (!s) return;
    for (const unsigned char *p = (const unsigned char *)s; *p; p++) {
        if (*p == '\n') { y += 8; cx = x; continue; }
        if (*p != '\r') {
            gfx_draw_char(cx, y, *p, color, font);
            if (font == 5) {
                if (*p >= 0x20 && *p <= 0x7a) cx += nm_font5_width[*p - 0x20];
            } else {
                cx += 8;
            }
        }
    }
}

void gfx_draw_text_centered(int y, const char *s, uint8_t color, int font) {
    int w = gfx_text_width(s, font);
    gfx_draw_text((SCREEN_W - w) / 2, y, s, color, font);
}
