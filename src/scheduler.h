#ifndef NM_SCHEDULER_H
#define NM_SCHEDULER_H

typedef struct {
    int active;
    int id;
    int handler;
    int arg;
    int event_mask;
    int reload;
    int count;
    int extra;
} Job;

Job *job_find(int id);
Job *job_add(int id, int handler, int arg, int mask, int reload, int count,
             int extra);
void job_remove(int id);
void jobs_reset(void);
int  current_job_extra(int id);
void set_job_extra(int id, int v);
void scheduler_tick(void);

#endif
