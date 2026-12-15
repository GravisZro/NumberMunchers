# Source Modules

## Modules

* `src/gfx.c` – indexed framebuffer, PCX/BTMP blits, original bitmap font
  rendering, rectangle/line primitives, palettes.
* `src/data.c` – original difficulty/troggle/scoring/board tables, MECC config
  layout, Hall of Fame storage.
* `src/ui.c` – startup version page, splash, main menu, prompts,
  Information/Instructions pages, mode/Hall of Fame select, Hall of Fame,
  Options screens (difficulty, content, Hall erase, password editor/gate,
  joystick toggle/calibration), name entry, and the 30-second title-menu idle
  timer that enters attract/demo mode.
* `src/game.c` – game board/HUD/entity rendering, gameplay logic, recurring
  safe-zone/Time Out jobs, attract/demo auto-player and transitions
  (board → terminal feedback → hold → Wipe → Hall → Wipe → logo → next board),
  and level-complete cartoon scenes every third completed level.
* `src/mathfuncs.c` – target/cell generation, arithmetic expression generation,
  decoys, prime/divisor helpers, and factor-pair examples.
* `src/job.c` – job table and job create/find/remove/extra helpers.
* `src/scheduler.c` – event/timer job scheduling and handler dispatch.
* `src/event.c` – input queue and scheduler event-flag helpers.
* `src/prng.c` – original Turbo C-compatible PRNG helpers (`nm_rand`,
  `nm_rand32`, `nm_seed_rng`).
* `src/troggle.c` – Troggle AI, species cell effects, spawning, movement
  controllers, catch/death animation, and overlap checks.
* `src/draw.c` – board/HUD/modal/attract-wipe rendering, scene surface
  compositing, and entity/vertical-text drawing.
* `src/scene.c` – recovered SCPT cartoon script VM (threads, movement, frame
  changes, waits, loops, synchronization, baked retain layers, callbacks).
* `src/sound.c`, `src/opl_emu.cpp` – recovered MECC GSND/PSND/ADLI sequencer,
  continuous OPL2 playback using the Nuked OPL3 core from DOSBox Staging
  (`src/nuked/opl3.c`, `src/nuked/opl3.h`, `src/nuked/wf_rom.h`, LGPL-2.1-or-later; license in
  `src/nuked/opl3_LICENSE.txt`) configured in DOSBox's OPL2 mode, and PC-speaker
  synthesis.
* `src/main.c` – SDL2 front-end, 60 Hz fixed-step loop, key mapping.
