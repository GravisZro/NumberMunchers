/*
 * Simple SDL2 reimplementation of Number Munchers (MECC, 1990).
 * Mechanics and tables were reverse engineered from original/NM.EXE and
 * original/NM.RES; see re/notes/reverse_engineering.md.
 */
#include <SDL2/SDL.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
#include <time.h>
#include "assets.h"

#define SCREEN_W 320
#define SCREEN_H 200
#define SCALE 2
#define ROWS 5
#define COLS 6
#define NCELLS (ROWS * COLS)

/* ---------- colours ---------- */
#define RGB(r,g,b) (((uint32_t)(r)<<16)|((uint32_t)(g)<<8)|(uint32_t)(b))
#define C_BLACK    RGB(0,0,0)
#define C_WHITE    RGB(255,255,255)
#define C_GRAY     RGB(160,160,160)
#define C_DGRAY    RGB(80,80,80)
#define C_BLUE     RGB(0,0,180)
#define C_DBLUE    RGB(0,0,70)
#define C_CYAN     RGB(0,220,220)
#define C_GREEN    RGB(0,220,0)
#define C_DGREEN   RGB(0,110,0)
#define C_YELLOW   RGB(255,220,0)
#define C_RED      RGB(230,30,30)
#define C_ORANGE   RGB(255,130,0)
#define C_MAGENTA  RGB(230,0,230)
#define C_BROWN    RGB(140,70,20)

static uint32_t fb[SCREEN_W * SCREEN_H];

static void putpx(int x, int y, uint32_t c) {
    if (x >= 0 && x < SCREEN_W && y >= 0 && y < SCREEN_H)
        fb[y * SCREEN_W + x] = c;
}
static void fill_rect(int x, int y, int w, int h, uint32_t c) {
    for (int yy = y; yy < y + h; yy++)
        for (int xx = x; xx < x + w; xx++)
            putpx(xx, yy, c);
}
static void draw_rect(int x, int y, int w, int h, uint32_t c) {
    for (int xx = x; xx < x + w; xx++) { putpx(xx, y, c); putpx(xx, y + h - 1, c); }
    for (int yy = y; yy < y + h; yy++) { putpx(x, yy, c); putpx(x + w - 1, yy, c); }
}
static void draw_char(int x, int y, int ch, uint32_t c, int scale) {
    if (ch < 32 || ch > 126) ch = '?';
    const unsigned char *g = nm_font[ch - 32];
    for (int row = 0; row < NM_FONT_H; row++) {
        unsigned char bits = g[row];
        for (int col = 0; col < NM_FONT_W; col++) {
            if (bits & (0x80 >> col)) {
                for (int sy = 0; sy < scale; sy++)
                    for (int sx = 0; sx < scale; sx++)
                        putpx(x + col * scale + sx, y + row * scale + sy, c);
            }
        }
    }
}
static int text_width(const char *s, int scale) {
    return (int)strlen(s) * NM_FONT_W * scale;
}
static void draw_text(int x, int y, const char *s, uint32_t c, int scale) {
    int cx = x;
    for (; *s; s++) {
        if (*s == '\n') { y += NM_FONT_H * scale; cx = x; continue; }
        draw_char(cx, y, (unsigned char)*s, c, scale);
        cx += NM_FONT_W * scale;
    }
}
static void draw_text_centered(int y, const char *s, uint32_t c, int scale) {
    draw_text((SCREEN_W - text_width(s, scale)) / 2, y, s, c, scale);
}

/* ---------- RNG ---------- */
static uint32_t rng_state = 0x12345678u;
static void seed_rng(void) { rng_state = (uint32_t)time(NULL) ^ 0x9e3779b9u; if (!rng_state) rng_state = 1; }
static uint32_t rnd32(void) {
    uint32_t x = rng_state;
    x ^= x << 13; x ^= x >> 17; x ^= x << 5;
    return rng_state = x;
}
/* Exclusive upper bound, matching the original random(lo, hi) helper. */
static int rand_range(int lo, int hi) {
    if (hi <= lo) return lo;
    return lo + (int)(rnd32() % (uint32_t)(hi - lo));
}
static double randf(void) { return (double)(rnd32() & 0xffffffu) / 16777216.0; }

/* ---------- content / difficulty tables ---------- */
typedef struct {
    int use, low, high, seq, other;
} ContentRow;

static const char *mode_names[6] = {
    "Multiples", "Factors", "Primes", "Equality", "Inequality", "Challenge"
};
static const char *mode_names_short[5] = {
    "Multiples", "Factors", "Primes", "Equality", "Inequality"
};

/* Reverse engineered from DS 0x1d1a, 11 presets x 6 rows x 5 words. */
static const ContentRow DIFFICULTY[11][6] = {
    {{0,2,5,1,5},{0,3,5,1,0},{0,2,25,0,0},{1,1,20,1,15},{1,1,10,1,3},{1,0,0,0,0}},
    {{1,2,5,1,5},{1,3,25,1,0},{0,2,25,0,0},{1,1,20,1,15},{1,1,20,1,3},{1,0,0,0,0}},
    {{1,2,9,1,5},{1,3,25,1,0},{0,2,50,0,0},{1,1,24,1,15},{1,1,20,1,3},{1,0,0,0,0}},
    {{1,2,9,2,9},{1,3,64,2,0},{0,2,50,0,0},{1,1,24,2,15},{1,1,20,2,7},{1,0,0,0,0}},
    {{1,2,9,2,9},{1,3,64,2,0},{0,2,50,0,0},{1,1,24,2,15},{1,1,24,2,15},{1,0,0,0,0}},
    {{1,2,11,2,13},{1,3,81,2,0},{1,2,50,0,0},{1,1,50,2,15},{1,1,24,2,15},{1,0,0,0,0}},
    {{1,2,11,2,13},{1,3,81,2,0},{1,2,50,0,0},{1,1,50,2,15},{1,1,50,2,15},{1,0,0,0,0}},
    {{1,2,12,2,13},{1,3,99,2,0},{1,2,99,0,0},{1,1,50,2,15},{1,1,50,2,15},{1,0,0,0,0}},
    {{1,2,12,2,18},{1,3,99,2,0},{1,2,99,0,0},{1,1,50,2,15},{1,1,50,2,15},{1,0,0,0,0}},
    {{1,2,20,2,20},{1,3,99,2,0},{1,2,199,0,0},{1,1,50,2,15},{1,1,50,2,15},{1,0,0,0,0}},
    {{1,2,20,2,50},{1,3,99,2,0},{1,2,199,0,0},{1,1,50,2,15},{1,1,50,2,15},{1,0,0,0,0}}
};
static const char *difficulty_names[11] = {
    " 3rd Grade Easy ", " 3rd Grade Advanced ", " 4th Grade Easy ",
    " 4th Grade Advanced ", " 5th Grade Easy ", " 5th Grade Advanced ",
    " 6th Grade Easy ", " 6th Grade Advanced ", " 7th Grade Easy ",
    " 7th Grade Advanced ", " 8th Grade and Above "
};
static const int TROGGLE_COUNT[12] = {1,1,1,2,2,2,2,3,3,3,3,3};
static const int TROGGLE_SPEED[12] = {300,300,270,270,240,210,180,150,120,90,60,30};
static const int SPECIES_WEIGHTS[11][5] = {
    {100,0,0,0,0}, {90,0,10,0,0}, {80,0,10,10,0}, {70,10,10,10,0},
    {60,10,10,10,10}, {50,15,10,15,10}, {45,15,15,15,10},
    {40,15,15,15,15}, {35,15,20,15,15}, {30,15,20,20,15},
    {25,20,20,20,15}
};
static const int PRIMES[46] = {
    2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,
    97,101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,
    181,191,193,197,199
};
static const int POINTS_TABLE[16] = {5,5,5,10,15,20,25,30,35,40,45,50,55,60,65,70};
static const char *SPECIES_NAMES[6] = {"", "Trogglus normalus", "Trogglus laborus",
    "Trogglus timidus", "Trogglus assistus", "Trogglus smarticus"};

/* ---------- persistent-ish state ---------- */
static ContentRow content[6];
static int difficulty = 1;
static int sound_on = 1;

typedef struct { char name[32]; uint32_t score; } HofEntry;
#define HOF_MAX 5
static HofEntry hof[6][HOF_MAX];
static int hof_count[6];

/* ---------- game state ---------- */
typedef enum {
    ST_MENU, ST_PLAY_SELECT, ST_HALL, ST_INFO, ST_OPTIONS, ST_OPTIONS_DIFF,
    ST_OPTIONS_CONTENT, ST_OPTIONS_ERASE, ST_GAME, ST_NAME_ENTRY
} AppState;

static AppState state = ST_MENU;
static int menu_sel = 0;
static int sub_sel = 0;
static int info_page = 0;
static int opt_sel = 0;
static int content_row = 0, content_col = 0;
static int hall_mode = 0;
static int erase_confirm = 0;
static char name_input[32];
static int name_len = 0;

/* targets / ranges */
static int low_r[5], high_r[5];
static int target[5];
static int max_mult = 5;
static int ops_eq = 15, ops_ineq = 15;
static int prime_max_idx = -1, prime_high_idx = 0;
static int ineq_rel = 0; /* 0 <, 1 !=, 2 > */

/* board */
static int cell_value[NCELLS];
static int cell_result[NCELLS];
static int cell_op[NCELLS];
static int cell_a[NCELLS], cell_b[NCELLS];
static char cell_text[NCELLS][8];
static unsigned char safe_zone[NCELLS];
static unsigned char eaten[NCELLS];

/* player/game */
static int selected_mode = 0; /* 0..5, 5 = challenge */
static int game_mode = 0;     /* 0..4 actual current board mode */
static int level = 1;
static int diff_index = 0;
static uint32_t score = 0;
static int lives = 3;
static int paused = 0;
static int quit_confirm = 0;
static double level_complete_timer = 0.0;
static double message_timer = 0.0;
static char message[64] = "";
static double respawn_timer = 0.0;
static int game_over_pending = 0;

/* muncher */
static int m_cell = 0;
static int m_target = -1;
static double m_progress = 1.0;
static double m_sx = 0, m_sy = 0, m_tx = 0, m_ty = 0;
static double m_px = 0, m_py = 0;
static double munch_anim = 0.0;
static int munch_pending_cell = -1;
static int munch_pending_value = 0;
static int munch_pending_result = 0;
static int input_dir = -1;

/* troggles */
typedef struct {
    int active;
    int species;
    int dir;
    int cell;
    int target;
    int waiting;
    double wait_timer;
    double move_duration;
    double progress;
    double sx, sy, tx, ty;
    double px, py;
} Troggle;
#define MAX_TROGGLES 3
static Troggle troggles[MAX_TROGGLES];

/* layout helpers */
static int cell_col(int c) { return c % COLS; }
static int cell_row(int c) { return c / COLS; }
static int cell_left(int c) { return 20 + cell_col(c) * 48; }
static int cell_top(int c) { return 28 + cell_row(c) * 30; }
static double cell_cx(int c) { return cell_left(c) + 21.0; }
static double cell_cy(int c) { return cell_top(c) + 12.0; }
static int grid_center_x(int col) { return 20 + col * 48 + 21; }
static int grid_center_y(int row) { return 28 + row * 30 + 12; }

/* ---------- helpers ---------- */
static int is_prime(int n) {
    if (n < 2) return 0;
    for (int i = 2; i * i <= n; i++) if (n % i == 0) return 0;
    return 1;
}
static void content_to_ranges(void) {
    for (int i = 0; i < 5; i++) {
        low_r[i] = content[i].low;
        high_r[i] = content[i].high;
        if (low_r[i] < 0) low_r[i] = 0;
        if (high_r[i] < low_r[i]) high_r[i] = low_r[i];
    }
    max_mult = content[0].other;
    if (max_mult < 3) max_mult = 3;
    if (max_mult > 50) max_mult = 50;
    ops_eq = content[3].other & 15;
    ops_ineq = content[4].other & 15;
    if (!ops_eq) ops_eq = 1;
    if (!ops_ineq) ops_ineq = 1;
}
static void init_targets(void) {
    content_to_ranges();
    target[0] = low_r[0] - 1;
    target[1] = low_r[1] - 1;
    target[3] = low_r[3] - 1;
    target[4] = low_r[4] - 1;
    prime_high_idx = 0;
    for (int i = 0; i < 46; i++) if (PRIMES[i] <= high_r[2]) prime_high_idx = i;
    prime_max_idx = -1;
    for (int i = 0; i < 46; i++) {
        if (PRIMES[i] <= low_r[2]) prime_max_idx = i - 1;
        else break;
    }
    if (prime_high_idx < 0) prime_high_idx = 0;
}
static int pick_new_target(int cur, int lo, int hi) {
    if (hi <= lo) return lo;
    int v = cur;
    for (int tries = 0; tries < 100 && v == cur; tries++)
        v = rand_range(lo, hi + 1);
    if (v == cur) v = (cur + 1 <= hi) ? cur + 1 : lo;
    return v;
}
static void advance_targets(void) {
    for (int m = 0; m < 5; m++) {
        if (m == 2) continue;
        int lo = low_r[m], hi = high_r[m];
        if (lo > hi) { int t = lo; lo = hi; hi = t; }
        if (content[m].seq == 1) {
            target[m]++;
            if (target[m] < lo || target[m] > hi) target[m] = lo;
        } else {
            target[m] = pick_new_target(target[m], lo, hi);
        }
    }
    if (prime_max_idx < prime_high_idx) prime_max_idx++;
    if (prime_max_idx < 0) prime_max_idx = 0;
    if (prime_max_idx > prime_high_idx) prime_max_idx = prime_high_idx;
}

/* divisors descending including target and 1 */
static int make_divisors(int n, int *out) {
    int cnt = 0;
    if (n <= 0) { out[cnt++] = 1; return cnt; }
    out[cnt++] = n;
    for (int d = n - 1; d >= 2; d--) if (n % d == 0) out[cnt++] = d;
    if (n != 1) out[cnt++] = 1;
    return cnt;
}

/* Generate operands for an expression equal to T using an enabled op. */
static void gen_expr_equal(int T, int opmask, int *a, int *b, int *op) {
    if (T < 0) T = 0;
    int enabled[4], n = 0;
    for (int i = 0; i < 4; i++) if (opmask & (1 << i)) enabled[n++] = i;
    if (n == 0) { enabled[0] = 0; n = 1; }
    *op = enabled[rand_range(0, n)];
    int aa = 0, bb = 0;
    switch (*op) {
    case 0: { /* addition: one addend at most 9 */
        int lim = T > 9 ? 9 : T;
        aa = rand_range(0, lim + 1);
        bb = T - aa;
        if (rand_range(0, 2) == 0) { int t = aa; aa = bb; bb = t; }
        break;
    }
    case 1: { /* subtraction */
        bb = rand_range(0, 10);
        aa = T + bb;
        break;
    }
    case 2: { /* multiplication */
        int divs[64]; int cnt = make_divisors(T, divs);
        aa = divs[rand_range(0, cnt)];
        bb = (aa != 0) ? T / aa : 1;
        if (rand_range(0, 2) == 0) { int t = aa; aa = bb; bb = t; }
        break;
    }
    default: { /* division */
        int lim = T > 0 ? 100 / T : 9;
        if (lim > 9) lim = 9;
        if (lim < 1) lim = 1;
        bb = rand_range(1, lim + 1);
        aa = T * bb;
        break;
    }
    }
    *a = aa; *b = bb;
}

static void set_expr_text(int cell) {
    char opch = "+-*/"[cell_op[cell] & 3];
    snprintf(cell_text[cell], sizeof(cell_text[cell]), "%d%c%d",
             cell_a[cell], opch, cell_b[cell]);
}
static void set_num_text(int cell, int n) {
    snprintf(cell_text[cell], sizeof(cell_text[cell]), "%d", n);
}

static int delta_choice(void) {
    static const int d[5] = {1, 2, 3, 4, 10};
    return d[rand_range(0, 5)];
}

/* Generate a result satisfying or violating the inequality relation. */
static int gen_ineq_result(int T, int rel, int want_valid) {
    int less_ok = (rel == 0), neq_ok = (rel == 1), greater_ok = (rel == 2);
    if (want_valid) {
        if (neq_ok) {
            if (rand_range(0, 2) == 0) less_ok = 1; else greater_ok = 1;
        }
        if (less_ok) {
            if (T < 11) {
                int t = T > 4 ? 4 : T;
                int delta = rand_range(0, (t > 0 ? t - 1 : 0)) + 1;
                int r = T - delta;
                if (r < 0) r = 0;
                return r;
            }
            int r = T - delta_choice();
            if (r < 0) r = 0;
            return r;
        }
        if (greater_ok) {
            if (T < 11) {
                int t = T > 4 ? 4 : T;
                if (t < 1) t = 1;
                int delta = rand_range(1, t + 1);
                return T + delta;
            }
            return T + delta_choice();
        }
        return T + 1;
    } else {
        /* invalid result */
        if (rel == 0) { /* Less Than: pick >= T */
            int r = T + rand_range(0, 5);
            if (r == T + 4) r = T + 10;
            return r;
        } else if (rel == 1) { /* Not Equal: pick == T */
            return T;
        } else { /* Greater Than: pick <= T */
            if (T < 11) {
                int r = T - rand_range(0, (T > 0 ? T : 0));
                if (r < 0) r = 0;
                return r;
            }
            int r = T - delta_choice();
            if (r < 0) r = 0;
            return r;
        }
    }
}

static void gen_cell(int cell) {
    cell_value[cell] = 0;
    cell_result[cell] = 0;
    cell_op[cell] = 0; cell_a[cell] = 0; cell_b[cell] = 0;
    cell_text[cell][0] = 0;
    int correct = rand_range(0, 2) == 1;
    if (game_mode == 0) {
        int T = target[0];
        if (T < 1) T = 1;
        if (correct) {
            int v = T * rand_range(1, max_mult + 1);
            cell_value[cell] = v;
            cell_result[cell] = v;
            set_num_text(cell, v);
        } else {
            int maxn = T * max_mult;
            if (maxn < 2) maxn = 2;
            int n = rand_range(1, maxn + 1);
            int tries = 0;
            while ((n % T == 0) && tries++ < 1000) n = rand_range(1, maxn + 1);
            if (n % T == 0) n = T + 1;
            cell_value[cell] = -n;
            cell_result[cell] = n;
            set_num_text(cell, n);
        }
    } else if (game_mode == 1) {
        int T = target[1];
        if (T < 1) T = 1;
        int divs[64]; int cnt = make_divisors(T, divs);
        if (correct) {
            int v = divs[rand_range(0, cnt)];
            cell_value[cell] = v;
            cell_result[cell] = v;
            set_num_text(cell, v);
        } else {
            int n = -1;
            for (int tries = 0; tries < 200; tries++) {
                if (cnt >= 2) {
                    int i = rand_range(0, cnt - 1);
                    int gap = divs[i] - divs[i + 1] - 1;
                    if (gap > 0) { n = divs[i + 1] + 1 + rand_range(0, gap); break; }
                }
                int cand = rand_range(1, T + 10);
                if (T % cand != 0) { n = cand; break; }
            }
            if (n < 1) n = T + 1;
            cell_value[cell] = -n;
            cell_result[cell] = n;
            set_num_text(cell, n);
        }
    } else if (game_mode == 2) {
        int maxi = prime_max_idx;
        if (maxi < 0) maxi = 0;
        if (maxi > 45) maxi = 45;
        if (correct) {
            int v = PRIMES[rand_range(0, maxi + 1)];
            cell_value[cell] = v;
            cell_result[cell] = v;
            set_num_text(cell, v);
        } else {
            int n = -1;
            if (maxi < 3) {
                if (maxi < 2) n = 1;
                else {
                    int r = rand_range(0, 2);
                    n = r == 0 ? 1 : 4;
                }
            } else {
                int limit = PRIMES[maxi];
                for (int tries = 0; tries < 200; tries++) {
                    int cand = rand_range(1, limit + 1);
                    if (!is_prime(cand)) { n = cand; break; }
                }
                if (n < 1) n = 1;
            }
            cell_value[cell] = -n;
            cell_result[cell] = n;
            set_num_text(cell, n);
        }
    } else if (game_mode == 3) {
        int T = target[3];
        if (T < 0) T = 0;
        if (correct) {
            gen_expr_equal(T, ops_eq, &cell_a[cell], &cell_b[cell], &cell_op[cell]);
            cell_value[cell] = 1;
            cell_result[cell] = T;
        } else {
            int dT = T;
            if (T == 1) {
                dT = T + delta_choice();
            } else if (rand_range(0, 2) == 0) {
                if (T < 11) {
                    int t = T > 4 ? 4 : T;
                    int d = rand_range(0, (t > 0 ? t - 1 : 0)) + 1;
                    dT = T - d;
                    if (dT < 0) dT = 0;
                } else {
                    dT = T - delta_choice();
                    if (dT < 0) dT = 0;
                }
            } else {
                dT = T + delta_choice();
            }
            if (dT == T) dT = T + 1;
            gen_expr_equal(dT, ops_eq, &cell_a[cell], &cell_b[cell], &cell_op[cell]);
            cell_value[cell] = -1;
            cell_result[cell] = dT;
        }
        set_expr_text(cell);
    } else {
        int T = target[4];
        if (T < 0) T = 0;
        int R = gen_ineq_result(T, ineq_rel, correct);
        gen_expr_equal(R, ops_ineq, &cell_a[cell], &cell_b[cell], &cell_op[cell]);
        cell_value[cell] = correct ? 1 : -1;
        cell_result[cell] = R;
        set_expr_text(cell);
    }
}

/* ---------- troggles ---------- */
static void troggle_init(Troggle *t) {
    memset(t, 0, sizeof(*t));
    t->active = 1;
    const int *w = SPECIES_WEIGHTS[diff_index < 0 ? 0 : (diff_index > 10 ? 10 : diff_index)];
    int r = rand_range(0, 100), sum = 0, sp = 5;
    for (int i = 0; i < 5; i++) {
        sum += w[i];
        if (r < sum) { sp = i + 1; break; }
    }
    t->species = sp;
    int mode = rand_range(0, 4);
    int row = 0, col = 0, trow = 0, tcol = 0;
    if (mode == 0) { col = rand_range(0, 6); row = 5; trow = 4; tcol = col; t->dir = 0; }
    else if (mode == 1) { row = rand_range(0, 5); col = -1; trow = row; tcol = 0; t->dir = 1; }
    else if (mode == 2) { col = rand_range(0, 6); row = -1; trow = 0; tcol = col; t->dir = 2; }
    else { row = rand_range(0, 5); col = 6; trow = row; tcol = 5; t->dir = 3; }
    int target = trow * COLS + tcol;
    int tries = 0;
    while (safe_zone[target] && tries++ < 50) {
        /* try another spawn lane */
        mode = rand_range(0, 4);
        if (mode == 0) { col = rand_range(0, 6); row = 5; trow = 4; tcol = col; t->dir = 0; }
        else if (mode == 1) { row = rand_range(0, 5); col = -1; trow = row; tcol = 0; t->dir = 1; }
        else if (mode == 2) { col = rand_range(0, 6); row = -1; trow = 0; tcol = col; t->dir = 2; }
        else { row = rand_range(0, 5); col = 6; trow = row; tcol = 5; t->dir = 3; }
        target = trow * COLS + tcol;
    }
    t->cell = -1;
    t->target = target;
    t->sx = grid_center_x(col);
    t->sy = grid_center_y(row);
    t->tx = grid_center_x(tcol);
    t->ty = grid_center_y(trow);
    t->px = t->sx; t->py = t->sy;
    t->progress = 0.0;
    int spd = TROGGLE_SPEED[diff_index < 0 ? 0 : (diff_index > 11 ? 11 : diff_index)];
    t->waiting = 1;
    t->wait_timer = (spd + rand_range(0, 90)) / 60.0;
    t->move_duration = 0.12 + (spd / 300.0) * 0.25;
}
static void start_troggle_move(Troggle *t, int newdir) {
    int c = t->cell;
    int r = cell_row(c), col = cell_col(c);
    int nr = r, nc = col;
    if (newdir == 0) nr--; else if (newdir == 1) nc++; else if (newdir == 2) nr++; else nc--;
    int target = nr * COLS + nc;
    t->dir = newdir;
    t->target = target;
    t->sx = t->px; t->sy = t->py;
    t->tx = grid_center_x(nc);
    t->ty = grid_center_y(nr);
    t->progress = 0.0;
    int spd = TROGGLE_SPEED[diff_index < 0 ? 0 : (diff_index > 11 ? 11 : diff_index)];
    t->move_duration = 0.12 + (spd / 300.0) * 0.25;
    t->waiting = 0;
}
static int valid_troggle_cell(int c) {
    if (c < 0 || c >= NCELLS) return 0;
    if (safe_zone[c]) return 0;
    return 1;
}
static void choose_troggle_next(Troggle *t) {
    int c = t->cell;
    if (c < 0) {
        /* should not happen */
        t->waiting = 1; t->wait_timer = 0.5; return;
    }
    int dir = t->dir;
    int tr = cell_row(c), tc = cell_col(c);
    double tx = cell_cx(c), ty = cell_cy(c);
    double mx = m_px, my = m_py;
    double dx = mx - tx, dy = my - ty;
    int toward;
    if (fabs(dx) > fabs(dy)) toward = dx > 0 ? 1 : 3;
    else toward = dy > 0 ? 2 : 0;
    double dist = fmax(fabs(dx), fabs(dy));
    if (t->species == 2 || t->species == 4) {
        int r = rand_range(0, 10);
        if (r == 0) dir = (dir + 3) % 4;
        else if (r == 1) dir = (dir + 1) % 4;
    } else if (t->species == 3) {
        if (dist <= 96.0) dir = (toward + 2) % 4;
        else {
            int r = rand_range(0, 10);
            if (r == 0) dir = (dir + 3) % 4;
            else if (r == 1) dir = (dir + 1) % 4;
        }
    } else if (t->species == 5) {
        if (dist <= 96.0) dir = toward;
        else if (dist <= 192.0 && rand_range(0, 2) == 0) dir = toward;
    }
    int nr = tr, nc = tc;
    for (int tries = 0; tries < 8; tries++) {
        nr = tr; nc = tc;
        if (dir == 0) nr--; else if (dir == 1) nc++; else if (dir == 2) nr++; else nc--;
        int target = nr * COLS + nc;
        if (valid_troggle_cell(target)) {
            start_troggle_move(t, dir);
            return;
        }
        if (t->species == 1) {
            /* straight species: turn to another direction if blocked */
            dir = (dir + 1) % 4;
        } else {
            dir = rand_range(0, 4);
        }
    }
    /* completely boxed in: wait briefly */
    t->waiting = 1; t->wait_timer = 0.2;
}

/* ---------- scoring / death / level ---------- */
static void set_message(const char *s, double t) {
    snprintf(message, sizeof(message), "%s", s);
    message_timer = t;
}
static void add_score(int pts) {
    uint32_t old = score;
    score += (uint32_t)pts;
    if (score >= 1000000u) {
        score = 1000000u;
        game_over_pending = 1;
        return;
    }
    if (old < 1000u && score >= 1000u) {
        lives++;
    } else if ((old / 10000u) != (score / 10000u)) {
        lives++;
    }
}
static int any_correct_left(void) {
    for (int i = 0; i < NCELLS; i++)
        if (cell_value[i] > 0) return 1;
    return 0;
}
static int pick_inner_cell(void) {
    int col = rand_range(0, 4) + 1;
    int row = rand_range(0, 3) + 1;
    return row * COLS + col;
}
static void place_muncher(int cell) {
    m_cell = cell;
    m_target = -1;
    m_progress = 1.0;
    m_px = m_tx = m_sx = cell_cx(cell);
    m_py = m_ty = m_sy = cell_cy(cell);
    munch_anim = 0.0;
    munch_pending_cell = -1;
    input_dir = -1;
}
static void next_level(void) {
    level++;
    if (diff_index < 11) diff_index++;
    if (selected_mode == 5) {
        int enabled[5], n = 0;
        for (int i = 0; i < 5; i++) if (content[i].use) enabled[n++] = i;
        if (n == 0) game_mode = rand_range(0, 5);
        else game_mode = enabled[rand_range(0, n)];
    }
    advance_targets();
    if (game_mode == 4) {
        if (target[4] == 1) ineq_rel = 2;
        else ineq_rel = rand_range(0, 3);
    }
    /* generate board until >= 2 correct cells */
    int correct_count = 0;
    int attempts = 0;
    do {
        correct_count = 0;
        for (int i = 0; i < NCELLS; i++) {
            gen_cell(i);
            if (cell_value[i] > 0) correct_count++;
        }
        attempts++;
    } while (correct_count < 2 && attempts < 100);
    memset(safe_zone, 0, sizeof(safe_zone));
    memset(eaten, 0, sizeof(eaten));
    int start = pick_inner_cell();
    cell_value[start] = 0;
    cell_text[start][0] = 0;
    cell_result[start] = 0;
    /* safe zones: levels/difficulty 0..2 have one */
    int safe_count = (diff_index <= 2) ? 1 : 0;
    for (int s = 0; s < safe_count; s++) {
        for (int tries = 0; tries < 100; tries++) {
            int c = rand_range(0, NCELLS);
            if (!safe_zone[c] && c != start) { safe_zone[c] = 1; break; }
        }
    }
    place_muncher(start);
    int nt = TROGGLE_COUNT[diff_index < 0 ? 0 : (diff_index > 11 ? 11 : diff_index)];
    for (int i = 0; i < MAX_TROGGLES; i++) {
        if (i < nt) troggle_init(&troggles[i]);
        else { troggles[i].active = 0; memset(&troggles[i], 0, sizeof(Troggle)); }
    }
    paused = 0;
    quit_confirm = 0;
    level_complete_timer = 0.0;
    respawn_timer = 0.0;
    game_over_pending = 0;
    set_message("", 0.0);
}
static void start_new_game(int mode) {
    selected_mode = mode;
    content_to_ranges();
    init_targets();
    score = 0;
    lives = 3;
    level = 0;
    diff_index = -1;
    if (selected_mode != 5) game_mode = selected_mode;
    next_level();
    state = ST_GAME;
}

/* ---------- hall of fame ---------- */
static void load_hof(void) {
    memset(hof, 0, sizeof(hof));
    memset(hof_count, 0, sizeof(hof_count));
    FILE *f = fopen("nm_hof.txt", "r");
    if (!f) return;
    char line[128];
    while (fgets(line, sizeof(line), f)) {
        int m; unsigned int sc; char nm[32];
        if (sscanf(line, "%d %u %31[^\n]", &m, &sc, nm) == 3) {
            if (m >= 0 && m < 6 && hof_count[m] < HOF_MAX) {
                strncpy(hof[m][hof_count[m]].name, nm, 31);
                hof[m][hof_count[m]].name[31] = 0;
                hof[m][hof_count[m]].score = sc;
                hof_count[m]++;
            }
        }
    }
    fclose(f);
}
static void save_hof(void) {
    FILE *f = fopen("nm_hof.txt", "w");
    if (!f) return;
    for (int m = 0; m < 6; m++)
        for (int i = 0; i < hof_count[m]; i++)
            fprintf(f, "%d %u %s\n", m, hof[m][i].score, hof[m][i].name);
    fclose(f);
}
static int hof_qualifies(int mode, uint32_t sc) {
    if (sc == 0) return 0;
    if (hof_count[mode] < HOF_MAX) return 1;
    return sc > hof[mode][hof_count[mode] - 1].score;
}
static void hof_insert(int mode, const char *nm, uint32_t sc) {
    int pos = 0;
    while (pos < hof_count[mode] && hof[mode][pos].score >= sc) pos++;
    if (pos >= HOF_MAX) return;
    if (hof_count[mode] < HOF_MAX) hof_count[mode]++;
    for (int i = hof_count[mode] - 1; i > pos; i--) hof[mode][i] = hof[mode][i - 1];
    strncpy(hof[mode][pos].name, nm, 31);
    hof[mode][pos].name[31] = 0;
    hof[mode][pos].score = sc;
    save_hof();
}

/* ---------- input/update helpers ---------- */
static const char *mode_rule_string(void) {
    static char buf[48];
    if (game_mode == 0) snprintf(buf, sizeof(buf), "Multiples of %d", target[0]);
    else if (game_mode == 1) snprintf(buf, sizeof(buf), "Factors of %d", target[1]);
    else if (game_mode == 2) snprintf(buf, sizeof(buf), "Prime Numbers");
    else if (game_mode == 3) snprintf(buf, sizeof(buf), "Equals %d", target[3]);
    else {
        const char *rel = ineq_rel == 0 ? "Less Than" : (ineq_rel == 1 ? "Not Equal to" : "Greater Than");
        snprintf(buf, sizeof(buf), "%s %d", rel, target[4]);
    }
    return buf;
}
static void respawn_muncher(void) {
    int c = pick_inner_cell();
    for (int tries = 0; tries < 100; tries++) {
        int cand = pick_inner_cell();
        if (cell_value[cand] == 0) { c = cand; break; }
    }
    place_muncher(c);
}
static void kill_muncher(int wrong) {
    lives--;
    if (wrong) {
        char buf[64];
        int v = munch_pending_result;
        if (game_mode == 0) snprintf(buf, sizeof(buf), "%d is not a multiple of %d", v, target[0]);
        else if (game_mode == 1) snprintf(buf, sizeof(buf), "%d is not a factor of %d", v, target[1]);
        else if (game_mode == 2) snprintf(buf, sizeof(buf), "The number \"%d\" is not prime.", v);
        else if (game_mode == 3) snprintf(buf, sizeof(buf), "That expression is not equal to %d.", target[3]);
        else {
            const char *rel = ineq_rel == 0 ? "less than" : (ineq_rel == 1 ? "not equal to" : "greater than");
            snprintf(buf, sizeof(buf), "That expression is not %s %d.", rel, target[4]);
        }
        set_message(buf, 2.2);
    } else {
        set_message("Caught by a Troggle!", 1.2);
    }
    if (lives < 0) {
        game_over_pending = 1;
        respawn_timer = 1.5;
    } else {
        respawn_timer = 0.8;
    }
}
static void finish_munch(void) {
    int val = munch_pending_value;
    int res = munch_pending_result;
    (void)res;
    if (val > 0) {
        int pts = (level <= 16 && level >= 1) ? POINTS_TABLE[level - 1] : 75;
        add_score(pts);
        if (game_over_pending) {
            set_message("Perfect score!", 1.5);
            return;
        }
        if (!any_correct_left()) {
            set_message("Level Complete!", 1.0);
            level_complete_timer = 1.0;
        }
    } else if (val < 0) {
        kill_muncher(1);
    }
}
static void handle_game_key(SDL_Keycode key) {
    if (quit_confirm) {
        if (key == SDLK_y) { state = ST_MENU; menu_sel = 0; quit_confirm = 0; }
        else if (key == SDLK_n || key == SDLK_ESCAPE) quit_confirm = 0;
        return;
    }
    if (key == SDLK_ESCAPE) { quit_confirm = 1; return; }
    if (key == SDLK_RETURN) { paused = !paused; return; }
    if (paused) return;
    if (respawn_timer > 0.0 || level_complete_timer > 0.0 || game_over_pending) return;
    int dir = -1;
    switch (key) {
    case SDLK_UP: case SDLK_i: case SDLK_a: dir = 0; break;
    case SDLK_RIGHT: case SDLK_k: dir = 1; break;
    case SDLK_DOWN: case SDLK_m: case SDLK_z: dir = 2; break;
    case SDLK_LEFT: case SDLK_j: dir = 3; break;
    case SDLK_SPACE:
        if (m_target == -1 && munch_anim <= 0.0) {
            int c = m_cell;
            if (cell_value[c] != 0) {
                munch_pending_cell = c;
                munch_pending_value = cell_value[c];
                munch_pending_result = cell_result[c];
                cell_value[c] = 0;
                cell_text[c][0] = 0;
                eaten[c] = 1;
                munch_anim = 0.22;
            }
        }
        return;
    default: return;
    }
    if (munch_anim > 0.0) return;
    if (m_target != -1) { input_dir = dir; return; }
    int r = cell_row(m_cell), c = cell_col(m_cell);
    int nr = r, nc = c;
    if (dir == 0) nr--; else if (dir == 1) nc++; else if (dir == 2) nr++; else nc--;
    if (nr < 0 || nr >= ROWS || nc < 0 || nc >= COLS) return;
    int tgt = nr * COLS + nc;
    m_target = tgt;
    m_progress = 0.0;
    m_sx = m_px; m_sy = m_py;
    m_tx = cell_cx(tgt); m_ty = cell_cy(tgt);
}

static int troggle_catches_muncher(void) {
    if (m_cell < 0) return 0;
    if (safe_zone[m_cell]) return 0; /* troggles never enter safe zones */
    for (int i = 0; i < MAX_TROGGLES; i++) {
        Troggle *t = &troggles[i];
        if (!t->active) continue;
        if (t->cell == m_cell || t->target == m_cell) {
            double dx = fabs(t->px - m_px), dy = fabs(t->py - m_py);
            if (dx < 24.0 && dy < 16.0) return 1;
        }
    }
    return 0;
}

static void update_game(double dt) {
    if (paused || quit_confirm) return;
    if (message_timer > 0) message_timer -= dt;
    if (level_complete_timer > 0) {
        level_complete_timer -= dt;
        if (level_complete_timer <= 0) {
            next_level();
        }
        return;
    }
    if (game_over_pending) {
        if (respawn_timer > 0) respawn_timer -= dt;
        if (respawn_timer <= 0) {
            if (hof_qualifies(selected_mode, score)) {
                name_input[0] = 0; name_len = 0;
                state = ST_NAME_ENTRY;
                SDL_StartTextInput();
            } else {
                state = ST_MENU; menu_sel = 0;
            }
            return;
        }
    }
    if (respawn_timer > 0) {
        respawn_timer -= dt;
        if (respawn_timer <= 0 && !game_over_pending) respawn_muncher();
        return;
    }
    if (munch_anim > 0) {
        munch_anim -= dt;
        if (munch_anim <= 0) {
            munch_anim = 0;
            finish_munch();
        }
    }
    /* muncher movement */
    if (m_target != -1) {
        double dur = 0.11;
        m_progress += dt / dur;
        if (m_progress >= 1.0) {
            m_progress = 1.0;
            m_cell = m_target;
            m_target = -1;
            m_px = m_tx; m_py = m_ty;
            if (input_dir >= 0) {
                int d = input_dir; input_dir = -1;
                if (munch_anim <= 0 && respawn_timer <= 0 && !game_over_pending) {
                    int r = cell_row(m_cell), c = cell_col(m_cell);
                    int nr = r, nc = c;
                    if (d == 0) nr--; else if (d == 1) nc++; else if (d == 2) nr++; else nc--;
                    if (nr >= 0 && nr < ROWS && nc >= 0 && nc < COLS) {
                        int tgt = nr * COLS + nc;
                        m_target = tgt; m_progress = 0; m_sx = m_px; m_sy = m_py;
                        m_tx = cell_cx(tgt); m_ty = cell_cy(tgt);
                    }
                }
            }
        } else {
            m_px = m_sx + (m_tx - m_sx) * m_progress;
            m_py = m_sy + (m_ty - m_sy) * m_progress;
        }
    }
    if (troggle_catches_muncher() && munch_anim <= 0 && respawn_timer <= 0 && !game_over_pending) {
        kill_muncher(0);
        return;
    }
    /* troggles */
    for (int i = 0; i < MAX_TROGGLES; i++) {
        Troggle *t = &troggles[i];
        if (!t->active) continue;
        if (t->waiting) {
            t->wait_timer -= dt;
            if (t->wait_timer <= 0) {
                t->waiting = 0;
                if (t->cell < 0) {
                    /* spawn move already set up */
                } else {
                    choose_troggle_next(t);
                }
            }
            continue;
        }
        if (t->target < 0) { choose_troggle_next(t); continue; }
        t->progress += dt / t->move_duration;
        if (t->progress >= 1.0) {
            t->progress = 1.0;
            t->px = t->tx; t->py = t->ty;
            int arrived = t->target;
            t->cell = arrived;
            t->target = -1;
            /* species effects on cells */
            if (arrived >= 0 && arrived < NCELLS) {
                if (t->species == 2) { /* Worker refreshes a number */
                    if (cell_value[arrived] != 0) gen_cell(arrived);
                } else if (t->species == 4) { /* Helper eats a cell */
                    cell_value[arrived] = 0;
                    cell_text[arrived][0] = 0;
                    eaten[arrived] = 1;
                }
            }
            if (troggle_catches_muncher() && munch_anim <= 0 && respawn_timer <= 0 && !game_over_pending) {
                kill_muncher(0);
                return;
            }
            choose_troggle_next(t);
        } else {
            t->px = t->sx + (t->tx - t->sx) * t->progress;
            t->py = t->sy + (t->ty - t->sy) * t->progress;
        }
    }
}

/* ---------- drawing ---------- */
static void draw_pacman(double cx, double cy, double anim, uint32_t col) {
    int r = 10;
    int mouth = (int)(anim * 12.0) & 1;
    for (int y = -r; y <= r; y++) {
        for (int x = -r; x <= r; x++) {
            if (x * x + y * y > r * r) continue;
            if (mouth && x > 0 && y > -3 && y < 3) continue;
            putpx((int)cx + x, (int)cy + y, col);
        }
    }
    putpx((int)cx - 3, (int)cy - 4, C_BLACK);
    putpx((int)cx - 3, (int)cy - 3, C_BLACK);
}
static void draw_troggle(double cx, double cy, int species) {
    uint32_t col = C_RED;
    if (species == 2) col = C_ORANGE;
    else if (species == 3) col = C_CYAN;
    else if (species == 4) col = C_GREEN;
    else if (species == 5) col = C_MAGENTA;
    int r = 9;
    for (int y = -r; y <= r; y++) {
        for (int x = -r; x <= r; x++) {
            if (x * x + y * y > r * r) continue;
            putpx((int)cx + x, (int)cy + y, col);
        }
    }
    fill_rect((int)cx - 5, (int)cy - 3, 3, 3, C_WHITE);
    fill_rect((int)cx + 2, (int)cy - 3, 3, 3, C_WHITE);
    putpx((int)cx - 4, (int)cy - 2, C_BLACK);
    putpx((int)cx + 3, (int)cy - 2, C_BLACK);
    /* feet */
    fill_rect((int)cx - 7, (int)cy + 7, 4, 3, col);
    fill_rect((int)cx + 3, (int)cy + 7, 4, 3, col);
}
static void draw_board(void) {
    for (int c = 0; c < NCELLS; c++) {
        int x = cell_left(c), y = cell_top(c), w = 42, h = 24;
        uint32_t bg = (cell_value[c] == 0) ? RGB(20,20,40) : C_DBLUE;
        fill_rect(x, y, w, h, bg);
        draw_rect(x, y, w, h, C_BLUE);
        if (safe_zone[c]) {
            /* small markers in each corner */
            uint32_t sc = C_CYAN;
            fill_rect(x + 2, y + 2, 4, 1, sc); fill_rect(x + 2, y + 2, 1, 4, sc);
            fill_rect(x + w - 6, y + 2, 4, 1, sc); fill_rect(x + w - 3, y + 2, 1, 4, sc);
            fill_rect(x + 2, y + h - 3, 4, 1, sc); fill_rect(x + 2, y + h - 6, 1, 4, sc);
            fill_rect(x + w - 6, y + h - 3, 4, 1, sc); fill_rect(x + w - 3, y + h - 6, 1, 4, sc);
        }
        if (cell_value[c] != 0) {
            int tw = text_width(cell_text[c], 1);
            uint32_t tc = (cell_value[c] > 0) ? C_YELLOW : C_WHITE;
            draw_text(x + (w - tw) / 2, y + (h - NM_FONT_H) / 2, cell_text[c], tc, 1);
        }
    }
    /* highlight current muncher cell */
    int x = cell_left(m_cell), y = cell_top(m_cell);
    draw_rect(x - 1, y - 1, 44, 26, C_GREEN);
    /* troggles */
    for (int i = 0; i < MAX_TROGGLES; i++) {
        Troggle *t = &troggles[i];
        if (!t->active) continue;
        draw_troggle(t->px, t->py, t->species);
    }
    /* muncher */
    draw_pacman(m_px, m_py, munch_anim, C_YELLOW);
}
static void draw_game(void) {
    fill_rect(0, 0, SCREEN_W, SCREEN_H, C_BLACK);
    char buf[64];
    draw_text(4, 2, mode_rule_string(), C_CYAN, 1);
    snprintf(buf, sizeof(buf), "Score: %07u", score);
    draw_text(SCREEN_W - text_width(buf, 1) - 4, 2, buf, C_WHITE, 1);
    snprintf(buf, sizeof(buf), "Level: %d", level);
    draw_text(4, 13, buf, C_GRAY, 1);
    snprintf(buf, sizeof(buf), "Munchers: %d", lives < 0 ? 0 : lives);
    draw_text(SCREEN_W - text_width(buf, 1) - 4, 13, buf, C_GRAY, 1);
    if (selected_mode == 5) {
        draw_text(150, 13, "Challenge", C_MAGENTA, 1);
    }
    draw_board();
    if (message_timer > 0 && message[0]) {
        int tw = text_width(message, 1);
        draw_text((SCREEN_W - tw) / 2, 181, message, C_YELLOW, 1);
    } else if (!paused) {
        const char *hint = "Arrows/IJKM move  Space munch  Enter pause  Esc quit";
        draw_text((SCREEN_W - text_width(hint, 1)) / 2, 187, hint, C_DGRAY, 1);
    }
    if (paused) {
        fill_rect(60, 80, 200, 40, C_BLACK);
        draw_rect(60, 80, 200, 40, C_CYAN);
        draw_text_centered(90, "Time out", C_CYAN, 2);
        draw_text_centered(108, "Press Enter to resume", C_WHITE, 1);
    }
    if (quit_confirm) {
        fill_rect(30, 70, 260, 56, C_BLACK);
        draw_rect(30, 70, 260, 56, C_RED);
        draw_text_centered(80, "Do you really want to quit?", C_WHITE, 1);
        draw_text_centered(98, "Y = yes    N = no", C_YELLOW, 1);
    }
}
static void draw_menu(void) {
    fill_rect(0, 0, SCREEN_W, SCREEN_H, RGB(10,20,90));
    draw_text_centered(14, "NUMBER MUNCHERS", C_YELLOW, 2);
    draw_text_centered(42, "A simple SDL reimplementation", C_GRAY, 1);
    static const char *items[] = {
        " Play Number Munchers ", " Hall of Fame ", " Information ", " Options ", " Quit "
    };
    int n = 5;
    for (int i = 0; i < n; i++) {
        int y = 70 + i * 22;
        uint32_t col = (i == menu_sel) ? C_YELLOW : C_WHITE;
        if (i == menu_sel) fill_rect(70, y - 3, 180, 17, RGB(30,60,150));
        draw_text_centered(y, items[i], col, 1);
    }
    draw_text_centered(188, "Use Arrows to move, then press Enter.", C_CYAN, 1);
}
static void draw_play_select(void) {
    fill_rect(0, 0, SCREEN_W, SCREEN_H, RGB(10,20,90));
    draw_text_centered(20, "Which Number Munchers game would", C_WHITE, 1);
    draw_text_centered(34, "you like to play?", C_WHITE, 1);
    int enabled[6], n = 0;
    for (int i = 0; i < 6; i++) {
        if (i < 5) { if (content[i].use) enabled[n++] = i; }
        else if (content[5].use) enabled[n++] = i;
    }
    if (n == 0) for (int i = 0; i < 6; i++) enabled[n++] = i;
    if (sub_sel >= n) sub_sel = n - 1;
    for (int i = 0; i < n; i++) {
        int y = 62 + i * 18;
        uint32_t col = (i == sub_sel) ? C_YELLOW : C_WHITE;
        if (i == sub_sel) fill_rect(100, y - 2, 120, 15, RGB(30,60,150));
        draw_text_centered(y, mode_names[enabled[i]], col, 1);
    }
    draw_text_centered(182, "Enter: play    Escape: back", C_CYAN, 1);
}
static void draw_hall(void) {
    fill_rect(0, 0, SCREEN_W, SCREEN_H, RGB(40,10,60));
    draw_text_centered(8, "Number Munchers Hall of Fame!", C_YELLOW, 1);
    draw_text_centered(24, mode_names[hall_mode], C_CYAN, 1);
    if (hof_count[hall_mode] == 0) {
        draw_text_centered(80, "There are no entries", C_WHITE, 1);
        draw_text_centered(94, "in the Hall of Fame.", C_WHITE, 1);
    } else {
        for (int i = 0; i < hof_count[hall_mode]; i++) {
            char buf[64];
            snprintf(buf, sizeof(buf), "%-15s %07u", hof[hall_mode][i].name, hof[hall_mode][i].score);
            draw_text(70, 52 + i * 16, buf, C_WHITE, 1);
        }
    }
    draw_text_centered(180, "Left/Right: change list    Escape: back", C_GRAY, 1);
}
static void draw_info(void) {
    fill_rect(0, 0, SCREEN_W, SCREEN_H, RGB(0,20,60));
    if (info_page < 0) info_page = 0;
    if (info_page >= NM_HELP_PAGES) info_page = NM_HELP_PAGES - 1;
    for (int i = 0; i < NM_HELP_LINES; i++) {
        const char *line = nm_help_pages[info_page][i];
        int y = 2 + i * 10;
        if (y > 180) break;
        draw_text(8, y, line, C_WHITE, 1);
    }
    char buf[64];
    snprintf(buf, sizeof(buf), "Page %d/%d   Left/Right: page   Escape: back", info_page + 1, NM_HELP_PAGES);
    draw_text_centered(188, buf, C_CYAN, 1);
}
static void draw_options(void) {
    fill_rect(0, 0, SCREEN_W, SCREEN_H, RGB(10,40,30));
    draw_text_centered(14, "Options Menu", C_YELLOW, 2);
    static const char *items[] = {
        " Set Difficulty Level ", " Set Content ", " Erase Hall of Fame ", " Back "
    };
    for (int i = 0; i < 4; i++) {
        int y = 68 + i * 22;
        uint32_t col = (i == opt_sel) ? C_YELLOW : C_WHITE;
        if (i == opt_sel) fill_rect(60, y - 3, 200, 17, RGB(20,90,70));
        draw_text_centered(y, items[i], col, 1);
    }
    char buf[64];
    snprintf(buf, sizeof(buf), "Current Difficulty: %s", difficulty_names[difficulty]);
    draw_text_centered(178, buf, C_CYAN, 1);
}
static void draw_options_diff(void) {
    fill_rect(0, 0, SCREEN_W, SCREEN_H, RGB(10,40,30));
    draw_text_centered(8, "Select Difficulty", C_YELLOW, 1);
    char buf[64];
    snprintf(buf, sizeof(buf), "Current Difficulty: %s", difficulty_names[difficulty]);
    draw_text_centered(22, buf, C_CYAN, 1);
    draw_text_centered(36, "Choose a level:", C_WHITE, 1);
    for (int i = 0; i < 11; i++) {
        int y = 50 + i * 12;
        uint32_t col = (i == sub_sel) ? C_YELLOW : C_WHITE;
        if (i == sub_sel) fill_rect(60, y - 1, 200, 12, RGB(20,90,70));
        draw_text(64, y, difficulty_names[i], col, 1);
    }
    draw_text_centered(188, "Enter: accept   Escape: back", C_CYAN, 1);
}
static void draw_options_content(void) {
    fill_rect(0, 0, SCREEN_W, SCREEN_H, RGB(10,40,30));
    draw_text_centered(4, "Set Content", C_YELLOW, 1);
    draw_text_centered(16, "Use Arrows to move, Space/Enter to change, +/- adjust", C_CYAN, 1);
    const char *hdr = "Game        Use  Range      Seq      Other";
    draw_text(8, 30, hdr, C_GRAY, 1);
    for (int r = 0; r < 6; r++) {
        int y = 44 + r * 18;
        if (r == content_row) fill_rect(4, y - 2, 312, 16, RGB(20,80,60));
        draw_text(8, y, mode_names[r], (r == content_row) ? C_YELLOW : C_WHITE, 1);
        char buf[32];
        draw_text(72, y, content[r].use ? " yes" : " no ", content[r].use ? C_GREEN : C_RED, 1);
        if (r < 5) {
            snprintf(buf, sizeof(buf), "%3d - %3d", content[r].low, content[r].high);
            draw_text(104, y, buf, C_WHITE, 1);
            if (r != 2) {
                draw_text(166, y, content[r].seq == 1 ? "in order" : "random", C_WHITE, 1);
            } else draw_text(166, y, "  ---", C_DGRAY, 1);
            if (r == 0) snprintf(buf, sizeof(buf), "max x%2d", content[r].other);
            else if (r == 3 || r == 4) {
                char ops[6] = "....";
                const char *letters = "+-*/";
                for (int k = 0; k < 4; k++) ops[k] = (content[r].other & (1 << k)) ? letters[k] : '.';
                snprintf(buf, sizeof(buf), "ops %s", ops);
            } else snprintf(buf, sizeof(buf), " ---");
            draw_text(228, y, buf, C_WHITE, 1);
        } else {
            draw_text(104, y, " ---", C_DGRAY, 1);
        }
        /* selection cursor for field */
        if (r == content_row) {
            int xs[5] = {68, 104, 132, 166, 228};
            int x = xs[content_col];
            int w = content_col == 0 ? 22 : (content_col == 1 ? 22 : (content_col == 2 ? 22 : (content_col == 3 ? 50 : 52)));
            if (content_col >= 1 && r >= 5) { x = 68; w = 22; }
            draw_rect(x - 1, y - 2, w + 2, 14, C_YELLOW);
        }
    }
    draw_text(8, 166, "Field: Use/Range/Seq/Other  +/- change number", C_GRAY, 1);
    draw_text(8, 178, "For ops: keys 1..4 toggle +,-,*,/", C_GRAY, 1);
    draw_text_centered(190, "Escape: back", C_CYAN, 1);
}
static void draw_erase(void) {
    fill_rect(0, 0, SCREEN_W, SCREEN_H, RGB(50,10,10));
    draw_text_centered(50, "Erase ALL Hall of Fame lists?", C_WHITE, 1);
    draw_text_centered(74, "This cannot be undone.", C_YELLOW, 1);
    draw_text_centered(110, erase_confirm ? "Press Y to erase, N to cancel" : "Press Enter to confirm", C_CYAN, 1);
}
static void draw_name_entry(void) {
    fill_rect(0, 0, SCREEN_W, SCREEN_H, RGB(40,10,60));
    draw_text_centered(30, "You made it into the", C_WHITE, 1);
    draw_text_centered(46, "Number Munchers Hall of Fame!", C_YELLOW, 1);
    char buf[64];
    snprintf(buf, sizeof(buf), "Score: %07u", score);
    draw_text_centered(72, buf, C_CYAN, 1);
    draw_text_centered(100, "Type your name, and press Enter.", C_WHITE, 1);
    draw_rect(60, 120, 200, 20, C_CYAN);
    fill_rect(62, 122, 196, 16, C_BLACK);
    draw_text(66, 124, name_input, C_YELLOW, 1);
    if ((SDL_GetTicks() / 400) & 1) fill_rect(66 + text_width(name_input, 1), 124, 6, 11, C_YELLOW);
}
static void render(void) {
    switch (state) {
    case ST_MENU: draw_menu(); break;
    case ST_PLAY_SELECT: draw_play_select(); break;
    case ST_HALL: draw_hall(); break;
    case ST_INFO: draw_info(); break;
    case ST_OPTIONS: draw_options(); break;
    case ST_OPTIONS_DIFF: draw_options_diff(); break;
    case ST_OPTIONS_CONTENT: draw_options_content(); break;
    case ST_OPTIONS_ERASE: draw_erase(); break;
    case ST_GAME: draw_game(); break;
    case ST_NAME_ENTRY: draw_name_entry(); break;
    }
}

/* ---------- state key handling ---------- */
static void set_content_from_difficulty(int d) {
    difficulty = d;
    for (int r = 0; r < 6; r++) content[r] = DIFFICULTY[d][r];
}
static void handle_key(SDL_Keycode key) {
    switch (state) {
    case ST_MENU:
        if (key == SDLK_UP) menu_sel = (menu_sel + 4) % 5;
        else if (key == SDLK_DOWN) menu_sel = (menu_sel + 1) % 5;
        else if (key == SDLK_RETURN || key == SDLK_SPACE) {
            if (menu_sel == 0) { state = ST_PLAY_SELECT; sub_sel = 0; }
            else if (menu_sel == 1) { state = ST_HALL; hall_mode = 0; }
            else if (menu_sel == 2) { state = ST_INFO; info_page = 0; }
            else if (menu_sel == 3) { state = ST_OPTIONS; opt_sel = 0; }
            else if (menu_sel == 4) { SDL_Quit(); exit(0); }
        } else if (key == SDLK_ESCAPE) { SDL_Quit(); exit(0); }
        break;
    case ST_PLAY_SELECT: {
        int enabled[6], n = 0;
        for (int i = 0; i < 6; i++) {
            if (i < 5) { if (content[i].use) enabled[n++] = i; }
            else if (content[5].use) enabled[n++] = i;
        }
        if (n == 0) for (int i = 0; i < 6; i++) enabled[n++] = i;
        if (key == SDLK_UP) sub_sel = (sub_sel + n - 1) % n;
        else if (key == SDLK_DOWN) sub_sel = (sub_sel + 1) % n;
        else if (key == SDLK_RETURN || key == SDLK_SPACE) {
            if (sub_sel >= 0 && sub_sel < n) start_new_game(enabled[sub_sel]);
        } else if (key == SDLK_ESCAPE) state = ST_MENU;
        break;
    }
    case ST_HALL:
        if (key == SDLK_LEFT) hall_mode = (hall_mode + 5) % 6;
        else if (key == SDLK_RIGHT) hall_mode = (hall_mode + 1) % 6;
        else if (key == SDLK_ESCAPE || key == SDLK_RETURN) state = ST_MENU;
        break;
    case ST_INFO:
        if (key == SDLK_LEFT) info_page = (info_page + NM_HELP_PAGES - 1) % NM_HELP_PAGES;
        else if (key == SDLK_RIGHT || key == SDLK_SPACE) info_page = (info_page + 1) % NM_HELP_PAGES;
        else if (key == SDLK_ESCAPE) state = ST_MENU;
        break;
    case ST_OPTIONS:
        if (key == SDLK_UP) opt_sel = (opt_sel + 3) % 4;
        else if (key == SDLK_DOWN) opt_sel = (opt_sel + 1) % 4;
        else if (key == SDLK_RETURN || key == SDLK_SPACE) {
            if (opt_sel == 0) { state = ST_OPTIONS_DIFF; sub_sel = difficulty; }
            else if (opt_sel == 1) { state = ST_OPTIONS_CONTENT; content_row = 0; content_col = 0; }
            else if (opt_sel == 2) { state = ST_OPTIONS_ERASE; erase_confirm = 0; }
            else state = ST_MENU;
        } else if (key == SDLK_ESCAPE) state = ST_MENU;
        break;
    case ST_OPTIONS_DIFF:
        if (key == SDLK_UP) sub_sel = (sub_sel + 10) % 11;
        else if (key == SDLK_DOWN) sub_sel = (sub_sel + 1) % 11;
        else if (key == SDLK_RETURN || key == SDLK_SPACE) {
            set_content_from_difficulty(sub_sel);
            state = ST_OPTIONS;
        } else if (key == SDLK_ESCAPE) state = ST_OPTIONS;
        break;
    case ST_OPTIONS_CONTENT:
        if (key == SDLK_UP) content_row = (content_row + 5) % 6;
        else if (key == SDLK_DOWN) content_row = (content_row + 1) % 6;
        else if (key == SDLK_LEFT) content_col = (content_col + 4) % 5;
        else if (key == SDLK_RIGHT) content_col = (content_col + 1) % 5;
        else if (key == SDLK_ESCAPE) state = ST_OPTIONS;
        else if (key == SDLK_SPACE || key == SDLK_RETURN) {
            if (content_col == 0) content[content_row].use = !content[content_row].use;
            else if (content_col == 3 && content_row != 2 && content_row < 5)
                content[content_row].seq = (content[content_row].seq == 1) ? 2 : 1;
            else if (content_col == 4 && content_row < 5) {
                if (content_row == 0) {
                    content_row = 0; /* max multiplier handled by +/- */
                } else if (content_row == 3 || content_row == 4) {
                    int v = content[content_row].other & 15;
                    v = (v + 1) & 15;
                    if (v == 0) v = 1;
                    content[content_row].other = v;
                }
            }
        } else if (key == SDLK_PLUS || key == SDLK_EQUALS || key == SDLK_KP_PLUS) {
            if (content_row < 5) {
                if (content_col == 1) content[content_row].low++;
                else if (content_col == 2) content[content_row].high++;
                else if (content_col == 4 && content_row == 0) content[content_row].other++;
            }
        } else if (key == SDLK_MINUS || key == SDLK_KP_MINUS) {
            if (content_row < 5) {
                if (content_col == 1 && content[content_row].low > 0) content[content_row].low--;
                else if (content_col == 2 && content[content_row].high > 0) content[content_row].high--;
                else if (content_col == 4 && content_row == 0 && content[content_row].other > 3) content[content_row].other--;
            }
        } else if (key >= SDLK_1 && key <= SDLK_4) {
            if ((content_row == 3 || content_row == 4) && content_col == 4) {
                int bit = 1 << (key - SDLK_1);
                content[content_row].other ^= bit;
                if ((content[content_row].other & 15) == 0) content[content_row].other = bit;
            }
        }
        /* clamp ranges */
        if (content_row < 5) {
            if (content[content_row].low < 0) content[content_row].low = 0;
            if (content[content_row].low > 199) content[content_row].low = 199;
            if (content[content_row].high < 0) content[content_row].high = 0;
            if (content[content_row].high > 199) content[content_row].high = 199;
            if (content[content_row].high < content[content_row].low)
                content[content_row].high = content[content_row].low;
            if (content_row == 0) {
                if (content[content_row].other < 3) content[content_row].other = 3;
                if (content[content_row].other > 50) content[content_row].other = 50;
            }
        }
        break;
    case ST_OPTIONS_ERASE:
        if (key == SDLK_ESCAPE) state = ST_OPTIONS;
        else if (key == SDLK_RETURN || key == SDLK_SPACE) erase_confirm = 1;
        else if (key == SDLK_y && erase_confirm) {
            memset(hof, 0, sizeof(hof));
            memset(hof_count, 0, sizeof(hof_count));
            save_hof();
            state = ST_OPTIONS;
        } else if (key == SDLK_n) state = ST_OPTIONS;
        break;
    case ST_GAME:
        handle_game_key(key);
        break;
    case ST_NAME_ENTRY:
        if (key == SDLK_BACKSPACE && name_len > 0) {
            name_len--; name_input[name_len] = 0;
        } else if (key == SDLK_RETURN) {
            if (name_len == 0) {
                strcpy(name_input, "The Unknown Muncher");
            }
            hof_insert(selected_mode, name_input, score);
            SDL_StopTextInput();
            state = ST_MENU;
            menu_sel = 0;
        } else if (key == SDLK_ESCAPE) {
            SDL_StopTextInput();
            state = ST_MENU;
            menu_sel = 0;
        }
        break;
    }
}

int main(int argc, char **argv) {
    (void)argc; (void)argv;
    seed_rng();
    load_hof();
    /* Default content: all modes enabled, ranges from difficulty preset 1. */
    set_content_from_difficulty(1);
    for (int i = 0; i < 6; i++) content[i].use = 1;

    if (SDL_Init(SDL_INIT_VIDEO) != 0) {
        fprintf(stderr, "SDL_Init failed: %s\n", SDL_GetError());
        return 1;
    }
    SDL_Window *win = SDL_CreateWindow("Number Munchers",
        SDL_WINDOWPOS_CENTERED, SDL_WINDOWPOS_CENTERED,
        SCREEN_W * SCALE, SCREEN_H * SCALE, SDL_WINDOW_SHOWN);
    if (!win) { fprintf(stderr, "CreateWindow failed: %s\n", SDL_GetError()); SDL_Quit(); return 1; }
    SDL_Renderer *ren = SDL_CreateRenderer(win, -1, SDL_RENDERER_ACCELERATED | SDL_RENDERER_PRESENTVSYNC);
    if (!ren) ren = SDL_CreateRenderer(win, -1, SDL_RENDERER_SOFTWARE);
    if (!ren) { fprintf(stderr, "CreateRenderer failed: %s\n", SDL_GetError()); SDL_DestroyWindow(win); SDL_Quit(); return 1; }
    SDL_Texture *tex = SDL_CreateTexture(ren, SDL_PIXELFORMAT_ARGB8888,
        SDL_TEXTUREACCESS_STREAMING, SCREEN_W, SCREEN_H);
    if (!tex) { fprintf(stderr, "CreateTexture failed: %s\n", SDL_GetError()); SDL_DestroyRenderer(ren); SDL_DestroyWindow(win); SDL_Quit(); return 1; }

    uint64_t last = SDL_GetPerformanceCounter();
    int running = 1;
    while (running) {
        SDL_Event ev;
        while (SDL_PollEvent(&ev)) {
            if (ev.type == SDL_QUIT) { running = 0; }
            else if (ev.type == SDL_KEYDOWN) {
                if (ev.key.keysym.sym == SDLK_F11) {
                    /* no-op */
                }
                handle_key(ev.key.keysym.sym);
            } else if (ev.type == SDL_TEXTINPUT && state == ST_NAME_ENTRY) {
                for (const char *p = ev.text.text; *p && name_len < 31; p++) {
                    char c = *p;
                    if (c >= 32 && c < 127) { name_input[name_len++] = c; name_input[name_len] = 0; }
                }
            }
        }
        uint64_t now = SDL_GetPerformanceCounter();
        double dt = (double)(now - last) / (double)SDL_GetPerformanceFrequency();
        last = now;
        if (dt > 0.1) dt = 0.1;
        if (state == ST_GAME) update_game(dt);
        else if (message_timer > 0) message_timer -= dt;

        render();
        SDL_UpdateTexture(tex, NULL, fb, SCREEN_W * sizeof(uint32_t));
        SDL_RenderClear(ren);
        SDL_RenderCopy(ren, tex, NULL, NULL);
        SDL_RenderPresent(ren);
        SDL_Delay(1);
    }
    SDL_DestroyTexture(tex);
    SDL_DestroyRenderer(ren);
    SDL_DestroyWindow(win);
    SDL_Quit();
    return 0;
}
