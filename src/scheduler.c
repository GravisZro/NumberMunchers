#include "scheduler.h"
#include "game_internal.h"
#include "event.h"
#include "troggle.h"
#include <string.h>

#define NJOBS 16
static Job g_jobs[NJOBS];

Job *job_find(int id) {
    for (int i = 0; i < NJOBS; i++)
        if (g_jobs[i].active && g_jobs[i].id == id) return &g_jobs[i];
    return NULL;
}
Job *job_add(int id, int handler, int arg, int mask, int reload, int count, int extra) {
    Job *e = job_find(id);
    if (e) { e->handler = handler; e->arg = arg; e->event_mask = mask;
             e->reload = reload; e->count = count; e->extra = extra; return e; }
    for (int i = 0; i < NJOBS; i++) {
        if (!g_jobs[i].active) {
            g_jobs[i].active = 1;
            g_jobs[i].id = id;
            g_jobs[i].handler = handler;
            g_jobs[i].arg = arg;
            g_jobs[i].event_mask = mask;
            g_jobs[i].reload = reload;
            g_jobs[i].count = count;
            g_jobs[i].extra = extra;
            return &g_jobs[i];
        }
    }
    return NULL;
}
void job_remove(int id) {
    Job *e = job_find(id);
    if (e) e->active = 0;
}
void jobs_reset(void) { memset(g_jobs, 0, sizeof(g_jobs)); }

/* 0x893c: read current job's extra dword */
int current_job_extra(int id) {
    Job *j = job_find(id);
    return j ? j->extra : 0;
}
void set_job_extra(int id, int v) {
    Job *j = job_find(id);
    if (j) j->extra = v;
}

/* Run one original scheduler tick. */
void scheduler_tick(void) {
    event_sync_input_flag();
    int mask = 3; /* bit1 (event/input wake) + bit2 (timer) */
    for (int i = 0; i < NJOBS; i++) {
        Job *j = &g_jobs[i];
        if (!j->active) continue;
        int trig = 0;
        if (j->event_mask == 1) {
            int idx = j->reload & 0xffff;
            if (idx >= 0 && idx < 8 && event_get(idx)) trig = 1;
        } else if (j->event_mask == 2) {
            j->count--;
            if (j->count <= 0) {
                j->count = j->reload;
                trig = 1;
            }
        } else if (j->event_mask & mask) {
            trig = 1;
        }
        if (!trig) continue;
        int id = j->id;
        int handler = j->handler;
        switch (handler) {
        case 1:
            if (id >= 1 && id <= 3) troggle_handler_9e8a(id);
            break;
        case 2:
            if (id == 4) muncher_handler_944d();
            break;
        case 3:
            set_event(5, 0);
            game_set_hide_level(0);
            job_remove(id);
            break;
        case 4:
            game_set_icon_state(2);
            set_event(6, 1);
            job_remove(id);
            break;
        case 5:
            if (id == 7) attract_controller_85c1();
            break;
        case 6:
            if (id >= 12 && id <= 13) safe_zone_handler_9937(id - 12);
            break;
        default:
            break;
        }
    }
}
