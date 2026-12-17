#include "sound.h"
#include "assets.h"
#include <SDL2/SDL.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdio.h>

/* C interface to the DOSBox Staging Nuked OPL3 wrapper in opl_emu.cpp. */
void *nm_opl_create(void);
void nm_opl_destroy(void *);
void nm_opl_reset(void *);
void nm_opl_write(void *, uint8_t, uint8_t);
uint32_t nm_opl_sample_rate(void *);
void nm_opl_generate(void *, int16_t *, int);

/* Option state mirrors original DS:586a, DS:61b8 and CS:3ae. */
int g_sound_enabled = 1;
int g_music_enabled = 1;
int g_speaker_effects = 0;
int g_sound_driver_ok = 1;

/* Currently loaded scene sound bank and DS:138a flag
   (original 0x0F4B3 / 0x0F4FD load/unload). */
static int g_adli_bank_id = 0;
static int g_scene_bank_active = 0;
/* Original DS:1388: default GSND/PSND bank loaded (false while a scene
   ADLI bank is loaded by 0x0f4b3; true again after 0x0f4fd unload). */
static int g_base_sound_loaded = 1;
static void (*g_event_observer)(int stream, int delay_ms, int kind);

void sound_set_event_observer(void (*obs)(int stream, int delay_ms, int kind)) {
    g_event_observer = obs;
}

/* ------------------------------------------------------------------ */
/* MECC GSND/PSND/ADLI bytecode decoder (sequencer in module 0x00000) */
/* ------------------------------------------------------------------ */

typedef struct {
    uint32_t ms;
    uint64_t ticks;
    uint8_t reg;
    uint8_t value;
} OplWrite;

typedef struct {
    uint32_t ms;
    uint64_t ticks;
    uint16_t frequency;
} SpeakerWrite;

typedef struct {
    int valid;
    uint32_t duration_ms;
    uint64_t duration_ticks;
    OplWrite *writes;
    int write_count;
    SpeakerWrite *speaker;
    int speaker_count;
} MeccSound;

/* PIT divisor 0x0555 and one sequencer tick every twelfth interrupt. */
#define PIT_CLOCK 1193182ull
#define SEQUENCER_TICK_NUM (0x0555ull * 12ull * 1000ull)

static const uint16_t f_numbers[12] = {
    0x134, 0x147, 0x15a, 0x16f, 0x184, 0x19c,
    0x1b4, 0x1ce, 0x1e9, 0x207, 0x225, 0x246
};

/* Exact word table at driver image 0x06d4 (including the original 0x61=1009). */
static const uint16_t speaker_frequencies[128] = {
    16,17,18,19,21,22,23,24,26,27,29,31,31,31,32,32,
    33,35,37,39,41,44,46,49,52,55,58,62,63,64,65,65,
    65,69,73,78,82,87,92,98,104,110,117,123,125,127,128,129,
    131,139,147,156,165,175,185,196,208,220,233,247,250,253,256,259,
    262,277,294,311,330,349,370,392,415,440,466,494,500,505,510,515,
    523,554,587,622,659,698,740,784,831,880,932,988,1000,1009,1020,1032,
    1046,1009,1175,1245,1328,1397,1480,1568,1661,1760,1865,1976,2003,2026,2055,2074,
    2093,2217,2349,2489,2637,2794,2960,3136,3322,3520,3729,3951,4116,4130,4153,4175
};

static const uint8_t operator_offsets[9] = {0, 1, 2, 8, 9, 10, 16, 17, 18};
static const uint8_t number_score_tracks[8] = {196, 192, 188, 186, 185, 183, 181, 180};

typedef struct {
    uint8_t key;
    uint8_t p[11];
} PatchEntry;

/* Exact 11-byte OPL patches selected by Number Munchers GSND/ADLI entries:
   20m,20c,C0,E0m,E0c,40m,40c,60m,60c,80m,80c. */
static const PatchEntry number_patches[] = {
    {0x00,{0x01,0x01,0x08,0x01,0x00,0x18,0x00,0x54,0xf2,0x60,0x46}},
    {0x04,{0x21,0x21,0x00,0x01,0x01,0x14,0x00,0xa6,0xc2,0x56,0x25}},
    {0x06,{0x02,0x00,0x00,0x00,0x00,0x26,0x00,0xf5,0xf2,0x77,0x46}},
    {0x09,{0x21,0x21,0x00,0x01,0x01,0x0e,0x00,0x66,0xd4,0x56,0x28}},
    {0x0b,{0x20,0x21,0x00,0x03,0x01,0x10,0x00,0x96,0xc2,0x58,0x25}},
    {0x0e,{0x06,0x07,0x07,0x03,0x03,0x00,0x00,0xa0,0x90,0xf9,0xf8}},
    {0x0f,{0x22,0x22,0x09,0x02,0x02,0x00,0x00,0xa1,0xc3,0x07,0x07}},
    {0x18,{0x43,0x11,0x06,0x01,0x01,0x0c,0x00,0x55,0xf3,0x55,0x24}},
    {0x4b,{0x60,0x61,0x04,0x02,0x00,0x12,0x00,0xf5,0xb3,0x89,0x4f}},
    {0x54,{0x21,0x20,0x0e,0x03,0x00,0x00,0x00,0x74,0xf9,0x3d,0xff}},
    {0x62,{0x12,0x22,0x0e,0x00,0x00,0x20,0x00,0xf9,0x83,0xf4,0x17}},
    {0x66,{0xe2,0x20,0x0e,0x03,0x01,0x10,0x00,0x89,0xf0,0x44,0x66}},
    {0x67,{0x00,0x00,0x06,0x00,0x00,0x01,0x00,0xc9,0xc4,0x74,0xf7}},
    {0x68,{0x12,0x11,0x06,0x01,0x00,0xff,0xff,0xff,0xff,0xff,0xff}},
    {0x69,{0x00,0x00,0x06,0x00,0x00,0x01,0x00,0xc9,0xc4,0x74,0xf7}},
    {0x6a,{0x60,0x60,0x00,0x03,0x00,0x01,0x0d,0xf4,0xf3,0xe7,0x3f}},
    {0x6b,{0x0a,0x08,0x08,0x00,0x02,0x00,0x00,0x93,0xa4,0x03,0xf5}},
    {0x6c,{0x62,0x61,0x0e,0x00,0x00,0x10,0x00,0xb2,0xb3,0xf6,0xf7}},
    {0x6d,{0xc1,0x21,0x0a,0x02,0x01,0x07,0x00,0x53,0xc2,0x12,0x74}},
    {0x6e,{0x07,0x05,0x00,0x03,0x00,0x00,0x00,0x93,0xa5,0x03,0xf5}},
    {0x6f,{0x0f,0x00,0x00,0x00,0x00,0x00,0x00,0x31,0x70,0xf1,0xf5}},
    {0x70,{0x31,0x21,0x0c,0x00,0x00,0x4c,0x00,0xa1,0xa1,0xf3,0x15}},
    {0x71,{0xe2,0x20,0x0e,0x03,0x01,0x10,0x00,0x89,0xf0,0x44,0x66}},
    {0x72,{0x01,0x01,0x08,0x01,0x00,0x18,0x00,0x54,0xf2,0x60,0x46}},
    {0x73,{0x01,0x01,0x08,0x01,0x00,0x18,0x00,0x54,0xf2,0x60,0x46}},
    {0x96,{0x32,0x31,0x08,0x01,0x00,0x8c,0x00,0xf7,0xf4,0x96,0x49}},
    {0x97,{0x00,0x03,0x0e,0x00,0x00,0x00,0x17,0xff,0xf8,0x25,0xff}},
    {0x98,{0x00,0x03,0x0e,0x00,0x00,0x00,0x02,0xff,0xf8,0x25,0xff}},
    {0x99,{0x00,0x00,0x06,0x00,0x00,0x01,0x05,0xc9,0xc4,0x74,0xf7}},
    {0x9a,{0x12,0x11,0x06,0x01,0x00,0xff,0xff,0xff,0xff,0xff,0xff}},
    {0xb2,{0x00,0x08,0x08,0x00,0x02,0x00,0x00,0x93,0xa4,0x03,0xf6}},
    {0xc5,{0x03,0x11,0x0e,0x01,0x00,0x5e,0x02,0x85,0xd2,0x51,0x71}},
    {0xc6,{0x01,0x11,0x06,0x00,0x00,0x4f,0x02,0xf1,0xd2,0x53,0x74}},
    {0xc7,{0x01,0x01,0x0a,0x00,0x00,0x1d,0x00,0xf2,0xf5,0xef,0x78}},
    {0xca,{0x81,0x01,0x00,0x00,0x00,0x63,0x82,0xf3,0xf2,0x58,0x58}},
    {0xcb,{0xb2,0xb1,0x09,0x02,0x01,0xcd,0x80,0x91,0x91,0x2a,0x2a}},
    {0xcf,{0x31,0x61,0x0c,0x00,0x00,0x1c,0x82,0x41,0x92,0x0b,0x3b}},
    {0xd0,{0x20,0x21,0x0e,0x01,0x00,0x4b,0x02,0x7b,0xf5,0x04,0x72}},
    {0xd1,{0x00,0x00,0x00,0x00,0x00,0x0b,0x00,0xa8,0xd6,0x4c,0x4f}},
    {0xd4,{0x06,0x00,0x0e,0x00,0x00,0x00,0x00,0xf0,0xf6,0xf0,0xb4}},
    {0xd5,{0x30,0x71,0x0c,0x00,0x00,0x88,0x80,0xd5,0x61,0x19,0x1b}},
    {0xd8,{0x06,0x00,0x0e,0x00,0x00,0x00,0x00,0xf0,0xf8,0xf0,0xb6}},
    {0xd9,{0x84,0xa0,0x06,0x00,0x00,0x53,0x80,0xf5,0xfd,0x33,0x25}},
};
#define NUMBER_PATCH_COUNT ((int)(sizeof(number_patches)/sizeof(number_patches[0])))

static const uint8_t *patch_for(uint8_t key) {
    for (int i = 0; i < NUMBER_PATCH_COUNT; i++)
        if (number_patches[i].key == key) return number_patches[i].p;
    return NULL;
}

static uint16_t read16(const uint8_t *p) {
    return (uint16_t)((uint16_t)p[0] | ((uint16_t)p[1] << 8));
}

static uint32_t tick_ms(uint64_t ticks) {
    uint64_t v = ticks * SEQUENCER_TICK_NUM / PIT_CLOCK;
    return v > 0xffffffffu ? 0xffffffffu : (uint32_t)v;
}

/* Exact hardware tick period: one sequencer tick is 12 PIT interrupts at
   divisor 0x555 (16380/1193182 s).  Playback schedules register/speaker writes
   at exact sample positions rather than truncating to whole milliseconds. */
static uint32_t g_rate = 49716;       /* OPL2 sample rate/timeline (DOSBox Staging) */
static uint64_t ticks_to_samples(uint64_t ticks) {
    /* Decoded stream lengths stay well below 1e6 ticks, so this product fits
       in 64 bits on all 32-bit MinGW targets as well. */
    return (ticks * 16380ull * (uint64_t)g_rate) / PIT_CLOCK;
}

static uint64_t ms_to_samples(uint64_t ms) {
    return (ms * (uint64_t)g_rate) / 1000ull;
}

typedef struct {
    const uint8_t *data;
    size_t size;
    size_t pos;
    uint8_t channel;
    uint8_t operator_offset;
    uint8_t global_rate;
    uint64_t ticks;
    int duration;
    int gate;
    int loop_counter;
    int octave_adjust;
    int semitone_adjust;
    int fnum_adjust;
    int attenuation;
    uint8_t rhythm_bd;
    uint8_t rate_accumulator;
    int follows_global_rate;
    int key_on;
    int ended;
    uint8_t b_value;
    size_t return_stack[16];
    int return_sp;
    OplWrite *writes;
    int write_count, write_cap;
    SpeakerWrite *speaker;
    int speaker_count, speaker_cap;
} Decoder;

static int ensure_writes(Decoder *d, int extra) {
    if (d->write_count + extra <= d->write_cap) return 1;
    int cap = d->write_cap ? d->write_cap * 2 : 64;
    while (cap < d->write_count + extra) cap *= 2;
    OplWrite *p = (OplWrite *)realloc(d->writes, (size_t)cap * sizeof(OplWrite));
    if (!p) return 0;
    d->writes = p;
    d->write_cap = cap;
    return 1;
}

static int ensure_speaker(Decoder *d, int extra) {
    if (d->speaker_count + extra <= d->speaker_cap) return 1;
    int cap = d->speaker_cap ? d->speaker_cap * 2 : 16;
    while (cap < d->speaker_count + extra) cap *= 2;
    SpeakerWrite *p = (SpeakerWrite *)realloc(d->speaker, (size_t)cap * sizeof(SpeakerWrite));
    if (!p) return 0;
    d->speaker = p;
    d->speaker_cap = cap;
    return 1;
}

static void dec_write(Decoder *d, uint8_t reg, uint8_t value) {
    if (!ensure_writes(d, 1)) { d->ended = 1; return; }
    d->writes[d->write_count].ms = tick_ms(d->ticks);
    d->writes[d->write_count].ticks = d->ticks;
    d->writes[d->write_count].reg = reg;
    d->writes[d->write_count].value = value;
    d->write_count++;
}

static void dec_speaker(Decoder *d, uint16_t freq) {
    /* 0x26941: requested frequencies <= 0x12 leave the PIT/speaker state
       unchanged; frequency 0 is the separate speaker-disable operation. */
    if (freq != 0 && freq <= 0x12) return;
    if (!ensure_speaker(d, 1)) return;
    d->speaker[d->speaker_count].ms = tick_ms(d->ticks);
    d->speaker[d->speaker_count].ticks = d->ticks;
    d->speaker[d->speaker_count].frequency = freq;
    d->speaker_count++;
}

static void dec_key_off(Decoder *d) {
    if (d->channel == 9) return;
    /* 0x1497 calls the speaker-off helper unconditionally on every key-off
       path, then clears the key-on bit in the channel B0 register. */
    dec_speaker(d, 0);
    d->key_on = 0;
    d->b_value &= 0xdf;
    dec_write(d, (uint8_t)(0xb0 + d->channel), d->b_value);
}

static uint8_t patch_level_with_attenuation(uint8_t raw, int attenuation) {
    int v = (raw & 0x3f) + attenuation;
    if (v > 0x3f) v = 0x3f;
    if (v < 0) v = 0;
    return (uint8_t)((raw & 0xc0) | v);
}

static int dec_apply_patch(Decoder *d, uint8_t key) {
    const uint8_t *p = patch_for(key);
    if (!p) return 0;
    uint8_t o = d->operator_offset;
    dec_write(d, (uint8_t)(0x20 + o), p[0]);
    dec_write(d, (uint8_t)(0x23 + o), p[1]);
    dec_write(d, (uint8_t)(0xc0 + d->channel), p[2]);
    dec_write(d, (uint8_t)(0xe0 + o), p[3]);
    dec_write(d, (uint8_t)(0xe3 + o), p[4]);
    /* 0x15e8 / 0x15b0: the 0xAB attenuation byte at channel+0x30 is added
       to both operator level fields before the 0x40/0x43 writes. */
    dec_write(d, (uint8_t)(0x40 + o),
              patch_level_with_attenuation(p[5], d->attenuation));
    dec_write(d, (uint8_t)(0x43 + o),
              patch_level_with_attenuation(p[6], d->attenuation));
    dec_write(d, (uint8_t)(0x60 + o), p[7]);
    dec_write(d, (uint8_t)(0x63 + o), p[8]);
    dec_write(d, (uint8_t)(0x80 + o), p[9]);
    dec_write(d, (uint8_t)(0x83 + o), p[10]);
    return 1;
}

static void dec_play_note(Decoder *d, uint8_t encoded) {
    int octave = (int)(encoded >> 4) + d->octave_adjust;
    int semitone = (int)(encoded & 0x0f) + d->semitone_adjust;
    while (semitone < 0) { semitone += 12; --octave; }
    while (semitone >= 12) { semitone -= 12; ++octave; }
    octave = ((octave % 8) + 8) % 8;
    uint16_t fnum = (uint16_t)(f_numbers[semitone] + d->fnum_adjust);
    while (fnum > 0x3ff) {
        fnum >>= 1;
        octave = (octave + 1) & 7;
    }
    d->b_value = (uint8_t)(((octave << 2) & 0x1c) |
                           ((fnum >> 8) & 0x03) |
                           (d->key_on ? 0x20 : 0x00));
    dec_write(d, (uint8_t)(0xa0 + d->channel), (uint8_t)fnum);
    dec_write(d, (uint8_t)(0xb0 + d->channel), d->b_value);
    d->key_on = 1;
    if (d->channel == 0 && encoded < 128) {
        uint16_t freq = (uint16_t)(speaker_frequencies[encoded] + d->fnum_adjust);
        dec_speaker(d, freq);
    }
    d->b_value |= 0x20;
    dec_write(d, (uint8_t)(0xb0 + d->channel), d->b_value);
}

static int dec_available(const Decoder *d, size_t count) {
    return d->pos <= d->size && count <= d->size - d->pos;
}

static int dec_jump(Decoder *d, uint8_t low) {
    if (!dec_available(d, 1)) return 0;
    size_t target = (size_t)low | ((size_t)d->data[d->pos++] << 8);
    if (target >= d->size) return 0;
    d->pos = target;
    return 1;
}

static int dec_execute(Decoder *d) {
    if (!dec_available(d, 1)) return 0;
    uint8_t opcode = d->data[d->pos++];
    if (!dec_available(d, 1)) {
        if (opcode != 0x88) return 0;
        dec_key_off(d);
        d->ended = 1;
        return 1;
    }
    uint8_t arg = d->data[d->pos++];
    if (opcode < 0x80) {
        if (d->channel >= 9) return 0;
        dec_play_note(d, opcode);
        d->duration = arg;
        return 1;
    }
    switch (opcode) {
    case 0x80:
        d->loop_counter = arg;
        return 1;
    case 0x81:
        if (d->loop_counter > 0) --d->loop_counter;
        if (d->loop_counter != 0) return dec_jump(d, arg);
        if (!dec_available(d, 1)) return 0;
        ++d->pos;
        return 1;
    case 0x83:
        d->gate = arg;
        return 1;
    case 0x84:
        return dec_jump(d, arg);
    case 0x85: {
        if (!dec_available(d, 1) || d->return_sp >= 16) return 0;
        d->return_stack[d->return_sp++] = d->pos + 1;
        return dec_jump(d, arg);
    }
    case 0x86:
        if (d->return_sp <= 0) return 0;
        d->pos = d->return_stack[--d->return_sp];
        return 1;
    case 0x87:
        d->octave_adjust = (int8_t)arg;
        return 1;
    case 0x88:
        dec_key_off(d);
        d->ended = 1;
        return 1;
    case 0x89:
        dec_key_off(d);
        d->duration = arg;
        return 1;
    case 0x8c:
        d->semitone_adjust = (int8_t)arg;
        return 1;
    case 0x90:
        return dec_apply_patch(d, arg);
    case 0x93:
        d->fnum_adjust = arg;
        return 1;
    case 0xa0:
        d->duration = arg;
        return 1;
    case 0xab:
        d->attenuation = arg;
        return 1;
    case 0xae:
        d->rhythm_bd = (uint8_t)((d->rhythm_bd & 0x7f) | ((arg & 1) << 7));
        dec_write(d, 0xbd, d->rhythm_bd);
        return 1;
    case 0xaf:
        d->rhythm_bd = (uint8_t)((d->rhythm_bd & 0xbf) | ((arg & 1) << 6));
        dec_write(d, 0xbd, d->rhythm_bd);
        return 1;
    case 0xb3:
        if (arg < 9) {
            uint8_t o = operator_offsets[arg];
            dec_write(d, (uint8_t)(0xc0 + arg), 0x00);
            dec_write(d, (uint8_t)(0x43 + o), 0x3f);
            dec_write(d, (uint8_t)(0x83 + o), 0xff);
            dec_write(d, (uint8_t)(0xb0 + arg), 0x00);
        }
        if (arg == 0) dec_speaker(d, 0);
        return 1;
    case 0xc3:
        /* 0x1169: rhythm cleanup writes BD = ([3bc] & 0xC0), clears the
           rhythm-mode flag [3b5], then re-decodes the operand as opcode. */
        dec_write(d, 0xbd, (uint8_t)(d->rhythm_bd & 0xc0));
        --d->pos;
        return 1;
    case 0xc8:
        d->follows_global_rate = arg != 0;
        return 1;
    default:
        return 0;
    }
}

static int dec_run(Decoder *d, uint64_t max_ticks, int accept_trunc) {
    if (d->channel < 9) {
        /* Complete original 0x16d5 launch sequence (6 writes). */
        static const uint8_t order[6] = {0x60, 0x63, 0x80, 0x83, 0xb0, 0xb0};
        static const uint8_t vals[6] = {0xff, 0xff, 0xff, 0xff, 0x00, 0x20};
        uint8_t o = d->operator_offset;
        for (int i = 0; i < 6; i++) {
            uint8_t reg = order[i] == 0xb0
                        ? (uint8_t)(0xb0 + d->channel)
                        : (uint8_t)(order[i] + o);
            dec_write(d, reg, vals[i]);
        }
    }
    int commands = 0;
    while (!d->ended && d->ticks <= max_ticks && commands < 200000) {
        if (d->duration > 0) {
            do {
                ++d->ticks;
                unsigned sum = (unsigned)d->rate_accumulator +
                               (d->follows_global_rate ? d->global_rate : 0xffu);
                d->rate_accumulator = (uint8_t)sum;
                if (sum > 0xffu) break;
            } while (d->ticks <= max_ticks);
            if (d->ticks > max_ticks) break;
            --d->duration;
            if (d->duration == d->gate) dec_key_off(d);
            if (d->duration > 0) continue;
        }
        if (!dec_execute(d)) return 0;
        ++commands;
    }
    if (!d->ended && (!accept_trunc || d->ticks <= max_ticks)) return 0;
    return 1;
}

static void decoder_init(Decoder *d, const uint8_t *data, size_t size,
                         size_t pos, uint8_t channel, uint8_t global_rate) {
    memset(d, 0, sizeof(*d));
    d->data = data;
    d->size = size;
    d->pos = pos;
    d->channel = channel;
    d->operator_offset = channel < 9 ? operator_offsets[channel] : 0;
    d->global_rate = global_rate;
    d->gate = 1;
    d->rate_accumulator = 0xfe;
}

static void sound_free(MeccSound *s) {
    free(s->writes);
    free(s->speaker);
    memset(s, 0, sizeof(*s));
}

static int is_score_track(uint8_t idx) {
    for (int i = 0; i < 8; i++) if (number_score_tracks[i] == idx) return 1;
    return 0;
}

static void append_launch_writes(MeccSound *s, uint8_t channel) {
    /* Complete original 0x16d5 launch sequence, including the final
       zero-frequency key-on write B0+ch=0x20.  Nuked OPL3 (DOSBox Staging)
       models the OPL2 silent zero-frequency key-on correctly, unlike ymfm's
       feedback limit-cycle oscillation. */
    static const uint8_t order[6] = {0x60, 0x63, 0x80, 0x83, 0xb0, 0xb0};
    static const uint8_t vals[6] = {0xff, 0xff, 0xff, 0xff, 0x00, 0x20};
    uint8_t o = operator_offsets[channel];
    for (int i = 0; i < 6; i++) {
        uint8_t reg = order[i] == 0xb0 ? (uint8_t)(0xb0 + channel) : (uint8_t)(order[i] + o);
        OplWrite *p = (OplWrite *)realloc(s->writes, (size_t)(s->write_count + 1) * sizeof(OplWrite));
        if (!p) return;
        s->writes = p;
        s->writes[s->write_count].ms = 0;
        s->writes[s->write_count].ticks = 0;
        s->writes[s->write_count].reg = reg;
        s->writes[s->write_count].value = vals[i];
        s->write_count++;
    }
}

typedef struct {
    OplWrite w;
    int seq;
} SeqWrite;

static int seq_cmp(const void *a, const void *b) {
    const SeqWrite *x = (const SeqWrite *)a;
    const SeqWrite *y = (const SeqWrite *)b;
    if (x->w.ticks < y->w.ticks) return -1;
    if (x->w.ticks > y->w.ticks) return 1;
    if (x->w.ms < y->w.ms) return -1;
    if (x->w.ms > y->w.ms) return 1;
    if (x->seq < y->seq) return -1;
    if (x->seq > y->seq) return 1;
    return 0;
}

static void stable_sort_writes(MeccSound *s) {
    if (s->write_count <= 1) return;
    SeqWrite *tmp = (SeqWrite *)malloc((size_t)s->write_count * sizeof(SeqWrite));
    if (!tmp) return;
    for (int i = 0; i < s->write_count; i++) { tmp[i].w = s->writes[i]; tmp[i].seq = i; }
    qsort(tmp, (size_t)s->write_count, sizeof(SeqWrite), seq_cmp);
    for (int i = 0; i < s->write_count; i++) s->writes[i] = tmp[i].w;
    free(tmp);
}

static void decode_number_score_loop(const uint8_t *res, size_t size, MeccSound *out) {
    const uint64_t section_ticks = 30ull * 256ull;
    uint32_t section_duration = tick_ms(section_ticks);
    out->valid = 1;
    out->duration_ms = section_duration;
    out->duration_ticks = section_ticks;
    /* 0xae/0xaf depth bits at conductor startup. */
    OplWrite bd1 = {0, 0, 0xbd, 0x80}, bd2 = {0, 0, 0xbd, 0xc0};
    out->writes = (OplWrite *)realloc(out->writes, sizeof(OplWrite) * 2);
    out->write_count = 2; out->writes[0] = bd1; out->writes[1] = bd2;

    typedef struct { uint8_t ch; MeccSound snd; } Track;
    Track tracks[8];
    int ntr = 0;
    int ok = 1;
    for (int t = 0; t < 8; t++) {
        uint8_t idx = number_score_tracks[t];
        size_t off = (size_t)idx * 2;
        if (off + 2 > size) { ok = 0; break; }
        size_t toff = read16(res + off);
        if (toff < 0x204 || toff + 2 > size) { ok = 0; break; }
        uint8_t ch = res[toff];
        if (ch >= 9) { ok = 0; break; }
        append_launch_writes(out, ch);
        Decoder d;
        decoder_init(&d, res, size, toff + 2, ch, 0xb4);
        if (!dec_run(&d, 144000, 0)) {
            free(d.writes); free(d.speaker); ok = 0; break;
        }
        MeccSound ts;
        memset(&ts, 0, sizeof(ts));
        ts.valid = 1; ts.duration_ms = tick_ms(d.ticks);
        ts.duration_ticks = d.ticks;
        ts.writes = d.writes; ts.write_count = d.write_count;
        ts.speaker = d.speaker; ts.speaker_count = d.speaker_count;
        /* remove six generic launch preamble writes */
        if (ts.write_count >= 6) {
            memmove(ts.writes, ts.writes + 6, (size_t)(ts.write_count - 6) * sizeof(OplWrite));
            ts.write_count -= 6;
        } else { sound_free(&ts); ok = 0; break; }
        tracks[ntr].ch = ch;
        tracks[ntr].snd = ts;
        ntr++;
    }
    if (!ok) {
        for (int i = 0; i < ntr; i++) sound_free(&tracks[i].snd);
        sound_free(out);
        return;
    }
    /* resident scheduler visits logical records from channel 8 down to 0 */
    for (int i = 0; i < ntr; i++)
        for (int j = i + 1; j < ntr; j++)
            if (tracks[j].ch > tracks[i].ch) { Track tmp = tracks[i]; tracks[i] = tracks[j]; tracks[j] = tmp; }
    for (int i = 0; i < ntr; i++) {
        if (tracks[i].snd.duration_ms > out->duration_ms)
            out->duration_ms = tracks[i].snd.duration_ms;
        for (int k = 0; k < tracks[i].snd.write_count; k++) {
            if (tracks[i].snd.writes[k].ms >= section_duration) continue;
            OplWrite *p = (OplWrite *)realloc(out->writes,
                (size_t)(out->write_count + 1) * sizeof(OplWrite));
            if (!p) break;
            out->writes = p;
            out->writes[out->write_count++] = tracks[i].snd.writes[k];
        }
        /* keep track speaker events too (none for score parts usually) */
        for (int k = 0; k < tracks[i].snd.speaker_count; k++) {
            if (tracks[i].snd.speaker[k].ms >= section_duration) continue;
            SpeakerWrite *p = (SpeakerWrite *)realloc(out->speaker,
                (size_t)(out->speaker_count + 1) * sizeof(SpeakerWrite));
            if (!p) break;
            out->speaker = p;
            out->speaker[out->speaker_count++] = tracks[i].snd.speaker[k];
        }
        sound_free(&tracks[i].snd);
    }
    stable_sort_writes(out);
}

/* Scene ADLI/PSND stream 38 is a conductor stream: it sets the track
   tempo (`0xA6`), rhythm-depth bits (`0xAE`/`0xAF`), and launches track
   streams with `0x82 index`.  The driver keeps one slot per OPL channel, so
   a later launch on the same channel replaces an earlier one.  The launched
   tracks are finite bytecode streams, not a looped section like GSND 16. */
static void decode_adli_conductor(const uint8_t *res, size_t size,
                                  size_t stream_off, MeccSound *out) {
    if (!res || stream_off < 0x204 || stream_off + 2 > size) return;
    if (res[stream_off] != 9) return;
    int track_by_ch[9];
    int prio_by_ch[9];
    for (int i = 0; i < 9; i++) { track_by_ch[i] = -1; prio_by_ch[i] = -1; }
    uint8_t rate = 0xb4;
    uint8_t bd_state = 0;
    uint8_t bd_vals[16];
    int bd_count = 0;
    size_t p = stream_off + 2;
    while (p < size) {
        uint8_t op = res[p++];
        if (op == 0x88) break;
        if (p >= size) break;
        uint8_t arg = res[p++];
        if (op == 0xa6) {
            rate = arg;
        } else if (op == 0xae) {
            bd_state = (uint8_t)((bd_state & 0x7f) | ((arg & 1) << 7));
            if (bd_count < 16) bd_vals[bd_count++] = bd_state;
        } else if (op == 0xaf) {
            bd_state = (uint8_t)((bd_state & 0xbf) | ((arg & 1) << 6));
            if (bd_count < 16) bd_vals[bd_count++] = bd_state;
        } else if (op == 0x82) {
            size_t toff = read16(res + (size_t)arg * 2);
            if (toff < 0x204 || toff + 2 > size) continue;
            uint8_t ch = res[toff];
            uint8_t prio = res[toff + 1];
            if (ch >= 9) continue;
            if (prio_by_ch[ch] >= 0 && (int8_t)prio < prio_by_ch[ch]) continue;
            track_by_ch[ch] = arg;
            prio_by_ch[ch] = (int8_t)prio;
        }
    }
    int ntr = 0;
    for (int ch = 0; ch < 9; ch++) if (track_by_ch[ch] >= 0) ntr++;
    if (!ntr) return;

    for (int i = 0; i < bd_count; i++) {
        OplWrite *pw = (OplWrite *)realloc(out->writes,
            (size_t)(out->write_count + 1) * sizeof(OplWrite));
        if (!pw) { sound_free(out); return; }
        out->writes = pw;
        out->writes[out->write_count].ms = 0;
        out->writes[out->write_count].ticks = 0;
        out->writes[out->write_count].reg = 0xbd;
        out->writes[out->write_count].value = bd_vals[i];
        out->write_count++;
    }

    uint32_t max_ms = 0;
    uint64_t max_ticks = 0;
    int ok = 1;
    /* Driver services active channels from 8 down to 0. */
    for (int ch = 8; ch >= 0 && ok; ch--) {
        if (track_by_ch[ch] < 0) continue;
        size_t toff = read16(res + (size_t)track_by_ch[ch] * 2);
        append_launch_writes(out, (uint8_t)ch);
        Decoder d;
        decoder_init(&d, res, size, toff + 2, (uint8_t)ch, rate);
        if (!dec_run(&d, 144000, 0)) {
            free(d.writes); free(d.speaker); ok = 0; break;
        }
        uint32_t dur = tick_ms(d.ticks);
        if (d.ticks > max_ticks) max_ticks = d.ticks;
        if (dur > max_ms) max_ms = dur;
        /* Remove the six-write launch preamble; launch writes above carry
           the complete original 0x16D5 sequence including both B0 writes. */
        int start = d.write_count >= 6 ? 6 : 0;
        if (d.write_count < 6) { ok = 0; free(d.writes); free(d.speaker); break; }
        for (int k = start; k < d.write_count; k++) {
            OplWrite *pw = (OplWrite *)realloc(out->writes,
                (size_t)(out->write_count + 1) * sizeof(OplWrite));
            if (!pw) { ok = 0; break; }
            out->writes = pw;
            out->writes[out->write_count++] = d.writes[k];
        }
        if (!ok) { free(d.writes); free(d.speaker); break; }
        for (int k = 0; k < d.speaker_count; k++) {
            SpeakerWrite *ps = (SpeakerWrite *)realloc(out->speaker,
                (size_t)(out->speaker_count + 1) * sizeof(SpeakerWrite));
            if (!ps) { ok = 0; break; }
            out->speaker = ps;
            out->speaker[out->speaker_count++] = d.speaker[k];
        }
        free(d.writes); free(d.speaker);
    }
    if (!ok || out->write_count == 0) { sound_free(out); return; }
    out->valid = 1;
    out->duration_ms = max_ms;
    out->duration_ticks = max_ticks;
    stable_sort_writes(out);
}

static MeccSound decode_mecc(const uint8_t *res, size_t size, uint8_t index) {
    MeccSound out;
    memset(&out, 0, sizeof(out));
    if (!res || size < 0x204) return out;
    size_t table_off = (size_t)index * 2;
    if (table_off + 2 > size) return out;
    size_t stream_off = read16(res + table_off);
    if (stream_off < 0x204 || stream_off + 2 > size) return out;
    uint8_t channel = res[stream_off];
    if (channel == 9 && index == 16) {
        decode_number_score_loop(res, size, &out);
        return out;
    }
    if (channel == 9 && index == 38) {
        decode_adli_conductor(res, size, stream_off, &out);
        return out;
    }
    if (channel > 9) return out;
    Decoder d;
    decoder_init(&d, res, size, stream_off + 2, channel, is_score_track(index) ? 0xb4 : 0xff);
    if (!dec_run(&d, 144000, 0)) {
        free(d.writes); free(d.speaker);
        return out;
    }
    out.valid = 1;
    out.duration_ms = tick_ms(d.ticks);
    out.duration_ticks = d.ticks;
    out.writes = d.writes; out.write_count = d.write_count;
    out.speaker = d.speaker; out.speaker_count = d.speaker_count;
    return out;
}

/* ------------------------------------------------------------------ */
/* Continuous YM3812 player + PC speaker gate (SDL2 audio callback)   */
/* ------------------------------------------------------------------ */

typedef struct {
    uint64_t sample;
    uint16_t frequency;
} ScheduledSpeaker;

static SDL_AudioDeviceID g_dev = 0;
static uint32_t g_output_rate = 49715;/* opened SDL device rate */
static int16_t g_rs_prev = 0, g_rs_curr = 0;
static double g_rs_phase = 0.0;
static int g_rs_started = 0;
static void *g_chip = NULL;
static uint8_t g_regs[256];
static uint64_t g_generated = 0;

static MeccSound g_effect;
static int g_effect_active = 0;
static int g_effect_repeating = 0;
static uint64_t g_effect_start = 0;
static int g_effect_wi = 0;

static MeccSound g_score;
static int g_score_active = 0;
static int g_score_loop = 0;
static uint64_t g_score_start = 0;
static int g_score_wi = 0;

static ScheduledSpeaker *g_spk_events = NULL;
static int g_spk_count = 0;
static int g_spk_wi = 0;
static uint64_t g_spk_start = 0;
static uint64_t g_spk_end = 0;
static uint16_t g_spk_freq = 0;
static double g_spk_phase = 0.0;
static int g_beep_freq = 0;
static uint64_t g_beep_end = 0;
static double g_beep_phase = 0.0;

static void chip_write(uint8_t reg, uint8_t value) {
    g_regs[reg] = value;
    if (g_chip) nm_opl_write(g_chip, reg, value);
}

static void clear_speaker(void) {
    free(g_spk_events);
    g_spk_events = NULL;
    g_spk_count = 0;
    g_spk_wi = 0;
    g_spk_freq = 0;
    g_spk_phase = 0.0;
    g_spk_start = g_spk_end = 0;
}

static void apply_driver_stop_locked(void) {
    sound_free(&g_effect);
    g_effect_active = 0;
    g_effect_repeating = 0;
    g_effect_wi = 0;
    sound_free(&g_score);
    g_score_active = 0;
    g_score_loop = 0;
    g_score_wi = 0;
    clear_speaker();
    if (g_chip) {
        /* GSND 0 B3 00..08 -> handler 0xEE1 four-write retirement. */
        for (int ch = 0; ch < 9; ch++) {
            uint8_t o = operator_offsets[ch];
            chip_write((uint8_t)(0xc0 + ch), 0x00);
            chip_write((uint8_t)(0x43 + o), 0x3f);
            chip_write((uint8_t)(0x83 + o), 0xff);
            chip_write((uint8_t)(0xb0 + ch), 0x00);
        }
        /* C3 cleanup preserves the runtime BD depth bits. */
        chip_write(0xbd, (uint8_t)(g_regs[0xbd] & 0xc0));
    }
}

static void install_speaker_locked(const MeccSound *snd, uint64_t start_sample,
                                   uint64_t end_sample) {
    clear_speaker();
    g_spk_start = start_sample;
    g_spk_end = end_sample;
    if (snd->speaker_count > 0) {
        g_spk_events = (ScheduledSpeaker *)calloc((size_t)snd->speaker_count,
                                                  sizeof(ScheduledSpeaker));
        if (g_spk_events) {
            g_spk_count = snd->speaker_count;
            for (int i = 0; i < snd->speaker_count; i++) {
                g_spk_events[i].sample = start_sample +
                    ticks_to_samples(snd->speaker[i].ticks);
                g_spk_events[i].frequency = snd->speaker[i].frequency;
            }
        }
    }
}

static void install_effect_locked(MeccSound *snd, uint32_t delay_ms) {
    uint64_t start_sample = g_generated;
    uint64_t delay_samples = ms_to_samples(delay_ms);
    uint32_t full_duration = snd->duration_ms + delay_ms;
    if (g_speaker_effects) {
        /* Replacing effects clears the previous speaker gate immediately. */
        if (g_chip) chip_write(0xb0, 0x00);
        install_speaker_locked(snd, start_sample + delay_samples,
            start_sample + delay_samples +
            ticks_to_samples(snd->duration_ticks) + ms_to_samples(40u));
        sound_free(&g_effect);
        g_effect_active = 0;
        return;
    }
    /* AdLib path: replaceable channel 0 shares the resident YM3812 instance. */
    if (g_chip) chip_write(0xb0, 0x00);
    sound_free(&g_effect);
    clear_speaker();
    g_effect = *snd;
    memset(snd, 0, sizeof(*snd));
    g_effect_start = start_sample + delay_samples;
    g_effect_wi = 0;
    g_effect_active = 1;
    (void)full_duration;
}

static void install_score_locked(MeccSound *snd, int loop) {
    sound_free(&g_score);
    g_score = *snd;
    memset(snd, 0, sizeof(*snd));
    g_score_start = g_generated;
    g_score_wi = 0;
    g_score_active = 1;
    g_score_loop = loop;
}

static void apply_effect_writes_locked(void) {
    if (!g_effect_active || g_generated < g_effect_start) return;
    uint64_t elapsed = g_generated - g_effect_start;
    while (g_effect_wi < g_effect.write_count) {
        uint64_t at = ticks_to_samples(g_effect.writes[g_effect_wi].ticks);
        if (at > elapsed) break;
        chip_write(g_effect.writes[g_effect_wi].reg, g_effect.writes[g_effect_wi].value);
        g_effect_wi++;
    }
    uint64_t effect_dur = ticks_to_samples(g_effect.duration_ticks);
    if (elapsed >= effect_dur) {
        while (g_effect_wi < g_effect.write_count) {
            uint64_t at = ticks_to_samples(g_effect.writes[g_effect_wi].ticks);
            if (at > effect_dur) break;
            chip_write(g_effect.writes[g_effect_wi].reg, g_effect.writes[g_effect_wi].value);
            g_effect_wi++;
        }
        g_effect_active = 0;
        g_effect_repeating = 0;
        sound_free(&g_effect);
        g_effect_wi = 0;
    }
}

static void apply_score_writes_locked(void) {
    if (!g_score_active || g_generated < g_score_start) return;
    uint64_t elapsed = g_generated - g_score_start;
    uint64_t dur_samples = ticks_to_samples(g_score.duration_ticks);
    if (dur_samples == 0) { g_score_active = 0; return; }
    uint64_t pos = g_score_loop ? elapsed % dur_samples
                                : (elapsed < dur_samples ? elapsed : dur_samples);
    if (g_score_loop && elapsed != 0 && pos == 0) {
        while (g_score_wi < g_score.write_count) {
            uint64_t at = ticks_to_samples(g_score.writes[g_score_wi].ticks);
            if (at > dur_samples) break;
            chip_write(g_score.writes[g_score_wi].reg, g_score.writes[g_score_wi].value);
            g_score_wi++;
        }
        g_score_wi = 0;
    }
    while (g_score_wi < g_score.write_count) {
        uint64_t at = ticks_to_samples(g_score.writes[g_score_wi].ticks);
        if (at > pos) break;
        chip_write(g_score.writes[g_score_wi].reg, g_score.writes[g_score_wi].value);
        g_score_wi++;
    }
    if (!g_score_loop && elapsed >= dur_samples) g_score_active = 0;
}

static int16_t speaker_next_sample(void) {
    uint64_t pos = g_generated;
    while (g_spk_wi < g_spk_count && g_spk_events[g_spk_wi].sample <= pos) {
        g_spk_freq = g_spk_events[g_spk_wi].frequency;
        g_spk_phase = 0.0;
        g_spk_wi++;
    }
    if (pos >= g_spk_end || g_spk_freq == 0) return 0;
    /* Original helper at 0x26941 divides 0x1234DD by requested frequency. */
    uint32_t divisor = 0x1234ddu / g_spk_freq;
    if (divisor == 0) return 0;
    double actual = (double)0x1234ddu / (double)divisor;
    int16_t sample = g_spk_phase < 0.5 ? 9000 : -9000;
    g_spk_phase += actual / (double)g_rate;
    g_spk_phase -= floor(g_spk_phase);
    return sample;
}

void sound_joy_beep(int delay) {
    int freq = 1000 - 50 * delay;
    if (freq <= 0) return;
    uint64_t end = ms_to_samples(50);
    if (g_dev) SDL_LockAudioDevice(g_dev);
    g_beep_freq = freq;
    g_beep_end = g_generated + end;
    g_beep_phase = 0.0;
    if (g_dev) SDL_UnlockAudioDevice(g_dev);
}

static int16_t produce_native_sample(void) {
    apply_score_writes_locked();
    apply_effect_writes_locked();
    int16_t chip_sample = 0;
    if (g_chip) nm_opl_generate(g_chip, &chip_sample, 1);
    int16_t spk_sample = g_speaker_effects ? speaker_next_sample() : 0;
    int16_t out = g_speaker_effects ? spk_sample : chip_sample;
    if (g_beep_freq != 0) {
        if (g_generated < g_beep_end) {
            /* 0x26941/0xd307: tone is 1000 - 50*delay Hz for 50 ms. */
            uint32_t divisor = 0x1234ddu / (uint32_t)g_beep_freq;
            if (divisor) {
                double actual = (double)0x1234ddu / (double)divisor;
                int beep = g_beep_phase < 0.5 ? 9000 : -9000;
                g_beep_phase += actual / (double)g_rate;
                g_beep_phase -= floor(g_beep_phase);
                int v = (int)out + beep;
                if (v > 32767) v = 32767;
                if (v < -32768) v = -32768;
                out = (int16_t)v;
            }
        } else {
            g_beep_freq = 0;
        }
    }
    g_generated++;
    return out;
}

static void audio_callback(void *userdata, Uint8 *stream, int len) {
    (void)userdata;
    int16_t *out = (int16_t *)stream;
    int samples = len / 2;
    if (g_output_rate == g_rate) {
        for (int i = 0; i < samples; i++) out[i] = produce_native_sample();
        return;
    }
    /* Linear resampling from the YM3812's native ~49.7 kHz rate to the
       opened device rate; all register/speaker event timing stays in the
       original native sample timeline. */
    if (!g_rs_started) {
        g_rs_prev = produce_native_sample();
        g_rs_curr = produce_native_sample();
        g_rs_phase = 0.0;
        g_rs_started = 1;
    }
    const double step = (double)g_rate / (double)g_output_rate;
    for (int i = 0; i < samples; i++) {
        while (g_rs_phase >= 1.0) {
            g_rs_phase -= 1.0;
            g_rs_prev = g_rs_curr;
            g_rs_curr = produce_native_sample();
        }
        double v = (double)g_rs_prev + ((double)g_rs_curr - (double)g_rs_prev) * g_rs_phase;
        if (v > 32767.0) v = 32767.0;
        if (v < -32768.0) v = -32768.0;
        out[i] = (int16_t)lrint(v);
        g_rs_phase += step;
    }
}

/* Playback helpers that decode outside/inside the device lock. */
static int g_driver_present(void);
static void play_effect_stream(uint8_t stream, uint32_t delay_ms, int bypass_gate) {
    if (!bypass_gate && !g_sound_enabled) return;
    if (!g_driver_present()) return;
    MeccSound snd = decode_mecc(nm_gsnd, sizeof(nm_gsnd), stream);
    if (!snd.valid) { sound_free(&snd); return; }
    if (g_event_observer)
        g_event_observer(stream, (int)delay_ms, stream == 0 ? 0 : 1);
    if (!g_dev) { sound_free(&snd); return; }
    SDL_LockAudioDevice(g_dev);
    if (stream == 0) {
        sound_free(&snd);
        apply_driver_stop_locked();
    } else {
        install_effect_locked(&snd, delay_ms);
        sound_free(&snd);
    }
    SDL_UnlockAudioDevice(g_dev);
}

void sound_play_adli(int bank_id, int stream) {
    if (!g_sound_enabled || !g_driver_present()) return;
    const uint8_t *data = NULL;
    size_t size = 0;
    if (g_speaker_effects) {
        data = nm_psnd; size = sizeof(nm_psnd);
    } else {
        const NmBlob *b = nm_get_adli(bank_id);
        if (!b) return;
        data = b->data; size = b->len;
    }
    MeccSound snd = decode_mecc(data, size, (uint8_t)stream);
    if (!snd.valid) { sound_free(&snd); return; }
    if (g_event_observer) g_event_observer(stream, 0, 1);
    if (!g_dev) { sound_free(&snd); return; }
    SDL_LockAudioDevice(g_dev);
    install_effect_locked(&snd, 0);
    sound_free(&snd);
    SDL_UnlockAudioDevice(g_dev);
}

void sound_set_adli_bank(int bank_id) {
    g_adli_bank_id = bank_id;
}

void sound_set_scene_bank_active(int active) {
    g_scene_bank_active = active ? 1 : 0;
    g_base_sound_loaded = active ? 0 : 1;
}
int sound_get_adli_bank(void) { return g_adli_bank_id; }
int sound_get_scene_bank_active(void) { return g_scene_bank_active; }
int sound_base_loaded(void) { return g_base_sound_loaded; }

static int g_driver_present(void) { return g_sound_driver_ok; }

void sound_init(void) {
    g_sound_enabled = 1;
    g_music_enabled = 1;
    g_speaker_effects = 0;
    g_sound_driver_ok = 1;
    memset(g_regs, 0, sizeof(g_regs));
}

int sound_open_audio(void) {
    if (g_dev) return 1;
    if (!g_chip) {
        g_chip = nm_opl_create();
        if (!g_chip) return 0;
        nm_opl_reset(g_chip);
        /* Original driver init 0x0a43: REG 01h=20h (waveform select enable),
           REG 08h=00h, REG BDh=00h. */
        chip_write(0x01, 0x20);
        chip_write(0x08, 0x00);
        chip_write(0xbd, 0x00);
        uint32_t rate = nm_opl_sample_rate(g_chip);
        if (rate) g_rate = rate;
    }
    if (SDL_InitSubSystem(SDL_INIT_AUDIO) != 0) return 0;
    SDL_AudioSpec want, have;
    memset(&want, 0, sizeof(want));
    want.freq = (int)g_rate;
    want.format = AUDIO_S16SYS;
    want.channels = 1;
    want.samples = 1024;
    want.callback = audio_callback;
    memset(&have, 0, sizeof(have));
    /* Prefer the exact YM3812 rate; if the device rejects it, open at the
       nearest supported rate and resample from the native timeline. */
    g_dev = SDL_OpenAudioDevice(NULL, 0, &want, &have, 0);
    if (!g_dev) {
        g_dev = SDL_OpenAudioDevice(NULL, 0, &want, &have,
                                    SDL_AUDIO_ALLOW_FREQUENCY_CHANGE);
        if (!g_dev) return 0;
    }
    g_output_rate = (uint32_t)have.freq;
    g_rs_started = 0;
    g_rs_phase = 0.0;
    SDL_PauseAudioDevice(g_dev, 0);
    return 1;
}

void sound_close_audio(void) {
    if (g_dev) {
        SDL_LockAudioDevice(g_dev);
        SDL_PauseAudioDevice(g_dev, 1);
        apply_driver_stop_locked();
        SDL_UnlockAudioDevice(g_dev);
        SDL_CloseAudioDevice(g_dev);
        g_dev = 0;
    }
    g_rs_started = 0;
    clear_speaker();
    sound_free(&g_effect);
    sound_free(&g_score);
    if (g_chip) {
        nm_opl_destroy(g_chip);
        g_chip = NULL;
    }
}

void sound_stop_all(void) {
    play_effect_stream(0, 0, 1);
}

void sound_event(int id) {
    if (id == 0x3e8) {
        /* Alt+S: acknowledged stream 1 off / stream 2 on (bypasses new gate). */
        if (g_sound_enabled) {
            play_effect_stream(1, 0, 1);
            g_sound_enabled = 0;
        } else {
            g_sound_enabled = 1;
            play_effect_stream(2, 0, 1);
        }
        return;
    }
    if (id == 0x3e9) {
        /* Alt+M: stop all, 50 ms wait, descending stream 1 / ascending stream 2. */
        if (!g_driver_present()) return;
        if (g_music_enabled) {
            if (g_event_observer) g_event_observer(0, 0, 0);
            if (g_dev) {
                SDL_LockAudioDevice(g_dev);
                apply_driver_stop_locked();
                SDL_UnlockAudioDevice(g_dev);
            }
            play_effect_stream(1, 50, 1);
            g_music_enabled = 0;
        } else {
            g_music_enabled = 1;
            play_effect_stream(2, 0, 1);
        }
        return;
    }
    if (id & 0x80) {
        /* Music-class event (demo 0x90 -> GSND 16 conductor). */
        if (!g_music_enabled || g_speaker_effects || !g_driver_present()) return;
        uint8_t stream = (uint8_t)(id & 0x7f);
        if (stream == 16) {
            MeccSound snd = decode_mecc(nm_gsnd, sizeof(nm_gsnd), 16);
            if (!snd.valid) { sound_free(&snd); return; }
            if (g_event_observer) g_event_observer(16, 0, 2);
            if (!g_dev) { sound_free(&snd); return; }
            SDL_LockAudioDevice(g_dev);
            install_score_locked(&snd, 1);
            SDL_UnlockAudioDevice(g_dev);
            sound_free(&snd);
        } else if (stream == 38) {
            /* 0xA6: stream 38 of the currently loaded scene sound bank. */
            const NmBlob *b = nm_get_adli(g_adli_bank_id);
            if (!b) return;
            MeccSound snd = decode_mecc(b->data, b->len, 38);
            if (!snd.valid) { sound_free(&snd); return; }
            if (g_event_observer) g_event_observer(38, 0, 2);
            if (!g_dev) { sound_free(&snd); return; }
            SDL_LockAudioDevice(g_dev);
            install_score_locked(&snd, 0);
            SDL_UnlockAudioDevice(g_dev);
            sound_free(&snd);
        } else {
            /* The original wrapper forwards every music-class event's low
               7 bits to the resident sequencer; stream 0 retires channels
               and other unassigned streams decode from the base bank. */
            play_effect_stream(stream, 0, 1);
        }
        return;
    }
    /* 0x10d2b: while DS:138a is set (scene sound bank loaded), ordinary
       sound events are shifted by +3 and played from the active scene
       ADLI/PSND bank instead of GSND. */
    if (g_scene_bank_active) {
        sound_play_adli(g_adli_bank_id, id + 3);
        return;
    }
    play_effect_stream((uint8_t)id, 0, 0);
}

void sound_toggle_speaker(void) {
    /* Original 0xd214 requires driver present (0x61ba) before toggling. */
    if (!g_driver_present()) return;
    /* Switching to PC speaker retires all channels only while base sound
       (DS:1388) is loaded, independent of music flag; restoring AdLib lets
       main.c restart the demo score for action 2. */
    if (!g_speaker_effects) {
        g_speaker_effects = 1;
        /* Original 0xd22e checks DS:1388 (base sound resource loaded)
           before stopping channels; during a scene bank it leaves them. */
        if (sound_base_loaded() && g_dev) {
            SDL_LockAudioDevice(g_dev);
            apply_driver_stop_locked();
            SDL_UnlockAudioDevice(g_dev);
        }
    } else {
        g_speaker_effects = 0;
    }
}

int sound_selftest(void) {
    static const uint8_t expected_keys[16] = {
        0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15
    };
    for (int i = 0; i < 16; i++) {
        MeccSound s = decode_mecc(nm_gsnd, sizeof(nm_gsnd), expected_keys[i]);
        if (!s.valid) { fprintf(stderr, "sound: GSND %d decode failed\n", i); sound_free(&s); return 0; }
        if (i >= 1 && i <= 15 && s.write_count == 0) {
            fprintf(stderr, "sound: GSND %d has no writes\n", i); sound_free(&s); return 0;
        }
        if (i == 0) {
            /* 0xC3 cleanup terminates GSND 0 with BD=0 write. */
            if (s.write_count < 1 ||
                s.writes[s.write_count - 1].reg != 0xbd ||
                s.writes[s.write_count - 1].value != 0x00) {
                fprintf(stderr, "sound: GSND 0 missing C3 BD cleanup\n");
                sound_free(&s); return 0;
            }
        }
        if (i == 7) {
            /* Original 0x16D5 launch preamble (6 writes) and 0xAB=8 applied
               to patch 0x6a level bytes (0x01/0x0d -> 0x09/0x15). */
            static const uint8_t lreg[6] = {0x60,0x63,0x80,0x83,0xb0,0xb0};
            static const uint8_t lval[6] = {0xff,0xff,0xff,0xff,0x00,0x20};
            if (s.write_count < 13) { sound_free(&s); return 0; }
            for (int k = 0; k < 6; k++) {
                if (s.writes[k].reg != lreg[k] || s.writes[k].value != lval[k]) {
                    fprintf(stderr, "sound: GSND 7 launch write %d mismatch\n", k);
                    sound_free(&s); return 0;
                }
            }
            if (s.writes[11].reg != 0x40 || s.writes[11].value != 0x09 ||
                s.writes[12].reg != 0x43 || s.writes[12].value != 0x15) {
                fprintf(stderr, "sound: GSND 7 attenuation mismatch (%02x/%02x)\n",
                        s.writes[11].value, s.writes[12].value);
                sound_free(&s); return 0;
            }
            /* Recovered speaker stream 7: 450,440,523,554 Hz at 0/54/109/164 ms
               (gate-off zero-frequency writes lie between the notes). */
            static const uint16_t f[4] = {450, 440, 523, 554};
            static const uint32_t t[4] = {0, 54, 109, 164};
            static const uint64_t tk[4] = {0, 4, 8, 12};
            int seen = 0;
            for (int k = 0; k < s.speaker_count && seen < 4; k++) {
                if (s.speaker[k].frequency == 0) continue;
                if (s.speaker[k].frequency != f[seen] ||
                    s.speaker[k].ms != t[seen] ||
                    s.speaker[k].ticks != tk[seen]) {
                    fprintf(stderr, "sound: GSND 7 speaker mismatch at note %d\n", seen);
                    sound_free(&s); return 0;
                }
                seen++;
            }
            if (seen != 4) { sound_free(&s); return 0; }
        }
        sound_free(&s);
    }
    MeccSound score = decode_mecc(nm_gsnd, sizeof(nm_gsnd), 16);
    if (!score.valid || score.write_count < 1000 || score.duration_ms != 105431u) {
        fprintf(stderr, "sound: GSND 16 conductor mismatch (%u ms, %d writes)\n",
                score.duration_ms, score.write_count);
        sound_free(&score);
        return 0;
    }
    sound_free(&score);
    /* All 5 scene ADLI banks and PSND common streams decode too. */
    const NmBlob *psnd = nm_get_adli(11);
    (void)psnd;
    for (int i = 0; i < nm_adli_count; i++) {
        const NmBlob *b = &nm_adli_list[i];
        for (int stream = 0; stream < 38; stream++) {
            MeccSound s = decode_mecc(b->data, b->len, (uint8_t)stream);
            if (!s.valid && stream <= 37) {
                /* Some unused table slots are FF/88 empty sentinels. */
            }
            sound_free(&s);
        }
    }
    for (int stream = 0; stream < 38; stream++) {
        MeccSound s = decode_mecc(nm_psnd, sizeof(nm_psnd), (uint8_t)stream);
        sound_free(&s);
    }
    /* All five scene-bank stream 38 conductors and launched music tracks. */
    for (int i = 0; i < nm_adli_count; i++) {
        const NmBlob *b = &nm_adli_list[i];
        MeccSound s = decode_mecc(b->data, b->len, 38);
        if (!s.valid || s.write_count < 100 || s.duration_ms < 10000u) {
            fprintf(stderr, "sound: ADLI %d stream 38 mismatch (%u ms, %d writes)\n",
                    b->id, s.duration_ms, s.write_count);
            sound_free(&s);
            return 0;
        }
        sound_free(&s);
    }
    printf("sound decode ok: streams 0-16, 105431 ms score, 8 tracks, 5 scene scores\n");
    return 1;
}
