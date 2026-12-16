#include "port.h"
#include "draw.h"
#include "game.h"
#include "mathfuncs.h"
#include "troggle.h"
#include <string.h>
#include <stdio.h>

static int cell_x(int c) { return nm_cell_bounds[c][1]; }
static int cell_y(int c) { return nm_cell_bounds[c][0]; }

static uint8_t g_scene_surface[SCREEN_W * SCREEN_H];
static uint8_t g_scene_temp[SCREEN_W * SCREEN_H];
static int g_msg_factor_a, g_msg_factor_b, g_msg_factor_ready;

void draw_reset_modal_cache(void) {
    g_msg_factor_a = 0;
    g_msg_factor_b = 0;
    g_msg_factor_ready = 0;
}

typedef struct { int left, top, right, bottom; } SceneRect;

static int scene_actor_rect(const SceneActor *a, int scene_image, SceneRect *r) {
    if (!a || a->frame < 0) return 0;
    const NmBtmp *bt = nm_get_btmp(scene_image);
    if (!bt || a->frame >= bt->count) return 0;
    const NmBtmpEntry *e = &bt->entries[a->frame];
    int left = e->b;
    int top = e->a;
    int width = (int)e->d - (int)e->b + 1;
    int height = (int)e->c - (int)e->a + 1;
    if (width <= 0 || height <= 0) return 0;
    r->left = a->x;
    r->top = a->y;
    r->right = a->x + width;
    r->bottom = a->y + height;
    return 1;
}

static int scene_rect_intersects(const SceneRect *a, const SceneRect *b) {
    return a->left < b->right && b->left < a->right &&
           a->top < b->bottom && b->top < a->bottom;
}

static void scene_clear_rect(uint8_t *surface, const SceneRect *r) {
    int l = r->left < 0 ? 0 : r->left;
    int t = r->top < 0 ? 0 : r->top;
    int rr = r->right > SCREEN_W ? SCREEN_W : r->right;
    int b = r->bottom > SCREEN_H ? SCREEN_H : r->bottom;
    if (l >= rr || t >= b) return;
    for (int y = t; y < b; y++)
        memset(surface + y * SCREEN_W + l, 3, (size_t)(rr - l));
}

static void scene_blit_actor(uint8_t *surface, const SceneActor *a, int scene_image) {
    if (!a || !a->visible || a->ended || a->frame < 0) return;
    const NmBtmp *bt = nm_get_btmp(scene_image);
    if (!bt || a->frame >= bt->count) return;
    const NmBtmpEntry *e = &bt->entries[a->frame];
    const NmPcx *pcx = nm_get_pcx((int)e->id);
    if (!pcx) return;
    int sx = e->b, sy = e->a;
    int w = (int)e->d - sx + 1;
    int h = (int)e->c - sy + 1;
    for (int y = 0; y < h; y++) {
        int dy = a->y + y;
        int syp = sy + y;
        if (dy < 0 || dy >= SCREEN_H || syp < 0 || syp >= pcx->h) continue;
        for (int x = 0; x < w; x++) {
            int dx = a->x + x;
            int sxp = sx + x;
            if (dx < 0 || dx >= SCREEN_W || sxp < 0 || sxp >= pcx->w) continue;
            uint8_t idx = pcx->pixels[syp * pcx->w + sxp];
            /* Original cutscene actor blit (0x1a254 -> VGA256 driver
               0x1aaed) is a raw rect copy with no color key or alpha mask;
               palette index 255 is opaque white like the scene backdrop and
               is required to cover actors hidden by later frames (e.g. the
               explosion aftermath in scene 2). */
            surface[dy * SCREEN_W + dx] = idx;
        }
    }
}

void scene_reset_surface(void) {
    memset(g_scene_surface, 3, sizeof(g_scene_surface));
}

/* Apply original retained-surface paint events. Baked pieces remain in the
   surface until a later actor's clean/update rectangle overwrites them. */
void scene_apply_paint_events(const SceneScript *scene, int scene_image) {
    for (int ei = 0; ei < scene->event_count; ei++) {
        const ScenePaintEvent *ev = &scene->events[ei];
        if (!ev->dirty) continue;
        int prev_vis = ev->previous_actor.visible && !ev->previous_actor.ended;
        int cur_vis = ev->actor.visible && !ev->actor.ended;
        if (!prev_vis && !cur_vis) continue;
        int moved = ev->previous_actor.x != ev->actor.x ||
                    ev->previous_actor.y != ev->actor.y;
        SceneRect dirty[2];
        int nd = 0;
        SceneRect pr, cr;
        int have_pr = prev_vis && scene_actor_rect(&ev->previous_actor, scene_image, &pr);
        int have_cr = cur_vis && scene_actor_rect(&ev->actor, scene_image, &cr);
        if (prev_vis && (!cur_vis || moved) && have_pr)
            dirty[nd++] = pr;
        if (cur_vis && have_cr)
            dirty[nd++] = cr;
        if (!nd) continue;
        if (prev_vis && (!cur_vis || moved) && have_pr)
            scene_clear_rect(g_scene_surface, &pr);
        if (cur_vis && have_cr)
            scene_clear_rect(g_scene_surface, &cr);
        memcpy(g_scene_temp, g_scene_surface, sizeof(g_scene_surface));
        /* Original scene+6 list is traversed head (last-created thread) to
           tail (first-created thread), opposite to the script thread order. */
        for (int i = scene->actor_count - 1; i >= 0; i--) {
            const SceneActor *a = &scene->actors[i];
            if (!a->visible || a->ended) continue;
            SceneRect ar;
            if (!scene_actor_rect(a, scene_image, &ar)) continue;
            int hits = 0;
            for (int d = 0; d < nd; d++)
                if (scene_rect_intersects(&ar, &dirty[d])) { hits = 1; break; }
            if (hits) scene_blit_actor(g_scene_temp, a, scene_image);
        }
        for (int d = 0; d < nd; d++) {
            const SceneRect *r = &dirty[d];
            int l = r->left;
            int t = r->top;
            int rr = r->right;
            int bb = r->bottom;
            if (l < 0) l = 0; else if (l > SCREEN_W) l = SCREEN_W;
            if (t < 0) t = 0; else if (t > SCREEN_H) t = SCREEN_H;
            if (rr < 0) rr = 0; else if (rr > SCREEN_W) rr = SCREEN_W;
            if (bb < 0) bb = 0; else if (bb > SCREEN_H) bb = SCREEN_H;
            if (l >= rr || t >= bb) continue;
            for (int y = t; y < bb; y++)
                memcpy(g_scene_surface + y * SCREEN_W + l,
                       g_scene_temp + y * SCREEN_W + l, (size_t)(rr - l));
        }
    }
}

static void draw_level_cartoon(const GameRenderState *st) {
    if (st->scene_phase == SCENE_CYAN_WIPE || st->scene_phase == SCENE_CYAN_HOLD) {
        gfx_clear(11);
        return;
    }
    gfx_set_palette_pcx(st->scene_image);
    /* 0x0f22f: VGA palette entry 0 is explicitly set to white before the
       white wipe and remains white for scene rendering. */
    g_pal[0] = 255; g_pal[1] = 255; g_pal[2] = 255;
    memcpy(g_fb, g_scene_surface, sizeof(g_scene_surface));
}

/* ---------- rendering ---------- */
static void draw_safe_markers(int x, int y, uint8_t color) {
    gfx_fill_rect(x + 1, y + 1, x + 9, y + 1, color);
    gfx_fill_rect(x + 1, y + 1, x + 1, y + 9, color);
    gfx_fill_rect(x + 39, y + 1, x + 47, y + 1, color);
    gfx_fill_rect(x + 47, y + 1, x + 47, y + 9, color);
    gfx_fill_rect(x + 1, y + 29, x + 9, y + 29, color);
    gfx_fill_rect(x + 1, y + 21, x + 1, y + 29, color);
    gfx_fill_rect(x + 39, y + 29, x + 47, y + 29, color);
    gfx_fill_rect(x + 47, y + 21, x + 47, y + 29, color);
}

static const char *rule_text(char *buf, size_t n) {
    if (g_game.mode == 0) snprintf(buf, n, "Multiples of %d", g_game.target[0]);
    else if (g_game.mode == 1) snprintf(buf, n, "Factors of %d", g_game.target[1]);
    else if (g_game.mode == 2) snprintf(buf, n, "Prime Numbers");
    else if (g_game.mode == 3) snprintf(buf, n, "Equals %d", g_game.target[3]);
    else {
        const char *rel = g_game.ineq_rel == 0 ? "Less Than" :
                          (g_game.ineq_rel == 1 ? "Not Equal to" : "Greater Than");
        snprintf(buf, n, "%s %d", rel, g_game.target[4]);
    }
    return buf;
}

/* Exact entity draw from 0x11f26 (including motion stretch/clipping). */
static void draw_entity_11f26(Entity *e, int speed_x, int speed_y) {
    if (!e->active || e->frame < 0) return;
    if (e->cell < 0 && e->target_cell < 0) return;
    int species = e->species;
    if (species < 0) species = 0;
    int sheet_id = 0x3ee + species;
    const NmBtmp *bt = nm_get_btmp(sheet_id);
    if (!bt || e->frame >= bt->count) return;
    const NmBtmpEntry *ent = &bt->entries[e->frame];
    const NmPcx *pcx = nm_get_pcx((int)ent->id);
    if (!pcx) return;
    int sx = ent->b;
    int sy = ent->a;
    int left = e->x + 4;
    int top = e->y + 1;
    int right = e->x + 0x2c;
    int bottom = e->y + 0x1d;
    if (e->x != e->tx || e->y != e->ty) {
        switch (e->dir_mode) {
        case 0:
            if (top <= 0xb0) top -= speed_y;
            else return;
            break;
        case 1:
            if (right >= 0) { sx -= speed_x; right += speed_x; }
            else return;
            break;
        case 2:
            if (top >= 0) { sy -= speed_y; bottom += speed_y; }
            else return;
            break;
        default:
            if (left <= 0x134) left -= speed_x;
            else return;
            break;
        }
    }
    if (left <= 0x14) {
        sx += 0x14 - left + 1;
        left = 0x15;
    } else if (top < 0x1a) {
        sy += 0x1a - top + 1;
        top = 0x1b;
    } else if (right > 0x134) {
        right = 0x135;
    } else if (bottom > 0xb0) {
        bottom = 0xb1;
    }
    if (left >= right || top >= bottom) return;
    int w = right - left + 1;
    int h = bottom - top + 1;
    gfx_blit_pcx_region(pcx, sx, sy, left, top, w, h);
}

/* Original vertical text output (0x1d79:0xa0(8)) used for the left-edge
   "Troggle!" and "Time out" banners. */
static void draw_vertical_text(int x, int y, const char *str, uint8_t color) {
    for (int i = 0; str[i]; i++) {
        unsigned char c = (unsigned char)str[i];
        /* draw glyph rotated 90 degrees clockwise into an 8x8 cell */
        for (int r = 0; r < 8; r++) {
            uint8_t bits = nm_font8[c][r];
            for (int b = 0; b < 8; b++) {
                if (bits & (0x80 >> b)) {
                    int dx = x + (7 - r);
                    int dy = y + i * 8 + b;
                    gfx_putpixel(dx, dy, color);
                }
            }
        }
    }
}

static void draw_center_164(int y, const char *s, uint8_t color) {
    int w = (int)strlen(s) * 8;
    gfx_draw_text(164 - w / 2, y, s, color, 8);
}

static void draw_game_modal(uint8_t white) {
    GameRenderState st;
    game_get_render_state(&st);
    int base = st.attract_active ? 0x5d : 0x58; /* 93 vs 88 */
    /* 0x10582 / 0x109e3: clear the explanation-window rectangle (21,87)-(307,115)
       before drawing the modal text. */
    gfx_fill_rect(21, 87, 307, 115, 0);
    gfx_rect(21, 87, 307, 115, white);
    if (st.msg_kind == 1) {
        static const char *excl[5] = {"Yikes", "Oops", "Aargh", "Oh, Oh", "Rats"};
        int ei = st.msg_excl;
        if (ei < 0 || ei > 4) ei = 0;
        const char *spname = "normalus";
        if (st.msg_species >= 1 && st.msg_species <= 5)
            spname = nm_species_names[st.msg_species - 1];
        char line1[96], line2[96];
        snprintf(line1, sizeof(line1), "%s! You were eaten by a", excl[ei]);
        snprintf(line2, sizeof(line2), "Trogglus %s.", spname);
        gfx_draw_text(164 - (int)strlen(line1) * 8 / 2, base, line1, white, 8);
        gfx_draw_text(164 - (int)strlen(line2) * 8 / 2, base + 10, line2, white, 8);
        draw_center_164(base + 20, "Press SPACE BAR to continue", white);
        return;
    }
    if (st.msg_kind != 0) return;
    int value = st.msg_value;
    if (g_game.mode == 0 || g_game.mode == 1) {
        char line[128];
        snprintf(line, sizeof(line), "%d is not a %s of %d.", value,
                 g_game.mode == 0 ? "multiple" : "factor",
                 g_game.mode == 0 ? g_game.target[0] : g_game.target[1]);
        draw_center_164(base + 5, line, white);
    } else if (g_game.mode == 2) {
        char line[128];
        snprintf(line, sizeof(line), "The number \"%d\" is not prime.", value);
        if (value == 1) {
            draw_center_164(base + 5, line, white);
        } else {
            draw_center_164(base, line, white);
            if (!g_msg_factor_ready) {
                factor_example_10b8b(value, &g_msg_factor_a, &g_msg_factor_b);
                g_msg_factor_ready = 1;
            }
            char ex[128];
            /* 0x107f9..0x1085a concatenates "Example: ", factor 1, the
               original multiplication glyph 0x06, factor 2, '=', value. */
            snprintf(ex, sizeof(ex), "Example: %d%c%d=%d",
                     g_msg_factor_a, 0x06, g_msg_factor_b, value);
            draw_center_164(base + 10, ex, white);
        }
    } else {
        char expr[64];
        static const unsigned char ops[4] = {0x02, 0x04, 0x06, 0x08};
        int op = st.msg_expr_op & 3;
        snprintf(expr, sizeof(expr), "%d%c%d", st.msg_expr_a,
                 (char)ops[op], st.msg_expr_b);
        char line[160];
        snprintf(line, sizeof(line), "Oops!  \"%s=%d\"", expr, st.msg_result);
        draw_center_164(base + 5, line, white);
    }
    draw_center_164(base + 20, "Press SPACE BAR to continue", white);
}

static void game_draw_board_scene(int attract, int entry_wipe_stage) {
    GameRenderState st;
    game_get_render_state(&st);
    const NmPcx *menu = nm_get_pcx(0x1779);
    if (menu) memcpy(g_pal, menu->palette, 768);
    /* During the first board-entry wipe (0x1175a) the original still uses
       the previous screen palette (entry 0 black); DAC entry 0 becomes dark
       blue between the cyan edge-in wipe and the dark-blue centre-out wipe. */
    if (entry_wipe_stage != 1) {
        g_pal[0] = 0; g_pal[1] = 0; g_pal[2] = 121;
    }
    gfx_clear(0);
    uint8_t white = 3, magenta = 2;

    /* Top white lines around rule header */
    gfx_fill_rect(92, 2, 234, 2, white);
    gfx_fill_rect(92, 16, 234, 16, white);
    /* Board outer border */
    gfx_rect(18, 24, 310, 178, magenta);

    char rbuf[64];
    rule_text(rbuf, sizeof(rbuf));
    int rw = (int)strlen(rbuf) * 8;
    gfx_draw_text(164 - rw / 2, 6, rbuf, white, 8);

    char lbuf[32];
    if (attract) {
        /* Reference board HUD under demo: x=30 "Demo". */
        gfx_draw_text(30, 6, "Demo", white, 8);
    } else {
        snprintf(lbuf, sizeof(lbuf), "Level: %d", g_game.level);
        gfx_draw_text(0, 6, lbuf, white, 8);
    }

    /* Cells (0x1117e): eaten cells black out their interior first, then the
       border/text/safe markers are redrawn. */
    for (int c = 0; c < NCELLS; c++) {
        int x = cell_x(c), y = cell_y(c);
        if (g_game.cell_flags[c] & 0x80)
            gfx_fill_rect(x + 1, y + 1, x + 47, y + 29, 0);
        if (g_game.cell_value[c] != 0 &&
            !(g_game.cell_flags[c] & 0x50)) {
            int tw = (int)strlen(g_game.cell_text[c]) * 8;
            gfx_draw_text(x + (48 - tw) / 2, y + 12, g_game.cell_text[c], white, 8);
        }
        gfx_rect(x, y, x + 48, y + 30, magenta);
        if (g_game.safe_zone[c]) {
            if (g_game.safe_zone[c] == 1) {
                draw_safe_markers(x, y, white);
            } else if (g_game.safe_zone[c] == 3) {
                draw_safe_markers(x, y, 0);
                g_game.safe_zone[c] = 0;
            }
        }
        if (g_game.cell_flags[c] & 0x08)
            gfx_fill_rect(x + 1, y + 1, x + 47, y + 29, 0);
    }

    /* Muncher first, then troggles in original draw order */
    draw_entity_11f26(&g_game.entities[0], st.speed_x, st.speed_y);
    for (int i = 0; i < troggle_get_count(); i++) {
        int idx = troggle_get_order(i);
        if (idx >= 1 && idx <= MAX_TROGGLES)
            draw_entity_11f26(&g_game.entities[idx], st.speed_x, st.speed_y);
    }
    /* 0x114ba: after rendering, all transient cell flags are cleared and only
       bit 0x40 (troggle target/munch state) survives into the next frame. */
    for (int c = 0; c < NCELLS; c++)
        g_game.cell_flags[c] &= 0x40;

    /* Bottom HUD: normal score/lives, demo footer prompt. */
    if (attract) {
        const char *demo_prompt = "Press a key for Muncher Menu";
        int dw = (int)strlen(demo_prompt) * 8;
        gfx_draw_text(160 - dw / 2, 187, demo_prompt, white, 8);
    } else {
        gfx_draw_text(0, 187, "Score: ", white, 8);
        gfx_rect(50, 184, 114, 196, white);
        char sbuf[32];
        snprintf(sbuf, sizeof(sbuf), "%u", g_game.score);
        gfx_draw_text(56, 187, sbuf, white, 8);
        for (int i = 0; i < g_game.lives && i < 3; i++) {
            int left = 148 + i * 44;
            int icon_frame = 15 + st.icon_state;
            gfx_draw_btmp_frame(0x3ee, icon_frame, left, 179, left + 32, 199);
        }
    }

    if (st.hide_level) {
        /* 0x11869: left-edge vertical "Troggle!" banner */
        gfx_rect(0, 62, 15, 136, white);
        draw_vertical_text(5, 67, "Troggle!", white);
    }
    if (g_game.paused) {
        /* 0x11df6: left-edge vertical "Time out" banner */
        gfx_rect(0, 62, 15, 136, white);
        draw_vertical_text(5, 67, "Time out", white);
    }
    if (g_game.quit_confirm) {
        /* 0x0c5b3 prompt box + generic Yes/No choice widget. */
        ui_draw_quit_confirm(st.quit_sel);
    }
    if (st.msg_modal) {
        /* Original modals use the board palette/text-box geometry from
           0x10582/0x109e3; coordinates are relative to y=88 normal / 93 demo. */
        draw_game_modal(white);
    } else if (g_game.message_timer > 0 && g_game.message[0]) {
        int mw = (int)strlen(g_game.message) * 8;
        int x = (320 - mw) / 2;
        if (x < 4) x = 4;
        gfx_fill_rect(20, 150, 300, 170, 0);
        gfx_rect(20, 150, 300, 170, white);
        gfx_draw_text(x, 156, g_game.message, white, 8);
    }
}


/* ---------- attract/demo presentation (Wipes, Hall, logo) ---------- */

static void attract_board_palette(void) {
    const NmPcx *menu = nm_get_pcx(0x1779);
    if (menu) memcpy(g_pal, menu->palette, 768);
    g_pal[0] = 0; g_pal[1] = 0; g_pal[2] = 121;
}

/* Clean board-to-Hall Wipe frames recovered in the attract audit. */
static void attract_draw_wipe_hall(void) {
    GameRenderState st;
    game_get_render_state(&st);
    attract_board_palette();
    int f = st.attract_wipe_frame;
    if (f == 0) {
        game_draw_board_scene(1, 0);
        gfx_fill_rect(0, 192, 10, 194, 1);
        gfx_fill_rect(0, 195, 10, 198, 1);
        gfx_fill_rect(310, 195, 319, 198, 1);
        gfx_fill_rect(0, 199, 319, 199, 1);
    } else if (f <= 2) {
        gfx_clear(1);
    } else if (f == 3) {
        gfx_clear(1);
        gfx_fill_rect(160, 61, 170, 63, 0);
        gfx_fill_rect(150, 64, 170, 73, 0);
        gfx_fill_rect(150, 74, 180, 77, 0);
        gfx_fill_rect(140, 78, 180, 87, 0);
        gfx_fill_rect(140, 88, 190, 88, 0);
        gfx_fill_rect(0, 89, 319, 199, 0);
    } else if (f <= 5) {
        gfx_clear(0);
    } else {
        ui_draw_attract_hall(g_game.mode);
        /* Torn Hall scan: old navy/black bands over the drawer. */
        gfx_fill_rect(0, 0, 319, 60, 0);
        gfx_fill_rect(0, 61, 319, 73, 0);
        gfx_fill_rect(135, 80, 181, 86, 3);
        gfx_fill_rect(80, 120, 237, 126, 3);
        gfx_fill_rect(80, 129, 234, 135, 3);
        gfx_fill_rect(102, 185, 319, 188, 3);
        gfx_fill_rect(128, 189, 319, 189, 3);
        gfx_fill_rect(145, 190, 319, 190, 3);
        gfx_fill_rect(152, 191, 319, 191, 3);
    }
}

/* Hall-to-splash/logo Wipe: six measured intervals. */
static void attract_draw_wipe_splash(void) {
    GameRenderState st;
    game_get_render_state(&st);
    attract_board_palette();
    int f = st.attract_wipe_frame;
    switch (f) {
    case 0:
        ui_draw_attract_hall(g_game.mode);
        /* late cyan staircase over the Hall */
        for (int i = 0; i < 12; i++)
            gfx_fill_rect(0, 150 + i * 4, 319 - i * 20, 153 + i * 4, 1);
        gfx_fill_rect(0, 198, 319, 199, 1);
        break;
    case 1:
        gfx_clear(1);
        break;
    case 2:
        gfx_clear(1);
        gfx_fill_rect(140, 90, 179, 109, 0);
        break;
    case 3:
        gfx_clear(1);
        gfx_fill_rect(100, 60, 219, 139, 0);
        break;
    case 4:
        gfx_clear(0);
        break;
    default:
        gfx_clear(0);
        /* pale bottom 16 rows (white in VGA palette) */
        gfx_fill_rect(0, 184, 319, 199, 3);
        break;
    }
}

/* Splash/logo-to-next-board Wipe: nine measured intervals. */
static void attract_draw_wipe_board(void) {
    GameRenderState st;
    game_get_render_state(&st);
    attract_board_palette();
    int f = st.attract_wipe_frame;
    switch (f) {
    case 0:
        ui_draw_attract_splash();
        for (int i = 0; i < 10; i++)
            gfx_fill_rect(0, 160 + i * 4, 319 - i * 24, 163 + i * 4, 1);
        break;
    case 1:
    case 2:
        gfx_clear(1);
        break;
    case 3:
        gfx_clear(1);
        gfx_fill_rect(140, 78, 179, 88, 0);
        gfx_fill_rect(120, 89, 199, 109, 0);
        gfx_fill_rect(100, 110, 219, 199, 0);
        break;
    case 4:
    case 5:
    case 6:
        gfx_clear(0);
        break;
    case 7:
        game_draw_board_scene(1, 0);
        gfx_fill_rect(0, 0, 319, 15, 0);
        break;
    default:
        game_draw_board_scene(1, 0);
        gfx_fill_rect(0, 0, 319, 5, 0);
        break;
    }
}

void game_draw(void) {
    GameRenderState st;
    game_get_render_state(&st);
    if (st.scene_active) {
        draw_level_cartoon(&st);
        if (gfx_transition_active()) gfx_transition_apply();
        return;
    }
    if (st.attract_active) {
        switch (st.attract_phase) {
        case ATTRACT_WIPE_HALL:
            attract_draw_wipe_hall();
            return;
        case ATTRACT_HALL:
            ui_draw_attract_hall(g_game.mode);
            return;
        case ATTRACT_WIPE_SPLASH:
            attract_draw_wipe_splash();
            return;
        case ATTRACT_SPLASH:
            ui_draw_attract_splash();
            return;
        case ATTRACT_WIPE_BOARD:
            attract_draw_wipe_board();
            return;
        default:
            break;
        }
    }
    game_draw_board_scene(st.attract_active ? 1 : 0, st.entry_wipe_stage);
    if (gfx_transition_active()) gfx_transition_apply();
}
