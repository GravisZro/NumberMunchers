#include "port.h"
#include "game.h"
#include "troggle.h"
#include "event.h"
#include "scheduler.h"
#include "job.h"
#include "mathfuncs.h"
#include "sound.h"
#include <string.h>

/* Troggle-owned state. */
static int g_troggle_order[3];
static int g_troggle_count;
static int g_saved_cell[3];

void troggle_reset_saved_cells(void) {
    g_saved_cell[0] = g_saved_cell[1] = g_saved_cell[2] = 0;
}
void troggle_set_count(int count) { g_troggle_count = count; }
int troggle_get_count(void) { return g_troggle_count; }
void troggle_set_order(int slot, int id) {
    if (slot >= 0 && slot < 3) g_troggle_order[slot] = id;
}
int troggle_get_order(int slot) {
    return (slot >= 0 && slot < 3) ? g_troggle_order[slot] : 0;
}
int troggle_get_saved_cell(int idx) {
    return (idx >= 1 && idx <= 3) ? g_saved_cell[idx - 1] : 0;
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


/* 0x81de: species cell effect on troggle entry/exit */
void species_cell_effect_81de(int idx) {
    Entity *e = &g_game.entities[idx];
    int c = e->cell;
    if (c < 0 || c >= NCELLS) return;
    int sp = e->species;
    int saved = (idx >= 1 && idx <= 3) ? g_saved_cell[idx - 1] : 0;
    switch (sp) {
    case 2: /* laborus (0x8252): regenerate cell */
        gen_cell(c);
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
        }
        break;
    }
    /* 0x81de has no dirty-flag/mark_cell side effects. */
}

/* 0x96b9: direction toward muncher and Manhattan distance */
static void dir_to_muncher_96b9(int idx, int *out_dir, int *out_dist) {
    Entity *e = &g_game.entities[idx];
    int mc = g_game.entities[0].cell;
    if (mc < 0 || g_game.safe_zone[mc] == 1) {
        /* 0x96b9 writes the 0x5a0 sentinel into the distance out-parameter
           (bp-4) and 0 into the direction out-parameter (bp-8). */
        *out_dir = 0;
        *out_dist = 0x5a0;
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
void troggle_ai_8099(int idx) {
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
void troggle_spawn_init_8416(int idx) {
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
    game_set_hide_level(1);
    /* 0x9c0c..0x9c59: if job 5 already exists only restart its 90-tick
       countdown; raising event 5 happens only when the job is first added. */
    Job *restore = job_find(5);
    if (restore) {
        /* 0x16939 writes only the 32-bit count (+0x0c/+0x0e). */
        restore->count = 90;
    } else {
        job_add(5, 3, 0, 2, 90, 90, 0);
        set_event(5, 1);
    }
    sound_event(3); /* 0x9c60: warned Troggle begins edge entry */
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
void troggle_leave_92dd(int idx) {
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
void troggle_caught_8db6(int idx) {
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
    int player_bitten = (cur >= 0 && cur == g_game.entities[0].cell &&
                         mj && mj->arg == 6);
    if (player_bitten) {
        int sp = e->species;
        kill_muncher(0);
        sound_event(10); /* 0x9dd4: player-bite terminal removes Muncher */
        game_set_eaten_modal(sp, nm_rand(0, 5));
        game_icon_update_9a3e(3);
        /* 0x9e01..0x9e13: with lives < 0 or demo active, call 0x88b2 and
           return immediately; otherwise fall through to the cannibal loop. */
        if (g_game.lives < 0 || game_attract_active()) {
            game_game_over_88b2();
            return;
        }
    }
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
    mark_cell_a15d(cur);
}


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
int overlap_troggle_cell_8277(int cell, int idx) {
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
        /* 0x8368..0x838c: target-cell branch raises DS:61bc when the muncher
           currently occupies or targets the troggle's current cell, before
           the directional geometry test. */
        Entity *m = &g_game.entities[0];
        if (m->cell == e->cell || m->target_cell == e->cell)
            game_set_muncher_redraw(1);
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
void troggle_next_move_904d(int idx) {
    Entity *e = &g_game.entities[idx];
    species_cell_effect_81de(idx);
    if (!board_clear_check_a183()) return;
    troggle_ai_8099(idx);
    int c = e->cell;
    if (c < 0) return;
    int col = c % 6, row = c / 6;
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
void troggle_handler_9e8a(int idx) {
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
