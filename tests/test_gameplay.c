/* Gameplay unit tests comparing the C reconstruction against the original
   16-bit DOS code executed under Unicorn.

   Including src/game.c directly gives this white-box test access to the
   otherwise static gameplay routines and globals; the remaining port modules
   are linked normally and the SDL front-end is replaced with test stubs. */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "orig_vm.h"
#include "../src/game.c"

#ifndef NM_ORIGINAL_EXE
#define NM_ORIGINAL_EXE "re/work/NM_UNP.EXE"
#endif

/* Original DGROUP layout (DS = 0x2734). */
#define DS_MUNCH_SIDE_STATE 0x5076u /* Turbo C rand() 32-bit state: low/high */
#define DS_RAND_STATE_HI    0x5078u
#define DS_ENTITY_ARRAY     0x59a0u
#define DS_ENTITY_STRIDE    0x16u
#define DS_TROGGLE_COUNT    0x599eu
#define DS_CELL_VALUES      0x5a00u
#define DS_CELL_FLAGS       0x5a3cu
#define DS_TROGGLE_ORDER    0x5a84u
#define DS_SAFE_ZONE        0x5a8au
#define DS_MUNCHER_CELL     0x59a4u
#define DS_DIFF_INDEX       0x5ab2u
#define DS_SPEED_X          0x5ab4u
#define DS_SPEED_Y          0x5ab6u
#define DS_SAVED_CELL       0x064eu
#define DS_TEST_JOB_ARG     0x6300u

/* Original entity field offsets within the 22-byte struct at DS:59a0. */
#define EO_SPECIES    0x00u
#define EO_DIR        0x02u
#define EO_CELL       0x04u
#define EO_TARGET     0x06u
#define EO_FRAME      0x08u
#define EO_ANIM       0x0au
#define EO_Y          0x0cu
#define EO_X          0x0eu
#define EO_TY         0x10u
#define EO_TX         0x12u

/* Original far-call segments/functions used by these tests. */
#define ORIG_CODE_SEG       0x07e7u
#define ORIG_CODE_BASE      0x7e70u
#define FN_AI_8099          0x8099u
#define FN_NEXT_MOVE_904d   0x904du
#define FN_SPAWN_8416       0x8416u
#define FN_MOVE_ENTITY_871a 0x871au
#define FN_OVERLAP_8277     0x8277u
#define FN_SAFE_CELL_895e   0x895eu
#define ORIG_RAND_HELPER_SEG 0x0a7eu
#define ORIG_RAND_HELPER_OFF 0x0844u

static OrigVm *g_vm;
static int g_checks;
static int g_failures;
static const char *g_case = "init";

static void fail_u32(const char *what, uint32_t got, uint32_t want)
{
    g_failures++;
    fprintf(stderr, "FAIL [%s] %s: got 0x%x (%u), expected 0x%x (%u)\n",
            g_case, what, got, got, want, want);
}

static void check_u32(const char *what, uint32_t got, uint32_t want)
{
    g_checks++;
    if (got != want) fail_u32(what, got, want);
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

static uint16_t code_ip(uint32_t func_linear)
{
    return (uint16_t)(func_linear - ORIG_CODE_BASE);
}

static uint32_t ent_off(int idx, uint16_t field)
{
    return DS_ENTITY_ARRAY + (uint32_t)idx * DS_ENTITY_STRIDE + field;
}

static void orig_write_entity16(int idx, uint16_t field, uint16_t value)
{
    orig_vm_ds_write16(g_vm, (uint16_t)ent_off(idx, field), value);
}

static uint16_t orig_read_entity16(int idx, uint16_t field)
{
    return orig_vm_ds16(g_vm, (uint16_t)ent_off(idx, field));
}

static void orig_clear_entity(int idx)
{
    uint8_t zero[22];
    memset(zero, 0, sizeof(zero));
    orig_vm_ds_write(g_vm, (uint16_t)ent_off(idx, 0), zero, sizeof(zero));
}

static void sync_seed(uint16_t seed)
{
    nm_seed_rng(seed);
    orig_vm_ds_write16(g_vm, DS_MUNCH_SIDE_STATE, seed);
    orig_vm_ds_write16(g_vm, DS_RAND_STATE_HI, 0);
}

static uint32_t orig_rng_state(void)
{
    return (uint32_t)orig_vm_ds16(g_vm, DS_MUNCH_SIDE_STATE) |
           ((uint32_t)orig_vm_ds16(g_vm, DS_RAND_STATE_HI) << 16);
}

static void check_rng_state(void)
{
    check_u32("rng state after call", nm_rng_get_state(), orig_rng_state());
}

static void setup_orig_stubs(void)
{
    /* Suppress scheduler/sound/UI side effects in original gameplay routines.
       Only entity/board/RNG state is compared by these tests. */
    orig_vm_patch_retf(g_vm, 0x1652u, 0x0443u); /* event flag setter */
    orig_vm_patch_retf(g_vm, 0x1652u, 0x0514u); /* job arg setter */
    orig_vm_patch_retf(g_vm, 0x1652u, 0x0537u); /* job timer setter */
    /* 0x1652:0x3bd returns a controllable job arg from DS:0x6300.  Patch it
       once (not per call) to avoid stale Unicorn translated blocks after
       self-modifying code writes. */
    static const uint8_t job_arg_stub[4] = { 0xa1, 0x00, 0x63, 0xcb };
    orig_vm_patch(g_vm, 0x1652u * 16u + 0x03bdu, job_arg_stub,
                  sizeof(job_arg_stub));
    /* 0x9c0c is entered with PUSH CS + near CALL and returns with RETF. */
    orig_vm_patch_retf(g_vm, 0x0000u, 0x9c0cu);
}

static void copy_c_entity_to_orig(int idx)
{
    Entity *e = &g_game.entities[idx];
    orig_clear_entity(idx);
    orig_write_entity16(idx, EO_SPECIES, (uint16_t)e->species);
    orig_write_entity16(idx, EO_DIR, (uint16_t)e->dir_mode);
    orig_write_entity16(idx, EO_CELL, (uint16_t)e->cell);
    orig_write_entity16(idx, EO_TARGET, (uint16_t)e->target_cell);
    orig_write_entity16(idx, EO_FRAME, (uint16_t)e->frame);
    orig_write_entity16(idx, EO_ANIM, (uint16_t)e->anim_counter);
    orig_write_entity16(idx, EO_Y, (uint16_t)e->y);
    orig_write_entity16(idx, EO_X, (uint16_t)e->x);
    orig_write_entity16(idx, EO_TY, (uint16_t)e->ty);
    orig_write_entity16(idx, EO_TX, (uint16_t)e->tx);
}

/* ------------------------------------------------------------------ */
/* RNG helper: original 0xa7e:0x844(lo, hi) vs C nm_rand(lo, hi)       */
/* ------------------------------------------------------------------ */

static void test_rng_helper(void)
{
    static const uint16_t seeds[] = { 1, 7, 0x1234, 0xbeef, 0x5a5a };
    static const uint16_t ranges[][2] = {
        {0, 2}, {0, 3}, {0, 4}, {0, 6}, {0, 10}, {1, 21},
        {0, 90}, {12, 24}, {200, 500}
    };
    g_case = "rng_helper";
    for (size_t s = 0; s < sizeof(seeds) / sizeof(seeds[0]); s++) {
        sync_seed(seeds[s]);
        for (int rep = 0; rep < 64; rep++) {
            const uint16_t *r = ranges[rep % (sizeof(ranges) / sizeof(ranges[0]))];
            uint16_t args[2] = { r[0], r[1] };
            uint16_t ax = 0, dx = 0;
            int rc = orig_vm_call(g_vm, ORIG_RAND_HELPER_SEG,
                                  ORIG_RAND_HELPER_OFF, args, 2, &ax, &dx);
            if (rc != 0) { g_failures++; return; }
            int cval = nm_rand(args[0], args[1]);
            check_i32("nm_rand result", cval, (int)ax);
            check_rng_state();
        }
    }
}

/* ------------------------------------------------------------------ */
/* Troggle AI direction selection: 0x8099 vs troggle_ai_8099           */
/* ------------------------------------------------------------------ */

static void test_troggle_ai(void)
{
    static const uint16_t seeds[] = { 1, 0x1234, 0xbeef, 0x5a5a };
    static const struct { int dx, dy, safe; } layouts[] = {
        { 0, 0, 0 }, { 100, 0, 0 }, { -100, 0, 0 }, { 0, 80, 0 },
        { 0, -80, 0 }, { 40, -30, 0 }, { -50, 50, 0 },
        { 130, 130, 0 }, { -160, -50, 0 }, { 20, 20, 1 }
    };
    g_case = "troggle_ai";
    for (int species = 1; species <= 5; species++) {
        for (int dir = 0; dir < 4; dir++) {
            for (size_t li = 0; li < sizeof(layouts) / sizeof(layouts[0]); li++) {
                for (size_t si = 0; si < sizeof(seeds) / sizeof(seeds[0]); si++) {
                    int mc = (layouts[li].safe ? 14 : 15);
                    memset(&g_game, 0, sizeof(g_game));
                    memset(g_jobs, 0, sizeof(g_jobs));
                    g_game.entities[0].active = 1;
                    g_game.entities[0].cell = mc;
                    g_game.entities[0].x = 100;
                    g_game.entities[0].y = 80;
                    g_game.entities[1].active = 1;
                    g_game.entities[1].species = species;
                    g_game.entities[1].dir_mode = dir;
                    g_game.entities[1].x = 100 + layouts[li].dx;
                    g_game.entities[1].y = 80 + layouts[li].dy;
                    g_game.entities[1].cell = 14;
                    memset(g_game.safe_zone, 0, sizeof(g_game.safe_zone));
                    if (layouts[li].safe) g_game.safe_zone[mc] = 1;

                    uint8_t zero_safe[30];
                    memset(zero_safe, 0, sizeof(zero_safe));
                    orig_vm_ds_write(g_vm, DS_SAFE_ZONE, zero_safe,
                                     sizeof(zero_safe));
                    if (layouts[li].safe)
                        orig_vm_ds_write8(g_vm, DS_SAFE_ZONE + mc, 1);
                    orig_clear_entity(0);
                    orig_clear_entity(1);
                    orig_write_entity16(0, EO_CELL, (uint16_t)mc);
                    orig_write_entity16(0, EO_X, 100);
                    orig_write_entity16(0, EO_Y, 80);
                    orig_write_entity16(1, EO_SPECIES, (uint16_t)species);
                    orig_write_entity16(1, EO_DIR, (uint16_t)dir);
                    orig_write_entity16(1, EO_CELL, 14);
                    orig_write_entity16(1, EO_X,
                                        (uint16_t)(100 + layouts[li].dx));
                    orig_write_entity16(1, EO_Y,
                                        (uint16_t)(80 + layouts[li].dy));

                    sync_seed(seeds[si]);
                    uint16_t arg = 1;
                    if (orig_vm_call(g_vm, ORIG_CODE_SEG,
                                     code_ip(FN_AI_8099), &arg, 1,
                                     NULL, NULL) != 0) {
                        g_failures++;
                        return;
                    }
                    troggle_ai_8099(1);

                    int orig_dir = (int16_t)orig_read_entity16(1, EO_DIR);
                    check_i32("troggle dir_mode", g_game.entities[1].dir_mode,
                              orig_dir);
                    check_rng_state();
                }
            }
        }
    }
}

/* ------------------------------------------------------------------ */
/* Next-cell selection/movement start: 0x904d vs troggle_next_move     */
/* ------------------------------------------------------------------ */

static void test_troggle_next_move(void)
{
    static const uint16_t seeds[] = { 1, 0x1234, 0xbeef, 0x5a5a };
    g_case = "troggle_next_move";
    for (int species = 1; species <= 5; species++) {
        /* Laborus (species 2) always regenerates its cell via gen_cell, which
           depends on full configuration/target generation state not exercised
           by this focused movement test. */
        if (species == 2) continue;
        for (int dir = 0; dir < 4; dir++) {
            for (int cell = 0; cell < NCELLS; cell += 5) {
                for (size_t si = 0; si < sizeof(seeds) / sizeof(seeds[0]); si++) {
                    int r = cell / 6, c = cell % 6;
                    memset(&g_game, 0, sizeof(g_game));
                    memset(g_jobs, 0, sizeof(g_jobs));
                    g_game.diff_index = 5;
                    g_game.entities[0].active = 1;
                    g_game.entities[0].cell = 0;
                    g_game.entities[1].active = 1;
                    g_game.entities[1].species = species;
                    g_game.entities[1].dir_mode = dir;
                    g_game.entities[1].cell = cell;
                    g_game.entities[1].target_cell = -1;
                    g_game.entities[1].frame = 1;
                    g_game.entities[1].anim_counter = 0;
                    g_game.entities[1].x = c * 48 + 20;
                    g_game.entities[1].y = r * 30 + 26;
                    g_game.entities[1].tx = g_game.entities[1].x;
                    g_game.entities[1].ty = g_game.entities[1].y;
                    troggle_set_count(1);
                    troggle_reset_saved_cells();
                    for (int i = 0; i < NCELLS; i++) {
                        g_game.cell_value[i] = 1;
                        g_game.cell_flags[i] = 0;
                        g_game.safe_zone[i] = 0;
                    }
                    /* One or two protected neighbors exercise the AI's
                       random left/right turn loop. */
                    int ahead_c = c + (dir == 1 ? 1 : (dir == 3 ? -1 : 0));
                    int ahead_r = r + (dir == 0 ? -1 : (dir == 2 ? 1 : 0));
                    if (ahead_c >= 0 && ahead_c < 6 && ahead_r >= 0 && ahead_r < 5)
                        g_game.safe_zone[ahead_r * 6 + ahead_c] = 1;
                    int side_c = c + (dir == 0 ? 1 : (dir == 2 ? -1 : 0));
                    int side_r = r + (dir == 1 ? 1 : (dir == 3 ? -1 : 0));
                    if ((si & 1) && side_c >= 0 && side_c < 6 &&
                        side_r >= 0 && side_r < 5)
                        g_game.safe_zone[side_r * 6 + side_c] = 1;

                    /* Mirror the board/job inputs into original DGROUP. */
                    uint8_t zero30[30];
                    memset(zero30, 0, sizeof(zero30));
                    orig_vm_ds_write(g_vm, DS_CELL_FLAGS, zero30, 30);
                    orig_vm_ds_write(g_vm, DS_SAFE_ZONE, zero30, 30);
                    for (int i = 0; i < NCELLS; i++) {
                        orig_vm_ds_write16(g_vm, DS_CELL_VALUES + i * 2, 1);
                        if (g_game.safe_zone[i])
                            orig_vm_ds_write8(g_vm, DS_SAFE_ZONE + i, 1);
                    }
                    orig_vm_ds_write16(g_vm, DS_TROGGLE_COUNT, 1);
                    orig_vm_ds_write16(g_vm, DS_DIFF_INDEX, 5);
                    orig_vm_ds_write16(g_vm, DS_SAVED_CELL, 0);
                    orig_clear_entity(0);
                    orig_write_entity16(0, EO_CELL, 0);
                    copy_c_entity_to_orig(1);

                    sync_seed(seeds[si]);
                    uint16_t arg = 1;
                    if (orig_vm_call(g_vm, ORIG_CODE_SEG,
                                     code_ip(FN_NEXT_MOVE_904d), &arg, 1,
                                     NULL, NULL) != 0) {
                        g_failures++;
                        return;
                    }
                    troggle_next_move_904d(1);

                    Entity *e = &g_game.entities[1];
                    check_i32("dir_mode", e->dir_mode,
                              orig_read_entity16(1, EO_DIR));
                    check_i32("target_cell", e->target_cell,
                              (int16_t)orig_read_entity16(1, EO_TARGET));
                    check_i32("frame", e->frame,
                              (int16_t)orig_read_entity16(1, EO_FRAME));
                    check_i32("anim_counter", e->anim_counter,
                              (int16_t)orig_read_entity16(1, EO_ANIM));
                    check_i32("tx", e->tx,
                              (int16_t)orig_read_entity16(1, EO_TX));
                    check_i32("ty", e->ty,
                              (int16_t)orig_read_entity16(1, EO_TY));
                    check_i32("cell", e->cell,
                              (int16_t)orig_read_entity16(1, EO_CELL));

                    uint8_t orig_flags[30];
                    orig_vm_ds_read(g_vm, DS_CELL_FLAGS, orig_flags, 30);
                    for (int i = 0; i < NCELLS; i++) {
                        check_u32("cell_flag", g_game.cell_flags[i],
                                  orig_flags[i]);
                        int16_t ov = (int16_t)orig_vm_ds16(g_vm,
                                        DS_CELL_VALUES + i * 2);
                        check_i32("cell_value", g_game.cell_value[i], ov);
                    }
                    check_rng_state();
                }
            }
        }
    }
}

/* ------------------------------------------------------------------ */
/* Troggle spawn edge/entry selection: 0x8416 vs spawn_init            */
/* ------------------------------------------------------------------ */

static void test_troggle_spawn(void)
{
    static const uint16_t seeds[] = { 1, 2, 3, 0x1234, 0xbeef, 0x5a5a, 0x8000,
                                      0xffff };
    g_case = "troggle_spawn";
    for (int species = 1; species <= 5; species++) {
        for (size_t si = 0; si < sizeof(seeds) / sizeof(seeds[0]); si++) {
            memset(&g_game, 0, sizeof(g_game));
            jobs_reset();
            g_game.entities[1].species = species;
            g_game.entities[1].active = 1;
            orig_clear_entity(1);
            orig_write_entity16(1, EO_SPECIES, (uint16_t)species);
            orig_write_entity16(1, EO_CELL, 0xffff);
            orig_write_entity16(1, EO_TARGET, 0xffff);
            orig_write_entity16(1, EO_FRAME, 0xffff);

            sync_seed(seeds[si]);
            uint16_t arg = 1;
            if (orig_vm_call(g_vm, ORIG_CODE_SEG, code_ip(FN_SPAWN_8416),
                             &arg, 1, NULL, NULL) != 0) {
                g_failures++;
                return;
            }
            troggle_spawn_init_8416(1);

            Entity *e = &g_game.entities[1];
            check_i32("species", e->species,
                      orig_read_entity16(1, EO_SPECIES));
            check_i32("dir_mode", e->dir_mode,
                      orig_read_entity16(1, EO_DIR));
            check_i32("cell", e->cell, (int16_t)orig_read_entity16(1, EO_CELL));
            check_i32("target_cell", e->target_cell,
                      (int16_t)orig_read_entity16(1, EO_TARGET));
            check_i32("frame", e->frame,
                      (int16_t)orig_read_entity16(1, EO_FRAME));
            check_i32("anim_counter", e->anim_counter,
                      (int16_t)orig_read_entity16(1, EO_ANIM));
            check_i32("x", e->x, (int16_t)orig_read_entity16(1, EO_X));
            check_i32("y", e->y, (int16_t)orig_read_entity16(1, EO_Y));
            check_i32("tx", e->tx, (int16_t)orig_read_entity16(1, EO_TX));
            check_i32("ty", e->ty, (int16_t)orig_read_entity16(1, EO_TY));
            check_rng_state();
        }
    }
}

/* ------------------------------------------------------------------ */
/* Entity pixel movement/arrival: 0x871a vs move_entity_871a           */
/* ------------------------------------------------------------------ */

static void test_move_entity(void)
{
    static const int points[][4] = {
        /* y, x, ty, tx for dir=0/2; similarly reused for horizontal */
        { 80, 100, 70, 100 },
        { 80, 100, 60, 100 },
        { 80, 100, 80, 100 },
        { 80, 100, 90, 100 },
        { 80, 100, 95, 100 },
        { 80, 100, 100, 100 }
    };
    g_case = "move_entity";
    for (int dir = 0; dir < 4; dir++) {
        for (size_t pi = 0; pi < sizeof(points) / sizeof(points[0]); pi++) {
            for (int anim = 0; anim < 4; anim++) {
                memset(&g_game, 0, sizeof(g_game));
                g_speed_x = 12;
                g_speed_y = 10;
                orig_vm_ds_write16(g_vm, DS_SPEED_X, 12);
                orig_vm_ds_write16(g_vm, DS_SPEED_Y, 10);
                Entity *e = &g_game.entities[1];
                e->active = 1;
                e->species = 1;
                e->dir_mode = dir;
                e->cell = 8;
                e->target_cell = 9;
                e->frame = 3;
                e->anim_counter = anim;
                e->y = points[pi][0];
                e->x = points[pi][1];
                e->ty = points[pi][2];
                e->tx = points[pi][3];
                for (int i = 0; i < NCELLS; i++) {
                    g_game.cell_flags[i] = (uint8_t)((i == 8 || i == 9) ? 0x40 : 0);
                }
                orig_clear_entity(1);
                copy_c_entity_to_orig(1);
                uint8_t orig_flags[30];
                /* Mirror C's initial cell flags into original memory. */
                for (int i = 0; i < NCELLS; i++)
                    orig_flags[i] = g_game.cell_flags[i];
                orig_vm_ds_write(g_vm, DS_CELL_FLAGS, orig_flags, 30);

                uint16_t arg = 1;
                uint16_t ax = 0;
                if (orig_vm_call(g_vm, ORIG_CODE_SEG,
                                 code_ip(FN_MOVE_ENTITY_871a), &arg, 1,
                                 &ax, NULL) != 0) {
                    g_failures++;
                    return;
                }
                int c_arrived = move_entity_871a(1);
                check_i32("arrived", c_arrived, ax & 0xff);
                check_i32("cell", e->cell,
                          (int16_t)orig_read_entity16(1, EO_CELL));
                check_i32("target_cell", e->target_cell,
                          (int16_t)orig_read_entity16(1, EO_TARGET));
                check_i32("frame", e->frame,
                          (int16_t)orig_read_entity16(1, EO_FRAME));
                check_i32("anim_counter", e->anim_counter,
                          orig_read_entity16(1, EO_ANIM));
                check_i32("x", e->x, (int16_t)orig_read_entity16(1, EO_X));
                check_i32("y", e->y, (int16_t)orig_read_entity16(1, EO_Y));
                orig_vm_ds_read(g_vm, DS_CELL_FLAGS, orig_flags, 30);
                for (int i = 0; i < NCELLS; i++)
                    check_u32("cell_flag", g_game.cell_flags[i], orig_flags[i]);
            }
        }
    }
}

/* ------------------------------------------------------------------ */
/* Overlap geometry: 0x8277 vs overlap_troggle_cell_8277               */
/* ------------------------------------------------------------------ */

static void test_overlap(void)
{
    static const int deltas[] = { -2, 0, 1, 14, 15, 16, 23, 24, 25, 40 };
    g_case = "overlap";
    for (int arg = 0; arg <= 6; arg++) {
        for (int dir = 0; dir < 4; dir++) {
            for (size_t di = 0; di < sizeof(deltas) / sizeof(deltas[0]); di++) {
                for (int which = 0; which < 3; which++) {
                    int d = deltas[di];
                    int cell = (which == 2) ? 5 : 14;
                    memset(&g_game, 0, sizeof(g_game));
                    jobs_reset();
                    job_add(1, 1, arg, 0, 0, 0, 0);
                    Entity *e = &g_game.entities[1];
                    e->active = 1;
                    e->species = 1;
                    e->dir_mode = dir;
                    e->cell = 14;
                    e->target_cell = 15;
                    e->x = 100;
                    e->y = 80;
                    e->tx = 100;
                    e->ty = 80;
                    if (which == 0) {
                        /* Offset the field that each direction tests. */
                        if (dir == 0) { e->y = 80 + d; e->ty = 80; }
                        else if (dir == 1) { e->tx = 100 + d; e->x = 100; }
                        else if (dir == 2) { e->ty = 80 + d; e->y = 80; }
                        else { e->x = 100 + d; e->tx = 100; }
                    } else if (which == 1) {
                        cell = 15;
                        if (dir == 0) { e->y = 80 + d; e->ty = 80; }
                        else if (dir == 1) { e->tx = 100 + d; e->x = 100; }
                        else if (dir == 2) { e->ty = 80 + d; e->y = 80; }
                        else { e->x = 100 + d; e->tx = 100; }
                        /* 0x8277 also inspects muncher current/target cells. */
                        g_game.entities[0].cell = 14;
                        g_game.entities[0].target_cell = 14;
                    }
                    orig_clear_entity(1);
                    copy_c_entity_to_orig(1);
                    orig_write_entity16(0, EO_CELL,
                                        (uint16_t)g_game.entities[0].cell);
                    orig_write_entity16(0, EO_TARGET,
                                        (uint16_t)g_game.entities[0].target_cell);

                    orig_vm_ds_write16(g_vm, DS_TEST_JOB_ARG,
                                       (uint16_t)arg);
                    uint16_t args[2] = { (uint16_t)cell, 1 };
                    uint16_t ax = 0;
                    if (orig_vm_call(g_vm, ORIG_CODE_SEG,
                                     code_ip(FN_OVERLAP_8277), args, 2,
                                     &ax, NULL) != 0) {
                        g_failures++;
                        return;
                    }
                    int got = overlap_troggle_cell_8277(cell, 1);
                    check_i32("overlap result", got, ax & 0xff);
                }
            }
        }
    }
}

/* ------------------------------------------------------------------ */
/* Safe-zone cell selection: 0x895e vs choose_safe_zone_cell_895e      */
/* ------------------------------------------------------------------ */

static void test_safe_zone_cell(void)
{
    static const uint16_t seeds[] = { 1, 2, 0x1234, 0xbeef, 0x5a5a };
    g_case = "safe_zone_cell";
    for (size_t si = 0; si < sizeof(seeds) / sizeof(seeds[0]); si++) {
        for (int mask = 0; mask < 4; mask++) {
            memset(&g_game, 0, sizeof(g_game));
            memset(g_game.safe_zone, 0, sizeof(g_game.safe_zone));
            uint8_t orig_safe[30];
            memset(orig_safe, 0, sizeof(orig_safe));
            if (mask & 1) {
                /* Protect the most likely first draw to force retries. */
                g_game.safe_zone[8] = 1;
                g_game.safe_zone[9] = 1;
                g_game.safe_zone[14] = 1;
                g_game.safe_zone[15] = 1;
                orig_safe[8] = orig_safe[9] = orig_safe[14] = orig_safe[15] = 1;
            }
            if (mask & 2) {
                g_game.safe_zone[20] = 3;
                g_game.safe_zone[21] = 2;
                orig_safe[20] = 3;
                orig_safe[21] = 2;
            }
            orig_vm_ds_write(g_vm, DS_SAFE_ZONE, orig_safe, sizeof(orig_safe));

            sync_seed(seeds[si]);
            uint16_t ax = 0;
            if (orig_vm_call(g_vm, ORIG_CODE_SEG, code_ip(FN_SAFE_CELL_895e),
                             NULL, 0, &ax, NULL) != 0) {
                g_failures++;
                return;
            }
            int got = choose_safe_zone_cell_895e();
            check_i32("safe zone cell", got, (int16_t)ax);
            check_rng_state();
        }
    }
}

int main(int argc, char **argv)
{
    const char *exe = (argc > 1) ? argv[1] : NM_ORIGINAL_EXE;
    g_vm = orig_vm_open(exe);
    if (!g_vm) {
        fprintf(stderr, "Unable to load original executable: %s\n", exe);
        return 2;
    }
    setup_orig_stubs();

    test_rng_helper();
    test_troggle_ai();
    test_troggle_next_move();
    test_troggle_spawn();
    test_move_entity();
    test_overlap();
    test_safe_zone_cell();

    orig_vm_close(g_vm);
    if (g_failures) {
        fprintf(stderr, "%d/%d checks failed\n", g_failures, g_checks);
        return 1;
    }
    printf("gameplay tests ok: %d checks matched original binary\n", g_checks);
    return 0;
}
