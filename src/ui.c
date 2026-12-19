#include "port.h"
#include "sound.h"
#include "event.h"
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

AppState g_state = ST_TITLE;
int g_menu_sel = 1;
int g_mode_sel = 0;
int g_mode_list[6];
int g_mode_count = 0;
int g_hof_sel = 0;
int g_info_start = 0;
int g_info_count = 0;
int g_info_page = 0;
int g_info_return_state = ST_MENU;
int g_hall_return = ST_MENU;
int g_name_then_hall = 0;
int g_opt_sel = 1;
int g_opt_sub_sel = 0;
int g_content_row = 0, g_content_col = 0;
int g_erase_confirm = 0;
char g_name_input[32];
int g_name_len = 0;
uint8_t g_saved_palette[768];
int g_running = 1;

/* Information/instruction page return state */
static int g_prompt_return = ST_MENU;
static int g_erase_target = -1;
static int g_info_cancel = 0;
static double g_attract_idle = 0.0;
static double g_version_timer = 0.0;
/* Startup LOGO.256 interlaced slide sequence (0x0CDF6 loop at 0xCF84):
   41 horizontal stages, each sweeping 8 pixels wider across the 320x54 logo.
   The original has no explicit delay (speed was CPU-bound); present one stage
   per 60 Hz update so the animation is visible on modern hardware. */
#define VERSION_ANIM_STEPS 41
#define VERSION_ANIM_STEP_SECONDS (1.0 / 60.0)
static int g_version_anim_step = 0;
static double g_version_anim_accum = 0.0;
static int g_pw_editing_hint = 0;
static char g_pw_draft[11], g_pw_hint_draft[51];
static char g_pw_old[11], g_pw_old_hint[51];
static char g_pw_attempt[11];
static int g_pw_rejected = 0;
static int g_cal_step = 0;
static int g_cal_center_x, g_cal_center_y;
static int g_cal_x_low, g_cal_x_high, g_cal_y_low, g_cal_y_high;
/* Original 0x133b0 joystick polling state:
   DS:183c/183e button0 armed/held, DS:1840/1842 button1 armed/held,
   DS:61da/61dc last poll time, DS:61de/61e0 next transition time,
   DS:61d8 last direction key, DS:1802 pending key, DS:17fc repeat delay. */
static int g_joy_btn0_armed = 1, g_joy_btn0_hold = 0;
static int g_joy_btn1_armed = 1, g_joy_btn1_hold = 0;
static int g_joy_pending_key;
static int g_joy_last_key;
static uint32_t g_joy_last_time;
static uint32_t g_joy_next_time;
static int g_joy_repeat_delay = 4;
static double g_ui_orig_tick_accum = 0.0;
static uint32_t g_ui_orig_ticks = 0;
static double g_ui_trans_accum = 0.0;
static AppState g_last_draw_state = (AppState)-1;
/* Original UI screen wipes: 0=none, 1=title (black centre-out via 0x1220d),
   2=Hall phase 1 (cyan edge-in via 0x12b1f), 3=Hall phase 2 (black centre-out). */
static int g_ui_wipe_mode;
static int g_ui_wipe_fresh;
static int g_title_sound13_pending;
static int g_version_key_pending;
int g_attract_splash_sound13_pending;
static double g_title_exit_timer;
static double g_hall_exit_timer;
/* Set Content working copy/dialog state (0x1489c / 0x141e4 / 0x15228). */
static uint8_t g_content_backup[CFG_SIZE];
static int g_content_dialog;      /* 0=table, 1=range, 2=maxmult, 3=other ops, 4=help */
static int g_content_substage;
static char g_content_input[16];
static int g_content_ops_row;
static int g_content_ops_backup;
static int g_content_old_val;
static int g_content_range_lo_old, g_content_range_hi_old;
static int g_content_range_lo_new, g_content_range_hi_new;
static int g_content_new_val;
static int g_content_error;
static int g_hof_highlight = -1;
static int g_hof_highlight_mode = -1;
static int g_hall_wait_space = 0;
static int g_cfg_save_error = 0;
static int g_cfg_save_error_bg_valid = 0;
static uint8_t g_cfg_save_error_bg[SCREEN_W * SCREEN_H];
/* Options -> Erase Hall of Fame per-mode entry editor (0x0a20:0x0f1). */
static int g_erase_mode = 0;
static HofEntry g_erase_entries[HOF_MAX];
static int g_erase_entry_count = 0;
static int g_erase_entry_sel = 0;
static int g_erase_all_yes = 0;
static int g_erase_empty_after_delete = 0;
/* Hall-of-Fame name-entry message variant (0xc62e):
   1 = normal qualifier, 2 = new best score, 3 = perfect 1,000,000 score. */
static int g_name_msg_kind = 1;
/* Original DS:1532 remembers the last mode selected in action 7. */
static int g_last_selected_mode = 0;
/* Original DS:1cf6 + row*6 + col mask: which Set Content columns are active
   for each row (columns 1..4 correspond to C cols Use/Range/Sequence/Other). */
static const uint8_t g_content_active[6][4] = {
    {1,1,1,1},
    {1,1,1,0},
    {1,1,0,0},
    {1,1,1,1},
    {1,1,1,1},
    {1,0,0,0}
};

#define ERASE_SELECT_Y0 73
#define ERASE_SELECT_STEP 11
#define ERASE_ENTRY_Y0 38
#define ERASE_ENTRY_STEP 11

static const char *main_menu_items[5] = {
    " Play Number Munchers ", " Hall of Fame ", " Information ", " Options ", " Quit "
};
static const char *option_items[6] = {
    " Set Difficulty Level ", " Set Content ", " Erase Hall of Fame ",
    " Set Password ", " Turn Joystick ON  ", " Calibrate Joystick "
};

static int ui_list_nav_key(int key, int count, int *sel);

static void cfg_get_string(int off, char *out, int max) {
    int n = 0;
    if (off >= 0 && off < CFG_SIZE) {
        while (n < max && off + n < CFG_SIZE && g_cfg[off + n]) {
            out[n] = (char)g_cfg[off + n];
            n++;
        }
    }
    out[n] = 0;
}

static void cfg_set_string(int off, const char *s, int max) {
    if (off < 0 || off + max + 1 > CFG_SIZE) return;
    int n = 0;
    if (s) while (n < max && s[n]) n++;
    if (n) memcpy(g_cfg + off, s, (size_t)n);
    g_cfg[off + n] = 0;
}

/* 0x121b6 startup controller: version page auto-advances after exactly 300
   public PIT ticks (1193182 / (0x555 * 0x1e) Hz). */
#define ORIGINAL_TICKS_PER_SECOND (1193182.0 / (1365.0 * 30.0))

static int color_std(int idx) {
    /* Table at DS 0x47a indexed by VGA flag (1 for our VGA reconstruction). */
    return nm_color_table[1 + idx];
}
static uint8_t ui_fg(void) { return 3; } /* white in original VGA palette */
static uint8_t ui_border(void) { return 2; } /* magenta */
static uint8_t ui_lines(void) { return 1; } /* cyan */

static void clear_screen_black(void) {
    gfx_clear(0);
}

static void ui_save_cfg(void) {
    if (!cfg_save_file()) {
        /* 0x7a91 is synchronous: save the currently displayed screen before
           any caller transition and present the error box over it. */
        memcpy(g_cfg_save_error_bg, g_fb, sizeof(g_cfg_save_error_bg));
        g_cfg_save_error_bg_valid = 1;
        g_cfg_save_error = 1;
    }
}

static void draw_outer_border(void) {
    /* 0x123f0: three nested outline rectangles */
    uint8_t c = ui_border();
    for (int i = 0; i <= 2; i++)
        gfx_rect(i, 7 + i, 319 - i, 188 - i, c);
}

static void draw_hline(int x1, int x2, int y, uint8_t c) {
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    gfx_fill_rect(x1, y, x2, y, c);
}

/* Port of 0xa8de: 3D/text-box border lines according to flags.
   rect fields: ytop, xleft, ybottom, xright (as used by 0xa8de). */
static void draw_box_lines(int flags, int ytop, int xleft, int ybottom, int xright) {
    uint8_t c = color_std(0); /* table 0x47a -> cyan (1) */
    if (flags & 0x04) {
        draw_hline(xleft - 5, xright + 5, ytop - 5, c);
        draw_hline(xleft - 3, xright + 3, ytop - 3, c);
    }
    if (flags & 0x08) {
        draw_hline(xleft - 5, xright + 5, ybottom + 5, c);
        draw_hline(xleft - 3, xright + 3, ybottom + 3, c);
    }
    if (flags & 0x10) {
        /* left vertical double line: inner line is inset 2px at both ends */
        for (int y = ytop - 5; y <= ybottom + 5; y++)
            gfx_putpixel(xleft - 5, y, c);
        for (int y = ytop - 3; y <= ybottom + 3; y++)
            gfx_putpixel(xleft - 3, y, c);
    }
    if (flags & 0x20) {
        /* right vertical double line */
        for (int y = ytop - 5; y <= ybottom + 5; y++)
            gfx_putpixel(xright + 5, y, c);
        for (int y = ytop - 3; y <= ybottom + 3; y++)
            gfx_putpixel(xright + 3, y, c);
    }
    (void)flags;
}

/* Port of 0xabf5 multi-line text box renderer.
   flags: 0x40 center lines, 0x80 center vertically, 0x100 no background bar,
          0x04 double line above, 0x08 double line below, 0x10 left margin 5,
          0x01/0x02 flags for box geometry.
   top: top bound / y position depending on flags. */
static void draw_text_box(int flags, int top, uint8_t fg, uint8_t bg,
                          uint8_t color, const char *str) {
    (void)fg; (void)bg;
    if (!str) return;
    /* 0xabf5: flags bit 0 implies the 0x3c border/shadow bits. */
    if (flags & 0x01) flags |= 0x3c;
    int lines = 1;
    for (const char *p = str; *p; p++) if (*p == '\n') lines++;
    int lineh = 9; /* 0xa7e:0x750 = font cell height + 1 */
    int height = lineh * lines + 10;
    int ytop;
    if (flags & 0x80)
        ytop = 199 / 2 - height / 2;
    else {
        ytop = 199 - height;
        if (ytop > top) ytop = top;
    }
    int xleft = 0, xright = 319;
    int ybottom = ytop + height;
    if (!(flags & 0x100)) {
        /* 0xa7e:0x4b fills solid black (color 0) */
        gfx_fill_rect(xleft, ytop, xright, ybottom, 0);
    }
    /* The original adjusts the box inward by 5 before drawing borders and
       text. */
    int bytop = ytop + 5, bybottom = ybottom - 5;
    int bxleft = xleft + 5, bxright = xright - 5;
    draw_box_lines(flags, bytop, bxleft, bybottom, bxright);
    int cy = ytop + 5;
    int cy_orig = ytop;
    (void)cy_orig;
    /* Draw each line */
    const char *p = str;
    for (int i = 0; i < lines; i++) {
        char line[256];
        int n = 0;
        while (*p && *p != '\n' && n < (int)sizeof(line) - 1) line[n++] = *p++;
        line[n] = 0;
        if (*p == '\n') p++;
        int w = n * 8;
        int x;
        if ((flags & 0x40) && (w > 0) && (319 - 10 > w)) {
            x = (319 - w) / 2;
        } else {
            /* 0xade8 in the original tests flags against an immediate 0
               (effectively dead), so non-centred lines always start at 0. */
            x = 0;
        }
        gfx_draw_text(x, cy + i * lineh, line, color, 8);
    }
}

/* 0x07a9:1 configuration write-error window: 60,65-260,135 bar3d with solid
   black fill and current drawing color (3) outline, then the five original
   text lines drawn at x=68 with bottom baselines 80/90/100/115/125. */
static void draw_save_error_dialog(void) {
    gfx_fill_rect(60, 65, 260, 135, 0);
    gfx_rect(60, 65, 260, 135, 3);
    static const char *lines[5] = {
        "Configuration file",
        "cannot be written, it",
        "is write protected",
        "",
        "    Press any key."
    };
    static const int ys[5] = { 72, 82, 92, 107, 117 };
    for (int i = 0; i < 5; i++) {
        if (lines[i][0])
            gfx_draw_text(68, ys[i], lines[i], 3, 8);
    }
}

/* Draw numbered list item text and selection outline box (matches 0xd730 and
   0xdcc3 visual output). Returns width of the item string (excluding prefix). */
static int draw_list_item(int x, int y, const char *item, int index,
                          int numbered, int selected) {
    int prefix_w = 0;
    if (numbered) {
        char pfx[8];
        snprintf(pfx, sizeof(pfx), "%2d.", index);
        gfx_draw_text(x, y, pfx, ui_fg(), 8);
        prefix_w = 3 * 8;
    }
    int w = (int)strlen(item) * 8;
    if (selected) {
        /* Original 0xa7e:0xb04 highlights the item text area by XOR/inverting
           the rectangle: black background becomes a solid white box and white
           text becomes black text.  The number prefix stays white outside. */
        gfx_fill_rect(x + prefix_w - 2, y - 1,
                      x + prefix_w + w + 2, y + 8, ui_fg());
        gfx_draw_text(x + prefix_w, y, item, 0, 8);
    } else {
        gfx_draw_text(x + prefix_w, y, item, ui_fg(), 8);
    }
    return w;
}

static void build_mode_list(void) {
    g_mode_count = 0;
    for (int i = 0; i < 6; i++) {
        if (cfg_get_byte(0x28 + i)) g_mode_list[g_mode_count++] = i;
    }
}

void ui_init(void) {
    /* Startup baseline palette (menu PCX); version/title/menu/hall screens
       load their own PCX palettes when drawn, and non-PCX screens inherit. */
    {
        const NmPcx *menu = nm_get_pcx(0x1779);
        if (menu) memcpy(g_pal, menu->palette, 768);
    }
    g_joy_btn0_armed = 1;
    g_joy_btn0_hold = 0;
    g_joy_btn1_armed = 1;
    g_joy_btn1_hold = 0;
    g_joy_pending_key = 0;
    g_joy_last_key = 0;
    g_joy_last_time = 0;
    g_joy_next_time = 0;
    g_joy_repeat_delay = 4;
    g_ui_orig_tick_accum = 0.0;
    g_ui_orig_ticks = 0;
    g_state = ST_VERSION;
    g_version_timer = 0.0;
    g_version_anim_step = 0;
    g_version_anim_accum = 0.0;
    g_version_key_pending = 0;
    g_title_exit_timer = 0.0;
    g_menu_sel = 1;
    g_opt_sel = 1;
    g_mode_sel = 0;
    g_hof_sel = 0;
    g_last_selected_mode = 0;
}

void ui_enter_title(void) {
    g_state = ST_TITLE;
    g_attract_idle = 0.0;
    g_version_timer = 0.0;
    g_title_sound13_pending = 0;
    g_title_exit_timer = 0.0;
    /* Action 1 setup at 0x1289d calls 0x1218:0x99f (cyan edge-in Wipe)
       then 0x1220d (black/index-0 centre-out Wipe) before drawing title. */
    if (g_last_draw_state != (AppState)-1) {
        g_ui_wipe_mode = 2;
        g_ui_wipe_fresh = 1;
        gfx_transition_begin_solid(11, 2, 10);
    }
}

void ui_enter_menu(void) {
    g_state = ST_MENU;
    g_menu_sel = 1;
    g_attract_idle = 0.0;
    g_hall_exit_timer = 0.0;
}

/* Alt+M/P from Hall: original 0xd26a..0xd28b stops sound, waits 15 public
   ticks, clears events and enters main menu action 7. */
void ui_alt_exit_to_menu(void) {
    if (g_state == ST_HALL) {
        sound_stop_all();
        g_hall_exit_timer = 16.0 / ORIGINAL_TICKS_PER_SECOND;
    }
}

/* Returning to the main menu from one of its own sub-screens (Hall, Info,
   Options/password prompt) preserves the highlighted item, matching the
   menu loop at 0xe7e3. */
static void ui_enter_menu_keep(void) {
    g_state = ST_MENU;
    g_attract_idle = 0.0;
}

/* Original title-menu idle timeout: 30 seconds without input enters the
   auto-playing attract/demo mode (main-screen action 2 / 0x89ad). */
void ui_update(double dt) {
    if (dt > 0.0) {
        g_ui_orig_tick_accum += dt * ORIGINAL_TICKS_PER_SECOND;
        if (g_ui_orig_tick_accum >= 1.0) {
            uint32_t inc = (uint32_t)g_ui_orig_tick_accum;
            g_ui_orig_tick_accum -= (double)inc;
            g_ui_orig_ticks += inc;
        }
    }
    if (g_state != ST_GAME) {
        if (g_ui_wipe_mode && g_ui_wipe_fresh) {
            g_ui_wipe_fresh = 0;
        } else {
            if (dt > 0.0) g_ui_trans_accum += dt * 60.0;
            if (g_ui_trans_accum >= 1.0) {
                int t = (int)g_ui_trans_accum;
                g_ui_trans_accum -= t;
                gfx_transition_advance_60hz(t);
            }
            if (g_ui_wipe_mode && !gfx_transition_active()) {
                if (g_ui_wipe_mode == 2) {
                    g_ui_wipe_mode = 3;
                    g_ui_wipe_fresh = 1;
                    gfx_transition_begin_solid(0, 1, 10);
                } else {
                    g_ui_wipe_mode = 0;
                    /* 0x128aa: action-1 title setup plays event 12 after the
                       cyan/black wipes and before drawing the title PCX,
                       then event 13 after the title draw/job setup. */
                    sound_event(12);
                    g_title_sound13_pending = 1;
                }
            }
        }
    }
    if (g_state == ST_TITLE && g_title_exit_timer > 0.0) {
        if (dt > 0.0) g_title_exit_timer -= dt;
        if (g_title_exit_timer <= 0.0) {
            g_title_exit_timer = 0.0;
            events_reset(); /* 0x1243e -> 0x167d6 clear events */
            ui_enter_menu();
        }
        return;
    }
    if (g_state == ST_HALL && g_hall_exit_timer > 0.0) {
        if (dt > 0.0) g_hall_exit_timer -= dt;
        if (g_hall_exit_timer <= 0.0) {
            g_hall_exit_timer = 0.0;
            events_reset();
            ui_enter_menu();
        }
        return;
    }
    if (g_state == ST_VERSION) {
        if (g_version_anim_step < VERSION_ANIM_STEPS - 1) {
            if (dt > 0.0) g_version_anim_accum += dt;
            while (g_version_anim_accum >= VERSION_ANIM_STEP_SECONDS &&
                   g_version_anim_step < VERSION_ANIM_STEPS - 1) {
                g_version_anim_accum -= VERSION_ANIM_STEP_SECONDS;
                g_version_anim_step++;
            }
            /* Original animation loop polls no input; a key pressed while
               it runs is consumed by the following wait. */
            return;
        }
        if (g_version_key_pending) {
            g_version_key_pending = 0;
            g_version_timer = 0.0;
            ui_enter_title();
            return;
        }
        if (dt > 0.0) g_version_timer += dt;
        if (g_version_timer >= 300.0 / ORIGINAL_TICKS_PER_SECOND) {
            g_version_timer = 0.0;
            ui_enter_title();
        }
        return;
    }
    if (g_state != ST_MENU) {
        g_attract_idle = 0.0;
        return;
    }
    /* Widget timeout constant 0x384 = 900 original public PIT ticks. */
    if (dt > 0.0) g_attract_idle += dt * ORIGINAL_TICKS_PER_SECOND;
    if (g_attract_idle >= 900.0) {
        g_attract_idle = 0.0;
        g_state = ST_GAME;
        game_start_demo();
    }
}

void ui_enter_mode_select(int initial_mode) {
    build_mode_list();
    if (g_mode_count <= 0) { ui_enter_menu(); return; }
    if (g_mode_count == 1) {
        int mode = g_mode_list[0];
        g_last_selected_mode = mode;
        g_state = ST_GAME;
        game_start(mode);
        return;
    }
    int sel = 0;
    for (int i = 0; i < g_mode_count; i++)
        if (g_mode_list[i] == initial_mode) { sel = i; break; }
    g_mode_sel = sel;
    g_state = ST_MODE_SELECT;
}

void ui_enter_hof_select(void) {
    build_mode_list();
    if (g_mode_count <= 0) { ui_enter_menu(); return; }
    if (g_mode_count == 1) {
        int mode = g_mode_list[0];
        g_last_selected_mode = mode;
        g_hof_sel = mode;
        g_hall_return = ST_MENU;
        ui_enter_hall(mode, 7);
        return;
    }
    int sel = 0;
    for (int i = 0; i < g_mode_count; i++)
        if (g_mode_list[i] == g_last_selected_mode) { sel = i; break; }
    g_hof_sel = sel;
    g_state = ST_HOF_SELECT;
}

void ui_enter_hall(int mode, int wait_space) {
    /* Main-menu Hall selection (0xe99e) and normal game-over (0x88d1) call
       0x12478 directly with wait_space flag 7; only demo screen action 3
       (0x12927) runs the cyan/black wipes (implemented by attract.c). */
    g_hof_sel = mode;
    g_hall_exit_timer = 0.0;
    g_hall_wait_space = wait_space;
    /* 0x12478 recomputes DS:154a from the current score/name each display. */
    {
        HofEntry list[HOF_MAX];
        int count = 0;
        hof_load_mode(mode, list, &count);
        int found = -1;
        for (int i = 0; i < count; i++) {
            if (list[i].score == g_game.score &&
                strcmp(list[i].name, g_name_input) == 0) {
                found = i;
                break;
            }
        }
        g_hof_highlight_mode = (found >= 0) ? mode : -1;
        g_hof_highlight = found;
    }
    g_state = ST_HALL;
}

void ui_enter_info(int start_page, int count, int return_state) {
    g_info_start = start_page;
    g_info_count = count;
    g_info_page = 0;
    g_info_return_state = return_state;
    g_info_cancel = 0;
    g_state = ST_INFO;
    /* 0x12338: first two pages of the pre-game Information/instructions group. */
    if (start_page == 6 && count == 5) sound_event(13);
}

void ui_enter_options(void) {
    g_opt_sel = 1;
    g_state = ST_OPTIONS;
}

/* Returning from an Options sub-screen keeps the highlighted option, matching
   the options loop at 0xedf1. */
static void ui_enter_options_keep(void) {
    g_state = ST_OPTIONS;
}

void ui_enter_option_difficulty(void) {
    g_opt_sub_sel = cfg_get_word(0x26);
    if (g_opt_sub_sel < 0 || g_opt_sub_sel > 10) g_opt_sub_sel = 0;
    g_state = ST_OPT_DIFFICULTY;
}

void ui_enter_option_content(void) {
    memcpy(g_content_backup, g_cfg, CFG_SIZE);
    g_content_row = 0;
    g_content_col = 0;
    g_content_dialog = 0;
    g_content_substage = 0;
    g_content_input[0] = 0;
    g_content_error = 0;
    g_state = ST_OPT_CONTENT;
}

void ui_enter_option_erase(void) {
    g_erase_confirm = 0;
    g_erase_target = -1;
    g_erase_all_yes = 0;
    build_mode_list();
    g_opt_sub_sel = 0;
    g_state = ST_OPT_ERASE;
}

static void ui_enter_option_erase_keep(void) {
    g_erase_confirm = 0;
    g_erase_target = -1;
    g_erase_all_yes = 0;
    build_mode_list();
    g_state = ST_OPT_ERASE;
}

static void ui_enter_option_erase_mode(int mode) {
    if (mode < 0 || mode >= 6) mode = 0;
    g_erase_mode = mode;
    g_erase_entry_count = 0;
    hof_load_mode(mode, g_erase_entries, &g_erase_entry_count);
    g_erase_entry_sel = 0;
    g_erase_empty_after_delete = 0;
    g_state = ST_OPT_ERASE_MODE;
}

static void erase_mode_delete_selected(void) {
    if (g_erase_entry_sel < 0 || g_erase_entry_sel >= g_erase_entry_count)
        return;
    for (int i = g_erase_entry_sel; i + 1 < g_erase_entry_count; i++)
        g_erase_entries[i] = g_erase_entries[i + 1];
    g_erase_entry_count--;
    memset(&g_erase_entries[g_erase_entry_count], 0, sizeof(HofEntry));
    if (g_erase_entry_sel >= g_erase_entry_count && g_erase_entry_count > 0)
        g_erase_entry_sel = g_erase_entry_count - 1;
    if (g_erase_entry_sel < 0) g_erase_entry_sel = 0;
    if (g_erase_entry_count == 0) g_erase_empty_after_delete = 1;
}

void ui_enter_option_password(void) {
    cfg_get_string(0x153, g_pw_draft, 10);
    cfg_get_string(0x53, g_pw_hint_draft, 50);
    strcpy(g_pw_old, g_pw_draft);
    strcpy(g_pw_old_hint, g_pw_hint_draft);
    g_pw_editing_hint = 0;
    g_state = ST_OPT_PASSWORD;
}

void ui_enter_option_password_prompt(void) {
    g_pw_attempt[0] = 0;
    g_pw_rejected = 0;
    g_state = ST_OPT_PASSWORD_PROMPT;
}

/* 0x13244: three-sample port probe.  Axis 0 must be nonzero for all three
   samples; on success provisional thresholds are sum +/- sum/4. */
static int cal_probe_13244(void) {
    if (!nm_joy_present()) return 0;
    int sum0 = 0, sum1 = 0;
    for (int i = 0; i < 3; i++) {
        int ax = 0, ay = 0;
        nm_joy_axes(&ax, &ay);
        if (ax == 0) return 0;
        sum0 += ax;
        sum1 += ay;
    }
    int q1 = sum1 / 4;
    g_cal_y_low = sum1 - q1;
    g_cal_y_high = sum1 + q1;
    int q0 = sum0 / 4;
    g_cal_x_high = sum0 + q0;
    g_cal_x_low = sum0 - q0;
    return 1;
}

static void cal_capture_step(void) {
    int ax = 0, ay = 0;
    nm_joy_axes(&ax, &ay);
    switch (g_cal_step) {
    case 0: /* center */
        g_cal_center_x = ax;
        g_cal_center_y = ay;
        break;
    case 1: { /* left */
        int dx = g_cal_center_x - ax;
        dx >>= 1;
        g_cal_x_low = g_cal_center_x - dx;
        break;
    }
    case 2: { /* right */
        int dx = ax - g_cal_center_x;
        dx >>= 1;
        g_cal_x_high = g_cal_center_x + dx;
        break;
    }
    case 3: { /* up */
        int dy = g_cal_center_y - ay;
        dy >>= 1;
        g_cal_y_low = g_cal_center_y - dy;
        break;
    }
    case 4: { /* down */
        int dy = ay - g_cal_center_y;
        dy >>= 1;
        g_cal_y_high = g_cal_center_y + dy;
        break;
    }
    default:
        break;
    }
}

static void cal_commit_runtime(void) {
    cfg_set_word(0x86, g_cal_y_low);
    cfg_set_word(0x88, g_cal_y_high);
    cfg_set_word(0x8a, g_cal_x_high);
    cfg_set_word(0x8c, g_cal_x_low);
    int flags = cfg_get_byte(0x52);
    flags |= 0x02; /* runtime calibrated bit (0x5aaa |= 2) */
    cfg_set_byte(0x52, flags);
    game_set_input_ready(1); /* 0x1319b */
}

void ui_enter_option_calibrate(void) {
    /* 0x1305d: run the 0x13244 three-sample probe first; failure shows the
       attach prompt (-1) until a retry succeeds. */
    g_cal_center_x = g_cal_center_y = 0;
    g_cal_step = cal_probe_13244() ? 0 : -1;
    g_state = ST_OPT_CALIBRATE;
}

void ui_enter_name_entry(void) {
    if (g_game.score > 1000000u) g_game.score = 1000000u;
    g_name_input[0] = 0;
    g_name_len = 0;
    g_state = ST_NAME_ENTRY;
}

/* ---- drawing ---- */

static void draw_version(void) {
    memcpy(g_pal, nm_logo256_pal, 768);
    gfx_clear(255); /* white background in LOGO.256 palette */

    /* Port of 0x0D03F/0x0CF84/0x0CFA0: the logo is revealed in 41 stages
       (A = 0,8,...,320, clamped to 319).  Two-row strips alternate between
       copying the rightmost A+1 source columns to the left of the screen
       (rows with B%4==0) and the leftmost A+1 columns to the right
       (rows with B%4==2), producing the original interlaced slide-in. */
    int A = g_version_anim_step * 8;
    if (A > SCREEN_W - 1) A = SCREEN_W - 1;
    int width = A + 1;
    for (int B = 0; B < 54; B += 2) {
        int sx, dx;
        if ((B & 3) == 0) {
            sx = SCREEN_W - 1 - A;
            dx = 0;
        } else {
            sx = 0;
            dx = SCREEN_W - 1 - A;
        }
        for (int row = 0; row < 2; row++) {
            int sy = B + row;
            if (sy >= 55) break;
            memcpy(&g_fb[(75 + sy) * SCREEN_W + dx],
                   &nm_logo256_pix[sy * SCREEN_W + sx], (size_t)width);
        }
    }
    gfx_draw_text_centered(35, "Number Munchers", 0, 8);
    gfx_draw_text_centered(47, "Version 1.1", 0, 8);
    gfx_draw_text_centered(185, "Copyright 1990, 1991, MECC", 0, 8);
}

static void draw_title(void) {
    gfx_draw_pcx_full(0x1775);
    /* "Press a key for Muncher Menu" centered at y=185, black */
    draw_text_box(0x140, 0x0fff, 0, 0, 0, "Press a key for Muncher Menu");
}

static void draw_main_menu(void) {
    gfx_draw_pcx_full(0x1779);
    /* footer at (10,170) white */
    gfx_draw_text(10, 170, "Use Arrows to move, then press Enter.", ui_fg(), 8);
    for (int i = 0; i < 5; i++) {
        int y = 91 + i * 11;
        draw_list_item(49, y, main_menu_items[i], i + 1, 1,
                       (g_menu_sel == i + 1));
    }
}

static void draw_prompt_instructions(void) {
    clear_screen_black();
    draw_outer_border();
    gfx_draw_text(60, 85, "Do you want instructions?", ui_fg(), 8);
    int sel = g_prompt_return; /* reuse as 0=Yes,1=No */
    draw_list_item(115, 105, " Yes ", 1, 0, sel == 0);
    draw_list_item(165, 105, " No ", 2, 0, sel == 1);
}

/* 0x0c5b3 quit confirmation: 0x0a7e:0x7db prompt box (flags 0xc3, string
   from DS:0x968) followed by the generic Yes/No dialog (0x1218:0x0def)
   with option label/position table DS:0x98a -> " Yes " at (115,110) and
   " No " at (165,110), initial selection No (2). */
void ui_draw_quit_confirm(int selected) {
    draw_text_box(0xc3, 0, 3, 0, 3,
                  "\n\nDo you really want to quit?\n\n\n");
    draw_list_item(115, 110, " Yes ", 1, 0, selected == 1);
    draw_list_item(165, 110, " No ", 2, 0, selected == 2);
}

static void draw_mode_select(void) {
    clear_screen_black();
    draw_outer_border();
    gfx_draw_text(10, 170, "Use Arrows to move, then press Enter.", ui_fg(), 8);
    /* description block at y=15, white, left aligned */
    draw_text_box(0x100, 15, 3, 0, 3,
        "  Which Number Munchers game would\n  you like to play?");
    int y0 = 70;
    if (g_mode_count == 2) y0 += 20;
    else if (g_mode_count == 3 || g_mode_count == 4) y0 += 10;
    for (int i = 0; i < g_mode_count; i++) {
        int y = y0 + i * 11;
        draw_list_item(90, y, nm_mode_names[g_mode_list[i]], i + 1, 1,
                       (g_mode_sel == i));
    }
}

static void draw_hof_select(void) {
    clear_screen_black();
    draw_outer_border();
    gfx_draw_text(10, 170, "Use Arrows to move, then press Enter.", ui_fg(), 8);
    draw_text_box(0x100, 15, 3, 0, 3,
        "  Which Hall of Fame would\n  you like to see?");
    int y0 = 70;
    if (g_mode_count == 2) y0 += 20;
    else if (g_mode_count == 3 || g_mode_count == 4) y0 += 10;
    for (int i = 0; i < g_mode_count; i++) {
        int y = y0 + i * 11;
        draw_list_item(90, y, nm_mode_names[g_mode_list[i]], i + 1, 1,
                       (g_hof_sel == i));
    }
}

static void draw_hall_mode(int mode, int attract) {
    const NmPcx *hall_pcx = nm_get_pcx(0x1773);
    if (hall_pcx) memcpy(g_pal, hall_pcx->palette, 768);
    gfx_draw_pcx_full(0x1773);
    char title[256];
    const char *mn = nm_mode_names[mode];
    /* mode names in hall of fame have no surrounding spaces in original
       strings (0x16ef..); strip leading/trailing spaces for the header. */
    char clean[32]; int n = 0;
    for (const char *p = mn; *p && n < 31; p++)
        if (*p != ' ') clean[n++] = *p;
    clean[n] = 0;
    snprintf(title, sizeof(title), "NUMBER MUNCHERS\n\n\nHall of Fame\n\n%s", clean);
    draw_text_box(0x140, 30, 0, 3, 0, title);

    HofEntry list[HOF_MAX];
    int count = 0;
    hof_load_mode(mode, list, &count);
    if (count == 0) {
        draw_text_box(0x140, 97, 0, 3, 0,
            "\n\nThere are no entries\nin the Hall of Fame.");
    } else {
        for (int i = 0; i < count; i++) {
            int y = 97 + i * 9;
            int hi = (!attract && mode == g_hof_highlight_mode &&
                      i == g_hof_highlight);
            uint8_t tc = hi ? 3 : 0;
            char rank[8];
            snprintf(rank, sizeof(rank), "%d", i + 1);
            int rw = gfx_text_width(rank, 5);
            char score[32];
            if (list[i].score >= 1000000u) strcpy(score, "Perfect");
            else snprintf(score, sizeof(score), "%u", list[i].score);
            int sw = gfx_text_width(score, 5);
            if (hi) {
                /* Highlight path uses opaque text (style 0, fg=white,
                   bg=black), so each drawn string gets an 8px-high black
                   cell background; the gaps between separately positioned
                   strings stay untouched. */
                gfx_fill_rect(57 - rw, y, 57 - 1, y + 7, 0);
                gfx_fill_rect(57, y, 57 + gfx_text_width(". ", 5) - 1,
                              y + 7, 0);
                int nw = gfx_text_width(list[i].name, 5);
                gfx_fill_rect(66, y, 66 + nw - 1, y + 7, 0);
                gfx_fill_rect(262 - sw, y, 262 - 1, y + 7, 0);
            }
            gfx_draw_text(57 - rw, y, rank, tc, 5);
            gfx_draw_text(57, y, ". ", tc, 5);
            /* Original outtext cursor advances through ". " so names start at
               x=66 for every rank once proportional widths are accounted for. */
            gfx_draw_text(66, y, list[i].name, tc, 5);
            gfx_draw_text(262 - sw, y, score, tc, 5);
        }
    }
    /* 0x12478: arg == 7 (caller waits with 0xa7e:0xba9 on ESC/Enter/Space)
       uses the Space footer; all other callers (demo/preview) use the
       any-key Muncher Menu footer. */
    if (!attract && g_hall_wait_space)
        draw_text_box(0x140, 190, 0, 3, 0, " Press Space Bar to continue.");
    else
        draw_text_box(0x140, 190, 0, 3, 0, "Press a key for Muncher Menu");
}

static void draw_hall(void) {
    draw_hall_mode(g_hof_sel, 0);
}

void ui_draw_attract_hall(int mode) {
    draw_hall_mode(mode, 1);
}

void ui_draw_attract_splash(void) {
    draw_title();
    if (g_attract_splash_sound13_pending) {
        g_attract_splash_sound13_pending = 0;
        sound_event(13);
    }
}

static void draw_info(void) {
    clear_screen_black();
    draw_outer_border();
    /* 0x10cf:9 fill black interior (3,11)-(316,185) */
    gfx_fill_rect(3, 11, 316, 185, 0);
    int page = g_info_start + g_info_page;
    if (page < 0) page = 0;
    if (page >= NM_HELP_PAGES) page = NM_HELP_PAGES - 1;
    for (int i = 0; i < NM_HELP_LINES; i++) {
        char line[NM_HELP_COLS + 1];
        memcpy(line, nm_help_pages[page][i], NM_HELP_COLS);
        line[NM_HELP_COLS] = 0;
        int y = 15 + i * 10;
        gfx_draw_text(12, y, line, ui_fg(), 8);
    }
    /* Draw sprite metadata entries (entities 0..5 at (y,x) from tail) */
    for (int i = 0; i < 6; i++) {
        int y = (int16_t)(nm_help_meta[page][i*4] | (nm_help_meta[page][i*4+1] << 8));
        int x = (int16_t)(nm_help_meta[page][i*4+2] | (nm_help_meta[page][i*4+3] << 8));
        if (y < 0 || x < 0) continue;
        int sheet = 0x3ee + i;
        int frame = 15; /* original 0x120d2 sets frame 0xf */
        const NmBtmp *bt = nm_get_btmp(sheet);
        if (!bt || frame >= bt->count) continue;
        const NmBtmpEntry *ent = &bt->entries[frame];
        const NmPcx *pcx = nm_get_pcx((int)ent->id);
        if (!pcx) continue;
        int sx = ent->b, sy = ent->a;
        int left = x + 4, top = y + 1, right = x + 44, bottom = y + 29;
        /* 0x120d2 -> 0x11f26 clips entity draws to the board rect using an
           else-if chain of four bounds tests. */
        if (left <= 0x14) { sx += 0x14 - left + 1; left = 0x15; }
        else if (top < 0x1a) { sy += 0x1a - top + 1; top = 0x1b; }
        else if (right > 0x134) right = 0x135;
        else if (bottom > 0xb0) bottom = 0xb1;
        if (left >= right || top >= bottom) continue;
        gfx_blit_pcx_region(pcx, sx, sy, left, top,
                            right - left + 1, bottom - top + 1);
    }
    gfx_draw_text(50, 191, "Press Space Bar to continue.", ui_fg(), 8);
}

static void draw_options(void) {
    clear_screen_black();
    draw_text_box(0x48, 0, 3, 0, 3, "Options");
    gfx_draw_text(5, 32, "Choose an option:", ui_fg(), 8);
    draw_text_box(0x04, 172, 3, 0, 3,
        "Use Arrows to move, then press Enter.\nEscape: Main Menu\n");
    for (int i = 0; i < 6; i++) {
        int y = 72 + i * 11;
        const char *item = option_items[i];
        char joybuf[32];
        if (i == 4) {
            /* 0xeef5..0xef32: enabled joystick shows " Turn Joystick OFF "
               (action label), disabled shows the original " Turn Joystick ON  ". */
            item = (cfg_get_byte(0x52) & 1) ?
                   " Turn Joystick OFF " : " Turn Joystick ON  ";
        }
        draw_list_item(50, y, item, i + 1, 1,
                       (g_opt_sel == i + 1));
    }
}

static void clean_mode_name(int mode, char *out, int n) {
    const char *mn = nm_mode_names[mode];
    int k = 0;
    for (const char *p = mn; *p && k < n - 1; p++)
        if (*p != ' ') out[k++] = *p;
    out[k] = 0;
}

static void draw_play_again(void) {
    clear_screen_black();
    draw_outer_border();
    char mode[32], buf[96];
    clean_mode_name(g_game.selected_mode, mode, sizeof(mode));
    snprintf(buf, sizeof(buf), "Do you want to play %s again?", mode);
    int w = (int)strlen(buf) * 8;
    /* 0x1056:0xc center helper uses screenWidth/2 +20 - width/2 = 164-w/2. */
    gfx_draw_text(164 - w / 2, 85, buf, ui_fg(), 8);
    int sel = g_prompt_return; /* 0=Yes, 1=No */
    draw_list_item(115, 105, " Yes ", 1, 0, sel == 0);
    draw_list_item(165, 105, " No ", 2, 0, sel == 1);
}

static void draw_option_difficulty(void) {
    clear_screen_black();
    draw_text_box(0x48, 0, 3, 0, 3, "Select Difficulty");
    gfx_draw_text(5, 25, "Current Difficulty:", ui_fg(), 8);
    int d = cfg_get_word(0x26);
    if (d < 0 || d > 10) d = 0;
    gfx_draw_text(5 + 19 * 8, 25, nm_difficulty_names[d], ui_fg(), 8);
    gfx_draw_text(5, 37, "Choose a level:", ui_fg(), 8);
    draw_text_box(0x04, 172, 3, 0, 3,
        "Use Arrows to move, then press Enter.\nEscape: Options Menu");
    for (int i = 0; i < 11; i++) {
        int y = 49 + i * 11;
        draw_list_item(50, y, nm_difficulty_names[i], i + 1, 1,
                       (g_opt_sub_sel == i));
    }
}

static void draw_field_value_font(int x, int y, const char *txt,
                                  int selected, int font) {
    int w = gfx_text_width(txt, font);
    if (selected) {
        gfx_fill_rect(x - 2, y - 1, x + w + 2, y + 8, ui_fg());
        gfx_draw_text(x, y, txt, 0, font);
    } else {
        gfx_draw_text(x, y, txt, ui_fg(), font);
    }
}

static void draw_field_value(int x, int y, const char *txt, int selected) {
    draw_field_value_font(x, y, txt, selected, 5);
}

static const char *content_row_name(int r) {
    static const char *names[6] = {
        "Multiples", "Factors", "Primes", "Equality", "Inequality", "Challenge"
    };
    return names[r];
}

/* DS:0x2026 allowable Range bounds per content row (Multiples, Factors,
   Primes, Equality, Inequality). */
static const int nm_content_allow_lo[5] = { 2, 3, 2, 1, 1 };
static const int nm_content_allow_hi[5] = { 20, 99, 199, 50, 50 };

static void draw_content_range_dialog(void) {
    int r = g_content_row;
    if (r < 0 || r > 4) r = 0;
    int lo = cfg_get_word(0x34 + r * 2);
    int hi = cfg_get_word(0x3e + r * 2);
    gfx_clear(0);
    char title[64];
    snprintf(title, sizeof(title), "Modify Range:%s", nm_mode_names[r]);
    draw_text_box(0x48, 0, 3, 0, 3, title);
    char buf[128];
    snprintf(buf, sizeof(buf), "Allowable range: %d - %d",
             nm_content_allow_lo[r], nm_content_allow_hi[r]);
    gfx_draw_text(5, 41, buf, ui_fg(), 8);
    gfx_draw_text(5, 65, "Current lower limit:", ui_fg(), 8);
    snprintf(buf, sizeof(buf), "%d", lo);
    gfx_draw_text(197, 65, buf, ui_fg(), 8);
    gfx_draw_text(5, 105, "Current upper limit: ", ui_fg(), 8);
    snprintf(buf, sizeof(buf), "%d", hi);
    gfx_draw_text(197, 105, buf, ui_fg(), 8);
    gfx_draw_text(5, 81, "Enter new lower limit:", ui_fg(), 8);
    gfx_draw_text(5, 121, "Enter new upper limit:", ui_fg(), 8);
    /* 0xa7e:0x2e3 fields at x=192; width = 8*(digits+1)+10 using the
       allowable upper-limit digit count; inner text area x=197. */
    int ah = nm_content_allow_hi[r];
    int digits = 0;
    do { digits++; ah /= 10; } while (ah > 0);
    int fx2 = 192 + 8 * (digits + 1) + 10;
    gfx_fill_rect(192, 73, fx2, 92, 0);
    gfx_rect(192, 73, fx2, 92, ui_fg());
    gfx_fill_rect(192, 113, fx2, 132, 0);
    gfx_rect(192, 113, fx2, 132, ui_fg());
    if (g_content_substage == 0) {
        gfx_draw_text(197, 78, g_content_input, ui_fg(), 8);
        if (!g_content_error) {
            int cx = 197 + (int)strlen(g_content_input) * 8;
            gfx_fill_rect(cx, 73 + 13, cx + 8, 73 + 15, ui_fg());
        }
    } else {
        gfx_draw_text(197, 118, g_content_input, ui_fg(), 8);
        if (!g_content_error) {
            int cx = 197 + (int)strlen(g_content_input) * 8;
            gfx_fill_rect(cx, 113 + 13, cx + 8, 113 + 15, ui_fg());
        }
    }
    draw_text_box(0x04, 172, 3, 0, 3,
        "Type number, then press Enter.\nEscape: Cancel changes\n");
    if (g_content_error) {
        char msg[160];
        if (g_content_error == 2) {
            snprintf(msg, sizeof(msg),
                "\nThe low limit must be equal to\n"
                "or less than the upper limit. \n");
        } else {
            snprintf(msg, sizeof(msg),
                "\nAllowable range: %d - %d\n\n"
                "The value entered      \n"
                "must be in this range. \n",
                nm_content_allow_lo[r], nm_content_allow_hi[r]);
        }
        draw_text_box(0xc3, 0, 3, 0, 3, msg);
        draw_text_box(0x46, 0x0fff, 3, 0, 3,
            "\nPress Space Bar to continue.\n");
    }
}

static void draw_content_maxmult_dialog(void) {
    gfx_clear(0);
    draw_text_box(0x48, 0, 3, 0, 3, "Modify Other: Multiples");
    int r = 0;
    int lo = cfg_get_word(0x34 + r * 2);
    int hi = cfg_get_word(0x3e + r * 2);
    int maxm = cfg_get_word(0x48);
    char buf[96];
    snprintf(buf, sizeof(buf), "Current target range: %d - %d", lo, hi);
    gfx_draw_text(5, 41, buf, ui_fg(), 8);
    snprintf(buf, sizeof(buf), "Current max. multiplier: %d", maxm);
    gfx_draw_text(5, 57, buf, ui_fg(), 8);
    if (g_content_substage == 0) {
        gfx_draw_text(5, 89, "Enter the max. multiplier:", ui_fg(), 8);
        gfx_draw_text(8, 105, "(Allowable range: 3 - 50)", ui_fg(), 8);
        gfx_fill_rect(220, 81, 254, 100, 0);
        gfx_rect(220, 81, 254, 100, ui_fg());
        gfx_draw_text(225, 86, g_content_input, ui_fg(), 8);
        int mcx = 225 + (int)strlen(g_content_input) * 8;
        gfx_fill_rect(mcx, 81 + 13, mcx + 8, 81 + 15, ui_fg());
        /* 0x1513b: highest munchable / product breakdown always shown. */
        int product = hi * maxm;
        char num[32], prod[32];
        snprintf(num, sizeof(num), "%d", hi);
        snprintf(prod, sizeof(prod), "%d", product);
        const char *calc1 = "The highest munch-able number is ";
        int px = 5;
        gfx_draw_text(px, 129, calc1, ui_fg(), 8);
        px += (int)strlen(calc1) * 8;
        gfx_draw_text(px, 129, prod, ui_fg(), 8);
        px += (int)strlen(prod) * 8;
        gfx_draw_text(px, 129, ".", ui_fg(), 8);

        snprintf(num, sizeof(num), "%d", maxm);
        px = 8;
        gfx_draw_text(px, 139, "( ", ui_fg(), 8);
        px += 2 * 8;
        gfx_draw_text(px, 139, num, ui_fg(), 8);
        px += (int)strlen(num) * 8;
        gfx_draw_text(px, 139, " \x06 ", ui_fg(), 8);
        px += 3 * 8;
        snprintf(num, sizeof(num), "%d", hi);
        gfx_draw_text(px, 139, num, ui_fg(), 8);
        px += (int)strlen(num) * 8;
        gfx_draw_text(px, 139, " = ", ui_fg(), 8);
        px += 3 * 8;
        gfx_draw_text(px, 139, prod, ui_fg(), 8);
        px += (int)strlen(prod) * 8;
        gfx_draw_text(px, 139, " )", ui_fg(), 8);
        draw_text_box(0x04, 172, 3, 0, 3,
            "Type number, then press Enter.\nEscape: Set Content\n");
    } else {
        snprintf(buf, sizeof(buf), "New max. multiplier: %d",
                 g_content_new_val);
        gfx_draw_text(5, 57, buf, ui_fg(), 8);
        draw_text_box(0x04, 172, 3, 0, 3,
            "Press Enter to accept.\nEscape: Cancel change\n");
    }
    if (g_content_error) {
        draw_text_box(0xc3, 0, 3, 0, 3,
            "\nAllowable range: 3 - 50\n\n"
            "The value entered      \n"
            "must be in this range. \n");
        draw_text_box(0x46, 0x0fff, 3, 0, 3,
            "\nPress Space Bar to continue.\n");
    }
}

static void draw_content_ops_dialog(void) {
    gfx_clear(0);
    int r = g_content_row;
    draw_text_box(0x48, 0, 3, 0, 3,
                  r == 3 ? "Modify Other: Equality " :
                           "Modify Other: Inequality ");
    gfx_draw_text(5, 33, "Operation", ui_fg(), 8);
    gfx_draw_text(200, 33, "Use", ui_fg(), 8);
    static const char *ops[4] = {
        "Addition ( \x02 )", "Subtraction ( \x04 )",
        "Multiplication ( \x06 )", "Division ( \x08 )"
    };
    int base = (r == 3) ? 0x4a : 0x4e;
    for (int k = 0; k < 4; k++) {
        int y = 49 + k * 24;
        gfx_draw_text(5, y, ops[k], ui_fg(), 8);
        draw_field_value_font(200, y, cfg_get_byte(base + k) ? " on " : " off ",
                              k == g_content_ops_row && !g_content_error, 8);
    }
    draw_text_box(0x04, 172, 3, 0, 3,
        "Use Arrows to move, Space Bar to change.\n"
        "Press Enter to accept changes.\nEscape: Cancel changes");
    if (g_content_error) {
        draw_text_box(0xc3, 0, 3, 0, 3,
            "\nAt least one operation must be\n"
            "set to \"on\".                  \n");
        draw_text_box(0x46, 0x0fff, 3, 0, 3,
            "\nPress Space Bar to continue.\n");
    }
}

static void draw_content_help_dialog(void) {
    gfx_clear(0);
    draw_text_box(0x48, 0, 3, 0, 3, "Set Content Help");
    const char *page =
        "Use:  The games marked \"yes\" are       \n"
        "currently available to use.  If more   \n"
        "than one game is available, the player \n"
        "is given a choice of games to play.    \n"
        "\n"
        "Range:  Changing these values can limit\n"
        "or expand the variety of numbers the   \n"
        "player will see.                       \n";
    if (g_content_substage != 0)
        page =
        "Sequence:  When sequence is \"in order,\"\n"
        "the key value displayed at the top of  \n"
        "the game screen will increment by one  \n"
        "for each new game screen.  When set to \n"
        "\"random,\" a new key value is randomly  \n"
        "selected within the target range.      \n"
        "\n"
        "Other:  In Multiples, this column shows\n"
        "which multiples of the key value are   \n"
        "used.  In Equality and Inequality, this\n"
        "column indicates which operations      \n"
        "( \x02 \x04 \x06 \x08 ) will be used.              \n";
    /* 0x150e1: flags 0, top 28 help page box then 0xa7e:0x906 prompt. */
    draw_text_box(0x00, 28, 3, 0, 3, page);
    draw_text_box(0x46, 0x0fff, 3, 0, 3,
        "\nPress Space Bar to continue.\n");
}

static void draw_option_content(void) {
    if (g_content_dialog == 1) { draw_content_range_dialog(); return; }
    if (g_content_dialog == 2) { draw_content_maxmult_dialog(); return; }
    if (g_content_dialog == 3) { draw_content_ops_dialog(); return; }
    if (g_content_dialog == 4) { draw_content_help_dialog(); return; }
    clear_screen_black();
    draw_text_box(0x48, 0, 3, 0, 3, "Set Content");
    gfx_draw_text(5, 25, "Current Difficulty:", ui_fg(), 8);
    int d = cfg_get_word(0x26);
    if (d < 0 || d > 10) d = 0;
    gfx_draw_text(5 + 19 * 8, 25, nm_difficulty_names[d], ui_fg(), 8);
    /* Column headers from 0x1489c */
    gfx_draw_text(5, 41, "Game", ui_fg(), 8);
    gfx_draw_text(96, 41, "Use ", ui_fg(), 8);
    gfx_draw_text(128, 41, " Range ", ui_fg(), 8);
    gfx_draw_text(193, 41, "Sequence ", ui_fg(), 8);
    gfx_draw_text(263, 41, "Other", ui_fg(), 8);
    for (int r = 0; r < 6; r++) {
        int y = 60 + r * 16;
        gfx_draw_text(5, y, content_row_name(r), ui_fg(), 8);
        int use = cfg_get_byte(0x28 + r);
        const char *usetext = use ? " yes " : " no ";
        if (r == 5) {
            int enabled = 0;
            for (int k = 0; k < 5; k++)
                if (cfg_get_byte(0x28 + k)) enabled++;
            if (enabled <= 1) usetext = " --- ";
        }
        draw_field_value(93, y, usetext,
                         r == g_content_row && g_content_col == 0);
        if (r == 5) continue;
        char rangebuf[32], seqbuf[16], otherbuf[16];
        int low = cfg_get_word(0x34 + r * 2);
        int high = cfg_get_word(0x3e + r * 2);
        int seq = cfg_get_byte(0x2e + r);
        snprintf(rangebuf, sizeof(rangebuf), "%4d - %-4d", low, high);
        draw_field_value(125, y, rangebuf,
                         r == g_content_row && g_content_col == 1);
        if (r != 2) {
            snprintf(seqbuf, sizeof(seqbuf), "%s",
                     seq == 1 ? " in order " : "  random  ");
            draw_field_value(193, y, seqbuf,
                             r == g_content_row && g_content_col == 2);
        }
        if (r == 0) {
            snprintf(otherbuf, sizeof(otherbuf), " up to %d ",
                     cfg_get_word(0x48));
            draw_field_value(257, y, otherbuf,
                             r == g_content_row && g_content_col == 3);
        } else if (r == 3 || r == 4) {
            int base = (r == 3) ? 0x4a : 0x4e;
            char ops[10];
            ops[0] = ' ';
            for (int k = 0; k < 4; k++) {
                ops[1 + k * 2] = cfg_get_byte(base + k) ?
                                 (char)(2 + k * 2) : ' ';
                ops[2 + k * 2] = ' ';
            }
            ops[9] = 0;
            draw_field_value(257, y, ops,
                             r == g_content_row && g_content_col == 3);
        }
    }
    draw_text_box(0x04, 172, 3, 0, 3,
        "Use Arrows to move, Space Bar to change.\n"
        "Press Enter to accept changes.\nEscape: Cancel changes");
    /* F1: Help at bottom-right (0x14aa5..0x14ae2) */
    gfx_draw_text(319 - 9 * 8, 190, "F1: Help ", ui_fg(), 8);
    if (g_content_error == 3) {
        draw_text_box(0xc3, 0, 3, 0, 3,
            "\nYou have selected no games.     \n"
            "Please select at least one game.\n");
        draw_text_box(0x46, 0x0fff, 3, 0, 3,
            "\nPress Space Bar to continue.\n");
    }
}

static void draw_option_erase(void) {
    clear_screen_black();
    if (g_erase_target == 99) {
        /* 0x14f02: title/footer boxes plus the exact 0xc0 vertically centered
           warning text box (DS:0x221e, including its padding spaces) and
           the generic Yes/No widget at DS:0x22c4 coords (y=121, x=105/155). */
        clear_screen_black();
        draw_text_box(0x48, 0, 3, 0, 3, "Erase Hall of Fame: ALL lists");
        draw_text_box(0x04, 172, 3, 0, 3,
            "Use Arrows to move, then press Enter.\nEscape: Cancel");
        draw_text_box(0xc0, 0, 3, 0, 3,
            "You are about to PERMANENTLY delete ALL\n"
            "of the entries from ALL of the Hall of \n"
            "Fame lists.                            \n"
            "\n"
            "Do you really want to do this?         \n"
            "\n\n\n\n");
        draw_list_item(105, 121, " Yes ", 1, 0, g_erase_all_yes == 1);
        draw_list_item(155, 121, " No ", 2, 0, g_erase_all_yes == 0);
        return;
    }
    draw_text_box(0x48, 0, 3, 0, 3, "Select Hall of Fame");
    gfx_draw_text(5, 41, "Choose a Hall of Fame to erase:", ui_fg(), 8);
    draw_text_box(0x04, 172, 3, 0, 3,
        "Use Arrows to move, then press Enter.\nEscape: Options Menu");
    /* The original list table DS:0x4e8 always contains all six modes (not
       just the enabled subset) followed by the dynamically supplied
       " Erase ALL Lists " entry at index 7 (1-based). */
    for (int i = 0; i < 6; i++) {
        int y = ERASE_SELECT_Y0 + i * ERASE_SELECT_STEP;
        draw_list_item(80, y, nm_mode_names[i], i + 1, 1,
                       (g_opt_sub_sel == i));
    }
    int yall = ERASE_SELECT_Y0 + 6 * ERASE_SELECT_STEP;
    draw_list_item(80, yall, " Erase ALL Lists ", 7, 1,
                   (g_opt_sub_sel == 6));
}

static void draw_option_erase_mode(void) {
    /* 0x0a20:0x0f1 per-mode Hall of Fame entry deletion screen. */
    clear_screen_black();
    char title[64];
    const char *mn = nm_mode_names[g_erase_mode];
    char clean[32]; int n = 0;
    for (const char *p = mn; *p && n < 31; p++)
        if (*p != ' ') clean[n++] = *p;
    clean[n] = 0;
    snprintf(title, sizeof(title), "Erase Hall of Fame:%s", nm_mode_names[g_erase_mode]);
    draw_text_box(0x48, 0, 3, 0, 3, title);
    if (g_erase_entry_count == 0) {
        if (g_erase_empty_after_delete) {
            draw_text_box(0x80, 0, 3, 0, 3,
                "There are no more entries in the\nHall of Fame.\n");
            draw_text_box(0x04, 172, 3, 0, 3,
                "\nPress Enter to accept changes.\nEscape: Cancel changes");
        } else {
            draw_text_box(0x80, 0, 3, 0, 3,
                "\nThere are currently no entries in the\nHall of Fame.\n");
            draw_text_box(0x46, 0x0fff, 3, 0, 3,
                "\nPress Space Bar to continue.\n");
        }
        return;
    }
    for (int i = 0; i < g_erase_entry_count; i++) {
        int y = ERASE_ENTRY_Y0 + i * ERASE_ENTRY_STEP;
        char item[64];
        snprintf(item, sizeof(item), " %s ", g_erase_entries[i].name);
        draw_list_item(40, y, item, i + 1, 1,
                       (g_erase_entry_sel == i));
    }
    draw_text_box(0x04, 172, 3, 0, 3,
        "Use arrows to move, Space Bar to delete.\n"
        "Press Enter to accept changes.\n"
        "Escape: Cancel changes");
}

static void draw_option_password(void) {
    clear_screen_black();
    draw_text_box(0x48, 0, 3, 0, 3, "Set Password");
    gfx_draw_text(5, 32, "Enter a new password:", ui_fg(), 8);
    gfx_rect(110, 50, 208, 69, ui_fg());
    gfx_draw_text(115, 55, g_pw_draft, ui_fg(), 8);
    if (!g_pw_editing_hint) {
        int pcx = 115 + (int)strlen(g_pw_draft) * 8;
        gfx_fill_rect(pcx, 50 + 13, pcx + 8, 50 + 15, ui_fg());
    }
    gfx_draw_text(5, 77, "Enter a hint:", ui_fg(), 8);
    gfx_rect(1, 95, 317, 114, ui_fg());
    gfx_draw_text(6, 100, g_pw_hint_draft, ui_fg(), 5);
    if (g_pw_editing_hint) {
        int hcx = 6 + gfx_text_width(g_pw_hint_draft, 5);
        gfx_fill_rect(hcx, 95 + 13, hcx + 6, 95 + 15, ui_fg());
    }
    draw_text_box(0x04, 172, 3, 0, 3,
        "Type entry, then press Enter.\nEscape: Options Menu\n");
}

static void draw_option_password_prompt(void) {
    clear_screen_black();
    draw_text_box(0x48, 0, 3, 0, 3, "Options");
    gfx_draw_text(5, 32, "Enter the password:", ui_fg(), 8);
    /* 0xecc4/0xa7e:0x2e3: 10-char field centered via flags=1 gives
       x=110..208, y=80..99 with inner text at (115,85). */
    gfx_fill_rect(110, 80, 208, 99, 0);
    gfx_rect(110, 80, 208, 99, ui_fg());
    gfx_draw_text(115, 85, g_pw_attempt, ui_fg(), 8);
    if (!g_pw_rejected) {
        int pcx = 115 + (int)strlen(g_pw_attempt) * 8;
        gfx_fill_rect(pcx, 80 + 13, pcx + 8, 80 + 15, ui_fg());
    }
    char hint[64];
    cfg_get_string(0x53, hint, 50);
    if (hint[0]) {
        int w = gfx_text_width(hint, 5);
        gfx_draw_text((SCREEN_W - 1 - w) / 2, 120, hint, ui_fg(), 5);
    }
    draw_text_box(0x04, 172, 3, 0, 3,
        "Type entry, then press Enter.\nEscape: Main Menu");
    if (g_pw_rejected) {
        /* The rejection modal draws over the prompt (including its footer),
           exactly as 0xaf6a does after the failed 0xecc4 input attempt. */
        draw_text_box(0xc3, 0, 3, 0, 3,
            "\nThat password is not correct.\n\nPlease try again.\n\n");
        draw_text_box(0x46, 0x0fff, 3, 0, 3,
            "\nPress Space Bar to continue.\n");
    }
}

static void draw_option_calibrate(void) {
    clear_screen_black();
    draw_text_box(0x48, 0, 3, 0, 3, "Calibrate Joystick");
    static const char *prompts[6] = {
        "\nCenter your joystick.\n",
        "\nPosition your joystick: left\n",
        "\nPosition your joystick: right\n",
        "\nPosition your joystick: up\n",
        "\nPosition your joystick: down\n",
        "\nYour joystick is ready for use.\n"
    };
    const char *prompt = (g_cal_step < 0) ?
        "\nAttach joystick to computer.\n" :
        prompts[g_cal_step > 5 ? 5 : g_cal_step];
    /* 0xa7e:0x78a -> 0xaf6a: flags 0xc3 centered modal, wait ESC/Enter/Space. */
    draw_text_box(0xc3, 0, 3, 0, 3, prompt);
    draw_text_box(0x04, 172, 3, 0, 3,
        "Press Space Bar to continue.\nEscape: Options Menu");
}

static void draw_name_entry(void) {
    /* 0xc8d3 builds the same static buffer that starts with
       "\nCongratulations!\n", appends the selected header, then the tail
       template "\n\n\n\n\n\nType your name, and press Enter.\n". */
    const char *header = "You made it into the\nNumber Munchers Hall of Fame!";
    if (g_name_msg_kind == 2)
        header = "You have the Number Munchers\nHall of Fame best score!";
    else if (g_name_msg_kind == 3)
        header = "A Number Munchers Hall of Fame\nperfect score!!!";
    char text[512];
    snprintf(text, sizeof(text),
             "\nCongratulations!\n%s\n\n\n\n\n\n"
             "Type your name, and press Enter.\n", header);
    draw_text_box(0xc3, 10, 3, 0, 3, text);
    /* 0xa7e:0x2e3 field: rect (50,96)-(268,115), white outline, text at
       (55,101) using the 8x8 font. */
    gfx_fill_rect(50, 96, 268, 115, 0);
    gfx_rect(50, 96, 268, 115, ui_fg());
    gfx_draw_text(55, 101, g_name_input, ui_fg(), 8);
    /* Original input cursor is the 3-row underline at box top +13. */
    int ncx = 55 + g_name_len * 8;
    gfx_fill_rect(ncx, 96 + 13, ncx + 8, 96 + 15, ui_fg());
}

static void name_entry_commit(void) {
    if (g_name_len == 0) {
        strcpy(g_name_input, "The Unknown Muncher");
        g_name_len = (int)strlen(g_name_input);
    }
    int pos = hof_insert_mode(g_game.selected_mode, g_name_input,
                              g_game.score);
    if (pos >= 0) {
        g_hof_highlight_mode = g_game.selected_mode;
        g_hof_highlight = pos;
    }
    ui_save_cfg();
    if (g_name_then_hall) {
        g_name_then_hall = 0;
        g_hall_return = ST_PLAY_AGAIN;
        ui_enter_hall(g_game.selected_mode, 1);
    } else {
        ui_enter_menu();
    }
}

void game_finish_to_ui(void) {
    if (g_state != ST_GAME) return;
    /* 0x88b2 always runs the normal name-entry/Hall/play-again sequence,
       including after a confirmed quit; score is clamped at 0xc66b..0xc682
       when the name-entry/Hall path starts. */
    if (g_game.score > 1000000u) g_game.score = 1000000u;
    HofEntry list[HOF_MAX];
    int count = 0;
    hof_load_mode(g_game.selected_mode, list, &count);
    if (hof_qualifies(list, count, g_game.score)) {
        int pos = 0;
        while (pos < count && list[pos].score >= g_game.score) pos++;
        if (g_game.score >= 1000000u) g_name_msg_kind = 3;
        else if (pos == 0) g_name_msg_kind = 2;
        else g_name_msg_kind = 1;
        g_name_then_hall = 1;
        ui_enter_name_entry();
    } else {
        /* 0x0c744..0x0c754: non-qualifying path clears displayed name and
           score before opening the Hall so no stale entry gets highlighted. */
        g_name_input[0] = 0;
        g_name_len = 0;
        g_game.score = 0;
        g_hall_return = ST_PLAY_AGAIN;
        ui_enter_hall(g_game.selected_mode, 1);
    }
}

void ui_draw(void) {
    if (g_cfg_save_error) {
        if (g_cfg_save_error_bg_valid)
            memcpy(g_fb, g_cfg_save_error_bg, sizeof(g_fb));
        draw_save_error_dialog();
        g_last_draw_state = g_state;
        return;
    }
    if (g_ui_wipe_mode && g_state != ST_TITLE && g_state != ST_HALL) {
        g_ui_wipe_mode = 0;
        gfx_transition_cancel();
    }
    if (g_ui_wipe_mode) {
        /* Original blocking wipes cover the previous screen before the new
           title/Hall artwork and palette are drawn.  The solid wipe overlay
           starts from its saved previous-screen snapshot. */
        gfx_transition_apply();
        g_last_draw_state = g_state;
        return;
    }
    switch (g_state) {
    case ST_VERSION: draw_version(); break;
    case ST_TITLE: draw_title(); break;
    case ST_MENU: draw_main_menu(); break;
    case ST_MENU_PLAY_PROMPT: draw_prompt_instructions(); break;
    case ST_MODE_SELECT: draw_mode_select(); break;
    case ST_HOF_SELECT: draw_hof_select(); break;
    case ST_HALL: draw_hall(); break;
    case ST_INFO: draw_info(); break;
    case ST_OPTIONS: draw_options(); break;
    case ST_OPT_DIFFICULTY: draw_option_difficulty(); break;
    case ST_OPT_CONTENT: draw_option_content(); break;
    case ST_OPT_ERASE: draw_option_erase(); break;
    case ST_OPT_ERASE_MODE: draw_option_erase_mode(); break;
    case ST_OPT_PASSWORD: draw_option_password(); break;
    case ST_OPT_PASSWORD_PROMPT: draw_option_password_prompt(); break;
    case ST_OPT_CALIBRATE: draw_option_calibrate(); break;
    case ST_GAME: game_draw(); break;
    case ST_NAME_ENTRY: draw_name_entry(); break;
    case ST_PLAY_AGAIN: draw_play_again(); break;
    }
    if (gfx_transition_active()) gfx_transition_apply();
    if (g_state == ST_TITLE && g_title_sound13_pending) {
        g_title_sound13_pending = 0;
        sound_event(13);
    }
    g_last_draw_state = g_state;
}

/* ---- input handling ---- */

static void apply_difficulty_preset(int d) {
    cfg_set_word(0x26, d);
    for (int r = 0; r < 6; r++) {
        const ContentRow *cr = &nm_difficulty[d][r];
        cfg_set_byte(0x28 + r, cr->use);
        if (r < 5) {
            cfg_set_word(0x34 + r * 2, cr->low);
            cfg_set_word(0x3e + r * 2, cr->high);
        }
        if (r < 5) cfg_set_byte(0x2e + r, cr->seq == 1 ? 1 : 0);
        if (r == 0) cfg_set_word(0x48, cr->other);
        else if (r == 3 || r == 4) {
            int base = (r == 3) ? 0x4a : 0x4e;
            for (int k = 0; k < 4; k++)
                cfg_set_byte(base + k, (cr->other >> k) & 1);
        }
    }
}

static void content_input_key(int key, int max_digits) {
    int n = (int)strlen(g_content_input);
    if (key == K_BACKSPACE || key == K_LEFT) {
        if (n > 0) g_content_input[n - 1] = 0;
        g_content_error = 0;
        return;
    }
    if (key == K_HOME) {
        g_content_input[0] = 0;
        g_content_error = 0;
        return;
    }
    if (key >= '0' && key <= '9') {
        if (n < max_digits) {
            g_content_input[n] = (char)key;
            g_content_input[n + 1] = 0;
            g_content_error = 0;
        }
    }
}

static void content_open_range(void) {
    g_content_dialog = 1;
    g_content_substage = 0;
    g_content_input[0] = 0;
    g_content_error = 0;
    g_content_range_lo_old = cfg_get_word(0x34 + g_content_row * 2);
    g_content_range_hi_old = cfg_get_word(0x3e + g_content_row * 2);
    g_content_range_lo_new = g_content_range_lo_old;
    g_content_range_hi_new = g_content_range_hi_old;
}

static void content_open_maxmult(void) {
    g_content_dialog = 2;
    g_content_substage = 0;
    g_content_input[0] = 0;
    g_content_error = 0;
    g_content_old_val = cfg_get_word(0x48);
    g_content_new_val = g_content_old_val;
}

static void content_open_ops(void) {
    int base = g_content_row == 3 ? 0x4a : 0x4e;
    g_content_dialog = 3;
    g_content_ops_row = 0;
    g_content_error = 0;
    g_content_ops_backup = 0;
    for (int k = 0; k < 4; k++)
        if (cfg_get_byte(base + k)) g_content_ops_backup |= (1 << k);
}

static void update_content_from_keys(int key) {
    if (g_content_error) {
        if (key == K_SPACE || key == K_ENTER || key == K_ESC) {
            int err = g_content_error;
            g_content_error = 0;
            g_content_input[0] = 0;
            if (err == 2) g_content_substage = 0;
        }
        return;
    }
    if (g_content_dialog == 1) { /* Modify Range */
        int r = g_content_row;
        if (r < 0 || r > 4) r = 0;
        int alo = nm_content_allow_lo[r];
        int ahi = nm_content_allow_hi[r];
        if (key == K_ESC) {
            /* Both values are committed only after both inputs validate;
               Esc discards typed text and cancels back to the table. */
            cfg_set_word(0x34 + r * 2, g_content_range_lo_old);
            cfg_set_word(0x3e + r * 2, g_content_range_hi_old);
            g_content_input[0] = 0;
            g_content_dialog = 0;
            g_content_error = 0;
            return;
        }
        if (key == K_ENTER) {
            /* The shared text input (0x1405c) ignores Enter while the field
               is shorter than its minimum length 1. */
            if (g_content_input[0] == 0) return;
            int v = atoi(g_content_input);
            int ok = v >= alo && v <= ahi;
            if (!ok) {
                g_content_error = 1;
                return;
            }
            if (g_content_substage == 0) {
                g_content_range_lo_new = v;
                g_content_substage = 1;
                g_content_input[0] = 0;
                g_content_error = 0;
                return;
            }
            g_content_range_hi_new = v;
            if (g_content_range_lo_new > g_content_range_hi_new) {
                /* 0x1451c shows the low<=upper modal over the current
                   upper-limit screen; dismissing it restarts at the lower
                   limit with a cleared field. */
                g_content_error = 2;
                return;
            }
            cfg_set_word(0x34 + r * 2, g_content_range_lo_new);
            cfg_set_word(0x3e + r * 2, g_content_range_hi_new);
            g_content_dialog = 0;
            g_content_error = 0;
            return;
        }
        int ah = nm_content_allow_hi[r];
        int maxdigits = 0;
        do { maxdigits++; ah /= 10; } while (ah > 0);
        content_input_key(key, maxdigits);
        return;
    }
    if (g_content_dialog == 2) { /* Modify Other: Multiples */
        if (g_content_substage == 1) {
            /* 0x1543c confirmation waits on DS:0x864 (Esc/Enter/Space);
               Esc returns to numeric input, Enter or Space commits. */
            if (key == K_ESC) {
                g_content_substage = 0;
                g_content_input[0] = 0;
                g_content_error = 0;
            } else if (key == K_ENTER || key == K_SPACE) {
                cfg_set_word(0x48, g_content_new_val);
                g_content_dialog = 0;
            }
            return;
        }
        if (key == K_ESC) {
            cfg_set_word(0x48, g_content_old_val);
            g_content_input[0] = 0;
            g_content_dialog = 0;
            return;
        }
        if (key == K_ENTER) {
            if (g_content_input[0] == 0) return;
            int v = atoi(g_content_input);
            if (v < 3 || v > 50) {
                g_content_error = 1;
            } else {
                g_content_new_val = v;
                g_content_substage = 1;
                g_content_error = 0;
            }
            return;
        }
        content_input_key(key, 2);
        return;
    }
    if (g_content_dialog == 3) { /* Modify Other: operations */
        int base = g_content_row == 3 ? 0x4a : 0x4e;
        if (key == K_ESC) {
            for (int k = 0; k < 4; k++)
                cfg_set_byte(base + k, (g_content_ops_backup >> k) & 1);
            g_content_dialog = 0;
            return;
        }
        if (ui_list_nav_key(key, 4, &g_content_ops_row)) return;
        if (key == K_SPACE || key == K_ENTER) {
            int mask = 0;
            for (int k = 0; k < 4; k++)
                if (cfg_get_byte(base + k)) mask |= (1 << k);
            if (key == K_ENTER) {
                if (mask == 0) g_content_error = 1;
                else { g_content_error = 0; g_content_dialog = 0; }
                return;
            }
            int bit = g_content_ops_row;
            int newbit = !cfg_get_byte(base + bit);
            /* 0x145ac toggles unconditionally on Space; all-off is only
               validated by the Enter branch above. */
            g_content_error = 0;
            cfg_set_byte(base + bit, newbit);
        }
        return;
    }
    if (g_content_dialog == 4) { /* F1 help */
        if (key == K_ESC) { g_content_dialog = 0; return; }
        if (key == K_SPACE || key == K_ENTER) {
            if (g_content_substage == 0) g_content_substage = 1;
            else { g_content_dialog = 0; g_content_substage = 0; }
        }
        return;
    }
    int r = g_content_row;
    int c = g_content_col;
    if (r < 0 || r > 5) return;
    if (key == K_F1) { g_content_dialog = 4; g_content_substage = 0; return; }
    if (key == K_ESC) {
        /* 0x145ac cancel path restores the working copy from before entry. */
        memcpy(g_cfg, g_content_backup, CFG_SIZE);
        ui_enter_options_keep();
        return;
    }
    if (key == K_ENTER) {
        /* 0x14c52: Enter rejects a configuration with no games enabled
           (0x14c7c modal), otherwise accepts/saves the working config. */
        int enabled = 0;
        for (int k = 0; k < 5; k++)
            if (cfg_get_byte(0x28 + k)) enabled++;
        if (enabled <= 0) {
            g_content_error = 3;
            return;
        }
        if (enabled == 1) cfg_set_byte(0x28 + 5, 0); /* 0x14c52..0x14c68 */
        ui_save_cfg();
        ui_enter_options_keep();
        return;
    }
    if (key == K_UP || key == K_DOWN) {
        int d = (key == K_UP) ? -1 : 1;
        int nr = r;
        for (int k = 0; k < 6; k++) {
            nr = (nr + d + 6) % 6;
            if (g_content_active[nr][c]) break;
        }
        g_content_row = nr;
        return;
    }
    if (key == K_LEFT || key == K_RIGHT) {
        int d = (key == K_LEFT) ? -1 : 1;
        int nc = c;
        for (int k = 0; k < 4; k++) {
            nc = (nc + d + 4) % 4;
            if (g_content_active[r][nc]) break;
        }
        g_content_col = nc;
        return;
    }
    if (key == K_SPACE) {
        if (c == 0) {
            int v = cfg_get_byte(0x28 + r);
            cfg_set_byte(0x28 + r, !v);
        } else if (c == 1 && r < 5) {
            content_open_range();
        } else if (c == 2 && r < 5 && r != 2) {
            int v = cfg_get_byte(0x2e + r);
            cfg_set_byte(0x2e + r, v ? 0 : 1);
        } else if (c == 3) {
            if (r == 0) content_open_maxmult();
            else if (r == 3 || r == 4) content_open_ops();
        }
    }
}

/* Generic numbered list widget 0xe00b key semantics (simple visible-list
   path): Up/Left previous (wrapping), Down/Right next (wrapping), Home/End,
   and 0..9 direct item selection.  Returns 1 when the key was consumed and
   stores the new 0-based selection in *sel. */
static int ui_list_nav_key(int key, int count, int *sel)
{
    if (count <= 0) return 0;
    if (key == K_UP || key == K_LEFT) {
        *sel = (*sel <= 0) ? count - 1 : *sel - 1;
        return 1;
    }
    if (key == K_DOWN || key == K_RIGHT) {
        *sel = (*sel >= count - 1) ? 0 : *sel + 1;
        return 1;
    }
    if (key == K_HOME) { *sel = 0; return 1; }
    if (key == K_END) { *sel = count - 1; return 1; }
    if (key >= '0' && key <= '9') {
        int k = key;
        if (*sel == 0) {
            int threshold = k - 0x26;
            if (count >= threshold) k += 0x0a;
        }
        int idx = k - 0x30;
        if (idx > 0 && idx <= count) {
            *sel = idx - 1;
            return 1;
        }
    }
    return 0;
}

void ui_key(int key) {
    if (g_cfg_save_error) {
        g_cfg_save_error = 0;
        g_cfg_save_error_bg_valid = 0;
        return;
    }
    switch (g_state) {
    case ST_VERSION:
        g_version_timer = 0.0;
        if (g_version_anim_step < VERSION_ANIM_STEPS - 1) {
            /* Animation is synchronous in the original (0xcdf6) and cannot
               be skipped; remember the key for the post-animation wait. */
            g_version_key_pending = 1;
        } else {
            ui_enter_title();
        }
        break;
    case ST_TITLE:
        if (g_title_exit_timer > 0.0) break;
        /* 0xd27c..0xd28b: title action (1) stops sound, runs the 15-tick
           wait (16 transitions) then schedules main menu action 7. */
        sound_stop_all();
        g_title_exit_timer = 16.0 / ORIGINAL_TICKS_PER_SECOND;
        break;
    case ST_MENU:
        g_attract_idle = 0.0;
        {
            int sel = g_menu_sel - 1;
            if (ui_list_nav_key(key, 5, &sel)) {
                g_menu_sel = sel + 1;
                break;
            }
        }
        if (key == K_ENTER) {
            switch (g_menu_sel) {
            case 1:
                g_prompt_return = 1; /* No selected initially? original starts? */
                g_state = ST_MENU_PLAY_PROMPT;
                break;
            case 2:
                ui_enter_hof_select();
                break;
            case 3:
                ui_enter_info(0, 6, ST_MENU);
                break;
            case 4:
                if (cfg_get_byte(0x153))
                    ui_enter_option_password_prompt();
                else
                    ui_enter_options();
                break;
            case 5:
                g_running = 0;
                break;
            }
        } else if (key == K_ESC) {
            /* 0xe7e3 returns 0; action-7 handler 0x1299c starts attract/demo
               action 2 rather than quitting. */
            g_attract_idle = 0.0;
            g_state = ST_GAME;
            game_start_demo();
        }
        break;
    case ST_MENU_PLAY_PROMPT:
        /* 0x1218:0x0def generic Yes/No widget: Left/Y selects Yes, Right/N
           selects No, Up/Down do nothing, any other non-Esc key confirms the
           current selection, Esc cancels back to the main menu. */
        if (key == K_LEFT || key == 'y' || key == 'Y') {
            g_prompt_return = 0; /* Yes */
        } else if (key == K_RIGHT || key == 'n' || key == 'N') {
            g_prompt_return = 1; /* No */
        } else if (key == K_UP || key == K_DOWN) {
            /* no change */
        } else if (key == K_ESC) {
            ui_enter_menu();
        } else {
            if (g_prompt_return == 0) {
                /* Yes: show instructions pages 6..10 */
                g_info_return_state = ST_MENU;
                g_info_cancel = 1; /* mark came from prompt */
                ui_enter_info(6, 5, ST_MENU_PLAY_PROMPT);
            } else {
                /* 0x12a6a returns 1 for No/other keys so play continues to
                   the mode selector; only Esc (or Esc during instructions)
                   returns 0 and aborts to the main menu. */
                ui_enter_mode_select(g_last_selected_mode);
            }
        }
        break;
    case ST_MODE_SELECT:
        if (ui_list_nav_key(key, g_mode_count, &g_mode_sel)) break;
        if (key == K_ENTER) {
            if (g_mode_sel >= 0 && g_mode_sel < g_mode_count) {
                int mode = g_mode_list[g_mode_sel];
                g_last_selected_mode = mode;
                cfg_set_word(0x15e, mode);
                g_state = ST_GAME;
                game_start(mode);
            }
        } else if (key == K_ESC) {
            ui_enter_menu();
        }
        break;
    case ST_HOF_SELECT:
        if (ui_list_nav_key(key, g_mode_count, &g_hof_sel)) break;
        if (key == K_ENTER) {
            int mode = g_mode_list[g_hof_sel];
            g_last_selected_mode = mode;
            g_hall_return = ST_MENU;
            g_hof_highlight = -1;
            g_hof_highlight_mode = -1;
            ui_enter_hall(mode, 7);
        } else if (key == K_ESC) {
            ui_enter_menu_keep();
        }
        break;
    case ST_HALL: {
        int accept = key != 0;
        if (g_hall_wait_space)
            accept = (key == K_SPACE || key == K_ENTER || key == K_ESC);
        if (accept) {
            g_hof_highlight = -1;
            g_hof_highlight_mode = -1;
            if (g_hall_return == ST_PLAY_AGAIN) {
                g_hall_return = ST_MENU;
                g_prompt_return = 0; /* Yes initially selected (0xc89e pushes 1) */
                g_state = ST_PLAY_AGAIN;
            } else {
                ui_enter_menu_keep();
            }
        }
        break;
    }
    case ST_INFO:
        if (key == K_ESC) {
            if (g_info_return_state == ST_MENU_PLAY_PROMPT)
                ui_enter_menu();
            else
                g_state = g_info_return_state;
        } else if (key == K_SPACE || key == K_ENTER) {
            g_info_page++;
            if (g_info_start == 6 && g_info_page == 1) sound_event(14);
            if (g_info_page >= g_info_count) {
                if (g_info_return_state == ST_MENU_PLAY_PROMPT) {
                    /* completed instructions -> proceed to mode select */
                    g_prompt_return = 1;
                    ui_enter_mode_select(g_last_selected_mode);
                } else {
                    g_state = g_info_return_state;
                }
            }
        }
        break;
    case ST_PLAY_AGAIN:
        /* 0xc759 generic Yes/No widget (initial selection Yes): same key
           semantics as the play prompt; Esc or confirmed No return to menu. */
        if (key == K_LEFT || key == 'y' || key == 'Y') {
            g_prompt_return = 0; /* Yes */
        } else if (key == K_RIGHT || key == 'n' || key == 'N') {
            g_prompt_return = 1; /* No */
        } else if (key == K_UP || key == K_DOWN) {
            /* no change */
        } else if (key == K_ESC) {
            ui_enter_menu();
        } else {
            if (g_prompt_return == 0) {
                g_state = ST_GAME;
                game_start(g_game.selected_mode);
            } else {
                ui_enter_menu();
            }
        }
        break;
    case ST_OPTIONS:
        if (key == K_ESC) { ui_enter_menu_keep(); break; }
        {
            int sel = g_opt_sel - 1;
            if (ui_list_nav_key(key, 6, &sel)) {
                g_opt_sel = sel + 1;
                break;
            }
        }
        if (key == K_ENTER) {
            switch (g_opt_sel) {
            case 1: ui_enter_option_difficulty(); break;
            case 2: ui_enter_option_content(); break;
            case 3: ui_enter_option_erase(); break;
            case 4: ui_enter_option_password(); break;
            case 5: {
                /* Toggle joystick enabled bit 0 at cfg 0x52. */
                int v = cfg_get_byte(0x52);
                cfg_set_byte(0x52, v ^ 1);
                ui_save_cfg();
                break;
            }
            case 6:
                ui_enter_option_calibrate();
                break;
            }
        }
        break;
    case ST_OPT_DIFFICULTY:
        if (ui_list_nav_key(key, 11, &g_opt_sub_sel)) break;
        if (key == K_ENTER) {
            apply_difficulty_preset(g_opt_sub_sel);
            ui_save_cfg();
            ui_enter_options_keep();
        } else if (key == K_ESC) ui_enter_options_keep();
        break;
    case ST_OPT_CONTENT:
        update_content_from_keys(key);
        break;
    case ST_OPT_ERASE:
        if (g_erase_target == 99) {
            /* 0x1218:0x0def generic Yes/No widget (initial selection No). */
            if (key == K_LEFT || key == 'y' || key == 'Y') {
                g_erase_all_yes = 1;
            } else if (key == K_RIGHT || key == 'n' || key == 'N') {
                g_erase_all_yes = 0;
            } else if (key == K_UP || key == K_DOWN) {
                /* no change */
            } else if (key == K_ESC) {
                g_erase_target = -1;
                g_erase_all_yes = 0;
            } else {
                if (g_erase_all_yes == 1) {
                    hof_clear_all();
                    ui_save_cfg();
                    g_erase_target = -1;
                    g_erase_all_yes = 0;
                    ui_enter_options_keep();
                } else {
                    g_erase_target = -1;
                    g_erase_all_yes = 0;
                }
            }
            break;
        }
        if (ui_list_nav_key(key, 7, &g_opt_sub_sel)) break;
        if (key == K_ENTER || key == K_SPACE) {
            if (g_opt_sub_sel < 6) {
                ui_enter_option_erase_mode(g_opt_sub_sel);
            } else {
                g_erase_target = 99;
                g_erase_all_yes = 0;
            }
        } else if (key == K_ESC) ui_enter_options_keep();
        break;
    case ST_OPT_ERASE_MODE:
        if (g_erase_entry_count == 0) {
            if (!g_erase_empty_after_delete) {
                /* Initial empty mode screen waits via DS:0x864 (Esc/Enter/
                   Space), then saves/returns to erase-select. */
                if (key == K_ESC || key == K_ENTER || key == K_SPACE) {
                    hof_save_mode(g_erase_mode, g_erase_entries, 0);
                    ui_save_cfg();
                    ui_enter_option_erase_keep();
                }
            } else if (key == K_ESC) {
                /* 0xa2c0/0xa5c2: Esc reloads from config and exits. */
                ui_enter_option_erase_keep();
            } else if (key == K_ENTER || key == 0xfd) {
                /* 0xa2f1 post-delete DS:0x801 wait: Enter/right release
                   accepts the now-empty list and saves it. */
                hof_save_mode(g_erase_mode, g_erase_entries, 0);
                ui_save_cfg();
                ui_enter_option_erase_keep();
            }
        } else if (ui_list_nav_key(key, g_erase_entry_count,
                                   &g_erase_entry_sel)) {
            break;
        } else if (key == K_SPACE || key == 0xfb) {
            erase_mode_delete_selected();
        } else if (key == K_ENTER) {
            hof_save_mode(g_erase_mode, g_erase_entries,
                          g_erase_entry_count);
            ui_save_cfg();
            ui_enter_option_erase_keep();
        } else if (key == K_ESC) {
            /* Cancel discards the working list. */
            ui_enter_option_erase_keep();
        }
        break;
    case ST_OPT_PASSWORD: {
        char *field = g_pw_editing_hint ? g_pw_hint_draft : g_pw_draft;
        int maxlen = g_pw_editing_hint ? 50 : 10;
        if (key == K_ESC) {
            /* Both fields use flag 0x80 text widgets (0xFB/0xE20); Escape
               leaves the destination buffers untouched and the editor
               restores the old working strings (0xEBF7). */
            strcpy(g_pw_draft, g_pw_old);
            strcpy(g_pw_hint_draft, g_pw_old_hint);
            if (g_pw_editing_hint) {
                /* Hint cancel still rewrites the unchanged configuration
                   (original 0xEBF7/0xEFE2 flow). */
                ui_save_cfg();
            }
            g_pw_editing_hint = 0;
            ui_enter_options_keep();
            g_opt_sel = 4;
        } else if (key == K_BACKSPACE || key == K_LEFT) {
            size_t n = strlen(field);
            if (n > 0) field[n - 1] = 0;
        } else if (key == K_HOME) {
            field[0] = 0;
        } else if (key == K_ENTER) {
            if (!g_pw_editing_hint) {
                if (g_pw_draft[0] == 0) {
                    g_pw_hint_draft[0] = 0;
                    memset(g_cfg + 0x153, 0, 11);
                    memset(g_cfg + 0x53, 0, 51);
                    ui_save_cfg();
                    ui_enter_options_keep();
                    g_opt_sel = 4;
                } else {
                    g_pw_editing_hint = 1;
                }
            } else {
                cfg_set_string(0x153, g_pw_draft, 10);
                cfg_set_string(0x53, g_pw_hint_draft, 50);
                ui_save_cfg();
                ui_enter_options_keep();
                g_opt_sel = 4;
            }
        }
        (void)maxlen;
        break;
    }
    case ST_OPT_PASSWORD_PROMPT: {
        if (g_pw_rejected) {
            if (key == K_ESC || key == K_ENTER || key == K_SPACE) {
                g_pw_rejected = 0;
                g_pw_attempt[0] = 0;
            }
            break;
        }
        if (key == K_ESC) {
            g_pw_attempt[0] = 0;
            ui_enter_menu_keep();
        } else if (key == K_BACKSPACE || key == K_LEFT) {
            size_t n = strlen(g_pw_attempt);
            if (n > 0) g_pw_attempt[n - 1] = 0;
        } else if (key == K_HOME) {
            g_pw_attempt[0] = 0;
        } else if (key == K_ENTER) {
            char saved[11];
            cfg_get_string(0x153, saved, 10);
            int match = 1;
            for (int i = 0; ; i++) {
                unsigned char a = (unsigned char)saved[i];
                unsigned char b = (unsigned char)g_pw_attempt[i];
                if (a >= 'A' && a <= 'Z') a = (unsigned char)(a - 'A' + 'a');
                if (b >= 'A' && b <= 'Z') b = (unsigned char)(b - 'A' + 'a');
                if (a != b) { match = 0; break; }
                if (a == 0) break;
            }
            if (match) {
                g_pw_attempt[0] = 0;
                g_pw_rejected = 0;
                ui_enter_options();
            } else {
                g_pw_attempt[0] = 0;
                g_pw_rejected = 1;
            }
        }
        break;
    }
    case ST_OPT_CALIBRATE: {
        /* 0xa7e:0x78a waits on ESC/Enter/Space only (DS:0x864). */
        if (key == K_ESC) {
            if (g_cal_step < 0) {
                ui_enter_options_keep();
            } else {
                /* 0x130d1..0x131b1: the current step action executes before
                   the key==ESC check; only the final config save is skipped. */
                int step = g_cal_step;
                if (step < 5) cal_capture_step();
                else cal_commit_runtime();
                g_cal_step = step + 1;
                ui_enter_options_keep();
            }
        } else if (key == K_SPACE || key == K_ENTER) {
            if (g_cal_step < 0) {
                if (cal_probe_13244()) g_cal_step = 0;
            } else if (g_cal_step < 5) {
                cal_capture_step();
                g_cal_step++;
            } else {
                /* 0x13196/0x131ba: ready flag + save calibrated thresholds. */
                cal_commit_runtime();
                ui_save_cfg();
                ui_enter_options_keep();
            }
        }
        break;
    }
    case ST_GAME:
        game_key(key);
        break;
    case ST_NAME_ENTRY:
        if (key == K_BACKSPACE || key == K_LEFT) {
            if (g_name_len > 0) g_name_input[--g_name_len] = 0;
        } else if (key == K_HOME) {
            g_name_len = 0;
            g_name_input[0] = 0;
        } else if (key == K_ENTER || key == K_ESC) {
            /* The text field descriptor has flag 0x80: edits live in the
               widget's local buffer and are copied back only on Enter
               (0x1419B).  Escape returns without copying, so any typed text
               is discarded and 0xC62E inserts "The Unknown Muncher". */
            if (key == K_ESC) {
                g_name_len = 0;
                g_name_input[0] = 0;
            }
            name_entry_commit();
        }
        break;
    }
}

static int joy_key_from_bits(int bits)
{
    /* DS:0x54c 64-entry table semantics for the original 6-bit mask. */
    int key = 0;
    if (bits & 0x20) key = K_SPACE;
    else if (bits & 0x10) key = K_ENTER;
    else {
        switch (bits) {
        case 0x01: key = K_UP; break;
        case 0x02: key = K_RIGHT; break;
        case 0x04: key = K_DOWN; break;
        case 0x08: key = K_LEFT; break;
        default: key = 0; break;
        }
    }
    return key;
}

static int joy_build_bits(void)
{
    int ax = 0, ay = 0;
    nm_joy_axes(&ax, &ay);
    int bits = 0;
    if (ay < cfg_get_word(0x86)) bits |= 0x01;
    if (ay > cfg_get_word(0x88)) bits |= 0x04;
    if (ax < cfg_get_word(0x8c)) bits |= 0x08;
    if (ax > cfg_get_word(0x8a)) bits |= 0x02;
    if (nm_joy_button(1)) bits |= 0x10;
    if (nm_joy_button(0)) bits |= 0x20;
    return bits;
}

void ui_joy_repeat_adjust(int delta) {
    /* Original key dispatcher +/-/=/_: gated by any 5aaa/0x52 flags, one
       step per key press clamped to 1..10 (DS:17fc); 0xd307 beeps. */
    if (cfg_get_byte(0x52) == 0) return;
    if (delta > 0) {
        if (g_joy_repeat_delay < 10) {
            g_joy_repeat_delay++;
            sound_joy_beep(g_joy_repeat_delay);
        }
    } else if (delta < 0) {
        if (g_joy_repeat_delay > 1) {
            g_joy_repeat_delay--;
            sound_joy_beep(g_joy_repeat_delay);
        }
    }
}

int ui_poll_joystick(void) {
    if (g_state == ST_OPT_CALIBRATE || g_state == ST_NAME_ENTRY ||
        g_state == ST_OPT_PASSWORD || g_state == ST_OPT_PASSWORD_PROMPT)
        return 0;
    /* 0x133b0: requires 5aaa/0x52 enabled bit 0 and calibrated bit 1.
       Config loads with nonzero thresholds set runtime bit 1 (0xc0bf..). */
    int jflags = cfg_get_byte(0x52);
    if ((jflags & 0x03) != 0x03) return 0;

    /* Button 0 edge path (0x133cc..0x13427).  Armed flag starts 1. */
    if (nm_joy_button(0)) {
        if (g_joy_btn0_armed) {
            g_joy_btn0_hold = 1;
            g_joy_btn0_armed = 0;
            return joy_key_from_bits(joy_build_bits());
        }
        return 0;
    } else if (g_joy_btn0_hold) {
        g_joy_btn0_armed = 1;
        g_joy_btn0_hold = 0;
        return 0;
    }

    /* Button 1 edge path (0x13427..0x13483). */
    if (nm_joy_button(1)) {
        if (g_joy_btn1_armed) {
            g_joy_btn1_hold = 1;
            g_joy_btn1_armed = 0;
            return joy_key_from_bits(joy_build_bits());
        }
        return 0;
    } else if (g_joy_btn1_hold) {
        g_joy_btn1_armed = 1;
        g_joy_btn1_hold = 0;
        return 0;
    }

    /* Direction repeat state machine (0x13483..0x1356e).  Original only
       runs it when 5aaa bits2/3 are clear and 0x17fe is set. */
    if (jflags & 0x0c) return 0;
    if (!game_input_ready()) return 0;
    uint32_t now = g_ui_orig_ticks;
    uint32_t delay = (uint32_t)g_joy_repeat_delay;
    if (g_joy_next_time - delay > g_joy_last_time)
        g_joy_next_time += delay;

    if (g_joy_last_time >= g_joy_next_time) {
        g_joy_last_time = now;
        g_joy_next_time = now + delay;
        /* DS:1800 is initialized to 1 and never cleared in normal flow, so
           the pending key is always returned and the pending slot reset. */
        int key = g_joy_pending_key;
        g_joy_pending_key = 0;
        return key;
    }

    g_joy_last_time = now;
    /* 0x1352d..0x13541 compares the whole clock against delay/2 (not
       next-delay/2), then polls the direction key on every later poll and
       suppresses duplicates while the same pending key remains staged. */
    if (now <= delay / 2u) return 0;
    int key = joy_key_from_bits(joy_build_bits());
    if (g_joy_pending_key != 0 && key == g_joy_last_key)
        return 0;
    g_joy_pending_key = key;
    g_joy_last_key = key;
    return 0;
}

void ui_mouse_click(int x, int y) {
    if (g_cfg_save_error) return; /* 0x7a91 hides cursor and waits keyboard */
    switch (g_state) {
    case ST_VERSION:
        ui_key(K_SPACE);
        break;
    case ST_TITLE:
        /* Original mouse action 1 (0x137d6 -> 0x13860) calls 0x12b4c
           directly, entering main menu without the key 15-tick wait. */
        g_title_exit_timer = 0.0;
        ui_enter_menu();
        break;
    case ST_MENU:
        for (int i = 0; i < 5; i++) {
            int yy = 91 + i * 11;
            if (y >= yy - 2 && y <= yy + 9 && x >= 45 && x <= 300) {
                /* Generic 0xd430 widget: clicking a different item only
                   moves selection (0xfb); clicking the already-selected
                   item converts to Enter (0x0d) and activates it. */
                if (g_menu_sel == i + 1) ui_key(K_ENTER);
                else g_menu_sel = i + 1;
                return;
            }
        }
        break;
    case ST_MENU_PLAY_PROMPT:
    case ST_PLAY_AGAIN:
        if (y >= 102 && y <= 115) {
            if (x >= 112 && x <= 158) {
                if (g_prompt_return == 0) ui_key(K_ENTER);
                else g_prompt_return = 0;
            } else if (x >= 162 && x <= 210) {
                if (g_prompt_return == 1) ui_key(K_ENTER);
                else g_prompt_return = 1;
            }
        }
        break;
    case ST_MODE_SELECT:
    case ST_HOF_SELECT: {
        int y0 = 70;
        if (g_mode_count == 2) y0 += 20;
        else if (g_mode_count == 3 || g_mode_count == 4) y0 += 10;
        for (int i = 0; i < g_mode_count; i++) {
            int yy = y0 + i * 11;
            if (y >= yy - 2 && y <= yy + 9 && x >= 86 && x <= 300) {
                int *sel = (g_state == ST_MODE_SELECT) ? &g_mode_sel : &g_hof_sel;
                if (*sel == i) ui_key(K_ENTER);
                else *sel = i;
                return;
            }
        }
        break;
    }
    case ST_HALL:
    case ST_INFO:
        /* DS:0x864 waits convert left-button release (event type 2) to
           Space, which is an accepted key for these footer prompts. */
        ui_key(K_SPACE);
        break;
    case ST_OPTIONS:
        for (int i = 0; i < 6; i++) {
            int yy = 72 + i * 11;
            if (y >= yy - 2 && y <= yy + 9 && x >= 46 && x <= 300) {
                if (g_opt_sel == i + 1) ui_key(K_ENTER);
                else g_opt_sel = i + 1;
                return;
            }
        }
        break;
    case ST_OPT_DIFFICULTY:
        for (int i = 0; i < 11; i++) {
            int yy = 49 + i * 11;
            if (y >= yy - 2 && y <= yy + 9 && x >= 46 && x <= 300) {
                if (g_opt_sub_sel == i) ui_key(K_ENTER);
                else g_opt_sub_sel = i;
                return;
            }
        }
        break;
    case ST_OPT_ERASE:
        if (g_erase_target == 99) {
            if (y >= 118 && y <= 132) {
                if (x >= 102 && x <= 150) {
                    if (g_erase_all_yes == 1) ui_key(K_ENTER);
                    else g_erase_all_yes = 1;
                } else if (x >= 152 && x <= 200) {
                    if (g_erase_all_yes == 0) ui_key(K_ENTER);
                    else g_erase_all_yes = 0;
                }
            }
        } else {
            for (int i = 0; i < 7; i++) {
                int yy = ERASE_SELECT_Y0 + i * ERASE_SELECT_STEP;
                if (y >= yy - 2 && y <= yy + 9 && x >= 76 && x <= 300) {
                    if (g_opt_sub_sel == i) ui_key(K_ENTER);
                    else g_opt_sub_sel = i;
                    return;
                }
            }
        }
        break;
    case ST_OPT_ERASE_MODE:
        if (g_erase_entry_count == 0) {
            if (!g_erase_empty_after_delete)
                ui_key(K_SPACE); /* initial empty wait DS:0x864 */
            /* post-delete wait DS:0x801 ignores left release->Space */
            break;
        } else {
            for (int i = 0; i < g_erase_entry_count; i++) {
                int yy = ERASE_ENTRY_Y0 + i * ERASE_ENTRY_STEP;
                if (y >= yy - 2 && y <= yy + 9 && x >= 46 && x <= 300) {
                    /* Generic 0xd430 widget mouse path: a different row only
                       moves selection; the selected row converts to Enter
                       (accept/save changes in the erase-mode screen). */
                    if (g_erase_entry_sel == i) ui_key(K_ENTER);
                    else g_erase_entry_sel = i;
                    return;
                }
            }
        }
        break;
    case ST_OPT_CONTENT:
        if (g_content_error) {
            /* 0xa7e:0x78a wait converts left click to Space. */
            update_content_from_keys(K_SPACE);
            break;
        }
        if (g_content_dialog == 4 ||
            (g_content_dialog == 2 && g_content_substage == 1)) {
            /* Help pages and max-multiplier confirm wait on DS:0x864. */
            update_content_from_keys(K_SPACE);
            break;
        }
        if (g_content_dialog == 3) {
            /* Modify Other: Operations rows use the generic list widget
               mouse path: a click on the Use value of a different row only
               selects it; clicking the selected row toggles it (Space). */
            for (int k = 0; k < 4; k++) {
                int yy = 49 + k * 24;
                if (y >= yy - 1 && y <= yy + 8 &&
                    x >= 198 && x <= 234) {
                    if (g_content_ops_row == k) update_content_from_keys(K_SPACE);
                    else g_content_ops_row = k;
                    return;
                }
            }
        } else if (g_content_dialog == 0 && y >= 58 && y <= 158) {
            int r = (y - 58) / 16;
            if (r >= 0 && r < 6) {
                int col = -1;
                if (x >= 90 && x < 128) col = 0;
                else if (x >= 128 && x < 190) col = 1;
                else if (x >= 193 && x < 255) col = 2;
                else if (x >= 263 && x <= 318) col = 3;
                if (col >= 0 && g_content_active[r][col]) {
                    /* Generic 0xd430 table mouse path: different cell selects;
                       clicking the already-selected cell converts to Space. */
                    if (g_content_row == r && g_content_col == col)
                        ui_key(K_SPACE);
                    else {
                        g_content_row = r;
                        g_content_col = col;
                    }
                }
            }
        }
        break;
    case ST_OPT_CALIBRATE:
        /* 0xa7e:0x78a wait converts left click to Space. */
        ui_key(K_SPACE);
        break;
    case ST_OPT_PASSWORD_PROMPT:
        if (g_pw_rejected) ui_key(K_SPACE);
        break;
    default:
        break;
    }
}

void ui_text_input(const char *s) {
    if (g_state == ST_NAME_ENTRY) {
        for (const char *p = s; *p && g_name_len < 25; p++) {
            unsigned char c = (unsigned char)*p;
            if (c >= 32 && c < 127) {
                g_name_input[g_name_len++] = (char)c;
                g_name_input[g_name_len] = 0;
            }
        }
        return;
    }
    if (g_state == ST_OPT_PASSWORD) {
        char *field = g_pw_editing_hint ? g_pw_hint_draft : g_pw_draft;
        size_t n = strlen(field);
        int maxlen = g_pw_editing_hint ? 50 : 10;
        int lo = g_pw_editing_hint ? 32 : 33;
        for (const char *p = s; *p && (int)n < maxlen; p++) {
            unsigned char c = (unsigned char)*p;
            if (c >= lo && c <= 126) field[n++] = (char)c;
        }
        field[n] = 0;
        return;
    }
    if (g_state == ST_OPT_PASSWORD_PROMPT) {
        if (g_pw_rejected) return;
        size_t n = strlen(g_pw_attempt);
        for (const char *p = s; *p && n < 10; p++) {
            unsigned char c = (unsigned char)*p;
            if (c >= 33 && c <= 126) g_pw_attempt[n++] = (char)c;
        }
        g_pw_attempt[n] = 0;
    }
}


/* Attract/demo helpers are implemented above via draw_hall_mode/draw_title. */
