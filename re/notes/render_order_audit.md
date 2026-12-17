# Render/z-order audit (2026-12-17)

Audited rendering order in the C port against the original disassembly and
Ghidra decompilation, covering the game board/HUD, modals/overlays, retained
scene compositor, cutscene transitions, and UI title/Hall/Info layers.

## Fixed mismatches

* **Quit confirmation above modal** (`src/draw.c`): original opens `0xc5b3`
  from the wrong-answer/eaten modal wait only on ESC, so the confirmation box
  and Yes/No choices draw over the modal.  The C draw order now draws the
  modal/message first and `ui_draw_quit_confirm()` last.
* **Demo modal prompt** (`src/draw.c`): original skips the
  `Press Space Bar to continue.` prompt and wait-and-ESC path in attract/demo
  mode, going straight to the 150-tick wait (`0x1056:0x764`).  The prompt is
  now skipped when `st.attract_active`.  In normal mode the original computes
  width from `Press SPACE BAR to continue` (27 chars) but draws DS:0x17d1
  `Press Space Bar to continue.` at that x; C now matches the original
  placement/text.
* **Troggle banner call order** (`src/draw.c`): `0x11869` draws `"Trogg"` and
  `"le!"` before the outline rectangle; C now does the same.  Safe-marker
  draw order now matches `0x11080` (TL v+h, TR h+v, BR v+h, BL v+h).
* **Scene previous-state restoration** (`src/scene.c`, `src/scene.h`,
  `src/draw.c`): original `0x6e6c` restores actors newer than the dirty target
  from their previous state block, while the target and older actors use
  current state.  `SceneScript` now records previous actors per tick and paint
  events carry the target actor index; the compositor uses the previous block
  for newer overlapping actors.
* **Scene dirty bounds** (`src/draw.c`): the previous actor rectangle is now
  included whenever its frame/bounds differ from the current rectangle, not
  only when x/y moved, preventing stale pixels on frame-size changes.
* **Scene opcode `0xfe`** (`src/scene.c`): original `0x6dbf` only invokes an
  installed actor callback and otherwise does not request a repaint; C no
  longer marks the thread dirty for a null callback.
* **Scene opcode `0x0d` callback order** (`src/game.c`): original `0x62ab`
  executes all actor VMs (dispatching callbacks) before the paint pass; C now
  dispatches callbacks before `scene_apply_paint_events()`.
* **Scene surface erase/background index** (`src/draw.c`,
  `tests/test_cutscene.c`): original `0x10cf:9` clears to palette index 0
  (white via the cutscene DAC entry-0 override), not index 3; C and the scene
  oracle reference now use index 0.

## Verified matching

* Board composite order at `0x1117e`: eaten-cell blackout -> muncher -> cell
  text/border/safe markers/0x08 clear -> troggles in `0x5a84` order -> cell
  flag cleanup (`&=0x40`).
* Muncher is drawn before cell borders (dividing lines visible over it);
  troggles are drawn after cells.
* Entity clipping `0x11f26` else-if chain and info-page sprite order.
* HUD relative order (rule/level/score/lives/demo prompt), score/lives redraw
  contents, Time-out banner rect-then-text order.
* Title action 1 wipe/draw/prompt order, attract Hall action 3
  wait/cyan/black/Hall order, Information page text/sprite/prompt order, Hall
  PCX/title/entries/footer order.
* Text-box fill -> border lines -> text order (`0xabf5`/`0xa8de`), and config
  save-error dialog interior fill -> outline -> five text lines order.
* Solid PCX Effects wipes effectively present the old screen under wipe bands
  and hide board/Hall/title screens until wipe completion, matching original
  blocking wipe visibility.

## Residual non-visible/latent rendering differences

* Same-pixel non-overlapping call-order differences: rule/Level text and
  Troggle/Time-out banners are emitted before/after cells/HUD in a different
  statement order than `0x115b6`, but their rectangles are disjoint.
* Original save-under/restore (`0xabf5` flags bit `0x02`, config error modal
  `0x7a91`) is emulated by full redraws rather than pixel restore.  The
  deferred config-save-error overlay is drawn after transitions whereas the
  original is synchronous inline.
* Scene dirty-rectangle computation approximates `0x7255` old/new difference
  rectangles with old/current bound rectangles; opaque actor blits make shipped
  scene frames match the oracle.
* Cutscene scene resources are freed after the 50/15-tick waits rather than
  before the 50-tick hold; retained surface output is unchanged.
* Scene opcode `0xfe` per-thread callback remains unimplemented (no shipped
  SCPT uses it).  Board-entry wipes are presented as overlays over a redrawn
  board rather than blocking-before-draw (solid snapshot overlay hides this).
* Scene palette application occurs at draw time rather than scene setup; UI
  non-PCX screens force the menu palette instead of inheriting the prior PCX
  palette (only entry 252 differs among shipped PCX resources).
