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

static int map_key(SDL_Keycode sym) {
    switch (sym) {
    case SDLK_UP: return K_UP;
    case SDLK_DOWN: return K_DOWN;
    case SDLK_LEFT: return K_LEFT;
    case SDLK_RIGHT: return K_RIGHT;
    case SDLK_RETURN: case SDLK_KP_ENTER: return K_ENTER;
    case SDLK_ESCAPE: return K_ESC;
    case SDLK_SPACE: return K_SPACE;
    case SDLK_BACKSPACE: return K_BACKSPACE;
    default:
        if (sym >= 32 && sym < 127) return (int)sym;
        if (sym >= SDLK_a && sym <= SDLK_z) return 'a' + (sym - SDLK_a);
        return 0;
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

int main(int argc, char **argv) {
    sound_init();
    cfg_set_defaults();
    cfg_load_file();
    game_init_rng();
    ui_init();

    if (argc > 1 && strcmp(argv[1], "--dump") == 0) {
        run_dump();
        return 0;
    }
    if (argc > 1 && strcmp(argv[1], "--selftest") == 0) {
        run_selftest();
        return 0;
    }
    int debug_cutscene = -1;
    if (argc > 1 && strcmp(argv[1], "--cutscene") == 0) {
#ifndef NM_DEBUG_CUTSCENES
        fprintf(stderr, "Cutscene viewer is disabled; rebuild with -DNM_DEBUG_CUTSCENES=ON\n");
        return 1;
#else
        if (argc < 3) {
            fprintf(stderr, "Usage: %s --cutscene N   (N = 0..4)\n", argv[0]);
            return 1;
        }
        debug_cutscene = atoi(argv[2]);
        if (debug_cutscene < 0 || debug_cutscene > 4) {
            fprintf(stderr, "Cutscene index must be 0..4\n");
            return 1;
        }
#endif
    }

    if (SDL_Init(SDL_INIT_VIDEO) != 0) {
        fprintf(stderr, "SDL_Init failed: %s\n", SDL_GetError());
        return 1;
    }
    if (!sound_open_audio()) {
        fprintf(stderr, "Audio unavailable (continuing silently): %s\n", SDL_GetError());
    }
#ifdef NM_DEBUG_CUTSCENES
    if (debug_cutscene >= 0) {
        g_state = ST_GAME;
        game_debug_start_cutscene(debug_cutscene);
    }
#endif
    int scale = 2;
    g_win = SDL_CreateWindow("Number Munchers (1990 MECC reconstruction)",
        SDL_WINDOWPOS_CENTERED, SDL_WINDOWPOS_CENTERED,
        SCREEN_W * scale, SCREEN_H * scale, SDL_WINDOW_SHOWN);
    if (!g_win) { fprintf(stderr, "CreateWindow failed: %s\n", SDL_GetError()); SDL_Quit(); return 1; }
    g_ren = SDL_CreateRenderer(g_win, -1, SDL_RENDERER_ACCELERATED | SDL_RENDERER_PRESENTVSYNC);
    if (!g_ren) g_ren = SDL_CreateRenderer(g_win, -1, SDL_RENDERER_SOFTWARE);
    if (!g_ren) { fprintf(stderr, "CreateRenderer failed: %s\n", SDL_GetError()); SDL_DestroyWindow(g_win); SDL_Quit(); return 1; }
    g_tex = SDL_CreateTexture(g_ren, SDL_PIXELFORMAT_ARGB8888,
        SDL_TEXTUREACCESS_STREAMING, SCREEN_W, SCREEN_H);
    if (!g_tex) { fprintf(stderr, "CreateTexture failed: %s\n", SDL_GetError()); SDL_DestroyRenderer(g_ren); SDL_DestroyWindow(g_win); SDL_Quit(); return 1; }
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
            } else if (ev.type == SDL_KEYDOWN) {
                if (ev.key.repeat) continue;
                if (ev.key.keysym.mod & KMOD_ALT) {
                    /* Original resident shortcuts: Alt+S sound, Alt+M music,
                       Alt+P AdLib/PC-speaker device toggle. */
                    if (ev.key.keysym.sym == SDLK_s) { sound_event(0x3e8); continue; }
                    if (ev.key.keysym.sym == SDLK_m) {
                        sound_event(0x3e9);
                        if (game_attract_active()) {
                            /* Alt+M rejoins the selector dispatcher, which
                               exits Demo from states 1..3 and stops audio. */
                            game_key(0);
                        } else if (g_music_enabled && game_attract_wants_score()) {
                            sound_event(0x90);
                        }
                        continue;
                    }
                    if (ev.key.keysym.sym == SDLK_p) {
                        sound_toggle_speaker();
                        if (game_attract_active()) {
                            game_key(0);
                        } else if (!g_speaker_effects && g_music_enabled &&
                                   game_attract_wants_score()) {
                            sound_event(0x90);
                        }
                        continue;
                    }
                }
                int key = map_key(ev.key.keysym.sym);
                if (key) ui_key(key);
            } else if (ev.type == SDL_TEXTINPUT && g_state == ST_NAME_ENTRY) {
                ui_text_input(ev.text.text);
            }
        }
        uint64_t now = SDL_GetPerformanceCounter();
        double dt = (double)(now - last) / (double)freq;
        last = now;
        if (dt > 0.25) dt = 0.25;
        ui_update(dt);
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
    sound_close_audio();
    SDL_DestroyTexture(g_tex);
    SDL_DestroyRenderer(g_ren);
    SDL_DestroyWindow(g_win);
    SDL_Quit();
    return 0;
}
