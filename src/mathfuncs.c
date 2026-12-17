#include "port.h"
#include "mathfuncs.h"
#include <stdio.h>

static int is_prime(int n) {
    if (n < 2) return 0;
    for (int i = 2; i * i <= n; i++) if (n % i == 0) return 0;
    return 1;
}

/* ---------- target/cell generation ---------- */
void content_to_ranges(void) {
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

void init_targets(void) {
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

void advance_targets(void) {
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
            static const int wrong_delta[6] = {0, 1, 2, 3, 4, 10};
            return T - wrong_delta[nm_rand(0, 6)];
        }
    }
}

/* 0x10151: composite number from primes[idx]+1 while below primes[idx+2]
   (excluding primes[idx+1]); range hi is exclusive. */
static int composite_between_primes(int idx) {
    int lo = (int)nm_primes[idx] + 1;
    int range = (int)nm_primes[idx + 2] - (int)nm_primes[idx] - 1;
    if (range <= 0) return lo;
    int v;
    do {
        v = lo + nm_rand(0, range);
    } while (v == (int)nm_primes[idx + 1]);
    return v;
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
void gen_cell(int cell) {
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

/* Port of 0x10b8b: choose a factor pair for the prime "Example:" line. */
void factor_example_10b8b(int n, int *f1, int *f2) {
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
