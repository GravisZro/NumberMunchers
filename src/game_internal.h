#ifndef NM_GAME_INTERNAL_H
#define NM_GAME_INTERNAL_H

#include "port.h"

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

Job *job_find(int id);
Job *job_add(int id, int handler, int arg, int mask, int reload, int count,
             int extra);
void set_event(int idx, int val);
void mark_cell_a15d(int cell);
void anim_tick_7f5b(int idx);
int  move_entity_871a(int idx);
int  current_job_extra(int id);
void set_job_extra(int id, int v);
int  board_clear_check_a183(void);
void kill_muncher(int wrong);
void game_set_hide_level(int v);
void game_set_eaten_modal(int species, int excl);

#endif
