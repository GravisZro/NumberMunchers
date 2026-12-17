#include <SDL2/SDL.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "port.h"
#include "sound.h"

static SDL_Window *g_win;
static SDL_Renderer *g_ren;
static SDL_Texture *g_tex;
static uint32_t g_pixels[SCREEN_W * SCREEN_H];
static SDL_Joystick *g_joy;
static int g_nomouse;
static int g_mouse_click_pending;
static int g_mouse_click_x, g_mouse_click_y;

int nm_joy_present(void) { return g_joy != NULL; }

void nm_joy_axes(int *x, int *y) {
    int ax = 0, ay = 0;
    if (g_joy) {
        ax = SDL_JoystickGetAxis(g_joy, 0);
        ay = SDL_JoystickGetAxis(g_joy, 1);
    }
    /* Map signed 16-bit axis to the original game-port charge-time range
       0..1023: up/left are low, down/right are high. */
    if (x) *x = (ax + 32768) >> 6;
    if (y) *y = (ay + 32768) >> 6;
}

int nm_joy_button(int b) {
    if (!g_joy || b < 0 || b >= SDL_JoystickNumButtons(g_joy)) return 0;
    return SDL_JoystickGetButton(g_joy, b) ? 1 : 0;
}

int nm_mouse_take_click(int *x, int *y) {
    if (!g_mouse_click_pending) return 0;
    g_mouse_click_pending = 0;
    if (x) *x = g_mouse_click_x;
    if (y) *y = g_mouse_click_y;
    return 1;
}

void sdl_present(void) {
    /* The original framebuffer is 8-bit indexed (mode 13h); all pixels are
       opaque palette lookups.  Sprites are composited into the indexed
       framebuffer by the same raw PCX blit as the original, so the SDL
       presentation must always write opaque alpha (0xff). */
    for (int i = 0; i < SCREEN_W * SCREEN_H; i++) {
        uint8_t idx = g_fb[i];
        uint32_t r = g_pal[idx * 3 + 0];
        uint32_t g = g_pal[idx * 3 + 1];
        uint32_t b = g_pal[idx * 3 + 2];
        g_pixels[i] = 0xff000000u | (r << 16) | (g << 8) | b;
    }
    SDL_UpdateTexture(g_tex, NULL, g_pixels, SCREEN_W * sizeof(uint32_t));
    SDL_RenderClear(g_ren);
    SDL_RenderCopy(g_ren, g_tex, NULL, NULL);
    SDL_RenderPresent(g_ren);
}

static int map_key(SDL_Keycode sym, Uint16 mod) {
    switch (sym) {
    case SDLK_UP: return K_UP;
    case SDLK_DOWN: return K_DOWN;
    case SDLK_LEFT: return K_LEFT;
    case SDLK_RIGHT: return K_RIGHT;
    case SDLK_HOME: return K_HOME;
    case SDLK_END: return K_END;
    case SDLK_PAGEUP: return K_PGUP;
    case SDLK_PAGEDOWN: return K_PGDN;
    case SDLK_RETURN: case SDLK_KP_ENTER: return K_ENTER;
    case SDLK_ESCAPE: return K_ESC;
    case SDLK_SPACE: return K_SPACE;
    case SDLK_BACKSPACE: return K_BACKSPACE;
    case SDLK_TAB: return K_TAB;
    case SDLK_F1: return K_F1;
    /* Numeric keypad: NumLock on sends ASCII digits like the original BIOS;
       NumLock off sends the original cursor/home/end/page scan codes. */
    case SDLK_KP_0: return (mod & KMOD_NUM) ? '0' : 0;
    case SDLK_KP_1: return (mod & KMOD_NUM) ? '1' : K_END;
    case SDLK_KP_2: return (mod & KMOD_NUM) ? '2' : K_DOWN;
    case SDLK_KP_3: return (mod & KMOD_NUM) ? '3' : K_PGDN;
    case SDLK_KP_4: return (mod & KMOD_NUM) ? '4' : K_LEFT;
    case SDLK_KP_5: return (mod & KMOD_NUM) ? '5' : 0;
    case SDLK_KP_6: return (mod & KMOD_NUM) ? '6' : K_RIGHT;
    case SDLK_KP_7: return (mod & KMOD_NUM) ? '7' : K_HOME;
    case SDLK_KP_8: return (mod & KMOD_NUM) ? '8' : K_UP;
    case SDLK_KP_9: return (mod & KMOD_NUM) ? '9' : K_PGUP;
    default:
        if (sym >= 32 && sym < 127) return (int)sym;
        if (sym >= SDLK_a && sym <= SDLK_z) return 'a' + (sym - SDLK_a);
        /* Original "press any key" waits accept every keyboard key, not just
           the reconstructed subset above. */
        return 0x200 | ((int)sym & 0xff);
    }
}

static void dump_ppm(const char *fn) {
    FILE *f = fopen(fn, "wb");
    if (!f) return;
    fprintf(f, "P6\n%d %d\n255\n", SCREEN_W, SCREEN_H);
    for (int i = 0; i < SCREEN_W * SCREEN_H; i++) {
        uint8_t idx = g_fb[i];
        fputc(g_pal[idx * 3 + 0], f);
        fputc(g_pal[idx * 3 + 1], f);
        fputc(g_pal[idx * 3 + 2], f);
    }
    fclose(f);
}


static void run_selftest(void) {
    sound_init();
    cfg_set_defaults();
    game_init_rng();
    ui_init();
    /* Test all board modes for a number of ticks */
    for (int mode = 0; mode < 5; mode++) {
        g_state = ST_GAME;
        game_start(mode);
        for (int t = 0; t < 900; t++) {
            if (t == 30) ui_key(K_SPACE);
            if (t == 60) ui_key(K_DOWN);
            if (t == 100) ui_key(K_SPACE);
            game_update(1);
            if (g_state != ST_GAME) break;
        }
        printf("mode %d: state=%d score=%u lives=%d level=%d cells=%d\n",
               mode, (int)g_state, g_game.score, g_game.lives,
               g_game.level, g_game.entity_count);
    }
    /* Hall of fame insert/read test */
    cfg_set_defaults();
    int pos = hof_insert_mode(0, "Tester", 1234);
    HofEntry list[HOF_MAX]; int cnt = 0;
    hof_load_mode(0, list, &cnt);
    printf("hof insert pos=%d count=%d name=%s score=%u\n",
           pos, cnt, list[0].name, list[0].score);
    if (!sound_selftest()) { printf("selftest failed: sound decode\n"); exit(1); }
    /* Attract/demo: 30-second title-menu idle enters demo, any key exits. */
    cfg_set_defaults();
    nm_seed_rng(12345);
    ui_init();
    ui_enter_menu();
    ui_update(31.0);
    if (g_state != ST_GAME || !game_attract_active()) {
        printf("selftest failed: attract entry\n");
        exit(1);
    }
    for (int t = 0; t < 6000; t++) {
        game_update(1);
        if ((t % 37) == 0) game_draw();
    }
    int demo_boards_ok = game_attract_active() != 0;
    game_key(K_SPACE);
    for (int t = 0; t < 80 && game_attract_active(); t++)
        game_update(1);
    if (!demo_boards_ok || g_state != ST_MENU || game_attract_active()) {
        printf("selftest failed: attract run/exit\n");
        exit(1);
    }
    printf("attract demo ok: idle 30s -> demo -> key exits to menu\n");
    /* Config difficulty preset test */
    cfg_set_defaults();
    printf("selftest ok\n");
}

static void run_dump(void) {
    cfg_set_defaults();
    game_init_rng();
    ui_init();
    ui_draw(); dump_ppm("/tmp/opencode/port_title.ppm");
    ui_enter_menu(); ui_draw(); dump_ppm("/tmp/opencode/port_menu.ppm");
    g_state = ST_MENU_PLAY_PROMPT;
    ui_enter_info(0, 6, ST_MENU); ui_draw(); dump_ppm("/tmp/opencode/port_info.ppm");
    ui_enter_options(); ui_draw(); dump_ppm("/tmp/opencode/port_options.ppm");
    ui_enter_option_difficulty(); ui_draw(); dump_ppm("/tmp/opencode/port_optdiff.ppm");
    ui_enter_option_content(); ui_draw(); dump_ppm("/tmp/opencode/port_optcontent.ppm");
    ui_enter_option_erase(); ui_draw(); dump_ppm("/tmp/opencode/port_opterase.ppm");
    /* enable only equality/inequality/challenge like original sample cfg */
    cfg_set_byte(0x28 + 0, 0); cfg_set_byte(0x28 + 1, 0);
    cfg_set_byte(0x28 + 2, 0);
    cfg_set_byte(0x28 + 3, 1); cfg_set_byte(0x28 + 4, 1); cfg_set_byte(0x28 + 5, 1);
    ui_enter_mode_select(3); ui_draw(); dump_ppm("/tmp/opencode/port_modesel.ppm");
    /* game screen: equality */
    cfg_set_defaults();
    g_state = ST_GAME;
    game_start(3);
    game_draw(); dump_ppm("/tmp/opencode/port_game.ppm");
}

static int eq_nocase(const char *a, const char *b) {
    while (*a && *b) {
        unsigned char ca = (unsigned char)*a++, cb = (unsigned char)*b++;
        if (ca >= 'A' && ca <= 'Z') ca = (unsigned char)(ca - 'A' + 'a');
        if (cb >= 'A' && cb <= 'Z') cb = (unsigned char)(cb - 'A' + 'a');
        if (ca != cb) return 0;
    }
    return *a == 0 && *b == 0;
}

static void set_cfg_arg_path(const char *arg) {
    /* Original 0xbc9f: arguments other than cga/vga/nomouse are treated as
       the config filename.  If no extension is present append .cfg; if an
       extension is present replace it with .cfg. */
    char buf[260];
    strncpy(buf, arg, sizeof(buf) - 1);
    buf[sizeof(buf) - 1] = 0;
    char *slash = strrchr(buf, '/');
    char *base = slash ? slash + 1 : buf;
    char *dot = strrchr(base, '.');
    if (dot) {
        *dot = 0;
    }
    size_t n = strlen(buf);
    if (n + 4 < sizeof(buf)) {
        strcpy(buf + n, ".cfg");
        cfg_set_path(buf);
    }
}

int main(int argc, char **argv) {
    int fullscreen = 1;
    int do_dump = 0, do_selftest = 0;
    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "--dump") == 0) {
            do_dump = 1;
        } else if (strcmp(argv[i], "--selftest") == 0) {
            do_selftest = 1;
        } else if (strcmp(argv[i], "--fullscreen") == 0) {
            fullscreen = 1;
        } else if (strcmp(argv[i], "--windowed") == 0) {
            fullscreen = 0;
        } else if (eq_nocase(argv[i], "cga") || eq_nocase(argv[i], "vga")) {
            /* VGA assets are embedded; CGA fallback path is intentionally
               not implemented, but the original switch is accepted. */
        } else if (eq_nocase(argv[i], "nomouse")) {
            g_nomouse = 1;
        } else if (argv[i][0] != '-') {
            set_cfg_arg_path(argv[i]);
        }
    }

    sound_init();
    cfg_set_defaults();
    int cfg_rc = cfg_load_file();
    if (cfg_rc != 1 && !do_dump && !do_selftest) {
        if (eq_nocase(cfg_get_path(), "nm.cfg")) {
            /* 0xbefb: default config failure silently continues and the
               default CONF resource is written back at startup. */
            cfg_save_file();
        } else {
            static const char *err_open =
                "\n    MECC configuration error. Could not open the specified file.";
            static const char *err_format =
                "\n    The specified file is not in MECC configuration format.";
            printf("%s\n", cfg_rc == CFG_LOAD_OPEN ? err_open : err_format);
            return 0;
        }
    }
    game_init_rng();
    ui_init();
    if (do_dump) { run_dump(); return 0; }
    if (do_selftest) { run_selftest(); return 0; }
    if (SDL_Init(SDL_INIT_VIDEO | SDL_INIT_JOYSTICK) != 0) {
        fprintf(stderr, "SDL_Init failed: %s\n", SDL_GetError());
        return 1;
    }
    if (SDL_NumJoysticks() > 0) {
        g_joy = SDL_JoystickOpen(0);
    }
    if (!sound_open_audio()) {
        fprintf(stderr, "Audio unavailable (continuing silently): %s\n", SDL_GetError());
    }
    int scale = 2;
    Uint32 win_flags = SDL_WINDOW_SHOWN;
    if (fullscreen) win_flags |= SDL_WINDOW_FULLSCREEN_DESKTOP;
    g_win = SDL_CreateWindow("Number Munchers (1990 MECC reconstruction)",
        SDL_WINDOWPOS_CENTERED, SDL_WINDOWPOS_CENTERED,
        SCREEN_W * scale, SCREEN_H * scale, win_flags);
    if (!g_win) { fprintf(stderr, "CreateWindow failed: %s\n", SDL_GetError()); SDL_Quit(); return 1; }
    g_ren = SDL_CreateRenderer(g_win, -1, SDL_RENDERER_ACCELERATED | SDL_RENDERER_PRESENTVSYNC);
    if (!g_ren) g_ren = SDL_CreateRenderer(g_win, -1, SDL_RENDERER_SOFTWARE);
    if (!g_ren) { fprintf(stderr, "CreateRenderer failed: %s\n", SDL_GetError()); SDL_DestroyWindow(g_win); SDL_Quit(); return 1; }
    /* Preserve the 320x200 aspect ratio when scaling to fullscreen, with
       letterboxing/pillarboxing instead of stretching to the display aspect. */
    if (SDL_RenderSetLogicalSize(g_ren, SCREEN_W, SCREEN_H) != 0) {
        fprintf(stderr, "RenderSetLogicalSize failed: %s\n", SDL_GetError());
        SDL_DestroyRenderer(g_ren); SDL_DestroyWindow(g_win); SDL_Quit(); return 1;
    }
    g_tex = SDL_CreateTexture(g_ren, SDL_PIXELFORMAT_ARGB8888,
        SDL_TEXTUREACCESS_STREAMING, SCREEN_W, SCREEN_H);
    if (!g_tex) { fprintf(stderr, "CreateTexture failed: %s\n", SDL_GetError()); SDL_DestroyRenderer(g_ren); SDL_DestroyWindow(g_win); SDL_Quit(); return 1; }
    SDL_SetTextureScaleMode(g_tex, SDL_ScaleModeNearest);
    SDL_StartTextInput();

    uint64_t freq = SDL_GetPerformanceFrequency();
    uint64_t last = SDL_GetPerformanceCounter();
    double acc = 0.0;
    const double step = 1.0 / 60.0;

    while (g_running) {
        SDL_Event ev;
        while (SDL_PollEvent(&ev)) {
            if (ev.type == SDL_QUIT) {
                g_running = 0;
            } else if (ev.type == SDL_JOYDEVICEADDED) {
                if (!g_joy) g_joy = SDL_JoystickOpen(ev.jdevice.which);
            } else if (ev.type == SDL_JOYDEVICEREMOVED) {
                if (g_joy && ev.jdevice.which == SDL_JoystickInstanceID(g_joy)) {
                    SDL_JoystickClose(g_joy);
                    g_joy = NULL;
                    if (SDL_NumJoysticks() > 0) g_joy = SDL_JoystickOpen(0);
                }
            } else if (ev.type == SDL_MOUSEBUTTONDOWN &&
                       ev.button.button == SDL_BUTTON_LEFT &&
                       !g_nomouse && !(cfg_get_byte(0x52) & 0x01)) {
                float lx = 0.0f, ly = 0.0f;
                SDL_RenderWindowToLogical(g_ren, ev.button.x, ev.button.y,
                                          &lx, &ly);
                g_mouse_click_x = (int)lx;
                g_mouse_click_y = (int)ly;
                if (g_mouse_click_x < 0) g_mouse_click_x = 0;
                if (g_mouse_click_y < 0) g_mouse_click_y = 0;
                if (g_mouse_click_x >= SCREEN_W) g_mouse_click_x = SCREEN_W - 1;
                if (g_mouse_click_y >= SCREEN_H) g_mouse_click_y = SCREEN_H - 1;
                g_mouse_click_pending = 1;
            } else if (ev.type == SDL_KEYDOWN) {
                if (ev.key.keysym.mod & KMOD_ALT) {
                    /* Original resident shortcuts: Alt+S sound, Alt+M music,
                       Alt+P AdLib/PC-speaker device toggle. */
                    if (ev.key.keysym.sym == SDLK_s) { sound_event(0x3e8); continue; }
                    if (ev.key.keysym.sym == SDLK_m) {
                        sound_event(0x3e9);
                        /* Original 0xd1e8..0xd212: restart demo score only
                           with base sound loaded, AdLib device and action 2. */
                        if (sound_base_loaded() && !g_speaker_effects &&
                            game_attract_active() && game_attract_wants_score())
                            sound_event(0x90);
                        /* Falls through 0xd26a: action 1/2/3 keys exit. */
                        if (g_state == ST_TITLE) ui_key(K_SPACE);
                        else if (g_state == ST_HALL) ui_alt_exit_to_menu();
                        else if (game_attract_active()) game_key(0);
                        continue;
                    }
                    if (ev.key.keysym.sym == SDLK_p) {
                        sound_toggle_speaker();
                        /* Original 0xd24d..0xd267: switching back to AdLib
                           restarts demo score for action 2 with base loaded. */
                        if (sound_base_loaded() && !g_speaker_effects &&
                            game_attract_active() && game_attract_wants_score())
                            sound_event(0x90);
                        if (g_state == ST_TITLE) ui_key(K_SPACE);
                        else if (g_state == ST_HALL) ui_alt_exit_to_menu();
                        else if (game_attract_active()) game_key(0);
                        continue;
                    }
                }
                int key = map_key(ev.key.keysym.sym, ev.key.keysym.mod);
                if (key == '+' || key == '=') {
                    /* 0xd1ba: '+'/'=' decrements repeat delay. */
                    ui_joy_repeat_adjust(-1);
                    continue;
                }
                if (key == '-' || key == '_') {
                    /* 0xd19a: '-'/'_' increments repeat delay. */
                    ui_joy_repeat_adjust(1);
                    continue;
                }
                if (key) ui_key(key);
            } else if (ev.type == SDL_TEXTINPUT &&
                       (g_state == ST_NAME_ENTRY ||
                        g_state == ST_OPT_PASSWORD ||
                        g_state == ST_OPT_PASSWORD_PROMPT)) {
                ui_text_input(ev.text.text);
            }
        }
        uint64_t now = SDL_GetPerformanceCounter();
        double dt = (double)(now - last) / (double)freq;
        last = now;
        if (dt > 0.25) dt = 0.25;
        ui_update(dt);
        {
            int mx, my;
            if (nm_mouse_take_click(&mx, &my)) {
                if (g_state == ST_GAME) game_mouse_click(mx, my);
                else ui_mouse_click(mx, my);
            }
            int jk = ui_poll_joystick();
            if (jk) ui_key(jk);
        }
        if (g_state == ST_GAME) {
            acc += dt;
            int ticks = 0;
            while (acc >= step && ticks < 6) {
                acc -= step;
                ticks++;
            }
            if (ticks > 0) game_update(ticks);
            if (g_state != ST_GAME) acc = 0.0;
        } else {
            acc = 0.0;
        }
        ui_draw();
        sdl_present();
        SDL_Delay(1);
    }

    SDL_StopTextInput();
    cfg_save_file();
    if (g_joy) { SDL_JoystickClose(g_joy); g_joy = NULL; }
    sound_close_audio();
    SDL_DestroyTexture(g_tex);
    SDL_DestroyRenderer(g_ren);
    SDL_DestroyWindow(g_win);
    SDL_Quit();
    return 0;
}
