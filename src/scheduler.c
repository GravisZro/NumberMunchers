#include "scheduler.h"
#include "job.h"
#include "game.h"
#include "event.h"
#include "troggle.h"
#include "attract.h"

static void run_job(int id, int handler) {
    switch (handler) {
    case 1:
        if (id >= 1 && id <= 3) troggle_handler_9e8a(id);
        break;
    case 2:
        if (id == 4) muncher_handler_944d();
        break;
    case 3:
        set_event(5, 1); /* 0x9917 */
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

/* Event-mask-only scheduler pass corresponding to original pDoJobs(1) when
   only the keyboard pending flag triggered it (no public PIT tick elapsed).
   Only jobs with event_mask 1 can match mask bit 0; timer jobs (mask 2) are
   left untouched. */
void scheduler_event_tick(void) {
    event_sync_input_flag();
    for (int i = 0; i < NM_JOB_COUNT; i++) {
        Job *j = job_slot(i);
        if (!j || !j->active) continue;
        if (j->event_mask != 1) continue;
        int idx = j->reload & 0xffff;
        if (idx < 0 || idx >= 8 || !event_get(idx)) continue;
        run_job(j->id, j->handler);
    }
}

/* Run one original public PIT scheduler tick (pDoJobs mask includes both the
   event bit and the timer tick bit). */
void scheduler_tick(void) {
    event_sync_input_flag();
    int mask = 3; /* bit1 (event/input wake) + bit2 (timer) */
    for (int i = 0; i < NM_JOB_COUNT; i++) {
        Job *j = job_slot(i);
        if (!j || !j->active) continue;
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
        run_job(id, handler);
    }
}
