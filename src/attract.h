#ifndef NM_ATTRACT_H
#define NM_ATTRACT_H

void attract_controller_85c1(void);
void attract_update(int ticks);
void attract_board_complete(void);
int  game_attract_phase(void);
int  game_attract_timer(void);
int  game_attract_wipe_frame(void);
void game_attract_stop(void);
void attract_request_exit(void);
int  attract_exit_pending(void);

#endif
