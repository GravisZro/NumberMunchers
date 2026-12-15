#include "port.h"
#include "sound.h"
#include "scene.h"
#include <string.h>
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <time.h>

Game g_game;

#define ORIGINAL_TICKS_PER_SECOND (1193182.0 / (1365.0 * 30.0))

/* ---------- RNG ---------- */
/* Original Turbo C rand(): LCG seed = seed * 0x015a4e35 + 1; the game's
   0xa7e:0x844 range helper returns lo + (((seed >> 16) & 0x7fff) % (hi-lo)). */
static uint32_t rng_state = 1;
void nm_seed_rng(uint32_t s) { rng_state = s ? s : 1; }
uint32_t nm_rand32(void) {
    rng_state = rng_state * 0x015a4e35u + 1u;
    return (rng_state >> 16) & 0x7fffu;
}
int nm_rand(int lo, int hi) {
    if (hi <= lo) return lo;
    uint32_t r = nm_rand32();
    return lo + (int)(r % (uint32_t)(hi - lo));
}

static int is_prime(int n) {
    if (n < 2) return 0;
    for (int i = 2; i * i <= n; i++) if (n % i == 0) return 0;
    return 1;
}

/* ---------- target/cell generation ---------- */
static void content_to_ranges(void) {
    for (int i = 0; i < 5; i++) {
        g_game.low[i] = cfg_get_word(0x34 + i * 2);
        g_game.high[i] = cfg_get_word(0x3e + i * 2);
        if (g_game.low[i] < 0) g_game.low[i] = 0;
        if (g_game.high[i] < g_game.low[i]) g_game.high[i] = g_game.low[i];
        g_game.seq_flags[i] = cfg_get_byte(0x2e + i);
    }
    g_game.max_mult = cfg_get_word(0x48);
    int eq = 0, ineq = 0;
    for (int k = 0; k < 4; k++) {
        if (cfg_get_byte(0x4a + k)) eq |= (1 << k);
        if (cfg_get_byte(0x4e + k)) ineq |= (1 << k);
    }
    g_game.ops_eq = eq;
    g_game.ops_ineq = ineq;
}

static void init_targets(void) {
    content_to_ranges();
    for (int m = 0; m < 5; m++) {
        if (m == 2) continue;
        g_game.target[m] = g_game.low[m] - 1;
    }
    /* 0xf8a4: prime indices from configured low/high ranges */
    int low_idx = -1, high_idx = -1;
    for (int i = 0; i < NM_PRIME_COUNT; i++) {
        int p = (int)nm_primes[i];
        if (p <= g_game.low[2]) low_idx = i;
        if (p <= g_game.high[2]) high_idx = i;
        if (p > g_game.high[2]) break;
    }
    g_game.prime_high_idx = high_idx < 0 ? 0 : high_idx;
    g_game.prime_max_idx = low_idx - 1;
    if (g_game.prime_max_idx > g_game.prime_high_idx)
        g_game.prime_max_idx = g_game.prime_high_idx;
    if (g_game.prime_max_idx < -1) g_game.prime_max_idx = -1;
}

static int pick_new_target(int cur, int lo, int hi) {
    if (hi <= lo) return lo;
    int v;
    do { v = nm_rand(lo, hi + 1); } while (v == cur);
    return v;
}

static void advance_targets(void) {
    static const int rows[4] = {0, 1, 3, 4};
    for (int k = 0; k < 4; k++) {
        int m = rows[k];
        int lo = g_game.low[m], hi = g_game.high[m];
        if (g_game.seq_flags[m]) {
            g_game.target[m]++;
            if (g_game.target[m] > hi || g_game.target[m] < lo)
                g_game.target[m] = lo;
        } else {
            g_game.target[m] = pick_new_target(g_game.target[m], lo, hi);
        }
    }
    /* primes: advance current prime index, clamping to configured high */
    g_game.prime_max_idx++;
    if (g_game.prime_max_idx > g_game.prime_high_idx)
        g_game.prime_max_idx = g_game.prime_high_idx;
    if (g_game.prime_max_idx < 0) g_game.prime_max_idx = 0;
}

static int make_divisors(int n, int *out) {
    int cnt = 0;
    out[cnt++] = n;
    for (int d = n - 1; d > 1; d--)
        if (n % d == 0) out[cnt++] = d;
    out[cnt++] = 1;
    return cnt;
}

static void swap50(int *a, int *b) {
    if (nm_rand(0, 2) == 0) { int t = *a; *a = *b; *b = t; }
}

/* 0xffd1: build operands/op for result T using enabled op mask */
static void gen_expr_ffd1(int T, int opmask, int *a, int *b, int *op) {
    int enabled[4], n = 0;
    for (int i = 0; i < 4; i++) if (opmask & (1 << i)) enabled[n++] = i;
    /* Configuration UI guarantees at least one operation; keep a defensive
       fallback only for corrupt external files. */
    if (n == 0) { enabled[0] = 0; n = 1; }
    *op = enabled[nm_rand(0, n)];
    int aa = 0, bb = 0;
    switch (*op) {
    case 0: {
        int bound = T > 9 ? 9 : T;
        if (bound < 0) bound = 0;
        aa = nm_rand(0, bound + 1);
        bb = T - aa;
        swap50(&aa, &bb);
        break;
    }
    case 1: {
        bb = nm_rand(0, 10);
        aa = T + bb;
        break;
    }
    case 2: {
        int divs[64];
        int cnt = make_divisors(T, divs);
        if (cnt <= 0) { aa = 0; bb = 0; break; }
        aa = divs[nm_rand(0, cnt)];
        bb = (aa != 0) ? T / aa : 1;
        swap50(&aa, &bb);
        break;
    }
    default: {
        int lim = (T != 0) ? 100 / T : 9;
        if (lim > 9) lim = 9;
        if (lim < 1) lim = 1;
        bb = nm_rand(0, lim) + 1;
        aa = T * bb;
        break;
    }
    }
    *a = aa; *b = bb;
}

static void format_expr_text(int cell) {
    static const unsigned char ops[4] = {0x02, 0x04, 0x06, 0x08};
    int op = g_game.cell_op[cell] & 3;
    snprintf(g_game.cell_text[cell], sizeof(g_game.cell_text[cell]),
             "%d%c%d", g_game.cell_a[cell], (char)ops[op], g_game.cell_b[cell]);
}
static void format_num_text(int cell, int value) {
    if (value < 0) value = -value;
    snprintf(g_game.cell_text[cell], sizeof(g_game.cell_text[cell]), "%d", value);
}

/* Tables at DS 0x122e / 0x1238 */
static const int delta_table[5] = {1, 2, 3, 4, 10};

/* equality decoy value computation (0xfba? .. 0xfc56) */
static int equality_decoy_value(int T) {
    int sel;
    if (T == 1) sel = 1;
    else sel = nm_rand(0, 2); /* 0 = smaller, 1 = larger */
    int dT;
    if (sel == 0) {
        if (T < 11) {
            int bound = T > 4 ? 4 : T;
            int r = nm_rand(0, bound - 1 > 0 ? bound - 1 : 1);
            dT = T - 1 - r;
        } else {
            int delta = delta_table[nm_rand(0, 5)];
            dT = T - delta;
        }
    } else {
        int delta = delta_table[nm_rand(0, 5)];
        dT = T + delta;
    }
    return dT;
}

/* 0xfce3 correct inequality result; 0xfe22 wrong result */
static int gen_ineq_result(int T, int rel, int want_valid) {
    if (want_valid) {
        if (rel == 0) { /* less than -> produce R < T */
            if (T < 11) {
                int bound = T > 4 ? 4 : T;
                if (bound < 1) bound = 1;
                int r = nm_rand(0, bound - 1 > 0 ? bound - 1 : 1);
                int R = T - 1 - r;
                if (R < 0) R = 0;
                return R;
            }
            return T - delta_table[nm_rand(0, 5)];
        } else if (rel == 1) { /* not equal */
            int sel = nm_rand(0, 2);
            if (sel == 0) {
                if (T < 11) {
                    int bound = T > 4 ? 4 : T;
                    if (bound < 1) bound = 1;
                    int r = nm_rand(0, bound - 1 > 0 ? bound - 1 : 1);
                    int R = T - 1 - r;
                    if (R < 0) R = 0;
                    return R;
                }
                return T - delta_table[nm_rand(0, 5)];
            } else {
                return T + delta_table[nm_rand(0, 5)];
            }
        } else { /* greater than */
            return T + delta_table[nm_rand(0, 5)];
        }
    } else {
        if (rel == 0) { /* wrong: R >= T */
            static const int wrong_delta[6] = {0, 1, 2, 3, 4, 10};
            return T + wrong_delta[nm_rand(0, 6)];
        } else if (rel == 1) { /* wrong: R == T */
            return T;
        } else { /* wrong: R <= T */
            if (T < 11) {
                int bound = T > 4 ? 4 : T;
                if (bound < 1) bound = 1;
                return T - nm_rand(0, bound);
            }
            return T - delta_table[nm_rand(0, 5)];
        }
    }
}

/* 0x10151: composite number between prime_table[idx] and prime_table[idx+1] */
static int composite_between_primes(int idx) {
    int lo = (int)nm_primes[idx] + 1;
    int hi = (int)nm_primes[idx + 1] - 1;
    int span = hi - lo + 1;
    if (span <= 0) return lo;
    return lo + nm_rand(0, span);
}

/* 0xff53 prime decoy */
static int prime_decoy_value(void) {
    int maxi = g_game.prime_max_idx;
    if (maxi < 3) {
        if (maxi < 2) return 1;
        int r = nm_rand(0, 2);
        return r == 0 ? 1 : 4;
    }
    /* 0xff53: rand(0, max_idx-1) yields indices 0..max_idx-2. */
    int idx = nm_rand(0, maxi - 1);
    if (idx == 0) return 1;
    return composite_between_primes(idx);
}

/* 0xf787: generate one cell value, operands and formatted text */
static void gen_cell(int cell) {
    g_game.cell_value[cell] = 0;
    g_game.cell_result[cell] = 0;
    g_game.cell_op[cell] = 0;
    g_game.cell_a[cell] = g_game.cell_b[cell] = 0;
    g_game.cell_text[cell][0] = 0;
    int correct = nm_rand(0, 2) != 0;
    int mode = g_game.mode;
    int value = 0, result = 0;
    if (mode == 0) {
        int T = g_game.target[0]; if (T < 1) T = 1;
        int maxm = g_game.max_mult > 0 ? g_game.max_mult : 1;
        if (correct) {
            int v = T * (nm_rand(0, maxm) + 1);
            value = v; result = v;
            format_num_text(cell, v);
        } else {
            int n;
            int limit = T * maxm;
            if (limit < 1) limit = 1;
            do { n = nm_rand(0, limit) + 1; } while (n % T == 0);
            value = -n; result = n;
            format_num_text(cell, n);
        }
    } else if (mode == 1) {
        int T = g_game.target[1]; if (T < 1) T = 1;
        int divs[64];
        int cnt = make_divisors(T, divs);
        if (correct) {
            int v = divs[nm_rand(0, cnt)];
            value = v; result = v;
            format_num_text(cell, v);
        } else {
            int n = -1;
            int lo_idx = 0, hi_val = 0;
            for (int tries = 0; tries < 1000; tries++) {
                int i = nm_rand(0, cnt > 1 ? cnt - 1 : 1);
                int gap = divs[i] - divs[i + 1] - 1;
                if (gap > 0) {
                    int r = nm_rand(0, gap);
                    lo_idx = i; hi_val = r;
                    n = divs[i] - r - 1;
                    break;
                }
            }
            if (n < 0) { n = T + 1; }
            (void)lo_idx; (void)hi_val;
            value = -n; result = n;
            format_num_text(cell, n);
        }
    } else if (mode == 2) {
        if (correct) {
            int maxi = g_game.prime_max_idx;
            if (maxi < 0) maxi = 0;
            if (maxi >= NM_PRIME_COUNT) maxi = NM_PRIME_COUNT - 1;
            int v = (int)nm_primes[nm_rand(0, maxi + 1)];
            value = v; result = v;
            format_num_text(cell, v);
        } else {
            int n = prime_decoy_value();
            value = -n; result = n;
            format_num_text(cell, n);
        }
    } else if (mode == 3) {
        int T = g_game.target[3];
        if (T < 0) T = 0;
        if (correct) {
            gen_expr_ffd1(T, g_game.ops_eq, &g_game.cell_a[cell],
                          &g_game.cell_b[cell], &g_game.cell_op[cell]);
            value = T; result = T;
        } else {
            int dT = equality_decoy_value(T);
            if (dT < 0) dT = 0;
            gen_expr_ffd1(dT, g_game.ops_eq, &g_game.cell_a[cell],
                          &g_game.cell_b[cell], &g_game.cell_op[cell]);
            value = -dT - 1; result = dT;
        }
        format_expr_text(cell);
    } else {
        int T = g_game.target[4];
        if (T < 0) T = 0;
        int R = gen_ineq_result(T, g_game.ineq_rel, correct);
        if (R < 0) R = 0;
        gen_expr_ffd1(R, g_game.ops_ineq, &g_game.cell_a[cell],
                      &g_game.cell_b[cell], &g_game.cell_op[cell]);
        value = correct ? 1 : (-R - 1);
        result = R;
        format_expr_text(cell);
    }
    g_game.cell_value[cell] = value;
    g_game.cell_result[cell] = result;
}

/* ---------- entities / original job engine ---------- */

#define NJOBS 16
typedef struct {
    int active;
    int id;
    int handler;
    int arg;
    int event_mask;
    int reload;
    int count;
    int extra;
} Job;

static Job g_jobs[NJOBS];
static int g_event_flag[8];
static int g_input_queue[16];
static int g_q_head, g_q_tail, g_q_count;
static int g_troggle_order[3];
static int g_troggle_count;
static int g_saved_cell[3];
static int g_icon_state;       /* 0x599c: 1..3 for HUD life icon animation */
static int g_hide_level;       /* 0x59fe */
static int g_level_clear_pending;
/* Modal explanation screen (0x10582 / 0x109e3): gameplay pauses until
   SPACE/ENTER, matching "Press SPACE BAR to continue." */
static int g_msg_modal;
static int g_quit_sel = 2;     /* generic Yes/No dialog: 1=Yes, 2=No (default No) */
static int g_msg_kind;         /* 0 = wrong answer, 1 = eaten by troggle */
static int g_msg_value;
static int g_msg_result;
static int g_msg_cell;
static int g_msg_expr_a, g_msg_expr_b, g_msg_expr_op;
static int g_msg_factor_a, g_msg_factor_b, g_msg_factor_ready;
static int g_msg_species;
static int g_msg_excl;

/* Original attract/demo mode (DS:596c / 0x89ad / 0x85c1 / 0x12927).
   Phases follow one demo board -> feedback -> restored hold -> Wipe -> Hall
   -> Wipe -> splash/logo -> Wipe -> next demo board. */
enum {
    ATTRACT_BOARD = 0,
    ATTRACT_FEEDBACK,
    ATTRACT_BOARD_HOLD,
    ATTRACT_WIPE_HALL,
    ATTRACT_HALL,
    ATTRACT_WIPE_SPLASH,
    ATTRACT_SPLASH,
    ATTRACT_WIPE_BOARD
};
static int g_attract_active;
static int g_attract_phase = ATTRACT_BOARD;
static int g_attract_timer;
static int g_attract_wipe_frame;
static int g_attract_wipe_collision;
static int g_attract_wipe_steps;

/* Recurring safe-zone/"Time out" square jobs (DS:069c / 0x8cc8 / 0x9937). */
static int g_pending_safe_count;
static int g_pending_safe_active[2];
static int g_pending_safe_period[2];
static int g_pending_safe_cell[2];
static const int nm_safe_job_limit[12] = {2,2,2,2,2,2,2,1,1,1,1,1};

/* Level-complete cartoon scenes (SCPT 2012/2014/2016/2018/2020 and PCXF
   2013/2015/2017/2019/2021), every third completed level. */
enum {
    SCENE_IDLE = 0,
    SCENE_CYAN_WIPE,
    SCENE_CYAN_HOLD,
    SCENE_WHITE_WIPE,
    SCENE_PRE_MUSIC,
    SCENE_PLAY,
    SCENE_TEARDOWN_HOLD,
    SCENE_SOUND_WAIT
};
static SceneScript g_scene;
static int g_scene_active;
static int g_scene_debug;
static int g_scene_index;
static int g_scene_image;
static double g_scene_accum;
static int g_scene_phase;
static int g_scene_pending_idx;
static int g_scene_timer;
static uint8_t g_scene_surface[SCREEN_W * SCREEN_H];
static uint8_t g_scene_temp[SCREEN_W * SCREEN_H];
static int g_cartoon_order[5] = {0,1,2,3,4};
static int g_cartoon_order_index;

static int cell_x(int c) { return nm_cell_bounds[c][1]; }
static int cell_y(int c) { return nm_cell_bounds[c][0]; }
static int cell_row(int c) { return c / 6; }
static int cell_col(int c) { return c % 6; }
static int dir_dr(int d) { return d == 0 ? -1 : (d == 2 ? 1 : 0); }
static int dir_dc(int d) { return d == 1 ? 1 : (d == 3 ? -1 : 0); }

static void kill_muncher(int wrong);
static void troggle_next_move_904d(int idx);
static int pick_inner_cell(void);
static void muncher_move_8bba(int dir);
static void muncher_munch_8a31(void);
static void muncher_caught_kill(void);
static void attract_begin_hall_transition(int collision);

/* Original pixel speeds 0x5ab4/0x5ab6: 12/10 px per movement update. */
static int g_speed_x = 12;
static int g_speed_y = 10;
static int g_speed_detected;

/* 0xc9ad CPU speed detection: count a tight loop over three public PIT ticks.
   Fast machines get 12/10 px movement speeds; machines below the original
   200-iteration threshold get 8/6. */
static void detect_cpu_speed(void) {
    if (g_speed_detected) return;
    g_speed_detected = 1;
    volatile unsigned long spins = 0;
    clock_t start = clock();
    const double dur = 3.0 / ORIGINAL_TICKS_PER_SECOND;
    while ((double)(clock() - start) / (double)CLOCKS_PER_SEC < dur)
        spins++;
    if (spins < 200) { g_speed_x = 8; g_speed_y = 6; }
    else { g_speed_x = 12; g_speed_y = 10; }
}

static Job *job_find(int id) {
    for (int i = 0; i < NJOBS; i++)
        if (g_jobs[i].active && g_jobs[i].id == id) return &g_jobs[i];
    return NULL;
}
static Job *job_add(int id, int handler, int arg, int mask, int reload, int count, int extra) {
    Job *e = job_find(id);
    if (e) { e->handler = handler; e->arg = arg; e->event_mask = mask;
             e->reload = reload; e->count = count; e->extra = extra; return e; }
    for (int i = 0; i < NJOBS; i++) {
        if (!g_jobs[i].active) {
            g_jobs[i].active = 1;
            g_jobs[i].id = id;
            g_jobs[i].handler = handler;
            g_jobs[i].arg = arg;
            g_jobs[i].event_mask = mask;
            g_jobs[i].reload = reload;
            g_jobs[i].count = count;
            g_jobs[i].extra = extra;
            return &g_jobs[i];
        }
    }
    return NULL;
}
static void job_remove(int id) {
    Job *e = job_find(id);
    if (e) e->active = 0;
}
static void jobs_reset(void) { memset(g_jobs, 0, sizeof(g_jobs)); }

static void input_clear(void) { g_q_head = g_q_tail = g_q_count = 0; }
static void input_push(int key) {
    if (g_q_count >= 10) return;
    g_input_queue[g_q_tail] = key;
    g_q_tail = (g_q_tail + 1) % 10;
    g_q_count++;
    g_event_flag[1] = 1;
}
static int input_peek(void) {
    if (g_q_count == 0) return 0;
    return g_input_queue[g_q_head];
}
static int input_pop(void) {
    if (g_q_count == 0) return 0;
    int k = g_input_queue[g_q_head];
    g_q_head = (g_q_head + 1) % 10;
    g_q_count--;
    g_event_flag[1] = (g_q_count != 0);
    return k;
}

static void set_event(int idx, int val) {
    if (idx >= 0 && idx < 8) g_event_flag[idx] = val;
}

/* 0xa15d: mark cell dirty */
static void mark_cell_a15d(int cell) {
    if (cell < 0 || cell >= NCELLS) return;
    if (!(g_game.cell_flags[cell] & 0x80))
        g_game.cell_flags[cell] |= 0x20;
    set_event(3, 1);
}

/* 0x7f5b exact entity animation tick */
static void anim_tick_7f5b(int idx) {
    Entity *e = &g_game.entities[idx];
    e->anim_counter++;
    int c = e->anim_counter;
    if (c < 3) e->frame++;
    else {
        e->frame--;
        if (c >= 4) e->anim_counter = 0;
    }
}

/* 0x871a exact pixel movement tick; returns 1 on cell arrival */
static int move_entity_871a(int idx) {
    Entity *e = &g_game.entities[idx];
    int arrived = 0;
    switch (e->dir_mode) {
    case 0:
        e->y -= g_speed_y;
        arrived = (e->y <= e->ty);
        break;
    case 1:
        e->x += g_speed_x;
        arrived = (e->x + 4 >= e->tx);
        break;
    case 2:
        e->y += g_speed_y;
        arrived = (e->y >= e->ty);
        break;
    default:
        e->x -= g_speed_x;
        arrived = (e->x - 4 <= e->tx);
        break;
    }
    int old = e->cell;
    if (old != -1) mark_cell_a15d(old);
    int tgt = e->target_cell;
    if (tgt != -1) mark_cell_a15d(tgt);
    if (!arrived) {
        anim_tick_7f5b(idx);
        return 0;
    }
    e->x = e->tx;
    e->y = e->ty;
    if (e->cell >= 0) g_game.cell_flags[e->cell] &= ~0x40;
    e->cell = e->target_cell;
    e->target_cell = -1;
    return 1;
}

/* 0x893c: read current job's extra dword */
static int current_job_extra(int id) {
    Job *j = job_find(id);
    return j ? j->extra : 0;
}
static void set_job_extra(int id, int v) {
    Job *j = job_find(id);
    if (j) j->extra = v;
}

/* 0x9893: move troggle id to end of draw order */
static void troggle_reorder(int id) {
    if (g_troggle_count <= 1) return;
    int pos = -1;
    for (int i = 0; i < g_troggle_count; i++)
        if (g_troggle_order[i] == id) { pos = i; break; }
    if (pos < 0 || pos >= g_troggle_count - 1) return;
    for (int i = pos; i < g_troggle_count - 1; i++)
        g_troggle_order[i] = g_troggle_order[i + 1];
    g_troggle_order[g_troggle_count - 1] = id;
}

/* 0xa183: return 1 if any positive cell remains; schedule level clear if none */
static int board_clear_check_a183(void) {
    for (int i = 0; i < NCELLS; i++)
        if (g_game.cell_value[i] > 0) return 1;
    if (g_attract_active) {
        /* Demo completeLevel calls beginAttractHallTransition directly: no
           stream 15 and no user level increment. */
        if (g_attract_phase == ATTRACT_BOARD)
            attract_begin_hall_transition(0);
        return 0;
    }
    if (!g_game.game_over && !g_level_clear_pending) {
        g_level_clear_pending = 1;
        g_game.level_clear_timer = 2;
        sound_event(15); /* 0xa1c4: ordinary board completion cue */
    }
    return 0;
}

/* 0x81de: species cell effect on troggle entry/exit */
static void species_cell_effect_81de(int idx) {
    Entity *e = &g_game.entities[idx];
    int c = e->cell;
    if (c < 0 || c >= NCELLS) return;
    int sp = e->species;
    int saved = (idx >= 1 && idx <= 3) ? g_saved_cell[idx - 1] : 0;
    switch (sp) {
    case 2: /* laborus (0x8252): regenerate cell */
        gen_cell(c);
        g_game.cell_flags[c] |= 0x20;
        break;
    case 4: /* assistus (0x822b): clear cell value */
        g_game.cell_value[c] = 0;
        break;
    case 5: /* smarticus (0x825e): restore saved value */
        g_game.cell_value[c] = saved;
        break;
    default: /* normalus (1), timidus (3) (0x8238) */
        if (saved == 0) {
            g_game.cell_value[c] = 0;
        } else {
            gen_cell(c);
            g_game.cell_flags[c] |= 0x20;
        }
        break;
    }
    mark_cell_a15d(c);
}

/* 0x96b9: direction toward muncher and Manhattan distance */
static void dir_to_muncher_96b9(int idx, int *out_dir, int *out_dist) {
    Entity *e = &g_game.entities[idx];
    int mc = g_game.entities[0].cell;
    if (mc < 0 || g_game.safe_zone[mc] == 1) {
        *out_dir = 0x5a0;
        *out_dist = 0;
        return;
    }
    int dx = e->x - g_game.entities[0].x;
    int dy = e->y - g_game.entities[0].y;
    int dir;
    if (dx > 0) { dir = 3; }
    else { dir = 1; dx = -dx; }
    int dy_abs;
    int dir_y;
    if (dy > 0) { dir_y = 0; dy_abs = dy; }
    else { dir_y = 2; dy_abs = -dy; }
    if (dx < dy_abs) dir = dir_y;
    *out_dir = dir;
    *out_dist = dx + dy_abs;
}

/* 0x8099: troggle AI direction selection (modifies e->dir_mode) */
static void troggle_ai_8099(int idx) {
    Entity *e = &g_game.entities[idx];
    int dir = e->dir_mode;
    int sp = e->species;
    int toward = dir, dist = 0;
    switch (sp) {
    case 1: /* normalus: straight */
        break;
    case 2: /* laborus */
    case 4: { /* assistus */
        int r = nm_rand(0, 10);
        if (r == 0) dir--;
        else if (r == 1) dir++;
        break;
    }
    case 3: { /* timidus */
        dir_to_muncher_96b9(idx, &toward, &dist);
        if (dist > 0x60) {
            int r = nm_rand(0, 10);
            if (r < 2) dir++;
            else if (r < 4) dir--;
            else if (r < 6) dir += 2;
        } else {
            dir = toward - 2;
        }
        break;
    }
    case 5: { /* smarticus */
        dir_to_muncher_96b9(idx, &toward, &dist);
        if (dist <= 0x60) dir = toward;
        else if (dist <= 0xc0) {
            if (nm_rand(0, 2) == 0) dir = toward;
        }
        break;
    }
    default:
        break;
    }
    if (dir >= 4) dir -= 4;
    if (dir < 0) dir += 4;
    e->dir_mode = dir;
}

/* Separate implementation preserving species */
static void troggle_spawn_init_8416(int idx) {
    Entity *e = &g_game.entities[idx];
    int species = e->species;
    memset(e, 0, sizeof(*e));
    e->species = species;
    e->active = 1;
    int dir = nm_rand(0, 4);
    e->dir_mode = dir;
    int sc = 0, sr = 0, tc = 0, tr = 0;
    if (dir == 0) {
        sc = tc = nm_rand(0, 6);
        sr = 5; tr = 4;
        e->frame = 0;
        e->target_cell = 24 + tc;
    } else if (dir == 1) {
        sr = tr = nm_rand(0, 5);
        sc = -1; tc = 0;
        e->frame = 3;
        e->target_cell = tr * 6;
    } else if (dir == 2) {
        sc = tc = nm_rand(0, 6);
        sr = -1; tr = 0;
        e->frame = 6;
        e->target_cell = tc;
    } else {
        sr = tr = nm_rand(0, 5);
        sc = 6; tc = 5;
        e->frame = 9;
        e->target_cell = tr * 6 + 5;
    }
    e->anim_counter = 0;
    e->cell = -1;
    e->x = sc * 48 + 20;
    e->y = sr * 30 + 26;
    e->tx = tc * 48 + 20;
    e->ty = tr * 30 + 26;
    Job *j = job_find(idx);
    if (j) { j->arg = 2; j->event_mask = 2; j->reload = 90; j->count = 90; }
    g_hide_level = 1;
    sound_event(3); /* 0x9c60: warned Troggle begins edge entry */
    set_event(5, 1);
    /* schedule 90-tick level-label restore job id5 (handler3) */
    job_add(5, 3, 0, 2, 90, 90, 0);
}

/* 0x9b16: troggle arrived in a cell */
static void troggle_enter_cell_9b16(int idx, int dir) {
    Entity *e = &g_game.entities[idx];
    int c = e->cell;
    if (c < 0 || c >= NCELLS) return;
    if (idx >= 1 && idx <= 3) g_saved_cell[idx - 1] = g_game.cell_value[c];
    g_game.cell_flags[c] |= 0x58;
    Job *j = job_find(idx);
    if (j) {
        j->arg = 4;
        j->event_mask = 2;
        j->extra = nm_rand(0, 90) + 30;
        j->reload = 1;
        j->count = 1;
    }
    static const int frames[4] = {1, 4, 15, 10};
    if (dir < 0 || dir > 3) dir = 0;
    e->frame = frames[dir];
    mark_cell_a15d(c);
}

/* 0x92dd: troggle leaves / despawns from board */
static void troggle_leave_92dd(int idx) {
    Entity *e = &g_game.entities[idx];
    if (e->cell != -1) {
        int c = e->cell;
        g_game.cell_flags[c] &= ~0x40;
        g_game.cell_flags[c] |= 0x80;
        set_event(3, 1);
        e->cell = -1;
    }
    if (e->target_cell != -1) {
        int c = e->target_cell;
        g_game.cell_flags[c] &= ~0x40;
        g_game.cell_flags[c] |= 0x80;
        set_event(3, 1);
        e->target_cell = -1;
    }
    Job *j = job_find(idx);
    if (j) {
        j->arg = 1;
        j->event_mask = 2;
        int d = g_game.diff_index;
        if (d < 0) d = 0;
        if (d > 11) d = 11;
        j->reload = nm_troggle_speed[d] + nm_rand(0, 90);
        j->count = j->reload;
    }
}

/* 0x8db6: troggle caught/retreat animation */
static void troggle_caught_8db6(int idx) {
    Entity *e = &g_game.entities[idx];
    e->frame = 12;
    e->anim_counter = 0;
    mark_cell_a15d(e->cell);
    Job *j = job_find(idx);
    if (j) {
        j->event_mask = 2;
        j->arg = 5;
        j->reload = 1;
        j->count = 1;
        j->extra = 0;
    }
    Job *mjob = job_find(4);
    if (mjob && e->cell == g_game.entities[0].cell && mjob->arg == 6)
        g_game.entities[0].frame = -1;
    for (int i = 1; i <= g_troggle_count; i++) {
        if (i == idx) continue;
        if (g_game.entities[i].cell == e->cell) {
            Job *oj = job_find(i);
            if (oj && oj->arg == 6) g_game.entities[i].frame = -1;
        }
    }
    sound_event(9); /* 0x8edb: warning/retreat actor installed */
    troggle_reorder(idx);
}

/* 0x9d41: troggle caught/eat animation completion */
static void troggle_death_anim_9d41(int idx) {
    Entity *e = &g_game.entities[idx];
    anim_tick_7f5b(idx);
    int c = current_job_extra(idx);
    Job *mj = job_find(4);
    if (mj && mj->arg == 4 && g_game.entities[0].cell == e->cell) {
        mj->arg = 6;
        c = 0;
    }
    int cur = e->cell;
    c++;
    if (c < 0x15) {
        set_job_extra(idx, c);
        mark_cell_a15d(cur);
        return;
    }
    troggle_enter_cell_9b16(idx, 2);
    mj = job_find(4);
    if (cur >= 0 && cur == g_game.entities[0].cell && mj && mj->arg == 6) {
        int sp = e->species;
        kill_muncher(0);
        sound_event(10); /* 0x9dd4: player-bite terminal removes Muncher */
        g_msg_modal = 1;
        g_msg_kind = 1;
        g_msg_species = sp;
        g_msg_excl = nm_rand(0, 5);
        g_msg_factor_ready = 0;
    } else {
        for (int i = 1; i <= g_troggle_count; i++) {
            if (i == idx) continue;
            if (g_game.entities[i].cell == cur) {
                Job *oj = job_find(i);
                if (oj && oj->arg == 6) {
                    troggle_leave_92dd(i);
                    sound_event(11); /* 0x9e58: cannibal victim retires */
                }
            }
        }
    }
    mark_cell_a15d(cur);
}


static int overlap_troggle_cell_8277(int cell, int idx);

/* 0x9ca0: check troggle target cell overlap with muncher/other troggles */
static void troggle_cell_check_9ca0(int cell, int idx) {
    if (!overlap_troggle_cell_8277(cell, idx)) return;
    if (cell == g_game.entities[0].cell) {
        Job *mj = job_find(4);
        if (mj && mj->arg == 4) mj->arg = 6;
    }
    for (int i = 1; i <= g_troggle_count; i++) {
        if (i == idx) continue;
        if (g_game.entities[i].cell == cell) {
            Job *oj = job_find(i);
            if (oj && oj->arg == 4) oj->arg = 6;
        }
    }
}

/* Exact 0x8277 overlap geometry check: cell is current/target cell of the
   troggle, with original 15px vertical / 24px horizontal margins. */
static int overlap_troggle_cell_8277(int cell, int idx) {
    Entity *e = &g_game.entities[idx];
    if (!e->active) return 0;
    Job *j = job_find(idx);
    int arg = j ? j->arg : 0;
    if (arg != 3) return e->cell == cell;
    if (e->cell == cell) {
        switch (e->dir_mode) {
        case 0: return (e->y - e->ty) > 15;
        case 1: return (e->tx - e->x) > 24;
        case 2: return (e->ty - e->y) > 15;
        default: return (e->x - e->tx) > 24;
        }
    } else if (e->target_cell == cell) {
        switch (e->dir_mode) {
        case 0: return (e->y - e->ty) < 15;
        case 1: return (e->tx - e->x) < 24;
        case 2: return (e->ty - e->y) < 15;
        default: return (e->x - e->tx) < 24;
        }
    }
    return 0;
}

/* 0x9f19: troggle controller state 3 (cell effects / movement / arrival) */
static void troggle_update_9f19(int idx) {
    Entity *e = &g_game.entities[idx];
    int cur = e->cell;
    int tgt = e->target_cell;
    if (cur != -1 && g_game.safe_zone[cur]) {
        if (overlap_troggle_cell_8277(cur, idx)) {
            species_cell_effect_81de(idx);
            if (!board_clear_check_a183()) return;
            troggle_leave_92dd(idx);
            sound_event(11); /* 0x9f93/0x9fde: safe displacement */
            return;
        }
    }
    if (tgt != -1 && g_game.safe_zone[tgt]) {
        if (overlap_troggle_cell_8277(tgt, idx)) {
            species_cell_effect_81de(idx);
            if (!board_clear_check_a183()) return;
            troggle_leave_92dd(idx);
            sound_event(11); /* 0x9f93/0x9fde: safe displacement */
            return;
        }
    }
    troggle_cell_check_9ca0(tgt, idx);
    int arrived = move_entity_871a(idx);
    if (!arrived) return;
    if (e->cell != -1) {
        troggle_enter_cell_9b16(idx, e->dir_mode);
    } else {
        troggle_leave_92dd(idx);
    }
}

/* 0xa049: troggle controller state 4 (pause timer / catch check) */
static void troggle_pause_a049(int idx) {
    Entity *e = &g_game.entities[idx];
    int c = current_job_extra(idx) - 1;
    set_job_extra(idx, c);
    int go = (c < 0);
    Job *mj = job_find(4);
    if (mj && mj->arg == 4 && g_game.entities[0].cell == e->cell) {
        mj->arg = 6;
        troggle_caught_8db6(idx);
        go = 0;
    } else if (mj && mj->arg == 6 && g_game.entities[0].cell == e->cell) {
        troggle_caught_8db6(idx);
        go = 0;
    } else {
        for (int i = 1; i <= g_troggle_count; i++) {
            if (i == idx) continue;
            if (g_game.entities[i].cell == e->cell) {
                Job *oj = job_find(i);
                if (oj && oj->arg == 6) {
                    troggle_caught_8db6(idx);
                    go = 0;
                    break;
                }
            }
        }
    }
    if (go) troggle_next_move_904d(idx);
}

/* 0x904d: choose next cell/direction and start movement */
static void troggle_next_move_904d(int idx) {
    Entity *e = &g_game.entities[idx];
    species_cell_effect_81de(idx);
    if (!board_clear_check_a183()) return;
    troggle_ai_8099(idx);
    int c = e->cell;
    if (c < 0) return;
    int col = cell_col(c), row = cell_row(c);
    int dir = e->dir_mode;
    int frame_base = 2;
    int nc = col, nr = row;
    for (;;) {
        nc = col; nr = row;
        switch (dir) {
        case 0: nr--; frame_base = 2; break;
        case 1: nc++; frame_base = 5; break;
        case 2: nr++; frame_base = 8; break;
        default: nc--; frame_base = 11; break;
        }
        int in_bounds = (nr >= 0 && nr < 5 && nc >= 0 && nc < 6);
        if (in_bounds) {
            int target = nr * 6 + nc;
            if (g_game.safe_zone[target]) {
                int turn = (nm_rand(0, 2) == 0) ? -1 : 1;
                dir = (dir + turn + 4) % 4;
                continue;
            }
        }
        /* in-bounds non-safe cell, or out-of-bounds exit: accept */
        break;
    }
    e->dir_mode = dir;
    e->anim_counter = 2;
    e->frame = frame_base;
    e->tx = nc * 48 + 20;
    e->ty = nr * 30 + 26;
    int in_bounds = (nr >= 0 && nr < 5 && nc >= 0 && nc < 6);
    if (in_bounds) {
        int target = nr * 6 + nc;
        e->target_cell = target;
        g_game.cell_flags[target] |= 0x40;
    } else {
        e->target_cell = -1;
    }
    if (e->cell >= 0) g_game.cell_flags[e->cell] |= 0x60;
    Job *j = job_find(idx);
    if (j) {
        j->arg = 3;
        j->event_mask = 2;
        int d = g_game.diff_index;
        if (d < 0) d = 0;
        if (d > 11) d = 11;
        static const int intervals[12] = {3,3,3,3,2,2,2,2,1,1,1,1};
        j->reload = intervals[d];
        j->count = intervals[d];
    }
    troggle_reorder(idx);
}

/* troggle controller handler (0x9e8a) */
static void troggle_handler_9e8a(int idx) {
    Entity *e = &g_game.entities[idx];
    Job *j = job_find(idx);
    if (!j) return;
    switch (j->arg) {
    case 1:
        troggle_spawn_init_8416(idx);
        break;
    case 2: {
        j->arg = 3;
        j->event_mask = 2;
        int d = g_game.diff_index;
        if (d < 0) d = 0;
        if (d > 11) d = 11;
        static const int intervals[12] = {3,3,3,3,2,2,2,2,1,1,1,1};
        j->reload = intervals[d];
        j->count = intervals[d];
        troggle_reorder(idx);
        break;
    }
    case 3:
        troggle_update_9f19(idx);
        break;
    case 4:
        troggle_pause_a049(idx);
        break;
    case 5:
        troggle_death_anim_9d41(idx);
        break;
    default:
        break;
    }
    (void)e;
}

/* 0x94e6: muncher movement update + post-arrival input check */
static void muncher_move_update_94e6(void) {
    int arrived = move_entity_871a(0);
    if (!arrived) return;
    int key = input_peek();
    if (key == 0 || key == ' ') {
        /* 0x9aa1: return to idle frame 15 waiting for input */
        Job *mj = job_find(4);
        if (mj) { mj->arg = 4; mj->event_mask = 1; mj->reload = 1; mj->count = 1; }
        Entity *m = &g_game.entities[0];
        m->frame = 15;
        m->anim_counter = 0;
        mark_cell_a15d(m->cell);
        return;
    }
    int blocked = 0;
    int mcell = g_game.entities[0].cell;
    for (int i = 1; i <= g_troggle_count; i++) {
        Entity *t = &g_game.entities[i];
        if (!t->active) continue;
        if (overlap_troggle_cell_8277(mcell, i)) {
            Job *mj = job_find(4);
            if (mj) mj->arg = 6;
            blocked = 1;
            break;
        }
    }
    if (!blocked) {
        if (key < 0) {
            int cell = -key;
            if (cell != mcell) {
                int dir = 0;
                /* direction toward cell */
                int cr = cell_row(cell), cc = cell_col(cell);
                int mr = cell_row(mcell), mc = cell_col(mcell);
                int dx = cc - mc, dy = cr - mr;
                if (dx >= 0 && dx >= (dy < 0 ? -dy : dy)) dir = 1;
                else if (dx < 0 && -dx >= (dy < 0 ? -dy : dy)) dir = 3;
                else if (dy < 0) dir = 0;
                else dir = 2;
                muncher_move_8bba(dir);
            } else {
                Job *mj = job_find(4);
                if (mj) { mj->arg = 4; mj->event_mask = 1; mj->reload = 1; mj->count = 1; }
                g_game.entities[0].frame = 15;
            }
        } else if (key > 0) {
            key = input_pop();
            int dir = -1;
            switch (key) {
            case 'I': case 'i': case 'A': case 'a': dir = 0; break;
            case 'K': case 'k': dir = 1; break;
            case 'M': case 'm': case 'Z': case 'z': dir = 2; break;
            case 'J': case 'j': dir = 3; break;
            default: break;
            }
            if (dir >= 0) muncher_move_8bba(dir);
            else {
                Job *mj = job_find(4);
                if (mj) { mj->arg = 4; mj->event_mask = 1; mj->reload = 1; mj->count = 1; }
                g_game.entities[0].frame = 15;
            }
        }
    }
}

/* 0x947f: muncher idle/input handler */
static void muncher_input_947f(void) {
    int key = input_peek();
    if (key == 0) return;
    if (key < 0) {
        int cell = -key;
        if (cell != g_game.entities[0].cell) {
            int cr = cell_row(cell), cc = cell_col(cell);
            int mr = cell_row(g_game.entities[0].cell);
            int mc = cell_col(g_game.entities[0].cell);
            int dx = cc - mc, dy = cr - mr;
            int adx = dx < 0 ? -dx : dx, ady = dy < 0 ? -dy : dy;
            int dir;
            if (adx >= ady) dir = dx >= 0 ? 1 : 3;
            else dir = dy >= 0 ? 2 : 0;
            muncher_move_8bba(dir);
        }
        return;
    }
    key = input_pop();
    if (key == ' ' || key <= 0) {
        muncher_munch_8a31();
    } else {
        int dir = -1;
        switch (key) {
        case 'I': case 'i': case 'A': case 'a': dir = 0; break;
        case 'K': case 'k': dir = 1; break;
        case 'M': case 'm': case 'Z': case 'z': dir = 2; break;
        case 'J': case 'j': dir = 3; break;
        default: dir = 3; break;
        }
        muncher_move_8bba(dir);
    }
}

/* 0x9aa1: return muncher to idle frame 15 / wait for input */
static void muncher_idle_9aa1(void) {
    Job *mj = job_find(4);
    if (mj) {
        mj->arg = 4;
        mj->event_mask = 1;
        mj->reload = 1;
        mj->count = 1;
    }
    Entity *m = &g_game.entities[0];
    m->frame = 15;
    m->anim_counter = 0;
    mark_cell_a15d(m->cell);
}

/* 0x8bba: begin muncher move */
static void muncher_move_8bba(int dir) {
    Entity *m = &g_game.entities[0];
    int cell = m->cell;
    if (cell < 0) return;
    int col = cell_col(cell), row = cell_row(cell);
    int frame_base = 2;
    if (dir == 0) { row--; frame_base = 2; }
    else if (dir == 1) { col++; frame_base = 5; }
    else if (dir == 2) { row++; frame_base = 8; }
    else if (dir == 3) { col--; frame_base = 11; }
    else { col = -1; }
    if (col < 0 || col >= 6 || row < 0 || row >= 5) {
        muncher_idle_9aa1();
        return;
    }
    m->dir_mode = dir;
    m->tx = col * 48 + 20;
    m->ty = row * 30 + 26;
    m->target_cell = row * 6 + col;
    m->frame = frame_base;
    m->anim_counter = 2;
    m->from_x = m->x;
    m->from_y = m->y;
    m->moving = 1;
    mark_cell_a15d(cell);
    Job *mj = job_find(4);
    if (mj) {
        mj->arg = 3;
        mj->event_mask = 2;
        mj->reload = 1;
        mj->count = 1;
    }
}

/* 0x9b16/0x9a3e: HUD icon state + redraw event */
static void set_icon_state_9a3e(int state) {
    if (g_icon_state != state) set_event(6, 1);
    g_icon_state = state;
    if (state != 2) set_event(6, 1);
    else if (state == 2) { /* original schedules a 60-tick timer job6 */
        job_add(6, 4, 0, 2, 60, 60, 0);
    }
}

/* 0x8a31: munch the cell under the muncher */
static void muncher_munch_8a31(void) {
    Entity *m = &g_game.entities[0];
    int c = m->cell;
    if (c < 0 || c >= NCELLS || g_game.cell_value[c] == 0 ||
        g_game.cell_flags[c] == 0x10) {
        muncher_idle_9aa1();
        return;
    }
    if (g_game.cell_value[c] > 0) sound_event(7); /* 0x8a69 correct chew */
    else sound_event(8);                           /* 0x8a76 wrong chew */
    g_game.munch_value = g_game.cell_value[c];
    g_game.munch_result = g_game.cell_result[c];
    g_game.munch_cell = c;
    g_game.cell_value[c] = 0;
    g_game.cell_flags[c] |= 0x80;
    m->frame = 12;
    m->anim_counter = 0;
    mark_cell_a15d(c);
    Job *mj = job_find(4);
    if (mj) {
        mj->event_mask = 2;
        mj->arg = 5;
        mj->reload = 1;
        mj->count = 1;
        mj->extra = 0;
        mj->handler = 2;
    }
}

/* 0x9aef set job extra */
static void set_current_job_extra_by_id(int id, int v) {
    Job *j = job_find(id);
    if (j) j->extra = v;
}

/* 0x7e7a: add score and extra lives */
static void add_score_original(void) {
    uint32_t old = g_game.score;
    if (g_game.level <= 16)
        g_game.score += nm_score_table[g_game.level > 0 ? g_game.level - 1 : 0];
    else
        g_game.score += 75;
    set_event(4, 1);
    if (g_game.score >= 1000000u) {
        g_game.score = 1000000u;
        g_game.game_over = 1;
        g_game.game_over_timer = 90;
        return;
    }
    int extra = 0;
    if (old < 1000u && g_game.score >= 1000u) extra = 1;
    else if ((old / 10000u) != (g_game.score / 10000u)) extra = 1;
    if (extra) {
        g_game.lives++;
        if (g_game.lives <= 3) set_event(6, 1);
    }
}

/* Show wrong-answer explanation (matches original style strings) */
static void set_wrong_message(int value) {
    char buf[96];
    if (g_game.mode == 0)
        snprintf(buf, sizeof(buf), "%d is not a multiple of %d.", value, g_game.target[0]);
    else if (g_game.mode == 1)
        snprintf(buf, sizeof(buf), "%d is not a factor of %d.", value, g_game.target[1]);
    else if (g_game.mode == 2)
        snprintf(buf, sizeof(buf), "The number \"%d\" is not prime.", value);
    else if (g_game.mode == 3)
        snprintf(buf, sizeof(buf), "The expression does not equal %d.", g_game.target[3]);
    else {
        const char *rel = g_game.ineq_rel == 0 ? "less than" :
                          (g_game.ineq_rel == 1 ? "not equal to" : "greater than");
        snprintf(buf, sizeof(buf), "The expression is not %s %d.", rel, g_game.target[4]);
    }
    snprintf(g_game.message, sizeof(g_game.message), "%s", buf);
    g_game.message_timer = 180;
}

/* 0x9262: muncher lost a life (wrong answer or troggle) */
static void kill_muncher(int wrong) {
    (void)wrong;
    Entity *m = &g_game.entities[0];
    int dead_cell = m->cell;
    m->cell = -1;
    m->target_cell = -1;
    m->moving = 0;
    set_current_job_extra_by_id(4, dead_cell);
    if (dead_cell >= 0) mark_cell_a15d(dead_cell);
    set_icon_state_9a3e(3);
    g_game.lives--;
    if (g_game.lives >= 0) {
        Job *mj = job_find(4);
        if (mj) {
            mj->arg = 2;
            mj->event_mask = 2;
            mj->reload = 1;
            mj->count = 1;
            mj->handler = 2;
        }
    } else {
        job_remove(4);
        g_game.game_over = 1;
        g_game.game_over_timer = 90;
    }
}

static void muncher_caught_kill(void) {
    if (g_game.respawn_timer > 0 || g_game.game_over) return;
    if (g_game.entities[0].cell < 0) return;
    if (g_game.munch_timer > 0) return;
    kill_muncher(0);
    snprintf(g_game.message, sizeof(g_game.message), "Oops! You were eaten by a Troggle!");
    g_game.message_timer = 150;
}

/* 0x95e3: respawn muncher at saved spawn cell if no troggle occupies it */
static void muncher_spawn_95e3(void) {
    if (!board_clear_check_a183()) return;
    Entity *m = &g_game.entities[0];
    int cell = current_job_extra(4);
    if (cell < 0 || cell >= NCELLS) {
        cell = pick_inner_cell();
        set_current_job_extra_by_id(4, cell);
    }
    for (int i = 1; i <= g_troggle_count; i++) {
        Entity *t = &g_game.entities[i];
        if (t->cell == cell || t->target_cell == cell) return; /* retry next tick */
    }
    m->active = 1;
    m->species = 0;
    m->cell = cell;
    m->target_cell = -1;
    m->x = m->tx = cell_x(cell);
    m->y = m->ty = cell_y(cell);
    m->frame = 15;
    m->anim_counter = 0;
    m->moving = 0;
    mark_cell_a15d(cell);
    input_clear();
    Job *mj = job_find(4);
    if (mj) {
        mj->arg = 4;
        mj->event_mask = 1;
        mj->reload = 1;
        mj->count = 1;
    }
    sound_event(12); /* 0x96ae: muncher respawn/collision job begins */
}

/* 0x93a9: munch animation completion tick */
static void munch_completion_93a9(void) {
    anim_tick_7f5b(0);
    mark_cell_a15d(g_game.entities[0].cell);
    if (g_game.munch_timer > 0) g_game.munch_timer--;
    int c = current_job_extra(4) + 1;
    if (c < 7) {
        set_job_extra(4, c);
        return;
    }
    int val = g_game.munch_value;
    if (val > 0) {
        set_icon_state_9a3e(1);
        add_score_original();
        muncher_idle_9aa1();
        if (!g_game.game_over) board_clear_check_a183();
    } else if (val < 0) {
        int dead_cell = g_game.munch_cell;
        int shown = g_game.munch_result != 0 ? g_game.munch_result : (val < 0 ? -val : val);
        kill_muncher(1);
        g_msg_modal = 1;
        g_msg_kind = 0;
        g_msg_value = shown;
        g_msg_result = shown;
        g_msg_cell = dead_cell >= 0 && dead_cell < NCELLS ? dead_cell : 0;
        g_msg_expr_a = g_game.cell_a[g_msg_cell];
        g_msg_expr_b = g_game.cell_b[g_msg_cell];
        g_msg_expr_op = g_game.cell_op[g_msg_cell];
        g_msg_factor_ready = 0;
        g_game.message_timer = 0;
        g_game.message[0] = 0;
        set_icon_state_9a3e(3);
    }
}

/* 0x944d: muncher controller job handler (job 4, handler 2) */
static void muncher_handler_944d(void) {
    Job *mj = job_find(4);
    if (!mj) return;
    switch (mj->arg) {
    case 2:
        muncher_spawn_95e3();
        break;
    case 3:
        muncher_move_update_94e6();
        break;
    case 4:
        muncher_input_947f();
        break;
    case 5:
        munch_completion_93a9();
        break;
    default:
        break;
    }
}

/* Original public PIT scheduler tick is ~29.1375 Hz; our fixed gameplay
   clock is 60 Hz.  Convert original job/interstitial tick counts exactly. */
static int orig_ticks_to_60hz(int t) {
    return (int)((double)t * 60.0 / 29.1375336 + 0.5);
}

/* 0x895e: safe-zone cell selector: row random(0,3)+1, column random(0,4)+1
   (upper-exclusive, interior 3x4), skipping already-protected cells. */
static int choose_safe_zone_cell_895e(void) {
    for (;;) {
        int row = nm_rand(0, 3) + 1;
        int col = nm_rand(0, 4) + 1;
        int cell = row * 6 + col;
        if (!g_game.safe_zone[cell]) return cell;
    }
}

/* 0x9937: recurring safe-zone/"Time out" square callback (Job handler 6).
   arg/active==0: marker inactive, timer expiry activates it (stream 4,
   displacing overlapping Troggles with stream 11).
   arg/active==1: marker active, timer expiry deactivates it (stream 5). */
static void safe_zone_handler_9937(int idx) {
    Job *j = job_find(12 + idx);
    if (!j) return;
    if (j->arg == 1) {
        int cell = j->extra;
        if (cell >= 0 && cell < NCELLS) {
            g_game.safe_zone[cell] = 3; /* one-frame fade marker */
            mark_cell_a15d(cell);
        }
        j->extra = -1;
        j->arg = 0;
        sound_event(5);
        return;
    }
    int cell = choose_safe_zone_cell_895e();
    g_game.safe_zone[cell] = 1;
    j->extra = cell;
    j->arg = 1;
    mark_cell_a15d(cell);
    for (int i = 1; i <= g_troggle_count; i++) {
        if (!overlap_troggle_cell_8277(cell, i)) continue;
        species_cell_effect_81de(i);
        if (!board_clear_check_a183()) return;
        troggle_leave_92dd(i);
        sound_event(11); /* 0x99fc: safe-zone displacement */
    }
    sound_event(4); /* 0x9a2f: Time Out square activates */
}

/* 0x85c1: attract demo action chooser (job 7, selector 5). */
static void attract_controller_85c1(void) {
    Job *j = job_find(7);
    if (j) {
        int d = orig_ticks_to_60hz(nm_rand(0, 30) + 15);
        j->reload = d;
        j->count = d;
    }
    Entity *m = &g_game.entities[0];
    int cell = m->cell;
    if (cell < 0 || cell >= NCELLS) return;
    int val = g_game.cell_value[cell];
    if (val > 0) {
        input_push(' ');
        return;
    }
    if (val < 0) {
        if (nm_rand(0, 10) == 0) input_push(' ');
        return;
    }
    int initial = nm_rand(0, 4);
    int chosen = -1;
    for (int k = 0; k < 4; k++) {
        int d = (initial + k) & 3;
        int nr = cell_row(cell) + dir_dr(d);
        int nc = cell_col(cell) + dir_dc(d);
        if (nr < 0 || nr >= 5 || nc < 0 || nc >= 6) continue;
        int tc = nr * 6 + nc;
        if (g_game.cell_value[tc] > 0) { chosen = d; break; }
    }
    if (chosen < 0) chosen = initial;
    static const int dir_keys[4] = {'I', 'K', 'M', 'J'};
    input_push(dir_keys[chosen]);
}

/* Initialize a level's entities and jobs */
static void start_level_jobs(int start_cell) {
    jobs_reset();
    memset(g_event_flag, 0, sizeof(g_event_flag));
    memset(g_saved_cell, 0, sizeof(g_saved_cell));
    input_clear();
    g_icon_state = 2;
    g_hide_level = 0;
    g_level_clear_pending = 0;
    g_msg_modal = 0;
    detect_cpu_speed();

    /* Physical job order: safe zones (IDs 12+), player ID 4, Troggles 1..N,
       fixed controllers, then demo ID 7. */
    for (int i = 0; i < g_pending_safe_count; i++) {
        int active = g_pending_safe_active[i];
        int cell = g_pending_safe_cell[i];
        if (active && cell >= 0 && cell < NCELLS) g_game.safe_zone[cell] = 1;
        job_add(12 + i, 6, active ? 1 : 0, 2,
                g_pending_safe_period[i], g_pending_safe_period[i],
                active ? cell : -1);
    }

    Entity *m = &g_game.entities[0];
    memset(m, 0, sizeof(*m));
    m->active = 1;
    m->species = 0;
    m->dir_mode = 2;
    m->cell = -1;
    m->target_cell = -1;
    m->frame = -1;
    m->x = m->tx = cell_x(start_cell);
    m->y = m->ty = cell_y(start_cell);
    /* template 0x674 with extra dword modified to spawn cell */
    job_add(4, 2, 2, 2, 1, 1, start_cell);

    /* Troggles: entities 1..count */
    int d = g_game.diff_index;
    if (d < 0) d = 0;
    if (d > 11) d = 11;
    int nt = nm_troggle_count[d];
    g_troggle_count = nt;
    g_game.entity_count = nt + 1;
    for (int i = 0; i < 3; i++) g_troggle_order[i] = (i < nt) ? i + 1 : 0;
    for (int i = 1; i <= nt; i++) {
        Entity *t = &g_game.entities[i];
        memset(t, 0, sizeof(*t));
        t->active = 1;
        t->cell = -1;
        t->target_cell = -1;
        t->frame = -1;
        t->dir_mode = 0;
        /* species weights: 0x5be indexed by diff_index * 10 bytes / 5 words */
        int weights[5];
        for (int k = 0; k < 5; k++)
            weights[k] = nm_species_weights[d][k];
        int r = nm_rand(0, 100), acc = 0, sp = 1;
        for (int k = 0; k < 5; k++) {
            acc += weights[k];
            if (r < acc) { sp = k + 1; break; }
        }
        if (sp < 1 || sp > 5) sp = 1;
        t->species = sp;
        int speed = nm_troggle_speed[d] + nm_rand(0, 90);
        job_add(i, 1, 1, 2, speed, speed, 0);
    }
    for (int i = nt + 1; i <= MAX_TROGGLES; i++)
        memset(&g_game.entities[i], 0, sizeof(Entity));

    /* 0x9856: demo setup adds the 20-byte job at DS:0730 (id 7, selector 5),
       mask 2, initial 30 original ticks -> 62 ticks at 60 Hz. */
    if (g_attract_active) {
        int d = orig_ticks_to_60hz(30);
        job_add(7, 5, 0, 2, d, d, 0);
    }
    /* Job 8 renders board on event flag 3; not needed in immediate-mode renderer.
       Job 9/10 update score/lives labels; likewise unnecessary. */
    set_event(3, 1);
    set_event(5, 1);
}

/* Run one original scheduler tick. */
static void scheduler_tick(void) {
    g_event_flag[1] = (g_q_count != 0);
    int mask = 3; /* bit1 (event/input wake) + bit2 (timer) */
    for (int i = 0; i < NJOBS; i++) {
        Job *j = &g_jobs[i];
        if (!j->active) continue;
        int trig = 0;
        if (j->event_mask == 1) {
            int idx = j->reload & 0xffff;
            if (idx >= 0 && idx < 8 && g_event_flag[idx]) trig = 1;
        } else if (j->event_mask == 2) {
            j->count--;
            if (j->count <= 0) {
                j->count = j->reload;
                trig = 1;
            }
        } else if (j->event_mask & mask) {
            trig = 1;
        }
        if (!trig) continue;
        int id = j->id;
        int handler = j->handler;
        switch (handler) {
        case 1:
            if (id >= 1 && id <= 3) troggle_handler_9e8a(id);
            break;
        case 2:
            if (id == 4) muncher_handler_944d();
            break;
        case 3:
            set_event(5, 0);
            g_hide_level = 0;
            job_remove(id);
            break;
        case 4:
            g_icon_state = 2;
            set_event(6, 1);
            job_remove(id);
            break;
        case 5:
            if (id == 7) attract_controller_85c1();
            break;
        case 6:
            if (id >= 12 && id <= 13) safe_zone_handler_9937(id - 12);
            break;
        default:
            break;
        }
    }
}

/* ---------- game flow ---------- */
static void set_message(const char *s, int ticks) {
    snprintf(g_game.message, sizeof(g_game.message), "%s", s);
    g_game.message_timer = ticks;
}

static int any_correct_left(void) {
    for (int i = 0; i < NCELLS; i++) if (g_game.cell_value[i] > 0) return 1;
    return 0;
}

static int pick_inner_cell(void) {
    int col = nm_rand(0, 4) + 1;
    int row = nm_rand(0, 3) + 1;
    return row * 6 + col;
}

static void next_level(void) {
    g_game.level++;
    if (g_game.diff_index < 11) g_game.diff_index++;
    if (g_game.selected_mode == 5) {
        int enabled[5], n = 0;
        for (int i = 0; i < 5; i++) if (cfg_get_byte(0x28 + i)) enabled[n++] = i;
        if (n == 0) g_game.mode = nm_rand(0, 5);
        else g_game.mode = enabled[nm_rand(0, n)];
    } else {
        g_game.mode = g_game.selected_mode;
    }
    advance_targets();
    /* 0xfb16: relation is forced to Greater Than only for Inequality with
       target 1; otherwise a new random relation is drawn even when the
       current board mode is not Inequality. */
    if (g_game.mode == 4 && g_game.target[4] == 1)
        g_game.ineq_rel = 2;
    else
        g_game.ineq_rel = nm_rand(0, 3);
    int correct_count = 0;
    do {
        correct_count = 0;
        for (int i = 0; i < NCELLS; i++) {
            gen_cell(i);
            g_game.cell_flags[i] = 0x20;
            if (g_game.cell_value[i] > 0) correct_count++;
        }
    } while (correct_count < 2);
    memset(g_game.safe_zone, 0, sizeof(g_game.safe_zone));
    int d = g_game.diff_index;
    if (d < 0) d = 0;
    if (d > 11) d = 11;
    /* 0x8cc8 / initializeSafeZones runs BEFORE the player initializer:
       each recurring safe-zone job draws one fixed random(0,210)+210 period
       (210..419 original ticks); seeded-active jobs then draw their cell via
       row random(0,3)+1, column random(0,4)+1. */
    g_pending_safe_count = nm_safe_job_limit[d];
    if (g_pending_safe_count > 2) g_pending_safe_count = 2;
    int initially_active = nm_safe_zone_count[d];
    for (int i = 0; i < g_pending_safe_count; i++) {
        int period = orig_ticks_to_60hz(nm_rand(0, 210) + 210);
        g_pending_safe_period[i] = period;
        int active = (i < initially_active);
        g_pending_safe_active[i] = active;
        g_pending_safe_cell[i] = active ? choose_safe_zone_cell_895e() : -1;
    }
    int start = pick_inner_cell();
    g_game.cell_value[start] = 0;
    g_game.cell_text[start][0] = 0;
    g_game.cell_result[start] = 0;
    g_game.paused = 0;
    g_game.quit_confirm = 0;
    g_game.level_clear_timer = 0;
    g_game.respawn_timer = 0;
    g_game.game_over = 0;
    g_game.game_over_timer = 0;
    g_game.munch_timer = 0;
    g_game.message_timer = 0;
    g_game.message[0] = 0;
    g_game.level_intro_timer = 0;
    g_game.munch_cell = -1;
    g_game.pending_dir = -1;
    start_level_jobs(start);
}

void game_init_rng(void) {
    /* original startup: detect CPU speed (0xc9ad) then srand(time(NULL)) */
    detect_cpu_speed();
    nm_seed_rng((uint32_t)time(NULL));
}

static void prepare_cartoon_order_101(int completed_level) {
    if (completed_level == 1) {
        for (int i = 0; i < 5; i++) g_cartoon_order[i] = i;
        g_cartoon_order_index = 0;
    }
    if (g_cartoon_order_index != 0) return;
    for (int i = 0; i < 5; i++) {
        int j = nm_rand(0, 5);
        int t = g_cartoon_order[j];
        g_cartoon_order[j] = g_cartoon_order[i];
        g_cartoon_order[i] = t;
    }
}

static void finish_level_cartoon(void) {
    if (!g_scene_active) return;
    g_scene_active = 0;
    g_scene_phase = SCENE_IDLE;
    scene_free(&g_scene);
    sound_stop_all();
    sound_set_scene_bank_active(0);
    g_cartoon_order_index++;
    if (g_cartoon_order_index >= 5) g_cartoon_order_index = 0;
    next_level();
}

typedef struct { int left, top, right, bottom; } SceneRect;

static int scene_actor_rect(const SceneActor *a, SceneRect *r) {
    if (!a || a->frame < 0) return 0;
    const NmBtmp *bt = nm_get_btmp(g_scene_image);
    if (!bt || a->frame >= bt->count) return 0;
    const NmBtmpEntry *e = &bt->entries[a->frame];
    int left = e->b;
    int top = e->a;
    int width = (int)e->d - (int)e->b + 1;
    int height = (int)e->c - (int)e->a + 1;
    if (width <= 0 || height <= 0) return 0;
    r->left = a->x;
    r->top = a->y;
    r->right = a->x + width;
    r->bottom = a->y + height;
    return 1;
}

static int scene_rect_intersects(const SceneRect *a, const SceneRect *b) {
    return a->left < b->right && b->left < a->right &&
           a->top < b->bottom && b->top < a->bottom;
}

static void scene_clear_rect(uint8_t *surface, const SceneRect *r) {
    int l = r->left < 0 ? 0 : r->left;
    int t = r->top < 0 ? 0 : r->top;
    int rr = r->right > SCREEN_W ? SCREEN_W : r->right;
    int b = r->bottom > SCREEN_H ? SCREEN_H : r->bottom;
    if (l >= rr || t >= b) return;
    for (int y = t; y < b; y++)
        memset(surface + y * SCREEN_W + l, 3, (size_t)(rr - l));
}

static void scene_blit_actor(uint8_t *surface, const SceneActor *a) {
    if (!a || !a->visible || a->ended || a->frame < 0) return;
    const NmBtmp *bt = nm_get_btmp(g_scene_image);
    if (!bt || a->frame >= bt->count) return;
    const NmBtmpEntry *e = &bt->entries[a->frame];
    const NmPcx *pcx = nm_get_pcx((int)e->id);
    if (!pcx) return;
    int sx = e->b, sy = e->a;
    int w = (int)e->d - sx + 1;
    int h = (int)e->c - sy + 1;
    for (int y = 0; y < h; y++) {
        int dy = a->y + y;
        int syp = sy + y;
        if (dy < 0 || dy >= SCREEN_H || syp < 0 || syp >= pcx->h) continue;
        for (int x = 0; x < w; x++) {
            int dx = a->x + x;
            int sxp = sx + x;
            if (dx < 0 || dx >= SCREEN_W || sxp < 0 || sxp >= pcx->w) continue;
            uint8_t idx = pcx->pixels[syp * pcx->w + sxp];
            /* Original cutscene actor blit (0x1a254 -> VGA256 driver
               0x1aaed) is a raw rect copy with no color key or alpha mask;
               palette index 255 is opaque white like the scene backdrop and
               is required to cover actors hidden by later frames (e.g. the
               explosion aftermath in scene 2). */
            surface[dy * SCREEN_W + dx] = idx;
        }
    }
}

static void scene_reset_surface(void) {
    memset(g_scene_surface, 3, sizeof(g_scene_surface));
}

/* Apply original retained-surface paint events. Baked pieces remain in the
   surface until a later actor's clean/update rectangle overwrites them. */
static void scene_apply_paint_events(void) {
    for (int ei = 0; ei < g_scene.event_count; ei++) {
        const ScenePaintEvent *ev = &g_scene.events[ei];
        if (!ev->dirty) continue;
        int prev_vis = ev->previous_actor.visible && !ev->previous_actor.ended;
        int cur_vis = ev->actor.visible && !ev->actor.ended;
        if (!prev_vis && !cur_vis) continue;
        int moved = ev->previous_actor.x != ev->actor.x ||
                    ev->previous_actor.y != ev->actor.y;
        SceneRect dirty[2];
        int nd = 0;
        SceneRect pr, cr;
        int have_pr = prev_vis && scene_actor_rect(&ev->previous_actor, &pr);
        int have_cr = cur_vis && scene_actor_rect(&ev->actor, &cr);
        if (prev_vis && (!cur_vis || moved) && have_pr)
            dirty[nd++] = pr;
        if (cur_vis && have_cr)
            dirty[nd++] = cr;
        if (!nd) continue;
        if (prev_vis && (!cur_vis || moved) && have_pr)
            scene_clear_rect(g_scene_surface, &pr);
        if (cur_vis && have_cr)
            scene_clear_rect(g_scene_surface, &cr);
        memcpy(g_scene_temp, g_scene_surface, sizeof(g_scene_surface));
        /* Original scene+6 list is traversed head (last-created thread) to
           tail (first-created thread), opposite to the script thread order. */
        for (int i = g_scene.actor_count - 1; i >= 0; i--) {
            const SceneActor *a = &g_scene.actors[i];
            if (!a->visible || a->ended) continue;
            SceneRect ar;
            if (!scene_actor_rect(a, &ar)) continue;
            int hits = 0;
            for (int d = 0; d < nd; d++)
                if (scene_rect_intersects(&ar, &dirty[d])) { hits = 1; break; }
            if (hits) scene_blit_actor(g_scene_temp, a);
        }
        for (int d = 0; d < nd; d++) {
            const SceneRect *r = &dirty[d];
            int l = r->left < 0 ? 0 : r->left;
            int t = r->top < 0 ? 0 : r->top;
            int rr = r->right > SCREEN_W ? SCREEN_W : r->right;
            int bb = r->bottom > SCREEN_H ? SCREEN_H : r->bottom;
            for (int y = t; y < bb; y++)
                memcpy(g_scene_surface + y * SCREEN_W + l,
                       g_scene_temp + y * SCREEN_W + l, (size_t)(rr - l));
        }
    }
}

static int load_scene_resources(int scene_idx) {
    static const uint16_t scene0[12] = {8,5,7,6,9,10,11,0,1,2,3,4};
    static const uint16_t scene1[10] = {11,4,5,6,2,1,3,7,8,9};
    static const uint16_t scene2[9] = {7,9,10,12,4,0,5,1,6};
    static const uint16_t scene3[9] = {10,9,4,5,6,0,1,3,2};
    static const uint16_t scene4[7] = {8,7,1,2,4,3,0};
    if (scene_idx < 0 || scene_idx > 4) return 0;
    g_scene_image = 2013 + scene_idx * 2;
    const NmBlob *b = nm_get_scpt(g_scene_image - 1);
    scene_init(&g_scene);
    const uint16_t *order = scene0; int n = 12;
    if (scene_idx == 1) { order = scene1; n = 10; }
    else if (scene_idx == 2) { order = scene2; n = 9; }
    else if (scene_idx == 3) { order = scene3; n = 9; }
    else if (scene_idx == 4) { order = scene4; n = 7; }
    if (!b || !scene_load(&g_scene, b->data, b->len, order, n)) {
        scene_free(&g_scene);
        return 0;
    }
    const NmBtmp *bt = nm_get_btmp(g_scene_image);
    g_scene.frame_count = bt ? bt->count : 0;
    g_scene_index = scene_idx;
    g_scene_accum = 0.0;
    scene_reset_surface();
    /* 0x0f33d / 0x0f4b3: stop channels, load the scene ADLI/PSND bank and set
       DS:138a=1 for the duration of the scene. */
    sound_stop_all();
    sound_set_adli_bank(11 + g_scene_index);
    sound_set_scene_bank_active(1);
    return 1;
}

static int load_scene_script(int scene_idx) {
    if (!load_scene_resources(scene_idx)) return 0;
    g_scene_active = 1;
    g_scene_phase = SCENE_PLAY;
    sound_event(0xa6);
    return 1;
}

static void start_level_cartoon(void) {
    prepare_cartoon_order_101(g_game.level);
    int scene_idx = g_cartoon_order[g_cartoon_order_index];
    g_scene_pending_idx = scene_idx;
    g_scene_image = 2013 + scene_idx * 2;
    g_scene_active = 1;
    /* 0x0f1c7..0x0f1d5: configure wipe speed/delay and wipe to cyan resource
       0x17a3 (index 11) before scene loading. */
    g_scene_phase = SCENE_CYAN_WIPE;
    g_scene_timer = 0;
    gfx_transition_begin_solid(11, 2, 18);
}

#ifdef NM_DEBUG_CUTSCENES
void game_debug_stop_cutscene(void) {
    if (g_scene_active) {
        g_scene_active = 0;
        g_scene_phase = SCENE_IDLE;
        scene_free(&g_scene);
        sound_stop_all();
        sound_set_scene_bank_active(0);
    }
    g_scene_debug = 0;
}

void game_debug_start_cutscene(int scene_index) {
    if (scene_index < 0 || scene_index > 4) return;
    game_debug_stop_cutscene();
    g_scene_debug = 1;
    if (!load_scene_script(scene_index)) {
        g_scene_debug = 0;
        ui_enter_title();
    }
}

int game_debug_scene_active(void) {
    return g_scene_active && g_scene_debug;
}
#endif

static void draw_level_cartoon(void) {
    if (g_scene_phase == SCENE_CYAN_WIPE || g_scene_phase == SCENE_CYAN_HOLD) {
        gfx_clear(11);
        return;
    }
    gfx_set_palette_pcx(g_scene_image);
    /* 0x0f22f: VGA palette entry 0 is explicitly set to white before the
       white wipe and remains white for scene rendering. */
    g_pal[0] = 255; g_pal[1] = 255; g_pal[2] = 255;
    memcpy(g_fb, g_scene_surface, sizeof(g_scene_surface));
}

static void game_start_demo_internal(int first_board) {
    if (first_board) sound_stop_all();
    memset(&g_game, 0, sizeof(g_game));
    g_attract_active = 1;
    g_attract_phase = ATTRACT_BOARD;
    g_attract_timer = 0;
    g_attract_wipe_frame = 0;
    g_attract_wipe_collision = 0;
    g_msg_modal = 0; g_msg_kind = 0; g_level_clear_pending = 0;
    g_hide_level = 0; g_icon_state = 2;
    g_game.selected_mode = 5; /* Challenge-like component selection */
    g_game.mode = 0;
    g_game.score = 0;
    g_game.lives = 3;
    /* 0x89fd random(0,9); board setup advances tier and visible level once. */
    int roll = nm_rand(0, 9);
    g_game.diff_index = roll;
    g_game.level = roll + 1;
    g_game.pending_dir = -1;
    g_game.munch_cell = -1;
    content_to_ranges();
    init_targets();
    next_level();
    const NmPcx *menu = nm_get_pcx(0x1779);
    if (menu) memcpy(g_pal, menu->palette, 768);
    g_pal[0] = 0; g_pal[1] = 0; g_pal[2] = 121;
    /* 0x89ea / 0x129be: demo board setup starts GSND 16 (event 0x90). */
    if (first_board) sound_event(0x90);
}

void game_start_demo(void) {
    game_start_demo_internal(1);
}

int game_attract_active(void) { return g_attract_active; }
int game_attract_wants_score(void) {
    return g_attract_active &&
           (g_attract_phase == ATTRACT_BOARD ||
            g_attract_phase == ATTRACT_FEEDBACK ||
            g_attract_phase == ATTRACT_BOARD_HOLD ||
            g_attract_phase == ATTRACT_WIPE_HALL);
}

void game_start(int mode) {
    /* Normal board setup stops the resident stream (0x89c2 / GSND 0). */
    sound_stop_all();
    if (g_scene_active) {
        g_scene_active = 0;
        g_scene_phase = SCENE_IDLE;
        scene_free(&g_scene);
        sound_set_scene_bank_active(0);
    }
    /* Old PCX-effect wipe used by 0x1175a before the new board is shown. */
    gfx_transition_begin_live(2, 14);
    g_attract_active = 0;
    memset(&g_game, 0, sizeof(g_game));
    g_game.selected_mode = mode;
    g_game.mode = (mode == 5) ? 0 : mode;
    g_game.score = 0;
    g_game.lives = 3;
    g_game.level = 0;
    g_game.diff_index = -1;
    g_game.pending_dir = -1;
    g_game.munch_cell = -1;
    content_to_ranges();
    init_targets();
    /* Challenge selection happens once in next_level (0xfad9). */
    next_level();
    /* Original game-screen palette setup */
    const NmPcx *menu = nm_get_pcx(0x1779);
    if (menu) memcpy(g_pal, menu->palette, 768);
    g_pal[0] = 0; g_pal[1] = 0; g_pal[2] = 121;
}

int game_is_over(void) { return g_game.game_over && g_game.game_over_timer <= 0; }
void game_cleanup(void) {}

static void game_board_tick(void) {
    scheduler_tick();
    /* Continuous muncher/troggle contact check: prevents walking through a
       troggle while preserving the original chomp animation/timer. */
    if (g_game.game_over || g_level_clear_pending) return;
    if (g_attract_active && g_attract_phase != ATTRACT_BOARD) return;
    Entity *m = &g_game.entities[0];
    Job *mj = job_find(4);
    if (m->cell >= 0 && mj && !g_game.safe_zone[m->cell] &&
        (mj->arg == 3 || mj->arg == 4 || mj->arg == 6)) {
        for (int i = 1; i <= g_troggle_count; i++) {
            Entity *t = &g_game.entities[i];
            if (!t->active) continue;
            if (!overlap_troggle_cell_8277(m->cell, i)) continue;
            if (mj->arg == 3 || mj->arg == 4) mj->arg = 6;
            Job *tj = job_find(i);
            if (tj && (tj->arg == 4 || tj->arg == 6)) {
                troggle_caught_8db6(i);
            }
            break;
        }
    }
}

static void attract_begin_hall_transition(int collision) {
    g_attract_wipe_collision = collision;
    g_attract_phase = ATTRACT_BOARD_HOLD;
    /* 39 capture frames after a terminal = 0.5565 s ~= 33 ticks at 60 Hz. */
    g_attract_timer = 33;
}

static void attract_update(int ticks) {
    for (int tick = 0; tick < ticks; tick++) {
        switch (g_attract_phase) {
        case ATTRACT_BOARD:
            if (g_game.message_timer > 0) g_game.message_timer--;
            if (g_msg_modal || g_game.game_over) {
                g_attract_wipe_collision = (g_msg_modal && g_msg_kind == 1);
                g_attract_phase = ATTRACT_FEEDBACK;
                g_attract_timer = orig_ticks_to_60hz(150);
                break;
            }
            game_board_tick();
            break;
        case ATTRACT_FEEDBACK:
            if (g_game.message_timer > 0) g_game.message_timer--;
            if (--g_attract_timer <= 0) {
                g_msg_modal = 0;
                g_msg_kind = 0;
                g_msg_value = 0;
                g_attract_phase = ATTRACT_BOARD_HOLD;
                g_attract_timer = 33;
            }
            break;
        case ATTRACT_BOARD_HOLD:
            if (--g_attract_timer <= 0) {
                g_attract_phase = ATTRACT_WIPE_HALL;
                g_attract_wipe_frame = 0;
                g_attract_wipe_steps = g_attract_wipe_collision ? 6 : 7;
                g_attract_timer = g_attract_wipe_steps;
            }
            break;
        case ATTRACT_WIPE_HALL:
            if (g_attract_timer > 1) {
                g_attract_timer--;
                g_attract_wipe_frame++;
            } else {
                g_attract_timer = 0;
                g_attract_phase = ATTRACT_HALL;
                g_attract_timer = orig_ticks_to_60hz(450);
            }
            break;
        case ATTRACT_HALL:
            if (--g_attract_timer <= 0) {
                g_attract_phase = ATTRACT_WIPE_SPLASH;
                g_attract_wipe_frame = 0;
                g_attract_timer = 6;
            }
            break;
        case ATTRACT_WIPE_SPLASH:
            if (g_attract_timer > 1) {
                g_attract_timer--;
                g_attract_wipe_frame++;
            } else {
                g_attract_timer = 0;
                g_attract_phase = ATTRACT_SPLASH;
                g_attract_timer = orig_ticks_to_60hz(450);
            }
            break;
        case ATTRACT_SPLASH:
            if (--g_attract_timer <= 0) {
                g_attract_phase = ATTRACT_WIPE_BOARD;
                g_attract_wipe_frame = 0;
                g_attract_timer = 9;
            }
            break;
        case ATTRACT_WIPE_BOARD:
            if (g_attract_timer > 1) {
                g_attract_timer--;
                g_attract_wipe_frame++;
            } else {
                g_attract_timer = 0;
                game_start_demo_internal(0);
            }
            break;
        }
    }
}

void game_update(int ticks) {
    gfx_transition_advance_ticks(ticks);
    if (g_scene_active) {
        if (!g_scene_debug) {
            switch (g_scene_phase) {
            case SCENE_CYAN_WIPE:
                if (!gfx_transition_active()) {
                    g_scene_phase = SCENE_CYAN_HOLD;
                    g_scene_timer = orig_ticks_to_60hz(15);
                }
                return;
            case SCENE_CYAN_HOLD:
                g_scene_timer -= ticks;
                if (g_scene_timer > 0) return;
                if (!load_scene_resources(g_scene_pending_idx)) {
                    finish_level_cartoon();
                    return;
                }
                /* 0xf22f..0xf251: palette entry 0 white, then wipe resource
                   0x17a5 (index 0) over cyan in reverse orientation. */
                g_scene_phase = SCENE_WHITE_WIPE;
                gfx_transition_begin_solid(0, 1, 18);
                return;
            case SCENE_WHITE_WIPE:
                if (!gfx_transition_active()) {
                    g_scene_phase = SCENE_PRE_MUSIC;
                    /* Original 0x2617:2 delay(10 ms). */
                    g_scene_timer = 1;
                }
                return;
            case SCENE_PRE_MUSIC:
                g_scene_timer -= ticks;
                if (g_scene_timer > 0) return;
                g_scene_phase = SCENE_PLAY;
                sound_event(0xa6);
                break;
            case SCENE_TEARDOWN_HOLD:
                g_scene_timer -= ticks;
                if (g_scene_timer > 0) return;
                /* 0xf490..0xf49e: stop sound and wait 15 public ticks. */
                sound_stop_all();
                g_scene_phase = SCENE_SOUND_WAIT;
                g_scene_timer = orig_ticks_to_60hz(15);
                return;
            case SCENE_SOUND_WAIT:
                g_scene_timer -= ticks;
                if (g_scene_timer > 0) return;
                finish_level_cartoon();
                return;
            case SCENE_PLAY:
            default:
                break;
            }
        }
        /* Original scene VM advances every 3 public PIT ticks (~9.7125 Hz),
           i.e. 6.1776 ticks of the 60 Hz port clock. */
        g_scene_accum += ticks;
        const double step = 60.0 * 3.0 / ORIGINAL_TICKS_PER_SECOND;
        while (g_scene_accum >= step && g_scene_active) {
            g_scene_accum -= step;
            scene_tick(&g_scene);
            if (g_scene.valid) scene_apply_paint_events();
            for (int i = 0; i < g_scene.callback_count; i++) {
                uint16_t ev = g_scene.callbacks[i];
                if (ev <= 0xff)
                    sound_event((int)ev); /* DS:138a adds +3 to active bank */
            }
            if (g_scene.finished || !g_scene.valid) {
                if (g_scene_debug) {
                    int idx = g_scene_index;
                    scene_free(&g_scene);
                    g_scene_active = 0;
                    if (!load_scene_script(idx)) {
                        g_scene_debug = 0;
                        ui_enter_title();
                    }
                    break;
                }
                /* 0xf2f7/0x0f3b5: hold last frame for up to 50 PIT ticks. */
                g_scene_phase = SCENE_TEARDOWN_HOLD;
                g_scene_timer = orig_ticks_to_60hz(50);
                break;
            }
        }
        return;
    }
    if (g_attract_active) {
        attract_update(ticks);
        return;
    }
    if (g_game.paused || g_game.quit_confirm) return;
    for (int tick = 0; tick < ticks; tick++) {
        if (g_game.message_timer > 0) g_game.message_timer--;
        if (g_msg_modal) continue;
        if (g_game.game_over) {
            if (g_game.game_over_timer > 0) g_game.game_over_timer--;
            if (g_game.game_over_timer == 0) {
                extern void game_finish_to_ui(void);
                game_finish_to_ui();
            }
            continue;
        }
        if (g_level_clear_pending) {
            if (g_game.level_clear_timer > 0) g_game.level_clear_timer--;
            if (g_game.level_clear_timer == 0) {
                g_level_clear_pending = 0;
                if (g_game.level % 3 == 0)
                    start_level_cartoon();
                else
                    next_level();
            }
            continue;
        }
        game_board_tick();
    }
}

void game_mouse_click(int x, int y) {
    if (g_scene_active) return;
    if (g_attract_active) return;
    if (g_msg_modal) { game_key(K_SPACE); return; }
    if (g_game.quit_confirm) {
        if (x >= 113 && x <= 157 && y >= 109 && y <= 118) {
            g_quit_sel = 1;
            game_key(K_ENTER);
        } else if (x >= 163 && x <= 199 && y >= 109 && y <= 118) {
            g_quit_sel = 2;
            game_key(K_ENTER);
        }
        return;
    }
    if (g_game.paused || g_game.game_over || g_level_clear_pending) return;
    /* 0x137d6 board mouse handler: map click to cell, push negative cell
       key just like the original (cell 0 -> 0 is ignored). */
    if (x >= 0x14 && x < 0x134 && y >= 0x1a && y < 0xb0) {
        int row = (y - 0x1a) / 30;
        int col = (x - 0x14) / 48;
        int cell = row * 6 + col;
        if (cell < 0 || cell >= NCELLS) return;
        int kw = -cell;
        if (kw != 0) input_push(kw);
    }
}

void game_key(int key) {
#ifdef NM_DEBUG_CUTSCENES
    if (g_scene_active && g_scene_debug) {
        if (key == K_ESC) {
            game_debug_stop_cutscene();
            ui_enter_title();
        } else if (key >= '1' && key <= '5') {
            int idx = key - '1';
            scene_free(&g_scene);
            g_scene_active = 0;
            if (!load_scene_script(idx)) { g_scene_debug = 0; ui_enter_title(); }
        } else if (key == K_LEFT || key == K_RIGHT) {
            int idx = g_scene_index + (key == K_RIGHT ? 1 : -1);
            if (idx < 0) idx = 4;
            if (idx > 4) idx = 0;
            scene_free(&g_scene);
            g_scene_active = 0;
            if (!load_scene_script(idx)) { g_scene_debug = 0; ui_enter_title(); }
        } else if (key == K_SPACE || key == K_ENTER) {
            int idx = g_scene_index;
            scene_free(&g_scene);
            g_scene_active = 0;
            if (!load_scene_script(idx)) { g_scene_debug = 0; ui_enter_title(); }
        }
        return;
    }
#endif
    if (g_scene_active) {
        /* Original cutscenes are script-driven; only the 50-tick teardown
           wait (0xa7e:0x945) is interruptible by a key. */
        if (g_scene_phase == SCENE_TEARDOWN_HOLD && key)
            g_scene_timer = 0;
        return;
    }
    if (g_attract_active) {
        /* Any key exits the demo back to the title/main menu and retires its
           resident score with GSND 0 (original 0x10d20). */
        g_attract_active = 0;
        g_msg_modal = 0;
        sound_stop_all();
        ui_enter_menu();
        return;
    }
    if (g_msg_modal) {
        if (key == K_SPACE || key == K_ENTER || key == K_ESC)
            g_msg_modal = 0;
        return;
    }
    if (g_game.quit_confirm) {
        /* 0xc5b3 + 0x1218:0x0def generic Yes/No dialog.  Left/Y/y select
           Yes, Right/N/n select No, Enter confirms the current selection,
           Esc cancels, and other keys are ignored. */
        if (key == K_LEFT || key == 'y' || key == 'Y') {
            g_quit_sel = 1;
        } else if (key == K_RIGHT || key == 'n' || key == 'N') {
            g_quit_sel = 2;
        } else if (key == K_UP || key == K_DOWN) {
            /* No change for the two-option horizontal selection. */
        } else if (key == K_ENTER) {
            if (g_quit_sel == 1) {
                g_game.quit_confirm = 0;
                g_game.aborted = 1;
                g_game.game_over = 1;
                g_game.game_over_timer = 1;
            } else {
                g_game.quit_confirm = 0;
            }
            g_quit_sel = 2;
        } else if (key == K_ESC) {
            g_game.quit_confirm = 0;
            g_quit_sel = 2;
        }
        return;
    }
    if (key == K_ESC) { g_game.quit_confirm = 1; g_quit_sel = 2; return; }
    if (key == K_ENTER) { g_game.paused = !g_game.paused; return; }
    if (g_game.paused) return;
    if (g_game.game_over || g_level_clear_pending) return;
    int k = 0;
    switch (key) {
    case K_UP: k = 'I'; break;
    case K_RIGHT: k = 'K'; break;
    case K_DOWN: k = 'M'; break;
    case K_LEFT: k = 'J'; break;
    case 'i': case 'I': case 'a': case 'A': k = 'I'; break;
    case 'k': case 'K': k = 'K'; break;
    case 'm': case 'M': case 'z': case 'Z': k = 'M'; break;
    case 'j': case 'J': k = 'J'; break;
    case K_SPACE: k = ' '; break;
    default: return;
    }
    input_push(k);
}

/* ---------- rendering ---------- */
static void draw_safe_markers(int x, int y, uint8_t color) {
    gfx_fill_rect(x + 1, y + 1, x + 9, y + 1, color);
    gfx_fill_rect(x + 1, y + 1, x + 1, y + 9, color);
    gfx_fill_rect(x + 39, y + 1, x + 47, y + 1, color);
    gfx_fill_rect(x + 47, y + 1, x + 47, y + 9, color);
    gfx_fill_rect(x + 1, y + 29, x + 9, y + 29, color);
    gfx_fill_rect(x + 1, y + 21, x + 1, y + 29, color);
    gfx_fill_rect(x + 39, y + 29, x + 47, y + 29, color);
    gfx_fill_rect(x + 47, y + 21, x + 47, y + 29, color);
}

static const char *rule_text(char *buf, size_t n) {
    if (g_game.mode == 0) snprintf(buf, n, "Multiples of %d", g_game.target[0]);
    else if (g_game.mode == 1) snprintf(buf, n, "Factors of %d", g_game.target[1]);
    else if (g_game.mode == 2) snprintf(buf, n, "Prime Numbers");
    else if (g_game.mode == 3) snprintf(buf, n, "Equals %d", g_game.target[3]);
    else {
        const char *rel = g_game.ineq_rel == 0 ? "Less Than" :
                          (g_game.ineq_rel == 1 ? "Not Equal to" : "Greater Than");
        snprintf(buf, n, "%s %d", rel, g_game.target[4]);
    }
    return buf;
}

/* Exact entity draw from 0x11f26 (including motion stretch/clipping). */
static void draw_entity_11f26(Entity *e) {
    if (!e->active || e->frame < 0) return;
    if (e->cell < 0 && e->target_cell < 0) return;
    int species = e->species;
    if (species < 0) species = 0;
    int sheet_id = 0x3ee + species;
    const NmBtmp *bt = nm_get_btmp(sheet_id);
    if (!bt || e->frame >= bt->count) return;
    const NmBtmpEntry *ent = &bt->entries[e->frame];
    const NmPcx *pcx = nm_get_pcx((int)ent->id);
    if (!pcx) return;
    int sx = ent->b;
    int sy = ent->a;
    int left = e->x + 4;
    int top = e->y + 1;
    int right = e->x + 0x2c;
    int bottom = e->y + 0x1d;
    if (e->x != e->tx || e->y != e->ty) {
        switch (e->dir_mode) {
        case 0:
            if (top <= 0xb0) top -= g_speed_y;
            else return;
            break;
        case 1:
            if (right >= 0) { sx -= g_speed_x; right += g_speed_x; }
            else return;
            break;
        case 2:
            if (top >= 0) { sy -= g_speed_y; bottom += g_speed_y; }
            else return;
            break;
        default:
            if (left <= 0x134) left -= g_speed_x;
            else return;
            break;
        }
    }
    if (left <= 0x14) {
        sx += 0x14 - left + 1;
        left = 0x15;
    } else if (top < 0x1a) {
        sy += 0x1a - top + 1;
        top = 0x1b;
    } else if (right > 0x134) {
        right = 0x135;
    } else if (bottom > 0xb0) {
        bottom = 0xb1;
    }
    if (left >= right || top >= bottom) return;
    int w = right - left + 1;
    int h = bottom - top + 1;
    gfx_blit_pcx_region(pcx, sx, sy, left, top, w, h);
}

/* Original vertical text output (0x1d79:0xa0(8)) used for the left-edge
   "Troggle!" and "Time out" banners. */
static void draw_vertical_text(int x, int y, const char *str, uint8_t color) {
    for (int i = 0; str[i]; i++) {
        unsigned char c = (unsigned char)str[i];
        /* draw glyph rotated 90 degrees clockwise into an 8x8 cell */
        for (int r = 0; r < 8; r++) {
            uint8_t bits = nm_font8[c][r];
            for (int b = 0; b < 8; b++) {
                if (bits & (0x80 >> b)) {
                    int dx = x + (7 - r);
                    int dy = y + i * 8 + b;
                    gfx_putpixel(dx, dy, color);
                }
            }
        }
    }
}

static void draw_center_164(int y, const char *s, uint8_t color) {
    int w = (int)strlen(s) * 8;
    gfx_draw_text(164 - w / 2, y, s, color, 8);
}

/* Port of 0x10b8b: choose a factor pair for the prime "Example:" line. */
static void factor_example_10b8b(int n, int *f1, int *f2) {
    if (n % 10 == 0 && n > 10) {
        *f1 = 10; *f2 = n / 10;
    } else if (n % 5 == 0 && n > 5) {
        *f1 = 5; *f2 = n / 5;
    } else if (n % 2 == 0) {
        *f1 = 2; *f2 = n / 2;
    } else if (n == 1) {
        *f1 = 1; *f2 = 1;
    } else {
        int divs[64], cnt = 0;
        int root = 1;
        while ((root + 1) * (root + 1) <= n) root++;
        for (int d = root; d >= 3; d--)
            if (n % d == 0) divs[cnt++] = d;
        if (cnt == 0) {
            for (int d = 2; d < n; d++)
                if (n % d == 0) { divs[cnt++] = d; break; }
        }
        if (cnt == 0) { *f1 = 1; *f2 = n; }
        else {
            int pick = divs[nm_rand(0, cnt)];
            *f1 = pick;
            *f2 = n / pick;
        }
    }
}

static void draw_game_modal(uint8_t white) {
    int base = g_attract_active ? 0x5d : 0x58; /* 93 vs 88 */
    /* 0x10582 / 0x109e3: clear the explanation-window rectangle (21,87)-(307,115)
       before drawing the modal text. */
    gfx_fill_rect(21, 87, 307, 115, 0);
    gfx_rect(21, 87, 307, 115, white);
    if (g_msg_kind == 1) {
        static const char *excl[5] = {"Yikes", "Oops", "Aargh", "Oh, Oh", "Rats"};
        int ei = g_msg_excl;
        if (ei < 0 || ei > 4) ei = 0;
        const char *spname = "normalus";
        if (g_msg_species >= 1 && g_msg_species <= 5)
            spname = nm_species_names[g_msg_species - 1];
        char line1[96], line2[96];
        snprintf(line1, sizeof(line1), "%s! You were eaten by a", excl[ei]);
        snprintf(line2, sizeof(line2), "Trogglus %s.", spname);
        gfx_draw_text(164 - (int)strlen(line1) * 8 / 2, base, line1, white, 8);
        gfx_draw_text(164 - (int)strlen(line2) * 8 / 2, base + 10, line2, white, 8);
        draw_center_164(base + 20, "Press SPACE BAR to continue", white);
        return;
    }
    if (g_msg_kind != 0) return;
    int value = g_msg_value;
    if (g_game.mode == 0 || g_game.mode == 1) {
        char line[128];
        snprintf(line, sizeof(line), "%d is not a %s of %d.", value,
                 g_game.mode == 0 ? "multiple" : "factor",
                 g_game.mode == 0 ? g_game.target[0] : g_game.target[1]);
        draw_center_164(base + 5, line, white);
    } else if (g_game.mode == 2) {
        char line[128];
        snprintf(line, sizeof(line), "The number \"%d\" is not prime.", value);
        if (value == 1) {
            draw_center_164(base + 5, line, white);
        } else {
            draw_center_164(base, line, white);
            if (!g_msg_factor_ready) {
                factor_example_10b8b(value, &g_msg_factor_a, &g_msg_factor_b);
                g_msg_factor_ready = 1;
            }
            char ex[128];
            snprintf(ex, sizeof(ex), "Example: %d x %d = %d",
                     g_msg_factor_a, g_msg_factor_b, value);
            draw_center_164(base + 10, ex, white);
        }
    } else {
        char expr[64];
        static const unsigned char ops[4] = {0x02, 0x04, 0x06, 0x08};
        int op = g_msg_expr_op & 3;
        snprintf(expr, sizeof(expr), "%d%c%d", g_msg_expr_a,
                 (char)ops[op], g_msg_expr_b);
        char line[160];
        snprintf(line, sizeof(line), "Oops!  \"%s=%d\"", expr, g_msg_result);
        draw_center_164(base + 5, line, white);
    }
    draw_center_164(base + 20, "Press SPACE BAR to continue", white);
}

static void game_draw_board_scene(int attract) {
    const NmPcx *menu = nm_get_pcx(0x1779);
    if (menu) memcpy(g_pal, menu->palette, 768);
    g_pal[0] = 0; g_pal[1] = 0; g_pal[2] = 121;
    gfx_clear(0);
    uint8_t white = 3, magenta = 2;

    /* Top white lines around rule header */
    gfx_fill_rect(92, 2, 234, 2, white);
    gfx_fill_rect(92, 16, 234, 16, white);
    /* Board outer border */
    gfx_rect(18, 24, 310, 178, magenta);

    char rbuf[64];
    rule_text(rbuf, sizeof(rbuf));
    int rw = (int)strlen(rbuf) * 8;
    gfx_draw_text(164 - rw / 2, 6, rbuf, white, 8);

    char lbuf[32];
    if (attract) {
        /* Reference board HUD under demo: x=30 "Demo". */
        gfx_draw_text(30, 6, "Demo", white, 8);
    } else {
        snprintf(lbuf, sizeof(lbuf), "Level: %d", g_game.level);
        gfx_draw_text(0, 6, lbuf, white, 8);
    }

    /* Cells (0x1117e): eaten cells black out their interior first, then the
       border/text/safe markers are redrawn. */
    for (int c = 0; c < NCELLS; c++) {
        int x = cell_x(c), y = cell_y(c);
        if (g_game.cell_flags[c] & 0x80)
            gfx_fill_rect(x + 1, y + 1, x + 47, y + 29, 0);
        if (g_game.cell_value[c] != 0 &&
            !(g_game.cell_flags[c] & 0x50)) {
            int tw = (int)strlen(g_game.cell_text[c]) * 8;
            gfx_draw_text(x + (48 - tw) / 2, y + 12, g_game.cell_text[c], white, 8);
        }
        gfx_rect(x, y, x + 48, y + 30, magenta);
        if (g_game.safe_zone[c]) {
            if (g_game.safe_zone[c] == 1) {
                draw_safe_markers(x, y, white);
            } else if (g_game.safe_zone[c] == 3) {
                draw_safe_markers(x, y, 0);
                g_game.safe_zone[c] = 0;
            }
        }
        if (g_game.cell_flags[c] & 0x08)
            gfx_fill_rect(x + 1, y + 1, x + 47, y + 29, 0);
    }

    /* Muncher first, then troggles in original draw order */
    draw_entity_11f26(&g_game.entities[0]);
    for (int i = 0; i < g_troggle_count; i++) {
        int idx = g_troggle_order[i];
        if (idx >= 1 && idx <= MAX_TROGGLES)
            draw_entity_11f26(&g_game.entities[idx]);
    }
    /* 0x114ba: after rendering, all transient cell flags are cleared and only
       bit 0x40 (troggle target/munch state) survives into the next frame. */
    for (int c = 0; c < NCELLS; c++)
        g_game.cell_flags[c] &= 0x40;

    /* Bottom HUD: normal score/lives, demo footer prompt. */
    if (attract) {
        const char *demo_prompt = "Press a key for Muncher Menu";
        int dw = (int)strlen(demo_prompt) * 8;
        gfx_draw_text(160 - dw / 2, 187, demo_prompt, white, 8);
    } else {
        gfx_draw_text(0, 187, "Score: ", white, 8);
        gfx_rect(50, 184, 114, 196, white);
        char sbuf[32];
        snprintf(sbuf, sizeof(sbuf), "%u", g_game.score);
        gfx_draw_text(56, 187, sbuf, white, 8);
        for (int i = 0; i < g_game.lives && i < 3; i++) {
            int left = 148 + i * 44;
            int icon_frame = 15 + g_icon_state;
            gfx_draw_btmp_frame(0x3ee, icon_frame, left, 179, left + 32, 199);
        }
    }

    if (g_hide_level) {
        /* 0x11869: left-edge vertical "Troggle!" banner */
        gfx_rect(0, 62, 15, 136, white);
        draw_vertical_text(5, 67, "Troggle!", white);
    }
    if (g_game.paused) {
        /* 0x11df6: left-edge vertical "Time out" banner */
        gfx_rect(0, 62, 15, 136, white);
        draw_vertical_text(5, 67, "Time out", white);
    }
    if (g_game.quit_confirm) {
        /* 0x0c5b3 prompt box + generic Yes/No choice widget. */
        ui_draw_quit_confirm(g_quit_sel);
    }
    if (g_msg_modal) {
        /* Original modals use the board palette/text-box geometry from
           0x10582/0x109e3; coordinates are relative to y=88 normal / 93 demo. */
        draw_game_modal(white);
    } else if (g_game.message_timer > 0 && g_game.message[0]) {
        int mw = (int)strlen(g_game.message) * 8;
        int x = (320 - mw) / 2;
        if (x < 4) x = 4;
        gfx_fill_rect(20, 150, 300, 170, 0);
        gfx_rect(20, 150, 300, 170, white);
        gfx_draw_text(x, 156, g_game.message, white, 8);
    }
}


/* ---------- attract/demo presentation (Wipes, Hall, logo) ---------- */

static void attract_board_palette(void) {
    const NmPcx *menu = nm_get_pcx(0x1779);
    if (menu) memcpy(g_pal, menu->palette, 768);
    g_pal[0] = 0; g_pal[1] = 0; g_pal[2] = 121;
}

/* Clean board-to-Hall Wipe frames recovered in the attract audit. */
static void attract_draw_wipe_hall(void) {
    attract_board_palette();
    int f = g_attract_wipe_frame;
    if (f == 0) {
        game_draw_board_scene(1);
        gfx_fill_rect(0, 192, 10, 194, 1);
        gfx_fill_rect(0, 195, 10, 198, 1);
        gfx_fill_rect(310, 195, 319, 198, 1);
        gfx_fill_rect(0, 199, 319, 199, 1);
    } else if (f <= 2) {
        gfx_clear(1);
    } else if (f == 3) {
        gfx_clear(1);
        gfx_fill_rect(160, 61, 170, 63, 0);
        gfx_fill_rect(150, 64, 170, 73, 0);
        gfx_fill_rect(150, 74, 180, 77, 0);
        gfx_fill_rect(140, 78, 180, 87, 0);
        gfx_fill_rect(140, 88, 190, 88, 0);
        gfx_fill_rect(0, 89, 319, 199, 0);
    } else if (f <= 5) {
        gfx_clear(0);
    } else {
        ui_draw_attract_hall(g_game.mode);
        /* Torn Hall scan: old navy/black bands over the drawer. */
        gfx_fill_rect(0, 0, 319, 60, 0);
        gfx_fill_rect(0, 61, 319, 73, 0);
        gfx_fill_rect(135, 80, 181, 86, 3);
        gfx_fill_rect(80, 120, 237, 126, 3);
        gfx_fill_rect(80, 129, 234, 135, 3);
        gfx_fill_rect(102, 185, 319, 188, 3);
        gfx_fill_rect(128, 189, 319, 189, 3);
        gfx_fill_rect(145, 190, 319, 190, 3);
        gfx_fill_rect(152, 191, 319, 191, 3);
    }
}

/* Hall-to-splash/logo Wipe: six measured intervals. */
static void attract_draw_wipe_splash(void) {
    attract_board_palette();
    int f = g_attract_wipe_frame;
    switch (f) {
    case 0:
        ui_draw_attract_hall(g_game.mode);
        /* late cyan staircase over the Hall */
        for (int i = 0; i < 12; i++)
            gfx_fill_rect(0, 150 + i * 4, 319 - i * 20, 153 + i * 4, 1);
        gfx_fill_rect(0, 198, 319, 199, 1);
        break;
    case 1:
        gfx_clear(1);
        break;
    case 2:
        gfx_clear(1);
        gfx_fill_rect(140, 90, 179, 109, 0);
        break;
    case 3:
        gfx_clear(1);
        gfx_fill_rect(100, 60, 219, 139, 0);
        break;
    case 4:
        gfx_clear(0);
        break;
    default:
        gfx_clear(0);
        /* pale bottom 16 rows (white in VGA palette) */
        gfx_fill_rect(0, 184, 319, 199, 3);
        break;
    }
}

/* Splash/logo-to-next-board Wipe: nine measured intervals. */
static void attract_draw_wipe_board(void) {
    attract_board_palette();
    int f = g_attract_wipe_frame;
    switch (f) {
    case 0:
        ui_draw_attract_splash();
        for (int i = 0; i < 10; i++)
            gfx_fill_rect(0, 160 + i * 4, 319 - i * 24, 163 + i * 4, 1);
        break;
    case 1:
    case 2:
        gfx_clear(1);
        break;
    case 3:
        gfx_clear(1);
        gfx_fill_rect(140, 78, 179, 88, 0);
        gfx_fill_rect(120, 89, 199, 109, 0);
        gfx_fill_rect(100, 110, 219, 199, 0);
        break;
    case 4:
    case 5:
    case 6:
        gfx_clear(0);
        break;
    case 7:
        game_draw_board_scene(1);
        gfx_fill_rect(0, 0, 319, 15, 0);
        break;
    default:
        game_draw_board_scene(1);
        gfx_fill_rect(0, 0, 319, 5, 0);
        break;
    }
}

void game_draw(void) {
    if (g_scene_active) {
        draw_level_cartoon();
        return;
    }
    if (g_attract_active) {
        switch (g_attract_phase) {
        case ATTRACT_WIPE_HALL:
            attract_draw_wipe_hall();
            return;
        case ATTRACT_HALL:
            ui_draw_attract_hall(g_game.mode);
            return;
        case ATTRACT_WIPE_SPLASH:
            attract_draw_wipe_splash();
            return;
        case ATTRACT_SPLASH:
            ui_draw_attract_splash();
            return;
        case ATTRACT_WIPE_BOARD:
            attract_draw_wipe_board();
            return;
        default:
            break;
        }
    }
    game_draw_board_scene(g_attract_active ? 1 : 0);
}
