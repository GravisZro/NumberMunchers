# Number Munchers (MECC, 1990) – assembly-driven C/SDL2 reconstruction

A 1:1 reconstruction of MECC's 1990 DOS *Number Munchers* built from the
original executable and resource files in `original/`.

## Approach

* `original/NM.EXE` was unpacked (LZEXE 0.91) and disassembled; the per-module
  listing lives in `re/disasm/modules/`.
* All reverse-engineering notes are in `re/notes/`.
* Original PCX/BTMP graphics, `MECC8X8`/`MECC5X8` fonts, help pages, default
  config, prime table and sound/script data are decoded by
  `re/tools/gen_assets.py` into C arrays in `src/assets.c`/`src/assets.h`.
  Nothing is loaded from the original resource files at runtime.
* The game is implemented in C using SDL2 only for windowing, input and
  presenting a 320x200 indexed framebuffer; all drawing, palettes, layout,
  animation frames, strings and tables come from the disassembly.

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
* `src/scene.c` – recovered SCPT cartoon script VM (threads, movement, frame
  changes, waits, loops, synchronization, baked retain layers, callbacks).
* `src/sound.c`, `src/opl_emu.cpp` – recovered MECC GSND/PSND/ADLI sequencer,
  continuous OPL2 playback using the Nuked OPL3 core from DOSBox Staging
  (`src/nuked/opl3.c`, `src/nuked/opl3.h`, `src/nuked/wf_rom.h`, LGPL-2.1-or-later; license in
  `src/nuked/opl3_LICENSE.txt`) configured in DOSBox's OPL2 mode, and PC-speaker
  synthesis.
* `src/main.c` – SDL2 front-end, 60 Hz fixed-step loop, key mapping.

## Build & run

```sh
cmake -S . -B build
cmake --build build -j
./build/nm
```

Debug cutscene viewer (optional compile flag):

```sh
cmake -S . -B build-cutscenes -DNM_DEBUG_CUTSCENES=ON
cmake --build build-cutscenes -j
./build-cutscenes/nm --cutscene 0   # scene 0..4
# keys: 1-5 select scene, Left/Right cycle, Space/Enter replay, Esc exits
```

Static 64-bit Windows cross-build (MinGW-w64, static SDL2/CRT/C++):

```sh
cmake -S . -B build-win64 -DCMAKE_TOOLCHAIN_FILE=cmake/mingw-w64-x86_64.cmake -DCMAKE_BUILD_TYPE=Release
cmake --build build-win64 -j
# output: build-win64/nm.exe
```

The cutscene debug option also works with the Windows cross-build by adding
`-DNM_DEBUG_CUTSCENES=ON` to the CMake configure command.

Static Linux build (static SDL2, libgcc and libstdc++; remaining system
libraries such as libc/X11/audio may stay dynamic unless static versions are
installed):

```sh
cmake -S . -B build-static -DNM_STATIC_LINUX=ON -DCMAKE_BUILD_TYPE=Release
cmake --build build-static -j
# optional fully static link (requires static system libraries):
cmake -S . -B build-static -DNM_STATIC_LINUX=ON -DNM_STATIC_LINUX_FULL=ON -DCMAKE_BUILD_TYPE=Release
cmake --build build-static -j
```

Controls: arrows / I J K M / A Z move, Space munches, Enter pauses, Esc asks
to quit.  Alt+S toggles sound effects, Alt+M toggles music and Alt+P switches
between AdLib (YM3812) and PC-speaker effects.  Options can change difficulty,
edit content ranges, erase Hall of Fame, set password and toggle joystick.
`nm.cfg` in the working directory is loaded/saved in the original MECC
configuration format; if absent the embedded `CONF` defaults are used.

Debug helpers: `./build/nm --dump` writes PPM screenshots to `/tmp/opencode`,
`./build/nm --selftest` runs headless gameplay/HOF smoke tests.
