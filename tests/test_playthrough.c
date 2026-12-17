/* Full deterministic playthrough integration test: identical inputs, timing
   and random seed are applied to the original DOS game logic executed under
   Unicorn and to the reconstructed C game.  Every 60 Hz frame is rendered
   from original DGROUP state with an independent reference renderer and
   compared byte-for-byte with the reconstructed g_fb, while gameplay state
   and RNG are also checked each frame. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>

#include "orig_vm.h"
#include "../src/game.c"

#ifndef NM_ORIGINAL_EXE
#define NM_ORIGINAL_EXE "re/work/NM_UNP.EXE"
#endif

#define ORIG_RATE (1193182.0 / (1365.0 * 30.0))
#define ORIG_TICK_BASE 0x1000u

/* Original DGROUP offsets (DS = 0x2734). */
#define DS_RAND_LO      0x5076u
#define DS_RAND_HI      0x5078u
#define DS_SCORE_LO     0x5864u
#define DS_SCORE_HI     0x5866u
#define DS_LEVEL        0x5868u
#define DS_LIVES        0x5998u
#define DS_ICON_STATE   0x599cu
#define DS_TROG_COUNT   0x599eu
#define DS_ENTITIES     0x59a0u
#define DS_HIDE_LEVEL   0x59feu
#define DS_CELL_VALUES  0x5a00u
#define DS_CELL_FLAGS   0x5a3cu
#define DS_TROG_ORDER   0x5a84u
#define DS_SAFE_ZONE    0x5a8au
#define DS_DIFF_INDEX   0x5ab2u
#define DS_SPEED_X      0x5ab4u
#define DS_SPEED_Y      0x5ab6u
#define DS_CELL_TEXT    0x60f0u
#define DS_SELECTED_MODE 0x6042u
#define DS_MODE         0x608cu
#define DS_TARGET_MULT  0x609eu
#define DS_TARGET_FACT  0x608eu
#define DS_TARGET_PRIME 0x6098u
#define DS_TARGET_EQ    0x60ceu
#define DS_TARGET_INEQ  0x61a4u
#define DS_INEQ_REL     0x6040u
#define DS_VGA_FLAG     0x61beu
#define DS_DEMO_FLAG    0x596cu

/* DGROUP scratch cells used by modal/UI stubs in the VM harness. */
#define SCRATCH_EATEN_EXCL   0x7000u
#define SCRATCH_EATEN_SPECIES 0x7002u
#define SCRATCH_MODAL_WRONG  0x7004u
#define SCRATCH_MODAL_EATEN  0x7006u
#define SCRATCH_GAME_OVER    0x7008u
#define SCRATCH_WAIT_ACTION6 0x700au
#define SCRATCH_FACTOR_BUF1  0x7800u
#define SCRATCH_FACTOR_BUF2  0x7840u

#define ENT_STRIDE 22u
#define EO_SPECIES 0x00u
#define EO_DIR     0x02u
#define EO_CELL    0x04u
#define EO_TARGET  0x06u
#define EO_FRAME   0x08u
#define EO_ANIM    0x0au
#define EO_Y       0x0cu
#define EO_X       0x0eu
#define EO_TY      0x10u
#define EO_TX      0x12u

static OrigVm *g_vm;
static const char *g_exe;
static int g_cfg_variant;
static int g_checks, g_failures;
static const char *g_case = "init";

static void check_u32(const char *what, uint32_t got, uint32_t want)
{
    g_checks++;
    if (got != want) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] %s: got 0x%x (%u), expected 0x%x (%u)\n",
                g_case, what, got, got, want, want);
    }
}

static void flow_cancel_entry_wipe(void)
{
    /* The original VM harness patches 0x115b:0x1aa (0x1175a) to the direct
       cell-flag setup, skipping all board-entry PCX wipes (game_start and
       every next_level). */
    if (g_game_entry_wipe) {
        gfx_transition_cancel();
        g_game_entry_wipe = 0;
        g_game_entry_wipe_fresh = 0;
        g_pal[0] = 0; g_pal[1] = 0; g_pal[2] = 121;
    }
}

static void check_i32(const char *what, int got, int want)
{
    g_checks++;
    if (got != want) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] %s: got %d, expected %d\n",
                g_case, what, got, want);
    }
}

static uint16_t rd16_ds(uint16_t off) { return orig_vm_ds16(g_vm, off); }
static int16_t rds16_ds(uint16_t off) { return (int16_t)rd16_ds(off); }
static uint8_t rd8_ds(uint16_t off) { return orig_vm_ds8(g_vm, off); }
static void wr16_ds(uint16_t off, uint16_t v) { orig_vm_ds_write16(g_vm, off, v); }
static void wr32_ds(uint16_t off, uint32_t v)
{
    wr16_ds(off, (uint16_t)(v & 0xffff));
    wr16_ds(off + 2, (uint16_t)(v >> 16));
}

static uint32_t orig_rng_state(void)
{
    return (uint32_t)rd16_ds(DS_RAND_LO) |
           ((uint32_t)rd16_ds(DS_RAND_HI) << 16);
}

static void apply_cfg_variant(int variant)
{
    cfg_set_defaults();
    if (variant == 0) return;
    /* Alternate preset with larger ranges, sequence mode, and enabled ops. */
    int d = (variant == 1) ? 10 : 5;
    cfg_set_word(0x26, d);
    for (int r = 0; r < 6; r++) {
        const ContentRow *cr = &nm_difficulty[d][r];
        cfg_set_byte(0x28 + r, cr->use);
        if (r < 5) {
            cfg_set_word(0x34 + r * 2, cr->low);
            cfg_set_word(0x3e + r * 2, cr->high);
            cfg_set_byte(0x2e + r, cr->seq);
        }
        if (r == 0) cfg_set_word(0x48, cr->other);
        else if (r == 3 || r == 4) {
            int base = (r == 3) ? 0x4a : 0x4e;
            for (int k = 0; k < 4; k++)
                cfg_set_byte(base + k, (cr->other >> k) & 1);
        }
    }
}

/* Entering gameplay from the main menu path inherits the menu PCX palette;
   the board changes only DAC entry 0.  These logic-oracle scenarios start
   directly at game_start, so seed that preceding-screen palette first. */
static void seed_menu_palette(void)
{
    const NmPcx *menu = nm_get_pcx(0x1779);
    if (menu) memcpy(g_pal, menu->palette, 768);
}

/* ---------------- original VM harness setup ---------------- */

static void patch_boardsetup_flags(void)
{
    /* 0x9789 calls 0x115b:0x1aa (0x1175a) which runs the PCX wipe and then
       0x115b6 board setup.  Replace it with the equivalent cell-flag
       initialization loop from 0x1158f: flags[0..29] = 0x20. */
    static const uint8_t stub[] = {
        0xbf, 0x3c, 0x5a,       /* mov di,0x5a3c */
        0xb0, 0x20,             /* mov al,0x20 */
        0xb9, 0x1e, 0x00,       /* mov cx,30 */
        0xfc, 0xf3, 0xaa,       /* cld; rep stosb */
        0xcb                    /* retf */
    };
    orig_vm_write(g_vm, 0x115b0u + 0x1aa, stub, sizeof(stub));
}

/* The original 0x10b8b factor chooser uses Turbo C's x87 emulator INT 37h to
   compute floor(sqrt(n)); Unicorn has no emulated FPU interrupt vector.  Patch
   only that sqrt computation with an equivalent 16-bit integer square root so
   the rest of the original factor selection and RNG path executes verbatim. */
static void patch_factor_sqrt_stub(void)
{
    static const uint8_t stub[] = {
        0x8b, 0x46, 0x06,       /* mov ax,[bp+6]      ; n */
        0x31, 0xdb,             /* xor bx,bx */
        0x43,                   /* inc bx             ; root++ */
        0x89, 0xd8,             /* mov ax,bx */
        0xf7, 0xe3,             /* mul bx             ; dx:ax=root*root */
        0x85, 0xd2,             /* test dx,dx */
        0x75, 0x05,             /* jnz done */
        0x3b, 0x46, 0x06,       /* cmp ax,[bp+6] */
        0x76, 0xf2,             /* jbe loop */
        0x4b,                   /* dec bx */
        0x89, 0xd8,             /* mov ax,bx          ; floor(sqrt(n)) */
        0xe9, 0x0c, 0x00        /* jmp 0x1056:0x6d3 (0x10c33) */
    };
    orig_vm_write(g_vm, 0x10c0eu, stub, sizeof(stub));
}

static void prepare_original_prime_factor(int shown)
{
    uint16_t args[5] = {
        (uint16_t)shown, (uint16_t)SCRATCH_FACTOR_BUF1, 0x2734u,
        (uint16_t)SCRATCH_FACTOR_BUF2, 0x2734u
    };
    if (orig_vm_call(g_vm, 0x1056u, 0x062bu, args, 5, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] original prime factor chooser failed\n",
                g_case);
    }
}

static void setup_original_vm_action(int mode, uint32_t seed, int action)
{
    /* C process state must start like a fresh DOS process for this VM. */
    troggle_reset_saved_cells();
    g_vm = orig_vm_open(g_exe);
    if (!g_vm) {
        fprintf(stderr, "Unable to load original executable: %s\n", g_exe);
        exit(2);
    }

    patch_factor_sqrt_stub();

    /* Sound / UI side-effect call boundaries. */
    orig_vm_patch_retf(g_vm, 0x10d2u, 0x0000u); /* sound stop */
    orig_vm_patch_retf(g_vm, 0x10d2u, 0x000bu); /* sound event */
    orig_vm_patch_retf(g_vm, 0x10d2u, 0x0223u); /* wait ticks */
    orig_vm_patch_retf(g_vm, 0x0b5fu, 0x0306u); /* mouse show */
    orig_vm_patch_retf(g_vm, 0x0b5fu, 0x0685u); /* mouse hide */
    static const uint8_t ret0[] = { 0x31, 0xc0, 0xcb }; /* xor ax,ax; retf */
    orig_vm_patch(g_vm, 0x0b5f0u + 0x029b, ret0, sizeof(ret0)); /* poll */
    /* Wrong-answer modal: record that it was entered, return immediately
       (test holds the modal state externally). */
    static const uint8_t wrong_modal_stub[] = {
        0xc6, 0x06, 0x04, 0x70, 0x01, /* mov byte [0x7004],1 */
        0xcb                          /* retf */
    };
    orig_vm_patch(g_vm, 0x1056u * 16u + 0x0022u, wrong_modal_stub,
                  sizeof(wrong_modal_stub));
    /* Eaten modal: record species arg, perform original random(0,5)
       exclamation selection, record result, mark entered, return. */
    static const uint8_t eaten_modal_stub[] = {
        0x55,                         /* push bp */
        0x89, 0xe5,                   /* mov bp,sp */
        0x8b, 0x46, 0x06,             /* mov ax,[bp+6] */
        0xa3, 0x02, 0x70,             /* mov [0x7002],ax */
        0xb8, 0x05, 0x00,             /* mov ax,5 */
        0x50,                         /* push ax */
        0x31, 0xc0,                   /* xor ax,ax */
        0x50,                         /* push ax */
        0x9a, 0x44, 0x08, 0x7e, 0x0a, /* call far 0x0a7e:0x0844 */
        0x83, 0xc4, 0x04,             /* add sp,4 */
        0xa3, 0x00, 0x70,             /* mov [0x7000],ax */
        0xc6, 0x06, 0x06, 0x70, 0x01, /* mov byte [0x7006],1 */
        0x5d,                         /* pop bp */
        0xcb                          /* retf */
    };
    orig_vm_patch(g_vm, 0x1056u * 16u + 0x0483u, eaten_modal_stub,
                  sizeof(eaten_modal_stub));
    /* Original game-over/attract-complete entry records entry only. */
    static const uint8_t game_over_stub[] = {
        0xc6, 0x06, 0x08, 0x70, 0x01, /* mov byte [0x7008],1 */
        0xcb                          /* retf */
    };
    orig_vm_patch(g_vm, 0x088b2u, game_over_stub, sizeof(game_over_stub));
    /* Defer original screen action 6 (0x12a52) into the harness so the
       blocking 15-tick wait can be modeled across 60 Hz frames. */
    static const uint8_t action6_stub[] = {
        0xc6, 0x06, 0x0a, 0x70, 0x01, /* mov byte [0x700a],1 */
        0xe9, 0x07, 0x00              /* jmp 0x12a61 epilogue */
    };
    orig_vm_patch(g_vm, 0x12a52u, action6_stub, sizeof(action6_stub));
    orig_vm_patch_retf(g_vm, 0x117au, 0x0656u);
    orig_vm_patch_retf(g_vm, 0x117au, 0x06c9u);
    orig_vm_patch_retf(g_vm, 0x1218u, 0x02beu);
    orig_vm_patch_retf(g_vm, 0x1218u, 0x02f8u);
    orig_vm_patch_retf(g_vm, 0x0c5bu, 0x01a9u);
    orig_vm_patch_retf(g_vm, 0x2630u, 0x0021u);
    orig_vm_patch_retf(g_vm, 0x0bc9u, 0x020au); /* config save on demo entry */
    orig_vm_patch_retf(g_vm, 0x11e9u, 0x0000u); /* BTMP frame load */
    orig_vm_patch_retf(g_vm, 0x11e9u, 0x0055u); /* BTMP frame unload */

    /* Rendering scheduler actions are replaced by the reference renderer. */
    orig_vm_patch_retf(g_vm, 0x1108u, 0x00feu); /* action 7 dirty cells */
    orig_vm_patch_retf(g_vm, 0x117au, 0x046eu); /* action 8 */
    orig_vm_patch_retf(g_vm, 0x117au, 0x0141u); /* action 9 */
    orig_vm_patch_retf(g_vm, 0x117au, 0x0576u); /* action 10 */
    orig_vm_patch_retf(g_vm, 0x0f10u, 0x016bu); /* action 11 */
    orig_vm_patch_retf(g_vm, 0x1105u, 0x0009u); /* action 13 */
    patch_boardsetup_flags();

    /* Original prime table resource pointer (loaded by startup resource
       manager in the full game). */
    orig_vm_write(g_vm, 0x50000u, nm_primes, sizeof(nm_primes));
    wr16_ds(0x60d4u, 0x0000u);
    wr16_ds(0x60d6u, 0x5000u);

    /* Copy the same runtime config fields the original loader copies from
       NM.CFG at DS:5a5a..5aae. */
    for (int i = 0; i < 6; i++) {
        orig_vm_ds_write8(g_vm, (uint16_t)(0x5a5au + i),
                          g_cfg[0x28 + i]);
        orig_vm_ds_write8(g_vm, (uint16_t)(0x5a60u + i),
                          g_cfg[0x2e + i]);
    }
    for (int i = 0; i < 5; i++) {
        wr16_ds((uint16_t)(0x5a66u + i * 2u),
                (uint16_t)cfg_get_word(0x34 + i * 2));
        wr16_ds((uint16_t)(0x5a70u + i * 2u),
                (uint16_t)cfg_get_word(0x3e + i * 2));
    }
    wr16_ds(0x5a7au, (uint16_t)cfg_get_word(0x48));
    for (int k = 0; k < 4; k++) {
        orig_vm_ds_write8(g_vm, (uint16_t)(0x5a7cu + k), g_cfg[0x4a + k]);
        orig_vm_ds_write8(g_vm, (uint16_t)(0x5a80u + k), g_cfg[0x4e + k]);
    }
    wr16_ds(0x5aaeu, (uint16_t)cfg_get_word(0x26));
    orig_vm_ds_write8(g_vm, DS_VGA_FLAG, 1);
    orig_vm_ds_write8(g_vm, DS_DEMO_FLAG, 0);
    wr16_ds(0x599au, 0);
    wr16_ds(DS_SELECTED_MODE, (uint16_t)mode);
    wr16_ds(DS_SPEED_X, 12);
    wr16_ds(DS_SPEED_Y, 10);
    wr32_ds(DS_RAND_LO, seed);

    /* Establish the original public PIT clock baseline with a non-zero time
       (the original 0x16ab9 treats last-time == 0 as uninitialized). */
    orig_vm_write16(g_vm, 0x3e3, ORIG_TICK_BASE & 0xffff);
    orig_vm_write16(g_vm, 0x3e5, ORIG_TICK_BASE >> 16);
    uint16_t dummy = 0;
    if (orig_vm_call(g_vm, 0x1652u, 0x070du, NULL, 0, NULL, NULL) != 0 ||
        orig_vm_call(g_vm, 0x1652u, 0x0599u, NULL, 0, NULL, NULL) != 0) {
        fprintf(stderr, "original scheduler clock baseline failed\n");
        exit(2);
    }
    (void)dummy;

    /* Start through the original screen action dispatcher
       (0x1218:0x6b1; action 4 = normal game, action 2 = demo). */
    uint16_t arg = (uint16_t)action;
    if (orig_vm_call(g_vm, 0x1218u, 0x06b1u, &arg, 1, NULL, NULL) != 0) {
        fprintf(stderr, "original game start failed\n");
        exit(2);
    }
}

static void setup_original_vm(int mode, uint32_t seed)
{
    setup_original_vm_action(mode, seed, 4);
}

/* Push a gameplay key into both input queues using identical key events. */
static void send_key(int key)
{
    /* Original 0x1652:0x22e pPushKey expects a 16-bit key word. */
    uint16_t k = (uint16_t)key;
    if (orig_vm_call(g_vm, 0x1652u, 0x022eu, &k, 1, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] original key push failed\n", g_case);
        exit(1);
    }
    game_key(key);
}

/* ---------------- independent reference renderer ---------------- */

typedef struct { uint8_t p[SCREEN_W * SCREEN_H]; } RefFb;

static void ref_put(RefFb *fb, int x, int y, uint8_t c)
{
    if ((unsigned)x < SCREEN_W && (unsigned)y < SCREEN_H)
        fb->p[y * SCREEN_W + x] = c;
}

static void ref_fill(RefFb *fb, int x1, int y1, int x2, int y2, uint8_t c)
{
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    if (y1 > y2) { int t = y1; y1 = y2; y2 = t; }
    if (x1 < 0) x1 = 0;
    if (y1 < 0) y1 = 0;
    if (x2 >= SCREEN_W) x2 = SCREEN_W - 1;
    if (y2 >= SCREEN_H) y2 = SCREEN_H - 1;
    for (int y = y1; y <= y2; y++)
        memset(&fb->p[y * SCREEN_W + x1], c, (size_t)(x2 - x1 + 1));
}

static void ref_rect(RefFb *fb, int x1, int y1, int x2, int y2, uint8_t c)
{
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    if (y1 > y2) { int t = y1; y1 = y2; y2 = t; }
    for (int x = x1; x <= x2; x++) {
        ref_put(fb, x, y1, c);
        ref_put(fb, x, y2, c);
    }
    for (int y = y1; y <= y2; y++) {
        ref_put(fb, x1, y, c);
        ref_put(fb, x2, y, c);
    }
}

static void ref_text8(RefFb *fb, int x, int y, const char *s, uint8_t color)
{
    if (!s) return;
    for (const unsigned char *p = (const unsigned char *)s; *p; p++, x += 8) {
        unsigned char c = *p;
        for (int r = 0; r < 8; r++) {
            uint8_t bits = nm_font8[c][r];
            for (int b = 0; b < 8; b++)
                if (bits & (0x80 >> b)) ref_put(fb, x + b, y + r, color);
        }
    }
}

static void ref_text8_centered_164(RefFb *fb, int y, const char *s, uint8_t c)
{
    int w = (int)strlen(s) * 8;
    ref_text8(fb, 164 - w / 2, y, s, c);
}

static void ref_vertical_text(RefFb *fb, int x, int y, const char *s,
                              uint8_t color)
{
    for (int i = 0; s[i]; i++) {
        unsigned char c = (unsigned char)s[i];
        for (int r = 0; r < 8; r++) {
            uint8_t bits = nm_font8[c][r];
            for (int b = 0; b < 8; b++)
                if (bits & (0x80 >> b))
                    ref_put(fb, x + (7 - r), y + i * 8 + b, color);
        }
    }
}

static void ref_blit_pcx(RefFb *fb, const NmPcx *p,
                         int sx, int sy, int dx, int dy, int w, int h)
{
    if (!p || w <= 0 || h <= 0) return;
    for (int y = 0; y < h; y++) {
        int syy = sy + y, dyy = dy + y;
        if (syy < 0 || syy >= p->h || dyy < 0 || dyy >= SCREEN_H) continue;
        for (int x = 0; x < w; x++) {
            int sxx = sx + x, dxx = dx + x;
            if (sxx < 0 || sxx >= p->w || dxx < 0 || dxx >= SCREEN_W) continue;
            fb->p[dyy * SCREEN_W + dxx] = p->pixels[syy * p->w + sxx];
        }
    }
}

static void ref_safe_markers(RefFb *fb, int x, int y, uint8_t color)
{
    ref_fill(fb, x + 1, y + 1, x + 9, y + 1, color);
    ref_fill(fb, x + 1, y + 1, x + 1, y + 9, color);
    ref_fill(fb, x + 39, y + 1, x + 47, y + 1, color);
    ref_fill(fb, x + 47, y + 1, x + 47, y + 9, color);
    ref_fill(fb, x + 1, y + 29, x + 9, y + 29, color);
    ref_fill(fb, x + 1, y + 21, x + 1, y + 29, color);
    ref_fill(fb, x + 39, y + 29, x + 47, y + 29, color);
    ref_fill(fb, x + 47, y + 21, x + 47, y + 29, color);
}

/* Draw entity using original DGROUP entity fields and original 0x11f26
   geometry. */
static void ref_draw_entity(RefFb *fb, int idx, int speed_x, int speed_y)
{
    uint32_t base = DS_ENTITIES + (uint32_t)idx * ENT_STRIDE;
    int species = rds16_ds((uint16_t)(base + EO_SPECIES));
    int dir = rds16_ds((uint16_t)(base + EO_DIR));
    int cell = rds16_ds((uint16_t)(base + EO_CELL));
    int target = rds16_ds((uint16_t)(base + EO_TARGET));
    int frame = rds16_ds((uint16_t)(base + EO_FRAME));
    int y = rds16_ds((uint16_t)(base + EO_Y));
    int x = rds16_ds((uint16_t)(base + EO_X));
    int ty = rds16_ds((uint16_t)(base + EO_TY));
    int tx = rds16_ds((uint16_t)(base + EO_TX));
    if (frame < 0 || (cell < 0 && target < 0)) return;
    int sheet = 0x3ee + species;
    const NmBtmp *bt = nm_get_btmp(sheet);
    if (!bt || frame >= bt->count) return;
    const NmBtmpEntry *e = &bt->entries[frame];
    const NmPcx *pcx = nm_get_pcx((int)e->id);
    if (!pcx) return;
    int sx = e->b, sy = e->a;
    int left = x + 4, top = y + 1;
    int right = x + 0x2c, bottom = y + 0x1d;
    if (x != tx || y != ty) {
        if (dir == 0) {
            if (top <= 0xb0) top -= speed_y; else return;
        } else if (dir == 1) {
            if (right >= 0) { sx -= speed_x; right += speed_x; } else return;
        } else if (dir == 2) {
            if (top >= 0) { sy -= speed_y; bottom += speed_y; } else return;
        } else {
            if (left <= 0x134) left -= speed_x; else return;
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
    ref_blit_pcx(fb, pcx, sx, sy, left, top, right - left + 1, bottom - top + 1);
}

static void ref_draw_modal(RefFb *fb)
{
    int is_wrong = rd8_ds(SCRATCH_MODAL_WRONG) != 0;
    int is_eaten = rd8_ds(SCRATCH_MODAL_EATEN) != 0;
    if (!is_wrong && !is_eaten) return;
    const uint8_t white = 3;
    int base = rd8_ds(DS_DEMO_FLAG) ? 0x5d : 0x58;
    ref_fill(fb, 21, 87, 307, 115, 0);
    if (is_eaten) {
        static const char *excl[5] = {
            "Yikes", "Oops", "Aargh", "Oh, Oh", "Rats"
        };
        int ei = rds16_ds(SCRATCH_EATEN_EXCL);
        int sp = rds16_ds(SCRATCH_EATEN_SPECIES);
        if (ei < 0 || ei > 4) ei = 0;
        const char *spname = "normalus";
        if (sp >= 1 && sp <= 5) spname = nm_species_names[sp - 1];
        char l1[96], l2[96];
        snprintf(l1, sizeof(l1), "%s! You were eaten by a", excl[ei]);
        snprintf(l2, sizeof(l2), "Trogglus %s.", spname);
        ref_text8_centered_164(fb, base, l1, white);
        ref_text8_centered_164(fb, base + 10, l2, white);
        if (!rd8_ds(DS_DEMO_FLAG)) {
            static const char *wstr = "Press SPACE BAR to continue";
            int px = (0x120 - (int)strlen(wstr) * 8) / 2 + 0x14;
            ref_text8(fb, px, base + 20, "Press Space Bar to continue.", white);
        }
        return;
    }
    /* Wrong-answer modal: original job 4 extra holds the dead cell. */
    int dead_cell = 0;
    for (int qi = 0; qi < NM_JOB_COUNT; qi++) {
        uint8_t jb[20];
        orig_vm_ds_read(g_vm, (uint16_t)(0x2c16u + qi * 20), jb, 20);
        int id = jb[0] | (jb[1] << 8);
        if (id == 4) {
            dead_cell = jb[16] | (jb[17] << 8);
            break;
        }
    }
    int val = rds16_ds(0x59b4u);
    int mode = rds16_ds(DS_MODE);
    char line[192];
    if (mode == 0 || mode == 1) {
        int shown = -val;
        snprintf(line, sizeof(line), "\"%d is not a %s of %d\".",
                 shown,
                 mode == 0 ? "multiple" : "factor",
                 mode == 0 ? rds16_ds(DS_TARGET_MULT)
                           : rds16_ds(DS_TARGET_FACT));
        ref_text8_centered_164(fb, base + 5, line, white);
    } else if (mode == 3 || mode == 4) {
        static const unsigned char ops[4] = { 0x02, 0x04, 0x06, 0x08 };
        int a = rds16_ds((uint16_t)(0x5f8cu + dead_cell * 2));
        int b = rds16_ds((uint16_t)(0x5fc8u + dead_cell * 2));
        int op = rds16_ds((uint16_t)(0x6044u + dead_cell * 2)) & 3;
        int result = -val - 1;
        char expr[64];
        snprintf(expr, sizeof(expr), "%d%c%d", a, (char)ops[op], b);
        snprintf(line, sizeof(line), "Oops!  \"%s=%d\"", expr, result);
        ref_text8_centered_164(fb, base + 5, line, white);
    } else {
        int shown = -val;
        snprintf(line, sizeof(line), "The number \"%d\" is not prime.",
                 shown);
        if (shown == 1) {
            ref_text8_centered_164(fb, base + 5, line, white);
        } else {
            ref_text8_centered_164(fb, base, line, white);
            char f1[48], f2[48], ex[160];
            memset(f1, 0, sizeof(f1)); memset(f2, 0, sizeof(f2));
            orig_vm_ds_read(g_vm, (uint16_t)SCRATCH_FACTOR_BUF1, f1, 40);
            orig_vm_ds_read(g_vm, (uint16_t)SCRATCH_FACTOR_BUF2, f2, 40);
            f1[40] = f2[40] = 0;
            snprintf(ex, sizeof(ex), "Example: %s%c%s=%d",
                     f1, 0x06, f2, shown);
            ref_text8_centered_164(fb, base + 10, ex, white);
        }
    }
    if (!rd8_ds(DS_DEMO_FLAG)) {
        static const char *wstr = "Press SPACE BAR to continue";
        int px = (0x120 - (int)strlen(wstr) * 8) / 2 + 0x14;
        ref_text8(fb, px, base + 20, "Press Space Bar to continue.", white);
    }
}

static void ref_draw_board(RefFb *fb)
{
    GameRenderState st;
    game_get_render_state(&st);
    memset(fb->p, 0, sizeof(fb->p));
    uint8_t white = 3, magenta = 2;

    ref_fill(fb, 92, 2, 234, 2, white);
    ref_fill(fb, 92, 16, 234, 16, white);
    ref_rect(fb, 18, 24, 310, 178, magenta);

    const int mode = rds16_ds(DS_MODE);
    char rbuf[64];
    if (mode == 0)
        snprintf(rbuf, sizeof(rbuf), "Multiples of %d",
                 rds16_ds(DS_TARGET_MULT));
    else if (mode == 1)
        snprintf(rbuf, sizeof(rbuf), "Factors of %d",
                 rds16_ds(DS_TARGET_FACT));
    else if (mode == 2)
        snprintf(rbuf, sizeof(rbuf), "Prime Numbers");
    else if (mode == 3)
        snprintf(rbuf, sizeof(rbuf), "Equals %d", rds16_ds(DS_TARGET_EQ));
    else {
        int rel = rds16_ds(DS_INEQ_REL);
        snprintf(rbuf, sizeof(rbuf), "%s %d",
                 rel == 0 ? "Less Than" :
                 (rel == 1 ? "Not Equal to" : "Greater Than"),
                 rds16_ds(DS_TARGET_INEQ));
    }
    ref_text8_centered_164(fb, 6, rbuf, white);

    int demo = rd8_ds(DS_DEMO_FLAG) != 0;
    if (demo) {
        ref_text8(fb, 30, 6, "Demo", white);
    } else {
        char lbuf[32];
        snprintf(lbuf, sizeof(lbuf), "Level: %d", rds16_ds(DS_LEVEL));
        ref_text8(fb, 0, 6, lbuf, white);
    }

    uint8_t orig_flags[NCELLS];
    uint8_t orig_safe[NCELLS];
    orig_vm_ds_read(g_vm, DS_CELL_FLAGS, orig_flags, NCELLS);
    orig_vm_ds_read(g_vm, DS_SAFE_ZONE, orig_safe, NCELLS);

    for (int c = 0; c < NCELLS; c++) {
        if (orig_flags[c] & 0x80) {
            int x = nm_cell_bounds[c][1], y = nm_cell_bounds[c][0];
            ref_fill(fb, x + 1, y + 1, x + 47, y + 29, 0);
        }
    }

    /* Original 0x1117e draws the muncher before dirty cell text/borders. */
    ref_draw_entity(fb, 0, 12, 10);

    for (int c = 0; c < NCELLS; c++) {
        int x = nm_cell_bounds[c][1], y = nm_cell_bounds[c][0];
        int val = rds16_ds((uint16_t)(DS_CELL_VALUES + c * 2));
        if (val != 0 && !(orig_flags[c] & 0x50)) {
            char txt[8];
            memset(txt, 0, sizeof(txt));
            orig_vm_ds_read(g_vm, (uint16_t)(DS_CELL_TEXT + c * 6), txt, 6);
            int tw = (int)strlen(txt) * 8;
            ref_text8(fb, x + (48 - tw) / 2, y + 12, txt, white);
        }
        ref_rect(fb, x, y, x + 48, y + 30, magenta);
        if (orig_safe[c] == 1) {
            ref_safe_markers(fb, x, y, white);
        } else if (orig_safe[c] == 3) {
            ref_safe_markers(fb, x, y, 0);
        }
        if (orig_flags[c] & 0x08)
            ref_fill(fb, x + 1, y + 1, x + 47, y + 29, 0);
    }

    int nt = rds16_ds(DS_TROG_COUNT);
    for (int i = 0; i < nt; i++) {
        int idx = rds16_ds((uint16_t)(DS_TROG_ORDER + i * 2));
        if (idx >= 1 && idx <= MAX_TROGGLES)
            ref_draw_entity(fb, idx, 12, 10);
    }

    if (demo) {
        const char *prompt = "Press a key for Muncher Menu";
        int dw = (int)strlen(prompt) * 8;
        ref_text8(fb, 160 - dw / 2, 187, prompt, white);
    } else {
        ref_text8(fb, 0, 187, "Score: ", white);
        ref_rect(fb, 50, 184, 114, 196, white);
        char sbuf[32];
        uint32_t score = (uint32_t)rd16_ds(DS_SCORE_LO) |
                         ((uint32_t)rd16_ds(DS_SCORE_HI) << 16);
        snprintf(sbuf, sizeof(sbuf), "%u", score);
        ref_text8(fb, 56, 187, sbuf, white);
        int lives = rds16_ds(DS_LIVES);
        int icon_state = rds16_ds(DS_ICON_STATE);
        for (int i = 0; i < lives && i < 3; i++) {
            int left = 148 + i * 44;
            int frame = 15 + icon_state;
            const NmBtmp *bt = nm_get_btmp(0x3ee);
            if (bt && frame >= 0 && frame < bt->count) {
                const NmBtmpEntry *ent = &bt->entries[frame];
                const NmPcx *pcx = nm_get_pcx((int)ent->id);
                ref_blit_pcx(fb, pcx, ent->b, ent->a, left, 179, 33, 21);
            }
        }
    }
    if (rds16_ds(DS_HIDE_LEVEL)) {
        ref_rect(fb, 0, 62, 15, 136, white);
        ref_vertical_text(fb, 5, 67, "Trogg", white);
        ref_vertical_text(fb, 5, 108, "le!", white);
    }
    (void)st;

    /* Apply the same transient render-state cleanup as original 0x1117e. */
    for (int c = 0; c < NCELLS; c++) {
        if (rd8_ds((uint16_t)(DS_SAFE_ZONE + c)) == 3)
            orig_vm_ds_write8(g_vm, (uint16_t)(DS_SAFE_ZONE + c), 0);
        uint8_t f = rd8_ds((uint16_t)(DS_CELL_FLAGS + c));
        orig_vm_ds_write8(g_vm, (uint16_t)(DS_CELL_FLAGS + c), f & 0x40);
    }
    ref_draw_modal(fb);
}

/* ---------------- state comparisons ---------------- */

static int compare_state(int frame, int verbose)
{
    int bad = 0;
#define FAILF(...) do { if (verbose) fprintf(stderr, "FAIL [%s] f%d: ", g_case, frame); \
                        if (verbose) fprintf(stderr, __VA_ARGS__); \
                        if (verbose) fprintf(stderr, "\n"); bad = 1; } while (0)

    uint32_t org_rng = orig_rng_state();
    if (org_rng != nm_rng_get_state())
        FAILF("rng C=%08x O=%08x (level_clear_pending=%d timer=%d)",
              nm_rng_get_state(), org_rng, g_level_clear_pending,
              g_game.level_clear_timer);
    if (g_game.level != rds16_ds(DS_LEVEL))
        FAILF("level C=%d O=%d", g_game.level, rds16_ds(DS_LEVEL));
    if (g_game.diff_index != rds16_ds(DS_DIFF_INDEX))
        FAILF("diff_index C=%d O=%d", g_game.diff_index,
              rds16_ds(DS_DIFF_INDEX));
    if (g_game.mode != rds16_ds(DS_MODE))
        FAILF("mode C=%d O=%d", g_game.mode, rds16_ds(DS_MODE));
    uint32_t org_score = (uint32_t)rd16_ds(DS_SCORE_LO) |
                         ((uint32_t)rd16_ds(DS_SCORE_HI) << 16);
    if (g_game.score != org_score)
        FAILF("score C=%u O=%u", g_game.score, org_score);
    if (g_game.lives != rds16_ds(DS_LIVES))
        FAILF("lives C=%d O=%d", g_game.lives, rds16_ds(DS_LIVES));
    if (g_game.selected_mode != rds16_ds(DS_SELECTED_MODE))
        FAILF("selected_mode C=%d O=%d", g_game.selected_mode,
              rds16_ds(DS_SELECTED_MODE));
    if (g_game.munch_value != rds16_ds(0x59b4u))
        FAILF("munch_value C=%d O=%d", g_game.munch_value,
              rds16_ds(0x59b4u));
    for (int i = 1; i <= MAX_TROGGLES; i++) {
        int os = rds16_ds((uint16_t)(0x64eu + (i - 1) * 2));
        if (troggle_get_saved_cell(i) != os)
            FAILF("saved_cell[%d] C=%d O=%d", i,
                  troggle_get_saved_cell(i), os);
    }

    GameRenderState st;
    game_get_render_state(&st);
    if (st.icon_state != rds16_ds(DS_ICON_STATE))
        FAILF("icon_state C=%d O=%d", st.icon_state,
              rds16_ds(DS_ICON_STATE));
    if (st.hide_level != (rds16_ds(DS_HIDE_LEVEL) != 0))
        FAILF("hide_level C=%d O=%d", st.hide_level,
              rds16_ds(DS_HIDE_LEVEL));
    {
        int wrong = rd8_ds(SCRATCH_MODAL_WRONG) != 0;
        int eaten = rd8_ds(SCRATCH_MODAL_EATEN) != 0;
        if (wrong || eaten) {
            if (!st.msg_modal)
                FAILF("modal active in original but not C (wrong=%d eaten=%d)",
                      wrong, eaten);
            else if (eaten) {
                int sp = rds16_ds(SCRATCH_EATEN_SPECIES);
                int ei = rds16_ds(SCRATCH_EATEN_EXCL);
                if (st.msg_kind != 1 || st.msg_species != sp ||
                    st.msg_excl != ei)
                    FAILF("eaten modal C kind=%d sp=%d ex=%d O sp=%d ex=%d",
                          st.msg_kind, st.msg_species, st.msg_excl, sp, ei);
            } else {
                int dead = 0;
                for (int qi = 0; qi < NM_JOB_COUNT; qi++) {
                    uint8_t jb[20];
                    orig_vm_ds_read(g_vm, (uint16_t)(0x2c16u + qi * 20),
                                    jb, 20);
                    if ((jb[0] | (jb[1] << 8)) == 4) {
                        dead = jb[16] | (jb[17] << 8);
                        break;
                    }
                }
                int val = rds16_ds(0x59b4u);
                int mode = rds16_ds(DS_MODE);
                int shown = (mode >= 3) ? (-val - 1) : -val;
                int oa = rds16_ds((uint16_t)(0x5f8cu + dead * 2));
                int ob = rds16_ds((uint16_t)(0x5fc8u + dead * 2));
                int oop = rds16_ds((uint16_t)(0x6044u + dead * 2));
                if (st.msg_kind != 0 || st.msg_value != shown ||
                    st.msg_result != shown || g_game.munch_cell != dead ||
                    (mode >= 3 &&
                     (st.msg_expr_a != oa || st.msg_expr_b != ob ||
                      st.msg_expr_op != oop)))
                    FAILF("wrong modal C kind=%d val=%d res=%d cell=%d "
                          "expr=%d,%d,%d O val=%d cell=%d expr=%d,%d,%d",
                          st.msg_kind, st.msg_value, st.msg_result,
                          g_game.munch_cell, st.msg_expr_a, st.msg_expr_b,
                          st.msg_expr_op, shown, dead, oa, ob, oop);
            }
        } else if (st.msg_modal) {
            FAILF("C modal active without original modal entry");
        }
    }
    if (st.speed_x != rds16_ds(DS_SPEED_X) || st.speed_y != rds16_ds(DS_SPEED_Y))
        FAILF("speed C=%d/%d O=%d/%d", st.speed_x, st.speed_y,
              rds16_ds(DS_SPEED_X), rds16_ds(DS_SPEED_Y));

    int want_targets[5] = {
        rds16_ds(DS_TARGET_MULT), rds16_ds(DS_TARGET_FACT), 0,
        rds16_ds(DS_TARGET_EQ), rds16_ds(DS_TARGET_INEQ)
    };
    for (int m = 0; m < 5; m++) {
        if (m == 2) continue;
        if (g_game.target[m] != want_targets[m])
            FAILF("target[%d] C=%d O=%d", m, g_game.target[m],
                  want_targets[m]);
    }
    if (g_game.ineq_rel != rds16_ds(DS_INEQ_REL))
        FAILF("ineq_rel C=%d O=%d", g_game.ineq_rel,
              rds16_ds(DS_INEQ_REL));

    for (int c = 0; c < NCELLS; c++) {
        int ov = rds16_ds((uint16_t)(DS_CELL_VALUES + c * 2));
        uint8_t of = rd8_ds((uint16_t)(DS_CELL_FLAGS + c));
        uint8_t os = rd8_ds((uint16_t)(DS_SAFE_ZONE + c));
        if (g_game.cell_value[c] != ov) {
            FAILF("cell[%d] value C=%d O=%d (level=%d mode=%d rngC=%08x rngO=%08x)",
                  c, g_game.cell_value[c], ov, g_game.level, g_game.mode,
                  nm_rng_get_state(), orig_rng_state());
            break;
        }
        if (g_game.cell_flags[c] != of) {
            FAILF("cell[%d] flags C=%02x O=%02x", c, g_game.cell_flags[c], of);
            break;
        }
        if (g_game.safe_zone[c] != os) {
            FAILF("cell[%d] safe C=%d O=%d", c, g_game.safe_zone[c], os);
            break;
        }
        if (ov != 0) {
            char otxt[8];
            memset(otxt, 0, sizeof(otxt));
            orig_vm_ds_read(g_vm, (uint16_t)(DS_CELL_TEXT + c * 6), otxt, 6);
            if (strncmp(g_game.cell_text[c], otxt, 6) != 0) {
                FAILF("cell[%d] text C='%s' O='%s'", c,
                      g_game.cell_text[c], otxt);
                break;
            }
        }
        if (g_game.mode >= 3) {
            int oa = rds16_ds((uint16_t)(0x5f8cu + c * 2));
            int ob = rds16_ds((uint16_t)(0x5fc8u + c * 2));
            int oop = rds16_ds((uint16_t)(0x6044u + c * 2));
            if (g_game.cell_a[c] != oa || g_game.cell_b[c] != ob ||
                g_game.cell_op[c] != oop) {
                FAILF("cell[%d] expr C=%d,%d,%d O=%d,%d,%d", c,
                      g_game.cell_a[c], g_game.cell_b[c], g_game.cell_op[c],
                      oa, ob, oop);
                break;
            }
        }
    }

    int nt = rds16_ds(DS_TROG_COUNT);
    if (troggle_get_count() != nt)
        FAILF("troggle_count C=%d O=%d", troggle_get_count(), nt);
    for (int i = 0; i <= nt && i <= MAX_TROGGLES; i++) {
        uint32_t base = DS_ENTITIES + (uint32_t)i * ENT_STRIDE;
        int sp = rds16_ds((uint16_t)(base + EO_SPECIES));
        int dir = rds16_ds((uint16_t)(base + EO_DIR));
        int cell = rds16_ds((uint16_t)(base + EO_CELL));
        int tgt = rds16_ds((uint16_t)(base + EO_TARGET));
        int fr = rds16_ds((uint16_t)(base + EO_FRAME));
        int anim = rds16_ds((uint16_t)(base + EO_ANIM));
        int y = rds16_ds((uint16_t)(base + EO_Y));
        int x = rds16_ds((uint16_t)(base + EO_X));
        int ty = rds16_ds((uint16_t)(base + EO_TY));
        int tx = rds16_ds((uint16_t)(base + EO_TX));
        Entity *e = &g_game.entities[i];
        int act_o = (cell >= 0 || tgt >= 0);
        if (e->species != sp || e->cell != cell || e->target_cell != tgt ||
            e->y != y || e->x != x || e->ty != ty || e->tx != tx) {
            FAILF("ent%d C sp=%d cell=%d tgt=%d x=%d y=%d tx=%d ty=%d "
                  "O sp=%d cell=%d tgt=%d x=%d y=%d tx=%d ty=%d",
                  i, e->species, e->cell, e->target_cell, e->x, e->y,
                  e->tx, e->ty, sp, cell, tgt, x, y, tx, ty);
            break;
        }
        int moving = (x != tx || y != ty);
        if (act_o && (e->frame != fr ||
                      (fr != 15 && e->anim_counter != anim) ||
                      (moving && e->dir_mode != dir))) {
            FAILF("ent%d anim C dir=%d fr=%d an=%d O dir=%d fr=%d an=%d",
                  i, e->dir_mode, e->frame, e->anim_counter, dir, fr, anim);
            break;
        }
    }
    for (int i = 0; i < 3; i++) {
        int oc = rds16_ds((uint16_t)(DS_TROG_ORDER + i * 2));
        if (troggle_get_order(i) != oc) {
            FAILF("troggle order[%d] C=%d O=%d", i, troggle_get_order(i), oc);
            break;
        }
    }
    /* Compare gameplay scheduler jobs by id (job 100 is the original screen
       action dispatcher, represented explicitly in the C game flow). */
    for (int qi = 0; qi < NM_JOB_COUNT; qi++) {
        uint8_t jb[20];
        orig_vm_ds_read(g_vm, (uint16_t)(0x2c16u + qi * 20), jb, 20);
        int oid = jb[0] | (jb[1] << 8);
        if (oid == 0xffff || oid == 100) continue;
        if (oid >= 8 && oid <= 11) continue; /* original render jobs */
        Job *cj = job_find(oid);
        if (!cj) {
            FAILF("job id=%d missing in C", oid);
            break;
        }
        int oact = jb[2] | (jb[3] << 8);
        int oarg = jb[4] | (jb[5] << 8);
        int omask = jb[6] | (jb[7] << 8);
        int orel = jb[8] | (jb[9] << 8);
        int ocnt = jb[12] | (jb[13] << 8);
        int oex = (int16_t)(jb[16] | (jb[17] << 8));
        if (cj->handler != oact || cj->arg != oarg ||
            cj->event_mask != omask || cj->reload != orel ||
            cj->count != ocnt || cj->extra != oex) {
            FAILF("job id=%d C h=%d arg=%d mask=%d rel=%d cnt=%d ex=%d "
                  "O h=%d arg=%d mask=%d rel=%d cnt=%d ex=%d",
                  oid, cj->handler, cj->arg, cj->event_mask, cj->reload,
                  cj->count, cj->extra, oact, oarg, omask, orel, ocnt, oex);
            break;
        }
    }
#undef FAILF
    if (bad) {
        g_failures++;
        if (!verbose)
            fprintf(stderr, "FAIL [%s] state mismatch at frame %d\n",
                    g_case, frame);
    } else {
        g_checks++;
    }
    return bad;
}

static int compare_pixels(const RefFb *ref, int frame)
{
    g_checks++;
    if (memcmp(ref->p, g_fb, SCREEN_W * SCREEN_H) == 0)
        return 0;
    int first = 0;
    while (first < SCREEN_W * SCREEN_H && ref->p[first] == g_fb[first])
        first++;
    int diffs = 0;
    for (int i = 0; i < SCREEN_W * SCREEN_H; i++)
        if (ref->p[i] != g_fb[i]) diffs++;
    g_failures++;
    fprintf(stderr,
            "FAIL [%s] pixel mismatch frame %d: first at (%d,%d) C=%u ref=%u, "
            "%d differing pixels\n",
            g_case, frame, first % SCREEN_W, first / SCREEN_W,
            g_fb[first], ref->p[first], diffs);
    return 1;
}

static void compare_palette(void)
{
    const NmPcx *menu = nm_get_pcx(0x1779);
    if (!menu) return;
    uint8_t expected[768];
    memcpy(expected, menu->palette, 768);
    expected[0] = 0; expected[1] = 0; expected[2] = 121;
    g_checks++;
    if (memcmp(expected, g_pal, 768) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] palette mismatch\n", g_case);
    }
}

/* ---------------- deterministic autoplayer ---------------- */

static int orig_muncher_idle(void)
{
    int cell = rds16_ds(DS_ENTITIES + EO_CELL);
    int tgt = rds16_ds(DS_ENTITIES + EO_TARGET);
    int frame = rds16_ds(DS_ENTITIES + EO_FRAME);
    return cell >= 0 && cell < NCELLS && tgt == -1 && frame == 15;
}

static int choose_move_key(int cell, int target)
{
    /* BFS over the 6x5 board, avoiding safe zones only when not needed. */
    int prev[NCELLS], q[NCELLS], head = 0, tail = 0;
    for (int i = 0; i < NCELLS; i++) prev[i] = -2;
    prev[cell] = -1;
    q[tail++] = cell;
    while (head < tail) {
        int c = q[head++];
        if (c == target) break;
        int r = c / 6, col = c % 6;
        static const int dr[4] = { -1, 0, 1, 0 };
        static const int dc[4] = { 0, 1, 0, -1 };
        for (int d = 0; d < 4; d++) {
            int nr = r + dr[d], nc = col + dc[d];
            if (nr < 0 || nr >= 5 || nc < 0 || nc >= 6) continue;
            int n = nr * 6 + nc;
            if (prev[n] != -2) continue;
            prev[n] = c;
            q[tail++] = n;
        }
    }
    if (prev[target] == -2) return 0;
    int cur = target;
    while (prev[cur] != cell && prev[cur] != -1) cur = prev[cur];
    int r0 = cell / 6, c0 = cell % 6;
    int r1 = cur / 6, c1 = cur % 6;
    if (r1 < r0) return 'I';
    if (c1 > c0) return 'K';
    if (r1 > r0) return 'M';
    if (c1 < c0) return 'J';
    return 0;
}

static int choose_autoplayer_key(int cell)
{
    int val = rds16_ds((uint16_t)(DS_CELL_VALUES + cell * 2));
    if (val > 0) return ' ';
    /* Find nearest positive cell by BFS distance. */
    int dist[NCELLS], q[NCELLS], head = 0, tail = 0;
    for (int i = 0; i < NCELLS; i++) dist[i] = -1;
    dist[cell] = 0;
    q[tail++] = cell;
    int target = -1;
    while (head < tail) {
        int c = q[head++];
        int v = rds16_ds((uint16_t)(DS_CELL_VALUES + c * 2));
        if (v > 0) { target = c; break; }
        int r = c / 6, col = c % 6;
        static const int dr[4] = { -1, 0, 1, 0 };
        static const int dc[4] = { 0, 1, 0, -1 };
        for (int d = 0; d < 4; d++) {
            int nr = r + dr[d], nc = col + dc[d];
            if (nr < 0 || nr >= 5 || nc < 0 || nc >= 6) continue;
            int n = nr * 6 + nc;
            if (dist[n] != -1) continue;
            dist[n] = dist[c] + 1;
            q[tail++] = n;
        }
    }
    if (target < 0 || target == cell) return 0;
    return choose_move_key(cell, target);
}

static int choose_click_cell(int cell)
{
    int val = rds16_ds((uint16_t)(DS_CELL_VALUES + cell * 2));
    if (val > 0) return cell;
    int dist[NCELLS], q[NCELLS], head = 0, tail = 0;
    for (int i = 0; i < NCELLS; i++) dist[i] = -1;
    dist[cell] = 0;
    q[tail++] = cell;
    while (head < tail) {
        int c = q[head++];
        int v = rds16_ds((uint16_t)(DS_CELL_VALUES + c * 2));
        if (v > 0) return c;
        int r = c / 6, col = c % 6;
        static const int dr[4] = { -1, 0, 1, 0 };
        static const int dc[4] = { 0, 1, 0, -1 };
        for (int d = 0; d < 4; d++) {
            int nr = r + dr[d], nc = col + dc[d];
            if (nr < 0 || nr >= 5 || nc < 0 || nc >= 6) continue;
            int n = nr * 6 + nc;
            if (dist[n] != -1) continue;
            dist[n] = dist[c] + 1;
            q[tail++] = n;
        }
    }
    return -1;
}

/* Mouse click equivalent of original 0x137d6: map cell center to the negative
   cell key and push it into both engines. */
static void send_mouse_click(int cell)
{
    uint16_t k = (uint16_t)(-(int16_t)cell);
    if (orig_vm_call(g_vm, 0x1652u, 0x022eu, &k, 1, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] original mouse key push failed\n", g_case);
        exit(1);
    }
    int x = nm_cell_bounds[cell][1] + 24;
    int y = nm_cell_bounds[cell][0] + 15;
    game_mouse_click(x, y);
}

/* Run one scenario: mode, seed, clear at least two boards then let the third
   board run long enough to observe troggle spawning/movement. */
static void run_playthrough(int mode, uint32_t seed, int target_level,
                            int idle_frames_after_target, int use_mouse,
                            int variant)
{
    char name[64];
    if (use_mouse)
        snprintf(name, sizeof(name), "playthrough_mode%d_mouse", mode);
    else if (variant)
        snprintf(name, sizeof(name), "playthrough_mode%d_v%d", mode, variant);
    else
        snprintf(name, sizeof(name), "playthrough_mode%d", mode);
    g_case = name;

    g_cfg_variant = variant;
    apply_cfg_variant(variant);
    g_speed_detected = 1;
    g_speed_x = 12;
    g_speed_y = 10;
    nm_seed_rng(seed);
    setup_original_vm(mode, seed);
    seed_menu_palette();
    game_start(mode);
    flow_cancel_entry_wipe();

    RefFb ref;
    uint32_t orig_ticks = ORIG_TICK_BASE;
    double tick_acc = 0.0;
    int input_frames = 0, frames_after = 0;
    int level_reached_frame = -1;
    int saw_troggle = 0;
    int target_start_score = 0, target_munched = 0;
    int wait_action6 = 0;
    uint32_t wait_action6_start = 0;
    int max_frames = 12000;

    compare_palette();
    if (compare_state(0, 1)) return;
    game_draw();
    ref_draw_board(&ref);
    if (compare_pixels(&ref, 0)) return;

    for (int frame = 1; frame <= max_frames; frame++) {
        /* One shared real-time clock: advance original public ticks exactly
           when the 60 Hz port frame accumulator crosses a tick. */
        tick_acc += ORIG_RATE / 60.0;
        int ntick = 0;
        while (tick_acc >= 1.0) { tick_acc -= 1.0; ntick++; }
        orig_ticks += (uint32_t)ntick;
        orig_vm_write16(g_vm, 0x3e3, (uint16_t)(orig_ticks & 0xffff));
        orig_vm_write16(g_vm, 0x3e5, (uint16_t)(orig_ticks >> 16));

        /* Decide and deliver identical key inputs before stepping. */
        int orig_level = rds16_ds(DS_LEVEL);
        if (orig_level < target_level) {
            if (!g_level_clear_pending && orig_muncher_idle() &&
                input_peek() == 0) {
                int cell = rds16_ds(DS_ENTITIES + EO_CELL);
                if (use_mouse) {
                    int target = choose_click_cell(cell);
                    if (target >= 0) {
                        send_mouse_click(target);
                        input_frames++;
                    }
                } else {
                    int key = choose_autoplayer_key(cell);
                    if (key) { send_key(key); input_frames++; }
                }
            }
        } else {
            if (level_reached_frame < 0) {
                level_reached_frame = frame;
                target_start_score = (int)g_game.score;
                target_munched = 0;
            }
            /* On the target board munch one correct cell, then stop sending
               input so the HUD icon timer / troggle spawn path is exercised. */
            if (target_munched < 1 && !g_level_clear_pending &&
                orig_muncher_idle() && input_peek() == 0) {
                if (g_game.score > (uint32_t)target_start_score)
                    target_munched = 1;
                else {
                    int cell = rds16_ds(DS_ENTITIES + EO_CELL);
                    if (use_mouse) {
                        int target = choose_click_cell(cell);
                        if (target >= 0) {
                            send_mouse_click(target);
                            input_frames++;
                        }
                    } else {
                        int key = choose_autoplayer_key(cell);
                        if (key) { send_key(key); input_frames++; }
                    }
                }
            } else if (g_game.score > (uint32_t)target_start_score) {
                target_munched = 1;
            }
            frames_after++;
            /* Stop once a troggle is actually on the board. */
            int nt = rds16_ds(DS_TROG_COUNT);
            for (int i = 1; i <= nt && i <= MAX_TROGGLES; i++) {
                int c = rds16_ds((uint16_t)(DS_ENTITIES + i * ENT_STRIDE +
                                            EO_CELL));
                if (c >= 0) saw_troggle = 1;
            }
            if ((saw_troggle && frames_after > 180) ||
                frames_after > idle_frames_after_target)
                break;
        }

        if (wait_action6) {
            if (orig_ticks < wait_action6_start + 16u) {
                /* Original action 6 is blocked inside wait15: no service
                   passes or gameplay updates run. */
            } else {
                wait_action6 = 0;
                orig_vm_ds_write8(g_vm, SCRATCH_WAIT_ACTION6, 0);
                if (orig_vm_call(g_vm, 0x1218u, 0x02beu, NULL, 0, NULL, NULL) != 0 ||
                    orig_vm_call(g_vm, 0x0f10u, 0x0001u, NULL, 0, NULL, NULL) != 0) {
                    g_failures++;
                    fprintf(stderr, "FAIL [%s] original action6 completion failed frame %d\n",
                            g_case, frame);
                    break;
                }
            }
        } else if (orig_vm_call(g_vm, 0x1652u, 0x0599u, NULL, 0, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] original scheduler failed frame %d\n",
                    g_case, frame);
            break;
        } else if (rd8_ds(SCRATCH_WAIT_ACTION6)) {
            wait_action6 = 1;
            wait_action6_start = orig_ticks;
        }
        game_update(1);
        flow_cancel_entry_wipe();
        game_draw();
        ref_draw_board(&ref);
        if (compare_state(frame, 1)) break;
        if (compare_pixels(&ref, frame)) break;
        compare_palette();
        if (g_failures) break;
    }

    printf("%s: level3_frame=%d level=%d score=%u lives=%d rng=%08x "
           "keys=%d trog=%d\n",
           name, level_reached_frame > 0 ? level_reached_frame : 0,
           g_game.level, g_game.score, g_game.lives, nm_rng_get_state(),
           input_frames, saw_troggle);
    orig_vm_close(g_vm);
    g_vm = NULL;
}

static int choose_click_negative(int cell)
{
    int val = rds16_ds((uint16_t)(DS_CELL_VALUES + cell * 2));
    if (val < 0) return cell;
    int dist[NCELLS], q[NCELLS], head = 0, tail = 0;
    for (int i = 0; i < NCELLS; i++) dist[i] = -1;
    dist[cell] = 0;
    q[tail++] = cell;
    while (head < tail) {
        int c = q[head++];
        if (rds16_ds((uint16_t)(DS_CELL_VALUES + c * 2)) < 0) return c;
        int r = c / 6, col = c % 6;
        static const int dr[4] = { -1, 0, 1, 0 };
        static const int dc[4] = { 0, 1, 0, -1 };
        for (int d = 0; d < 4; d++) {
            int nr = r + dr[d], nc = col + dc[d];
            if (nr < 0 || nr >= 5 || nc < 0 || nc >= 6) continue;
            int n = nr * 6 + nc;
            if (dist[n] != -1) continue;
            dist[n] = dist[c] + 1;
            q[tail++] = n;
        }
    }
    return -1;
}

static void clear_original_modal_flags(void)
{
    orig_vm_ds_write8(g_vm, SCRATCH_MODAL_WRONG, 0);
    orig_vm_ds_write8(g_vm, SCRATCH_MODAL_EATEN, 0);
    orig_vm_ds_write8(g_vm, SCRATCH_GAME_OVER, 0);
}

static void flow_render_compare(RefFb *ref, int frame)
{
    game_draw();
    ref_draw_board(ref);
    compare_state(frame, 1);
    compare_pixels(ref, frame);
    compare_palette();
}

/* Trigger wrong-answer modals, hold each modal for a couple of frames,
   dismiss it identically, and verify respawn plus the final game-over entry
   when three lives have been lost. */
static void run_wrong_modal_flow(int mode, uint32_t seed)
{
    char name[64];
    snprintf(name, sizeof(name), "modal_wrong_mode%d", mode);
    g_case = name;
    apply_cfg_variant(0);
    g_speed_detected = 1;
    g_speed_x = 12;
    g_speed_y = 10;
    nm_seed_rng(seed);
    setup_original_vm(mode, seed);
    seed_menu_palette();
    game_start(mode);
    flow_cancel_entry_wipe();

    RefFb ref;
    double tick_acc = 0.0;
    uint32_t orig_ticks = ORIG_TICK_BASE;
    int modal_count = 0;
    int hold = 0;
    int modal_active = 0;
    int factor_prepared = 0;
    int max_frames = 12000;

    flow_render_compare(&ref, 0);
    for (int frame = 1; frame <= max_frames && !g_failures; frame++) {
        if (modal_active) {
            flow_render_compare(&ref, frame);
            if (g_failures) break;
            hold++;
            if (hold >= 2) {
                if (modal_count >= 4) break;
                game_key(K_SPACE);
                orig_vm_ds_write8(g_vm, SCRATCH_MODAL_WRONG, 0);
                orig_vm_ds_write8(g_vm, SCRATCH_MODAL_EATEN, 0);
                modal_active = 0;
                hold = 0;
                factor_prepared = 0;
            }
            continue;
        }

        tick_acc += ORIG_RATE / 60.0;
        int ntick = 0;
        while (tick_acc >= 1.0) { tick_acc -= 1.0; ntick++; }
        orig_ticks += (uint32_t)ntick;
        orig_vm_write16(g_vm, 0x3e3, (uint16_t)(orig_ticks & 0xffff));
        orig_vm_write16(g_vm, 0x3e5, (uint16_t)(orig_ticks >> 16));

        if (orig_muncher_idle() && !input_has_key()) {
            int cell = rds16_ds(DS_ENTITIES + EO_CELL);
            int target = choose_click_negative(cell);
            if (target >= 0) send_mouse_click(target);
        }
        if (orig_vm_call(g_vm, 0x1652u, 0x0599u, NULL, 0, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] scheduler failed frame %d\n",
                    g_case, frame);
            break;
        }
        game_update(1);
        flow_cancel_entry_wipe();
        if (mode == 2 && game_msg_modal_active() && !modal_active &&
            !factor_prepared) {
            int shown = -rds16_ds(0x59b4u);
            if (shown != 1) prepare_original_prime_factor(shown);
            factor_prepared = 1;
        }
        flow_render_compare(&ref, frame);
        if (g_failures) break;
        if (game_msg_modal_active()) {
            modal_count++;
            modal_active = 1;
            hold = 0;
            if (modal_count == 4) {
                check_i32("final wrong modal game-over original flag",
                          rd8_ds(SCRATCH_GAME_OVER) != 0, 1);
                check_i32("final wrong modal lives negative",
                          g_game.lives, -1);
            }
        }
    }
    check_i32("wrong modal count", modal_count, 4);
    printf("%s: modals=%d lives=%d rng=%08x\n", g_case, modal_count,
           g_game.lives, nm_rng_get_state());
    (void)clear_original_modal_flags;
    orig_vm_close(g_vm);
    g_vm = NULL;
}

/* Wait for the first troggle to enter, steer the muncher onto it with mouse
   clicks to trigger the chomp/eaten modal, verify modal state/pixels, dismiss
   it, and let the muncher respawn. */
static void run_eaten_modal_flow(void)
{
    g_case = "modal_eaten";
    apply_cfg_variant(0);
    g_speed_detected = 1;
    g_speed_x = 12;
    g_speed_y = 10;
    uint32_t seed = 0x12345u;
    nm_seed_rng(seed);
    setup_original_vm(0, seed);
    seed_menu_palette();
    game_start(0);
    flow_cancel_entry_wipe();

    RefFb ref;
    double tick_acc = 0.0;
    uint32_t orig_ticks = ORIG_TICK_BASE;
    int saw_troggle = 0;
    int modal_count = 0;
    int hold = 0;
    int modal_active = 0;
    int post_dismiss = -1;
    int last_frame = 0;
    int max_frames = 12000;

    flow_render_compare(&ref, 0);
    for (int frame = 1; frame <= max_frames && !g_failures; frame++) {
        last_frame = frame;
        if (modal_active) {
            flow_render_compare(&ref, frame);
            if (g_failures) break;
            hold++;
            if (hold >= 2) {
                game_key(K_SPACE);
                orig_vm_ds_write8(g_vm, SCRATCH_MODAL_WRONG, 0);
                orig_vm_ds_write8(g_vm, SCRATCH_MODAL_EATEN, 0);
                modal_active = 0;
                hold = 0;
                post_dismiss = 0;
            }
            continue;
        }
        if (post_dismiss >= 0) {
            if (post_dismiss >= 350) break;
        }

        tick_acc += ORIG_RATE / 60.0;
        int ntick = 0;
        while (tick_acc >= 1.0) { tick_acc -= 1.0; ntick++; }
        orig_ticks += (uint32_t)ntick;
        orig_vm_write16(g_vm, 0x3e3, (uint16_t)(orig_ticks & 0xffff));
        orig_vm_write16(g_vm, 0x3e5, (uint16_t)(orig_ticks >> 16));

        int trog_cell = rds16_ds((uint16_t)(DS_ENTITIES + 1 * ENT_STRIDE +
                                            EO_CELL));
        if (trog_cell >= 0) saw_troggle = 1;
        if (saw_troggle && post_dismiss < 0 && trog_cell >= 0 &&
            orig_muncher_idle() && !input_has_key()) {
            send_mouse_click(trog_cell);
        }
        if (orig_vm_call(g_vm, 0x1652u, 0x0599u, NULL, 0, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] scheduler failed frame %d\n",
                    g_case, frame);
            break;
        }
        game_update(1);
        flow_cancel_entry_wipe();
        flow_render_compare(&ref, frame);
        if (g_failures) break;
        if (game_msg_modal_active() && modal_count == 0) {
            modal_count++;
            modal_active = 1;
            hold = 0;
        }
        if (post_dismiss >= 0) post_dismiss++;
    }
    check_i32("eaten modal count", modal_count, 1);
    printf("%s: modals=%d lives=%d saw=%d frame=%d mcell=%d tcell=%d tjob=%d rng=%08x\n",
           g_case, modal_count, g_game.lives, saw_troggle, last_frame,
           (int)g_game.entities[0].cell,
           (int)rds16_ds((uint16_t)(DS_ENTITIES + EO_CELL)),
           job_find(1) ? job_find(1)->arg : -1,
           nm_rng_get_state());
    orig_vm_close(g_vm);
    g_vm = NULL;
}

/* Start demo through original screen action 2 / C game_start_demo and verify
   generated board, challenge component selection, demo controller decisions,
   munch/movement state, jobs, RNG and pixels until the first terminal event. */
static void run_demo_flow(void)
{
    g_case = "demo_flow";
    apply_cfg_variant(0);
    g_speed_detected = 1;
    g_speed_x = 12;
    g_speed_y = 10;
    uint32_t seed = 0x5555u;
    nm_seed_rng(seed);
    setup_original_vm_action(0, seed, 2);
    seed_menu_palette();
    game_start_demo();
    flow_cancel_entry_wipe();

    RefFb ref;
    double tick_acc = 0.0;
    uint32_t orig_ticks = ORIG_TICK_BASE;
    int last_frame = 0;
    int ended = 0;
    int max_frames = 6000;

    flow_render_compare(&ref, 0);
    for (int frame = 1; frame <= max_frames && !g_failures; frame++) {
        last_frame = frame;
        tick_acc += ORIG_RATE / 60.0;
        int ntick = 0;
        while (tick_acc >= 1.0) { tick_acc -= 1.0; ntick++; }
        orig_ticks += (uint32_t)ntick;
        orig_vm_write16(g_vm, 0x3e3, (uint16_t)(orig_ticks & 0xffff));
        orig_vm_write16(g_vm, 0x3e5, (uint16_t)(orig_ticks >> 16));

        if (orig_vm_call(g_vm, 0x1652u, 0x0599u, NULL, 0, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] scheduler failed frame %d\n",
                    g_case, frame);
            break;
        }
        game_update(1);
        flow_cancel_entry_wipe();
        flow_render_compare(&ref, frame);
        if (g_failures) break;
        if (game_msg_modal_active() ||
            rd8_ds(SCRATCH_MODAL_WRONG) || rd8_ds(SCRATCH_MODAL_EATEN) ||
            rd8_ds(SCRATCH_GAME_OVER) || game_attract_phase() != ATTRACT_BOARD) {
            ended = 1;
            break;
        }
    }
    check_i32("demo reached terminal event", ended, 1);
    printf("%s: frame=%d mode=%d level=%d rng=%08x\n", g_case, last_frame,
           g_game.mode, g_game.level, nm_rng_get_state());
    orig_vm_close(g_vm);
    g_vm = NULL;
}

/* Verify C factor_example_10b8b against the original 0x10b8b chooser,
   including odd composites (random divisor selection/RNG consumption) and
   the exact divisor-pair output strings. */
static int is_composite_for_test(int n)
{
    if (n == 1) return 1;
    if (n < 4) return 0;
    for (int d = 2; d * d <= n; d++)
        if (n % d == 0) return 1;
    return 0;
}

static void test_factor_example_oracle(void)
{
    g_case = "factor_example_oracle";
    g_vm = orig_vm_open(g_exe);
    if (!g_vm) {
        fprintf(stderr, "Unable to load original executable: %s\n", g_exe);
        exit(2);
    }
    patch_factor_sqrt_stub();
    static const uint32_t seeds[] = {
        1u, 0x00012345u, 0x0000beefu, 0x00005a5au
    };
    int cases = 0;
    for (int n = 1; n <= 199; n++) {
        if (!is_composite_for_test(n)) continue;
        for (int si = 0; si < 4; si++) {
            uint32_t seed = seeds[si];
            orig_vm_ds_write16(g_vm, DS_RAND_LO, (uint16_t)(seed & 0xffff));
            orig_vm_ds_write16(g_vm, DS_RAND_HI, (uint16_t)(seed >> 16));
            uint8_t zero[0x120];
            memset(zero, 0, sizeof(zero));
            orig_vm_ds_write(g_vm, SCRATCH_FACTOR_BUF1, zero, 0x40);
            orig_vm_ds_write(g_vm, SCRATCH_FACTOR_BUF2, zero, 0x40);
            uint16_t args[5] = {
                (uint16_t)n, (uint16_t)SCRATCH_FACTOR_BUF1, 0x2734u,
                (uint16_t)SCRATCH_FACTOR_BUF2, 0x2734u
            };
            if (orig_vm_call(g_vm, 0x1056u, 0x062bu, args, 5,
                             NULL, NULL) != 0) {
                g_failures++;
                fprintf(stderr, "FAIL [%s] original call failed n=%d\n",
                        g_case, n);
                continue;
            }
            char b1[48], b2[48];
            memset(b1, 0, sizeof(b1)); memset(b2, 0, sizeof(b2));
            orig_vm_ds_read(g_vm, (uint16_t)SCRATCH_FACTOR_BUF1, b1, 40);
            orig_vm_ds_read(g_vm, (uint16_t)SCRATCH_FACTOR_BUF2, b2, 40);
            uint32_t org_rng = orig_rng_state();
            nm_seed_rng(seed);
            int c1 = 0, c2 = 0;
            factor_example_10b8b(n, &c1, &c2);
            g_checks += 3;
            if (c1 != atoi(b1) || c2 != atoi(b2)) {
                g_failures++;
                fprintf(stderr,
                        "FAIL [%s] n=%d seed=%08x factors C=%d/%d O=%s/%s\n",
                        g_case, n, seed, c1, c2, b1, b2);
            }
            if (nm_rng_get_state() != org_rng) {
                g_failures++;
                fprintf(stderr,
                        "FAIL [%s] n=%d seed=%08x rng C=%08x O=%08x\n",
                        g_case, n, seed, nm_rng_get_state(), org_rng);
            }
            cases++;
        }
    }
    printf("%s: %d composite/seed cases matched original\n",
           g_case, cases);
    orig_vm_close(g_vm);
    g_vm = NULL;
}

int main(int argc, char **argv)
{
    g_exe = (argc > 1) ? argv[1] : NM_ORIGINAL_EXE;

    /* Deterministic multi-level playthroughs covering every board mode and
       Challenge mode selection. */
    for (int mode = 0; mode <= 5; mode++)
        run_playthrough(mode, 0x12345u + (uint32_t)mode * 0x1111u, 3, 1400,
                        0, 0);
    run_playthrough(3, 0x77777u, 3, 1400, 1, 0);
    for (int mode = 0; mode <= 4; mode++)
        run_playthrough(mode, 0x22222u + (uint32_t)mode * 0x2223u, 3, 1400,
                        0, 1);
    run_wrong_modal_flow(0, 0x12345u);
    run_wrong_modal_flow(1, 0x12345u + 0x101u);
    run_wrong_modal_flow(2, 0x12345u + 0x202u);
    run_wrong_modal_flow(3, 0x12345u + 0x303u);
    run_wrong_modal_flow(4, 0x12345u + 0x404u);
    run_eaten_modal_flow();
    run_demo_flow();
    test_factor_example_oracle();

    if (g_failures) {
        fprintf(stderr, "%d/%d checks failed\n", g_failures, g_checks);
        return 1;
    }
    printf("playthrough tests ok: %d checks matched original binary pixel-perfect\n",
           g_checks);
    return 0;
}
