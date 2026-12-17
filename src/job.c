#include "job.h"
#include "event.h"
#include <string.h>

static Job g_jobs[NM_JOB_COUNT];

Job *job_slot(int index) {
    if (index < 0 || index >= NM_JOB_COUNT) return 0;
    return &g_jobs[index];
}

Job *job_find(int id) {
    for (int i = 0; i < NM_JOB_COUNT; i++)
        if (g_jobs[i].active && g_jobs[i].id == id) return &g_jobs[i];
    return NULL;
}
Job *job_add(int id, int handler, int arg, int mask, int reload, int count, int extra) {
    Job *e = job_find(id);
    if (e) { e->handler = handler; e->arg = arg; e->event_mask = mask;
             e->reload = reload; e->count = count; e->extra = extra; return e; }
    for (int i = 0; i < NM_JOB_COUNT; i++) {
        if (!g_jobs[i].active) {
            g_jobs[i].active = 1;
            g_jobs[i].id = id;
            g_jobs[i].handler = handler;
            g_jobs[i].arg = arg;
            g_jobs[i].event_mask = mask;
            g_jobs[i].reload = reload;
            g_jobs[i].count = count;
            g_jobs[i].extra = extra;
            if (mask == 1) event_arm_pending();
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
