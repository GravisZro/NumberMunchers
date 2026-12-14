#include "gfx.h"
#include <string.h>

uint8_t g_fb[SCREEN_W * SCREEN_H];
uint8_t g_pal[768];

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
