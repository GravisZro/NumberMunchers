/* UI/joystick oracle tests.  Includes src/ui.c directly for white-box access
   to the calibration state; platform joystick input is supplied by controllable
   test globals. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <unistd.h>

#include "../src/game.h"
#include "../src/ui.c"

#ifndef NM_ORIGINAL_EXE
#define NM_ORIGINAL_EXE "re/work/NM_UNP.EXE"
#endif

static int g_checks, g_failures;
static char t_case[96];

static int t_joy_present;
static int t_joy_x, t_joy_y;
static int t_joy_buttons[4];

int nm_joy_present(void) { return t_joy_present; }
void nm_joy_axes(int *x, int *y) {
    if (x) *x = t_joy_x;
    if (y) *y = t_joy_y;
}
int nm_joy_button(int b) {
    if (b < 0 || b >= 4) return 0;
    return t_joy_buttons[b];
}
int nm_mouse_take_click(int *x, int *y) {
    if (x) *x = 0;
    if (y) *y = 0;
    return 0;
}

static void check_i32(const char *what, int got, int want)
{
    g_checks++;
    if (got != want) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] %s: got %d (0x%x), expected %d (0x%x)\n",
                t_case, what, got, got, want, want);
    }
}

static int map_orig_key(int code)
{
    switch (code) {
    case 0xc8: return K_UP;
    case 0xcd: return K_RIGHT;
    case 0xd0: return K_DOWN;
    case 0xcb: return K_LEFT;
    case 0x0d: return K_ENTER;
    case 0x20: return K_SPACE;
    default: return 0;
    }
}

static void load_orig_key_table(uint8_t table[64])
{
    FILE *f = fopen(NM_ORIGINAL_EXE, "rb");
    if (!f) {
        fprintf(stderr, "ui tests: cannot open original executable\n");
        exit(2);
    }
    uint8_t hdr[32];
    if (fread(hdr, 1, 32, f) != 32) { fclose(f); exit(2); }
    uint32_t hdr_size = (uint32_t)(hdr[8] | (hdr[9] << 8)) * 16u;
    /* Table is DGROUP:0x54c; DGROUP paragraph 0x2734 maps at linear
       0x27340 in the loaded image. */
    uint32_t file_off = hdr_size + 0x27340u + 0x54cu;
    if (fseek(f, (long)file_off, SEEK_SET) != 0 ||
        fread(table, 1, 64, f) != 64) {
        fclose(f);
        exit(2);
    }
    fclose(f);
}

static void test_joystick_mapping(void)
{
    uint8_t table[64];
    load_orig_key_table(table);
    cfg_set_defaults();
    cfg_set_byte(0x52, 0x01);
    cfg_set_word(0x86, 200); /* y low */
    cfg_set_word(0x88, 800); /* y high */
    cfg_set_word(0x8c, 200); /* x low */
    cfg_set_word(0x8a, 800); /* x high */
    g_state = ST_MENU;

    static const int axes[] = { 0, 199, 200, 201, 512, 799, 800, 801, 1023 };
    int cases = 0;
    for (size_t xi = 0; xi < sizeof(axes) / sizeof(axes[0]); xi++) {
        for (size_t yi = 0; yi < sizeof(axes) / sizeof(axes[0]); yi++) {
            for (int btns = 0; btns < 4; btns++) {
                int ax = axes[xi], ay = axes[yi];
                t_joy_present = 1;
                t_joy_x = ax; t_joy_y = ay;
                t_joy_buttons[0] = btns & 1;
                t_joy_buttons[1] = (btns >> 1) & 1;
                t_joy_buttons[2] = t_joy_buttons[3] = 0;
                int mask = 0;
                if (ay < 200) mask |= 0x01;
                if (ay > 800) mask |= 0x04;
                if (ax < 200) mask |= 0x08;
                if (ax > 800) mask |= 0x02;
                if (btns & 2) mask |= 0x10;
                if (btns & 1) mask |= 0x20;
                int want = map_orig_key(table[mask]);
                g_joy_hold_key = 0;
                g_joy_hold_ticks = 0;
                snprintf(t_case, sizeof(t_case), "map_x%d_y%d_b%d",
                         ax, ay, btns);
                int got = ui_poll_joystick();
                check_i32("joystick key", got, want);
                cases++;
            }
        }
    }
    printf("joystick mapping: %d axis/button cases matched original table\n",
           cases);

    /* Disabled or uncalibrated config gates all input. */
    cfg_set_byte(0x52, 0x00);
    t_joy_x = 0; t_joy_y = 0; t_joy_buttons[0] = 1;
    check_i32("disabled joystick", ui_poll_joystick(), 0);
    cfg_set_byte(0x52, 0x01);
    cfg_set_word(0x86, 0);
    check_i32("uncalibrated joystick", ui_poll_joystick(), 0);

    /* Press-edge versus held direction repeat state. */
    cfg_set_word(0x86, 200);
    t_joy_x = 512; t_joy_y = 0;
    t_joy_buttons[0] = t_joy_buttons[1] = 0;
    t_joy_buttons[2] = t_joy_buttons[3] = 0;
    g_joy_hold_key = 0; g_joy_hold_ticks = 0;
    check_i32("held direction initial press", ui_poll_joystick(), K_UP);
    check_i32("held direction suppressed", ui_poll_joystick(), 0);
    int repeats = 0;
    for (int i = 0; i < 40; i++)
        if (ui_poll_joystick() == K_UP) repeats++;
    check_i32("held direction repeats", repeats > 0, 1);
}

static void test_calibration_thresholds(void)
{
    cfg_set_defaults();
    t_joy_present = 1;
    ui_enter_option_calibrate();
    snprintf(t_case, sizeof(t_case), "calibration");
    check_i32("cal step initial", g_cal_step, 0);
    ui_update(0.0);
    check_i32("cal step after attach", g_cal_step, 1);

    /* Original 0x13050: center captures raw axes 0/1. */
    t_joy_x = 500; t_joy_y = 520;
    ui_key(K_SPACE);
    check_i32("center x", g_cal_center_x, 500);
    check_i32("center y", g_cal_center_y, 520);
    check_i32("cal step after center", g_cal_step, 2);

    /* Left (axis 0 low): xlow = center - (center-ax)/2 */
    t_joy_x = 100; t_joy_y = 520;
    ui_key(K_SPACE);
    check_i32("xlow threshold", g_cal_x_low, 500 - ((500 - 100) >> 1));
    check_i32("cal step left", g_cal_step, 3);

    /* Right (axis 0 high): xhigh = center + (ax-center)/2 */
    t_joy_x = 900; t_joy_y = 520;
    ui_key(K_SPACE);
    check_i32("xhigh threshold", g_cal_x_high, 500 + ((900 - 500) >> 1));
    check_i32("cal step right", g_cal_step, 4);

    /* Up (axis 1 low): ylow = center - (center-ay)/2 */
    t_joy_x = 500; t_joy_y = 120;
    ui_key(K_SPACE);
    check_i32("ylow threshold", g_cal_y_low, 520 - ((520 - 120) >> 1));
    check_i32("cal step up", g_cal_step, 5);

    /* Down (axis 1 high): yhigh = center + (ay-center)/2 */
    t_joy_x = 500; t_joy_y = 920;
    ui_key(K_SPACE);
    check_i32("yhigh threshold", g_cal_y_high, 520 + ((920 - 520) >> 1));
    check_i32("cal step down", g_cal_step, 6);

    /* Leave calibration before the final save step. */
    g_state = ST_MENU;
}

static void test_password_flow(void)
{
    char oldcwd[512];
    if (!getcwd(oldcwd, sizeof(oldcwd))) oldcwd[0] = 0;
    if (chdir("/tmp/opencode") != 0) { /* fallback: still exercise logic */ }

    snprintf(t_case, sizeof(t_case), "password_flow");
    cfg_set_defaults();
    ui_init();
    ui_enter_option_password();
    check_i32("password editor state", g_state, ST_OPT_PASSWORD);
    ui_text_input("Secret1");
    ui_key(K_ENTER);
    check_i32("password hint substage", g_pw_editing_hint, 1);
    ui_text_input("my hint");
    ui_key(K_ENTER);
    check_i32("password editor returns options", g_state, ST_OPTIONS);
    check_i32("options selection returns item4", g_opt_sel, 4);
    char pw[16], hint[64];
    cfg_get_string(0x153, pw, 10);
    cfg_get_string(0x53, hint, 50);
    check_i32("saved password", strcmp(pw, "Secret1") == 0, 1);
    check_i32("saved hint", strcmp(hint, "my hint") == 0, 1);

    /* Main-menu Options password gate: case-insensitive success. */
    ui_enter_menu();
    g_menu_sel = 4;
    ui_key(K_ENTER);
    check_i32("options opens password prompt", g_state, ST_OPT_PASSWORD_PROMPT);
    ui_text_input("sEcReT1");
    ui_key(K_ENTER);
    check_i32("password accepted enters options", g_state, ST_OPTIONS);

    /* Wrong password shows rejection modal and blocks text until dismissed. */
    ui_enter_option_password_prompt();
    ui_text_input("wrong");
    ui_key(K_ENTER);
    check_i32("wrong password rejected", g_pw_rejected, 1);
    check_i32("wrong password stays in prompt", g_state, ST_OPT_PASSWORD_PROMPT);
    ui_text_input("ignored");
    check_i32("rejected prompt ignores text", g_pw_attempt[0], 0);
    ui_key(K_SPACE);
    check_i32("dismiss rejection modal", g_pw_rejected, 0);

    /* Esc on hint restores old strings (and returns to Options item4). */
    ui_enter_option_password();
    ui_text_input("X");
    ui_key(K_ENTER);
    ui_text_input("changed");
    ui_key(K_ESC);
    check_i32("hint cancel returns options", g_state, ST_OPTIONS);
    cfg_get_string(0x153, pw, 10);
    cfg_get_string(0x53, hint, 50);
    check_i32("hint cancel restores password", strcmp(pw, "Secret1") == 0, 1);
    check_i32("hint cancel restores hint", strcmp(hint, "my hint") == 0, 1);

    /* Clearing password clears both fields. */
    ui_enter_option_password();
    for (int i = 0; i < 10; i++) ui_key(K_BACKSPACE);
    ui_key(K_ENTER);
    check_i32("empty password returns options", g_state, ST_OPTIONS);
    check_i32("empty password clears cfg password",
              cfg_get_byte(0x153) == 0, 1);
    check_i32("empty password clears cfg hint",
              cfg_get_byte(0x53) == 0, 1);

    /* Content numeric dialog: bounds error, accept and Escape cancel. */
    cfg_set_defaults();
    ui_enter_option_content();
    int old_lo = cfg_get_word(0x34);
    int old_hi = cfg_get_word(0x3e);
    check_i32("content starts row0 col0", g_content_row == 0 && g_content_col == 0, 1);
    ui_key(K_RIGHT);
    ui_key(K_SPACE);
    check_i32("content range dialog open", g_content_dialog, 1);
    ui_key('9');
    ui_key('9');
    ui_key('9');
    ui_key(K_ENTER);
    check_i32("range out-of-bounds error", g_content_error, 1);
    while (g_content_input[0]) ui_key(K_BACKSPACE);
    ui_key('3');
    ui_key(K_ENTER);
    check_i32("range lower accepted", cfg_get_word(0x34), 3);
    check_i32("range upper substage", g_content_substage, 1);
    ui_key('8');
    ui_key(K_ENTER);
    check_i32("range dialog closed", g_content_dialog, 0);
    check_i32("range upper accepted", cfg_get_word(0x3e), 8);
    ui_key(K_SPACE);
    ui_key('1');
    ui_key(K_ENTER);
    ui_key('2');
    ui_key(K_ESC);
    check_i32("range cancel restores lower", cfg_get_word(0x34), 3);
    check_i32("range cancel restores upper", cfg_get_word(0x3e), 8);
    ui_key(K_ESC);
    check_i32("content escape reverts working copy", g_state, ST_OPTIONS);
    check_i32("content backup restored original lower",
              cfg_get_word(0x34), old_lo);
    check_i32("content backup restored original upper",
              cfg_get_word(0x3e), old_hi);

    if (oldcwd[0]) { if (chdir(oldcwd) != 0) { /* ignore */ } }
}

static void test_erase_hof_flow(void)
{
    char oldcwd[512];
    if (!getcwd(oldcwd, sizeof(oldcwd))) oldcwd[0] = 0;
    if (chdir("/tmp/opencode") != 0) { /* ignore */ }

    snprintf(t_case, sizeof(t_case), "erase_hof_flow");
    cfg_set_defaults();
    hof_clear_all();
    hof_insert_mode(0, "Alice", 100);
    hof_insert_mode(0, "Bob", 200);
    HofEntry list[HOF_MAX];
    int count = 0;
    hof_load_mode(0, list, &count);
    check_i32("initial mode0 HOF count", count, 2);

    ui_enter_option_erase();
    check_i32("erase selection state", g_state, ST_OPT_ERASE);
    /* Navigation covers all six modes + Erase ALL Lists. */
    g_opt_sub_sel = 0;
    ui_key(K_UP);
    check_i32("erase list wraps to ALL", g_opt_sub_sel, 6);
    ui_key(K_DOWN);
    check_i32("erase list wraps to mode 0", g_opt_sub_sel, 0);

    /* Selecting a mode opens per-entry deletion screen. */
    ui_key(K_ENTER);
    check_i32("mode erase entry screen", g_state, ST_OPT_ERASE_MODE);
    check_i32("mode erase target mode", g_erase_mode, 0);
    check_i32("mode erase loaded entries", g_erase_entry_count, 2);
    check_i32("mode erase first entry is Bob",
              strcmp(g_erase_entries[0].name, "Bob") == 0, 1);

    /* Delete entry then Escape cancels: original config unchanged. */
    ui_key(K_SPACE);
    check_i32("delete selected decrements working count",
              g_erase_entry_count, 1);
    check_i32("delete shifts next entry into selection",
              strcmp(g_erase_entries[0].name, "Alice") == 0, 1);
    ui_key(K_ESC);
    check_i32("escape returns to erase selection", g_state, ST_OPT_ERASE);
    hof_load_mode(0, list, &count);
    check_i32("escape cancels HOF deletion", count, 2);
    check_i32("escaping leaves original entries",
              strcmp(list[0].name, "Bob") == 0, 1);

    /* Delete one entry and Enter saves to config. */
    ui_key(K_ENTER);
    ui_key(K_DOWN);
    check_i32("move selection to second entry", g_erase_entry_sel, 1);
    ui_key(K_SPACE);
    check_i32("deleted last entry", g_erase_entry_count, 1);
    check_i32("selection clamped after delete", g_erase_entry_sel, 0);
    ui_key(K_ENTER);
    check_i32("enter save returns to erase selection", g_state, ST_OPT_ERASE);
    hof_load_mode(0, list, &count);
    check_i32("saved HOF count after delete", count, 1);
    check_i32("saved remaining entry Bob",
              strcmp(list[0].name, "Bob") == 0, 1);

    /* Empty mode list shows message and returns after any key. */
    g_opt_sub_sel = 1;
    ui_key(K_ENTER);
    check_i32("empty mode opens entry screen", g_state, ST_OPT_ERASE_MODE);
    check_i32("empty mode entry count", g_erase_entry_count, 0);
    ui_key('x');
    check_i32("empty mode key returns selection", g_state, ST_OPT_ERASE);

    /* Erase ALL Lists uses confirmation and default No selection. */
    g_opt_sub_sel = 6;
    ui_key(K_ENTER);
    check_i32("erase all enters confirmation", g_erase_target, 99);
    check_i32("erase all defaults to No", g_erase_all_yes, 0);
    ui_key('n');
    check_i32("erase all n selects No", g_erase_all_yes, 0);
    check_i32("erase all No waits for confirm", g_erase_target, 99);
    ui_key(K_ENTER);
    check_i32("erase all No cancel", g_erase_target, -1);
    hof_load_mode(0, list, &count);
    check_i32("erase all cancel preserves entries", count, 1);
    ui_key(K_ENTER);
    ui_key(K_RIGHT);
    check_i32("erase all right selects No", g_erase_all_yes, 0);
    ui_key(K_LEFT);
    check_i32("erase all left selects Yes", g_erase_all_yes, 1);
    ui_key(K_ENTER);
    check_i32("erase all accepted returns options", g_state, ST_OPTIONS);
    hof_load_mode(0, list, &count);
    check_i32("erase all clears mode0", count, 0);
    hof_load_mode(1, list, &count);
    check_i32("erase all clears mode1", count, 0);

    if (oldcwd[0]) { if (chdir(oldcwd) != 0) { /* ignore */ } }
}

static void test_generic_yesno_prompts(void)
{
    snprintf(t_case, sizeof(t_case), "generic_yesno_prompts");
    cfg_set_defaults();
    ui_init();
    ui_enter_menu();

    /* Play instructions prompt: selection keys only change selection. */
    g_state = ST_MENU_PLAY_PROMPT;
    g_prompt_return = 1; /* No initially */
    ui_key(K_UP);
    check_i32("play prompt up keeps No", g_prompt_return, 1);
    ui_key(K_LEFT);
    check_i32("play prompt left selects Yes", g_prompt_return, 0);
    ui_key(K_DOWN);
    check_i32("play prompt down keeps Yes", g_prompt_return, 0);
    ui_key(K_RIGHT);
    check_i32("play prompt right selects No", g_prompt_return, 1);
    ui_key('y');
    check_i32("play prompt y selects Yes", g_prompt_return, 0);
    check_i32("play prompt y does not confirm",
              g_state, ST_MENU_PLAY_PROMPT);
    ui_key(K_ENTER);
    check_i32("play prompt enter confirms Yes to instructions",
              g_state, ST_INFO);
    check_i32("instructions start page", g_info_start, 6);
    check_i32("instructions page count", g_info_count, 5);

    ui_enter_menu();
    g_state = ST_MENU_PLAY_PROMPT;
    g_prompt_return = 1;
    ui_key(K_ESC);
    check_i32("play prompt escape returns menu", g_state, ST_MENU);

    ui_enter_menu();
    g_state = ST_MENU_PLAY_PROMPT;
    g_prompt_return = 1;
    ui_key('x');
    check_i32("play prompt other key confirms No",
              g_state, ST_MODE_SELECT);

    /* Play-again prompt: initially Yes; N selects No and waits. */
    g_game.selected_mode = 0;
    g_state = ST_PLAY_AGAIN;
    g_prompt_return = 0;
    ui_key(K_UP);
    check_i32("play again up keeps Yes", g_prompt_return, 0);
    ui_key('n');
    check_i32("play again n selects No", g_prompt_return, 1);
    check_i32("play again n does not exit", g_state, ST_PLAY_AGAIN);
    ui_key(K_SPACE);
    check_i32("play again space confirms No to menu", g_state, ST_MENU);

    g_state = ST_PLAY_AGAIN;
    g_prompt_return = 0;
    ui_key(K_ESC);
    check_i32("play again escape returns menu", g_state, ST_MENU);

    g_state = ST_PLAY_AGAIN;
    g_prompt_return = 1;
    ui_key('y');
    check_i32("play again y selects Yes", g_prompt_return, 0);
    check_i32("play again y does not start", g_state, ST_PLAY_AGAIN);
    ui_key(K_ENTER);
    check_i32("play again enter starts game", g_state, ST_GAME);
    /* Complete the blocking board-entry wipe so later game_key checks are
       not ignored by the entry-wipe input gate. */
    for (int i = 0; i < 40; i++) game_update(1);
    gfx_transition_cancel();
    memset(&g_game, 0, sizeof(g_game));
    ui_enter_menu();

    /* In-game quit confirm uses same generic widget and confirms on any
       non-selection key, including Space/letters. */
    g_game.quit_confirm = 1;
    game_key(K_LEFT);
    GameRenderState rs;
    game_get_render_state(&rs);
    check_i32("quit confirm left selects Yes", rs.quit_sel, 1);
    game_key('x');
    check_i32("quit confirm other key accepts Yes", g_game.quit_confirm, 0);
    check_i32("quit confirm yes aborts game", g_game.aborted, 1);
    check_i32("quit confirm yes sets game over", g_game.game_over, 1);

    memset(&g_game, 0, sizeof(g_game));
    g_game.quit_confirm = 1;
    game_key(K_RIGHT);
    game_get_render_state(&rs);
    check_i32("quit confirm right selects No", rs.quit_sel, 2);
    game_key(K_SPACE);
    check_i32("quit confirm space cancels", g_game.quit_confirm, 0);
    check_i32("quit confirm No does not abort", g_game.aborted, 0);

    memset(&g_game, 0, sizeof(g_game));
    g_game.quit_confirm = 1;
    game_key(K_ESC);
    check_i32("quit confirm escape cancels", g_game.quit_confirm, 0);
}

static void test_name_entry_flow(void)
{
    char oldcwd[512];
    if (!getcwd(oldcwd, sizeof(oldcwd))) oldcwd[0] = 0;
    if (chdir("/tmp/opencode") != 0) { /* ignore */ }

    snprintf(t_case, sizeof(t_case), "name_entry_flow");
    cfg_set_defaults();
    hof_clear_all();
    g_game.selected_mode = 0;
    g_game.aborted = 0;
    g_game.score = 100;
    g_state = ST_GAME;
    game_finish_to_ui();
    check_i32("qualifying score opens name entry", g_state, ST_NAME_ENTRY);
    check_i32("first best score message kind", g_name_msg_kind, 2);

    /* Escape on empty input inserts default name and goes to Hall. */
    ui_key(K_ESC);
    check_i32("escape commits and enters Hall", g_state, ST_HALL);
    HofEntry list[HOF_MAX];
    int count = 0;
    hof_load_mode(0, list, &count);
    check_i32("escape inserted default entry", count, 1);
    check_i32("default unknown muncher name",
              strcmp(list[0].name, "The Unknown Muncher") == 0, 1);
    check_i32("default entry score", (int)list[0].score, 100);
    g_ui_wipe_mode = 0;
    gfx_transition_cancel();
    ui_enter_menu();

    /* Non-best qualifier uses normal message; Enter inserts typed name. */
    cfg_set_defaults();
    hof_clear_all();
    hof_insert_mode(0, "High", 500);
    g_game.selected_mode = 0;
    g_game.aborted = 0;
    g_game.score = 100;
    g_state = ST_GAME;
    game_finish_to_ui();
    check_i32("second qualifier name entry", g_state, ST_NAME_ENTRY);
    check_i32("normal qualifier message kind", g_name_msg_kind, 1);
    ui_text_input("Alice");
    ui_key(K_ENTER);
    check_i32("enter commits and enters Hall", g_state, ST_HALL);
    hof_load_mode(0, list, &count);
    check_i32("normal entry inserted", count, 2);
    check_i32("inserted after higher score",
              strcmp(list[1].name, "Alice") == 0, 1);
    g_ui_wipe_mode = 0;
    gfx_transition_cancel();
    ui_enter_menu();

    /* Perfect score uses perfect message variant; empty Enter defaults. */
    cfg_set_defaults();
    hof_clear_all();
    g_game.selected_mode = 0;
    g_game.aborted = 0;
    g_game.score = 1000000u;
    g_state = ST_GAME;
    game_finish_to_ui();
    check_i32("perfect score name entry", g_state, ST_NAME_ENTRY);
    check_i32("perfect score message kind", g_name_msg_kind, 3);
    ui_key(K_ENTER);
    check_i32("empty enter inserts default", g_state, ST_HALL);
    hof_load_mode(0, list, &count);
    check_i32("perfect entry inserted", count, 1);
    check_i32("perfect entry name default",
              strcmp(list[0].name, "The Unknown Muncher") == 0, 1);
    check_i32("perfect entry score", (int)list[0].score, 1000000);
    g_ui_wipe_mode = 0;
    gfx_transition_cancel();
    ui_enter_menu();

    if (oldcwd[0]) { if (chdir(oldcwd) != 0) { /* ignore */ } }
}

int main(void)
{
    test_joystick_mapping();
    test_calibration_thresholds();
    test_password_flow();
    test_erase_hof_flow();
    test_generic_yesno_prompts();
    test_name_entry_flow();
    if (g_failures) {
        fprintf(stderr, "%d/%d checks failed\n", g_failures, g_checks);
        return 1;
    }
    printf("ui tests ok: %d checks matched original joystick/calibration\n",
           g_checks);
    return 0;
}
