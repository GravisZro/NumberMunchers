#include "scene.h"
#include <stdlib.h>
#include <string.h>

static uint16_t word(const uint8_t *d, size_t pos) {
    return (uint16_t)((uint16_t)d[pos] | ((uint16_t)d[pos + 1] << 8));
}
static int16_t sword(const uint8_t *d, size_t pos) {
    return (int16_t)word(d, pos);
}
static int avail(const SceneScript *s, size_t pos, size_t len) {
    return s->script && pos <= s->script_size && len <= s->script_size - pos;
}
static void actor_set(SceneActor *a, const SceneActor *b) { *a = *b; }

static int grow_actors(SceneActor **arr, int *cap, int need) {
    if (need <= *cap) return 1;
    int nc = *cap ? *cap * 2 : 32;
    while (nc < need) nc *= 2;
    SceneActor *p = (SceneActor *)realloc(*arr, (size_t)nc * sizeof(SceneActor));
    if (!p) return 0;
    *arr = p; *cap = nc;
    return 1;
}
static int grow_callbacks(SceneScript *s, int need) {
    if (need <= s->callback_cap) return 1;
    int nc = s->callback_cap ? s->callback_cap * 2 : 32;
    while (nc < need) nc *= 2;
    uint16_t *p = (uint16_t *)realloc(s->callbacks, (size_t)nc * sizeof(uint16_t));
    if (!p) return 0;
    s->callbacks = p; s->callback_cap = nc;
    return 1;
}
static void push_callback(SceneScript *s, uint16_t v) {
    if (grow_callbacks(s, s->callback_count + 1))
        s->callbacks[s->callback_count++] = v;
}
void scene_init(SceneScript *s) {
    memset(s, 0, sizeof(*s));
}

void scene_free(SceneScript *s) {
    free(s->actors);
    free(s->callbacks);
    memset(s, 0, sizeof(*s));
}

int scene_load(SceneScript *s, const uint8_t *data, size_t size,
               const uint16_t *thread_order, int order_count) {
    if (!s) return 0;
    free(s->actors); free(s->callbacks);
    memset(s, 0, sizeof(*s));
    s->script = data;
    s->script_size = size;
    if (!data || size < 2) return 0;
    uint16_t thread_count = word(data, 0);
    size_t table_size = 2u + (size_t)thread_count * 4u;
    if (thread_count == 0 || !avail(s, 0, table_size)) return 0;
    for (int k = 0; k < order_count && k < 16; k++) {
        uint16_t ti = thread_order[k];
        if (ti >= thread_count) return 0;
        size_t tp = 2u + (size_t)ti * 4u;
        uint32_t off = (uint32_t)word(data, tp) | ((uint32_t)word(data, tp + 2) << 16);
        if (off < table_size || !avail(s, off, 2)) return 0;
        SceneThread *t = &s->threads[s->thread_count++];
        memset(t, 0, sizeof(*t));
        t->actor.thread = ti;
        t->position = off;
        t->loop_position = (size_t)-1;
    }
    if (!s->thread_count) return 0;
    s->valid = 1;
    if (!grow_actors(&s->actors, &s->actor_cap, s->thread_count)) { s->valid = 0; return 0; }
    for (int i = 0; i < s->thread_count; i++) s->actors[i] = s->threads[i].actor;
    s->actor_count = s->thread_count;
    return 1;
}

static void advance_movement(SceneThread *t) {
    if (t->movement_step >= t->movement_steps || t->movement_steps <= 0) return;
    t->movement_step++;
    t->movement_fixed_x = (int32_t)((uint32_t)t->movement_fixed_x + (uint32_t)t->movement_increment_x);
    t->movement_fixed_y = (int32_t)((uint32_t)t->movement_fixed_y + (uint32_t)t->movement_increment_y);
    uint32_t rx = (uint32_t)t->movement_fixed_x + 0x8000u;
    uint32_t ry = (uint32_t)t->movement_fixed_y + 0x8000u;
    t->actor.x = (int)(int16_t)(rx >> 16);
    t->actor.y = (int)(int16_t)(ry >> 16);
    t->dirty = 1;
}

static int execute_thread(SceneScript *s, SceneThread *t) {
    for (int commands = 0; commands < 4096; commands++) {
        if (!avail(s, t->position, 2)) return 0;
        uint8_t len = s->script[t->position];
        uint8_t op = s->script[t->position + 1];
        if (len < 2 || !avail(s, t->position, len)) return 0;
        size_t p = t->position + 2;
        switch (op) {
        case 0x00:
            /* Original command interpreter treats opcode 0 as a no-op/advance. */
            t->position += len;
            break;
        case 0x01:
            if (len != 4) return 0;
            t->position += len;
            t->wait_ticks = word(s->script, p);
            if (t->wait_ticks != 0) return 1;
            break;
        case 0x02:
        case 0x03: {
            if (len != 8) return 0;
            int duration = word(s->script, p);
            int x = sword(s->script, p + 2);
            int y = sword(s->script, p + 4);
            t->position += len;
            t->movement_start_x = t->actor.x;
            t->movement_start_y = t->actor.y;
            t->movement_target_x = op == 0x03 ? x : t->actor.x + x;
            t->movement_target_y = op == 0x03 ? y : t->actor.y + y;
            t->movement_steps = duration;
            t->movement_step = 0;
            if (duration == 0) {
                t->actor.x = t->movement_target_x;
                t->actor.y = t->movement_target_y;
                /* 0x6b15..0x6bfd: zero-duration movement still updates the
                   bounding rectangle and marks the thread dirty. */
                t->dirty = 1;
                break;
            }
            t->movement_fixed_x = (int32_t)(t->actor.x * 65536);
            t->movement_fixed_y = (int32_t)(t->actor.y * 65536);
            t->movement_increment_x = (int32_t)(((int64_t)(t->movement_target_x - t->actor.x) * 65536) / duration);
            t->movement_increment_y = (int32_t)(((int64_t)(t->movement_target_y - t->actor.y) * 65536) / duration);
            advance_movement(t);
            t->wait_ticks = duration;
            return 1;
        }
        case 0x04:
            if (len != 4) return 0;
            t->actor.frame = word(s->script, p);
            if (s->frame_count > 0) {
                t->actor.frame %= s->frame_count;
                if (t->actor.frame < 0) t->actor.frame += s->frame_count;
            }
            t->dirty = 1;
            t->position += len;
            break;
        case 0x05:
            if (len != 2) return 0;
            t->actor.frame++;
            if (s->frame_count > 0 && t->actor.frame >= s->frame_count)
                t->actor.frame = 0;
            t->dirty = 1;
            t->position += len;
            break;
        case 0x06:
            if (len != 2) return 0;
            t->actor.frame--;
            if (s->frame_count > 0 && t->actor.frame < 0)
                t->actor.frame = s->frame_count - 1;
            t->dirty = 1;
            t->position += len;
            break;
        case 0x07: {
            if (len != 8) return 0;
            uint16_t rewind = word(s->script, p + 4);
            if (t->loop_position != t->position || t->loop_remaining == 0) {
                /* 0x6c4e: first encounter (or zero state) loads count and
                   always rewinds, even when the loaded count is zero. */
                t->loop_position = t->position;
                t->loop_remaining = word(s->script, p);
                if (rewind > t->position) return 0;
                t->position -= rewind;
            } else {
                t->loop_remaining--;
                if (t->loop_remaining != 0) {
                    if (rewind > t->position) return 0;
                    t->position -= rewind;
                } else {
                    t->position += len;
                    t->loop_position = (size_t)-1;
                }
            }
            break;
        }
        case 0x08:
            if (len != 2) return 0;
            t->actor.visible = 0;
            t->dirty = 1;
            t->position += len;
            break;
        case 0x09:
            if (len != 2) return 0;
            t->actor.visible = 1;
            t->dirty = 1;
            t->position += len;
            break;
        case 0x0a:
            if (len != 4) return 0;
            s->signal = word(s->script, p);
            t->position += len;
            break;
        case 0x0b:
            if (len != 4) return 0;
            if (s->signal != word(s->script, p)) return 1;
            t->position += len;
            break;
        case 0x0c:
            if (len != 4) return 0;
            t->actor.layer = word(s->script, p);
            t->dirty = 1;
            t->position += len;
            break;
        case 0x0d:
            if (len != 4) return 0;
            push_callback(s, word(s->script, p));
            t->position += len;
            break;
        case 0x0e:
            /* 0x6da3: clear both current and previous visible flags. Rather
               than erasing its rectangle, the actor is simply left stamped in
               the retained scene surface exactly like the original. */
            if (len != 2) return 0;
            t->previous_actor.visible = 0;
            t->actor.visible = 0;
            t->dirty = 1;
            t->position += len;
            break;
        case 0xfe:
            if (len != 4) return 0;
            /* 0x6dbf: only invokes actor+0x90 callback when installed; the
               shipped scripts never install one and null callback does not
               request a repaint. */
            t->position += len;
            break;
        case 0xff:
            if (len != 2) return 0;
            t->actor.ended = 1;
            return 1;
        default:
            return 0;
        }
    }
    return 0;
}

void scene_tick(SceneScript *s) {
    if (!s || !s->valid) return;
    s->callback_count = 0;
    s->event_count = 0;
    for (int i = 0; i < s->thread_count; i++) {
        SceneThread *t = &s->threads[i];
        t->previous_actor = t->actor;
        t->dirty = 0;
        if (!t->actor.ended) {
            int run = 1;
            if (t->wait_ticks > 0) {
                advance_movement(t);
                --t->wait_ticks;
                if (t->wait_ticks > 0) run = 0;
            }
            if (run) {
                if (!execute_thread(s, t)) {
                    s->valid = 0;
                }
            }
        }
        if (s->event_count < 16) {
            ScenePaintEvent *ev = &s->events[s->event_count++];
            ev->previous_actor = t->previous_actor;
            ev->actor = t->actor;
            ev->actor_index = i;
            ev->dirty = t->dirty;
        }
        if (!s->valid) break;
    }
    for (int i = 0; i < s->thread_count; i++) {
        s->actors[i] = s->threads[i].actor;
        s->previous_actors[i] = s->threads[i].previous_actor;
    }
    /* Opcode 0x0c stores actor+0x30, but the original scene painter never
       reads it; keep script thread order (the linked-list draw order is the
       reverse of this array). */
    s->actor_count = s->thread_count;
    s->finished = s->valid && s->thread_count > 0;
    for (int i = 0; i < s->thread_count; i++)
        if (!s->threads[i].actor.ended) { s->finished = 0; break; }
}
