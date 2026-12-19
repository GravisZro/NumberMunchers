/* UI/joystick oracle tests.  Includes src/ui.c directly for white-box access
   to the calibration state; platform joystick input is supplied by controllable
   test globals. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <unistd.h>

#include "../src/game.h"
#include "../src/event.h"
#include "orig_vm.h"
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
    cfg_set_byte(0x52, 0x03);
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
                int mask = 0;
                if (ay < 200) mask |= 0x01;
                if (ay > 800) mask |= 0x04;
                if (ax < 200) mask |= 0x08;
                if (ax > 800) mask |= 0x02;
                if (btns & 2) mask |= 0x10;
                if (btns & 1) mask |= 0x20;
                int want = map_orig_key(table[mask]);
                snprintf(t_case, sizeof(t_case), "map_x%d_y%d_b%d",
                         ax, ay, btns);
                int got = joy_key_from_bits(mask);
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
    cfg_set_word(0x86, 200);
    check_i32("uncalibrated joystick", ui_poll_joystick(), 0);
    cfg_set_word(0x86, 200);

    /* Original 0x133b0 button edge state machine: armed buttons return the
       table key on press edge, suppress while held, and re-arm on release. */
    ui_init();
    g_state = ST_MENU;
    cfg_set_byte(0x52, 0x03);
    cfg_set_word(0x86, 200);
    cfg_set_word(0x88, 800);
    cfg_set_word(0x8c, 200);
    cfg_set_word(0x8a, 800);
    t_joy_x = 512; t_joy_y = 512;
    t_joy_buttons[0] = 1; t_joy_buttons[1] = 0;
    check_i32("button0 press returns Space", ui_poll_joystick(), K_SPACE);
    check_i32("button0 held suppressed", ui_poll_joystick(), 0);
    t_joy_buttons[0] = 0;
    check_i32("button0 release consumes poll", ui_poll_joystick(), 0);
    t_joy_buttons[0] = 1;
    check_i32("button0 rearmed press", ui_poll_joystick(), K_SPACE);
    t_joy_buttons[0] = 0;
    ui_poll_joystick();
    t_joy_buttons[1] = 1;
    check_i32("button1 press returns Enter", ui_poll_joystick(), K_ENTER);
    check_i32("button1 held suppressed", ui_poll_joystick(), 0);
    t_joy_buttons[1] = 0;
    ui_poll_joystick();

    /* Direction repeat timing from 0x13483: pending key is staged when the
       tick clock passes next-delay/2, then returned once last >= next. */
    ui_init();
    g_state = ST_MENU;
    cfg_set_byte(0x52, 0x03);
    cfg_set_word(0x86, 200);
    cfg_set_word(0x88, 800);
    cfg_set_word(0x8c, 200);
    cfg_set_word(0x8a, 800);
    t_joy_x = 512; t_joy_y = 0; /* up */
    t_joy_buttons[0] = t_joy_buttons[1] = 0;
    g_ui_orig_ticks = 10;
    check_i32("initial direction staged", ui_poll_joystick(), 0);
    g_ui_orig_ticks = 11;
    check_i32("initial direction emitted", ui_poll_joystick(), K_UP);
    g_ui_orig_ticks = 12;
    check_i32("repeat below half threshold", ui_poll_joystick(), 0);
    g_ui_orig_ticks = 14;
    check_i32("repeat lookup at half+", ui_poll_joystick(), 0);
    g_ui_orig_ticks = 15;
    check_i32("repeat duplicate suppressed", ui_poll_joystick(), 0);
    g_ui_orig_ticks = 16;
    check_i32("repeat emitted at next tick", ui_poll_joystick(), K_UP);
    t_joy_y = 512;
    g_ui_orig_ticks = 20;
    ui_poll_joystick();
    g_ui_orig_ticks = 24;
    ui_poll_joystick();
    check_i32("centered direction returns none", ui_poll_joystick(), 0);
}

static void test_calibration_thresholds(void)
{
    cfg_set_defaults();
    t_joy_present = 1;
    t_joy_x = 512; t_joy_y = 512;
    ui_enter_option_calibrate();
    snprintf(t_case, sizeof(t_case), "calibration");
    check_i32("cal step starts at center when attached", g_cal_step, 0);

    /* Original 0x13050 step 0: Center captures raw axes 0/1. */
    t_joy_x = 500; t_joy_y = 520;
    ui_key(K_SPACE);
    check_i32("center x", g_cal_center_x, 500);
    check_i32("center y", g_cal_center_y, 520);
    check_i32("cal step after center", g_cal_step, 1);

    /* Left (axis 0 low): xlow = center - (center-ax)/2 */
    t_joy_x = 100; t_joy_y = 520;
    ui_key(K_SPACE);
    check_i32("xlow threshold", g_cal_x_low, 500 - ((500 - 100) >> 1));
    check_i32("cal step left", g_cal_step, 2);

    /* Right (axis 0 high): xhigh = center + (ax-center)/2 */
    t_joy_x = 900; t_joy_y = 520;
    ui_key(K_SPACE);
    check_i32("xhigh threshold", g_cal_x_high, 500 + ((900 - 500) >> 1));
    check_i32("cal step right", g_cal_step, 3);

    /* Up (axis 1 low): ylow = center - (center-ay)/2 */
    t_joy_x = 500; t_joy_y = 120;
    ui_key(K_SPACE);
    check_i32("ylow threshold", g_cal_y_low, 520 - ((520 - 120) >> 1));
    check_i32("cal step up", g_cal_step, 4);

    /* Down (axis 1 high): yhigh = center + (ay-center)/2 */
    t_joy_x = 500; t_joy_y = 920;
    ui_key(K_SPACE);
    check_i32("yhigh threshold", g_cal_y_high, 520 + ((920 - 520) >> 1));
    check_i32("cal step down", g_cal_step, 5);

    /* Final ready prompt saves thresholds and returns to Options. */
    ui_key(K_SPACE);
    check_i32("calibration returns options", g_state, ST_OPTIONS);
    check_i32("calibration saved ylow", cfg_get_word(0x86), 320);
    check_i32("calibration saved yhigh", cfg_get_word(0x88), 720);
    check_i32("calibration saved xhigh", cfg_get_word(0x8a), 700);
    check_i32("calibration saved xlow", cfg_get_word(0x8c), 300);

    /* Not-present starts at the attach prompt and waits for a key. */
    t_joy_present = 0;
    ui_enter_option_calibrate();
    check_i32("not attached starts attach prompt", g_cal_step, -1);
    ui_key(K_SPACE);
    check_i32("still detached stays attach", g_cal_step, -1);
    t_joy_present = 1;
    ui_key(K_SPACE);
    check_i32("attached key advances to center", g_cal_step, 0);
    g_state = ST_MENU;

    /* 0x13244 three-sample probe: axis-0 zero fails; success sets
       provisional sum +/- sum/4 thresholds. */
    cfg_set_defaults();
    t_joy_present = 1;
    t_joy_x = 0; t_joy_y = 500;
    ui_enter_option_calibrate();
    check_i32("probe rejects zero axis0 sample", g_cal_step, -1);
    t_joy_x = 100; t_joy_y = 200;
    ui_key(K_SPACE);
    check_i32("probe retry starts center", g_cal_step, 0);
    check_i32("provisional x low", g_cal_x_low, 225);
    check_i32("provisional x high", g_cal_x_high, 375);
    check_i32("provisional y low", g_cal_y_low, 450);
    check_i32("provisional y high", g_cal_y_high, 750);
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
    ui_key(K_BACKSPACE);
    check_i32("content error modal ignores non-dismiss key",
              g_content_error == 1 && g_content_input[0] != 0, 1);
    ui_key(K_SPACE);
    check_i32("content error modal dismissed", g_content_error, 0);
    check_i32("content error modal clears input", g_content_input[0], 0);
    ui_key('3');
    ui_key(K_ENTER);
    check_i32("range lower accepted only after both inputs", cfg_get_word(0x34), old_lo);
    check_i32("range upper substage", g_content_substage, 1);
    ui_key('8');
    ui_key(K_ENTER);
    check_i32("range dialog closed", g_content_dialog, 0);
    check_i32("range lower accepted", cfg_get_word(0x34), 3);
    check_i32("range upper accepted", cfg_get_word(0x3e), 8);
    /* Lower/upper range validation uses DS:0x2026 allowed bounds and only
       commits after both values are valid; low>upper shows an error and
       returns to the lower input without changing cfg. */
    ui_key(K_SPACE);
    ui_key('1');
    ui_key(K_ENTER); /* row0 allowed range 2..20 -> reject 1 */
    check_i32("row0 low below allowable error", g_content_error, 1);
    ui_key(K_SPACE);
    check_i32("row0 low error clears input", g_content_input[0], 0);
    ui_key('1');
    ui_key('5');
    ui_key(K_ENTER);
    check_i32("row0 valid low moves to high", g_content_substage, 1);
    ui_key('1');
    ui_key('0');
    ui_key(K_ENTER);
    check_i32("low>upper error", g_content_error, 2);
    check_i32("low>upper leaves cfg untouched",
              cfg_get_word(0x34) == 3 && cfg_get_word(0x3e) == 8, 1);
    ui_key(K_SPACE);
    check_i32("low>upper dismiss clears error", g_content_error, 0);
    check_i32("low>upper restarts at low", g_content_substage, 0);
    check_i32("low>upper clears input", g_content_input[0], 0);
    ui_key('2');
    ui_key(K_ENTER);
    ui_key('9');
    ui_key(K_ENTER);
    check_i32("valid pair commits lower", cfg_get_word(0x34), 2);
    check_i32("valid pair commits upper", cfg_get_word(0x3e), 9);
    ui_key(K_SPACE);
    ui_key('4');
    ui_key(K_ENTER);
    ui_key('6');
    ui_key(K_ESC);
    check_i32("range cancel restores lower",
              cfg_get_word(0x34), 2);
    check_i32("range cancel restores upper",
              cfg_get_word(0x3e), 9);

    /* Operations dialog: all-off Enter shows the error modal; only
       Space/Enter/Esc dismiss, leaving the dialog open and editable. */
    for (int k = 0; k < 4; k++) cfg_set_byte(0x4a + k, 0);
    g_content_row = 3;
    g_content_col = 3;
    ui_key(K_SPACE);
    check_i32("ops dialog open", g_content_dialog, 3);
    ui_key(K_ENTER);
    check_i32("ops all-off error", g_content_error, 1);
    ui_key('x');
    check_i32("ops error modal ignores other key", g_content_error, 1);
    ui_key(K_SPACE);
    check_i32("ops error dismissed", g_content_error, 0);
    check_i32("ops dialog stays open", g_content_dialog, 3);
    ui_key(K_SPACE);
    check_i32("ops toggle enables selected row", cfg_get_byte(0x4a), 1);
    check_i32("ops space clears error", g_content_error, 0);
    ui_key(K_ESC);
    check_i32("ops escape restores mask", cfg_get_byte(0x4a), 0);
    check_i32("ops escape closes dialog", g_content_dialog, 0);

    ui_key(K_ESC);
    check_i32("content escape reverts working copy", g_state, ST_OPTIONS);
    check_i32("content backup restored original lower",
              cfg_get_word(0x34), old_lo);
    check_i32("content backup restored original upper",
              cfg_get_word(0x3e), old_hi);

    /* Content table mouse uses select-then-activate: clicking another cell
       moves the selection only; clicking the selected cell activates it. */
    ui_enter_option_content();
    check_i32("content mouse starts row0 col0",
              g_content_row == 0 && g_content_col == 0, 1);
    int old_use = cfg_get_byte(0x28 + 1);
    ui_mouse_click(105, 60 + 1 * 16); /* row1 col0, different cell */
    check_i32("content mouse selects row1 col0",
              g_content_row == 1 && g_content_col == 0, 1);
    check_i32("content mouse first click does not activate",
              cfg_get_byte(0x28 + 1), old_use);
    ui_mouse_click(105, 60 + 1 * 16); /* selected cell activates Space */
    check_i32("content mouse second click toggles use",
              cfg_get_byte(0x28 + 1), !old_use);
    /* Mouse in operations dialog: other row selects, selected row toggles. */
    for (int k = 0; k < 4; k++) cfg_set_byte(0x4a + k, 0);
    g_content_row = 3;
    g_content_col = 3;
    ui_key(K_SPACE);
    check_i32("ops mouse dialog open", g_content_dialog, 3);
    ui_mouse_click(210, 49 + 2 * 24);
    check_i32("ops mouse selects row2", g_content_ops_row, 2);
    check_i32("ops mouse first click does not toggle",
              cfg_get_byte(0x4a + 2), 0);
    ui_mouse_click(210, 49 + 2 * 24);
    check_i32("ops mouse second click toggles row2",
              cfg_get_byte(0x4a + 2), 1);
    /* Space/mouse may toggle the last operation off; validation only occurs
       when Enter accepts the dialog (original 0x145ac). */
    ui_mouse_click(210, 49 + 2 * 24);
    check_i32("ops mouse toggling last off does not error",
              g_content_error, 0);
    ui_key(K_ENTER);
    check_i32("ops enter with none enabled shows error", g_content_error, 1);
    ui_mouse_click(210, 49 + 2 * 24);
    check_i32("ops mouse click dismisses error modal",
              g_content_error, 0);
    ui_key(K_ESC);
    check_i32("ops mouse escape restores mask", cfg_get_byte(0x4a + 2), 0);
    check_i32("ops mouse escape closes dialog", g_content_dialog, 0);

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

    /* Mouse in per-entry erase screen uses generic select-then-activate:
       clicking the other entry selects it; clicking selected accepts/saves. */
    cfg_set_defaults();
    hof_clear_all();
    hof_insert_mode(0, "Alice", 100);
    hof_insert_mode(0, "Bob", 200);
    ui_enter_option_erase();
    ui_key(K_ENTER); /* open mode 0 erase screen, selection 0 */
    ui_mouse_click(80, ERASE_ENTRY_Y0 + ERASE_ENTRY_STEP);
    check_i32("erase mouse selects second entry", g_erase_entry_sel, 1);
    check_i32("erase mouse first click stays in screen",
              g_state, ST_OPT_ERASE_MODE);
    ui_mouse_click(80, ERASE_ENTRY_Y0 + ERASE_ENTRY_STEP);
    check_i32("erase mouse second click accepts and returns",
              g_state, ST_OPT_ERASE);
    hof_load_mode(0, list, &count);
    check_i32("erase mouse accept preserves entries", count, 2);
    /* Restore the single-entry state expected by the remaining flow checks. */
    hof_clear_all();
    hof_insert_mode(0, "Bob", 200);

    /* Empty mode list shows message and returns after any key. */
    g_opt_sub_sel = 1;
    ui_key(K_ENTER);
    check_i32("empty mode opens entry screen", g_state, ST_OPT_ERASE_MODE);
    check_i32("empty mode entry count", g_erase_entry_count, 0);
    ui_key('x');
    check_i32("empty mode ignores non-dismiss key", g_state, ST_OPT_ERASE_MODE);
    ui_key(K_SPACE);
    check_i32("empty mode space returns selection", g_state, ST_OPT_ERASE);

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

    /* Deleting the last entry shows the post-delete DS:0x801 wait:
       Space/left click ignored, Enter saves the empty list, Esc cancels. */
    cfg_set_defaults();
    hof_clear_all();
    hof_insert_mode(0, "Solo", 100);
    ui_enter_option_erase();
    ui_key(K_ENTER);
    ui_key(K_SPACE); /* delete last entry */
    check_i32("last entry deletion leaves working count zero",
              g_erase_entry_count, 0);
    check_i32("post-delete empty flag set", g_erase_empty_after_delete, 1);
    ui_key(K_SPACE);
    check_i32("post-delete space ignored", g_state, ST_OPT_ERASE_MODE);
    ui_key(K_ESC);
    check_i32("post-delete escape returns", g_state, ST_OPT_ERASE);
    hof_load_mode(0, list, &count);
    check_i32("post-delete escape cancels deletion", count, 1);

    ui_key(K_ENTER);
    ui_key(K_SPACE); /* delete last again */
    ui_key(K_ENTER); /* accept empty list */
    check_i32("post-delete enter returns", g_state, ST_OPT_ERASE);
    hof_load_mode(0, list, &count);
    check_i32("post-delete enter saves empty list", count, 0);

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
    check_i32("play prompt other key confirms No to mode select",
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

    /* In-game quit confirm mouse uses generic select-then-activate: clicking
       the non-selected choice only selects it; clicking the selected choice
       activates it. */
    memset(&g_game, 0, sizeof(g_game));
    g_game.quit_confirm = 1;
    GameRenderState mrs;
    game_key(K_RIGHT); /* default selection No */
    game_mouse_click(130, 114);
    game_get_render_state(&mrs);
    check_i32("quit mouse click Yes selects Yes", mrs.quit_sel, 1);
    check_i32("quit mouse click Yes does not confirm", g_game.quit_confirm, 1);
    game_mouse_click(130, 114);
    check_i32("quit mouse click selected Yes confirms", g_game.quit_confirm, 0);
    check_i32("quit mouse Yes aborts game", g_game.aborted, 1);
    check_i32("quit mouse Yes sets game over", g_game.game_over, 1);

    memset(&g_game, 0, sizeof(g_game));
    g_game.quit_confirm = 1;
    game_key(K_LEFT); /* select Yes */
    game_mouse_click(178, 114);
    game_get_render_state(&mrs);
    check_i32("quit mouse click No selects No", mrs.quit_sel, 2);
    check_i32("quit mouse click No does not confirm", g_game.quit_confirm, 1);
    game_mouse_click(178, 114);
    check_i32("quit mouse click selected No confirms", g_game.quit_confirm, 0);
    check_i32("quit mouse No keeps game", g_game.aborted, 0);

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

static void test_hall_wait_and_erase_confirm(void)
{
    snprintf(t_case, sizeof(t_case), "hall_wait_erase_confirm");
    cfg_set_defaults();
    ui_init();
    ui_enter_menu();
    ui_enter_hof_select();
    /* HOF selection invokes Hall with the original arg 7 wait_space mode. */
    g_hof_sel = 0;
    ui_key(K_ENTER);
    check_i32("hof select opens Hall", g_state, ST_HALL);
    check_i32("hall wait_space flag", g_hall_wait_space, 7);
    check_i32("hall entry does not start wipe", gfx_transition_active(), 0);
    ui_key('x');
    check_i32("hall wait space ignores other key", g_state, ST_HALL);
    ui_key(K_SPACE);
    check_i32("hall wait space exits to menu", g_state, ST_MENU);
    check_i32("hall wait returns menu", g_hall_return, ST_MENU);

    /* Erase-ALL generic widget confirms on any non-selection key and
       Up/Down do not change the selection. */
    ui_enter_option_erase();
    g_opt_sub_sel = 6;
    ui_key(K_ENTER);
    check_i32("erase all open", g_erase_target, 99);
    ui_key(K_LEFT);
    check_i32("erase all left selects yes", g_erase_all_yes, 1);
    ui_key(K_UP);
    check_i32("erase all up keeps yes", g_erase_all_yes, 1);
    ui_key(K_DOWN);
    check_i32("erase all down keeps yes", g_erase_all_yes, 1);
    ui_key('x');
    check_i32("erase all other key confirms yes", g_state, ST_OPTIONS);
    check_i32("erase all reset after confirm", g_erase_target, -1);
}

static void test_list_menu_inputs(void)
{
    snprintf(t_case, sizeof(t_case), "list_menu_inputs");
    cfg_set_defaults();
    ui_init();
    ui_enter_menu();
    check_i32("menu initial selection", g_menu_sel, 1);
    ui_key(K_LEFT);
    check_i32("menu left wraps to last", g_menu_sel, 5);
    ui_key(K_RIGHT);
    check_i32("menu right wraps to first", g_menu_sel, 1);
    ui_key(K_END);
    check_i32("menu end selects last", g_menu_sel, 5);
    ui_key(K_HOME);
    check_i32("menu home selects first", g_menu_sel, 1);
    ui_key('3');
    check_i32("menu digit selects item 3", g_menu_sel, 3);
    check_i32("menu digit does not activate", g_state, ST_MENU);
    ui_key('0');
    check_i32("menu digit 0 ignored for 5-item list", g_menu_sel, 3);
    check_i32("menu digit 0 does not activate", g_state, ST_MENU);

    ui_enter_options();
    ui_key(K_END);
    check_i32("options end selects last", g_opt_sel, 6);
    ui_key(K_LEFT);
    check_i32("options left decrements", g_opt_sel, 5);
    ui_key(K_RIGHT);
    check_i32("options right increments", g_opt_sel, 6);
    ui_key(K_HOME);
    check_i32("options home selects first", g_opt_sel, 1);
    ui_key('4');
    check_i32("options digit selects item 4", g_opt_sel, 4);

    cfg_set_defaults();
    ui_enter_option_difficulty();
    ui_key(K_END);
    check_i32("difficulty end selects item 11", g_opt_sub_sel, 10);
    ui_key(K_HOME);
    check_i32("difficulty home selects item 1", g_opt_sub_sel, 0);
    ui_key('5');
    check_i32("difficulty digit selects item 5", g_opt_sub_sel, 4);
    ui_key(K_RIGHT);
    check_i32("difficulty right incremented", g_opt_sub_sel, 5);
    ui_key(K_LEFT);
    check_i32("difficulty left decremented", g_opt_sub_sel, 4);

    ui_enter_mode_select(0);
    int mc = g_mode_count;
    ui_key(K_END);
    check_i32("mode select end last", g_mode_sel, mc - 1);
    ui_key(K_HOME);
    check_i32("mode select home first", g_mode_sel, 0);
    if (mc >= 2) {
        ui_key('2');
        check_i32("mode select digit 2 selects second", g_mode_sel, 1);
        check_i32("mode select digit does not start game", g_state, ST_MODE_SELECT);
    }
    ui_enter_hof_select();
    ui_key(K_END);
    check_i32("hof select end last", g_hof_sel, mc - 1);
    ui_key('1');
    check_i32("hof select digit 1 selects first", g_hof_sel, 0);

    ui_enter_option_erase();
    ui_key(K_END);
    check_i32("erase select end chooses ALL", g_opt_sub_sel, 6);
    ui_key(K_HOME);
    check_i32("erase select home chooses first", g_opt_sub_sel, 0);
    ui_key('7');
    check_i32("erase select digit 7 chooses ALL", g_opt_sub_sel, 6);
}

static int g_obs_events[16], g_obs_count;
static void test_sound_obs(int stream, int delay_ms, int kind)
{
    (void)delay_ms; (void)kind;
    if (g_obs_count < 16) g_obs_events[g_obs_count++] = stream;
}

static void test_title_intro_sound_events(void)
{
    snprintf(t_case, sizeof(t_case), "title_intro_sound_events");
    cfg_set_defaults();
    ui_init();
    g_last_draw_state = (AppState)-1;
    g_ui_wipe_mode = 0;
    gfx_transition_cancel();
    g_ui_trans_accum = 0.0;
    ui_draw(); /* establish version screen as previous frame */
    g_obs_count = 0;
    sound_set_event_observer(test_sound_obs);
    ui_key(K_SPACE); /* key during synchronous logo animation is deferred */
    check_i32("version key does not skip animation", g_state, ST_VERSION);
    ui_update(1.0); /* finish all 41 animation stages */
    ui_update(1.0 / 60.0); /* deferred key enters title */
    check_i32("version key enters title", g_state, ST_TITLE);
    check_i32("version key starts title wipe", gfx_transition_active(), 1);
    for (int i = 0; i < 120 && g_obs_count < 2; i++) {
        ui_update(1.0 / 60.0);
        ui_draw();
    }
    sound_set_event_observer(NULL);
    check_i32("title action submitted two sound events", g_obs_count, 2);
    if (g_obs_count >= 2) {
        check_i32("title action sound 12 first", g_obs_events[0], 12);
        check_i32("title intro sound 13 second", g_obs_events[1], 13);
    }
    check_i32("title state after wipes", g_state, ST_TITLE);
    g_ui_wipe_mode = 0;
    gfx_transition_cancel();
}

static void test_mouse_widget_selection(void)
{
    snprintf(t_case, sizeof(t_case), "mouse_widget_selection");
    cfg_set_defaults();
    ui_init();
    ui_enter_menu();
    /* Clicking a different main-menu row selects it only (original generic
       0xd430 list widget 0xfb path); clicking the selected row activates. */
    ui_mouse_click(80, 91 + 2 * 11);
    check_i32("mouse selects second menu row", g_menu_sel, 3);
    check_i32("first click does not activate", g_state, ST_MENU);
    ui_mouse_click(80, 91 + 2 * 11);
    check_i32("second click on selected row opens info", g_state, ST_INFO);

    ui_enter_menu();
    g_menu_sel = 1;
    ui_mouse_click(80, 91);
    check_i32("click on already-selected row activates",
              g_state, ST_MENU_PLAY_PROMPT);

    /* Yes/No widget: clicking initial No activates; clicking Yes selects. */
    g_prompt_return = 1;
    ui_mouse_click(180, 108);
    check_i32("click selected No confirms No to mode select",
              g_state, ST_MODE_SELECT);
    ui_enter_menu();
    g_state = ST_MENU_PLAY_PROMPT;
    g_prompt_return = 1;
    ui_mouse_click(130, 108);
    check_i32("click Yes selects", g_prompt_return, 0);
    check_i32("click Yes does not confirm", g_state, ST_MENU_PLAY_PROMPT);
    ui_mouse_click(130, 108);
    check_i32("click selected Yes confirms", g_state, ST_INFO);
    ui_enter_menu();
}

static int map_orig_ret_key(uint8_t code)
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

/* Oracle test for the original 0x133b0 joystick poller (segment 0x1305,
   offset 0x360) executed under Unicorn.  Port I/O helpers 0x131cb/0x131f2
   are replaced with stubs reading test values from scratch DGROUP, while the
   clock 0x87c reads CS:3e3 as in the other VM oracle tests. */
static void test_joystick_orig_oracle(void)
{
    OrigVm *vm = orig_vm_open(NM_ORIGINAL_EXE);
    if (!vm) {
        fprintf(stderr, "ui tests: cannot load original executable\n");
        exit(2);
    }
    /* 0x131cb(button): AL = DS:[0x7000 + button] */
    static const uint8_t btn_stub[] = {
        0x55, 0x89, 0xe5,             /* push bp; mov bp,sp */
        0x8b, 0x5e, 0x06,             /* mov bx,[bp+6] */
        0x8a, 0x87, 0x00, 0x70,       /* mov al,[bx+0x7000] */
        0x30, 0xe4,                   /* xor ah,ah */
        0x5d, 0xcb                    /* pop bp; retf */
    };
    orig_vm_write(vm, 0x131cbu, btn_stub, sizeof(btn_stub));
    /* 0x131f2(axis): AX = DS:[0x7002 + axis*2] */
    static const uint8_t axis_stub[] = {
        0x55, 0x89, 0xe5,
        0x8b, 0x5e, 0x06,
        0xd1, 0xe3,                   /* shl bx,1 */
        0x8b, 0x87, 0x02, 0x70,
        0x5d, 0xcb
    };
    orig_vm_write(vm, 0x131f2u, axis_stub, sizeof(axis_stub));

    const int ylow = 200, yhigh = 800, xlow = 200, xhigh = 800;
    orig_vm_ds_write8(vm, 0x5aaa, 3);      /* enabled + calibrated */
    orig_vm_ds_write8(vm, 0x17fe, 1);      /* ready */
    orig_vm_ds_write8(vm, 0x1800, 1);      /* repeat enabled flag */
    orig_vm_ds_write8(vm, 0x183c, 1);      /* button0 armed */
    orig_vm_ds_write8(vm, 0x183e, 0);
    orig_vm_ds_write8(vm, 0x1840, 1);      /* button1 armed */
    orig_vm_ds_write8(vm, 0x1842, 0);
    orig_vm_ds_write16(vm, 0x17fc, 4);     /* repeat delay */
    orig_vm_ds_write16(vm, 0x61e2, ylow);
    orig_vm_ds_write16(vm, 0x61e4, yhigh);
    orig_vm_ds_write16(vm, 0x61e6, xlow);
    orig_vm_ds_write16(vm, 0x61e8, xhigh);
    orig_vm_ds_write16(vm, 0x61d8, 0);
    orig_vm_ds_write16(vm, 0x1802, 0);
    orig_vm_ds_write8(vm, 0x183c, 1);
    orig_vm_write16(vm, 0x61da, 0); orig_vm_write16(vm, 0x61dc, 0);
    orig_vm_write16(vm, 0x61de, 0); orig_vm_write16(vm, 0x61e0, 0);

    cfg_set_defaults();
    ui_init();
    g_state = ST_MENU;
    cfg_set_byte(0x52, 0x03);
    cfg_set_word(0x86, ylow);
    cfg_set_word(0x88, yhigh);
    cfg_set_word(0x8c, xlow);
    cfg_set_word(0x8a, xhigh);
    t_joy_present = 1;

    snprintf(t_case, sizeof(t_case), "joystick_orig_oracle");
    int checks = 0, fails = 0;
    static const struct { int tick, ax, ay, b0, b1; } seq[] = {
        { 0, 512, 512, 0, 0 },
        { 1, 512, 0, 0, 0 }, { 2, 512, 0, 0, 0 }, { 3, 512, 0, 0, 0 },
        { 4, 512, 0, 0, 0 }, { 5, 512, 0, 0, 0 }, { 6, 512, 0, 0, 0 },
        { 7, 512, 0, 0, 0 }, { 8, 512, 0, 0, 0 }, { 10, 512, 0, 0, 0 },
        { 12, 512, 0, 0, 0 }, { 14, 512, 0, 0, 0 }, { 16, 512, 0, 0, 0 },
        { 18, 512, 0, 0, 0 }, { 20, 512, 0, 0, 0 }, { 22, 512, 0, 0, 0 },
        { 23, 900, 512, 0, 0 }, { 24, 900, 512, 0, 0 }, { 25, 900, 512, 0, 0 },
        { 26, 900, 512, 0, 0 }, { 27, 900, 512, 0, 0 }, { 28, 900, 512, 0, 0 },
        { 29, 512, 900, 0, 0 }, { 30, 512, 900, 0, 0 }, { 31, 512, 900, 0, 0 },
        { 32, 512, 900, 0, 0 }, { 33, 512, 900, 0, 0 }, { 34, 512, 900, 0, 0 },
        { 35, 512, 512, 1, 0 }, { 36, 512, 512, 1, 0 }, { 37, 512, 512, 0, 0 },
        { 38, 512, 512, 0, 0 }, { 39, 512, 512, 1, 0 }, { 40, 512, 512, 0, 0 },
        { 41, 512, 512, 0, 1 }, { 42, 512, 512, 0, 1 }, { 43, 512, 512, 0, 0 },
        { 44, 512, 512, 1, 1 }, { 45, 512, 512, 0, 0 },
        { 46, 100, 100, 0, 0 }, { 47, 100, 100, 0, 0 },
        { 48, 100, 100, 0, 0 }, { 49, 100, 100, 0, 0 },
        { 50, 100, 100, 0, 0 }, { 51, 100, 100, 0, 0 },
        { 52, 100, 100, 0, 0 }, { 53, 100, 100, 0, 0 },
        { 54, 512, 512, 0, 0 }, { 55, 512, 512, 0, 0 }
    };
    for (size_t i = 0; i < sizeof(seq) / sizeof(seq[0]); i++) {
        const int tick = seq[i].tick, ax = seq[i].ax, ay = seq[i].ay;
        const int b0 = seq[i].b0, b1 = seq[i].b1;
        orig_vm_ds_write8(vm, 0x7000, (uint8_t)b0);
        orig_vm_ds_write8(vm, 0x7001, (uint8_t)b1);
        orig_vm_ds_write16(vm, 0x7002, (uint16_t)ax);
        orig_vm_ds_write16(vm, 0x7004, (uint16_t)ay);
        /* 0x87c returns DX=[3e3] (high) : AX=[3e5] (low). */
        orig_vm_write16(vm, 0x3e3, 0);
        orig_vm_write16(vm, 0x3e5, (uint16_t)tick);
        uint16_t oax = 0;
        if (orig_vm_call(vm, 0x1305u, 0x360u, NULL, 0, &oax, NULL) != 0) {
            fprintf(stderr, "ui tests: original joystick poll failed\n");
            exit(2);
        }
        int want = map_orig_ret_key((uint8_t)oax);
        t_joy_x = ax; t_joy_y = ay;
        t_joy_buttons[0] = b0; t_joy_buttons[1] = b1;
        g_ui_orig_ticks = (uint32_t)tick;
        int got = ui_poll_joystick();
        checks++;
        if (got != want) {
            fails++;
            fprintf(stderr, "FAIL [joystick_orig_oracle] step %zu tick %d key got %x want %x\n",
                    i, tick, got, want);
        }
        uint32_t o_last = (uint32_t)orig_vm_ds16(vm, 0x61da) |
                          ((uint32_t)orig_vm_ds16(vm, 0x61dc) << 16);
        uint32_t o_next = (uint32_t)orig_vm_ds16(vm, 0x61de) |
                          ((uint32_t)orig_vm_ds16(vm, 0x61e0) << 16);
        if (o_last != g_joy_last_time || o_next != g_joy_next_time ||
            (int)orig_vm_ds8(vm, 0x183c) != g_joy_btn0_armed ||
            (int)orig_vm_ds8(vm, 0x183e) != g_joy_btn0_hold ||
            (int)orig_vm_ds8(vm, 0x1840) != g_joy_btn1_armed ||
            (int)orig_vm_ds8(vm, 0x1842) != g_joy_btn1_hold ||
            map_orig_ret_key(orig_vm_ds8(vm, 0x1802)) != g_joy_pending_key ||
            map_orig_ret_key(orig_vm_ds8(vm, 0x61d8)) != g_joy_last_key) {
            fails++;
            fprintf(stderr, "FAIL [joystick_orig_oracle] state step %zu tick %d: "
                    "last %u/%u next %u/%u btns %u%u%u%u/%d%d%d%d pending %x/%x lastk %x/%x\n",
                    i, tick, o_last, g_joy_last_time, o_next, g_joy_next_time,
                    orig_vm_ds8(vm,0x183c), orig_vm_ds8(vm,0x183e),
                    orig_vm_ds8(vm,0x1840), orig_vm_ds8(vm,0x1842),
                    g_joy_btn0_armed, g_joy_btn0_hold,
                    g_joy_btn1_armed, g_joy_btn1_hold,
                    map_orig_ret_key(orig_vm_ds8(vm,0x1802)), g_joy_pending_key,
                    map_orig_ret_key(orig_vm_ds8(vm,0x61d8)), g_joy_last_key);
        }
        g_checks++;
        if (fails) g_failures++;
    }
    orig_vm_close(vm);
    if (fails) fprintf(stderr, "joystick oracle failed %d/%d\n", fails, checks);
    else printf("joystick oracle: %d timed state steps matched original 0x133b0\n", checks);
}

static void test_save_error_dialog_overlay(void)
{
    snprintf(t_case, sizeof(t_case), "save_error_dialog_overlay");
    cfg_set_defaults();
    ui_init();
    ui_enter_menu();
    g_cfg_save_error = 1;
    gfx_clear(0);
    ui_draw();
    check_i32("save error dialog draws white border",
              g_fb[65 * SCREEN_W + 60], 3);
    check_i32("save error dialog fills interior black",
              g_fb[66 * SCREEN_W + 61], 0);
    int has_text = 0;
    for (int yy = 72; yy < 80; yy++)
        for (int xx = 68; xx < 200; xx++)
            if (g_fb[yy * SCREEN_W + xx] == 3) has_text = 1;
    check_i32("save error dialog draws first text line", has_text, 1);
    ui_key('x');
    check_i32("save error dialog key clears error flag", g_cfg_save_error, 0);
    check_i32("save error dialog key does not change state", g_state, ST_MENU);
    gfx_clear(0);
    ui_draw();
    int still_has_text = 0;
    for (int yy = 72; yy < 80; yy++)
        for (int xx = 68; xx < 200; xx++)
            if (g_fb[yy * SCREEN_W + xx] == 3) still_has_text = 1;
    check_i32("save error dialog gone after dismissal",
              (g_fb[65 * SCREEN_W + 60] != 3 ||
               g_fb[66 * SCREEN_W + 61] != 0) && !still_has_text, 1);
}

static void test_audit_regressions(void)
{
    snprintf(t_case, sizeof(t_case), "audit_regressions");

    /* Menu / Options selection preservation across their sub-screens. */
    cfg_set_defaults();
    ui_init();
    ui_enter_menu();
    g_menu_sel = 4;
    cfg_set_byte(0x153, 0);
    ui_key(K_ENTER);
    check_i32("menu options opens", g_state, ST_OPTIONS);
    g_opt_sel = 3;
    ui_enter_option_erase();
    g_opt_sub_sel = 2;
    ui_key(K_ESC);
    check_i32("erase escape returns options", g_state, ST_OPTIONS);
    check_i32("options selection preserved", g_opt_sel, 3);
    ui_key(K_ESC);
    check_i32("options escape returns menu", g_state, ST_MENU);
    check_i32("menu selection preserved", g_menu_sel, 4);

    ui_enter_menu();
    g_menu_sel = 2;
    ui_key(K_ENTER);
    check_i32("hall select opens", g_state, ST_HOF_SELECT);
    ui_key(K_ESC);
    check_i32("hall select escape returns menu", g_state, ST_MENU);
    check_i32("hall select preserves menu item", g_menu_sel, 2);

    /* Last mode selected is remembered by the mode select screen. */
    cfg_set_defaults();
    ui_init();
    ui_enter_mode_select(0);
    check_i32("mode select has enabled modes", g_mode_count > 0, 1);
    if (g_mode_count > 0) {
        int pick_idx = g_mode_count - 1;
        int pick_mode = g_mode_list[pick_idx];
        g_mode_sel = pick_idx;
        ui_key(K_ENTER);
        check_i32("mode select remembers choice", g_last_selected_mode, pick_mode);
        g_state = ST_MENU_PLAY_PROMPT;
        g_prompt_return = 1;
        ui_key(K_ENTER);
        check_i32("reopened mode select state", g_state, ST_MODE_SELECT);
        int want_sel = 0;
        for (int i = 0; i < g_mode_count; i++)
            if (g_mode_list[i] == pick_mode) { want_sel = i; break; }
        check_i32("reopened mode select uses last mode", g_mode_sel, want_sel);
    }

    /* Text editing: Left deletes last char, Home clears whole field. */
    cfg_set_defaults();
    ui_init();
    ui_enter_name_entry();
    ui_text_input("Bob");
    ui_key(K_LEFT);
    check_i32("name left deletes last", strcmp(g_name_input, "Bo") == 0, 1);
    ui_key(K_HOME);
    check_i32("name home clears", g_name_len == 0 && g_name_input[0] == 0, 1);
    ui_enter_option_password();
    ui_text_input("abc");
    ui_key(K_HOME);
    check_i32("password editor home clears", g_pw_draft[0] == 0, 1);
    cfg_set_byte(0x153, 'x');
    g_cfg[0x154] = 0;
    ui_enter_option_password_prompt();
    ui_text_input("ab");
    ui_key(K_HOME);
    check_i32("password prompt home clears", g_pw_attempt[0] == 0, 1);

    /* Empty numeric-input Enter is ignored (minimum length 1), not an error. */
    cfg_set_defaults();
    ui_init();
    ui_enter_option_content();
    g_content_row = 0;
    g_content_col = 1;
    ui_key(K_SPACE);
    check_i32("range dialog opens", g_content_dialog, 1);
    ui_key(K_ENTER);
    check_i32("empty range enter ignored", g_content_error, 0);
    check_i32("empty range enter keeps input stage", g_content_substage, 0);
    ui_key('1'); ui_key('2');
    check_i32("range input digits", strcmp(g_content_input, "12") == 0, 1);
    ui_key(K_LEFT);
    check_i32("range left deletes last", strcmp(g_content_input, "1") == 0, 1);
    ui_key(K_HOME);
    check_i32("range home clears", g_content_input[0] == 0, 1);
    ui_key(K_ESC);

    /* Enter with no games enabled shows the no-games modal and stays. */
    cfg_set_defaults();
    ui_enter_option_content();
    for (int k = 0; k < 5; k++) cfg_set_byte(0x28 + k, 0);
    ui_key(K_ENTER);
    check_i32("no games enter blocked", g_state, ST_OPT_CONTENT);
    check_i32("no games error kind", g_content_error, 3);
    ui_key(K_SPACE);
    check_i32("no games modal dismissed", g_content_error, 0);

    /* Set Content navigation skips inactive cells per mask table. */
    cfg_set_defaults();
    ui_enter_option_content();
    g_content_row = 1;
    g_content_col = 2; /* Factors / Sequence active */
    ui_key(K_DOWN);
    check_i32("sequence down skips Primes row", g_content_row, 3);
    g_content_row = 0;
    g_content_col = 3; /* Multiples / Other active */
    ui_key(K_DOWN);
    check_i32("other down skips inactive rows", g_content_row, 3);
    g_content_row = 2;
    g_content_col = 1; /* Primes / Range active */
    ui_key(K_RIGHT);
    check_i32("right skips inactive Primes columns", g_content_col, 0);
    ui_key(K_LEFT);
    check_i32("left wraps to active Primes Range", g_content_col, 1);

    /* Title key exit uses the 15-tick wait (16 transitions) before menu. */
    cfg_set_defaults();
    ui_init();
    ui_enter_title();
    g_ui_wipe_mode = 0;
    gfx_transition_cancel();
    ui_key(K_SPACE);
    check_i32("title exit holds title state", g_state, ST_TITLE);
    ui_update(0.5);
    check_i32("title exit still held at 0.5s", g_state, ST_TITLE);
    ui_update(0.06);
    check_i32("title exit reaches menu after wait", g_state, ST_MENU);
    check_i32("title fresh menu selection", g_menu_sel, 1);

    /* Demo key exit holds the demo for the same wait before menu. */
    cfg_set_defaults();
    ui_init();
    nm_seed_rng(1234);
    g_state = ST_GAME;
    game_start_demo();
    for (int i = 0; i < 80; i++) game_update(1);
    game_key(K_SPACE);
    check_i32("demo exit still active during wait", game_attract_active(), 1);
    check_i32("demo exit still game state", g_state, ST_GAME);
    for (int i = 0; i < 80 && game_attract_active(); i++) game_update(1);
    check_i32("demo exit completes", game_attract_active(), 0);
    check_i32("demo exit reaches menu", g_state, ST_MENU);

    /* Pausing overlays Time out on Troggle warning; unpausing clears the
       banner strip (0x11e69) and suppresses Troggle until hide_level resets. */
    cfg_set_defaults();
    memset(&g_game, 0, sizeof(g_game));
    g_state = ST_GAME;
    game_set_hide_level(1);
    GameRenderState brs;
    game_get_render_state(&brs);
    check_i32("Troggle banner initially visible",
              brs.hide_level == 1 && brs.trog_banner_cleared == 0, 1);
    game_key(K_ENTER);
    check_i32("pause freezes Troggle warning", g_game.paused, 1);
    game_key(K_ENTER);
    check_i32("unpause clears banner strip", g_game.paused, 0);
    game_get_render_state(&brs);
    check_i32("Troggle banner suppressed after unpause",
              brs.hide_level == 1 && brs.trog_banner_cleared == 1, 1);
    game_set_hide_level(0);
    game_set_hide_level(1);
    game_get_render_state(&brs);
    check_i32("new Troggle warning redraws banner",
              brs.trog_banner_cleared == 0, 1);
    game_set_hide_level(0);

    /* Title mouse click enters main menu immediately (0x13860 -> 0x12b4c). */
    cfg_set_defaults();
    ui_init();
    ui_enter_title();
    g_ui_wipe_mode = 0;
    gfx_transition_cancel();
    ui_mouse_click(50, 50);
    check_i32("title mouse click immediate menu", g_state, ST_MENU);

    /* Modal ESC opens quit confirm; confirmed quit still runs name entry. */
    cfg_set_defaults();
    hof_clear_all();
    memset(&g_game, 0, sizeof(g_game));
    g_game.selected_mode = 0;
    g_game.score = 100;
    g_state = ST_GAME;
    game_set_eaten_modal(1, 0);
    game_key(K_ESC);
    check_i32("modal escape opens quit confirm", g_game.quit_confirm, 1);
    check_i32("modal stays behind quit confirm", game_msg_modal_active(), 1);
    game_key(K_LEFT);
    GameRenderState mrs;
    game_get_render_state(&mrs);
    check_i32("quit confirm left selects yes", mrs.quit_sel, 1);
    game_key(K_ENTER);
    check_i32("quit confirm yes clears modal", game_msg_modal_active(), 0);
    check_i32("quit confirm yes marks aborted", g_game.aborted, 1);
    game_finish_to_ui();
    check_i32("confirmed quit runs name entry path", g_state, ST_NAME_ENTRY);
    ui_key(K_ESC);
    check_i32("name entry after quit reaches Hall", g_state, ST_HALL);
    check_i32("name entry highlight recomputed", g_hof_highlight, 0);
    /* Re-entering Hall while score/name remain recomputes highlight too. */
    ui_enter_hall(0, 7);
    check_i32("Hall re-entry recomputes highlight",
              g_hof_highlight_mode == 0 && g_hof_highlight == 0, 1);

    /* Cancelling the confirm opened over the modal also returns from the
       modal (0x109b2 -> No/Esc -> 0x109cd restore/return). */
    memset(&g_game, 0, sizeof(g_game));
    g_state = ST_GAME;
    game_set_eaten_modal(1, 0);
    game_key(K_ESC);
    check_i32("modal escape reopens quit confirm", g_game.quit_confirm, 1);
    game_key(K_ESC);
    check_i32("quit confirm escape clears modal too",
              g_game.quit_confirm == 0 && game_msg_modal_active() == 0, 1);
    game_set_eaten_modal(1, 0);
    game_key(K_ESC);
    game_key(K_RIGHT);
    game_key(K_ENTER);
    check_i32("quit confirm No clears modal too",
              g_game.quit_confirm == 0 && game_msg_modal_active() == 0, 1);

    /* Max-multiplier substage 1: ESC returns to input; Enter or Space
       commits (0x1543c waits on DS:0x864). */
    cfg_set_defaults();
    ui_enter_option_content();
    ui_enter_option_content(); /* reset working state */
    g_content_row = 0;
    g_content_col = 3;
    ui_key(K_SPACE);
    check_i32("maxmult dialog opens", g_content_dialog, 2);
    int old_max = cfg_get_word(0x48);
    ui_key('2');
    ui_key('0');
    ui_key(K_ENTER);
    check_i32("maxmult enters confirm substage", g_content_substage, 1);
    check_i32("maxmult not committed before confirm", cfg_get_word(0x48), old_max);
    ui_key(K_ESC);
    check_i32("maxmult substage1 escape back to input",
              g_content_substage == 0 && g_content_dialog == 2, 1);
    ui_key(K_ESC);
    check_i32("maxmult substage0 escape closes", g_content_dialog, 0);
    check_i32("maxmult cancel preserves value", cfg_get_word(0x48), old_max);
    /* Re-enter and commit with Space. */
    ui_key(K_SPACE);
    ui_key('2'); ui_key('0'); ui_key(K_ENTER);
    check_i32("maxmult reentered confirm substage", g_content_substage, 1);
    ui_key(K_SPACE);
    check_i32("maxmult space accepts confirm",
              g_content_dialog == 0 && cfg_get_word(0x48) == 20, 1);

    /* Range input digit cap follows allowable upper-limit width (20 -> 2). */
    ui_enter_option_content();
    g_content_row = 0;
    g_content_col = 1;
    ui_key(K_SPACE);
    ui_key('9'); ui_key('9'); ui_key('9');
    check_i32("range input caps at two digits",
              strcmp(g_content_input, "99") == 0, 1);
    ui_key(K_ESC);

    /* Calibration sets runtime calibrated bit even if thresholds zero. */
    cfg_set_defaults();
    t_joy_present = 1;
    ui_init();
    t_joy_x = 512; t_joy_y = 512;
    ui_enter_option_calibrate();
    t_joy_x = 500; t_joy_y = 520; ui_key(K_SPACE);
    t_joy_x = 100; t_joy_y = 520; ui_key(K_SPACE);
    t_joy_x = 900; t_joy_y = 520; ui_key(K_SPACE);
    t_joy_x = 500; t_joy_y = 120; ui_key(K_SPACE);
    t_joy_x = 500; t_joy_y = 920; ui_key(K_SPACE);
    ui_key(K_SPACE);
    check_i32("calibration sets runtime bit1", cfg_get_byte(0x52) & 0x02, 2);
    check_i32("calibration sets input ready", game_input_ready(), 1);
    cfg_set_byte(0x52, cfg_get_byte(0x52) | 0x01);
    g_joy_repeat_delay = 4;
    for (int k = 0; k < 20; k++) ui_joy_repeat_adjust(1);
    check_i32("joystick repeat max 10", g_joy_repeat_delay, 10);
    for (int k = 0; k < 20; k++) ui_joy_repeat_adjust(-1);
    check_i32("joystick repeat min 1", g_joy_repeat_delay, 1);
    g_state = ST_MENU;

    /* Function-key event queue semantics: 9-slot ring and pending passes. */
    events_reset();
    for (int i = 0; i < 12; i++) input_push('a' + i);
    int popped = 0;
    while (input_has_key()) { input_pop(); popped++; }
    check_i32("input queue holds 9 keys", popped, 9);
    events_reset();
    input_push('a');
    input_push('b');
    (void)input_take_pending();
    check_i32("first key pop", input_pop(), 'a');
    check_i32("remaining key re-arms pending", input_take_pending(), 1);
    check_i32("second key pop", input_pop(), 'b');
    input_take_pending();
    set_event(4, 1);
    check_i32("set_event arms pending", input_take_pending(), 1);
    set_event(4, 0);
    check_i32("zero set_event does not arm pending", input_take_pending(), 0);
    input_clear();
    check_i32("input_clear clears event flag 1", event_get(1), 0);
    /* Event[1] physically aliases the input queue count word. */
    input_push('a'); input_push('b');
    check_i32("event flag1 aliases queue count", event_get(1), 2);
    set_event(1, 5);
    check_i32("set_event(1,n) writes queue count", event_get(1), 5);
    set_event(1, 0);
    input_clear();

    /* Plain list screens ignore Space; only Enter activates. */
    cfg_set_defaults();
    ui_init();
    ui_enter_menu();
    ui_key(K_SPACE);
    check_i32("main menu space ignored", g_state, ST_MENU);
    ui_enter_options();
    ui_key(K_SPACE);
    check_i32("options space ignored", g_state, ST_OPTIONS);
    ui_enter_mode_select(0);
    if (g_state == ST_MODE_SELECT) {
        ui_key(K_SPACE);
        check_i32("mode select space ignored", g_state, ST_MODE_SELECT);
    }
    ui_enter_option_difficulty();
    ui_key(K_SPACE);
    check_i32("difficulty space ignored", g_state, ST_OPT_DIFFICULTY);
    ui_key(K_ESC);

    /* Set Content sequence persists 1=in-order / 0=random in config. */
    cfg_set_defaults();
    ui_enter_option_content();
    cfg_set_byte(0x2e, 0);
    g_content_row = 0; g_content_col = 2;
    ui_key(K_SPACE);
    check_i32("sequence toggle to in-order", cfg_get_byte(0x2e), 1);
    ui_key(K_SPACE);
    check_i32("sequence toggle to random", cfg_get_byte(0x2e), 0);

    /* Enter with exactly one normal game clears Challenge. */
    cfg_set_defaults();
    for (int k = 0; k < 5; k++) cfg_set_byte(0x28 + k, 0);
    cfg_set_byte(0x28, 1);
    cfg_set_byte(0x28 + 5, 1);
    ui_enter_option_content();
    ui_key(K_ENTER);
    check_i32("single mode enter clears challenge", cfg_get_byte(0x28 + 5), 0);
    check_i32("single mode enter accepts", g_state, ST_OPTIONS);

    /* Operations dialog generic list navigation. */
    cfg_set_defaults();
    ui_enter_option_content();
    g_content_row = 3; g_content_col = 3;
    ui_key(K_SPACE);
    ui_key(K_LEFT);
    check_i32("ops left wraps to row3", g_content_ops_row, 3);
    ui_key(K_RIGHT);
    check_i32("ops right wraps to row0", g_content_ops_row, 0);
    ui_key(K_END);
    check_i32("ops end selects row3", g_content_ops_row, 3);
    ui_key(K_HOME);
    check_i32("ops home selects row0", g_content_ops_row, 0);
    ui_key('3');
    check_i32("ops digit selects row2", g_content_ops_row, 2);
    ui_key(K_ESC);

    /* Calibration Esc still executes the current capture step. */
    cfg_set_defaults();
    t_joy_present = 1;
    t_joy_x = 400; t_joy_y = 600;
    ui_enter_option_calibrate();
    ui_key(K_ESC);
    check_i32("calibration escape captures center", g_cal_center_x, 400);
    check_i32("calibration escape returns options", g_state, ST_OPTIONS);
    g_opt_sel = 6;
    ui_enter_option_calibrate();
    g_cal_step = 5;
    cfg_set_byte(0x52, 0x01);
    ui_key(K_ESC);
    check_i32("calibration step5 escape sets runtime bit",
              cfg_get_byte(0x52) & 2, 2);

    /* Alt+M/P exit from Hall after the 15-tick wait. */
    cfg_set_defaults();
    ui_init();
    ui_enter_hall(0, 7);
    ui_alt_exit_to_menu();
    check_i32("hall alt exit waits", g_state, ST_HALL);
    ui_update(0.6);
    check_i32("hall alt exit reaches menu", g_state, ST_MENU);

    /* DS:0x864 wait prompts convert left mouse release to Space. */
    cfg_set_defaults();
    ui_init();
    ui_enter_info(0, 6, ST_MENU);
    ui_mouse_click(100, 100);
    check_i32("info mouse click advances page", g_info_page, 1);
    g_hall_return = ST_MENU;
    ui_enter_hall(0, 7);
    ui_mouse_click(100, 100);
    check_i32("Hall mouse click dismisses footer wait", g_state, ST_MENU);

    t_joy_present = 1;
    t_joy_x = 512; t_joy_y = 512;
    ui_enter_option_calibrate();
    t_joy_x = 500; t_joy_y = 520;
    ui_mouse_click(100, 100);
    check_i32("calibration mouse click captures center", g_cal_center_x, 500);
    check_i32("calibration mouse click advances step", g_cal_step, 1);
    g_state = ST_MENU;

    /* Post-deletion empty mode wait (DS:0x801) ignores left click/Space. */
    g_state = ST_OPT_ERASE_MODE;
    g_erase_entry_count = 0;
    g_erase_empty_after_delete = 1;
    ui_mouse_click(100, 100);
    check_i32("post-delete empty erase left mouse ignored",
              g_state, ST_OPT_ERASE_MODE);
    ui_key(K_SPACE);
    check_i32("post-delete empty erase Space ignored",
              g_state, ST_OPT_ERASE_MODE);
    ui_key(K_ESC);
    check_i32("post-delete empty erase Esc returns", g_state, ST_OPT_ERASE);
    /* Initial empty mode wait (DS:0x864) accepts left click/Space. */
    g_state = ST_OPT_ERASE_MODE;
    g_erase_entry_count = 0;
    g_erase_empty_after_delete = 0;
    ui_mouse_click(100, 100);
    check_i32("initial empty erase left click returns",
              g_state, ST_OPT_ERASE);

    /* Password rejection modal waits on DS:0x864 (left click = Space). */
    ui_enter_option_password_prompt();
    g_pw_rejected = 1;
    ui_mouse_click(100, 100);
    check_i32("password rejected mouse dismisses", g_pw_rejected, 0);

    /* Content help waits on DS:0x864 (left click = Space). */
    cfg_set_defaults();
    ui_enter_option_content();
    g_content_dialog = 4;
    g_content_substage = 0;
    ui_mouse_click(100, 100);
    check_i32("content help mouse advances page", g_content_substage, 1);
    ui_mouse_click(100, 100);
    check_i32("content help mouse closes", g_content_dialog, 0);

    /* Max-multiplier confirm accepts Space/left click and Esc cancels. */
    cfg_set_defaults();
    ui_enter_option_content();
    g_content_row = 0; g_content_col = 3;
    ui_key(K_SPACE);
    ui_key('2'); ui_key('0'); ui_key(K_ENTER);
    ui_mouse_click(100, 100);
    check_i32("maxmult mouse click confirms value",
              g_content_dialog == 0 && cfg_get_word(0x48) == 20, 1);

    /* Font5 range filter skips bytes outside 0x20..0x7a. */
    check_i32("font5 width skips tab", gfx_text_width("\tA", 5),
              gfx_text_width("A", 5));
    check_i32("font5 width skips high byte", gfx_text_width("\x7f" "A", 5),
              gfx_text_width("A", 5));
}

static void test_config_load_errors(void)
{
    snprintf(t_case, sizeof(t_case), "config_load_errors");
    cfg_set_defaults();
    const char *missing = "/tmp/opencode/nm_missing_cfg_test";
    unlink(missing);
    cfg_set_path(missing);
    check_i32("missing custom config open error", cfg_load_file(), CFG_LOAD_OPEN);

    const char *bad = "/tmp/opencode/nm_bad_cfg_test";
    FILE *f = fopen(bad, "wb");
    if (f) { fputc('x', f); fclose(f); }
    cfg_set_path(bad);
    check_i32("short custom config format error", cfg_load_file(), CFG_LOAD_FORMAT);

    f = fopen(bad, "wb");
    if (f) { fwrite(nm_conf_default, 1, CFG_SIZE, f); fclose(f); }
    cfg_set_path(bad);
    check_i32("valid embedded config loads", cfg_load_file(), 1);
    unlink(bad);
    cfg_set_path("nm.cfg");
}

static void test_text_entry_escape_audit(void)
{
    char oldcwd[512];
    if (!getcwd(oldcwd, sizeof(oldcwd))) oldcwd[0] = 0;
    if (chdir("/tmp/opencode") != 0) { /* ignore */ }
    snprintf(t_case, sizeof(t_case), "text_entry_escape");

    /* Password editor password field: Esc cancels to Options item 4 without
       committing either field. */
    cfg_set_defaults();
    ui_init();
    cfg_set_byte(0x153, 0);
    cfg_set_byte(0x53, 0);
    ui_enter_option_password();
    ui_text_input("draft");
    ui_key(K_ESC);
    check_i32("password field Esc returns options", g_state, ST_OPTIONS);
    check_i32("password field Esc keeps item4", g_opt_sel, 4);
    check_i32("password field Esc does not save password",
              cfg_get_byte(0x153) == 0, 1);
    check_i32("password field Esc restores old draft",
              g_pw_draft[0] == 0 && g_pw_editing_hint == 0, 1);

    /* Password gate field: Esc cancels back to main menu. */
    cfg_set_defaults();
    cfg_set_byte(0x153, 'x');
    g_cfg[0x154] = 0;
    ui_init();
    ui_enter_menu();
    g_menu_sel = 4;
    ui_key(K_ENTER);
    check_i32("password gate open", g_state, ST_OPT_PASSWORD_PROMPT);
    ui_text_input("abc");
    ui_key(K_ESC);
    check_i32("password gate Esc returns menu", g_state, ST_MENU);
    check_i32("password gate Esc preserves menu selection", g_menu_sel, 4);
    check_i32("password gate Esc discards typed attempt",
              g_pw_attempt[0] == 0, 1);

    /* Password rejection modal: Esc dismisses modal, stays in prompt. */
    ui_enter_option_password_prompt();
    ui_text_input("wrong");
    ui_key(K_ENTER);
    check_i32("password rejection shown", g_pw_rejected, 1);
    ui_key(K_ESC);
    check_i32("password rejection Esc dismisses only modal",
              g_pw_rejected == 0 && g_state == ST_OPT_PASSWORD_PROMPT, 1);

    /* Name entry field has flag 0x80: typed text is local until Enter, so
       Esc after typing discards it and inserts "The Unknown Muncher". */
    cfg_set_defaults();
    hof_clear_all();
    g_game.selected_mode = 0;
    g_game.score = 100;
    g_state = ST_GAME;
    game_finish_to_ui();
    check_i32("name entry opens for Escape test", g_state, ST_NAME_ENTRY);
    ui_text_input("Typer");
    ui_key(K_ESC);
    check_i32("name entry Esc commits to Hall", g_state, ST_HALL);
    HofEntry hlist[HOF_MAX];
    int hcount = 0;
    hof_load_mode(0, hlist, &hcount);
    check_i32("name entry Esc discards typed name",
              hcount == 1 &&
              strcmp(hlist[0].name, "The Unknown Muncher") == 0, 1);
    g_hall_return = ST_MENU;
    ui_key(K_SPACE);

    /* Content range lower input: Esc cancels dialog, restores range. */
    cfg_set_defaults();
    ui_init();
    ui_enter_option_content();
    int old_lo = cfg_get_word(0x34), old_hi = cfg_get_word(0x3e);
    g_content_row = 0; g_content_col = 1;
    ui_key(K_SPACE);
    ui_key('1'); ui_key('0');
    ui_key(K_ESC);
    check_i32("range lower Esc closes dialog", g_content_dialog, 0);
    check_i32("range lower Esc clears input", g_content_input[0] == 0, 1);
    check_i32("range lower Esc preserves range",
              cfg_get_word(0x34) == old_lo && cfg_get_word(0x3e) == old_hi, 1);

    /* Content range upper input: Esc after valid lower cancels whole edit. */
    ui_key(K_SPACE);
    ui_key('1'); ui_key('0'); ui_key(K_ENTER);
    check_i32("range lower accepted waits for upper", g_content_substage, 1);
    ui_key('1'); ui_key('2');
    ui_key(K_ESC);
    check_i32("range upper Esc closes dialog", g_content_dialog, 0);
    check_i32("range upper Esc clears input", g_content_input[0] == 0, 1);
    check_i32("range upper Esc does not commit lower",
              cfg_get_word(0x34) == old_lo && cfg_get_word(0x3e) == old_hi, 1);

    /* Range validation-error modal: Esc dismisses error but keeps the
       range dialog at the same input stage (does not cancel the dialog). */
    ui_key(K_SPACE);
    ui_key('9'); ui_key('9'); ui_key(K_ENTER);
    check_i32("range invalid triggers error", g_content_error, 1);
    ui_key(K_ESC);
    check_i32("range error Esc dismisses modal",
              g_content_error == 0 && g_content_dialog == 1 &&
              g_content_substage == 0, 1);
    ui_key(K_ESC);
    check_i32("range second Esc cancels dialog", g_content_dialog, 0);

    /* Max multiplier input field: Esc cancels in input stage, and Esc in
       confirmation stage returns to input rather than closing. */
    cfg_set_defaults();
    ui_enter_option_content();
    g_content_row = 0; g_content_col = 3;
    ui_key(K_SPACE);
    int old_max = cfg_get_word(0x48);
    ui_key('2'); ui_key('0');
    ui_key(K_ESC);
    check_i32("maxmult input Esc closes dialog", g_content_dialog, 0);
    check_i32("maxmult input Esc clears input", g_content_input[0] == 0, 1);
    check_i32("maxmult input Esc preserves value",
              cfg_get_word(0x48) == old_max, 1);
    ui_key(K_SPACE);
    ui_key('2'); ui_key('0'); ui_key(K_ENTER);
    check_i32("maxmult confirm substage", g_content_substage, 1);
    ui_key(K_ESC);
    check_i32("maxmult confirm Esc returns input",
              g_content_dialog == 2 && g_content_substage == 0, 1);
    check_i32("maxmult confirm Esc preserves value",
              cfg_get_word(0x48) == old_max, 1);
    ui_key(K_ESC);
    check_i32("maxmult input second Esc closes", g_content_dialog, 0);

    /* F1 help: Esc closes immediately from either page. */
    ui_enter_option_content();
    g_content_row = 0; g_content_col = 0;
    ui_key(K_F1);
    check_i32("content help opens", g_content_dialog == 4 &&
              g_content_substage == 0, 1);
    ui_key(K_ESC);
    check_i32("content help Esc closes", g_content_dialog, 0);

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
    test_hall_wait_and_erase_confirm();
    test_mouse_widget_selection();
    test_list_menu_inputs();
    test_title_intro_sound_events();
    test_save_error_dialog_overlay();
    test_audit_regressions();
    test_config_load_errors();
    test_text_entry_escape_audit();
    test_joystick_orig_oracle();
    if (g_failures) {
        fprintf(stderr, "%d/%d checks failed\n", g_failures, g_checks);
        return 1;
    }
    printf("ui tests ok: %d checks matched original joystick/calibration\n",
           g_checks);
    return 0;
}
