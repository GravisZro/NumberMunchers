#ifndef NM_SCENE_H
#define NM_SCENE_H
#include <stddef.h>
#include <stdint.h>

typedef struct {
    int thread;
    int frame;
    int x, y;
    int layer;
    int visible;
    int ended;
} SceneActor;

typedef struct {
    SceneActor actor;
    SceneActor previous_actor;
    size_t position;
    int dirty;
    int detached;
    int wait_ticks;
    int movement_step;
    int movement_steps;
    int movement_start_x, movement_start_y;
    int movement_target_x, movement_target_y;
    int32_t movement_fixed_x, movement_fixed_y;
    int32_t movement_increment_x, movement_increment_y;
    size_t loop_position;
    uint16_t loop_remaining;
} SceneThread;

typedef struct {
    SceneActor previous_actor;
    SceneActor actor;
    int dirty;
    int detached;
} ScenePaintEvent;

typedef struct {
    SceneActor *actors;
    int actor_count, actor_cap;
    SceneActor *baked;
    int baked_count, baked_cap;
    uint16_t *callbacks;
    int callback_count, callback_cap;
    ScenePaintEvent events[16];
    int event_count;
    SceneThread threads[16];
    int thread_count;
    const uint8_t *script;
    size_t script_size;
    int frame_count;     /* BTMP frame count for the active scene sheet */
    uint16_t signal;
    int valid;
    int finished;
} SceneScript;

void scene_init(SceneScript *s);
void scene_free(SceneScript *s);
int scene_load(SceneScript *s, const uint8_t *data, size_t size,
               const uint16_t *thread_order, int order_count);
void scene_tick(SceneScript *s);

#endif
