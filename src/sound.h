#ifndef NM_SOUND_H
#define NM_SOUND_H
#include <stdint.h>

/* Reconstructed MECC resident sound driver (module 0x00000 / wrapper 0x10d20) and the
   MECC GSND/PSND/ADLI bytecode sequencer.  All music/sound data comes from
   the embedded original NM.RES arrays in assets.c. */

/* Runtime option state (original DS:586a, DS:61b8, CS:3ae). */
extern int g_sound_enabled;     /* effects on/off, Alt+S */
extern int g_music_enabled;     /* music on/off, Alt+M */
extern int g_speaker_effects;   /* 0 = AdLib/OPL, 1 = PC speaker, Alt+P */
extern int g_sound_driver_ok;   /* detected sound device */

void sound_init(void);
int  sound_open_audio(void);
void sound_close_audio(void);

/* Original 0x10d2b dispatcher with common event arguments:
   0x3e8 Alt+S, 0x3e9 Alt+M, 0x90 music-class demo score, other -> effect. */
void sound_event(int id);
/* Direct wrapper 0x10d20: stop all driver channels (GSND stream 0). */
void sound_stop_all(void);
/* Scene-bank callback (original wrapper adds 3; ADLI 11..15 / PSND 11). */
void sound_play_adli(int bank_id, int stream);
/* Select the loaded scene sound bank used by the music-class 0xA6 event. */
void sound_set_adli_bank(int bank_id);
/* Set/clear original DS:138a (scene bank active, ordinary events shift +3). */
void sound_set_scene_bank_active(int active);
/* Alt+P device switch (original 0xd214 branch semantics). */
void sound_toggle_speaker(void);
int  sound_get_adli_bank(void);
int  sound_get_scene_bank_active(void);
int  sound_base_loaded(void);
/* 0xd307 joystick repeat-delay PC-speaker feedback beep. */
void sound_joy_beep(int delay);
/* Optional test instrumentation: reports each accepted stream submission
   (stream id, effect delay in ms, 0=stop/1=effect/2=score). */
void sound_set_event_observer(void (*obs)(int stream, int delay_ms, int kind));

/* Headless checks used by --selftest: decode streams 0..16 and verify the
   recovered event/write schedules. */
int sound_selftest(void);

#endif
