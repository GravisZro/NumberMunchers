#include "port.h"
#include "sound.h"
#include "scene.h"
#include "mathfuncs.h"
#include "game_internal.h"
#include "troggle.h"
#include "event.h"
#include "scheduler.h"
#include "job.h"
#include "draw.h"
#include <string.h>
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <time.h>

Game g_game;

#define ORIGINAL_TICKS_PER_SECOND (1193182.0 / (1365.0 * 30.0))

/* ---------- entities / original job engine ---------- */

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
static int g_msg_species;
static int g_msg_excl;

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

static SceneScript g_scene;
static int g_scene_active;
static int g_scene_index;
static int g_scene_image;
static double g_scene_accum;
static int g_scene_phase;
static int g_scene_pending_idx;
static int g_scene_timer;
static int g_cartoon_order[5] = {0,1,2,3,4};
static int g_cartoon_order_index;

static int cell_x(int c) { return nm_cell_bounds[c][1]; }
static int cell_y(int c) { return nm_cell_bounds[c][0]; }
static int cell_row(int c) { return c / 6; }
static int cell_col(int c) { return c % 6; }
static int dir_dr(int d) { return d == 0 ? -1 : (d == 2 ? 1 : 0); }
static int dir_dc(int d) { return d == 1 ? 1 : (d == 3 ? -1 : 0); }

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

void game_set_hide_level(int v) { g_hide_level = v; }
void game_set_icon_state(int v) { g_icon_state = v; }
void game_set_eaten_modal(int species, int excl) {
    g_msg_modal = 1;
    g_msg_kind = 1;
    g_msg_species = species;
    g_msg_excl = excl;
    draw_reset_modal_cache();
}

void game_get_render_state(GameRenderState *state) {
    if (!state) return;
    state->icon_state = g_icon_state;
    state->hide_level = g_hide_level;
    state->msg_modal = g_msg_modal;
    state->quit_sel = g_quit_sel;
    state->msg_kind = g_msg_kind;
    state->msg_value = g_msg_value;
    state->msg_result = g_msg_result;
    state->msg_expr_a = g_msg_expr_a;
    state->msg_expr_b = g_msg_expr_b;
    state->msg_expr_op = g_msg_expr_op;
    state->msg_species = g_msg_species;
    state->msg_excl = g_msg_excl;
    state->attract_active = g_attract_active;
    state->attract_phase = g_attract_phase;
    state->attract_wipe_frame = g_attract_wipe_frame;
    state->scene_active = g_scene_active;
    state->scene_phase = g_scene_phase;
    state->scene_image = g_scene_image;
    state->speed_x = g_speed_x;
    state->speed_y = g_speed_y;
}

/* 0xa15d: mark cell dirty */
void mark_cell_a15d(int cell) {
    if (cell < 0 || cell >= NCELLS) return;
    if (!(g_game.cell_flags[cell] & 0x80))
        g_game.cell_flags[cell] |= 0x20;
    set_event(3, 1);
}

/* 0x7f5b exact entity animation tick */
void anim_tick_7f5b(int idx) {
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
int move_entity_871a(int idx) {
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

/* 0xa183: return 1 if any positive cell remains; schedule level clear if none */
int board_clear_check_a183(void) {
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
    for (int i = 1; i <= troggle_get_count(); i++) {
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
void kill_muncher(int wrong) {
    (void)wrong;
    Entity *m = &g_game.entities[0];
    int dead_cell = m->cell;
    m->cell = -1;
    m->target_cell = -1;
    m->moving = 0;
    set_job_extra(4, dead_cell);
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
        set_job_extra(4, cell);
    }
    for (int i = 1; i <= troggle_get_count(); i++) {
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
        draw_reset_modal_cache();
        g_game.message_timer = 0;
        g_game.message[0] = 0;
        set_icon_state_9a3e(3);
    }
}

/* 0x944d: muncher controller job handler (job 4, handler 2) */
void muncher_handler_944d(void) {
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
void safe_zone_handler_9937(int idx) {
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
    for (int i = 1; i <= troggle_get_count(); i++) {
        if (!overlap_troggle_cell_8277(cell, i)) continue;
        species_cell_effect_81de(i);
        if (!board_clear_check_a183()) return;
        troggle_leave_92dd(i);
        sound_event(11); /* 0x99fc: safe-zone displacement */
    }
    sound_event(4); /* 0x9a2f: Time Out square activates */
}

/* 0x85c1: attract demo action chooser (job 7, selector 5). */
void attract_controller_85c1(void) {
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
    troggle_reset_saved_cells();
    events_reset();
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
    troggle_set_count(nt);
    g_game.entity_count = nt + 1;
    for (int i = 0; i < 3; i++)
        troggle_set_order(i, (i < nt) ? i + 1 : 0);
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
        for (int i = 1; i <= troggle_get_count(); i++) {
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
        /* Original scene VM advances every 3 public PIT ticks (~9.7125 Hz),
           i.e. 6.1776 ticks of the 60 Hz port clock. */
        g_scene_accum += ticks;
        const double step = 60.0 * 3.0 / ORIGINAL_TICKS_PER_SECOND;
        while (g_scene_accum >= step && g_scene_active) {
            g_scene_accum -= step;
            scene_tick(&g_scene);
            if (g_scene.valid) scene_apply_paint_events(&g_scene, g_scene_image);
            for (int i = 0; i < g_scene.callback_count; i++) {
                uint16_t ev = g_scene.callbacks[i];
                if (ev <= 0xff)
                    sound_event((int)ev); /* DS:138a adds +3 to active bank */
            }
            if (g_scene.finished || !g_scene.valid) {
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
