# Number Munchers (MECC, 1990) – assembly-driven C/SDL2 reconstruction

A 1:1 reconstruction of MECC's 1990 DOS *Number Munchers* built from the
original executable and resource files in `original/`, based on the game from
<https://archive.org/details/NUMBER_VGA>.

## Build & run

```sh
cmake -S . -B build
cmake --build build
./build/nmunchers
```

The game starts fullscreen by default with aspect-correct scaling. Use
`--windowed` to run in a window (or pass `--fullscreen` explicitly):

```sh
./build/nmunchers --windowed
```

## Tests

Gameplay and cutscene unit tests run the original DOS code under Unicorn and
compare the results with the C port (requires the Unicorn development
library):

```sh
cmake --build build -j
ctest --test-dir build --output-on-failure
```

## Gameplay

- **Move:** Arrow keys, `I`/`J`/`K`/`M`, or `A`/`Z`
- **Munch:** `Space`
- **Pause:** `Enter`
- **Quit:** `Esc` (asks for confirmation)
- **Toggle sound effects:** `Alt+S`
- **Toggle music:** `Alt+M`
- **Switch effects device:** `Alt+P` (AdLib/YM3812 or PC speaker)

Options can change difficulty, edit content ranges, erase the Hall of Fame, set
the password, and toggle the joystick.

`nm.cfg` in the working directory is loaded and saved in the original MECC
configuration format; if absent, the embedded `CONF` defaults are used.
