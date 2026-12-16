#ifndef NM_TROGGLE_H
#define NM_TROGGLE_H

void troggle_reset_saved_cells(void);
void troggle_set_count(int count);
int  troggle_get_count(void);
void troggle_set_order(int slot, int id);
int  troggle_get_order(int slot);
int  troggle_get_saved_cell(int idx);

void species_cell_effect_81de(int idx);
void troggle_ai_8099(int idx);
void troggle_spawn_init_8416(int idx);
void troggle_leave_92dd(int idx);
void troggle_caught_8db6(int idx);
int  overlap_troggle_cell_8277(int cell, int idx);
void troggle_next_move_904d(int idx);
void troggle_handler_9e8a(int idx);

#endif
