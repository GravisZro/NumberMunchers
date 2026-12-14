#include "port.h"
#include <string.h>
#include <stdio.h>
#include <stdlib.h>
#include <math.h>

Game g_game;

/* ---------- RNG ---------- */
static uint32_t rng_state = 0x12345678u;
void nm_seed_rng(uint32_t s) { rng_state = s ? s : 1; }
uint32_t nm_rand32(void) {
    uint32_t x = rng_state;
    x ^= x << 13; x ^= x >> 17; x ^= x << 5;
    return rng_state = x;
}
int nm_rand(int lo, int hi) {
    if (hi <= lo) return lo;
    return lo + (int)(nm_rand32() % (uint32_t)(hi - lo));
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
    if (g_game.max_mult < 3) g_game.max_mult = 3;
    if (g_game.max_mult > 50) g_game.max_mult = 50;
    int eq = 0, ineq = 0;
    for (int k = 0; k < 4; k++) {
        if (cfg_get_byte(0x4a + k)) eq |= (1 << k);
        if (cfg_get_byte(0x4e + k)) ineq |= (1 << k);
    }
    if (!eq) eq = 1;
    if (!ineq) ineq = 1;
    g_game.ops_eq = eq;
    g_game.ops_ineq = ineq;
}

static void init_targets(void) {
    content_to_ranges();
    for (int m = 0; m < 5; m++) {
        if (m == 2) continue;
        g_game.target[m] = g_game.low[m] - 1;
    }
    g_game.prime_high_idx = 0;
    for (int i = 0; i < NM_PRIME_COUNT; i++)
        if (nm_primes[i] <= g_game.high[2]) g_game.prime_high_idx = i;
    g_game.prime_max_idx = -1;
    for (int i = 0; i < NM_PRIME_COUNT; i++) {
        if (nm_primes[i] <= g_game.low[2]) g_game.prime_max_idx = i;
        else break;
    }
    if (g_game.prime_max_idx > g_game.prime_high_idx)
        g_game.prime_max_idx = g_game.prime_high_idx;
}

static int pick_new_target(int cur, int lo, int hi) {
    if (hi <= lo) return lo;
    int v = cur;
    for (int tries = 0; tries < 100 && v == cur; tries++)
        v = nm_rand(lo, hi + 1);
    if (v == cur) v = (cur + 1 <= hi) ? cur + 1 : lo;
    return v;
}

static void advance_targets(void) {
    for (int m = 0; m < 5; m++) {
        if (m == 2) continue;
        int lo = g_game.low[m], hi = g_game.high[m];
        if (g_game.seq_flags[m] == 1) {
            g_game.target[m]++;
            if (g_game.target[m] < lo || g_game.target[m] > hi)
                g_game.target[m] = lo;
        } else {
            g_game.target[m] = pick_new_target(g_game.target[m], lo, hi);
        }
    }
    if (g_game.prime_max_idx < g_game.prime_high_idx) g_game.prime_max_idx++;
    if (g_game.prime_max_idx < 0) g_game.prime_max_idx = 0;
    if (g_game.prime_max_idx > g_game.prime_high_idx)
        g_game.prime_max_idx = g_game.prime_high_idx;
}

static int make_divisors(int n, int *out) {
    int cnt = 0;
    if (n <= 0) { out[cnt++] = 1; return cnt; }
    out[cnt++] = n;
    for (int d = n - 1; d >= 2; d--) if (n % d == 0) out[cnt++] = d;
    if (n != 1) out[cnt++] = 1;
    return cnt;
}

static void gen_expr_equal(int T, int opmask, int *a, int *b, int *op) {
    if (T < 0) T = 0;
    int enabled[4], n = 0;
    for (int i = 0; i < 4; i++) if (opmask & (1 << i)) enabled[n++] = i;
    if (n == 0) { enabled[0] = 0; n = 1; }
    *op = enabled[nm_rand(0, n)];
    int aa = 0, bb = 0;
    switch (*op) {
    case 0: {
        int lim = T > 9 ? 9 : T;
        aa = nm_rand(0, lim + 1);
        bb = T - aa;
        if (nm_rand(0, 2) == 0) { int t = aa; aa = bb; bb = t; }
        break;
    }
    case 1: {
        bb = nm_rand(0, 10);
        aa = T + bb;
        break;
    }
    case 2: {
        int divs[64]; int cnt = make_divisors(T, divs);
        aa = divs[nm_rand(0, cnt)];
        bb = (aa != 0) ? T / aa : 1;
        if (nm_rand(0, 2) == 0) { int t = aa; aa = bb; bb = t; }
        break;
    }
    default: {
        int lim = T > 0 ? 100 / T : 9;
        if (lim > 9) lim = 9;
        if (lim < 1) lim = 1;
        bb = nm_rand(1, lim + 1);
        aa = T * bb;
        break;
    }
    }
    *a = aa; *b = bb;
}

static void set_expr_text(int cell) {
    char opch = "+-*/"[g_game.cell_op[cell] & 3];
    snprintf(g_game.cell_text[cell], sizeof(g_game.cell_text[cell]),
             "%d%c%d", g_game.cell_a[cell], opch, g_game.cell_b[cell]);
}
static void set_num_text(int cell, int n) {
    snprintf(g_game.cell_text[cell], sizeof(g_game.cell_text[cell]), "%d", n);
}
static int delta_choice(void) {
    static const int d[5] = {1, 2, 3, 4, 10};
    return d[nm_rand(0, 5)];
}
static int gen_ineq_result(int T, int rel, int want_valid) {
    if (want_valid) {
        int less_ok = (rel == 0), neq_ok = (rel == 1), greater_ok = (rel == 2);
        if (neq_ok) {
            if (nm_rand(0, 2) == 0) less_ok = 1; else greater_ok = 1;
        }
        if (less_ok) {
            if (T < 11) {
                int t = T > 4 ? 4 : T;
                int delta = nm_rand(0, (t > 0 ? t : 1)) + 1;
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
                int delta = nm_rand(1, t + 1);
                return T + delta;
            }
            return T + delta_choice();
        }
        return T + 1;
    } else {
        if (rel == 0) {
            int r = T + nm_rand(0, 5);
            if (r == T + 4) r = T + 10;
            return r;
        } else if (rel == 1) {
            return T;
        } else {
            if (T < 11) {
                int r = T - nm_rand(0, (T > 0 ? T : 0) + 1);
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
    g_game.cell_value[cell] = 0;
    g_game.cell_result[cell] = 0;
    g_game.cell_op[cell] = 0;
    g_game.cell_a[cell] = g_game.cell_b[cell] = 0;
    g_game.cell_text[cell][0] = 0;
    int correct = nm_rand(0, 2) == 1;
    int mode = g_game.mode;
    if (mode == 0) {
        int T = g_game.target[0]; if (T < 1) T = 1;
        if (correct) {
            int v = T * nm_rand(1, g_game.max_mult + 1);
            g_game.cell_value[cell] = v;
            g_game.cell_result[cell] = v;
            set_num_text(cell, v);
        } else {
            int maxn = T * g_game.max_mult;
            if (maxn < 2) maxn = 2;
            int n = nm_rand(1, maxn + 1);
            int tries = 0;
            while ((n % T == 0) && tries++ < 1000) n = nm_rand(1, maxn + 1);
            if (n % T == 0) n = T + 1;
            g_game.cell_value[cell] = -n;
            g_game.cell_result[cell] = n;
            set_num_text(cell, n);
        }
    } else if (mode == 1) {
        int T = g_game.target[1]; if (T < 1) T = 1;
        int divs[64]; int cnt = make_divisors(T, divs);
        if (correct) {
            int v = divs[nm_rand(0, cnt)];
            g_game.cell_value[cell] = v;
            g_game.cell_result[cell] = v;
            set_num_text(cell, v);
        } else {
            int n = -1;
            for (int tries = 0; tries < 200; tries++) {
                if (cnt >= 2) {
                    int i = nm_rand(0, cnt - 1);
                    int gap = divs[i] - divs[i + 1] - 1;
                    if (gap > 0) {
                        n = divs[i + 1] + 1 + nm_rand(0, gap);
                        break;
                    }
                }
                int cand = nm_rand(1, T + 10);
                if (T % cand != 0) { n = cand; break; }
            }
            if (n < 1) n = T + 1;
            g_game.cell_value[cell] = -n;
            g_game.cell_result[cell] = n;
            set_num_text(cell, n);
        }
    } else if (mode == 2) {
        int maxi = g_game.prime_max_idx;
        if (maxi < 0) maxi = 0;
        if (maxi >= NM_PRIME_COUNT) maxi = NM_PRIME_COUNT - 1;
        if (correct) {
            int v = nm_primes[nm_rand(0, maxi + 1)];
            g_game.cell_value[cell] = v;
            g_game.cell_result[cell] = v;
            set_num_text(cell, v);
        } else {
            int n = -1;
            if (maxi < 3) {
                if (maxi < 2) n = 1;
                else n = (nm_rand(0, 2) == 0) ? 1 : 4;
            } else {
                int limit = nm_primes[maxi];
                for (int tries = 0; tries < 200; tries++) {
                    int cand = nm_rand(1, limit + 1);
                    if (!is_prime(cand)) { n = cand; break; }
                }
                if (n < 1) n = 1;
            }
            g_game.cell_value[cell] = -n;
            g_game.cell_result[cell] = n;
            set_num_text(cell, n);
        }
    } else if (mode == 3) {
        int T = g_game.target[3]; if (T < 0) T = 0;
        if (correct) {
            gen_expr_equal(T, g_game.ops_eq, &g_game.cell_a[cell],
                           &g_game.cell_b[cell], &g_game.cell_op[cell]);
            g_game.cell_value[cell] = 1;
            g_game.cell_result[cell] = T;
        } else {
            int dT = T;
            if (T == 1) dT = T + delta_choice();
            else if (nm_rand(0, 2) == 0) {
                if (T < 11) {
                    int t = T > 4 ? 4 : T;
                    int d = nm_rand(0, (t > 0 ? t : 1)) + 1;
                    dT = T - d; if (dT < 0) dT = 0;
                } else {
                    dT = T - delta_choice(); if (dT < 0) dT = 0;
                }
            } else dT = T + delta_choice();
            if (dT == T) dT = T + 1;
            gen_expr_equal(dT, g_game.ops_eq, &g_game.cell_a[cell],
                           &g_game.cell_b[cell], &g_game.cell_op[cell]);
            g_game.cell_value[cell] = -1;
            g_game.cell_result[cell] = dT;
        }
        set_expr_text(cell);
    } else {
        int T = g_game.target[4]; if (T < 0) T = 0;
        int R = gen_ineq_result(T, g_game.ineq_rel, correct);
        gen_expr_equal(R, g_game.ops_ineq, &g_game.cell_a[cell],
                       &g_game.cell_b[cell], &g_game.cell_op[cell]);
        g_game.cell_value[cell] = correct ? 1 : -1;
        g_game.cell_result[cell] = R;
        set_expr_text(cell);
    }
}

/* ---------- entities ---------- */
static int cell_x(int c) { return nm_cell_bounds[c][1]; }
static int cell_y(int c) { return nm_cell_bounds[c][0]; }
static int cell_row(int c) { return c / 6; }
static int cell_col(int c) { return c % 6; }

static void set_entity_cell(Entity *e, int cell) {
    e->cell = cell;
    e->target_cell = -1;
    if (cell >= 0) {
        e->x = e->tx = cell_x(cell);
        e->y = e->ty = cell_y(cell);
    }
}

static int dir_dr(int d) { return d == 0 ? -1 : (d == 2 ? 1 : 0); }
static int dir_dc(int d) { return d == 1 ? 1 : (d == 3 ? -1 : 0); }

static void muncher_init(int cell) {
    Entity *m = &g_game.entities[0];
    memset(m, 0, sizeof(*m));
    m->active = 1;
    m->species = 0;
    m->dir_mode = 2; /* facing down/forward like original screenshot */
    m->frame = 6;
    m->anim_counter = 0;
    m->moving = 0;
    m->move_ticks = 0;
    m->move_total = 6;
    set_entity_cell(m, cell);
    g_game.pending_dir = -1;
    g_game.munch_timer = 0;
    g_game.munch_cell = -1;
}

static void choose_troggle_next(int idx) {
    Entity *t = &g_game.entities[idx];
    if (!t->active) return;
    int c = t->cell;
    if (c < 0) {
        /* spawn move onto board */
        int tc = t->target_cell;
        if (tc < 0) return;
        t->from_x = t->x;
        t->from_y = t->y;
        t->tx = cell_x(tc);
        t->ty = cell_y(tc);
        t->move_ticks = 0;
        t->move_total = 6;
        t->moving = 1;
        return;
    }
    int dir = t->dir_mode;
    int tr = cell_row(c), tc = cell_col(c);
    int mr = cell_row(g_game.entities[0].cell);
    int mc = cell_col(g_game.entities[0].cell);
    int dx = mc - tc, dy = mr - tr;
    int toward = (abs(dx) > abs(dy)) ? (dx > 0 ? 1 : 3) : (dy > 0 ? 2 : 0);
    int dist = abs(dx) + abs(dy);
    int sp = t->species;
    if (sp == 2 || sp == 4) {
        int r = nm_rand(0, 10);
        if (r == 0) dir = (dir + 3) % 4;
        else if (r == 1) dir = (dir + 1) % 4;
    } else if (sp == 3) {
        if (dist <= 3) dir = (toward + 2) % 4;
        else {
            int r = nm_rand(0, 10);
            if (r == 0) dir = (dir + 3) % 4;
            else if (r == 1) dir = (dir + 1) % 4;
        }
    } else if (sp == 5) {
        if (dist <= 3) dir = toward;
        else if (dist <= 6 && nm_rand(0, 2) == 0) dir = toward;
    }
    for (int tries = 0; tries < 8; tries++) {
        int nr = tr + dir_dr(dir), nc = tc + dir_dc(dir);
        if (nr >= 0 && nr < 5 && nc >= 0 && nc < 6) {
            int target = nr * 6 + nc;
            if (!g_game.safe_zone[target]) {
                t->dir_mode = dir;
                t->target_cell = target;
                t->from_x = cell_x(c);
                t->from_y = cell_y(c);
                t->tx = cell_x(target);
                t->ty = cell_y(target);
                t->move_ticks = 0;
                int spd = nm_troggle_speed[g_game.diff_index < 0 ? 0 :
                          (g_game.diff_index > 11 ? 11 : g_game.diff_index)];
                int dur = spd / 20;
                if (dur < 2) dur = 2;
                t->move_total = dur;
                t->moving = 1;
                return;
            }
        }
        if (sp == 1) dir = (dir + 1) % 4;
        else dir = nm_rand(0, 4);
    }
    t->wait_ticks = 4;
}

static void troggle_init(int idx) {
    Entity *t = &g_game.entities[idx];
    memset(t, 0, sizeof(*t));
    t->active = 1;
    int d = g_game.diff_index;
    if (d < 0) d = 0;
    if (d > 10) d = 10;
    const int *w = nm_species_weights[d];
    int r = nm_rand(0, 100), sum = 0, sp = 1;
    for (int i = 0; i < 5; i++) {
        sum += w[i];
        if (r < sum) { sp = i + 1; break; }
    }
    t->species = sp;
    int mode = nm_rand(0, 4);
    int row = 0, col = 0, trow = 0, tcol = 0;
    if (mode == 0) { col = nm_rand(0, 6); row = 5; trow = 4; tcol = col; t->dir_mode = 0; }
    else if (mode == 1) { row = nm_rand(0, 5); col = -1; trow = row; tcol = 0; t->dir_mode = 1; }
    else if (mode == 2) { col = nm_rand(0, 6); row = -1; trow = 0; tcol = col; t->dir_mode = 2; }
    else { row = nm_rand(0, 5); col = 6; trow = row; tcol = 5; t->dir_mode = 3; }
    int target = trow * 6 + tcol;
    int tries = 0;
    while (g_game.safe_zone[target] && tries++ < 50) {
        mode = nm_rand(0, 4);
        if (mode == 0) { col = nm_rand(0, 6); row = 5; trow = 4; tcol = col; t->dir_mode = 0; }
        else if (mode == 1) { row = nm_rand(0, 5); col = -1; trow = row; tcol = 0; t->dir_mode = 1; }
        else if (mode == 2) { col = nm_rand(0, 6); row = -1; trow = 0; tcol = col; t->dir_mode = 2; }
        else { row = nm_rand(0, 5); col = 6; trow = row; tcol = 5; t->dir_mode = 3; }
        target = trow * 6 + tcol;
    }
    t->cell = -1;
    t->target_cell = target;
    t->x = col * 48 + 20;
    t->y = row * 30 + 26;
    t->tx = cell_x(target);
    t->ty = cell_y(target);
    t->moving = 0;
    int spd = nm_troggle_speed[g_game.diff_index < 0 ? 0 :
              (g_game.diff_index > 11 ? 11 : g_game.diff_index)];
    t->wait_ticks = (spd + nm_rand(0, 90)) / 20 + 1;
    t->frame = 12 + (t->dir_mode * 3);
    t->anim_counter = 0;
}

/* ---------- game flow ---------- */
static void set_message(const char *s, int ticks) {
    snprintf(g_game.message, sizeof(g_game.message), "%s", s);
    g_game.message_timer = ticks;
}

static void add_score(int pts) {
    uint32_t old = g_game.score;
    g_game.score += (uint32_t)pts;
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
        if (g_game.lives > 3) { /* still incremented, no sound in original */ }
    }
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

static void respawn_muncher(void) {
    int c = pick_inner_cell();
    for (int tries = 0; tries < 100; tries++) {
        int cand = pick_inner_cell();
        if (g_game.cell_value[cand] == 0) { c = cand; break; }
    }
    g_game.cell_value[c] = 0;
    g_game.cell_text[c][0] = 0;
    g_game.cell_flags[c] |= 0x80;
    muncher_init(c);
}

static void kill_muncher(int wrong) {
    Entity *m = &g_game.entities[0];
    int old_cell = m->cell;
    m->cell = -1;
    m->target_cell = -1;
    m->active = 0;
    if (old_cell >= 0) g_game.cell_flags[old_cell] |= 0x80;
    g_game.lives--;
    if (wrong) {
        char buf[96];
        int v = g_game.munch_result;
        if (g_game.mode == 0)
            snprintf(buf, sizeof(buf), "%d is not a multiple of %d.", v, g_game.target[0]);
        else if (g_game.mode == 1)
            snprintf(buf, sizeof(buf), "%d is not a factor of %d.", v, g_game.target[1]);
        else if (g_game.mode == 2)
            snprintf(buf, sizeof(buf), "The number \"%d\" is not prime.", v);
        else if (g_game.mode == 3)
            snprintf(buf, sizeof(buf), "The expression does not equal %d.", g_game.target[3]);
        else {
            const char *rel = g_game.ineq_rel == 0 ? "less than" :
                              (g_game.ineq_rel == 1 ? "not equal to" : "greater than");
            snprintf(buf, sizeof(buf), "The expression is not %s %d.", rel, g_game.target[4]);
        }
        set_message(buf, 180);
    } else {
        set_message("Oops! You were eaten by a Troggle!", 150);
    }
    if (g_game.lives < 0) {
        g_game.game_over = 1;
        g_game.game_over_timer = 120;
    } else {
        g_game.respawn_timer = 45;
    }
}

static void finish_munch(void) {
    int val = g_game.munch_value;
    if (val > 0) {
        int idx = g_game.level - 1;
        if (idx < 0) idx = 0;
        if (idx > 16) idx = 16;
        int pts = nm_score_table[idx];
        add_score(pts);
        if (g_game.game_over) {
            set_message("Congratulations! Perfect score!", 180);
            return;
        }
        if (!any_correct_left()) {
            g_game.level_clear_timer = 45;
        }
    } else if (val < 0) {
        kill_muncher(1);
    }
}

static void next_level(void) {
    g_game.level++;
    if (g_game.diff_index < 11) g_game.diff_index++;
    if (g_game.selected_mode == 5) {
        int enabled[5], n = 0;
        for (int i = 0; i < 5; i++) if (cfg_get_byte(0x28 + i)) enabled[n++] = i;
        if (n == 0) g_game.mode = nm_rand(0, 5);
        else g_game.mode = enabled[nm_rand(0, n)];
    }
    advance_targets();
    if (g_game.mode == 4) {
        if (g_game.target[4] == 1) g_game.ineq_rel = 2;
        else g_game.ineq_rel = nm_rand(0, 3);
    }
    int correct_count = 0, attempts = 0;
    do {
        correct_count = 0;
        for (int i = 0; i < NCELLS; i++) {
            gen_cell(i);
            g_game.cell_flags[i] = 0x20;
            if (g_game.cell_value[i] > 0) correct_count++;
        }
        attempts++;
    } while (correct_count < 2 && attempts < 100);
    memset(g_game.safe_zone, 0, sizeof(g_game.safe_zone));
    int start = pick_inner_cell();
    g_game.cell_value[start] = 0;
    g_game.cell_text[start][0] = 0;
    g_game.cell_result[start] = 0;
    int safe_count = nm_safe_zone_count[g_game.diff_index < 0 ? 0 :
                     (g_game.diff_index > 11 ? 11 : g_game.diff_index)];
    for (int s = 0; s < safe_count; s++) {
        for (int tries = 0; tries < 100; tries++) {
            int c = nm_rand(0, NCELLS);
            if (!g_game.safe_zone[c] && c != start) {
                g_game.safe_zone[c] = 1;
                break;
            }
        }
    }
    muncher_init(start);
    int nt = nm_troggle_count[g_game.diff_index < 0 ? 0 :
             (g_game.diff_index > 11 ? 11 : g_game.diff_index)];
    for (int i = 1; i <= MAX_TROGGLES; i++) {
        if (i <= nt) troggle_init(i);
        else { memset(&g_game.entities[i], 0, sizeof(Entity)); }
    }
    g_game.entity_count = nt + 1;
    g_game.paused = 0;
    g_game.quit_confirm = 0;
    g_game.level_clear_timer = 0;
    g_game.respawn_timer = 0;
    g_game.game_over = 0;
    g_game.game_over_timer = 0;
    g_game.message_timer = 0;
    g_game.message[0] = 0;
    g_game.level_intro_timer = 0;
}

void game_init_rng(void) {
    nm_seed_rng((uint32_t)0x5eed1234u);
}

void game_start(int mode) {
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
    /* First board */
    g_game.level = 0;
    g_game.diff_index = -1;
    if (mode == 5) {
        int enabled[5], n = 0;
        for (int i = 0; i < 5; i++) if (cfg_get_byte(0x28 + i)) enabled[n++] = i;
        if (n == 0) g_game.mode = nm_rand(0, 5);
        else g_game.mode = enabled[nm_rand(0, n)];
    }
    next_level();
    /* Original shows an animated mode intro before gameplay; start directly on
       the board here (the board and HUD are drawn identically). */
    g_game.level_intro_timer = 0;
    /* Save/restore palette for game screen: original clears to color 0 and sets
       DAC entry 0 to dark blue (0,0,30 in 6-bit VGA). */
    const NmPcx *menu = nm_get_pcx(0x1779);
    if (menu) memcpy(g_pal, menu->palette, 768);
    g_pal[0] = 0; g_pal[1] = 0; g_pal[2] = 121;
}

int game_is_over(void) { return g_game.game_over && g_game.game_over_timer <= 0; }

void game_cleanup(void) {}

static int troggle_catches(void) {
    Entity *m = &g_game.entities[0];
    if (m->cell < 0) return 0;
    if (g_game.safe_zone[m->cell]) return 0;
    for (int i = 1; i <= MAX_TROGGLES; i++) {
        Entity *t = &g_game.entities[i];
        if (!t->active) continue;
        if (t->cell == m->cell || t->target_cell == m->cell) {
            int dx = abs(t->x - m->x), dy = abs(t->y - m->y);
            if (dx < 24 && dy < 16) return 1;
        }
    }
    return 0;
}

void game_update(int ticks) {
    if (g_game.paused || g_game.quit_confirm) return;
    for (int tick = 0; tick < ticks; tick++) {
        if (g_game.message_timer > 0) g_game.message_timer--;
        if (g_game.level_clear_timer > 0) {
            g_game.level_clear_timer--;
            if (g_game.level_clear_timer == 0) next_level();
            continue;
        }
        if (g_game.game_over) {
            if (g_game.game_over_timer > 0) g_game.game_over_timer--;
            if (g_game.game_over_timer == 0) {
                /* hand off to UI layer */
                extern void game_finish_to_ui(void);
                game_finish_to_ui();
            }
            continue;
        }
        if (g_game.respawn_timer > 0) {
            g_game.respawn_timer--;
            if (g_game.respawn_timer == 0) respawn_muncher();
            continue;
        }
        Entity *m = &g_game.entities[0];
        if (g_game.munch_timer > 0) {
            g_game.munch_timer--;
            if (g_game.munch_timer == 0) finish_munch();
        }
        if (m->active && m->moving) {
            m->move_ticks++;
            int total = m->move_total > 0 ? m->move_total : 6;
            if (m->move_ticks >= total) {
                m->cell = m->target_cell;
                m->target_cell = -1;
                m->moving = 0;
                m->x = m->tx; m->y = m->ty;
                m->frame = m->dir_mode * 3;
                if (g_game.pending_dir >= 0) {
                    int d = g_game.pending_dir;
                    g_game.pending_dir = -1;
                    int nr = cell_row(m->cell) + dir_dr(d);
                    int nc = cell_col(m->cell) + dir_dc(d);
                    if (nr >= 0 && nr < 5 && nc >= 0 && nc < 6 && g_game.munch_timer == 0) {
                        int tgt = nr * 6 + nc;
                        m->dir_mode = d;
                        m->target_cell = tgt;
                        m->from_x = cell_x(m->cell); m->from_y = cell_y(m->cell);
                        m->tx = cell_x(tgt); m->ty = cell_y(tgt);
                        m->move_ticks = 0;
                        m->move_total = 6;
                        m->moving = 1;
                    }
                }
            } else {
                int total = m->move_total > 0 ? m->move_total : 6;
                m->x = m->from_x + (m->tx - m->from_x) * m->move_ticks / total;
                m->y = m->from_y + (m->ty - m->from_y) * m->move_ticks / total;
            }
        }
        if (troggle_catches() && g_game.munch_timer == 0 && g_game.respawn_timer == 0) {
            kill_muncher(0);
            continue;
        }
        for (int i = 1; i <= MAX_TROGGLES; i++) {
            Entity *t = &g_game.entities[i];
            if (!t->active) continue;
            if (t->wait_ticks > 0) {
                t->wait_ticks--;
                if (t->wait_ticks == 0) {
                    if (t->cell < 0) choose_troggle_next(i);
                    else choose_troggle_next(i);
                }
                continue;
            }
            if (t->moving) {
                t->move_ticks++;
                int total = t->move_total > 0 ? t->move_total : 6;
                if (t->move_ticks >= total) {
                    int arrived = t->target_cell;
                    t->moving = 0;
                    if (t->cell < 0) {
                        /* arriving from outside */
                        t->cell = arrived;
                        t->x = cell_x(arrived); t->y = cell_y(arrived);
                    } else {
                        t->cell = arrived;
                        t->x = cell_x(arrived); t->y = cell_y(arrived);
                    }
                    t->target_cell = -1;
                    /* Species effects when entering a cell (0x81de).
                       Table 0x64e is zero in the original data, so:
                       - laborus (2) regenerates the cell (0xf71:0x77)
                       - assistus (4), normalus (1), timidus (3), smarticus (5)
                         clear/zero the cell value. */
                    if (arrived >= 0) {
                        if (t->species == 2) {
                            if (g_game.cell_value[arrived] != 0) {
                                gen_cell(arrived);
                                g_game.cell_flags[arrived] |= 0x20;
                            }
                        } else {
                            if (g_game.cell_value[arrived] != 0) {
                                g_game.cell_value[arrived] = 0;
                                g_game.cell_text[arrived][0] = 0;
                                g_game.cell_flags[arrived] |= 0x80;
                            }
                        }
                    }
                    if (troggle_catches() && g_game.munch_timer == 0) {
                        kill_muncher(0);
                        break;
                    }
                    choose_troggle_next(i);
                } else {
                    t->x = t->from_x + (t->tx - t->from_x) * t->move_ticks / total;
                    t->y = t->from_y + (t->ty - t->from_y) * t->move_ticks / total;
                }
            }
        }
        if (g_game.game_over) continue;
    }
}

void game_key(int key) {
    if (g_game.quit_confirm) {
        if (key == 'y' || key == 'Y') {
            g_game.quit_confirm = 0;
            g_game.aborted = 1;
            g_game.game_over = 1;
            g_game.game_over_timer = 1;
        } else if (key == 'n' || key == 'N' || key == K_ESC) {
            g_game.quit_confirm = 0;
        }
        return;
    }
    if (key == K_ESC) { g_game.quit_confirm = 1; return; }
    if (key == K_ENTER) { g_game.paused = !g_game.paused; return; }
    if (g_game.paused) return;
    if (g_game.respawn_timer > 0 || g_game.level_clear_timer > 0 || g_game.game_over)
        return;
    int dir = -1;
    switch (key) {
    case K_UP: case 'i': case 'I': case 'a': case 'A': dir = 0; break;
    case K_RIGHT: case 'k': case 'K': dir = 1; break;
    case K_DOWN: case 'm': case 'M': case 'z': case 'Z': dir = 2; break;
    case K_LEFT: case 'j': case 'J': dir = 3; break;
    case K_SPACE:
        if (g_game.munch_timer == 0) {
            Entity *m = &g_game.entities[0];
            if (!m->active) return;
            int c = m->cell;
            if (c >= 0 && g_game.cell_value[c] != 0) {
                g_game.munch_cell = c;
                g_game.munch_value = g_game.cell_value[c];
                g_game.munch_result = g_game.cell_result[c];
                g_game.cell_value[c] = 0;
                g_game.cell_text[c][0] = 0;
                g_game.cell_flags[c] |= 0x80;
                g_game.munch_timer = 14;
                m->frame = 12; /* eating frame */
            }
        }
        return;
    default: return;
    }
    if (g_game.munch_timer > 0) return;
    Entity *m = &g_game.entities[0];
    if (!m->active) return;
    if (m->moving) { g_game.pending_dir = dir; return; }
    int nr = cell_row(m->cell) + dir_dr(dir);
    int nc = cell_col(m->cell) + dir_dc(dir);
    if (nr < 0 || nr >= 5 || nc < 0 || nc >= 6) return;
    int tgt = nr * 6 + nc;
    m->dir_mode = dir;
    m->target_cell = tgt;
    m->from_x = cell_x(m->cell); m->from_y = cell_y(m->cell);
    m->tx = cell_x(tgt); m->ty = cell_y(tgt);
    m->move_ticks = 0;
    m->move_total = 6;
    m->moving = 1;
    m->frame = dir * 3;
}

/* ---------- rendering ---------- */
static void draw_safe_markers(int x, int y, uint8_t color) {
    /* 0x11080 corner bracket markers around cell (x,y)-(x+48,y+30). */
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

static void draw_entity_sprite(int sheet_id, int frame, int ex, int ey) {
    const NmBtmp *bt = nm_get_btmp(sheet_id);
    if (!bt || frame < 0 || frame >= bt->count) return;
    const NmBtmpEntry *e = &bt->entries[frame];
    const NmPcx *pcx = nm_get_pcx((int)e->id);
    if (!pcx) return;
    /* Entity dest rect from 0x11f26: (ex+4, ey+1)-(ex+44, ey+29), clipped to
       board area (20,26)-(308,176). */
    int dx = ex + 4, dy = ey + 1;
    int w = 41, h = 29;
    int sx = e->b, sy = e->a;
    if (dx < 20) { sx += 20 - dx; w -= 20 - dx; dx = 20; }
    if (dy < 26) { sy += 26 - dy; h -= 26 - dy; dy = 26; }
    if (dx + w - 1 > 308) w = 308 - dx + 1;
    if (dy + h - 1 > 176) h = 176 - dy + 1;
    if (w <= 0 || h <= 0) return;
    gfx_blit_pcx_region(pcx, sx, sy, dx, dy, w, h);
}

void game_draw(void) {
    /* Ensure game palette */
    const NmPcx *menu = nm_get_pcx(0x1779);
    if (menu) memcpy(g_pal, menu->palette, 768);
    g_pal[0] = 0; g_pal[1] = 0; g_pal[2] = 121;

    gfx_clear(0); /* dark blue background via palette entry 0 */
    uint8_t white = 3, magenta = 2;

    /* Top white lines around rule header (x=92..234 at y=2 and y=16) */
    gfx_fill_rect(92, 2, 234, 2, white);
    gfx_fill_rect(92, 16, 234, 16, white);

    /* Board outer border */
    gfx_rect(18, 24, 310, 178, magenta);

    /* Rule header centered at y=6 */
    char rbuf[64];
    rule_text(rbuf, sizeof(rbuf));
    int rw = (int)strlen(rbuf) * 8;
    gfx_draw_text((320 - rw) / 2, 6, rbuf, white, 8);

    /* Level label at top-left */
    char lbuf[32];
    snprintf(lbuf, sizeof(lbuf), "Level: %d", g_game.level);
    gfx_draw_text(0, 6, lbuf, white, 8);

    /* Cells */
    for (int c = 0; c < NCELLS; c++) {
        int x = cell_x(c), y = cell_y(c);
        if (g_game.cell_flags[c] & 0x20) {
            if (g_game.cell_value[c] != 0 && !(g_game.cell_flags[c] & 0x50)) {
                int tw = (int)strlen(g_game.cell_text[c]) * 8;
                gfx_draw_text(x + (48 - tw) / 2, y + 12, g_game.cell_text[c], white, 8);
            }
            gfx_rect(x, y, x + 48, y + 30, magenta);
        }
        if (g_game.safe_zone[c]) {
            if (g_game.safe_zone[c] == 1 && g_game.cell_flags[c] != 0) {
                draw_safe_markers(x, y, white);
            } else if (g_game.safe_zone[c] == 3) {
                draw_safe_markers(x, y, 0);
                g_game.safe_zone[c] = 0;
            }
        }
    }

    /* Entities: draw troggles then muncher or in original order */
    for (int i = 1; i <= MAX_TROGGLES; i++) {
        Entity *t = &g_game.entities[i];
        if (!t->active) continue;
        int sheet = 0x3ef + (t->species - 1);
        int frame = t->frame;
        if (frame < 0 || frame > 15) frame = 0;
        draw_entity_sprite(sheet, frame, t->x, t->y);
    }
    Entity *m = &g_game.entities[0];
    if (m->active) {
        int frame = m->frame;
        if (g_game.munch_timer > 0) frame = 12;
        if (frame < 0 || frame > 15) frame = 0;
        draw_entity_sprite(0x3ee, frame, m->x, m->y);
    }

    /* Bottom HUD */
    gfx_draw_text(0, 187, "Score: ", white, 8);
    gfx_rect(50, 184, 114, 196, white);
    char sbuf[32];
    snprintf(sbuf, sizeof(sbuf), "%u", g_game.score);
    gfx_draw_text(56, 187, sbuf, white, 8);

    /* Lives/muncher icons at bottom (up to 3) */
    for (int i = 0; i < g_game.lives && i < 3; i++) {
        int left = 148 + i * 44;
        gfx_draw_btmp_frame(0x3ee, 17, left, 179, left + 32, 199);
    }

    /* Pause / Time out overlay */
    if (g_game.paused) {
        gfx_rect(0, 62, 136, 78, white);
        gfx_fill_rect(0, 62, 136, 78, 0);
        gfx_rect(0, 62, 136, 78, white);
        gfx_draw_text(5, 67, "Time out", white, 8);
    }

    /* Quit confirmation */
    if (g_game.quit_confirm) {
        gfx_fill_rect(40, 80, 280, 118, 0);
        gfx_rect(40, 80, 280, 118, white);
        gfx_draw_text(60, 88, "Do you really want to quit?", white, 8);
        gfx_draw_text(100, 104, "Y = yes    N = no", white, 8);
    }

    /* Transient message (wrong answer / eaten / level complete) */
    if (g_game.message_timer > 0 && g_game.message[0]) {
        int mw = (int)strlen(g_game.message) * 8;
        int x = (320 - mw) / 2;
        if (x < 4) x = 4;
        gfx_fill_rect(20, 150, 300, 170, 0);
        gfx_rect(20, 150, 300, 170, white);
        gfx_draw_text(x, 156, g_game.message, white, 8);
    }
}
