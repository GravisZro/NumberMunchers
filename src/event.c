#include "event.h"

static int g_event_flag[8];
static int g_input_queue[16];
static int g_q_head, g_q_tail, g_q_count;

void input_clear(void) { g_q_head = g_q_tail = g_q_count = 0; }

void input_push(int key) {
    if (g_q_count >= 10) return;
    g_input_queue[g_q_tail] = key;
    g_q_tail = (g_q_tail + 1) % 10;
    g_q_count++;
    g_event_flag[1] = 1;
}

int input_peek(void) {
    if (g_q_count == 0) return 0;
    return g_input_queue[g_q_head];
}

int input_pop(void) {
    if (g_q_count == 0) return 0;
    int k = g_input_queue[g_q_head];
    g_q_head = (g_q_head + 1) % 10;
    g_q_count--;
    g_event_flag[1] = (g_q_count != 0);
    return k;
}

void set_event(int idx, int val) {
    if (idx >= 0 && idx < 8) g_event_flag[idx] = val;
}

int event_get(int idx) {
    return (idx >= 0 && idx < 8) ? g_event_flag[idx] : 0;
}

void event_sync_input_flag(void) {
    g_event_flag[1] = (g_q_count != 0);
}

void events_reset(void) {
    for (int i = 0; i < 8; i++) g_event_flag[i] = 0;
    input_clear();
}
