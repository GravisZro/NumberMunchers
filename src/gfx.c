#include "gfx.h"
#include <string.h>
#include <stdlib.h>
#include <time.h>

uint8_t g_fb[SCREEN_W * SCREEN_H];
uint8_t g_pal[768];

/* Snapshot used by the PCX Effects 1.03 transition overlay. */
static uint8_t g_trans_old[SCREEN_W * SCREEN_H];
static uint8_t g_trans_target[SCREEN_W * SCREEN_H];
static int g_trans_active;
static int g_trans_solid;
static int g_trans_mode;
static int g_trans_color;
static int g_trans_speed;
static int g_trans_effect;
static int g_trans_frames;
/* Elapsed transition time measured in effect-frame units.  A single effect
   frame lasts the original calibrated 2-unit delay: one unit is 18 BIOS
   timer ticks divided by 100 (~9.8866 ms), so a frame is ~19.773 ms,
   or ~1.18638 ticks of the port's 60 Hz clock. */
static double g_trans_elapsed;
static int g_trans_target_valid;
#define EFF_FRAME_SECONDS 0.0197732
#define EFF_FRAME_60HZ_TICKS (EFF_FRAME_SECONDS * 60.0)

typedef struct {
    int16_t dx1, dy1, dx2, dy2, sx, sy;
} EffBlit;

typedef struct {
    int start, count;
} EffFrame;

static EffBlit *g_eff_blits;
static int g_eff_blit_count, g_eff_blit_cap;
static EffFrame *g_eff_frames;
static int g_eff_frame_count, g_eff_frame_cap;
static int g_eff_frame_start;
static uint16_t g_eff_rng_lo, g_eff_rng_hi;
static uint16_t g_eff_seed;
static int g_eff_seed_set;

static void eff_reset_build(void)
{
    g_eff_blit_count = 0;
    g_eff_frame_count = 0;
    g_eff_frame_start = 0;
}

static void eff_emit_blit(int dx1, int dy1, int dx2, int dy2,
                          int sx, int sy)
{
    if (g_eff_blit_count >= g_eff_blit_cap) {
        int cap = g_eff_blit_cap ? g_eff_blit_cap * 2 : 256;
        EffBlit *p = (EffBlit *)realloc(g_eff_blits, (size_t)cap * sizeof(*p));
        if (!p) return;
        g_eff_blits = p;
        g_eff_blit_cap = cap;
    }
    EffBlit *b = &g_eff_blits[g_eff_blit_count++];
    b->dx1 = (int16_t)dx1; b->dy1 = (int16_t)dy1;
    b->dx2 = (int16_t)dx2; b->dy2 = (int16_t)dy2;
    b->sx = (int16_t)sx; b->sy = (int16_t)sy;
}

static void eff_emit_delay(void)
{
    if (g_eff_frame_count >= g_eff_frame_cap) {
        int cap = g_eff_frame_cap ? g_eff_frame_cap * 2 : 64;
        EffFrame *p = (EffFrame *)realloc(g_eff_frames, (size_t)cap * sizeof(*p));
        if (!p) return;
        g_eff_frames = p;
        g_eff_frame_cap = cap;
    }
    EffFrame *f = &g_eff_frames[g_eff_frame_count++];
    f->start = g_eff_frame_start;
    f->count = g_eff_blit_count - g_eff_frame_start;
    g_eff_frame_start = g_eff_blit_count;
}

static uint16_t eff_rng(uint16_t limit)
{
    uint16_t hi = g_eff_rng_hi;
    uint16_t lo = g_eff_rng_lo;
    uint16_t prod1 = (uint16_t)(0xdadau * (uint32_t)lo);
    uint16_t cx = (uint16_t)(12u * (uint32_t)hi);
    cx = (uint16_t)(cx + prod1);
    uint32_t prod2 = 0xdadau * (uint32_t)hi;
    uint16_t low = (uint16_t)prod2;
    uint16_t sum = (uint16_t)(low + 0xfeedu);
    uint16_t carry = sum < low;
    uint16_t high = (uint16_t)(prod2 >> 16);
    high = (uint16_t)(high + cx);
    high = (uint16_t)(high + 0x000cu + carry);
    g_eff_rng_lo = sum;
    g_eff_rng_hi = high;
    uint32_t v = (uint32_t)(high & 0x7fffu) * (uint32_t)limit;
    return (uint16_t)(v / 0x7fffu);
}

/* Shared 0x2095:0x0e grid-cell helpers used by effects 7/8/9. */
typedef struct {
    int step, width, height, cols, rows;
} EffGrid;

static void eff_grid_init(EffGrid *g, int speed)
{
    g->step = speed;
    g->width = SCREEN_W;
    g->height = SCREEN_H;
    g->cols = (SCREEN_W - 1) / g->step;
    g->rows = (SCREEN_H - 1) / g->step;
}

static void eff_grid_cell(const EffGrid *g, int sx_i, int sy_i)
{
    int w2 = g->width - g->step;
    int h2 = g->height - g->step;
    int sx = sx_i * g->step;
    int sy = sy_i * g->step;
    if (sx >= w2) sx = w2;
    if (sy >= h2) sy = h2;
    eff_emit_blit(sx, sy, sx + g->step - 1, sy + g->step - 1, sx, sy);
}

/* Effect 0 (Wipe/Slide single-band sweep) from 0x1fce:0x2bc. */
static void eff_build_0(int mode, int speed)
{
    int W = SCREEN_W, H = SCREEN_H;
    int x2 = SCREEN_W - 1, y2 = SCREEN_H - 1;
    int step = speed;
    if (mode == 2) {
        int limit = W - step;
        int si = 0;
        for (;;) {
            int dx = si;
            if (dx > limit) dx = limit;
            eff_emit_blit(dx, 0, dx + step, y2, dx, 0);
            eff_emit_delay();
            if (si >= W) break;
            si += step;
        }
    } else if (mode == 1) {
        int si = step;
        int bx_end = x2 + 1;
        for (;;) {
            if (si > W) si = W;
            int dx1 = bx_end - si;
            eff_emit_blit(dx1, 0, dx1 + step, y2, W - si, 0);
            eff_emit_delay();
            if (si >= W) break;
            si += step;
        }
        goto done;
    } else if (mode == 4) {
        y2 = SCREEN_H;
        int si = step + 1;
        for (;;) {
            if (si > H) si = H;
            int dy1 = y2 - si;
            eff_emit_blit(0, dy1, x2, dy1 + step, 0, H - si);
            eff_emit_delay();
            if (si >= H) break;
            si += step;
        }
    } else {
        int limit = H - step - 1;
        int si = 0;
        for (;;) {
            int dy = si;
            if (dy > limit) dy = limit;
            eff_emit_blit(0, dy, x2, dy + step, 0, dy);
            eff_emit_delay();
            si += step;
            if (si >= H) break;
        }
    }
done: ;
}

/* Effect 1 (Split: horizontal/vertical halves) from 0x1fce:0x3f4. */
static void eff_build_1(int mode, int speed)
{
    int W = SCREEN_W, H = SCREEN_H;
    int x2 = SCREEN_W - 1, y2 = SCREEN_H - 1;
    int step = speed;
    if (mode != 2) {
        y2++;
        int limit = H - step - 1;
        int si = H / 2;
        int di = H / 2 + 1;
        for (;;) {
            int dx = si;
            if (dx > limit) dx = limit;
            eff_emit_blit(0, dx, x2, dx + step, 0, dx);
            if (di > H) di = H;
            int dy = y2 - di;
            eff_emit_blit(0, dy, x2, dy + step, 0, H - di);
            eff_emit_delay();
            if (di >= H) break;
            di += step;
            si += step;
        }
    } else {
        x2++;
        int limit = W - step;
        int si = W / 2;
        int di = W / 2 + step;
        for (;;) {
            int dx = si;
            if (dx > limit) dx = limit;
            eff_emit_blit(dx, 0, dx + step, y2, dx, 0);
            if (di > W) di = W;
            eff_emit_blit(x2 - di, 0, x2 - di + step, y2, W - di, 0);
            eff_emit_delay();
            if (si >= limit) break;
            si += step;
            di += step;
        }
    }
}

/* Effect 2 (Crush) from 0x1fce:0x586. */
static void eff_build_2(int mode, int speed)
{
    int W = SCREEN_W, H = SCREEN_H;
    int x2 = SCREEN_W - 1, y2 = SCREEN_H - 1;
    int step = speed;
    if (mode != 2) {
        y2++;
        int limit = H - step - 1;
        int si = 0;
        int di = step + 1;
        for (;;) {
            int dx = si;
            if (dx > limit) dx = limit;
            eff_emit_blit(0, dx, x2, dx + step, 0, dx);
            if (di > H) di = H;
            int dy = y2 - di;
            eff_emit_blit(0, dy, x2, dy + step, 0, H - di);
            eff_emit_delay();
            di += step;
            si += step;
            if (si >= H / 2) break;
        }
    } else {
        x2++;
        int limit = W / 2 - step;
        int si = 0;
        int di = step;
        for (;;) {
            int dx = si;
            if (dx > limit) dx = limit;
            eff_emit_blit(dx, 0, dx + step, y2, dx, 0);
            if (di > W) di = W;
            eff_emit_blit(x2 - di, 0, x2 - di + step, y2, W - di, 0);
            eff_emit_delay();
            if (si < limit) {
                si += step;
                di += step;
            } else {
                break;
            }
        }
    }
}

/* Effect 3 (Slide) from 0x1fce:0x300. */
static void eff_build_3(int mode, int speed)
{
    int W = SCREEN_W, H = SCREEN_H;
    int x2 = SCREEN_W - 1, y2 = SCREEN_H - 1;
    int step = speed;
    if (mode == 2) {
        int si = step;
        for (;;) {
            if (si > W) si = W;
            int sx = W - si;
            eff_emit_blit(0, 0, si - 1, y2, sx, 0);
            eff_emit_delay();
            if (si >= W) break;
            si += step;
        }
    } else if (mode == 1) {
        x2++;
        int si = step;
        for (;;) {
            int dx = (si < W) ? si : (W - 1);
            eff_emit_blit(x2 - dx, 0, x2, y2, 0, 0);
            eff_emit_delay();
            if (si >= W) break;
            si += step;
        }
    } else if (mode == 4) {
        int si = step;
        for (;;) {
            int dy = (si < H) ? si : (H - 1);
            eff_emit_blit(0, y2 - dy, x2, y2, 0, 0);
            eff_emit_delay();
            if (si >= H) break;
            si += step;
        }
    } else {
        int si = step;
        for (;;) {
            if (si > H) si = H;
            eff_emit_blit(0, 0, x2, si - 1, 0, H - si);
            eff_emit_delay();
            if (si >= H) break;
            si += step;
        }
    }
}

/* Effect 4 (Sand) from 0x1fce:0x654. */
static void eff_build_4(int mode, int speed)
{
    (void)speed;
    int H = SCREEN_H;
    int x2 = SCREEN_W - 1;
    if (mode == 4) {
        int si = 0;
        for (;;) {
            int di = H;
            for (;;) {
                eff_emit_blit(0, di, x2, di, 0, si);
                di--;
                if (di < si) break;
            }
            eff_emit_delay();
            si++;
            if (si >= H) break;
        }
    } else {
        int si = H - 1;
        for (;;) {
            int di = 0;
            for (;;) {
                eff_emit_blit(0, di, x2, di, 0, si);
                di++;
                if (di > si) break;
            }
            eff_emit_delay();
            si--;
            if (si < 0) break;
        }
    }
}

/* Effect 5 (Drip) from 0x1fce:0x702. */
static void eff_build_5(int mode, int speed)
{
    (void)speed;
    int H = SCREEN_H;
    int x2 = SCREEN_W - 1;
    if (mode == 4) {
        int si = H - 1;
        for (;;) {
            int di = si;
            for (;;) {
                eff_emit_blit(0, di, x2, di, 0, si);
                di--;
                if (di < 0) break;
            }
            eff_emit_delay();
            si--;
            if (si < 0) break;
        }
    } else {
        int si = 0;
        for (;;) {
            int di = si;
            for (;;) {
                eff_emit_blit(0, di, x2, di, 0, si);
                di++;
                if (di >= H) break;
            }
            eff_emit_delay();
            si++;
            if (si >= H) break;
        }
    }
}

/* Effect 6 (Explode/Wipe) from 0x1fce:0x7b0. */
static void eff_build_6(int mode, int speed)
{
    int W = SCREEN_W, H = SCREEN_H;
    int s = speed;
    int halfW = W / 2, halfH = H / 2;
    int frames = (halfW + s - 1) / s;
    if (frames < 1) frames = 1;
    for (int f = 0; f < frames; f++) {
        if (mode == 2) {
            int voff = f * s;
            int hmax = ((halfH - 1) / s) * s;
            int hoff = voff > hmax ? hmax : voff;
            int vx_l = voff;
            int vx_r = W - (f + 1) * s;
            eff_emit_blit(vx_l, 0, vx_l + s, H - 1, vx_l, 0);
            eff_emit_blit(vx_r, 0, vx_r + s, H - 1, vx_r, 0);
            eff_emit_blit(0, hoff, W - 1, hoff + s, 0, hoff);
            int yb = H - s - 1 - hoff;
            eff_emit_blit(0, yb, W - 1, yb + s, 0, yb);
        } else {
            int vx_r = halfW + f * s;
            int vx_l = halfW - s - f * s;
            int vy_d = halfH + f * s;
            int max_down = H - s - 1;
            if (vy_d > max_down) vy_d = max_down;
            int vy_u = halfH - 1 - f * s;
            if (vy_u < 0) vy_u = 0;
            eff_emit_blit(vx_r, 0, vx_r + s, H - 1, vx_r, 0);
            eff_emit_blit(vx_l, 0, vx_l + s, H - 1, vx_l, 0);
            eff_emit_blit(0, vy_d, W - 1, vy_d + s, 0, vy_d);
            eff_emit_blit(0, vy_u, W - 1, vy_u + s, 0, vy_u);
        }
        eff_emit_delay();
    }
}

/* Effect 7 (Diagonal) from 0x1fce:0x7f2. */
static void eff_build_7(int mode, int speed)
{
    int outer = (SCREEN_H + SCREEN_W) / speed;
    EffGrid g;
    eff_grid_init(&g, speed);
    int cols = g.cols, rows = g.rows;
    if (mode == 6) {
        int si = 0, di = rows, saved = si;
        for (int c = 0; c < outer; c++) {
            for (;;) {
                eff_grid_cell(&g, si, di);
                if (si == 0 || di == 0) break;
                si--; di--;
            }
            eff_emit_delay();
            si = saved + 1;
            saved = si;
            di = rows;
            if (si > cols) {
                si -= cols;
                di -= si;
                si = cols;
            }
        }
    } else if (mode == 9) {
        int si = cols, di = 0, saved = si;
        for (int c = 0; c < outer; c++) {
            for (;;) {
                eff_grid_cell(&g, si, di);
                if (si == cols || di == rows) break;
                si++; di++;
            }
            eff_emit_delay();
            si = saved - 1;
            saved = si;
            di = 0;
            if (si < 0) {
                si = -si;
                di += si;
                si = 0;
            }
        }
    } else if (mode == 5) {
        int si = cols, di = rows, saved = si;
        for (int c = 0; c < outer; c++) {
            for (;;) {
                eff_grid_cell(&g, si, di);
                if (si == cols || di == 0) break;
                si++; di--;
            }
            eff_emit_delay();
            si = saved - 1;
            saved = si;
            di = rows;
            if (si < 0) {
                di += si;
                si = 0;
            }
        }
    } else {
        int si = 0, di = 0, saved = si;
        for (int c = 0; c < outer; c++) {
            for (;;) {
                eff_grid_cell(&g, si, di);
                if (si == 0 || di == rows) break;
                si--; di++;
            }
            eff_emit_delay();
            si = saved + 1;
            saved = si;
            di = 0;
            if (si > cols) {
                di = si - cols;
                si = cols;
            }
        }
    }
}

/* Effect 8 (Spiral) from 0x1fce:0x960. */
static void eff_build_8(int mode, int speed)
{
    EffGrid g;
    eff_grid_init(&g, speed);
    int cols = g.cols, rows = g.rows;
    int radius = cols / 2;
    if (rows / 2 < radius) radius = rows / 2;
    radius++;
    if (mode == 2) {
        int si = 0, di = 0;
        int saved_si = si, saved_di = di;
        int bound_x = cols, bound_y = rows;
        for (int c = 0; c < radius; c++) {
            for (;;) {
                eff_grid_cell(&g, si, di);
                if (si == bound_x) break;
                si++;
                eff_emit_delay();
            }
            for (;;) {
                if (di == bound_y) break;
                di++;
                eff_grid_cell(&g, si, di);
                eff_emit_delay();
            }
            for (;;) {
                if (si == saved_si) break;
                si--;
                eff_grid_cell(&g, si, di);
                eff_emit_delay();
            }
            for (;;) {
                if (di == saved_di) break;
                di--;
                eff_grid_cell(&g, si, di);
                eff_emit_delay();
            }
            si++; saved_si = si;
            di++; saved_di = di;
            bound_x--; bound_y--;
        }
    } else {
        int si = radius - 1, di = radius - 1;
        int saved_si = si, saved_di = di;
        int bound_x = cols - radius + 1;
        int bound_y = rows - radius + 1;
        for (int c = 0; c < radius; c++) {
            for (;;) {
                if (si == bound_x) break;
                si++;
                eff_grid_cell(&g, si, di);
                eff_emit_delay();
            }
            for (;;) {
                if (di == bound_y) break;
                di++;
                eff_grid_cell(&g, si, di);
                eff_emit_delay();
            }
            for (;;) {
                if (si == saved_si) break;
                si--;
                eff_grid_cell(&g, si, di);
                eff_emit_delay();
            }
            for (;;) {
                eff_grid_cell(&g, si, di);
                if (di == saved_di) break;
                di--;
                eff_emit_delay();
            }
            si--; saved_si = si;
            di--; saved_di = di;
            bound_x++; bound_y++;
        }
    }
}

/* Effect 9 (Random block reveal) from 0x1fce:0x9c0. */
static void eff_build_9(int mode, int speed)
{
    (void)mode;
    int step = speed;
    int cols = 0, rows = 0;
    for (;;) {
        cols = (SCREEN_W - 1) / step;
        rows = (SCREEN_H - 1) / step;
        uint32_t cells = (uint32_t)(cols + 1) * (uint32_t)(rows + 1);
        if (cells < 0x800u) break;
        step *= 2;
    }
    EffGrid g = { step, SCREEN_W, SCREEN_H, cols, rows };
    int total = (cols + 1) * (rows + 1);
    uint8_t *visited = (uint8_t *)calloc((size_t)total + 2u, 1u);
    if (!visited) return;
    if (!g_eff_seed_set) {
        /* Original 0x1fafc seeds effect 9 from BIOS timer low word when
           effect 9 is selected.  Use a host clock-derived varying seed. */
        uint16_t seed = (uint16_t)((uint32_t)time(NULL) ^
                                   (uint32_t)(uintptr_t)&g_eff_seed);
        g_eff_seed = seed;
        g_eff_rng_lo = seed;
        g_eff_rng_hi = 0;
        g_eff_seed_set = 1;
    }
    g_eff_rng_lo = g_eff_seed;
    g_eff_rng_hi = 0;
    for (int iter = 0; iter < total; iter++) {
        uint16_t limit = (uint16_t)(total - iter);
        uint16_t r = eff_rng(limit);
        if (r == 0) r = 1;
        int bx = 0;
        for (;;) {
            if (visited[bx] == 0) {
                r--;
                if (r == 0) break;
            }
            bx++;
        }
        visited[bx] = 1;
        int row = bx / (cols + 1);
        int rem = bx % (cols + 1);
        rem--;
        if (rem < 0) rem = cols;
        eff_grid_cell(&g, rem, row);
        eff_emit_delay();
    }
    free(visited);
}

static void trans_init_speed(int speed)
{
    if (speed < 1) speed = 1;
    if (speed > 64) speed = 64;
    g_trans_speed = speed;
}

static void trans_build(int effect, int mode, int speed)
{
    eff_reset_build();
    g_trans_effect = effect;
    trans_init_speed(speed);
    switch (effect) {
    case 0: eff_build_0(mode, g_trans_speed); break;
    case 1: eff_build_1(mode, g_trans_speed); break;
    case 2: eff_build_2(mode, g_trans_speed); break;
    case 3: eff_build_3(mode, g_trans_speed); break;
    case 4: eff_build_4(mode, g_trans_speed); break;
    case 5: eff_build_5(mode, g_trans_speed); break;
    case 6: eff_build_6(mode, g_trans_speed); break;
    case 7: eff_build_7(mode, g_trans_speed); break;
    case 8: eff_build_8(mode, g_trans_speed); break;
    case 9: eff_build_9(mode, g_trans_speed); break;
    default: eff_build_6(mode, g_trans_speed); break;
    }
    g_trans_frames = g_eff_frame_count;
    if (g_trans_frames < 1) g_trans_frames = 1;
    g_trans_elapsed = 0.0;
}

void gfx_effect_set_seed(uint16_t seed)
{
    g_eff_seed = seed;
    g_eff_rng_lo = seed;
    g_eff_rng_hi = 0;
    g_eff_seed_set = 1;
}

void gfx_transition_begin_effect_solid(uint8_t color, int effect,
                                       int mode, int speed)
{
    memcpy(g_trans_old, g_fb, sizeof(g_fb));
    g_trans_active = 1;
    g_trans_solid = 1;
    g_trans_mode = mode;
    g_trans_color = color;
    g_trans_target_valid = 0;
    trans_build(effect, mode, speed);
    g_eff_seed_set = 0; /* effect 9 reseeds on each selected transition */
}

void gfx_transition_begin_effect_live(int effect, int mode, int speed)
{
    memcpy(g_trans_old, g_fb, sizeof(g_fb));
    g_trans_active = 1;
    g_trans_solid = 0;
    g_trans_mode = mode;
    g_trans_color = 0;
    g_trans_target_valid = 0;
    trans_build(effect, mode, speed);
    g_eff_seed_set = 0;
}

void gfx_transition_begin_solid(uint8_t color, int mode, int speed)
{
    gfx_transition_begin_effect_solid(color, 6, mode, speed);
}

void gfx_transition_begin_live(int mode, int speed)
{
    gfx_transition_begin_effect_live(6, mode, speed);
}

void gfx_transition_advance_frame(void) {
    if (!g_trans_active) return;
    g_trans_elapsed += 1.0;
    if (g_trans_elapsed >= (double)g_trans_frames) {
        g_trans_elapsed = (double)g_trans_frames;
        g_trans_active = 0;
    }
}

void gfx_transition_advance_60hz(int ticks) {
    if (!g_trans_active || ticks <= 0) return;
    g_trans_elapsed += (double)ticks / EFF_FRAME_60HZ_TICKS;
    if (g_trans_elapsed >= (double)g_trans_frames) {
        g_trans_elapsed = (double)g_trans_frames;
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
            int xlo = dx1, xhi = dx2;
            int sxp = sx + (xlo - ox1);
            if (sxp >= 0 && sxp + (xhi - xlo) < SCREEN_W) {
                memcpy(g_fb + y * SCREEN_W + xlo,
                       g_trans_target + syp * SCREEN_W + sxp,
                       (size_t)(xhi - xlo + 1));
            } else {
                for (int x = xlo; x <= xhi; x++) {
                    int sxx = sx + (x - ox1);
                    if (sxx < 0 || sxx >= SCREEN_W) continue;
                    g_fb[y * SCREEN_W + x] = g_trans_target[syp * SCREEN_W + sxx];
                }
            }
        }
    }
}

void gfx_transition_apply(void) {
    if (!g_trans_active) return;
    if (!g_trans_solid && !g_trans_target_valid) {
        memcpy(g_trans_target, g_fb, sizeof(g_fb));
        g_trans_target_valid = 1;
    }
    memcpy(g_fb, g_trans_old, sizeof(g_fb));
    int last = (int)g_trans_elapsed;
    if (last < 0) last = 0;
    if (last >= g_trans_frames) last = g_trans_frames - 1;
    for (int f = 0; f <= last; f++) {
        if (f >= g_eff_frame_count) break;
        EffFrame *fr = &g_eff_frames[f];
        int end = fr->start + fr->count;
        for (int k = fr->start; k < end; k++) {
            EffBlit *b = &g_eff_blits[k];
            trans_apply_blit(b->dx1, b->dy1, b->dx2, b->dy2, b->sx, b->sy);
        }
    }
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
    /* 0x12e80 loads the palette and blits the PCX rect; it does not clear
       framebuffer pixels outside the image rectangle. */
    gfx_set_palette(p->palette);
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
            /* 0x1f3da/0x1f419 skip characters outside the font's declared
               range (MECC5 covers 0x20..0x7A). */
            if (*p < 0x20 || *p > 0x7a) continue;
            w += nm_font5_width[*p];
        }
        return w;
    }
    for (const char *p = s; *p; p++) if (*p != '\n' && *p != '\r') w += 8;
    return w;
}

void gfx_draw_char(int x, int y, unsigned char c, uint8_t color, int font) {
    if (font == 5) {
        if (c < 0x20 || c > 0x7a) return;
        int idx = c;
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
                if (*p >= 0x20 && *p <= 0x7a)
                    cx += nm_font5_width[*p];
            } else {
                cx += 8;
            }
        }
    }
}

void gfx_draw_text_centered(int y, const char *s, uint8_t color, int font) {
    int w = gfx_text_width(s, font);
    /* Original 0xabf5 uses screen width 319 (right edge), i.e. 159-w/2. */
    gfx_draw_text((SCREEN_W - 1 - w) / 2, y, s, color, font);
}
