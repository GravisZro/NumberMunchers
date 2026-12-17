# Ghidra conformance audit (2026-12-17)

## Method

* Tool: Ghidra 11.1.2 headless (`analyzeHeadless`), on `re/work/NM_UNP.EXE`.
* Import/analysis: 825 functions recovered; 823 decompiled to C-like
  pseudocode.  Flat address mapping: Ghidra `seg:off` -> `seg*16+off-0x10000`
  (DOS loader placed the load module at paragraph `0x1000`), matching the
  addresses in `re/disasm/modules/` and comments in `src/`.
* Export scripts are in `re/tools/ghidra/` (`ExportFunctions.py`,
  `DecompileAll.py`).
* Twelve complex jump-table functions failed Ghidra's decompiler (including
  `0x8099`, `0x81de`, `0x85c1`, `0x8bba`, `0x944d`, `0x9b16`, `0x9e8a`,
  `0xd05b`, `0xe091`, `0xe7e3`, `0xf787`, `0x103f6`); those and the effect
  handler region (`0x20950`) were cross-checked with the flat disassembly and
  the existing Unicorn pixel/state oracles.
* Audited all game-specific modules (`0x00000` sound engine, `0x06260` scene
  VM, `0x07e70..0x15d20`, `0x16520` scheduler, `0x1faf0..0x20e70` PCX
  Effects) against `src/`, focusing on concrete behavioral differences rather
  than platform/Turbo-C library internals.

## Mismatches found and fixed in this pass

* **Gameplay/troggle** (`src/game.c`, `src/troggle.c`, `src/job.c`,
  `src/event.c`, `src/mathfuncs.c`):
  * job-5 restore resets only the 32-bit count (not reload);
  * player-bite death falls through to the cannibal-retreat loop when the
    player survives, and returns early with 0x88b2 when lives < 0/demo;
  * respawn leaves muncher pixel/target state untouched (no re-pick/snap);
  * species roulette boundary now matches `remaining > 0` loop (`r <= acc`);
  * board-clear scheduling no longer suppressed by `game_over`;
  * saved troggle-cell values persist across levels as in original;
  * board setup restores `0x17fe` input-ready; muncher move no longer rejects
    cell `-1` early; job mask=1 changes arm the scheduler pending word;
  * commit/pop/event pending semantics and 9-key ring preserved.
* **UI/input** (`src/ui.c`, `src/game.c`, `src/main.c`, `src/data.c`,
  `src/sound.c`, `src/gfx.c`):
  * version-screen text uses original 319-px centering; key cannot skip the
    synchronous logo animation (deferred to the post-animation wait);
  * modal ESC opens quit confirmation in normal play; confirmed quit follows
    the normal name-entry/Hall/play-again path instead of abort-to-menu;
  * Hall highlight recomputed from current score/name on each Hall entry;
  * max-multiplier confirm stage: ESC returns to input, Space ignored, only
    Enter commits; value deferred until confirmation;
  * operations dialog allows toggling the last operation off and validates
    only on Enter; range input digit cap follows allowable width; empty
    erase-HOF wait accepts only ESC/Enter/Space;
  * calibration sets runtime calibrated bit 1 and `0x17fe`, config load sets
    runtime bit from enabled+nonzero thresholds, save strips it only on disk;
  * joystick `+/-/=/ _` adjusts repeat delay 1..10; title mouse click enters
    menu immediately; mouse disabled with joystick enabled or `nomouse`;
  * Alt+M/Alt+P honor base-sound-loaded (`DS:1388`), AdLib gating and title
    exit fallthrough; `sound_toggle_speaker` requires driver present and only
    stops channels while base sound is loaded;
  * config command-line filename/`cga`/`vga`/`nomouse` parsing; exact config
    length/version/HOF-header validation; config path used for load/save.
* **Effects**: effect 9 gets a timer-derived seed when no test seed is set;
  effect RNG arithmetic verified against Ghidra/assembly.
* **Tests**: playthrough harness resets C troggle saved-cell state when
  opening a fresh original VM; UI white-box tests expanded to 693 checks.

## Residual known gaps (not normal shipped gameplay)

* Config load error dialogs and explicit-invalid-file exit/fallback-rewrite
  path; original startup `CGA.BGI`/video-mode/prime-resource fatal error
  screens and resource disk-swap/EMS dialogs (platform/embedded-asset
  replacements).
* Full DOS mouse library (motion/hover/drag/software cursor/hit-test beyond
  active UI left-click paths), and demo-action mouse dispatch.
* Joystick calibration initial 3-sample `0x13244` auto-probe/provisional
  thresholds (attachment detection and full six-step calibration are ported).
* PCX Effects API error returns for invalid effect/speed/delay, configurable
  delay/ESC abort flag, and exact per-frame abort behavior (game transitions
  use the shipped VGA delay 2 path).
* Scene opcode `0xfe` per-thread callback (no shipped SCPT uses it); latent
  stale `cell_op`/per-cell inequality-relation DGROUP fields; original
  no-divisor-gap fallback infinite loop; event flag 1 exact count alias,
  scheduler invalid-type/global-mask edge cases, dirty-cell gate side effects
  (immediate-mode full redraw is pixel-equivalent).
* Conditional network/product-license screens in `0xcdf6`; CPU-bound startup
  logo animation timing is still stepped at 60 Hz (intentional).

Render-order audit (2026-12-17): see `re/notes/render_order_audit.md` for
z-order findings/fixes (quit-confirm over modal, demo modal prompt, scene
previous-state compositing, opcode callback/dirty ordering, scene clear index,
banner/safe-marker order) and remaining pixel-equivalent/latent differences.
