#include "port.h"
#include "sound.h"
#include "scene.h"
#include "mathfuncs.h"
#include "game.h"
#include "troggle.h"
#include "event.h"
#include "scheduler.h"
#include "job.h"
#include "draw.h"
#include "attract.h"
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
/* Original 0x11e69 unpause clears the left banner strip, erasing a live
   Troggle warning without redrawing it until the warning state changes. */
static int g_trog_banner_cleared;
static int g_level_clear_pending;
static int g_level_clear_stage;
static int g_level_clear_wait_ticks;
static int g_game_entry_wipe;       /* 1=cyan steady, 2=dark-blue centre-out */
static int g_game_entry_wipe_fresh;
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
static int g_scene_end_wait;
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
static void muncher_idle_9aa1(void);

/* Original pixel speeds 0x5ab4/0x5ab6: 12/10 px per movement update. */
static int g_speed_x = 12;
static int g_speed_y = 10;
static int g_speed_detected;
/* Original redraw/input bookkeeping side effects (DS:61bc, DS:17fe). */
static int g_muncher_redraw_61bc;
static int g_input_ready_17fe = 1;
void game_set_muncher_redraw(int v) { g_muncher_redraw_61bc = v; }
int  game_muncher_redraw(void) { return g_muncher_redraw_61bc; }
void game_set_input_ready(int v) { g_input_ready_17fe = v; }
int  game_input_ready(void) { return g_input_ready_17fe; }
/* Fractional accumulator that advances gameplay scheduler jobs at the
   original public PIT tick rate (~29.1375 Hz) while game_update runs at the
   port's fixed 60 Hz frame clock. */
static double g_orig_tick_accum;

/* 0xc9ad CPU speed detection: count a tight loop over three public PIT ticks.
   Fast machines (>= 200 iterations) get 8/6 px movement speeds; slower
   machines below the 200-iteration threshold get 12/10. */
static void detect_cpu_speed(void) {
    if (g_speed_detected) return;
    g_speed_detected = 1;
    volatile unsigned long spins = 0;
    clock_t start = clock();
    const double dur = 3.0 / ORIGINAL_TICKS_PER_SECOND;
    while ((double)(clock() - start) / (double)CLOCKS_PER_SEC < dur)
        spins++;
    if (spins < 200) { g_speed_x = 12; g_speed_y = 10; }
    else { g_speed_x = 8; g_speed_y = 6; }
}

void game_set_hide_level(int v) {
    g_hide_level = v;
    if (v) g_trog_banner_cleared = 0;
}
void game_set_icon_state(int v) { g_icon_state = v; }
void game_set_eaten_modal(int species, int excl) {
    g_msg_modal = 1;
    g_msg_kind = 1;
    g_msg_species = species;
    g_msg_excl = excl;
    draw_reset_modal_cache();
}

void game_reset_attract_flags(void) {
    g_msg_modal = 0;
    g_msg_kind = 0;
    g_level_clear_pending = 0;
    g_hide_level = 0;
    g_icon_state = 2;
}
int game_msg_modal_active(void) { return g_msg_modal; }
int game_msg_modal_kind(void) { return g_msg_kind; }
void game_clear_modal_feedback(void) {
    g_msg_modal = 0;
    g_msg_kind = 0;
    g_msg_value = 0;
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
    state->attract_active = game_attract_active();
    state->attract_phase = game_attract_phase();
    state->attract_wipe_frame = game_attract_wipe_frame();
    state->scene_active = g_scene_active;
    state->scene_phase = g_scene_phase;
    state->scene_image = g_scene_image;
    state->speed_x = g_speed_x;
    state->speed_y = g_speed_y;
    state->entry_wipe_stage = g_game_entry_wipe;
    state->trog_banner_cleared = g_trog_banner_cleared;
}

/* 0xa15d: mark cell dirty */
void mark_cell_a15d(int cell) {
    if (cell == -1) {
        /* Original 0xa15d computes DS:0x5a3c + cell without bounds checks.
           For cell -1 this addresses DS:0x5a3b (high byte of cell 29 value). */
        int v = g_game.cell_value[NCELLS - 1];
        if (!(v & 0x8000)) {
            uint16_t u = (uint16_t)v;
            u |= 0x2000;
            g_game.cell_value[NCELLS - 1] = (int)(int16_t)u;
        }
        set_event(3, 1);
        return;
    }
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
    if (e->cell >= 0) {
        g_game.cell_flags[e->cell] &= ~0x40;
    } else {
        /* Original 0x871a clears bit 0x40 at [entity_cell + 0x5a3c] without
           checking cell == -1.  For cell -1 this addresses DS:0x5a3b, the
           high byte of cell_value[29], reproduced here for 1:1 state. */
        uint16_t v = (uint16_t)g_game.cell_value[NCELLS - 1];
        v &= 0xbfff;
        g_game.cell_value[NCELLS - 1] = (int)(int16_t)v;
    }
    e->cell = e->target_cell;
    e->target_cell = -1;
    return 1;
}

/* 0xa183: return 1 if any positive cell remains; schedule level clear if none */
int board_clear_check_a183(void) {
    for (int i = 0; i < NCELLS; i++)
        if (g_game.cell_value[i] > 0) return 1;
    if (game_attract_active()) {
        /* Demo completeLevel calls beginAttractHallTransition directly: no
           stream 15 and no user level increment. */
        attract_board_complete();
        return 0;
    }
    if (!g_level_clear_pending) {
        g_level_clear_pending = 1;
        g_level_clear_stage = 0;
        g_level_clear_wait_ticks = 0;
        g_game.level_clear_timer = 2;
        sound_event(15); /* 0xa1c4: ordinary board completion cue */
    }
    return 0;
}

/* 0x7fd4: choose movement direction toward a target cell.  Ties prefer the
   vertical axis (original strict '>' comparison for horizontal), and when the
   target is exactly one step away the queued negative (mouse cell) key is
   consumed via pPopKey. */
static int muncher_dir_to_cell_7fd4(int target_cell)
{
    Entity *m = &g_game.entities[0];
    int mcell = m->cell;
    int col_delta = (target_cell % 6) - (mcell % 6);
    int row_delta = (target_cell / 6) - (mcell / 6);
    int dir;
    int row_abs = row_delta;
    if (row_delta >= 0) {
        dir = 2;
    } else {
        dir = 0;
        row_abs = -row_delta;
    }
    if (col_delta >= 0) {
        if (col_delta > row_abs) dir = 1;
    } else {
        if (-col_delta > row_abs) dir = 3;
    }
    int adjacent = target_cell;
    switch (dir) {
    case 0: adjacent += 6; break;
    case 1: adjacent -= 1; break;
    case 2: adjacent -= 6; break;
    default: adjacent += 1; break;
    }
    if (adjacent == mcell) input_pop(); /* 0x808b pPopKey */
    return dir;
}

/* 0x94e6: muncher movement update + post-arrival input check */
static void muncher_move_update_94e6(void) {
    int arrived = move_entity_871a(0);
    if (!arrived) return;
    int key = input_peek();
    if (key == 0 || key == ' ') {
        /* 0x9aa1: return to idle frame 15 waiting for input */
        muncher_idle_9aa1();
        return;
    }
    int blocked = 0;
    int mcell = g_game.entities[0].cell;
    for (int i = 1; i <= troggle_get_count(); i++) {
        Entity *t = &g_game.entities[i];
        if (!t->active) continue;
        /* 0x953e..0x9557: only test troggles whose target is unset or equal
           to the muncher's current cell. */
        if (t->target_cell != -1 && t->target_cell != mcell) continue;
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
                int dir = muncher_dir_to_cell_7fd4(cell);
                muncher_move_8bba(dir);
            } else {
                muncher_idle_9aa1();
            }
        } else if (key > 0) {
            key = input_pop();
            int dir = 3; /* original 0x9220 defaults unknown keys to left */
            switch (key) {
            case 'I': case 'i': case 'A': case 'a': dir = 0; break;
            case 'K': case 'k': dir = 1; break;
            case 'M': case 'm': case 'Z': case 'z': dir = 2; break;
            case 'J': case 'j': dir = 3; break;
            default: dir = 3; break;
            }
            muncher_move_8bba(dir);
            game_set_input_ready(1); /* 0x95d8 */
        }
    }
}

/* 0x947f: muncher idle/input handler */
static void muncher_input_947f(void) {
    if (!input_has_key()) return;
    int key = input_peek();
    if (key <= 0) {
        /* Negative cell key from mouse click (0 is also cell 0 because the
           original pPushKey stores -0 = 0 as a queued byte). */
        int cell = -key;
        if (cell != g_game.entities[0].cell) {
            int dir = muncher_dir_to_cell_7fd4(cell);
            muncher_move_8bba(dir);
            return;
        }
        /* Target cell is the current cell: original falls into 0x94ae,
           pops the key, and treats it as a munch action. */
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
    event_arm_pending();
    Entity *m = &g_game.entities[0];
    m->frame = 15;
    game_set_muncher_redraw(1); /* 0x9ada */
    mark_cell_a15d(m->cell);
    game_set_input_ready(1);    /* 0x9ae9 */
}

/* 0x8bba: begin muncher move */
static void muncher_move_8bba(int dir) {
    Entity *m = &g_game.entities[0];
    int cell = m->cell;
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
    game_set_input_ready(0); /* 0x8cb9 */
}

/* 0x9b16/0x9a3e: HUD icon state + redraw event */
static void set_icon_state_9a3e(int state) {
    if (g_icon_state != state) set_event(6, 1);
    g_icon_state = state;
    if (state != 2) {
        Job *j = job_find(6);
        if (j) {
            j->count = 60;
        } else {
            job_add(6, 4, 0, 2, 60, 60, 0);
        }
    }
}
void game_icon_update_9a3e(int state) { set_icon_state_9a3e(state); }

/* Original 0x88b2 game-over/attract completion entry.  The demo path is
   handled by attract_update in C; normal game over proceeds to UI. */
void game_game_over_88b2(void) {
    g_game.game_over = 1;
    /* Demo mode schedules action 3 through the action dispatcher; the C
       attract controller follows its own 150/15-tick transition timer. */
    if (!game_attract_active()) g_game.game_over_timer = 90;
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
        /* 0x7edf jumps to the game-over action without clamping the score;
           the 1,000,000 clamp occurs later when entering name entry. */
        game_game_over_88b2();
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

/* 0x9262: muncher lost a life (wrong answer or troggle) */
void kill_muncher(int wrong) {
    (void)wrong;
    Entity *m = &g_game.entities[0];
    int dead_cell = m->cell;
    m->cell = -1;
    m->target_cell = -1;
    m->moving = 0;
    set_job_extra(4, dead_cell);
    mark_cell_a15d(dead_cell); /* 0x928b always marks, even for cell -1 */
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
    }
}

/* 0x95e3: respawn muncher at saved spawn cell if no troggle occupies it */
static void muncher_spawn_95e3(void) {
    if (!board_clear_check_a183()) return;
    Entity *m = &g_game.entities[0];
    int cell = current_job_extra(4);
    for (int i = 1; i <= troggle_get_count(); i++) {
        Entity *t = &g_game.entities[i];
        if (t->cell == cell || t->target_cell == cell) return; /* retry next tick */
    }
    /* 0x968b..0x9697: only frame, cell and redraw flag are set; original
       leaves the muncher's current pixel coordinates/target untouched. */
    m->frame = 15;
    m->cell = cell;
    game_set_muncher_redraw(1);
    mark_cell_a15d(cell);
    input_clear();
    Job *mj = job_find(4);
    if (mj) {
        mj->arg = 4;
        mj->event_mask = 1;
        mj->reload = 1;
        mj->count = 1;
    }
    event_arm_pending(); /* pSetJob mask=1 arms 0x2bf2 */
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
        /* 0x93f2 calls 0xa183 unconditionally. */
        board_clear_check_a183();
    } else if (val < 0) {
        int dead_cell = g_game.munch_cell;
        /* Original modal 0x1056:0x22 derives the displayed value from the
           munched cell value: -value for numeric modes, -(value+1) for
           equality/inequality expressions (whose negative value encodes the
           result as -result-1). */
        int shown = (g_game.mode >= 3) ? (-val - 1) : -val;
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
        /* 0x9422..0x942e: normal game over on lives < 0; demo also queues
           the terminal action for any wrong/eaten munch. */
        if (g_game.lives < 0 || game_attract_active())
            game_game_over_88b2();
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
int orig_ticks_to_60hz(int t) {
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
        /* Active marker expires: original 0x994d leaves the previous cell
           number in the job extra and switches the job arg to 2. */
        int cell = j->extra;
        if (cell >= 0 && cell < NCELLS) {
            g_game.safe_zone[cell] = 3; /* one-frame fade marker */
            mark_cell_a15d(cell);
        }
        j->arg = 2;
        sound_event(5);
        return;
    }
    int cell = choose_safe_zone_cell_895e();
    g_game.safe_zone[cell] = 1;
    mark_cell_a15d(cell);
    j->extra = cell;
    j->arg = 1;
    for (int i = 1; i <= troggle_get_count(); i++) {
        if (!overlap_troggle_cell_8277(cell, i)) continue;
        species_cell_effect_81de(i);
        if (!board_clear_check_a183()) return;
        troggle_leave_92dd(i);
        sound_event(11); /* 0x99fc: safe-zone displacement */
    }
    if (g_game.entities[0].cell == cell) {
        Job *mj = job_find(4);
        if (mj && mj->arg == 6)
            muncher_idle_9aa1(); /* 0x9a0f */
    }
    sound_event(4); /* 0x9a2f: Time Out square activates */
}

/* Initialize a level's entities and jobs */
static void start_level_jobs(int start_cell) {
    jobs_reset();
    /* 0x8b14 sets DS:17fe = 1; DS:64e saved troggle cells are neither
       cleared here nor anywhere else in the original. */
    game_set_input_ready(1);
    events_reset();
    g_icon_state = 2;
    g_hide_level = 0;
    g_trog_banner_cleared = 0;
    g_level_clear_pending = 0;
    g_msg_modal = 0;
    detect_cpu_speed();

    /* Physical job order: safe zones (IDs 12+), player ID 4, Troggles 1..N,
       fixed controllers, then demo ID 7. */
    int safe_template_extra = 0;
    for (int i = 0; i < g_pending_safe_count; i++) {
        int active = g_pending_safe_active[i];
        int cell = g_pending_safe_cell[i];
        if (active && cell >= 0 && cell < NCELLS) {
            g_game.safe_zone[cell] = 1;
            safe_template_extra = cell;
        }
        job_add(12 + i, 6, active ? 1 : 2, 2,
                g_pending_safe_period[i], g_pending_safe_period[i],
                safe_template_extra);
    }

    Entity *m = &g_game.entities[0];
    int old_dir = m->dir_mode, old_frame = m->frame;
    int old_anim = m->anim_counter;
    memset(m, 0, sizeof(*m));
    m->active = 1;
    m->species = 0;
    /* Original 0x8b14 leaves dir/frame/anim untouched across board setup. */
    m->dir_mode = old_dir;
    m->frame = old_frame;
    m->anim_counter = old_anim;
    m->cell = -1;
    m->target_cell = -1;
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
        troggle_set_order(i, i + 1);
    /* Original 0x8eef first selects species for all Troggles (0x8f1e loop),
       then draws the spawn/speed timers and installs their jobs in a second
       loop (0x8fb2). */
    for (int i = 1; i <= nt; i++) {
        Entity *t = &g_game.entities[i];
        memset(t, 0, sizeof(*t));
        t->active = 1;
        t->cell = -1;
        t->target_cell = -1;
        t->frame = -1;
        t->dir_mode = 0;
        int weights[5];
        for (int k = 0; k < 5; k++)
            weights[k] = nm_species_weights[d][k];
        int r = nm_rand(0, 100), acc = 0, sp = 1;
        for (int k = 0; k < 5; k++) {
            acc += weights[k];
            /* 0x8f53..0x8f59: subtract weight, continue only while > 0. */
            if (r <= acc) { sp = k + 1; break; }
        }
        if (sp < 1 || sp > 5) sp = 1;
        t->species = sp;
    }
    for (int i = nt + 1; i <= MAX_TROGGLES; i++)
        memset(&g_game.entities[i], 0, sizeof(Entity));
    for (int i = 1; i <= nt; i++) {
        int speed = nm_troggle_speed[d] + nm_rand(0, 90);
        job_add(i, 1, 1, 2, speed, speed, 0);
    }

    /* 0x9856: demo setup adds the 20-byte job at DS:0730 (id 7, selector 5),
       mask 2, initial 30 public PIT ticks. */
    if (game_attract_active()) {
        job_add(7, 5, 0, 2, 30, 30, 0);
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

void next_level(void) {
    g_level_clear_pending = 0;
    g_level_clear_stage = 0;
    g_level_clear_wait_ticks = 0;
    g_game.level++;
    if (g_game.diff_index < 11) g_game.diff_index++;
    advance_targets();
    int is_demo = game_attract_active();
    if (g_game.selected_mode == 5 || is_demo) {
        int enabled[5], n = 0;
        for (int i = 0; i < 5; i++) if (cfg_get_byte(0x28 + i)) enabled[n++] = i;
        if (n == 0) g_game.mode = nm_rand(0, 5);
        else g_game.mode = enabled[nm_rand(0, n)];
        /* Original 0xfa23 stores the demo component into DS:6042 only while
           the demo flag is set; normal Challenge keeps selected_mode == 5. */
        if (is_demo) g_game.selected_mode = g_game.mode;
    } else {
        g_game.mode = g_game.selected_mode;
    }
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
        int period = nm_rand(0, 210) + 210;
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
    /* 0x9789 calls 0x115b:0x1aa (0x1175a) at the end of every next-level
       setup, including the first board and demo restarts.  Run the two-phase
       PCX Effects Wipe before gameplay becomes visible. */
    g_game_entry_wipe = 1;
    g_game_entry_wipe_fresh = 1;
    gfx_transition_begin_solid(11, 2, 10);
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
    g_scene_end_wait = 0;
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
    /* 0x0f33d loads the scene PCX palette during setup, before the white
       DAC entry-0 override and white wipe. */
    {
        const NmPcx *scene_pcx = nm_get_pcx(g_scene_image);
        if (scene_pcx) memcpy(g_pal, scene_pcx->palette, 768);
    }
    /* 0x0f4b3: load the scene ADLI/PSND bank and set DS:138a=1 for the
       duration of the scene (sound_stop_all is done before the 15-tick wait
       in 0x0f33d, not here). */
    sound_set_adli_bank(11 + g_scene_index);
    sound_set_scene_bank_active(1);
    return 1;
}

static int load_scene_script(int scene_idx) {
    sound_stop_all(); /* 0x0f340 */
    if (!load_scene_resources(scene_idx)) return 0;
    g_scene_active = 1;
    g_scene_end_wait = 0;
    g_scene_phase = SCENE_PLAY;
    sound_event(0xa6);
    return 1;
}

static void start_level_cartoon(void) {
    int scene_idx = g_cartoon_order[g_cartoon_order_index];
    g_scene_pending_idx = scene_idx;
    g_scene_image = 2013 + scene_idx * 2;
    g_scene_active = 1;
    g_scene_end_wait = 0;
    /* 0x0f1c7..0x0f1d5: configure wipe speed/delay and wipe to cyan resource
       0x17a3 (index 11) before scene loading. */
    g_scene_phase = SCENE_CYAN_WIPE;
    g_scene_timer = 0;
    gfx_transition_begin_solid(11, 2, 10);
}

void game_start(int mode) {
    /* Normal board setup stops the resident stream (0x89c2 / GSND 0). */
    sound_stop_all();
    if (g_scene_active) {
        g_scene_active = 0;
        g_scene_end_wait = 0;
        g_scene_phase = SCENE_IDLE;
        scene_free(&g_scene);
        sound_set_scene_bank_active(0);
    }
    /* 0x1175a board-entry wipe is started by next_level (0x9789), just as
       in the original screen action 4 / next-level path. */
    game_attract_stop();
    memset(&g_game, 0, sizeof(g_game));
    g_game.selected_mode = mode;
    g_game.mode = (mode == 5) ? 0 : mode;
    g_game.score = 0;
    g_game.lives = 3;
    g_game.level = 0;
    g_game.diff_index = -1;
    g_game.pending_dir = -1;
    g_game.munch_cell = -1;
    g_orig_tick_accum = 0.0;
    content_to_ranges();
    init_targets();
    /* Challenge selection happens once in next_level (0xfad9). */
    next_level();
    /* Original game screen setup does not load a palette; board inherits the
       previous screen palette and sets DAC entry 0 to dark blue. */
}

int game_is_over(void) { return g_game.game_over && g_game.game_over_timer <= 0; }
void game_cleanup(void) {}

void game_board_tick(void) {
    /* Original main loop gameplay tick is exactly one pDoJobs pass; all
       movement/contact checks live in the original job handlers. */
    scheduler_tick();
}

void game_update(int ticks) {
    if (g_game_entry_wipe && g_game_entry_wipe_fresh) {
        /* First frame of the board-entry wipe is presented before its first
           delay interval, matching the original blocking 0x1175a call. */
        g_game_entry_wipe_fresh = 0;
        return;
    }
    gfx_transition_advance_60hz(ticks);
    if (g_game_entry_wipe) {
        if (!gfx_transition_active()) {
            if (g_game_entry_wipe == 1) {
                g_pal[0] = 0; g_pal[1] = 0; g_pal[2] = 121;
                g_game_entry_wipe = 2;
                gfx_transition_begin_solid(0, 1, 10);
            } else {
                g_game_entry_wipe = 0;
            }
        }
        return;
    }
    if (g_scene_active) {
        switch (g_scene_phase) {
        case SCENE_CYAN_WIPE:
            if (!gfx_transition_active()) {
                /* 0x0f33d: stop audio, then wait 15 public ticks before
                   loading scene resources/bank. */
                sound_stop_all();
                g_scene_phase = SCENE_CYAN_HOLD;
                /* wait(15) completes on the 16th tick transition. */
                g_scene_timer = orig_ticks_to_60hz(16);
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
            gfx_transition_begin_solid(0, 1, 10);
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
            g_scene_timer = orig_ticks_to_60hz(16);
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
        if (g_scene_end_wait > 0) {
            /* 0xf26b checks the finished actor-list pointer on the next
               public PIT job pass before invoking teardown 0xf2f7. */
            g_scene_end_wait -= ticks;
            if (g_scene_end_wait > 0) return;
            g_scene_end_wait = 0;
            scene_free(&g_scene);
            g_scene_phase = SCENE_TEARDOWN_HOLD;
            /* 0xa7e:945(50) exits only when current > start+50 (51
               transitions). */
            g_scene_timer = orig_ticks_to_60hz(51);
            return;
        }
        /* Original scene VM advances every 3 public PIT ticks (~9.7125 Hz),
           i.e. 6.1776 ticks of the 60 Hz port clock. */
        g_scene_accum += ticks;
        const double step = 60.0 * 3.0 / ORIGINAL_TICKS_PER_SECOND;
        while (g_scene_accum >= step && g_scene_active) {
            g_scene_accum -= step;
            scene_tick(&g_scene);
            /* Original 0x62ab first executes all actor VMs (dispatching
               opcode-0D callbacks immediately), then runs the paint pass. */
            for (int i = 0; i < g_scene.callback_count; i++)
                sound_event((int)g_scene.callbacks[i]);
            if (g_scene.valid) scene_apply_paint_events(&g_scene, g_scene_image);
            if (g_scene.finished || !g_scene.valid) {
                g_scene_end_wait = orig_ticks_to_60hz(1);
                if (g_scene_end_wait < 1) g_scene_end_wait = 1;
                break;
            }
        }
        return;
    }
    if (game_attract_active()) {
        attract_update(ticks);
        return;
    }
    if (g_game.paused || g_game.quit_confirm) return;
    const double orig_per_frame = ORIGINAL_TICKS_PER_SECOND / 60.0;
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
            /* Original 0xa183 queues screen action 6; action 6 blocks in
               0x10d2:0x223(15) until the public PIT clock is strictly past
               start+15 (16 tick transitions), then 0x1243e clears events and
               0xf101 shuffles/resets the cartoon order and queues screen
               action 5 for the following service pass. Gameplay jobs are
               suspended throughout. */
            input_take_pending();
            double next_accum = g_orig_tick_accum + orig_per_frame;
            int do_tick = (next_accum >= 1.0);
            if (do_tick) g_orig_tick_accum = next_accum - 1.0;
            else g_orig_tick_accum = next_accum;
            if (g_level_clear_stage == 0) {
                g_level_clear_stage = 1;
                g_level_clear_wait_ticks = 16;
            } else if (g_level_clear_stage == 1) {
                if (do_tick && g_level_clear_wait_ticks > 0)
                    g_level_clear_wait_ticks--;
                if (g_level_clear_wait_ticks == 0) {
                    prepare_cartoon_order_101(g_game.level);
                    if (g_game.level % 3 == 0) {
                        g_level_clear_pending = 0;
                        g_level_clear_stage = 0;
                        start_level_cartoon();
                    } else {
                        g_level_clear_stage = 2;
                    }
                }
            } else {
                g_level_clear_pending = 0;
                g_level_clear_stage = 0;
                next_level();
                /* The service pass after the blocking wait sees the elapsed
                   tick delta and runs a full pDoJobs pass, processing the
                   newly installed board jobs once in the same pass.  The
                   next_level board-entry wipe then holds input/gameplay. */
                scheduler_tick();
                return;
            }
            continue;
        }
        int pending = input_take_pending();
        double next_accum = g_orig_tick_accum + orig_per_frame;
        int do_tick = (next_accum >= 1.0);
        if (pending && !do_tick) {
            /* Original main loop service runs an event-mask pDoJobs pass as
               soon as a key is queued, without waiting for a public PIT tick. */
            scheduler_event_tick();
        }
        g_orig_tick_accum = next_accum;
        while (g_orig_tick_accum >= 1.0) {
            g_orig_tick_accum -= 1.0;
            game_board_tick();
            if (g_level_clear_pending) break;
        }
    }
}

void game_mouse_click(int x, int y) {
    if (g_scene_active) return;
    if (game_attract_active()) return;
    if (g_game.quit_confirm) {
        /* Generic 0xd430 Yes/No widget mouse semantics: clicking a different
           choice only selects it; clicking the already-selected choice
           activates it (same as the UI menu/yes-no dialogs).  This prompt is
           drawn above the explanation modal and receives hits first. */
        if (x >= 113 && x <= 157 && y >= 109 && y <= 118) {
            if (g_quit_sel == 1) game_key(K_ENTER);
            else g_quit_sel = 1;
        } else if (x >= 163 && x <= 199 && y >= 109 && y <= 118) {
            if (g_quit_sel == 2) game_key(K_ENTER);
            else g_quit_sel = 2;
        }
        return;
    }
    if (g_msg_modal) { game_key(K_SPACE); return; }
    if (g_game.paused || g_game.game_over || g_level_clear_pending) return;
    /* 0x137d6 board mouse handler: map click to cell, push negative cell
       key just like the original (cell 0 -> 0 is ignored). */
    if (x >= 0x14 && x < 0x134 && y >= 0x1a && y < 0xb0) {
        int row = (y - 0x1a) / 30;
        int col = (x - 0x14) / 48;
        int cell = row * 6 + col;
        if (cell < 0 || cell >= NCELLS) return;
        int kw = -cell;
        input_push(kw);
    }
}

void game_key(int key) {
    if (g_game_entry_wipe) return;
    if (g_scene_active) {
        /* Original cutscenes are script-driven; only the 50-tick teardown
           wait (0xa7e:0x945) is interruptible by a key. */
        if (g_scene_phase == SCENE_TEARDOWN_HOLD && key)
            g_scene_timer = 0;
        return;
    }
    if (game_attract_active()) {
        /* 0xd27c..0xd28b: any key stops sound immediately, then action
           exit waits the 15-tick helper (16 transitions) before the main
           menu action 7 replaces the demo. */
        if (attract_exit_pending()) return;
        g_msg_modal = 0;
        attract_request_exit();
        return;
    }
    if (g_game.quit_confirm) {
        /* 0xc5b3 + 0x1218:0xdef generic Yes/No dialog.  Left/Y/y select
           Yes, Right/N/n select No, Enter confirms the current selection,
           Esc cancels, and other keys are ignored. */
        if (key == K_LEFT || key == 'y' || key == 'Y') {
            g_quit_sel = 1;
        } else if (key == K_RIGHT || key == 'n' || key == 'N') {
            g_quit_sel = 2;
        } else if (key == K_UP || key == K_DOWN) {
            /* No change for the two-option horizontal selection. */
        } else if (key == K_ESC) {
            g_game.quit_confirm = 0;
            g_quit_sel = 2;
            /* If this confirm was opened from the explanation modal
               (0x109b2/0x10b66), Esc/No returns from the modal (0x109cd). */
            if (g_msg_modal) g_msg_modal = 0;
        } else {
            /* Any other non-selection key confirms the current choice like
               the generic 0x1218:0xdef widget.  Original calls 0x88b2 and
               proceeds through the normal end-of-game name/Hall/play-again
               sequence (no direct abort-to-menu shortcut). */
            if (g_quit_sel == 1) {
                g_game.quit_confirm = 0;
                g_msg_modal = 0;
                g_game.aborted = 1;
                g_game.game_over = 1;
                g_game.game_over_timer = 1;
            } else {
                g_game.quit_confirm = 0;
                if (g_msg_modal) g_msg_modal = 0; /* 0x109cd restores modal */
            }
            g_quit_sel = 2;
        }
        return;
    }
    if (g_msg_modal) {
        /* 0x10582/0x109e3: ESC opens the 0xc5b3 quit confirmation in normal
           play; Space/Enter (and ESC in demo) dismisses the modal. */
        if (key == K_ESC && !game_attract_active()) {
            g_game.quit_confirm = 1;
            g_quit_sel = 2;
        } else if (key == K_SPACE || key == K_ENTER || key == K_ESC) {
            g_msg_modal = 0;
        }
        return;
    }
    if (key == K_ESC) { g_game.quit_confirm = 1; g_quit_sel = 2; return; }
    if (key == K_ENTER) {
        if (!g_game.paused) {
            g_game.paused = 1; /* 0x11df6 draws Time out over existing banner */
        } else {
            /* 0x11e69 unpause fills the banner strip black, erasing a live
               Troggle warning as well. */
            g_game.paused = 0;
            if (g_hide_level) g_trog_banner_cleared = 1;
        }
        return;
    }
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
    /* Original 0xd0ec dispatcher also maps top-row/keypad digits
       2/4/6/8 to down/left/right/up arrow codes. */
    case '2': k = 'M'; break;
    case '4': k = 'J'; break;
    case '6': k = 'K'; break;
    case '8': k = 'I'; break;
    case K_SPACE: k = ' '; break;
    default: return;
    }
    input_push(k);
}
