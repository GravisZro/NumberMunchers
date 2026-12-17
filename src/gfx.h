#ifndef NM_GFX_H
#define NM_GFX_H
#include <stdint.h>
#include "assets.h"

#define SCREEN_W 320
#define SCREEN_H 200

extern uint8_t g_fb[SCREEN_W * SCREEN_H];
extern uint8_t g_pal[768];

void gfx_set_palette(const uint8_t *rgb768);
void gfx_set_palette_pcx(int pcx_id);
void gfx_clear(uint8_t color);
void gfx_putpixel(int x, int y, uint8_t color);
void gfx_fill_rect(int x1, int y1, int x2, int y2, uint8_t color);
void gfx_rect(int x1, int y1, int x2, int y2, uint8_t color);
void gfx_draw_pcx_full(int pcx_id);
void gfx_draw_pcx(int pcx_id, int dx, int dy);
void gfx_blit_pcx_region(const NmPcx *pcx, int sx, int sy,
                         int dx, int dy, int w, int h);
void gfx_blit_pcx_rect(int pcx_id, int sx, int sy,
                       int dx, int dy, int dx2, int dy2);
void gfx_draw_btmp_frame(int sheet_id, int frame,
                         int dx, int dy, int dx2, int dy2);
void gfx_draw_char(int x, int y, unsigned char c, uint8_t color, int font);
void gfx_draw_text(int x, int y, const char *s, uint8_t color, int font);
int gfx_text_width(const char *s, int font);
void gfx_draw_text_centered(int y, const char *s, uint8_t color, int font);
int gfx_text_height(int font);

/* PCX Effects 1.03 transition engine (0x1faf0 / 0x1fce0 / 0x20950 / 0x20d50).
   Effects 0..9: Wipe(0), Split(1), Crush(2), Slide(3), Sand(4), Drip(5),
   Explode(6), Diagonal(7), Spiral(8), Random(9).  mode selects the
   orientation; speed is the original 1..64 band/cell step (game uses 10).
   Solid mode wipes the snapshot of the previous image to one palette index;
   live mode reveals whatever has just been drawn.
   Each transition step is one original delay iteration/frame. */
void gfx_transition_begin_effect_solid(uint8_t color, int effect,
                                       int mode, int speed);
void gfx_transition_begin_effect_live(int effect, int mode, int speed);
void gfx_effect_set_seed(uint16_t seed);
void gfx_transition_begin_solid(uint8_t color, int mode, int speed);
void gfx_transition_begin_live(int mode, int speed);
/* Advance one original effect frame (oracle/frame-step API). */
void gfx_transition_advance_frame(void);
/* Advance transition timing by a number of 60 Hz port ticks using the
   original calibrated PCX Effects frame delay (0x20d5:0x92, delay=2). */
void gfx_transition_advance_60hz(int ticks);
int  gfx_transition_active(void);
void gfx_transition_apply(void);
void gfx_transition_cancel(void);

/* SDL presentation (implemented in main.c) */
void sdl_present(void);
int sdl_poll_key(void); /* returns 0 if none, else SDL keycode-ish ASCII or special */

#endif
