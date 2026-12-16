/* Oracle test for the original resident sound wrapper (0x10d2b): execute the
   DOS routine under Unicorn with the sequencer entry 0x0:0x930 and the delay
   helper 0x2617:2 replaced by logging stubs, and compare every accepted stream
   submission/delay plus option flags with the C sound_event dispatcher. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "orig_vm.h"
#include "../src/sound.h"

#ifndef NM_ORIGINAL_EXE
#define NM_ORIGINAL_EXE "re/work/NM_UNP.EXE"
#endif

#define DS_EFFECTS_ON   0x586au
#define DS_MUSIC_ON     0x61b8u
#define DS_PRESENT      0x61bau
#define DS_SCENE_ACTIVE 0x138au

#define ORIG_STREAM_COUNT 0x7a00u
#define ORIG_STREAM_BUF   0x7a02u
#define ORIG_DELAY_COUNT  0x7b00u
#define ORIG_DELAY_BUF    0x7b02u

static OrigVm *g_vm;
static int g_checks, g_failures;
static char g_case[96];

static int c_streams[64], c_delays[64], c_nstream, c_ndelay;

static void c_observer(int stream, int delay_ms, int kind)
{
    (void)kind;
    if (c_nstream < 64) c_streams[c_nstream++] = stream;
    if (delay_ms > 0 && c_ndelay < 64) c_delays[c_ndelay++] = delay_ms;
}

static void check_i32(const char *what, int got, int want)
{
    g_checks++;
    if (got != want) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] %s: got %d, expected %d\n",
                g_case, what, got, want);
    }
}

static void setup_vm(void)
{
    g_vm = orig_vm_open(NM_ORIGINAL_EXE);
    if (!g_vm) {
        fprintf(stderr, "Unable to load original executable: %s\n",
                NM_ORIGINAL_EXE);
        exit(2);
    }

    /* 0x0:0x930 sequencer entry (linear 0x930): log stream word to DS:7a02. */
    static const uint8_t seq_log[] = {
        0x55, 0x89, 0xe5,                   /* push bp; mov bp,sp */
        0x53, 0x50,                         /* push bx; push ax */
        0x8b, 0x1e, 0x00, 0x7a,             /* mov bx,[0x7a00] */
        0x83, 0x06, 0x00, 0x7a, 0x01,       /* inc word [0x7a00] */
        0xd1, 0xe3,                         /* shl bx,1 */
        0x8b, 0x46, 0x06,                   /* mov ax,[bp+6] */
        0x89, 0x87, 0x02, 0x7a,             /* mov [bx+0x7a02],ax */
        0x58, 0x5b, 0x5d, 0xcb              /* pop ax; pop bx; pop bp; retf */
    };
    orig_vm_write(g_vm, 0x930u, seq_log, sizeof(seq_log));

    /* 0x2617:2 delay(ms) (linear 0x26172): log delay word to DS:7b02. */
    static const uint8_t delay_log[] = {
        0x55, 0x89, 0xe5,
        0x53, 0x50,
        0x8b, 0x1e, 0x00, 0x7b,
        0x83, 0x06, 0x00, 0x7b, 0x01,
        0xd1, 0xe3,
        0x8b, 0x46, 0x06,
        0x89, 0x87, 0x02, 0x7b,
        0x58, 0x5b, 0x5d, 0xca, 0x02, 0x00
    };
    orig_vm_write(g_vm, 0x26172u, delay_log, sizeof(delay_log));
}

static int orig_stream_count(void)
{
    return (int)orig_vm_ds16(g_vm, ORIG_STREAM_COUNT);
}
static int orig_stream_at(int i)
{
    return (int16_t)orig_vm_ds16(g_vm, (uint16_t)(ORIG_STREAM_BUF + i * 2));
}
static int orig_delay_count(void)
{
    return (int)orig_vm_ds16(g_vm, ORIG_DELAY_COUNT);
}
static int orig_delay_at(int i)
{
    return (int16_t)orig_vm_ds16(g_vm, (uint16_t)(ORIG_DELAY_BUF + i * 2));
}

typedef struct {
    int effects, music, speaker, present, scene;
} SoundState;

static void set_states(const SoundState *st)
{
    g_sound_enabled = st->effects;
    g_music_enabled = st->music;
    g_speaker_effects = st->speaker;
    g_sound_driver_ok = st->present;
    sound_set_adli_bank(11);
    sound_set_scene_bank_active(st->scene);

    orig_vm_ds_write16(g_vm, DS_EFFECTS_ON, (uint16_t)st->effects);
    orig_vm_ds_write16(g_vm, DS_MUSIC_ON, (uint16_t)st->music);
    orig_vm_ds_write8(g_vm, DS_PRESENT, (uint8_t)st->present);
    orig_vm_ds_write8(g_vm, DS_SCENE_ACTIVE, (uint8_t)st->scene);
    /* CS:3ae active device: 0 = PC speaker, nonzero = AdLib/OPL. */
    orig_vm_write8(g_vm, 0x3aeu, (uint8_t)(st->speaker ? 0 : 1));
}

static void check_event(const SoundState *before, int event)
{
    snprintf(g_case, sizeof(g_case),
             "e%d_%d%d%d%d%d", event, before->effects, before->music,
             before->speaker, before->present, before->scene);
    set_states(before);
    orig_vm_ds_write16(g_vm, ORIG_STREAM_COUNT, 0);
    orig_vm_ds_write16(g_vm, ORIG_DELAY_COUNT, 0);
    c_nstream = c_ndelay = 0;

    uint16_t arg = (uint16_t)event;
    if (orig_vm_call(g_vm, 0x10d2u, 0x000bu, &arg, 1, NULL, NULL) != 0) {
        g_failures++;
        fprintf(stderr, "FAIL [%s] original wrapper call failed\n", g_case);
        return;
    }
    int o_streams = orig_stream_count();
    int o_delays = orig_delay_count();
    int o_effects = orig_vm_ds16(g_vm, DS_EFFECTS_ON) != 0;
    int o_music = orig_vm_ds16(g_vm, DS_MUSIC_ON) != 0;

    /* Original state for the C call starts from the same pre-event values. */
    set_states(before);
    sound_event(event);

    check_i32("stream count", c_nstream, o_streams);
    for (int i = 0; i < o_streams && i < c_nstream; i++)
        check_i32("stream id", c_streams[i], orig_stream_at(i));
    check_i32("delay count", c_ndelay, o_delays);
    for (int i = 0; i < o_delays && i < c_ndelay; i++)
        check_i32("delay ms", c_delays[i], orig_delay_at(i));
    check_i32("effects flag after", g_sound_enabled, o_effects);
    check_i32("music flag after", g_music_enabled, o_music);
}

int main(int argc, char **argv)
{
    const char *exe = (argc > 1) ? argv[1] : NM_ORIGINAL_EXE;
    (void)exe;
    setup_vm();
    sound_init();
    sound_set_event_observer(c_observer);

    static const SoundState states[] = {
        { 1, 1, 0, 1, 0 },
        { 0, 1, 0, 1, 0 },
        { 1, 0, 0, 1, 0 },
        { 1, 1, 1, 1, 0 },
        { 1, 1, 0, 1, 1 },
        { 0, 1, 0, 1, 1 },
        { 1, 1, 1, 1, 1 },
        { 0, 0, 1, 1, 1 }
    };
    static const int events[] = {
        0x3e8, 0x3e8, 0x3e9, 0x3e9, 0x90, 0xa6,
        3, 7, 15, 4, 12, 0x80, 0x90, 0xa6
    };
    for (size_t si = 0; si < sizeof(states) / sizeof(states[0]); si++) {
        for (size_t ei = 0; ei < sizeof(events) / sizeof(events[0]); ei++) {
            /* Test each event independently from the state as well as the
               toggle semantics when starting from both flag values. */
            check_event(&states[si], events[ei]);
        }
    }

    /* Also exercise persistent toggle sequences for every state. */
    for (size_t si = 0; si < sizeof(states) / sizeof(states[0]); si++) {
        SoundState st = states[si];
        for (size_t ei = 0; ei < sizeof(events) / sizeof(events[0]); ei++) {
            check_event(&st, events[ei]);
            int o_eff = orig_vm_ds16(g_vm, DS_EFFECTS_ON) != 0;
            int o_mus = orig_vm_ds16(g_vm, DS_MUSIC_ON) != 0;
            st.effects = o_eff;
            st.music = o_mus;
        }
    }

    sound_set_event_observer(NULL);
    orig_vm_close(g_vm);
    g_vm = NULL;
    if (g_failures) {
        fprintf(stderr, "%d/%d checks failed\n", g_failures, g_checks);
        return 1;
    }
    printf("sound wrapper tests ok: %d checks matched original 0x10d2b\n",
           g_checks);
    return 0;
}
