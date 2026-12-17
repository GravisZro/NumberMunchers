#ifndef NM_GAME_H
#define NM_GAME_H

#include "port.h"

/* Original attract/demo mode (DS:596c / 0x89ad / 0x85c1 / 0x12927).
   Phases follow one demo board -> feedback -> restored hold -> Wipe -> Hall
   -> Wipe -> splash/logo -> Wipe -> next demo board. */
enum {
    ATTRACT_BOARD = 0,
    ATTRACT_FEEDBACK,
    ATTRACT_BOARD_HOLD,
    ATTRACT_WIPE_HALL_CYAN,
    ATTRACT_WIPE_HALL_BLACK,
    ATTRACT_HALL,
    ATTRACT_WIPE_SPLASH,
    ATTRACT_WIPE_SPLASH_BLACK,
    ATTRACT_SPLASH,
    ATTRACT_WIPE_BOARD
};
/* Level-complete cartoon scenes (SCPT 2012/2014/2016/2018/2020 and PCXF
   2013/2015/2017/2019/2021), every third completed level. */
enum {
    SCENE_IDLE = 0,
    SCENE_CYAN_WIPE,
    SCENE_CYAN_HOLD,
    SCENE_WHITE_WIPE,
    SCENE_PRE_MUSIC,
    SCENE_PLAY,
    SCENE_TEARDOWN_HOLD,
    SCENE_SOUND_WAIT
};

typedef struct {
    int icon_state;
    int hide_level;
    int msg_modal;
    int quit_sel;
    int msg_kind;
    int msg_value;
    int msg_result;
    int msg_expr_a;
    int msg_expr_b;
    int msg_expr_op;
    int msg_species;
    int msg_excl;
    int attract_active;
    int attract_phase;
    int attract_wipe_frame;
    int scene_active;
    int scene_phase;
    int scene_image;
    int speed_x;
    int speed_y;
    int entry_wipe_stage;
    int trog_banner_cleared;
} GameRenderState;

void game_get_render_state(GameRenderState *state);


void mark_cell_a15d(int cell);
void anim_tick_7f5b(int idx);
int  move_entity_871a(int idx);
int  board_clear_check_a183(void);
void kill_muncher(int wrong);
void game_set_hide_level(int v);
void game_set_icon_state(int v);
void game_set_muncher_redraw(int v);
int  game_muncher_redraw(void);
void game_set_input_ready(int v);
int  game_input_ready(void);
void game_icon_update_9a3e(int state);
void game_game_over_88b2(void);
void muncher_handler_944d(void);
void safe_zone_handler_9937(int idx);
void game_set_eaten_modal(int species, int excl);
void game_reset_attract_flags(void);
int  game_msg_modal_active(void);
int  game_msg_modal_kind(void);
void game_clear_modal_feedback(void);
int  orig_ticks_to_60hz(int t);
void next_level(void);
void game_board_tick(void);

#endif
