/* PCX Effects 1.03 full engine oracle test: execute the original DOS effect
   engine (0x1fce:0x8 handlers for effects 0..9) under Unicorn with the VGA
   blitter, delay helper and RNG state controlled, and compare every
   transition frame against the reconstructed C gfx_transition engine. */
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
#define EVENT_COUNT_OFF 0x7410u   /* event count */
#define EVENT_SEG_OFF   0x7412u   /* current writer segment */
#define EVENT_OFF_OFF   0x7414u   /* current writer offset */
#define DELAY_COUNT_OFF 0x7f00u

#define EVENT_BASE_LINEAR 0x30000u
#define EVENT_STRIDE_BYTES 12u
#define EVENT_SEG_INIT 0x3000u

static OrigVm *g_vm;
static int g_checks, g_failures;
static char g_case[96];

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

    uint8_t desc[0x80];
    memset(desc, 0, sizeof(desc));
    desc[3] = 8;
    desc[8] = 0x3f; desc[9] = 0x01;      /* width-1 319 */
    desc[10] = 0xc7; desc[11] = 0x00;    /* height-1 199 */
    orig_vm_ds_write(g_vm, SOURCE_DESC_OFF, desc, sizeof(desc));

    memset(desc, 0, sizeof(desc));
    desc[0x18] = 0x40; desc[0x19] = 0x01; /* 320 */
    desc[0x1a] = 0xc8; desc[0x1b] = 0x00; /* 200 */
    orig_vm_ds_write(g_vm, DEST_DESC_OFF, desc, sizeof(desc));

    /* 0x16c9:0xde -> image id 0; 0x16c9:0x19f(id) -> destination descriptor. */
    static const uint8_t p1[] = { 0x31, 0xc0, 0xcb };
    orig_vm_write(g_vm, 0x16c90u + 0x0deu, p1, sizeof(p1));
    static const uint8_t p2[] = {
        0xb8, 0x00, 0x73, 0xba, 0x34, 0x27, 0xca, 0x02, 0x00
    };
    orig_vm_write(g_vm, 0x16c90u + 0x19fu, p2, sizeof(p2));

    static const uint8_t nop2[] = { 0x90, 0x90 };
    orig_vm_write(g_vm, 0x1fe5fu, nop2, sizeof(nop2));

    /* Common advance code: add 12 to off; if >=16 subtract16 and inc seg;
       inc count; restore regs. The retf cleanup immediate differs between the
       delay (2 bytes) and blit (0x12 bytes) entry points. */
    uint8_t advance[] = {
        0x83,0x06,0x10,0x74,0x01,           /* inc word [7410] */
        0x8b,0x16,0x14,0x74,                /* mov dx,[7414] */
        0x83,0xc2,0x0c,                     /* add dx,12 */
        0x83,0xfa,0x10,                     /* cmp dx,16 */
        0x72,0x07,                          /* jb +7 (skip wrap) */
        0x83,0xea,0x10,                     /* sub dx,16 */
        0xff,0x06,0x12,0x74,                /* inc word [7412] */
        0x89,0x16,0x14,0x74,                /* mov [7414],dx */
        0x1f,0x07,0x5f,0x5e,0x5b,0x5d       /* pop ds; es; di; si; bx; bp */
    };
    uint8_t common_prefix[] = {
        0x55,0x89,0xe5,0x53,0x56,0x57,0x06,0x1e,
        0x8b,0x16,0x12,0x74,0x8e,0xc2,      /* mov dx,[7412]; mov es,dx */
        0x8b,0x3e,0x14,0x74                 /* mov di,[7414] */
    };
    uint8_t dly[128]; int dn = 0;
    memcpy(dly, common_prefix, sizeof(common_prefix)); dn += sizeof(common_prefix);
    uint8_t dcount[] = { 0x83,0x06,0x00,0x7f,0x01 }; /* inc word [7f00] */
    memcpy(dly + dn, dcount, sizeof(dcount)); dn += sizeof(dcount);
    uint8_t dmark[] = { 0x26,0xc7,0x05,0x00,0x80 };
    memcpy(dly + dn, dmark, sizeof(dmark)); dn += sizeof(dmark);
    memcpy(dly + dn, advance, sizeof(advance)); dn += sizeof(advance);
    uint8_t dret[] = { 0x31,0xc0,0xca,0x02,0x00 };
    memcpy(dly + dn, dret, sizeof(dret)); dn += sizeof(dret);
    orig_vm_write(g_vm, 0x20d50u + 0x92u, dly, (size_t)dn);

    uint8_t blit[160]; int bn = 0;
    memcpy(blit, common_prefix, sizeof(common_prefix)); bn += sizeof(common_prefix);
    uint8_t copy_code[] = {
        0x1e,                               /* push ds */
        0x8c,0xd0,0x8e,0xd8,                /* mov ax,ss; mov ds,ax */
        0x8d,0x76,0x08,                     /* lea si,[bp+8] */
        0xb9,0x06,0x00,0xfc,0xf3,0xa5,      /* mov cx,6; cld; rep movsw */
        0x1f                                /* pop ds */
    };
    memcpy(blit + bn, copy_code, sizeof(copy_code)); bn += sizeof(copy_code);
    memcpy(blit + bn, advance, sizeof(advance)); bn += sizeof(advance);
    uint8_t bret[] = { 0xca,0x12,0x00 };
    memcpy(blit + bn, bret, sizeof(bret)); bn += sizeof(bret);
    orig_vm_write(g_vm, 0x1a254u, blit, (size_t)bn);

    orig_vm_ds_write16(g_vm, 0x36ce, 0x0800);
    orig_vm_ds_write16(g_vm, 0x36d0, 0xffff);
    orig_vm_ds_write16(g_vm, 0x36d2, 0xffff);

    if (orig_vm_call(g_vm, 0x1fce, 0x1c6, NULL, 0, NULL, NULL) != 0) {
        fprintf(stderr, "orig effect init failed\n");
        exit(2);
    }
}

typedef struct {
    int frame;
    int solid_mode; /* 1=solid, 0=live */
    uint8_t color;
    int effect, mode, speed;
    int delay_ms;
    uint16_t seed;
} EffectCase;

typedef struct {
    int dy2, dx2, dy1, dx1, sy, sx;
} OrigBlit;

static int g_orig_events;
static uint16_t g_orig_words[70000][6];

static void run_orig_effect(const EffectCase *ec)
{
    orig_vm_ds_write16(g_vm, 0x4938, (uint16_t)ec->effect);
    orig_vm_ds_write16(g_vm, 0x493a, (uint16_t)ec->speed);
    orig_vm_ds_write16(g_vm, 0x493c, (uint16_t)ec->delay_ms);
    orig_vm_ds_write16(g_vm, 0x4932, 0); /* ESC abort disabled like game */
    orig_vm_ds_write8(g_vm, 0x492f, 1);
    orig_vm_ds_write16(g_vm, 0x4934, ec->seed);
    orig_vm_ds_write16(g_vm, 0x4936, 0);
    orig_vm_ds_write16(g_vm, EVENT_COUNT_OFF, 0);
    orig_vm_ds_write16(g_vm, EVENT_SEG_OFF, EVENT_SEG_INIT);
    orig_vm_ds_write16(g_vm, EVENT_OFF_OFF, 0);
    orig_vm_ds_write16(g_vm, DELAY_COUNT_OFF, 0);
    uint16_t args[5] = { (uint16_t)ec->mode, 0, 0,
                         SOURCE_DESC_OFF, 0x2734u };
    if (orig_vm_call(g_vm, 0x1fce, 0x08, args, 5, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] original effect call failed\n", g_case);
        g_orig_events = 0;
        return;
    }
    int n = (int)orig_vm_ds16(g_vm, EVENT_COUNT_OFF);
    if (n > (int)(sizeof(g_orig_words) / sizeof(g_orig_words[0]))) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] original logged too many events: %d\n",
                g_case, n);
        n = (int)(sizeof(g_orig_words) / sizeof(g_orig_words[0]));
    }
    for (int i = 0; i < n; i++) {
        uint16_t w[6];
        orig_vm_read(g_vm, EVENT_BASE_LINEAR + (uint32_t)i * EVENT_STRIDE_BYTES,
                     w, sizeof(w));
        memcpy(g_orig_words[i], w, sizeof(w));
    }
    g_orig_events = n;
}

static void fill_pattern(uint8_t *dst, int seed)
{
    for (int y = 0; y < SCREEN_H; y++)
        for (int x = 0; x < SCREEN_W; x++)
            dst[y * SCREEN_W + x] =
                (uint8_t)((x * (seed * 2 + 3) + y * (seed + 5) + seed) & 0xff);
}

static void apply_orig_blit_solid(uint8_t *fb, const OrigBlit *b, uint8_t color)
{
    int x1 = b->dx1, x2 = b->dx2, y1 = b->dy1, y2 = b->dy2;
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    if (y1 > y2) { int t = y1; y1 = y2; y2 = t; }
    if (x1 < 0) x1 = 0;
    if (y1 < 0) y1 = 0;
    if (x2 >= SCREEN_W) x2 = SCREEN_W - 1;
    if (y2 >= SCREEN_H) y2 = SCREEN_H - 1;
    if (x1 > x2 || y1 > y2) return;
    for (int y = y1; y <= y2; y++)
        memset(fb + y * SCREEN_W + x1, color, (size_t)(x2 - x1 + 1));
}

static void apply_orig_blit_live(uint8_t *fb, const uint8_t *target,
                                 const OrigBlit *b)
{
    int x1 = b->dx1, x2 = b->dx2, y1 = b->dy1, y2 = b->dy2;
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    if (y1 > y2) { int t = y1; y1 = y2; y2 = t; }
    int ox1 = x1, oy1 = y1;
    if (x1 < 0) x1 = 0;
    if (y1 < 0) y1 = 0;
    if (x2 >= SCREEN_W) x2 = SCREEN_W - 1;
    if (y2 >= SCREEN_H) y2 = SCREEN_H - 1;
    if (x1 > x2 || y1 > y2) return;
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

static void test_effect_case(const EffectCase *ec)
{
    snprintf(g_case, sizeof(g_case), "e%d_m%d_s%d_%s",
             ec->effect, ec->mode, ec->speed,
             ec->solid_mode ? "solid" : "live");
    run_orig_effect(ec);
    if (g_orig_events <= 0) return;
    /* Parse original event stream into frames. */
    int total_frames = 0;
    for (int i = 0; i < g_orig_events; i++) {
        if (g_orig_words[i][0] == 0x8000) total_frames++;
    }
    if (total_frames == 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] no original frames\n", g_case);
        return;
    }
    int delay_count = (int)orig_vm_ds16(g_vm, DELAY_COUNT_OFF);
    check_i32("original delay calls == frames", delay_count, total_frames);

    uint8_t old[SCREEN_W * SCREEN_H], target[SCREEN_W * SCREEN_H];
    fill_pattern(old, ec->effect * 5 + ec->mode * 3 + ec->speed);
    fill_pattern(target, 17 + ec->effect + ec->mode * 2 + ec->speed);
    uint8_t expect[SCREEN_W * SCREEN_H];
    memcpy(expect, old, sizeof(expect));

    memcpy(g_fb, old, sizeof(g_fb));
    gfx_effect_set_seed(ec->seed);
    if (ec->solid_mode)
        gfx_transition_begin_effect_solid(ec->color, ec->effect,
                                          ec->mode, ec->speed);
    else
        gfx_transition_begin_effect_live(ec->effect, ec->mode, ec->speed);
    if (!ec->solid_mode) memcpy(g_fb, target, sizeof(g_fb));

    int frame = 0;
    int blit_idx = 0;
    for (int i = 0; i < g_orig_events; i++) {
        if (g_orig_words[i][0] == 0x8000) {
            if (frame >= total_frames) break;
            /* Apply all original blits up to this delay into expect. */
            while (blit_idx < i) {
                uint16_t *w = g_orig_words[blit_idx];
                OrigBlit b = { (int16_t)w[0], (int16_t)w[1],
                               (int16_t)w[2], (int16_t)w[3],
                               (int16_t)w[4], (int16_t)w[5] };
                if (ec->solid_mode)
                    apply_orig_blit_solid(expect, &b, ec->color);
                else
                    apply_orig_blit_live(expect, target, &b);
                blit_idx++;
            }
            gfx_transition_apply();
            if (memcmp(g_fb, expect, sizeof(g_fb)) != 0) {
                int diff = 0;
                for (int k = 0; k < SCREEN_W * SCREEN_H; k++)
                    if (g_fb[k] != expect[k]) { diff = k; break; }
                g_failures++;
                fprintf(stderr, "FAIL [%s] frame %d pixel mismatch at %d "
                        "(x=%d y=%d) C=%u orig=%u\n", g_case, frame, diff,
                        diff % SCREEN_W, diff / SCREEN_W,
                        g_fb[diff], expect[diff]);
                return;
            }
            g_checks++;
            check_i32("active during frame", gfx_transition_active(), 1);
            gfx_transition_advance_ticks(1);
            frame++;
            blit_idx = i + 1;
        }
    }
    check_i32("inactive after final frame", gfx_transition_active(), 0);
}

int main(int argc, char **argv)
{
    const char *exe = (argc > 1) ? argv[1] : NM_ORIGINAL_EXE;
    (void)exe;
    setup_orig_effect_vm();

    /* Effect 6 retains the original exhaustive wipe orientation/speed matrix. */
    static const int wipe_modes[] = { 1, 2 };
    static const int wipe_speeds[] = { 8, 9, 10, 16, 20, 40 };
    for (size_t oi = 0; oi < 2; oi++) {
        for (size_t si = 0; si < 6; si++) {
            for (int solid = 0; solid <= 1; solid++) {
                EffectCase ec = {
                    1, solid, (uint8_t)(0x40 + oi * 11 + si),
                    6, wipe_modes[oi], wipe_speeds[si], 2, 0x1234u
                };
                test_effect_case(&ec);
            }
        }
    }

    /* All other PCX Effects algorithms and special orientations. */
    static const struct {
        int effect, mode, speed;
    } cases[] = {
        { 0, 1, 10 }, { 0, 2, 10 }, { 0, 4, 10 }, { 0, 0, 10 },
        { 1, 1, 10 }, { 1, 2, 10 }, { 1, 4, 10 },
        { 2, 1, 10 }, { 2, 2, 10 }, { 2, 4, 10 },
        { 3, 1, 10 }, { 3, 2, 10 }, { 3, 4, 10 }, { 3, 0, 10 },
        { 4, 1, 10 }, { 4, 4, 10 },
        { 5, 1, 10 }, { 5, 4, 10 },
        { 7, 1, 10 }, { 7, 5, 10 }, { 7, 6, 10 }, { 7, 9, 10 },
        { 8, 1, 10 }, { 8, 2, 10 },
        { 9, 1, 10 }, { 9, 2, 10 },
    };
    for (size_t ci = 0; ci < sizeof(cases) / sizeof(cases[0]); ci++) {
        for (int solid = 0; solid <= 1; solid++) {
            EffectCase ec = {
                1, solid, (uint8_t)(0x30 + (int)ci * 7),
                cases[ci].effect, cases[ci].mode, cases[ci].speed,
                2, (uint16_t)(0x1234u + ci * 17u)
            };
            test_effect_case(&ec);
        }
    }

    orig_vm_close(g_vm);
    g_vm = NULL;
    if (g_failures) {
        fprintf(stderr, "%d/%d checks failed\n", g_failures, g_checks);
        return 1;
    }
    printf("effects tests ok: %d checks matched original PCX Effects (0..9)\n",
           g_checks);
    return 0;
}
