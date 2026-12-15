#ifndef NM_GAME_INTERNAL_H
#define NM_GAME_INTERNAL_H

#include "port.h"

void mark_cell_a15d(int cell);
void anim_tick_7f5b(int idx);
int  move_entity_871a(int idx);
int  board_clear_check_a183(void);
void kill_muncher(int wrong);
void game_set_hide_level(int v);
void game_set_icon_state(int v);
void muncher_handler_944d(void);
void attract_controller_85c1(void);
void safe_zone_handler_9937(int idx);
void game_set_eaten_modal(int species, int excl);

#endif
