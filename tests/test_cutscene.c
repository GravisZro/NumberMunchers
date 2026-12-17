/* Cutscene integration tests: compare the C scene VM, retained-surface
   renderer, timings, and audio callbacks/bank setup against the original DOS
   routines executed under Unicorn. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>

#include "orig_vm.h"
#include "../src/game.c"

#ifndef NM_ORIGINAL_EXE
#define NM_ORIGINAL_EXE "re/work/NM_UNP.EXE"
#endif

#define ORIG_DS_PARA 0x2734u
#define ORIG_CODE_BASE 0x6260u
#define ORIG_SCENE_OFF 0x5f60u
#define ORIG_CALLBACK_LOG_COUNT 0x630eu
#define ORIG_CALLBACK_LOG_DATA  0x6310u
#define ORIG_ALLOC_STATE 0x6300u

#define ORIG_IMAGE_BASE 0x5200u
#define ORIG_SCRIPT_BASE 0x5000u
#define ORIG_ACTOR_BASE 0x4000u

static OrigVm *g_vm;
static int g_checks, g_failures;
static const char *g_case = "init";

static void check_u32(const char *what, uint32_t got, uint32_t want)
{
    g_checks++;
    if (got != want) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] %s: got 0x%x (%u), expected 0x%x (%u)\n",
                g_case, what, got, got, want, want);
    }
}

static void check_i32(const char *what, int got, int want)
{
    g_checks++;
    if (got != want) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] %s: got %d, expected %d\n",
                g_case, what, got, want);
    }
}

static uint16_t rd16(uint32_t linear) { return orig_vm_read16(g_vm, linear); }
static int16_t rds16(uint32_t linear) { return (int16_t)rd16(linear); }

static void patch_far_ptr_ret(uint16_t seg, uint16_t off,
                              uint16_t ax, uint16_t dx)
{
    uint8_t b[7] = { 0xb8, ax & 0xff, ax >> 8, 0xba, dx & 0xff, dx >> 8, 0xcb };
    orig_vm_write(g_vm, (uint32_t)seg * 16u + off, b, sizeof(b));
}

static void patch_retf_n(uint16_t seg, uint16_t off, uint16_t n)
{
    uint8_t b[3] = { 0xca, n & 0xff, n >> 8 };
    orig_vm_write(g_vm, (uint32_t)seg * 16u + off, b, sizeof(b));
}

static const uint16_t scene_orders[5][13] = {
    { 8, 5, 7, 6, 9, 10, 11, 0, 1, 2, 3, 4, 0xffff },
    { 11, 4, 5, 6, 2, 1, 3, 7, 8, 9, 0xffff },
    { 7, 9, 10, 12, 4, 0, 5, 1, 6, 0xffff },
    { 10, 9, 4, 5, 6, 0, 1, 3, 2, 0xffff },
    { 8, 7, 1, 2, 4, 3, 0, 0xffff }
};
static const int scene_order_counts[5] = { 12, 10, 9, 9, 7 };
static const uint16_t scene_images[5] = { 0x7dd, 0x7df, 0x7e1, 0x7e3, 0x7e5 };
static const uint16_t scene_scripts[5] = { 0x7dc, 0x7de, 0x7e0, 0x7e2, 0x7e4 };

static void zero_guest_data(void)
{
    uint8_t zbss[0x63b6 - 0x574e];
    memset(zbss, 0, sizeof(zbss));
    orig_vm_ds_write(g_vm, 0x574e, zbss, sizeof(zbss));
    uint8_t zona[4096];
    memset(zona, 0, sizeof(zona));
    orig_vm_write(g_vm, (uint32_t)ORIG_ACTOR_BASE * 16u, zona, sizeof(zona));
}

static void patch_scene_callback_logger(void)
{
    /* Far callback at 0x10d2:0xb: log the sound-event word argument to
       DS:6310[count++] and return AL=1 (continue script execution). */
    static const uint8_t stub[] = {
        0x55, 0x89, 0xe5, 0x53, 0x8b, 0x1e, 0x0e, 0x63,
        0xd1, 0xe3, 0x8b, 0x46, 0x06, 0x89, 0x87, 0x10,
        0x63, 0xff, 0x06, 0x0e, 0x63, 0xb8, 0x01, 0x00,
        0x5b, 0x5d, 0xcb
    };
    orig_vm_write(g_vm, 0x10d2b, stub, sizeof(stub));
    orig_vm_ds_write16(g_vm, ORIG_CALLBACK_LOG_COUNT, 0);
}

/* Set up a scene by calling the original scene_add_actor loop 0xf69e with
   resource-manager/allocator stubs.  Returns the initial actor pointers in
   creation order. */
static int setup_orig_scene(int scene_idx, uint16_t *ptr_off, uint16_t *ptr_seg,
                            int *out_n)
{
    zero_guest_data();
    const NmBlob *sc = nm_get_scpt(scene_scripts[scene_idx]);
    const NmBtmp *bt = nm_get_btmp(scene_images[scene_idx]);
    if (!sc || !bt) return -1;
    orig_vm_write(g_vm, (uint32_t)ORIG_SCRIPT_BASE * 16u, sc->data, sc->len);

    uint8_t eb[64 * 12];
    memset(eb, 0, sizeof(eb));
    int ec = bt->count > 64 ? 64 : bt->count;
    for (int i = 0; i < ec; i++) {
        const NmBtmpEntry *e = &bt->entries[i];
        uint8_t *p = eb + i * 12;
        p[0] = (uint8_t)(e->id & 0xff);
        p[1] = (uint8_t)(e->id >> 8);
        p[2] = (uint8_t)(e->id >> 16);
        p[3] = (uint8_t)(e->id >> 24);
        p[4] = (uint8_t)(e->a & 0xff); p[5] = (uint8_t)(e->a >> 8);
        p[6] = (uint8_t)(e->b & 0xff); p[7] = (uint8_t)(e->b >> 8);
        p[8] = (uint8_t)(e->c & 0xff); p[9] = (uint8_t)(e->c >> 8);
        p[10] = (uint8_t)(e->d & 0xff); p[11] = (uint8_t)(e->d >> 8);
    }
    orig_vm_write(g_vm, (uint32_t)ORIG_IMAGE_BASE * 16u, eb, (size_t)ec * 12);

    patch_far_ptr_ret(0x15d2, 0x5ad, 0x0000, ORIG_IMAGE_BASE);
    patch_far_ptr_ret(0x15d2, 0x2f9, 0x0000, ORIG_SCRIPT_BASE);

    /* Bump allocator for 0xa4-byte PCX-toolkit actor objects. */
    orig_vm_ds_write16(g_vm, ORIG_ALLOC_STATE, 0);
    orig_vm_ds_write16(g_vm, ORIG_ALLOC_STATE + 2, ORIG_ACTOR_BASE);
    static const uint8_t alloc_stub[] = {
        0xa1, 0x00, 0x63,             /* mov ax,[0x6300] */
        0x8b, 0x16, 0x02, 0x63,       /* mov dx,[0x6302] */
        0x53,                         /* push bx */
        0x8b, 0x1e, 0x00, 0x63,       /* mov bx,[0x6300] */
        0x81, 0xc3, 0xb0, 0x00,       /* add bx,0xb0 */
        0x89, 0x1e, 0x00, 0x63,       /* mov [0x6300],bx */
        0x5b,                         /* pop bx */
        0xcb                          /* retf */
    };
    orig_vm_write(g_vm, 0x259f0, alloc_stub, sizeof(alloc_stub));

    /* Suppress PCX-toolkit rendering during VM comparison; stub out free(). */
    orig_vm_write8(g_vm, 0x6e6c, 0xcb);
    patch_retf_n(0x1a25, 0x0004, 0x12);
    orig_vm_write8(g_vm, 0x25ac0 + 0x2db, 0xcb);

    uint16_t ai[4] = { ORIG_SCENE_OFF, ORIG_DS_PARA, 0, 0 };
    if (orig_vm_call(g_vm, 0x0626, 0x0000, ai, 4, NULL, NULL) != 0)
        return -1;

    uint16_t ord[13];
    memcpy(ord, scene_orders[scene_idx], sizeof(ord));
    orig_vm_ds_write(g_vm, 0x6200, ord, sizeof(ord));
    uint16_t aset[5] = {
        scene_images[scene_idx], scene_scripts[scene_idx],
        (uint16_t)bt->count, 0x6200, ORIG_DS_PARA
    };
    if (orig_vm_call(g_vm, 0x0f33, 0x036e, aset, 5, NULL, NULL) != 0)
        return -1;

    patch_scene_callback_logger();

    int n = 0;
    uint16_t ho = orig_vm_ds16(g_vm, ORIG_SCENE_OFF + 2);
    uint16_t hs = orig_vm_ds16(g_vm, ORIG_SCENE_OFF + 4);
    while ((ho || hs) && n < 16) {
        ptr_off[n] = ho;
        ptr_seg[n] = hs;
        n++;
        uint32_t lin = (uint32_t)hs * 16u + ho;
        ho = rd16(lin + 0x9c);
        hs = rd16(lin + 0x9e);
    }
    *out_n = n;
    return 0;
}

/* -------- reference retained-surface renderer using original VM state ----- */
typedef struct { int left, top, right, bottom; } RefRect;

static int ref_rect(uint32_t actor_lin, uint16_t base, RefRect *r)
{
    int top = rds16(actor_lin + base + 8);
    int left = rds16(actor_lin + base + 0xa);
    int bottom = rds16(actor_lin + base + 0xc);
    int right = rds16(actor_lin + base + 0xe);
    if (right < left || bottom < top) return 0;
    r->left = left;
    r->top = top;
    r->right = right + 1;
    r->bottom = bottom + 1;
    return r->right > r->left && r->bottom > r->top;
}

static int ref_intersects(const RefRect *a, const RefRect *b)
{
    return a->left < b->right && b->left < a->right &&
           a->top < b->bottom && b->top < a->bottom;
}

static void ref_clear_rect(uint8_t *surface, const RefRect *r)
{
    int l = r->left < 0 ? 0 : r->left;
    int t = r->top < 0 ? 0 : r->top;
    int rr = r->right > SCREEN_W ? SCREEN_W : r->right;
    int bb = r->bottom > SCREEN_H ? SCREEN_H : r->bottom;
    if (l >= rr || t >= bb) return;
    for (int y = t; y < bb; y++)
        memset(surface + y * SCREEN_W + l, 0, (size_t)(rr - l));
}

static void ref_blit_actor(uint8_t *surface, uint32_t actor_lin,
                           const NmBtmp *bt)
{
    int frame = rds16(actor_lin + 0x64);
    if (frame < 0 || frame >= bt->count) return;
    const NmBtmpEntry *e = &bt->entries[frame];
    const NmPcx *pcx = nm_get_pcx((int)e->id);
    if (!pcx) return;
    int ax = rds16(actor_lin + 6);
    int ay = rds16(actor_lin + 4);
    int sx = e->b, sy = e->a;
    int w = (int)e->d - sx + 1;
    int h = (int)e->c - sy + 1;
    for (int y = 0; y < h; y++) {
        int dy = ay + y, syp = sy + y;
        if (dy < 0 || dy >= SCREEN_H || syp < 0 || syp >= pcx->h) continue;
        for (int x = 0; x < w; x++) {
            int dx = ax + x, sxp = sx + x;
            if (dx < 0 || dx >= SCREEN_W || sxp < 0 || sxp >= pcx->w) continue;
            surface[dy * SCREEN_W + dx] = pcx->pixels[syp * pcx->w + sxp];
        }
    }
}

static void ref_blit_actor_prev(uint8_t *surface, uint32_t actor_lin)
{
    /* Previous state block copied by 0x6907: x/y at +0x36/+0x34, BTMP
       descriptor copy at +0x48 (id,a,b,c,d).  The test harness stores the
       raw NMCGA PCX resource id in the descriptor's first dword. */
    int ax = rds16(actor_lin + 0x36);
    int ay = rds16(actor_lin + 0x34);
    uint32_t id = (uint32_t)rds16(actor_lin + 0x48) |
                  ((uint32_t)rds16(actor_lin + 0x4a) << 16);
    int a = rds16(actor_lin + 0x4c);
    int b = rds16(actor_lin + 0x4e);
    int c = rds16(actor_lin + 0x50);
    int d = rds16(actor_lin + 0x52);
    const NmPcx *pcx = nm_get_pcx((int)id);
    if (!pcx) return;
    int w = d - b + 1, h = c - a + 1;
    if (w <= 0 || h <= 0) return;
    for (int y = 0; y < h; y++) {
        int dy = ay + y, syp = a + y;
        if (dy < 0 || dy >= SCREEN_H || syp < 0 || syp >= pcx->h) continue;
        for (int x = 0; x < w; x++) {
            int dx = ax + x, sxp = b + x;
            if (dx < 0 || dx >= SCREEN_W || sxp < 0 || sxp >= pcx->w) continue;
            surface[dy * SCREEN_W + dx] = pcx->pixels[syp * pcx->w + sxp];
        }
    }
}

static void ref_apply_tick(uint8_t *surface, const uint16_t *ptr_off,
                           const uint16_t *ptr_seg, int n, const NmBtmp *bt)
{
    uint8_t temp[SCREEN_W * SCREEN_H];
    for (int s = 0; s < n; s++) {
        uint32_t lin = (uint32_t)ptr_seg[s] * 16u + ptr_off[s];
        if (rd16(lin + 0) == 0) continue;
        int prev_vis = rd16(lin + 0x32) != 0;
        int cur_vis = rd16(lin + 2) != 0;
        if (!prev_vis && !cur_vis) continue;
        RefRect pr, cr, dirty[2];
        int hp = prev_vis && ref_rect(lin, 0x30, &pr);
        int hc = cur_vis && ref_rect(lin, 0x00, &cr);
        int changed = hp && hc &&
                      (pr.left != cr.left || pr.top != cr.top ||
                       pr.right != cr.right || pr.bottom != cr.bottom);
        int nd = 0;
        if (prev_vis && (!cur_vis || changed) && hp) dirty[nd++] = pr;
        if (cur_vis && hc) dirty[nd++] = cr;
        if (!nd) continue;
        if (prev_vis && (!cur_vis || changed) && hp)
            ref_clear_rect(surface, &pr);
        if (cur_vis && hc) ref_clear_rect(surface, &cr);
        memcpy(temp, surface, sizeof(temp));
        for (int i = n - 1; i >= 0; i--) {
            uint32_t alin = (uint32_t)ptr_seg[i] * 16u + ptr_off[i];
            int use_prev = (i > s);
            if (use_prev) {
                if (rd16(alin + 0x32) == 0) continue;
            } else {
                if (rd16(alin + 2) == 0 || rd16(alin + 0x96) != 0) continue;
            }
            RefRect ar;
            if (!ref_rect(alin, use_prev ? 0x30 : 0, &ar)) continue;
            int hits = 0;
            for (int d = 0; d < nd; d++)
                if (ref_intersects(&ar, &dirty[d])) { hits = 1; break; }
            if (hits) {
                if (use_prev) ref_blit_actor_prev(temp, alin);
                else ref_blit_actor(temp, alin, bt);
            }
        }
        for (int d = 0; d < nd; d++) {
            const RefRect *r = &dirty[d];
            int l = r->left < 0 ? 0 : r->left;
            int t = r->top < 0 ? 0 : r->top;
            int rr = r->right > SCREEN_W ? SCREEN_W : r->right;
            int bb = r->bottom > SCREEN_H ? SCREEN_H : r->bottom;
            if (l >= rr || t >= bb) continue;
            for (int y = t; y < bb; y++)
                memcpy(surface + y * SCREEN_W + l,
                       temp + y * SCREEN_W + l, (size_t)(rr - l));
        }
    }
}

/* Original scene0 callback tick numbers/values captured by test 1. */
static int g_scene0_cb_tick[64];
static uint16_t g_scene0_cb_val[64];
static int g_scene0_cb_total;
static int g_scene0_finish_tick;

static void test_scene_vm_render_timing_audio(void)
{
    static const char *names[5] = {
        "scene0", "scene1", "scene2", "scene3", "scene4"
    };
    for (int si = 0; si < 5; si++) {
        g_case = names[si];
        uint16_t poff[16], pseg[16];
        int n = 0;
        if (setup_orig_scene(si, poff, pseg, &n) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] setup failed\n", g_case);
            return;
        }
        check_i32("actor count", n, scene_order_counts[si]);

        const NmBlob *sc = nm_get_scpt(scene_scripts[si]);
        const NmBtmp *bt = nm_get_btmp(scene_images[si]);
        SceneScript cs;
        scene_init(&cs);
        if (!scene_load(&cs, sc->data, sc->len, scene_orders[si],
                        scene_order_counts[si])) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] C scene_load failed\n", g_case);
            return;
        }
        cs.frame_count = bt->count;

        /* C renderer ground-truth surface. */
        scene_reset_surface();
        g_scene_active = 1;
        g_scene_phase = SCENE_PLAY;
        g_scene_image = scene_images[si];
        uint8_t *ref = (uint8_t *)malloc(SCREEN_W * SCREEN_H);
        if (!ref) { g_failures++; return; }
        memset(ref, 0, SCREEN_W * SCREEN_H);

        int orig_done = -1, c_done = -1;
        uint16_t prev_log = 0;
        int cb_total = 0;
        for (int t = 0; t < 2000; t++) {
            prev_log = orig_vm_ds16(g_vm, ORIG_CALLBACK_LOG_COUNT);
            uint16_t at[2] = { ORIG_SCENE_OFF, ORIG_DS_PARA };
            if (orig_vm_call(g_vm, 0x0626, 0x004b, at, 2, NULL, NULL) != 0) {
                g_failures++;
                fprintf(stderr, "FAIL [%s] original tick failed at %d\n",
                        g_case, t + 1);
                free(ref);
                return;
            }
            scene_tick(&cs);
            uint16_t new_log = orig_vm_ds16(g_vm, ORIG_CALLBACK_LOG_COUNT);
            int ncb = (int)new_log - (int)prev_log;
            check_i32("callback count", cs.callback_count, ncb);
            for (int k = 0; k < ncb; k++) {
                uint16_t oval = orig_vm_ds16(g_vm,
                    (uint16_t)(ORIG_CALLBACK_LOG_DATA + (prev_log + k) * 2));
                check_u32("callback event", (uint16_t)cs.callbacks[k], oval);
                cb_total++;
                if (si == 0 && g_scene0_cb_total < 64) {
                    g_scene0_cb_tick[g_scene0_cb_total] = t + 1;
                    g_scene0_cb_val[g_scene0_cb_total] = oval;
                    g_scene0_cb_total++;
                }
            }

            /* Actor state comparison: linked-list membership + fields. */
            uint16_t coff[16], cseg[16];
            int cn = 0;
            uint16_t ho = orig_vm_ds16(g_vm, ORIG_SCENE_OFF + 2);
            uint16_t hs = orig_vm_ds16(g_vm, ORIG_SCENE_OFF + 4);
            while ((ho || hs) && cn < 16) {
                coff[cn] = ho; cseg[cn] = hs; cn++;
                uint32_t lin = (uint32_t)hs * 16u + ho;
                ho = rd16(lin + 0x9c);
                hs = rd16(lin + 0x9e);
            }
            int live_a = 0;
            for (int k = 0; k < n; k++)
                if (!cs.actors[k].ended) live_a++;
            check_i32("live actor count", cn, live_a);
            for (int k = 0; k < cn; k++) {
                int slot = -1;
                for (int j = 0; j < n; j++)
                    if (poff[j] == coff[k] && pseg[j] == cseg[k]) { slot = j; break; }
                if (slot < 0) { g_failures++; break; }
                uint32_t lin = (uint32_t)cseg[k] * 16u + coff[k];
                SceneActor *ca = &cs.actors[slot];
                check_i32("visible", ca->visible, rd16(lin + 2) != 0);
                check_i32("x", ca->x, rds16(lin + 6));
                check_i32("y", ca->y, rds16(lin + 4));
                check_i32("frame", ca->frame, rds16(lin + 0x64));
                check_i32("layer", ca->layer, rds16(lin + 0x30));
            }

            /* Update both C and reference retained surfaces. */
            if (cs.valid) scene_apply_paint_events(&cs, scene_images[si]);
            ref_apply_tick(ref, poff, pseg, n, bt);
            game_draw();
            if (memcmp(g_fb, ref, SCREEN_W * SCREEN_H) != 0) {
                g_failures++;
                int first = 0;
                while (first < SCREEN_W * SCREEN_H && g_fb[first] == ref[first])
                    first++;
                fprintf(stderr,
                    "FAIL [%s] rendered frame mismatch at tick %d, pixel %d "
                    "(x=%d y=%d) C=%u ref=%u\n",
                    g_case, t + 1, first, first % SCREEN_W, first / SCREEN_W,
                    g_fb[first], ref[first]);
                free(ref);
                return;
            }

            if (cn == 0 && orig_done < 0) orig_done = t + 1;
            if (cs.finished && c_done < 0) c_done = t + 1;
            if (orig_done >= 0 && c_done >= 0) break;
        }
        check_i32("scene finish tick", c_done, orig_done);
        if (si == 0) g_scene0_finish_tick = orig_done;
        printf("%s: finish=%d callbacks=%d rendered frames match\n",
               names[si], orig_done, cb_total);
        scene_free(&cs);
        free(ref);
    }
    g_scene_active = 0;
    g_scene_phase = SCENE_IDLE;
}

/* -------- original setup/teardown timing and audio sequence test -------- */
#define LOG_COUNT_OFF 0x6ffe
#define LOG_BUF_OFF   0x7000
#define LOG_EVENT_STRIDE 8

static void install_log_stub(uint16_t seg, uint16_t off, uint16_t marker,
                             int nargs, int return_far_zero,
                             uint16_t ret_ax, uint16_t ret_dx)
{
    uint8_t code[96];
    int p = 0;
    code[p++] = 0x55;             /* push bp */
    code[p++] = 0x89; code[p++] = 0xE5; /* mov bp,sp */
    code[p++] = 0x53;             /* push bx */
    code[p++] = 0x8B; code[p++] = 0x1E;
    code[p++] = LOG_COUNT_OFF & 0xff; code[p++] = LOG_COUNT_OFF >> 8;
    /* shl bx,3 */
    code[p++] = 0xC1; code[p++] = 0xE3; code[p++] = 0x03;
    /* mov word [bx+LOG_BUF_OFF], marker */
    code[p++] = 0xC7; code[p++] = 0x87;
    code[p++] = LOG_BUF_OFF & 0xff; code[p++] = LOG_BUF_OFF >> 8;
    code[p++] = marker & 0xff; code[p++] = marker >> 8;
    for (int i = 0; i < nargs && p < 84; i++) {
        /* mov ax,[bp+6+2*i] -> 8B 46 imm8 */
        code[p++] = 0x8B; code[p++] = 0x46;
        code[p++] = (uint8_t)(6 + 2 * i);
        /* mov [bx+LOG_BUF_OFF+2+2*i], ax -> 89 87 off16 */
        uint16_t out = (uint16_t)(LOG_BUF_OFF + 2 + 2 * i);
        code[p++] = 0x89; code[p++] = 0x87;
        code[p++] = out & 0xff; code[p++] = out >> 8;
    }
    /* inc word [LOG_COUNT_OFF] */
    code[p++] = 0xFF; code[p++] = 0x06;
    code[p++] = LOG_COUNT_OFF & 0xff; code[p++] = LOG_COUNT_OFF >> 8;
    (void)return_far_zero;
    if (ret_ax != 0 || ret_dx != 0) {
        code[p++] = 0xB8; code[p++] = ret_ax & 0xff; code[p++] = ret_ax >> 8;
        code[p++] = 0xBA; code[p++] = ret_dx & 0xff; code[p++] = ret_dx >> 8;
    }
    code[p++] = 0x5B;             /* pop bx */
    code[p++] = 0x5D;             /* pop bp */
    code[p++] = 0xCB;             /* retf */
    orig_vm_write(g_vm, (uint32_t)seg * 16u + off, code, (size_t)p);
}

static uint16_t log_event_marker(int idx)
{
    return orig_vm_ds16(g_vm, (uint16_t)(LOG_BUF_OFF + idx * LOG_EVENT_STRIDE));
}
static uint16_t log_event_arg(int idx, int arg)
{
    return orig_vm_ds16(g_vm, (uint16_t)(LOG_BUF_OFF + idx * LOG_EVENT_STRIDE +
                                         2 + arg * 2));
}

static int log_find(uint16_t marker, int start, uint16_t *arg1, uint16_t *arg2)
{
    int count = orig_vm_ds16(g_vm, LOG_COUNT_OFF);
    for (int i = start; i < count; i++) {
        if (log_event_marker(i) == marker) {
            if (arg1) *arg1 = log_event_arg(i, 0);
            if (arg2) *arg2 = log_event_arg(i, 1);
            return i;
        }
    }
    return -1;
}

static void test_cutscene_setup_teardown_timing_audio(void)
{
    g_case = "setup_teardown";
    /* Markers:
       1 = sound_stop (0x10d2:0)
       2 = wait ticks (0x10d2:0x223)
       3 = resource op (0x15d2:0x2f9) in setup/bank load
       4 = resource op (0x15d2:0x66f) in teardown/unload
       5 = wait50 event-pump (0xa7e:0x945) */
    for (int si = 0; si < 5; si++) {
        zero_guest_data();
        const NmBlob *sc = nm_get_scpt(scene_scripts[si]);
        const NmBtmp *bt = nm_get_btmp(scene_images[si]);
        orig_vm_write(g_vm, (uint32_t)ORIG_SCRIPT_BASE * 16u, sc->data, sc->len);
        uint8_t eb[64 * 12];
        memset(eb, 0, sizeof(eb));
        int ec = bt->count > 64 ? 64 : bt->count;
        for (int i = 0; i < ec; i++) {
            const NmBtmpEntry *e = &bt->entries[i];
            uint8_t *p = eb + i * 12;
            p[0] = e->id & 0xff; p[1] = e->id >> 8;
            p[2] = e->id >> 16; p[3] = e->id >> 24;
            p[4] = e->a & 0xff; p[5] = e->a >> 8;
            p[6] = e->b & 0xff; p[7] = e->b >> 8;
            p[8] = e->c & 0xff; p[9] = e->c >> 8;
            p[10] = e->d & 0xff; p[11] = e->d >> 8;
        }
        orig_vm_write(g_vm, (uint32_t)ORIG_IMAGE_BASE * 16u, eb, (size_t)ec * 12);
        orig_vm_ds_write16(g_vm, LOG_COUNT_OFF, 0);
        patch_far_ptr_ret(0x15d2, 0x5ad, 0, ORIG_IMAGE_BASE);
        patch_far_ptr_ret(0x15d2, 0x2f9, 0, ORIG_SCRIPT_BASE);
        /* Resource manager logging stubs. */
        install_log_stub(0x15d2, 0x5ad, 0x103, 1, 1, 0, ORIG_IMAGE_BASE);
        install_log_stub(0x15d2, 0x2f9, 0x103, 2, 1, 0, ORIG_SCRIPT_BASE);
        install_log_stub(0x15d2, 0x66f, 0x104, 2, 0, 0, 0);
        install_log_stub(0x15d2, 0x6d6, 0x104, 1, 0, 0, 0);
        install_log_stub(0x10d2, 0x0000, 0x101, 0, 0, 0, 0);
        install_log_stub(0x10d2, 0x0223, 0x102, 1, 0, 0, 0);
        install_log_stub(0x0a7e, 0x0945, 0x105, 1, 0, 0, 0);
        /* Wait: far target 0x10d2:0x223 physical is 0x10d20+0x223 = 0x10f43;
           our helper writes at seg*16+off, correct. */
        orig_vm_ds_write16(g_vm, ORIG_ALLOC_STATE, 0);
        orig_vm_ds_write16(g_vm, ORIG_ALLOC_STATE + 2, ORIG_ACTOR_BASE);
        static const uint8_t alloc_stub[] = {
            0xa1, 0x00, 0x63, 0x8b, 0x16, 0x02, 0x63, 0x53,
            0x8b, 0x1e, 0x00, 0x63, 0x81, 0xc3, 0xb0, 0x00,
            0x89, 0x1e, 0x00, 0x63, 0x5b, 0xcb
        };
        orig_vm_write(g_vm, 0x259f0, alloc_stub, sizeof(alloc_stub));
        /* ROI/sound init tables not touched; scene setup uses 0x5f84 mouse save/restore */
        uint16_t ai[4] = { ORIG_SCENE_OFF, ORIG_DS_PARA, 0, 0 };
        orig_vm_call(g_vm, 0x0626, 0, ai, 4, NULL, NULL);
        uint16_t ord[13];
        memcpy(ord, scene_orders[si], sizeof(ord));
        orig_vm_ds_write(g_vm, 0x6200, ord, sizeof(ord));

        orig_vm_ds_write16(g_vm, LOG_COUNT_OFF, 0);
        uint16_t setup_arg = (uint16_t)si;
        if (orig_vm_call(g_vm, 0x0f33, 0x000d, &setup_arg, 1, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] original scene setup %d failed\n",
                    g_case, si);
            return;
        }
        int stop_i = log_find(0x101, 0, NULL, NULL);
        int wait_i = log_find(0x102, stop_i + 1, NULL, NULL);
        check_i32("sound stop before wait15", stop_i >= 0 && wait_i > stop_i, 1);
        check_u32("original setup wait ticks",
                  log_event_arg(wait_i, 0), 15);
        int bank_load_i = -1;
        int logn = orig_vm_ds16(g_vm, LOG_COUNT_OFF);
        for (int li = wait_i + 1; li < logn; li++) {
            if (log_event_marker(li) == 0x103 &&
                log_event_arg(li, 0) == 6 &&
                log_event_arg(li, 1) == 11 + si) {
                bank_load_i = li;
                break;
            }
        }
        check_i32("original ADLI scene bank load", bank_load_i >= 0, 1);
        check_u32("scene bank active flag after setup",
                  orig_vm_ds8(g_vm, 0x138a), 1);

        /* Now teardown 0xf33:0x85 with arg scene index. */
        orig_vm_ds_write16(g_vm, LOG_COUNT_OFF, 0);
        uint16_t td_arg = (uint16_t)si;
        if (orig_vm_call(g_vm, 0x0f33, 0x0085, &td_arg, 1, NULL, NULL) != 0) {
            g_failures++;
            fprintf(stderr, "FAIL [%s] original scene teardown %d failed\n",
                    g_case, si);
            return;
        }
        int w50 = log_find(0x105, 0, NULL, NULL);
        int stop2 = log_find(0x101, w50 + 1, NULL, NULL);
        int w15 = log_find(0x102, stop2 + 1, NULL, NULL);
        check_u32("original teardown wait50", log_event_arg(w50, 0), 50);
        check_u32("original teardown wait15", log_event_arg(w15, 0), 15);
        check_i32("teardown order wait50<stop<wait15",
                  w50 >= 0 && stop2 > w50 && w15 > stop2, 1);
        int bank_unload_i = -1;
        logn = orig_vm_ds16(g_vm, LOG_COUNT_OFF);
        for (int li = w15 + 1; li < logn; li++) {
            if (log_event_marker(li) == 0x104 &&
                log_event_arg(li, 0) == 6 &&
                log_event_arg(li, 1) == 11 + si) {
                bank_unload_i = li;
                break;
            }
        }
        check_i32("original ADLI scene bank unload", bank_unload_i >= 0, 1);
        check_u32("scene bank active flag after teardown",
                  orig_vm_ds8(g_vm, 0x138a), 0);
    }

    /* C-side audio bank setup/teardown and timing constants. */
    g_case = "c_timing_audio";
    check_i32("15 original ticks at 60Hz", orig_ticks_to_60hz(15), 31);
    check_i32("50 original ticks at 60Hz", orig_ticks_to_60hz(50), 103);
    for (int si = 0; si < 5; si++) {
        if (!load_scene_script(si)) { g_failures++; continue; }
        check_i32("C ADLI scene bank", sound_get_adli_bank(), 11 + si);
        check_i32("C scene bank active", sound_get_scene_bank_active(), 1);
        check_i32("C scene image id", g_scene_image, 2013 + si * 2);
        scene_free(&g_scene);
        g_scene_active = 0;
        g_scene_phase = SCENE_IDLE;
        sound_set_scene_bank_active(0);
    }

    /* C game_update scene-tick cadence matches original 3-PIT-tick job and
       delivers audio callbacks on the same script ticks. */
    if (g_scene0_cb_total > 0) {
        g_case = "c_scene_tick_timing";
        cfg_set_defaults();
        game_init_rng();
        ui_init();
        if (load_scene_script(0)) {
            g_scene_phase = SCENE_PLAY;
            g_scene_accum = 0.0;
            g_scene_timer = 0;
            const double step = 60.0 * 3.0 / ORIGINAL_TICKS_PER_SECOND;
            int emitted = 0;
            int total_ticks = 0;
            for (int frame = 1; frame <= 4000; frame++) {
                double before = g_scene_accum;
                int phase_before = g_scene_phase;
                game_update(1);
                int ticked = g_scene_accum < before ||
                             (phase_before == SCENE_PLAY &&
                              g_scene_phase != SCENE_PLAY);
                if (ticked) {
                    total_ticks++;
                    int expected_frame = (int)ceil(total_ticks * step - 1e-9);
                    check_i32("scene tick frame", frame, expected_frame);
                    int exp_count = 0;
                    while (emitted + exp_count < g_scene0_cb_total &&
                           g_scene0_cb_tick[emitted + exp_count] == total_ticks)
                        exp_count++;
                    check_i32("C tick callback count",
                              g_scene.callback_count, exp_count);
                    for (int k = 0; k < exp_count && k < g_scene.callback_count; k++)
                        check_u32("C callback value",
                                  g_scene.callbacks[k],
                                  g_scene0_cb_val[emitted + k]);
                    emitted += exp_count;
                }
                if (g_scene_phase != SCENE_PLAY) break;
            }
            check_i32("all original callbacks delivered", emitted,
                      g_scene0_cb_total);
            check_i32("C scene0 tick count", total_ticks,
                      g_scene0_finish_tick);
        }
        scene_free(&g_scene);
        g_scene_active = 0;
    }
}

/* Verify the C integration of the PCX Effects wipe engine with the
   two-phase 0x1175a board-entry transition and the 0x0f101 cutscene
   cyan-hold-white sequence. */
static void test_c_transition_integration(void)
{
    g_case = "c_board_entry_wipe";
    cfg_set_defaults();
    game_init_rng();
    ui_init();
    g_speed_detected = 1;
    g_speed_x = 12;
    g_speed_y = 10;

    /* Fill previous framebuffer with a pattern that is neither 0 nor 11. */
    for (int i = 0; i < SCREEN_W * SCREEN_H; i++)
        g_fb[i] = (uint8_t)(0x40 + (i % 30));
    g_state = ST_GAME;
    game_start(0);
    check_i32("board entry transition active", gfx_transition_active(), 1);
    check_i32("board entry stage cyan", g_game_entry_wipe, 1);

    /* First update consumes the fresh flag and presents effect frame 0. */
    game_update(1);
    game_draw();
    check_i32("board wipe frame0 corner cyan", g_fb[0], 11);
    check_i32("board wipe frame0 left band", g_fb[100 * SCREEN_W + 5], 11);
    check_i32("board wipe frame0 right band", g_fb[100 * SCREEN_W + 315], 11);
    check_i32("board wipe frame0 top band", g_fb[5 * SCREEN_W + 100], 11);
    check_i32("board wipe frame0 bottom band", g_fb[195 * SCREEN_W + 100], 11);
    check_i32("board wipe frame0 centre remains old",
              g_fb[100 * SCREEN_W + 100], 0x40 + ((100 * SCREEN_W + 100) % 30));
    check_i32("palette entry0 still menu black before phase 2",
              g_pal[2], 0);

    /* Original 2-unit effect delay (~19.77 ms/frame) at 60 Hz: 16 wipe
       frames take 19 port updates; after 18 the last cyan frame is shown. */
    for (int f = 0; f < 18; f++) {
        game_update(1);
        game_draw();
    }
    check_i32("board wipe last cyan frame", g_fb[100 * SCREEN_W + 100], 11);
    check_i32("board wipe phase2 not yet begun", g_game_entry_wipe, 1);
    check_i32("transition active through last cyan frame",
              gfx_transition_active(), 1);

    /* Next update ends phase 1, sets DAC entry 0 dark blue, starts phase 2. */
    game_update(1);
    game_draw();
    check_i32("board entry stage dark blue", g_game_entry_wipe, 2);
    check_i32("transition active in phase 2", gfx_transition_active(), 1);
    check_i32("palette entry0 blue low", g_pal[0], 0);
    check_i32("palette entry1 blue low", g_pal[1], 0);
    check_i32("palette entry2 blue component", g_pal[2], 121);
    check_i32("phase2 centre-out centre revealed",
              g_fb[100 * SCREEN_W + 160], 0);
    check_i32("phase2 edge still cyan", g_fb[50 * SCREEN_W + 5], 11);
    check_i32("phase2 corner still cyan", g_fb[0], 11);

    for (int f = 0; f < 18; f++) {
        game_update(1);
        game_draw();
    }
    check_i32("phase2 transition active on frame15",
              gfx_transition_active(), 1);
    game_update(1);
    game_draw();
    check_i32("board entry transition completed", g_game_entry_wipe, 0);
    check_i32("board entry transition inactive", gfx_transition_active(), 0);

    g_case = "c_cutscene_wipe_phases";
    /* Cutscene: cyan edge-in wipe, 15-PIT-tick hold, scene load, white
       centre-out wipe, 10 ms pre-music delay, then scene play. */
    game_start(0);
    g_game_entry_wipe = 0;
    g_game_entry_wipe_fresh = 0;
    gfx_transition_cancel();
    g_pal[0] = 0; g_pal[1] = 0; g_pal[2] = 121;
    g_game.level = 3;
    g_cartoon_order_index = 0;
    for (int i = 0; i < SCREEN_W * SCREEN_H; i++)
        g_fb[i] = (uint8_t)(0x50 + (i % 21));
    start_level_cartoon();
    check_i32("cutscene cyan wipe phase", g_scene_phase, SCENE_CYAN_WIPE);
    check_i32("cutscene cyan wipe active", gfx_transition_active(), 1);
    game_draw();
    check_i32("cutscene cyan frame0 edge", g_fb[100 * SCREEN_W + 5], 11);
    check_i32("cutscene cyan frame0 centre old",
              g_fb[100 * SCREEN_W + 100],
              0x50 + ((100 * SCREEN_W + 100) % 21));
    for (int f = 0; f < 18; f++) {
        game_update(1);
        game_draw();
        check_i32("cutscene still cyan wipe", g_scene_phase, SCENE_CYAN_WIPE);
        check_i32("cutscene cyan active", gfx_transition_active(), 1);
    }
    check_i32("cutscene cyan filled", g_fb[100 * SCREEN_W + 100], 11);
    game_update(1);
    check_i32("cutscene cyan hold phase", g_scene_phase, SCENE_CYAN_HOLD);
    check_i32("cutscene cyan hold timer", g_scene_timer, orig_ticks_to_60hz(16));
    game_draw();
    check_i32("cutscene hold solid cyan", g_fb[100 * SCREEN_W + 100], 11);

    int hold_updates = 0;
    while (g_scene_phase == SCENE_CYAN_HOLD && hold_updates < 100) {
        game_update(1);
        hold_updates++;
    }
    check_i32("cutscene 15-tick wait (16 tick transitions)",
              hold_updates, orig_ticks_to_60hz(16));
    check_i32("cutscene white wipe phase", g_scene_phase, SCENE_WHITE_WIPE);
    check_i32("cutscene white wipe active", gfx_transition_active(), 1);
    game_draw();
    check_i32("cutscene white palette entry0 white", g_pal[0], 255);
    check_i32("cutscene white palette entry1 white", g_pal[1], 255);
    check_i32("cutscene white palette entry2 white", g_pal[2], 255);
    check_i32("cutscene white frame0 centre revealed",
              g_fb[100 * SCREEN_W + 160], 0);
    check_i32("cutscene white frame0 corner cyan", g_fb[0], 11);
    for (int f = 0; f < 18; f++) {
        game_update(1);
        game_draw();
        check_i32("cutscene still white wipe", g_scene_phase, SCENE_WHITE_WIPE);
        check_i32("cutscene white active", gfx_transition_active(), 1);
    }
    check_i32("cutscene white filled", g_fb[100 * SCREEN_W + 160], 0);
    game_update(1);
    check_i32("cutscene pre-music phase", g_scene_phase, SCENE_PRE_MUSIC);
    check_i32("cutscene pre-music timer", g_scene_timer, 1);
    game_update(1);
    check_i32("cutscene play phase", g_scene_phase, SCENE_PLAY);

    scene_free(&g_scene);
    g_scene_active = 0;
    g_scene_phase = SCENE_IDLE;
    sound_set_scene_bank_active(0);
    gfx_transition_cancel();
    g_game_entry_wipe = 0;
}

/* End-to-end C integration from a level-3 board clear through the deferred
   15-tick wait, cartoon selection, complete scene play, interruptible
   teardown hold, sound wait and next-level setup. */
static void test_c_level_clear_cartoon_cycle(void)
{
    g_case = "c_level_clear_cartoon_cycle";
    cfg_set_defaults();
    game_init_rng();
    ui_init();
    g_speed_detected = 1;
    g_speed_x = 12;
    g_speed_y = 10;
    nm_seed_rng(0x13579u);
    game_start(0);
    gfx_transition_cancel();
    g_game_entry_wipe = 0;
    g_game_entry_wipe_fresh = 0;
    g_pal[0] = 0; g_pal[1] = 0; g_pal[2] = 121;

    g_game.level = 3;
    g_cartoon_order_index = 0;
    memset(g_game.cell_value, 0, sizeof(g_game.cell_value));
    if (board_clear_check_a183() != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] empty board still reported positive cells\n",
                g_case);
        return;
    }
    check_i32("level clear pending", g_level_clear_pending, 1);

    /* Wait for the original 16 tick transitions in the deferred wait15. */
    int wait_frames = 0;
    while (wait_frames < 200 &&
           !(g_scene_active && g_scene_phase == SCENE_CYAN_WIPE)) {
        game_update(1);
        wait_frames++;
    }
    check_i32("level clear wait entered cartoon", g_scene_active, 1);
    check_i32("level clear wait ended in cyan wipe",
              g_scene_phase, SCENE_CYAN_WIPE);
    check_i32("level clear wait frame count near 16 public ticks",
              wait_frames >= 32 && wait_frames <= 35, 1);
    int first_scene = g_cartoon_order[0];
    check_i32("pending scene matches shuffled order 0",
              g_scene_pending_idx, first_scene);
    check_i32("cartoon order index still 0 during first scene",
              g_cartoon_order_index, 0);
    check_i32("level still 3 during cartoon", g_game.level, 3);

    /* Advance through the cyan hold, white wipe, pre-music delay to play. */
    int to_play = 0;
    while (to_play < 200 && g_scene_phase != SCENE_PLAY) {
        game_update(1);
        to_play++;
    }
    check_i32("cartoon reached play phase", g_scene_phase, SCENE_PLAY);
    check_i32("cartoon scene resources valid", g_scene.valid, 1);
    check_i32("cartoon scene ADLI bank", sound_get_adli_bank(), 11 + first_scene);
    check_i32("cartoon scene bank active", sound_get_scene_bank_active(), 1);

    /* Run the full scene script/timing until the teardown hold begins. */
    int play_frames = 0;
    while (play_frames < 4000 && g_scene_phase == SCENE_PLAY) {
        game_update(1);
        play_frames++;
    }
    check_i32("cartoon reached teardown hold",
              g_scene_phase, SCENE_TEARDOWN_HOLD);
    check_i32("teardown hold timer = 50 original ticks",
              g_scene_timer, orig_ticks_to_60hz(50));
    check_i32("teardown play frames positive", play_frames > 1000, 1);

    /* The 50-tick teardown wait is interruptible by a key (0xa7e:0x945). */
    game_key('x');
    check_i32("teardown key clears hold timer", g_scene_timer, 0);
    game_update(1);
    check_i32("teardown entered sound wait",
              g_scene_phase, SCENE_SOUND_WAIT);
    check_i32("sound wait timer = 15-tick wait (16 transitions)",
              g_scene_timer, orig_ticks_to_60hz(16));
    int sound_wait = 0;
    while (sound_wait < 100 && g_scene_active) {
        game_update(1);
        sound_wait++;
    }
    check_i32("sound wait updates", sound_wait, orig_ticks_to_60hz(16));
    check_i32("cartoon finished and scene freed", g_scene_active, 0);
    check_i32("cartoon order advanced", g_cartoon_order_index, 1);
    check_i32("next level started", g_game.level, 4);
    check_i32("scene bank cleared after cartoon",
              sound_get_scene_bank_active(), 0);
    check_i32("no pending level clear after next level",
              g_level_clear_pending, 0);
    check_i32("next level board has cells", g_game.entity_count >= 1, 1);
    check_i32("next level starts board-entry wipe", g_game_entry_wipe, 1);
    int wipe_frames = 0;
    while (g_game_entry_wipe && wipe_frames < 80) {
        game_update(1);
        game_draw();
        wipe_frames++;
    }
    check_i32("next level board-entry wipe completes", g_game_entry_wipe, 0);
    check_i32("next level board-entry wipe frames", wipe_frames, 39);
}

/* Verify the complete attract/demo screen-action cycle (action 2 board ->
   terminal hold15 -> action 3 cyan/black wipes -> Hall 450 ticks -> action 1
   black wipe -> title 450 ticks -> action 2 board-entry wipes) including the
   150-tick demo modal hold. */
static void test_c_attract_full_cycle(void)
{
    g_case = "c_attract_full_cycle";
    cfg_set_defaults();
    ui_init();
    g_speed_detected = 1;
    g_speed_x = 12;
    g_speed_y = 10;
    nm_seed_rng(0x2468u);
    g_state = ST_MENU;
    ui_enter_menu();
    game_start_demo();
    check_i32("demo starts active", game_attract_active(), 1);
    check_i32("demo starts in board phase", game_attract_phase(), ATTRACT_BOARD);
    check_i32("demo board starts entry wipe", g_game_entry_wipe, 1);
    check_i32("demo entry wipe transition active", gfx_transition_active(), 1);

    int frames = 0;
    while (g_game_entry_wipe && frames < 80) {
        game_update(1);
        game_draw();
        frames++;
    }
    check_i32("demo entry wipe completed", g_game_entry_wipe, 0);
    check_i32("demo entry wipe inactive", gfx_transition_active(), 0);
    check_i32("demo entry wipe frame count", frames, 39);

    /* Board-complete path calls 0x88b2 directly: 15-tick hold, no modal. */
    memset(g_game.cell_value, 0, sizeof(g_game.cell_value));
    board_clear_check_a183();
    check_i32("demo board complete phase", game_attract_phase(), ATTRACT_BOARD_HOLD);
    check_i32("demo board hold timer 15-tick wait", game_attract_timer(),
              orig_ticks_to_60hz(16));
    int hold = 0;
    while (game_attract_phase() == ATTRACT_BOARD_HOLD && hold < 100) {
        game_update(1);
        game_draw();
        hold++;
    }
    check_i32("demo 15-tick wait frames", hold, orig_ticks_to_60hz(16));
    check_i32("demo entered cyan hall wipe",
              game_attract_phase(), ATTRACT_WIPE_HALL_CYAN);
    check_i32("cyan hall wipe active", gfx_transition_active(), 1);
    check_i32("cyan hall wipe frame0 corner", g_fb[0], 11);
    check_i32("cyan hall wipe frame0 centre old", g_fb[100 * SCREEN_W + 160] != 11, 1);

    int wipe_out = 0;
    while (game_attract_phase() == ATTRACT_WIPE_HALL_CYAN && wipe_out < 100) {
        game_update(1);
        game_draw();
        wipe_out++;
    }
    check_i32("cyan hall wipe frames", wipe_out, 19);
    check_i32("demo entered black hall wipe",
              game_attract_phase(), ATTRACT_WIPE_HALL_BLACK);
    check_i32("black hall wipe active", gfx_transition_active(), 1);
    check_i32("black hall wipe frame0 centre revealed",
              g_fb[100 * SCREEN_W + 160], 0);
    check_i32("black hall wipe frame0 corner cyan", g_fb[0], 11);
    wipe_out = 0;
    while (game_attract_phase() == ATTRACT_WIPE_HALL_BLACK && wipe_out < 100) {
        game_update(1);
        game_draw();
        wipe_out++;
    }
    check_i32("black hall wipe frames", wipe_out, 19);
    check_i32("demo entered hall phase", game_attract_phase(), ATTRACT_HALL);
    check_i32("hall timer 450 ticks", game_attract_timer(),
              orig_ticks_to_60hz(450));
    const NmPcx *hall = nm_get_pcx(0x1773);
    check_i32("hall palette applied", hall && memcmp(g_pal, hall->palette, 768) == 0, 1);

    int wait = 0;
    while (game_attract_phase() == ATTRACT_HALL && wait < 1200) {
        game_update(1);
        game_draw();
        wait++;
    }
    check_i32("hall 450-tick hold frames", wait, orig_ticks_to_60hz(450));
    check_i32("demo entered splash cyan wipe",
              game_attract_phase(), ATTRACT_WIPE_SPLASH);
    check_i32("splash cyan wipe active", gfx_transition_active(), 1);
    check_i32("splash cyan wipe frame0 corner cyan", g_fb[0], 11);
    wipe_out = 0;
    while (game_attract_phase() == ATTRACT_WIPE_SPLASH && wipe_out < 100) {
        game_update(1);
        game_draw();
        wipe_out++;
    }
    check_i32("splash cyan wipe frames", wipe_out, 19);
    check_i32("demo entered splash black wipe",
              game_attract_phase(), ATTRACT_WIPE_SPLASH_BLACK);
    check_i32("splash black wipe active", gfx_transition_active(), 1);
    check_i32("splash black wipe frame0 centre black",
              g_fb[100 * SCREEN_W + 160], 0);
    check_i32("splash black wipe frame0 corner cyan", g_fb[0], 11);
    wipe_out = 0;
    while (game_attract_phase() == ATTRACT_WIPE_SPLASH_BLACK && wipe_out < 100) {
        game_update(1);
        game_draw();
        wipe_out++;
    }
    check_i32("splash black wipe frames", wipe_out, 19);
    check_i32("demo entered splash phase", game_attract_phase(), ATTRACT_SPLASH);
    check_i32("splash timer 450 ticks", game_attract_timer(),
              orig_ticks_to_60hz(450));
    const NmPcx *title = nm_get_pcx(0x1775);
    check_i32("title palette applied", title && memcmp(g_pal, title->palette, 768) == 0, 1);
    wait = 0;
    while (game_attract_phase() == ATTRACT_SPLASH && wait < 1200) {
        game_update(1);
        game_draw();
        wait++;
    }
    check_i32("splash 450-tick hold frames", wait, orig_ticks_to_60hz(450));
    check_i32("demo next board board phase",
              game_attract_phase(), ATTRACT_BOARD);
    check_i32("demo next board entry wipe active", g_game_entry_wipe, 1);
    check_i32("demo next board cyan frame0 corner", g_fb[0], 11);
    frames = 0;
    while (g_game_entry_wipe && frames < 80) {
        game_update(1);
        game_draw();
        frames++;
    }
    check_i32("demo next board entry wipe frames", frames, 39);
    check_i32("demo next board active", game_attract_active(), 1);

    /* Wrong/eaten modal path holds the modal 150 original ticks, then runs
       the same 15-tick action-3 hold before the wipes. */
    g_case = "c_attract_feedback_hold";
    game_set_eaten_modal(1, 0);
    game_update(1);
    check_i32("demo modal enters feedback", game_attract_phase(), ATTRACT_FEEDBACK);
    check_i32("demo feedback timer 150 ticks", game_attract_timer(),
              orig_ticks_to_60hz(150));
    int feedback = 0;
    while (game_attract_phase() == ATTRACT_FEEDBACK && feedback < 500) {
        game_update(1);
        game_draw();
        feedback++;
    }
    check_i32("demo feedback hold frames", feedback, orig_ticks_to_60hz(150));
    check_i32("demo modal cleared", game_msg_modal_active(), 0);
    check_i32("demo feedback -> board hold",
              game_attract_phase(), ATTRACT_BOARD_HOLD);
    check_i32("demo post-feedback hold 15-tick wait", game_attract_timer(),
              orig_ticks_to_60hz(16));
    game_attract_stop();
    gfx_transition_cancel();
    g_game_entry_wipe = 0;
    g_game_entry_wipe_fresh = 0;
}

static void test_c_audit_fixes(void)
{
    g_case = "c_audit_fixes";

    /* CPU speed detection threshold (0xc9ad): fast hosts get 8/6 px speeds. */
    g_speed_detected = 0;
    g_speed_x = 12;
    g_speed_y = 10;
    detect_cpu_speed();
    check_i32("fast host CPU speed selects 8/6",
              g_speed_x == 8 && g_speed_y == 6, 1);
    g_speed_x = 12;
    g_speed_y = 10;

    /* mark_cell with cell -1 touches DS:5a3b and event 3. */
    memset(&g_game, 0, sizeof(g_game));
    events_reset();
    mark_cell_a15d(-1);
    check_i32("mark_cell(-1) touches cell29 high byte",
              (g_game.cell_value[NCELLS - 1] & 0x2000) != 0, 1);
    check_i32("mark_cell(-1) raises event 3", event_get(3), 1);

    /* Species cell effects have no dirty/event side effects (0x81de). */
    memset(&g_game, 0, sizeof(g_game));
    g_game.entities[1].species = 4; /* assistus clears cell value */
    g_game.entities[1].cell = 0;
    g_game.cell_value[0] = 77;
    g_game.cell_flags[0] = 0x40;
    events_reset();
    species_cell_effect_81de(1);
    check_i32("assistus clears cell value", g_game.cell_value[0], 0);
    check_i32("species effect leaves cell flags", g_game.cell_flags[0], 0x40);
    check_i32("species effect does not raise event 3", event_get(3), 0);

    /* Troggle spawn raises event 5 only when job 5 is first added. */
    memset(&g_game, 0, sizeof(g_game));
    jobs_reset();
    events_reset();
    troggle_spawn_init_8416(1);
    check_i32("first troggle spawn creates job5", job_find(5) != NULL, 1);
    check_i32("first troggle spawn raises event5", event_get(5), 1);
    set_event(5, 0);
    troggle_spawn_init_8416(2);
    check_i32("second troggle spawn keeps job5", job_find(5) != NULL, 1);
    check_i32("second troggle spawn does not raise event5",
              event_get(5), 0);
    jobs_reset();
    events_reset();

    /* Job handler 3 raises event 5 rather than clearing it (0x9917). */
    job_add(5, 3, 0, 2, 1, 1, 0);
    scheduler_tick();
    check_i32("job5 completion raises event5", event_get(5), 1);
    check_i32("job5 completion removes job", job_find(5) == NULL, 1);

    /* Score over 1,000,000 is not clamped in add_score (0x7e7a). */
    memset(&g_game, 0, sizeof(g_game));
    g_game.level = 1;
    g_game.score = 999996u;
    add_score_original();
    check_i32("score not clamped by add_score", g_game.score, 1000001u);
    check_i32("perfect score enters game over", g_game.game_over, 1);
    g_game.selected_mode = 0;
    ui_enter_name_entry();
    check_i32("name entry clamps score to 1,000,000", g_game.score, 1000000u);
    g_state = ST_TITLE;
}

int main(int argc, char **argv)
{
    const char *exe = (argc > 1) ? argv[1] : NM_ORIGINAL_EXE;
    g_vm = orig_vm_open(exe);
    if (!g_vm) {
        fprintf(stderr, "Unable to load original executable: %s\n", exe);
        return 2;
    }
    test_scene_vm_render_timing_audio();
    orig_vm_close(g_vm);
    g_vm = orig_vm_open(exe);
    if (!g_vm) {
        fprintf(stderr, "Unable to reload original executable: %s\n", exe);
        return 2;
    }
    test_cutscene_setup_teardown_timing_audio();
    orig_vm_close(g_vm);
    g_vm = NULL;
    test_c_transition_integration();
    test_c_level_clear_cartoon_cycle();
    test_c_attract_full_cycle();
    test_c_audit_fixes();
    if (g_failures) {
        fprintf(stderr, "%d/%d checks failed\n", g_failures, g_checks);
        return 1;
    }
    printf("cutscene tests ok: %d checks matched original binary\n", g_checks);
    return 0;
}
