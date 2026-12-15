# Reverse Engineering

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
