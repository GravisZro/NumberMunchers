#include "port.h"
#include "attract.h"
#include "game.h"
#include "mathfuncs.h"
#include "job.h"
#include "event.h"
#include "sound.h"
#include "scheduler.h"
#include <string.h>

extern int g_attract_splash_sound13_pending;

/* Attract/demo mode state. */
static int g_attract_active;
static int g_attract_phase = ATTRACT_BOARD;
static int g_attract_timer;
static int g_attract_wipe_frame;
static int g_attract_wipe_collision;
static int g_attract_wipe_steps;
static double g_attract_tick_accum;
static int g_attract_exit_timer;

#define ORIGINAL_TICKS_PER_SECOND (1193182.0 / (1365.0 * 30.0))

static void attract_begin_hall_transition(int collision);

static int attr_cell_row(int c) { return c / 6; }
static int attr_cell_col(int c) { return c % 6; }
static int attr_dir_dr(int d) { return d == 0 ? -1 : (d == 2 ? 1 : 0); }
static int attr_dir_dc(int d) { return d == 1 ? 1 : (d == 3 ? -1 : 0); }

/* 0x85c1: attract demo action chooser (job 7, selector 5). */
void attract_controller_85c1(void) {
    Job *j = job_find(7);
    if (j) {
        int d = nm_rand(0, 30) + 15;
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
        if (nm_rand(0, 10) == 0) {
            input_push(' ');
            return;
        }
        /* Otherwise original 0x8614 falls through into 0x8623 and chooses a
           direction toward an adjacent positive cell. */
    }
    int initial = nm_rand(0, 4);
    int chosen = -1;
    for (int k = 0; k < 4; k++) {
        int d = (initial + k) & 3;
        int nr = attr_cell_row(cell) + attr_dir_dr(d);
        int nc = attr_cell_col(cell) + attr_dir_dc(d);
        if (nr < 0 || nr >= 5 || nc < 0 || nc >= 6) continue;
        int tc = nr * 6 + nc;
        if (g_game.cell_value[tc] > 0) { chosen = d; break; }
    }
    if (chosen < 0) chosen = initial;
    static const int dir_keys[4] = {'I', 'K', 'M', 'J'};
    input_push(dir_keys[chosen]);
}


static void game_start_demo_internal(int first_board) {
    g_attract_splash_sound13_pending = 0;
    g_attract_exit_timer = 0;
    if (first_board) sound_stop_all();
    memset(&g_game, 0, sizeof(g_game));
    g_attract_active = 1;
    g_attract_phase = ATTRACT_BOARD;
    g_attract_timer = 0;
    g_attract_wipe_frame = 0;
    g_attract_wipe_collision = 0;
    g_attract_tick_accum = 0.0;
    game_reset_attract_flags();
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
            g_attract_phase == ATTRACT_WIPE_HALL_CYAN ||
            g_attract_phase == ATTRACT_WIPE_HALL_BLACK);
}


int game_attract_phase(void) { return g_attract_phase; }
int game_attract_wipe_frame(void) { return g_attract_wipe_frame; }
int game_attract_timer(void) { return g_attract_timer; }
void game_attract_stop(void) { g_attract_active = 0; g_attract_exit_timer = 0; }
void attract_request_exit(void) {
    if (g_attract_active && g_attract_exit_timer == 0) {
        /* 0xd27c: stop all sound before the 15-tick wait. */
        sound_stop_all();
        g_attract_exit_timer = orig_ticks_to_60hz(16);
    }
}
int attract_exit_pending(void) { return g_attract_exit_timer > 0; }
void attract_board_complete(void) {
    if (g_attract_phase == ATTRACT_BOARD)
        attract_begin_hall_transition(0);
}

static void attract_begin_hall_transition(int collision) {
    g_attract_wipe_collision = collision;
    /* 0x88b2 queues screen action 3 (0x12927).  Action 3 first calls
       0x1243e -> 0x10d2:0x223(15), holding the terminal board for 15
       original PIT ticks before the cyan/black wipes. */
    g_attract_phase = ATTRACT_BOARD_HOLD;
    /* 0x1243e -> 0x10d2:0x223(15) waits until the public PIT clock is
       strictly past start+15, i.e. 16 tick transitions. */
    g_attract_timer = orig_ticks_to_60hz(16);
}

void attract_update(int ticks) {
    if (g_attract_exit_timer > 0) {
        g_attract_exit_timer -= ticks;
        if (g_attract_exit_timer > 0) return;
        /* 0xd27c -> 0x1243e: 15-tick wait (16 transitions), clear events,
           then action 7 main menu. */
        g_attract_exit_timer = 0;
        g_attract_active = 0;
        g_attract_phase = ATTRACT_BOARD;
        events_reset();
        ui_enter_menu();
        return;
    }
    for (int tick = 0; tick < ticks; tick++) {
        switch (g_attract_phase) {
        case ATTRACT_BOARD: {
            if (g_game.message_timer > 0) g_game.message_timer--;
            if (game_msg_modal_active() || g_game.game_over) {
                /* Demo wrong-answer/eaten modals call 0x1056:0x764
                   (0x10cc4), which waits 150 original PIT ticks.  The
                   board-complete path calls 0x88b2 directly (no feedback
                   hold). */
                g_attract_wipe_collision =
                    (game_msg_modal_active() && game_msg_modal_kind() == 1);
                g_attract_phase = ATTRACT_FEEDBACK;
                g_attract_timer = orig_ticks_to_60hz(150);
                if (g_attract_timer < 1) g_attract_timer = 1;
                break;
            }
            /* Demo gameplay jobs advance at the original public PIT tick rate
               with immediate pending event passes, exactly like the normal
               game update path. */
            int pending = input_take_pending();
            double next_accum = g_attract_tick_accum +
                                ORIGINAL_TICKS_PER_SECOND / 60.0;
            int do_tick = (next_accum >= 1.0);
            if (pending && !do_tick) scheduler_event_tick();
            if (do_tick) g_attract_tick_accum = next_accum - 1.0;
            else g_attract_tick_accum = next_accum;
            if (do_tick) game_board_tick();
            break;
        }
        case ATTRACT_FEEDBACK:
            if (g_game.message_timer > 0) g_game.message_timer--;
            if (--g_attract_timer <= 0) {
                game_clear_modal_feedback();
                /* 0x88b2 schedules screen action 3 after the modal's 150
                   tick bypass wait. */
                g_attract_phase = ATTRACT_BOARD_HOLD;
                g_attract_timer = orig_ticks_to_60hz(16);
            }
            break;
        case ATTRACT_BOARD_HOLD:
            if (--g_attract_timer <= 0) {
                /* 0x12b1f: cyan edge-in Wipe (effect 6 orientation 2,
                   speed 10, resource 0x17a3 / palette index 11). */
                g_attract_phase = ATTRACT_WIPE_HALL_CYAN;
                g_attract_wipe_frame = 0;
                g_attract_timer = 16;
                gfx_transition_begin_solid(11, 2, 10);
            }
            break;
        case ATTRACT_WIPE_HALL_CYAN:
            g_attract_wipe_frame++;
            if (!gfx_transition_active()) {
                /* 0x1220d: black/index-0 centre-out Wipe (orientation 1,
                   speed 10, resource 0x17a5). */
                g_attract_phase = ATTRACT_WIPE_HALL_BLACK;
                g_attract_wipe_frame = 0;
                g_attract_timer = 16;
                gfx_transition_begin_solid(0, 1, 10);
            }
            break;
        case ATTRACT_WIPE_HALL_BLACK:
            g_attract_wipe_frame++;
            if (!gfx_transition_active()) {
                g_attract_phase = ATTRACT_HALL;
                g_attract_timer = orig_ticks_to_60hz(450);
                if (g_attract_timer < 1) g_attract_timer = 1;
            }
            break;
        case ATTRACT_HALL:
            if (--g_attract_timer <= 0) {
                /* 0x121d4 schedules screen action 1 (0x1289d), which runs
                   0x1218:0x99f's cyan edge-in wipe followed by 0x1220d's
                   black/index-0 centre-out wipe before drawing title. */
                g_attract_phase = ATTRACT_WIPE_SPLASH;
                g_attract_wipe_frame = 0;
                g_attract_timer = 16;
                gfx_transition_begin_solid(11, 2, 10);
            }
            break;
        case ATTRACT_WIPE_SPLASH:
            g_attract_wipe_frame++;
            if (!gfx_transition_active()) {
                g_attract_phase = ATTRACT_WIPE_SPLASH_BLACK;
                g_attract_wipe_frame = 0;
                g_attract_timer = 16;
                gfx_transition_begin_solid(0, 1, 10);
            }
            break;
        case ATTRACT_WIPE_SPLASH_BLACK:
            g_attract_wipe_frame++;
            if (!gfx_transition_active()) {
                /* 0x128aa: action-1 title setup plays GSND event 12 before
                   drawing the title PCX/prompt. */
                sound_event(12);
                g_attract_splash_sound13_pending = 1;
                g_attract_phase = ATTRACT_SPLASH;
                g_attract_timer = orig_ticks_to_60hz(450);
                if (g_attract_timer < 1) g_attract_timer = 1;
            }
            break;
        case ATTRACT_SPLASH:
            if (--g_attract_timer <= 0) {
                /* Action 2 demo setup calls 0x89ad -> 0x9789 next_level,
                   whose 0x1175a board-entry wipes start immediately. */
                game_start_demo_internal(0);
                return; /* board-entry wipe blocks remaining ticks */
            }
            break;
        case ATTRACT_WIPE_BOARD:
            /* Legacy phase no longer entered; retained for enum ABI. */
            game_start_demo_internal(0);
            break;
        }
    }
}
