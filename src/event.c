#include "event.h"

static int g_event_flag[8];
static int g_input_queue[16];
static int g_q_head, g_q_tail, g_q_count;
static int g_input_pending;

void input_clear(void) {
    g_q_head = g_q_tail = g_q_count = 0;
    g_input_pending = 0;
}

void input_push(int key) {
    /* Original ring buffer reserves one slot: at most 9 pending keys. */
    if (g_q_count >= 9) return;
    g_input_queue[g_q_tail] = key;
    g_q_tail = (g_q_tail + 1) % 10;
    g_q_count++;
    /* Original pPushKey (0x1674e) also sets the scheduler pending word
       DS:0x2bf2 so the next service call runs an event-mask job pass even
       when no public PIT tick has elapsed. */
    g_input_pending = 1;
}

int input_take_pending(void) {
    int p = g_input_pending;
    g_input_pending = 0;
    return p;
}

int input_peek(void) {
    if (g_q_count == 0) return 0;
    return g_input_queue[g_q_head];
}

int input_has_key(void) { return g_q_count != 0; }

int input_pop(void) {
    if (g_q_count == 0) return 0;
    int k = g_input_queue[g_q_head];
    g_q_head = (g_q_head + 1) % 10;
    g_q_count--;
    /* pPopKey (0x168ac) re-arms the scheduler pending word while keys remain. */
    if (g_q_count != 0) g_input_pending = 1;
    return k;
}

void event_arm_pending(void) { g_input_pending = 1; }

void set_event(int idx, int val) {
    if (idx < 0 || idx >= 8) return;
    /* Event[1] at DS:2BFE is physically the input queue count word. */
    if (idx == 1) g_q_count = val & 0xffff;
    else g_event_flag[idx] = val;
    /* pSetEvent (0x16963) sets DS:2bf2 for any nonzero event value. */
    if (val != 0) g_input_pending = 1;
}

int event_get(int idx) {
    if (idx == 1) return g_q_count;
    return (idx >= 0 && idx < 8) ? g_event_flag[idx] : 0;
}

void event_sync_input_flag(void) {
    /* Event[1] aliases the queue count directly; no separate bit to sync. */
}

void events_reset(void) {
    for (int i = 0; i < 8; i++) g_event_flag[i] = 0;
    input_clear();
}
