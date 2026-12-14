# Number Munchers (SDL2 reimplementation)

A simple C/SDL2 reimplementation of MECC's 1990 DOS game *Number Munchers*,
based on reverse engineering of the original files in `original/`.

## Build

```sh
cmake -S . -B build
cmake --build build -j
./build/nm
```

Requires SDL2 development packages and a C11 compiler.

## Controls

- Arrows, `I/J/K/M`, or `A/Z` (up/down) to move the Muncher
- `Space` to munch
- `Enter` to pause / resume
- `Esc` to quit a game or go back in menus
- In the Options > Set Content screen: arrows select a field, `Space`/`Enter`
  changes it, `+/-` adjusts numeric fields, keys `1..4` toggle operations.

## Reverse engineering artifacts

- `re/NM_UNP.EXE` – unpacked original executable (LZEXE 0.91)
- `re/disasm/` – full and per-module NASM/ndisasm disassembly
- `re/tools/` – resource extraction and asset generation scripts
- `re/notes/reverse_engineering.md` – format, tables and game-logic notes
