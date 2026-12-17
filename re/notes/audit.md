# Disassembly-to-C audit

This audit covers every per-module disassembly in `re/disasm/modules/`
(`m_00000.asm` through `m_27340.asm`, 148 modules).  For each module I checked
the function-entry table, call graph, string/resource references, and compared
it with `src/*.c`, `src/*.h`, and the notes.

## Verdict

The *core game* is substantially implemented, and the sound, resource and
graphics data are embedded as required.  However, **not every original
behavior in the disassembly has a 1:1 C equivalent**.  The material gaps are:

1. **PCX Effects screen transitions are missing** (`0x1faf0`/`0x1fce0`, driven
   through `0x10fb0`).  This includes the cyan/white wipes around cutscenes,
   and the same wipe helper is used when entering the game screen/menus.
2. **Cutscene start/teardown timings and blank screens are incomplete**.
3. **Mouse input is not implemented** (`0x0b5f0` INT 33h driver and the mouse
   paths in `0x0d050`, `0x0d430`, `0x13570`).  The C UI is keyboard-only.
4. **Joystick input and real calibration are not implemented** (`0x13050`).
   The C calibration screen is only a static Space-bar stepper.
5. **Set Content editor is simplified/incomplete**: missing the Modify Range
   dialog (`0x141e4`), F1 Help (`0x150e1`), Enter-accept save/apply and
   Escape-cancel/restore semantics (`0x1456d`, `0x15c0c`), and the original
   range-field workflow.
6. **Gameplay/logic discrepancies found at function level** (`0x0f710`,
   `0x10560`, `0x11080`, `0x12180`):
   - prime decoy index range is off by one; equality/inequality randomization
     and Challenge double-selection differ from assembly;
   - explanation/eaten modal text, example factorization line, line breaks and
     coordinates differ;
   - cell-flag cleanup after render retains `0x20/0x80` flags instead of the
     original `&= 0x40` clear;
   - Hall-of-Fame new-entry highlight (`[0x154a]`) and `wait_space` behavior
     are missing;
   - quit-confirm dialog is simplified: original `0x0c5b3` displays the prompt
     via `0xa7e:0x7db` and then invokes generic Yes/No choice dialog
     `0x1218:0xdef` with labels `" Yes "` / `" No "` and Y/y/N/n key bindings
     (plus arrow-key selection).
7. Several other UI flows are semantic reimplementations rather than exact
   ports (generic widget library `0x0d430`, confirmation dialogs, exact
   scheduler timing and PCX animation replacement).
8. The global scene-bank sound shift `[0x138a]+3` in `0x10d2b` applies to all
   ordinary sound events while a scene bank is active; C only applies `+3`
   manually to scene opcode-0D callbacks.
9. VGA-only assets are embedded; CGA/EGA fallback paths selected by `0x61be`
   are not reproduced.
10. The note in `src/sound.c`/`src/sound.h` that the sound sequencer is at
   `0x6260` was a documentation error (fixed): `0x6260` is the PCX animation
   library. The MECC sound sequencer lives inside module `0x00000` (roughly
   `0x0930..0x153e`), plus wrapper `0x10d20`.

`./build/nm --selftest` passes, but it only exercises basic board modes,
Hall-of-Fame insertion, sound decoding and demo entry/exit; it does not cover
the gaps above.

## Remediation status

The functional/gameplay/UI gaps listed above have been implemented in the C
port:

- **Transitions/cutscenes**: added the complete PCX Effects 1.03 engine
  (all effects 0..9, orientations, RNG, speed/delay semantics) in `gfx.c`
  with frame-by-frame original oracle tests, used for UI state changes and
  board entry; cutscene action now
  performs cyan wipe, 15 PIT-tick hold, scene load, palette-entry-0 white,
  reverse white wipe, 10 ms pre-music delay, ~9.7125 Hz scene ticking,
  50-tick interruptible teardown hold, sound stop, 15-tick wait and scene-bank
  unload; cutscene key-skip removed.
- **Sound scene bank**: `0x10d20`-style `[0x138a]+3` routing implemented for
  all ordinary events from the active ADLI scene bank; scene callbacks use it
  instead of manually adding 3.
- **Cell generation/logic**: fixed prime decoy index range, relation RNG
  condition, Challenge single selection in `next_level`, unbounded generation
  loop, and removed config clamping/filling.
- **Explanation/eaten modals**: restored prime prefix/example factorization,
  expression/result modal formatting, two-line eaten modal, normal/demo
  coordinates, and original prompt text/centering.
- **Board state/rendering**: eaten-cell blackout, `flags &= 0x40` cleanup,
  direct lives frame index, info sprite board clipping, quit-prompt text and
  any-non-Y-cancel semantics.
- **Scene VM**: opcode `0x00` no-op, frame wrap on ops 4/5/6, original
  retained-surface paint order (reverse script thread order; opcode `0x0c`'s
  `actor+0x30` value is never read by the original painter), opcode `0x0e`
  leaves the actor stamped in the surface without a persistent bake list, and
  original scene tick rate.
- **Joystick**: SDL joystick attach detection, axis captures and midpoint
  calibration thresholds persisted at cfg `0x86/0x88/0x8a/0x8c`, calibration
  semantics/flags and directional/button polling with repeat.
- **Mouse**: SDL mouse events mapped to UI widgets/screens and to the original
  board cell -> negative-key injection path (`0x137d6`).
- **UI**: Set Content working copy with Enter accept/save, Escape revert, full
  Modify Range and max-multiplier numeric dialogs, operation-mask editor, F1
  help pages, text-box flag `0x20`; Hall-of-Fame new-entry highlight and
  `wait_space` handling; original `0x07a9:1` config save-failure window
  (pixel-oracle verified); startup CPU-speed
  detection path (12/10 vs 8/6 px); removed non-original `L` key alias.

Platform-library replacements remain intentional: DOS copy-protection/disk/EMS
and product-registration screens, PCX Toolkit low-level drivers/font/EMS
routines, Turbo C runtime/math/stdio, and non-VGA CGA/EGA fallback asset paths.

## Module-by-module audit

### Game-specific and MECC UI modules

| Module | Original role | C mapping / audit status |
|---|---|---|
| `00000` | Turbo C startup/CRT plus **MECC GSND/PSND/ADLI sequencer** (`0x930..0x153e`) and runtime helpers | Sound bytecode decoder/port in `src/sound.c` (all streams 0..16 and scene scores verified); startup/CRT replaced by `main.c`/libc. Documentation address `0x6260` is wrong. |
| `06260` | PCX Programmer's Toolkit animation/actor/scene interpreter (`0x626:0/4b/232/567`) | Scene data/VM in `src/scene.c`, compositor/renderer in `src/game.c`. Semantics broadly ported, not the PCX toolkit internals; see latent opcode/frame-wrap/layer/paint-order differences below. |
| `07480` | MECC disk/copy-protection/network/member file checks and error prompts | Intentionally replaced by embedded assets; no disk/copy-protection flow in C. |
| `07a90` | DOS critical-error/file helper wrapper | Platform error handling replaced by libc/SDL2. |
| `07e70` | Core gameplay entities, scoring, jobs, troggles, safe zones, demo controller | Ported to `src/game.c` (verified function-level mapping, including helpers `0x7fd4`, `0x8878`, `0x8b14`, `0x8eef`, `0x9220`, `0x9789`, etc.). |
| `0a200` | Hall of Fame storage/formatting/config support | `src/data.c`, `src/ui.c` cover load/insert/format/erase paths; exact modal/widget details are hand-coded. |
| `0a7e0` | UI primitives: rectangles/borders, text box, number formatting, form/input dialogs, timed wait/event pump (`0xb125`) | `src/gfx.c` and `src/ui.c` cover core drawing/text-box/list primitives; modal form/input helpers are only approximated where screens use them. Timed wait behavior is not a 1:1 timer/key pump. |
| `0b5f0` | Mouse/keyboard input library: INT 33h mouse show/hide/poll/button/hit-test, key translation | Keyboard replaced by SDL2 in `main.c`/`ui.c`/`game.c`; **mouse support missing**. |
| `0bc90` | Config load/default/save/validation and error UI, `nm.cfg`, `nomouse` handling | Core load/save/defaults in `src/data.c`; DOS error dialogs and some environment/config behaviors omitted. |
| `0c5b0` | Mode names, Hall-of-Fame name formatting, play-again prompt helpers | Ported in `src/ui.c`/`src/game.c`. |
| `0c9a0` | Startup graphics/resource initialization, CPU-speed detection (`0xc9ad`), hardware/error checks and version/logo draw | `src/ui.c`, `src/main.c`, `src/gfx.c`, assets. Logo animation ported; CPU-bound original animation is stepped at 60 Hz by design. CPU speed mode (8/6 vs 12/10 px) and fatal/CGA error paths are omitted. |
| `0d050` | Top-level input/event dispatcher, key-to-action mapping, Alt+S/M/P shortcuts, **mouse event branch** | Keyboard/Alt shortcuts in `main.c`/`ui.c`/`game.c`; **mouse branch missing**. |
| `0d330` | Keyboard interrupt hook / hotkey trap | Replaced by SDL2 event loop. |
| `0d430` | Generic widget/list/button/scroll/edit library with mouse hit-testing and drag support | C uses hand-coded screen lists/drawers. Keyboard selection works for main screens; mouse/widget scrolling/drag/hit-test and some focus behaviors are missing. |
| `0ea20` | Options screens: difficulty, content, erase, password prompt/editor, joystick toggle/calibration entry | `src/ui.c` has all screen states, but calibration is a stub and some confirm/error dialog details differ. |
| `0f100` | Cutscene action 6: shuffle order, **cyan wipe in, setup, palette white, white wipe in, 10 ms delay, music**, per-tick animation job, teardown scheduling | `src/game.c` `start_level_cartoon`/`load_scene_script`/`game_update`/`finish_level_cartoon` implement script/audio, but **transition phases/holds/unload timing are missing**; scene ticks at 6/60 s instead of original 3 PIT ticks, and next-action jobs are not modeled. |
| `0f330` | Scene setup (`0xf33d`): sound stop, 15 PIT-tick wait, bank load, actor/resource setup; teardown (`0xf3b5`): unload scene art, 50-tick interruptible hold, stop sound, 15-tick wait, unload bank | Setup/load and sound-bank selection partly in `src/game.c`/`sound.c`; **teardown holds, resource-unload sequence, tick waits missing**; setup does not emit cyan/white transition. |
| `0f710` | Target generation, cell generation, expressions, decoys, number formatting | Ported in `src/game.c`. |
| `10560` | Wrong-answer / eaten-by-troggle explanation modal text/drawing | Modal state/text in `src/game.c`; functionally ported. |
| `10cf0` | Small rectangle/UI helper | Replaced by `gfx_fill_rect`/UI helpers. |
| `10d20` | Resident sound wrapper, event dispatch, Alt shortcuts, hardware detect, wait helper | `src/sound.c`/`main.c` implement sound wrapper/events/toggles; wait helper uses 60 Hz approximations rather than exact PIT ticks. |
| `10fb0` | Blank-screen helper: config wipe, select cyan/black resource (`17a2/3`, `17a4/5`), call PCX Effects, hide/restore mouse | **Not ported**: no PCX Effects wipe in C. |
| `11050` | Board-clear next-action scheduling helper | Level progression in `src/game.c`; scheduler details simplified. |
| `11080` | Cell/entity/safe-zone drawing (`0x11080`, `0x1117e`, `0x114cf`, `0x1158f`) | `game_draw_board_scene`, `draw_safe_markers`, `draw_entity_11f26` in `src/game.c`. |
| `115b0` | Game screen setup and screen transition (`0x1175a` wipe in/out, lines/borders) | Setup/board drawing in `src/game.c`; **screen transition wipes missing**. |
| `117a0` | HUD: rule header, score, lives, level, Troggle/Time-out banners | `src/game.c` HUD drawing. |
| `11e90` | Entity/BTMP sprite drawing and clipping (`0x11f26`, `0x120d2`) | `src/gfx.c`/`src/game.c`. |
| `12180` | Startup/controller/action screens: version, title, menus, instructions, Hall of Fame, demo setup, screen actions | `src/ui.c`/`src/game.c` cover states; **screen transition/wipe helper and exact job scheduling/timing are missing**; some dialog/widget details hand-coded. |
| `13000` | Continuation of an earlier UI/key-processing function (module boundary splits the routine; not a joystick entry point) | Keyboard/UI flow in `src/ui.c`; no separate C routine needed. |
| `13050` | Joystick calibration (port `0x201`, threshold computation) and directional polling/repeat | **Not ported functionally**: prompt stepper only, no port reads, thresholds, or joystick control. |
| `13570` | Action dispatcher (actions 1..14,100), keyboard scaling/mapping, mouse/action job dispatch | C game handlers cover actions semantically; action-table scheduling, keyboard action job flow and **mouse dispatch** omitted/simplified. |
| `138b0` | MECC text/UI drawing wrappers over PCX Text/FX library | Replaced by `src/gfx.c`/`src/ui.c`; not every wrapper/dialog detail is mirrored. |
| `13c80` | PCX text/cursor support/wrapper routines | Replaced by custom C text rendering; original cursor allocation/rendering library not ported. |
| `141e0` | Set Content screen, **Modify Range dialog (`0x141e4`)**, apply/cancel, F1 Help (`0x150e1`), difficulty screen, erase Hall of Fame, confirmation dialogs, content row formatting | `src/ui.c` has difficulty/erase/content screens; **range dialog, F1 Help, working-copy cancel/restore, Enter accept/save and original field workflow are missing**. Other modal confirmations are simplified. |
| `15d20` | MECC resource manager: load/unload/locate resources, disk-swap prompts, EMS expansion | Replaced by generated C arrays in `src/assets.c`; intentionally not disk-backed. |

### PCX Toolkit / MECC runtime / library modules

None of these contain game-specific gameplay logic, but they are part of the
disassembly and are mapped as follows:

| Module(s) | Original role | Status in C |
|---|---|---|
| `16520` | PCX Toolkit job scheduler (`pDoJobs`, `pFindJob`, `pAddJob1/2`, `pSetEvent`, `pSetJob`) | Semantics reproduced by `Job`/`job_*`/`set_event`/`scheduler_tick` in `src/game.c`; exact 16-slot scheduler, action-job dispatch and frame timing are not 1:1. |
| `16c90`, `17980` | PCX Toolkit display/mode manager, mode table, image descriptor helpers | Replaced by `assets.c`/`gfx.c`/SDL2. |
| `18570`, `18930`, `18a80`, `18dc0` | PCX Toolkit DOS file/resource I/O helpers | Replaced by embedded arrays. |
| `18f90`, `19a80` | PCX Toolkit image decode / VGA/EGA blit and palette helpers | Core PCX blit implemented in `gfx.c`; only active VGA indexed path needed. |
| `19d90`, `19fd0`, `1a190` | PCX Toolkit EMS memory manager (INT 67h) | Replaced by normal C memory. |
| `1a250`, `1ae10`, `1bce0` | PCX Toolkit graphics drivers (mode 13h, EGA/planar, SVGA variants), clipping/palette | Mode 13h indexed framebuffer path in `gfx.c`/`main.c`; other display drivers intentionally unused. |
| `1c650`, `1cff0`, `1d230`, `1d570`, `1d790`, `1d9c0`, `1eaf0`, `1f080`, `1f3d0`, `1f610`, `1f820` | PCX Text 1.02: font load/parse, glyph metrics, scaling, text output, text cursors | MECC GFT fonts rendered in `gfx.c`; text library internals replaced. |
| `1faf0` | PCX Effects 1.03 API/config: effect table (`Wipe`, `Split`, `Crush`, `Slide`, `Sand`, `Drip`, `Explode`, `Diagonal`, `Spiral`, `Random`), speed/delay/effect selection, RNG seeding | **Effect API not ported**; only hand-matched attract wipe frames exist in `game.c`. `0x10fb0` uses effect 6 (Wipe) for blank transitions, so this gap is user-visible in cutscenes/screens. |
| `1fce0`, `20950`, `20d50` | PCX Effects 1.03 transition engines, per-frame blits, calibrated delay and ESC abort | **Not ported** for game/cutscene transitions; attract wipes are hand-coded approximations. `20d5:92` delay/abort behavior missing. |
| `20e70` | PCX Effects RNG + Turbo C emulated/x87 math runtime | RNG semantics represented by Turbo C LCG in `game.c`; math replaced by libm. |
| `23940`, `239f0`, `23a00`, `23a90`, `23ac0`, `240d0`, `24110`, `242f0` | Turbo C floating-point runtime/error/formatting | Replaced by C runtime/libm. |
| `243b0`, `243e0`, `24450`, `24760`, `248c0`, `248e0`, `24a80`, `24ad0`, `24b00`, `24b30`, `24b50`, `24c20`, `24c40`, `24da0`, `24df0`, `24e30`, `24e50` | Turbo C exit/heap/DOS file/integer-string runtime | Replaced by libc. |
| `24f50`, `24f90`, `24fb0`, `24fe0`, `25010`, `25030`, `25070`, `25090`, `25180`, `251a0`, `25420`, `25470`, `259e0`, `259f0`, `25a80`, `25ac0`, `25de0`, `25e60`, `25ea0`, `25ed0` | Turbo C string/memory/printf/stdio runtime | Replaced by libc. |
| `25f00`, `26060`, `260c0`, `260d0`, `260e0`, `26170`, `26220`, `26240`, `26270`, `262e0`, `26300`, `26330`, `263c0`, `26450`, `26460`, `26500`, `26520`, `26560`, `26700`, `268d0`, `268e0`, `26910`, `26940`, `26970`, `269f0`, `26a90`, `26ad0`, `26af0`, `26b30`, `26b60`, `26bd0`, `26c00`, `26f50`, `26f80`, `27240`, `272e0` | Turbo C conio/cursor/ctype/time/DOS/sound/case helpers | Replaced by libc/SDL2. (`26170:2` is the original calibrated delay used by cutscene transition code.) |
| `27340` | Loaded DGROUP data/strings | Game data/resources extracted to `assets.c`; strings/tables recovered into `re/notes`/C constants. |

## Additional function-level findings

These concrete mismatches were found by comparing individual routines:

- **Cell generation (`0x0f710` / `src/game.c`)**
  - Prime decoy at `0xff53` calls `rand(0, max_idx-1)` (indices `0..max_idx-2`);
    C uses `nm_rand(0, maxi)` (indices `0..maxi-1`) and can emit wrong decoy
    values.
  - `0xfb16` randomizes `ineq_rel` whenever `mode != 4` **or**
    `target[4] != 1`; C updates it only for `mode == 4`, consuming fewer RNG
    values and potentially leaving stale relation state.
  - Challenge mode is randomized twice at game start in C (`game_start` then
    `next_level`), compared with one selection at `0xfad9`.
  - `next_level` caps board regeneration at 100 attempts; original loops until
    at least two positive cells exist.
  - C clamps/fills malformed config values (`max_mult`, empty operation masks)
    that the original trusts.

- **Explanation/eaten modals (`0x10560` / `src/game.c`)**
  - Prime modal lacks the `The number "N" is not prime.` prefix and the
    `Example:` factorization line (`0x10b8b`).
  - Equality/inequality modal does not format the actual cell expression and
    expected result via `0x103f6`; C uses generic fallback wording.
  - Eaten modal is two lines in the original (`... eaten by a` / `Trogglus
    <species>.`) and has separate normal/demo vertical coordinates (88/98 vs
    93/103); C draws one line at y=93 every time.
  - Prompt string in original is `Press SPACE BAR to continue` (no period),
    centered with `164 - width/2`; C adds a period and centers with
    `160 - width/2`.

- **Board rendering/flag lifecycle (`0x11080`, `0x117a0`)**
  - Original dirty-cell renderer blacks out flag `0xa0` cells and at end clears
    cell flags to `0x40` (`cell_flags &= 0x40`); C redraws everything and only
    clears `0x10|0x08`, retaining `0x20/0x80` across frames.
  - Original quit-confirm (`0x0c5b3`) draws the `0xc3` text box
    (`\n\nDo you really want to quit?\n\n\n`) and then the generic Yes/No
    selection widget (`0x1218:0xdef`, config `DS:0x98a` -> `" Yes "` at
    (115,110), `" No "` at (165,110), initial selection No; Left/Y/y select
    Yes, Right/N/n select No, Enter confirms, Esc cancels, others ignored).
    C now implements that box geometry and selectable choices.
  - Lives icon fallback frame when state is outside 1..3 differs from original
    direct `15 + state`.
  - Info-page sprite metadata is drawn through `gfx_draw_btmp_frame` without
    the original `0x120d2 -> 0x11f26` board-clipping path (latent while all
    metadata lies inside the board).

- **Hall of Fame (`0x12180` / `src/ui.c`)**
  - Original Hall-of-Fame display compares each score against `[0x154a]` and
    highlights/inverts the newly inserted entry; C has no new-entry argument
    or highlight behavior.
  - `ui_enter_hall(mode, wait_space)` ignores `wait_space`; original
    distinguishes the `arg == 7` waiting/footer path from any-key mode.

- **Sound scene-bank behavior (`0x10d20` / `src/sound.c`)**
  - While `DS:138a` is set, `0x10d2b` adds `+3` to **all** ordinary sound
    events (`(id & 0x7f)`); C only adds `+3` manually to scene opcode-0D
    callbacks.
  - C ignores music-class events other than streams 16/38, whereas the
    original forwards `id & 0x7f` to the driver.

- **Cutscene gate (`0x0f101` / `src/game.c`)**
  - Original checks `0x5aab` before entering the level%3 cartoon path; C does
    not carry this state explicitly (it relies on demo/game separation).
  - C allows any key to skip a cutscene; original completion is driven by the
    script/animation/time state.
  - Teardown in C stops sound and calls `next_level()` immediately; original
    restores flags/resources/palette, unloads/reloads sound banks and waits the
    15/50-tick intervals before scheduling the next action.

- **Scene VM (`0x06260` / `src/scene.c`)**
  - Opcode `0x00` is a no-op/advance in the original command interpreter; C
    treats it as fatal/end (latent for shipped SCPT scripts).
  - Ops `0x04/0x05/0x06` lack original modulo-frame-count wrapping
    (`actor+0x62..0x66`), so an out-of-range frame silently fails to draw.
  - Opcode `0x0c` layer is stored but ignored by the C compositor; original
    frame metadata, cached rectangles, paint order/layer semantics and baked
    arrays from opcode `0x0e` are not reproduced exactly.
  - Scene clock is exactly 6/60 s = 10 Hz vs original 3 PIT ticks ≈ 9.71 Hz.

- **Startup/config/input edge behavior (`0x0bc90`, `0x0c9a0`, `0x0c5b0`,
  `0x0d050`, `0x0d430`, `0x0ea20`, `0x0a7e0`)**
  - C omits CPU-speed detection (`0xc9ad`): original selects 8/6 px movement
    speeds on slow machines vs 12/10 px; C always uses 12/10.
  - Config error/repair, save-failure/write-protect dialogs and some `.CFG`
    path/validation behavior are omitted; save failures are silent.
  - Quit prompt ignores keys other than Y/N/Esc, while original defaults to
    `'n'` and any non-Y cancels; C's custom box/extra `Y = yes N = no` text is
    not original.
  - Text-box flag `0x20`, generic modal wait/input and virtual mouse cursor
    paths in `0x0a7e0` are simplified/omitted.
  - C key mapping adds extra aliases (`A/Z/L` etc.) beyond original mapping;
    SDL key repeat is ignored.
  - C does not implement config calibration byte persistence for joystick
    fields (`0x86..0x8c`).

## Detailed gap evidence

### Cutscene/screen transition phases (missing)

`0x0f101` (action 6), `0x10fb0`, `0x115b0:0x175a`, `0x12180:0x1220d/0x12b1f`:
- `0x10fb:0xf` stores wipe parameters (`0x1faf:0xda([0x5df8])`,
  `0x1faf:0x82(0x0a)`).
- `0x10fb:0x22(mode)` selects effect 6 via `0x1faf:0x0c(6)`, loads resource
  `0x17a3`/`0x17a5` (solid cyan/black at VGA), and calls
  `0x1fce:0x08` — a PCX Effects wipe, not an instantaneous fill.
- Cutscene start (`0x0f1ba` onward) does: save mouse state -> wipe to cyan
  `0x17a3` -> install scene job -> `0x0f33d` scene setup (sound stop, 15 PIT
  tick wait, resource/bank load) -> set DAC entry 0 to white (`0x4491`) ->
  wipe to white `0x17a5` -> `0x2617:2(10 ms)` delay -> start sound event
  `0xa6` (ADLI scene score).
- Teardown (`0x0f2f7`/`0x0f3b5`) destroys the PCX animation, restores flags,
  unloads scene resources, waits `0x32` (50) PIT ticks with event/key pump via
  `0xa7e:0x945`, stops sound, waits 15 PIT ticks (`0x10d2:0x223(0xf)`),
  unloads the scene bank (`0x0f4fd`), stops sound again, advances scene order,
  and restores mouse/display state before scheduling the next game action.
- `0x1175a` (game screen setup) uses the same wipe helper to transition board
  colors before drawing the new screen.
- Current C (`src/game.c` `load_scene_script`, `finish_level_cartoon`,
  `game_update`) starts/ends scenes immediately, draws the scene surface
  directly, starts music immediately, and does not model the cyan/white wipes,
  15/50-tick holds, 10 ms delay, or scene-bank unload timing. `src/ui.c`
  switches UI screens without wipes.

### Joystick (missing hardware behavior)

`0x13050`:
- `0x1305d` calibration reads game port `0x201` via `0x131cb`/`0x131f2`,
  computes axis thresholds at `0x61e2/0x61e4/0x61e6/0x61e8`, sets calibration
  flags (`0x5aaa` bit 2, `0x17fe`), and saves config via `0xea2:0x654`.
- `0x1330c`/`0x133b0` poll direction/repeat using those thresholds.
- Current C (`src/ui.c` `draw_option_calibrate`, `ST_OPT_CALIBRATE`) only
  advances text prompts on Space/Enter, sets config bit 1 and saves. No port
  reads, no calibration values, and no joystick navigation/movement in UI or
  game.

### Mouse (missing)

`0x0b5f0` implements INT 33h mouse initialization, show/hide
(`0x306`/`0x685`), poll/key translation (`0x29b`/`0x3bb`), and hit-test
(`0x5e7`). `0x0d050` handles mouse event type 2; `0x0d430` widget code handles
mouse hover/drag/click/scroll; `0x07a90`/`0x0a7e0` hide/show mouse around
drawing. Current C handles only SDL keyboard/text events (`src/main.c`),
keyboard UI/game input (`ui.c`/`game.c`), and never queries or routes mouse
clicks.

### Set Content editor (incomplete)

`0x141e0` / `0x1489c` / `0x141e4`:
- Original keeps a working config copy; Escape restores/cancels
  (`0x141e:0x1a2c`), Enter applies/saves (`0x1456d`, `0x0ea2:0x654`).
- Selecting the Range column opens the full `Modify Range` modal screen
  (`0x141e4`) showing allowable/current/lower/upper limits and numeric input
  dialogs (`DS:23d2..2438`), then returns to the content table.
- F1 opens help (`0x141e:0xf01` = `0x150e1`).
- Current C (`src/ui.c` `update_content_from_keys`, `ST_OPT_CONTENT`) directly
  edits live `g_cfg` with arrows/+/-, splits Range into two fields, ignores
  Enter accept/apply and F1, and Escape leaves modifications in place instead
  of reverting. `src/main.c` `map_key` also does not map F1.

### Scheduler/timing/UI details

- Original `0x16520` scheduler supports 16 job slots, event masks, periodic
  countdowns, reload, action dispatch through `0x13570`, and job-triggered
  actions. C's `src/game.c` Job engine is a gameplay-tailored approximation;
  scene/UI jobs and transition next-action jobs (e.g. action 6 -> 5/6 after
  100 ticks) are not modeled. Scene ticks use `g_scene_accum >= 6` at 60 Hz
  (10 Hz) instead of original 3 public PIT ticks (~9.7125 Hz).
- Generic widget/confirm dialogs (`0xd430`, `0x0a7e0`, `0x141e0`, `0x0ea20`)
  are reimplemented with hand-coded lists/boxes; mouse, drag/scroll, numeric
  input modal, help and some exact confirmation wording/geometry differ.
- Startup/logo and attract timings are approximations (60 Hz stepping, wall
  clock idle timeout, hand-matched attract wipe frames) rather than the
  original tick/job/effect engine.
- Original VGA/EGA/CGA variant selection (`0x61be` and paired PCX ids such as
  `17a2/17a3`, `17a4/17a5`, scene `7dc/7dd`) only has the VGA assets/path in C.

## Things verified as covered

- Gameplay entities/jobs/species/collision/scoring/levels/safe zones/demo
  controller (`0x07e70`, `0x0f710`, `0x10560`, `0x115b0`, `0x11080`, `0x117a0`,
  `0x11e90`).
- Sound stream decoding for GSND/PSND/ADLI, stream playback, scene bank
  scores, stream-38 conductor, PC-speaker/YM3812 output (`0x00000` sound
  engine + `0x10d20`; `src/sound.c`).
- Embedded original resources and PCX/BTMP/fonts rendering (`src/assets.c`,
  `gfx.c`).
- Major UI screens and keyboard flows exist (`src/ui.c`), including version,
  title/menu, instructions, mode/HOF, options, password, difficulty, erase,
  name entry, play again.
- Cutscene SCPT VM, thread orders, retained-surface rendering and ADLI music
  (`src/scene.c`, `src/game.c`, `src/sound.c`).

## Follow-up complete audit pass (2026-12-17)

A second full source-vs-disassembly audit was performed over all gameplay,
data, input, sound, UI, graphics, scene, and transition code.  The concrete
mismatches found and corrected are listed in `re/notes/port_modules.md`
("Complete source-vs-original audit pass").  Highlights: inverted CPU-speed
threshold, prime composite-decoy interval, scheduler/job event flags, troggle
species/dirty/overlap side effects, event queue semantics, Alt+P shutdown,
digit-arrow aliases and key repeat, cutscene sound-stop ordering and strict
15-tick waits, original PCX Effects calibrated frame delay, menu/options
selection preservation, Set Content no-games modal and mask navigation,
text-input Left/Home editing, title/demo exit dwell, attract 900-tick idle
timeout, modal/Troggle/info/scene drawing fixes, and score-clamp timing.

Residual known non-1:1 areas are platform/diagnostic paths rather than core
gameplay: malformed-config error dialogs and DOS command-line `.cfg` argument
selection, plus the unused scene opcode `0xfe` callback and effect-9 timer
seeding.  All CTest suites, selftest, UI oracle (70 screens), cutscene oracle
(48,501 checks), PCX Effects oracle (16,164 checks), and UI white-box suite
(668 checks) pass.

Follow-up rendering fix: board drawing now follows the original `0x1117e`
order (erase eaten interiors -> muncher -> cell text/borders/safe markers ->
troggles -> cell-flag cleanup), so moving muncher no longer paints over cell
dividing lines.

Ghidra conformance audit (2026-12-17): headless Ghidra 11.1.2 was run over
`NM_UNP.EXE` (825 functions, 823 decompiled) and compared to `src/`; see
`re/notes/ghidra_audit.md` and `re/tools/ghidra/` for the full methodology,
fixed mismatches, and residual platform/latent exclusions.

Render-order audit (2026-12-17): see `re/notes/render_order_audit.md` for
z-order findings/fixes (quit-confirm over modal, demo modal prompt, scene
previous-state compositing, opcode callback/dirty ordering, scene clear index,
banner/safe-marker order) and remaining pixel-equivalent/latent differences.
