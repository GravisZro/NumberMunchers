# Number Munchers (MECC, 1990) – assembly-driven C/SDL2 reconstruction

A 1:1 reconstruction of MECC's 1990 DOS *Number Munchers* built from the
original executable and resource files in `original/`, based on the game from
<https://archive.org/details/NUMBER_VGA>.

## Build & run

```sh
cmake -S . -B build
cmake --build build -j
./build/nm
```

Static 64-bit Windows cross-build (MinGW-w64, static SDL2/CRT/C++):

```sh
cmake -S . -B build-win64 -DCMAKE_TOOLCHAIN_FILE=cmake/mingw-w64-x86_64.cmake -DCMAKE_BUILD_TYPE=Release
cmake --build build-win64 -j
# output: build-win64/nm.exe
```

## Gameplay

Controls: arrows / I J K M / A Z move, Space munches, Enter pauses, Esc asks
to quit.  Alt+S toggles sound effects, Alt+M toggles music and Alt+P switches
between AdLib (YM3812) and PC-speaker effects.  Options can change difficulty,
edit content ranges, erase Hall of Fame, set password and toggle joystick.
`nm.cfg` in the working directory is loaded/saved in the original MECC
configuration format; if absent the embedded `CONF` defaults are used.

Debug helpers: `./build/nm --dump` writes PPM screenshots to `/tmp/opencode`,
`./build/nm --selftest` runs headless gameplay/HOF smoke tests.
