#ifndef NM_PORT_H
#define NM_PORT_H
#include <stdint.h>
#include "assets.h"
#include "data.h"
#include "gfx.h"

/* Special keys (printable ASCII keys use their ASCII code) */
enum {
    K_UP = 0x100, K_DOWN, K_LEFT, K_RIGHT, K_F1,
    K_HOME, K_END, K_PGUP, K_PGDN,
    K_BACKSPACE = 8, K_TAB = 9, K_ENTER = 13, K_ESC = 27, K_SPACE = 32
};

typedef enum {
    ST_VERSION,
    ST_TITLE,
    ST_MENU,
    ST_MENU_PLAY_PROMPT,   /* Do you want instructions? */
    ST_MODE_SELECT,
    ST_HOF_SELECT,
    ST_HALL,
    ST_INFO,
    ST_OPTIONS,
    ST_OPT_DIFFICULTY,
    ST_OPT_CONTENT,
    ST_OPT_ERASE,
    ST_OPT_PASSWORD,
    ST_OPT_PASSWORD_PROMPT,
    ST_OPT_CALIBRATE,
    ST_GAME,
    ST_NAME_ENTRY,
    ST_PLAY_AGAIN,
    ST_OPT_ERASE_MODE
} AppState;

/* UI state */
extern AppState g_state;
extern int g_menu_sel;       /* 1..5 main menu */
extern int g_mode_sel;       /* selected mode index in mode select list */
extern int g_mode_list[6];
extern int g_mode_count;
extern int g_hof_sel;
extern int g_info_start;
extern int g_info_count;
extern int g_info_page;
extern int g_info_return_state;
extern int g_hall_return;
extern int g_name_then_hall;
extern int g_opt_sel;
extern int g_opt_sub_sel;
extern int g_content_row, g_content_col;
extern int g_erase_confirm;
extern char g_name_input[32];
extern int g_name_len;
extern uint8_t g_saved_palette[768];
extern int g_running;

/* UI screens */
void ui_init(void);
void ui_enter_title(void);
void ui_enter_menu(void);
void ui_enter_mode_select(int initial_mode);
void ui_enter_hof_select(void);
void ui_enter_hall(int mode, int wait_space);
void ui_enter_info(int start_page, int count, int return_state);
void ui_enter_options(void);
void ui_enter_option_difficulty(void);
void ui_enter_option_content(void);
void ui_enter_option_erase(void);
void ui_enter_option_password(void);
void ui_enter_option_password_prompt(void);
void ui_enter_option_calibrate(void);
void ui_enter_name_entry(void);

void ui_draw(void);
void ui_key(int key);
void ui_text_input(const char *s);
void ui_update(double dt);
void ui_mouse_click(int x, int y);
int  ui_poll_joystick(void);
void ui_joy_repeat_adjust(int delta);
void ui_alt_exit_to_menu(void);

/* Hardware input bridge implemented in main.c (SDL2). */
int  nm_joy_present(void);
void nm_joy_axes(int *x, int *y);
int  nm_joy_button(int b);
int  nm_mouse_take_click(int *x, int *y);
void ui_draw_attract_hall(int mode);
void ui_draw_attract_splash(void);
/* 0x0c5b3 quit confirmation Yes/No dialog (1=Yes, 2=No). */
void ui_draw_quit_confirm(int selected);

/* Prompts / generic boxes */
int ui_confirm_quit(void); /* not blocking; handled in state */

/* Game */
typedef struct {
    int active;
    int species;      /* 1..5, or 0 for muncher entity */
    int dir_mode;     /* 0..3 */
    int cell;         /* current cell, -1 if outside */
    int target_cell;  /* target cell, -1 if none */
    int frame;        /* sprite frame index */
    int anim_counter;
    int x, y;         /* current top-left pixel pos */
    int tx, ty;       /* target pixel pos */
    int from_x, from_y;
    int moving;
    int move_ticks;
    int move_total;
    int wait_ticks;
} Entity;

#define NCELLS 30
#define MAX_TROGGLES 3

typedef struct {
    int cell_value[NCELLS];     /* >0 correct, <0 wrong, 0 empty */
    int cell_result[NCELLS];    /* numeric result for expressions */
    int cell_op[NCELLS];        /* 0 +, 1 -, 2 *, 3 / */
    int cell_a[NCELLS], cell_b[NCELLS];
    char cell_text[NCELLS][8];
    uint8_t cell_flags[NCELLS]; /* bit7 eaten, bit6 troggle, bit5 anim, bit4/3 special, bit2? */
    uint8_t safe_zone[NCELLS];

    Entity entities[1 + MAX_TROGGLES];
    int entity_count;           /* number of entities including muncher? [0x599e] */

    int mode;                   /* actual board mode 0..4 */
    int selected_mode;          /* 0..5 (5 = challenge) */
    int level;                  /* displayed 1.. */
    int diff_index;             /* internal difficulty index -1..11 */
    uint32_t score;
    int lives;                  /* 0x5998 */
    int paused;
    int quit_confirm;
    int game_over;
    int aborted;
    int game_over_timer;
    int level_clear_timer;
    int respawn_timer;
    int message_timer;
    char message[64];

    /* targets/ranges from config */
    int low[5], high[5];
    int target[5];
    int max_mult;
    int ops_eq, ops_ineq;
    int seq_flags[5];
    int prime_max_idx, prime_high_idx;
    int ineq_rel;

    /* cell generation counters */
    int expr_gen_delta;

    /* input */
    int pending_dir;
    int munch_timer;
    int munch_cell;
    int munch_value;
    int munch_result;
    int level_intro_timer;

    uint32_t rng_state;
} Game;

extern Game g_game;

void game_init_rng(void);
void game_start(int mode);
void game_start_demo(void);
int  game_attract_active(void);
int  game_attract_wants_score(void);
void game_set_input_ready(int v);
int  game_input_ready(void);
void game_update(int ticks); /* fixed 60Hz ticks */
void game_draw(void);
void game_key(int key);
void game_mouse_click(int x, int y);
int  game_is_over(void);
void game_cleanup(void);
void game_finish_to_ui(void);

/* Shared helpers */
int nm_rand(int lo, int hi); /* [lo,hi) */
uint32_t nm_rand32(void);
void nm_seed_rng(uint32_t s);
uint32_t nm_rng_get_state(void);

#endif
