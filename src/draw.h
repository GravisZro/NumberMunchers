#ifndef NM_DRAW_H
#define NM_DRAW_H

#include "scene.h"

void scene_reset_surface(void);
void scene_apply_paint_events(const SceneScript *scene, int scene_image);
void draw_reset_modal_cache(void);

#endif
