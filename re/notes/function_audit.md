# Function-level source conformance audit (2026-12-17)

## Method

Compared every game-specific C module against the original routine-level
disassembly (`re/disasm/modules/`) and the Ghidra 11.1.2 decompilation exports
(`/tmp/opencode/ghidra_export/functions.tsv` + `decomp/*.c`) for
`re/work/NM_UNP.EXE`.  Audited call/return behavior, conditions, arithmetic,
RNG consumption, state variables, event/job timing, input semantics and
side effects rather than only rendered output.  Claims were re-checked against
the flat assembly before changing code (several initial leads were rejected
when a caller-level path already handled them).

## Fixed in this pass

### Sound (`src/sound.c`)
* Opcode `0xAB` attenuation is now added to both operator level bytes
  (`0x40`/`0x43`) with the original `0..0x3F` clamp, matching `0x15B0`/`0x15E8`.
* Opcode `0xC3` emits the original BD cleanup write (`[0x3BC] & 0xC0`) before
  re-decoding its operand.
* Opcodes `0xAE`/`0xAF` update and write the BD rhythm/depth bits.
* Every ordinary stream launch now uses the complete original six-write
  `0x16D5` sequence including the second `B0+ch = 0x20` write.
* Speaker key-off now disables the speaker on every key-off path (`0x1497`);
  scheduled frequencies `<= 0x12` are ignored (`0x26941`) instead of becoming
  silence, preserving the previous tone.
* Music-class events forward every low-7-bit stream index (with the original
  driver/device/music gating) instead of dropping unlisted indices.

### UI/input/data (`src/ui.c`, `src/main.c`, `src/data.c`, `src/event.c`)
* Joystick repeat-delay keys corrected: `+`/`=` decrement, `-`/`_` increment,
  one step per press, gated by any joystick flag.
* Plain list screens accept Enter only (Space no longer activates main menu,
  mode/Hall select, Options or Difficulty).
* Main-menu Escape enters attract/demo instead of quitting.
* Play-instructions prompt: No/other keys proceed to mode select; Yes shows
  instructions and then mode select; only Esc (at the prompt or in
  instructions) returns to the main menu.
* Mode/Hall selector now has no synthetic all-six fallback, auto-selects a
  single enabled mode, and initializes/updates the remembered mode.
* Set Content Enter with exactly one normal game clears Challenge; sequence
  values persist as 1=in-order / 0=random and difficulty presets convert the
  working 1/2 representation correctly. Max-multiplier confirm accepts Space
  as well as Enter, and all DS:0x864 content prompts accept left-click Space.
* Operations dialog supports Left/Right/Home/End/digit list navigation.
* Joystick polling requires runtime bits 0 and 1 and honors repeat-suppress
  bits `0x0C`; config load sets `0x17FE` ready when activating calibration.
* Calibration uses the original three-sample `0x13244` probe with provisional
  `sum +/- sum/4` thresholds; Escape executes the current capture step before
  exiting (skipping only the final config save).
* Wait prompts use the original DS:0x864 key list (Esc/Enter/Space) and
  left-click coercion to Space for Info/Hall/calibration/modals; post-delete
  empty Hall erase waits use DS:0x801 (Esc/Enter/right-release, ignoring
  Space/left-click), while initial-empty waits use DS:0x864.
* Non-qualifying game end clears displayed name/score so the Hall cannot
  highlight a stale entry.
* Config load error path reports the original messages and exits for custom
  files while the default filename falls back and rewrites the default config;
  config validation matches original word-version/HoF checks.
* Event flag 1 now aliases the physical input-queue count word.
* Alt+M/Alt+P from Hall now stop sound, wait 15 ticks, clear events and enter
  the main menu.
* Save-failure dialog snapshots/restores the pre-save screen and blocks the
  caller transition until dismissed.

### Graphics (`src/gfx.c`)
* `gfx_draw_pcx_full` no longer clears outside the PCX rectangle.
* Proportional 5x8 text width/draw skip bytes outside the original font range
  (`0x20..0x7A`).

### Attract (`src/attract.c`)
* Demo exit stops sound when the exit request begins (moved to
  `attract_request_exit`, still before the 15-tick wait).


### Gameplay / modals / scene (`src/draw.c`, `src/game.c`, `src/scene.c`)
* Multiples/Factors wrong-answer modal text now matches the original quoted
  template: `"N is not a multiple/factor of T".` (DS `0x12B4`/`0x132B`).
* Cutscene teardown now waits for the next public PIT job pass after the scene
  actor list finishes, and uses the original strict `>` wait semantics for
  the 50-tick hold (51 transitions), matching `0xF26B`/`0xA7E:945`.
* Scene VM opcode `0x07` now follows the original first-visit/zero-count loop
  path (`0x6C4E`) instead of exiting on a zero count.
* Scene opcode `0x0D` callback values are forwarded as full 16-bit sound event
  IDs (no `<= 0xFF` drop).

## Verified correct / rejected leads
* Attract transition wipes were already advanced by `game_update`'s top-level
  transition tick; adding a second advance in `attract_update` doubled the
  speed and was reverted.
* The original config version check is a 16-bit word at `+4` (`cmp word`),
  not a 32-bit dword; the C word check was retained.
* The dead-muncher draw lead was rejected after checking the caller `0x114CF`:
  it only calls `0x11F26` when the current or target cell produces a nonzero
  cell-flag word, so when `kill_muncher` sets both to `-1` the original skips
  the sprite as the port already did.
* Joystick repeat-delay beep feedback `0xD307` is now emitted through
  `sound_joy_beep` when a delay step actually changes.

## Remaining known residuals (not normal shipped-path mismatches)

* DOS mouse library internals (motion hover, drag, right-button queue codes,
  software cursor show/hide, and demo mouse dispatch) are represented by the
  SDL left-click/select-then-activate bridge plus the original screen hit
  tests; full INT 33h behavior is not reproduced.
* PCX Effects API validation/return codes (`0x1FAFC` etc.) and per-frame ESC
  abort polling are not exposed; shipped transitions use valid VGA delay-2
  calls and the abort flag is never set by the game.
* Scheduler invalid job-mask types/global mask edge cases and `0xFE` scene
  actor callback hooks are not exercised by shipped data.
* General `0xABF5` flag-bit-`0x02` save-under/restore is emulated by full
  redraws (pixel oracle matches); the config-save-error dialog now snapshots
  and restores the prior framebuffer.
* Scene dirty-region splitting uses old/current bounding rectangles instead
  of exact `0x7255` difference rectangles; opaque actor blits match the
  oracle frames.
* Platform-specific startup fatal dialogs, CGA/EGA fallback assets, and
  conditional network/product-license screen fields remain intentionally
  replaced by embedded VGA assets/SDL2.
* Malformed external config with a Factors range lacking a divisor gap keeps
  a bounded defensive fallback instead of reproducing the original infinite
  loop.
