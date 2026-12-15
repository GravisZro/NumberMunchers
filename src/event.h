#ifndef NM_EVENT_H
#define NM_EVENT_H

void input_clear(void);
void input_push(int key);
int  input_peek(void);
int  input_pop(void);
void set_event(int idx, int val);
int  event_get(int idx);
void event_sync_input_flag(void);
void events_reset(void);

#endif
