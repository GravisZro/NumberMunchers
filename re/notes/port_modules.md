# Assembly-to-C port map (reconstruction)

The playable SDL2 reconstruction in `src/` is driven directly by the disassembly
in `re/disasm/modules/` and by the original MECC resources compiled into C
arrays (`src/assets.c`).  This note records which original routines each C
module reproduces and the exact constants/coordinates used.  See
`re/notes/audit.md` for the full module-by-module audit and the remediation
status (transition wipes, mouse/joystick input, Set Content dialogs/help,
modal/scene/gameplay logic fixes).

## 1. Graphics primitives and resources (`src/gfx.c`, `src/assets.c`)

* **Resource data**
  * `re/tools/gen_assets.py` decodes every `NMCGA.RES` `PCXF` record (indexed
    PCX pixels + 768-byte palette) and every `BTMP` record into C arrays.
  * `NM.RES` `DATA` pages 0..10, `CONF` default config, the 46-prime table
    (`DATA` id 2), `GSND`, `PSND`, `ADLI` (5 sounds) and `SCPT` (5 scripts) are
    embedded as C arrays too.
  * `original/NM.CFG` is embedded as `nm_conf_saved`; the game uses `nm.cfg` in
    the working directory for load/save like the original (`0xbc9:...` config
    routines), falling back to the embedded `CONF` default.
* **PCX image blit**
  * Original loader/wrapper: `0x15d2:0x5ad` (resource load), `0x1218:0xd00`
    (`0x12e80`, full image draw), `0x138b:0x381` (`0x13c31`) and VGA driver
    `0x1a25:0x36a` (`0x1a5ba`).
  * The VGA driver copies the requested source rectangle (same size as the
    destination rectangle) byte-for-byte from PCX pixel data to mode 13h,
    clipped to 0..319 x 0..199.  There is no colour key/alpha channel.
    Mode-13h handler `0x1a25:0x89d` (`0x1aaed`) uses raw `movsb`/`rep movsw`;
    palette index 0 is copied as an ordinary opaque index.  Entity PCX sheets
    use index 0 for their background, and the active screen palette maps
    index 0 to the background colour (dark blue on the board via
    `0x4491(0,0,0,0x1e)`, black on UI screens).  Therefore sprite backgrounds
    appear transparent only because they resolve to the same palette entry as
    the background; sprite blits must not apply the sprite PCX palette or
    skip index 0.
  * `gfx_draw_pcx_full` sets the DAC from the PCX palette and draws at 0,0.
* **BTMP sprite frames**
  * Runtime loader `0x15d2:0x5ad` patches each 12-byte BTMP entry's first dword
    (image resource id) into a far pointer to the loaded PCX (`0x16341`).
  * Entry fields: `+4 = source Y`, `+6 = source X` (confirmed at `0x11f26`
    and `0x1a5ba`).
  * Entity frame draw `0x11f26`: destination rectangle
    `(entity_x+4, entity_y+1)-(entity_x+44, entity_y+29)` (41x29), clipped to
    board area `(20,26)-(308,176)`.
  * Muncher sheet id `0x3ee`, troggle sheets `0x3ef..0x3f3` (species 1..5).
* **Fonts**
  * `MECC8X8.GFT`: 8 rows of 256 bytes.  Glyphs are 7 pixels wide in an 8-pixel
    cell, stored with BGI `.GFT` one-bit-offset bit packing: for character `c`,
    row `r`, leftmost pixel = bit 0 of byte `(c-1)` and the remaining 6 pixels =
    bits 7..2 of byte `c` (`((prev & 1) << 6) | ((cur >> 2) & 0x3f)`).  Verified
    pixel-for-pixel against the original DOS screen (info page mask diff 0).
  * `MECC5X8.GFT`: proportional 5x8 font covering ASCII 0x20..0x7a (91
    glyphs).  Header table at file offset 0x54 holds 257 cumulative bit
    offsets (per character code 0..255); glyph `c` occupies bits
    `[table[c], table[c+1])` in each of 8 row planes of 75 bytes starting at
    0x256.  Width table `nm_font5_width[]` drives proportional advance.
    Verified against the original content-editor text layout (`0x15961`
    formats row strings; `0x14af1` selects font handle `0x5ab0` = MECC5X8).
* **Palette**
  * Screen palettes come from the loaded PCX (`0x0:0x4491` calls in `0x12e80`
    and game setup).
  * Game screen `0x115b6` calls `0x0:0x4491(0,0,0,0x1e)` to set DAC entry 0 to
    dark blue (0,0,121 when expanded to 8-bit), then clears to colour 0.
    Other palette entries remain from the main-menu/title palette (index 1 cyan,
    2 magenta, 3 white, 104 green, etc.).
* **Rectangles and lines**
  * `0xa7e:0x4b` (`0xa82b`) = `setfillstyle(SOLID_FILL, 0)` + `bar` (black
    filled rectangle).
  * `0xa7e:0xbe` (`0xa89e`) = outline rectangle (4 `line` calls via `0x37fd`).
  * `0xa8de` = double horizontal/vertical border lines controlled by text-box
    flags (cyan from table `0x47a`).
  * `0xa7e:0x415` (`0xabf5`) = multi-line text-box renderer: counts newlines,
    line height = `0xa7e:0x750` = `obj+0x34 + 1` = 9, box height =
    `lineheight*lines + 10`, vertical placement/clamping, optional black bar,
    border lines, 5px inner margin, per-line centering (`0x40`) or left margin
    (`0x10`), 8px cell advance.

## 2. UI screens (`src/ui.c`)

All coordinates, strings, colours and flags were taken from the corresponding
assembly routines.

* **Startup version page** (`0x121b6`): white page from the original
  `LOGO.256` PCX palette/bitmap (embedded as `nm_logo256_pix/pal`), centered
  black `Number Munchers` at y=35, `Version 1.1` at y=47, logo at y=75, and
  `Copyright 1990, 1991, MECC` at y=185.  The logo animation loop at
  `0x0CDF6`/`0x0CF84` reveals the 320x54 bitmap in 41 interlaced stages
  (`A=0,8,...,320` clamped to 319): two-row strips alternate copying the
  rightmost `A+1` source columns to screen-left and the leftmost `A+1`
  columns to screen-right.  The port steps these stages at 60 Hz so the
  original slide-in is visible.  Any key or 300 original public PIT ticks
  (~10.3 s) after the draw completes advances to the splash.
* **Splash/title screen** (`0x1289d`): PCX `0x1775`; text box flags `0x140`,
  top bound `0x0fff` -> centered text `Press a key for Muncher Menu` at y=185
  in black (index 0).  Any key enters the main menu.
* **Main menu** (`0xe7e3`, widget `0xe00b`, list draw `0xd730` / `0xdcc3`):
  PCX `0x1779`; footer `Use Arrows to move, then press Enter.` at (10,170) white;
  list items `" Play Number Munchers "`, `" Hall of Fame "`, `" Information "`,
  `" Options "`, `" Quit "` at x=49, y=91+11*i, numbered with `%2d.` prefix
  (` 1.` etc.) because widget flags `0x80`.  Selected item gets a 1px white
  outline rectangle around the item text (x+prefix-2, y-1)-(x+prefix+width+1,y+8).
* **Play prompt** (`0x12a6a`, yes/no widget `0x12f6f`): clear to black, 3 nested
  magenta border rectangles (`0x123f0`: `(i,7+i)-(319-i,188-i)`), text
  `Do you want instructions?` at (60,85) white; `" Yes "` at (115,105) and
  `" No "` at (165,105); initial selection is No.  Y/Enter on Yes opens
  instructions pages 6..10 (arg 1 to `0x1223a`), completed instructions proceed
  to mode select, ESC returns to main menu.
* **Information/instructions** (`0x1223a`): black background, 3 magenta border
  rectangles, black interior fill `(3,11)-(316,185)` (or top 24 for arg 0),
  17 lines drawn at x=12, y=15+10*i from `NM.RES DATA` page blocks (11 pages,
  17x40 chars, 24-byte metadata tail).  Page 0..5 = Information (arg 0, 6
  pages); pages 6..10 = Instructions/Characters (arg 1, 5 pages).  Sprite
  metadata pairs `(y,x)` for entities 0..5 draw muncher/troggle frame 15 via
  `0x120d2` at `(x+4,y+1)-(x+44,y+29)` clipped to board.  Footer
  `Press Space Bar to continue.` at (50,191) white; Space/Enter next page,
  ESC exits.
* **Mode select** (`0x12b6d`): black background, magenta border, description
  `"  Which Number Munchers game would\n  you like to play?"` drawn with
  text-box flags `0x100`, top=15, white; footer at (10,170); list of modes
  enabled by config `0x28..0x2d` at x=90, y=70+11*i, numbered, selected item
  outlined; selecting sets `0x6042`/`0x15e` and starts game.
* **Hall of Fame select** (`0x12bad`): same layout with
  `"  Which Hall of Fame would\n  you like to see?"`.
* **Hall of Fame display** (`0x12478`): PCX `0x1773`; text box flags `0x140`,
  top=30, foreground 0 black, background 3 white: title
  `"NUMBER MUNCHERS\n\n\nHall of Fame\n\n<mode>"` centered starting y=35,
  line spacing 9.  Empty list draws `"\n\nThere are no entries\nin the Hall of
  Fame."` with top=97.  Entries at y=97+9*i: rank right-aligned to x=57,
  `". "` from x=57, name from x=73, score right-aligned to x=262 (`Perfect`
  for 1,000,000).  Footer centered at y=185 (` Press Space Bar to continue.`).
* **Options menu** (`0xedf1`): title text box flags `0x48`, top=0 -> title
  `Options` centered at y=5; cyan double lines at y=17,19; `Choose an option:`
  at (5,32) white; footer text box flags `0x04`, top=172 -> cyan double lines at
  y=162,164 and two lines at y=167,176 (`Use Arrows...` / `Escape: Main Menu`);
  6 numbered options at x=50, y=72+11*i with selected outline.  Option handlers:
  difficulty preset (table `0x1d1a`), content editor, erase Hall of Fame,
  password, joystick toggle, calibrate.
* **Difficulty screen** (`0x15683`): title box flags `0x48` top=0
  `Select Difficulty`; `Current Difficulty:` at (5,25) followed by difficulty
  name at x=157; `Choose a level:` at (5,37); footer box flags `0x04` top=172
  (`Use Arrows...` / `Escape: Options Menu`); 11 numbered difficulty names at
  (50,49+11*i), selected item inverted (white box, black text).  Enter applies
  the 60-byte preset from `0x1d1a` to config and saves `nm.cfg`.
* **Set Content** (`0x1489c`): title `Set Content`; current difficulty line;
  column headers `Game` (5,41), `Use ` (96,41), ` Range ` (128,41),
  `Sequence ` (193,41), `Other` (263,41) in 8x8 font; six rows at
  y=60+16*r with labels at x=5 and values at x=96/128/193/263 in the
  proportional MECC5X8 font; footer box flags `0x04` top=172 with
  `Use Arrows to move, Space Bar to change.` / `Press Enter to accept changes.`
  / `Escape: Cancel changes`; `F1: Help ` bottom-right at y=190.
* **Erase Hall of Fame** (`0x157ee`): title `Select Hall of Fame`;
  `Choose a Hall of Fame to erase:` at (5,41); numbered list of enabled modes
  plus ` Erase ALL Lists `; Y/N confirmation; deletes one mode block or all
  blocks in `nm.cfg`.
* **Password editor/gate** (`0xEA21`, `0xECC4`): Options opens a password
  editor (10-character `!-~` password, then 50-character ` -~` hint; empty
  password clears both; Escape cancels, with the original unchanged-save
  quirk after hint cancellation).  Configuration stores the hint string at
  offset `0x53` and password at `0x153`.  Selecting Options while a password
  exists opens the Options password prompt (box `(80,50)-(238,69)`, hint at
  y=115, case-insensitive exact-length comparison, wrong-password modal at
  `(0,67)-(319,131)` with `That password is not correct.` / `Please try
  again.`).
* **Joystick controls** (`0x1305d`): Options item 5 toggles enabled bit 0 at
  config `0x52`; item 6 opens the Calibrate Joystick page with the recovered
  attach/center/left/right/up/down/ready prompts in the `(0,81)-(319,118)`
  modal, committing calibrated bit 1 on completion and saving config.
* **Level-complete cartoon scenes**: every third completed visible level
  selects the next scene from the original five-entry shuffled `0x101`
  cartoon order (reset at level 1), loads SCPT `2012/2014/2016/2018/2020` with
  the recovered per-scene thread orders, ticks at the original 10 Hz rate,
  composes the 320x200 scene from BTMP/PCXF frames onto the white retained
  surface, dispatches opcode-0D events through the current ADLI scene bank
  (`event+3`; PSND 11 in speaker mode), starts the cutscene score by loading
  scene bank 11..15 (`0x0F4B3`) and submitting wrapper event `0xA6` -> that
  bank's stream 38 conductor, and advances the cartoon order at teardown.
* **Name entry**: "You made it into the / Number Munchers Hall of Fame!" plus
  input box; Enter inserts into the mode's Hall of Fame block (count at +0,
  10 entries × 30 bytes at +6, name[26] + uint32 score), saves `nm.cfg`.

## 3. Game screen (`src/game.c`)

* **Screen setup** (`0x115b6`):
  * palette entry 0 = dark blue, clear to colour 0.
  * two white horizontal lines `(92,2)-(234,2)` and `(92,16)-(234,16)`.
  * board outer border rectangle `(18,24)-(310,178)` in colour 2 (magenta).
  * all 30 cells get flag `0x20` (`0x1158f`).
* **HUD**
  * Rule header centered at y=6, white: `Multiples of N`, `Factors of N`,
    `Prime Numbers`, `Equals N`, `Less Than N` / `Not Equal to N` /
    `Greater Than N` (`0x1194f`).
  * `Level: N` at (0,6) white (`0x11d5b`).
  * `Score: ` at (0,187) white, outline box `(50,184)-(114,196)` white, score
    decimal at (56,187) white (`0x11b31`, `0x11af6`).
  * Lives icons: small muncher frames (sheet `0x3ee` entry 17 = source
    16,140) drawn 33x21 at `(148+44*i,179)-(180+44*i,199)` for up to 3 lives
    (`0x11c96`).
  * Pause draws `Time out` at (5,67) with white box.
  * ESC quit confirmation (`0x0c5b3`): `0xabf5` text box flags `0xc3` (bit 0
    implies `0x3c`, effective `0xff`; full-width band y=67..131, cyan double
    border, centered line `Do you really want to quit?` at y=90) followed by
    generic Yes/No widget (`0x1218:0x0def`, config `DS:0x98a`): `" Yes "` at
    (115,110), `" No"` at (165,110), initial selection No; Left/Y/y select
    Yes, Right/N/n select No, Enter confirms, Esc cancels, other keys ignored.
* **Cells** (`0x11080`, `0x1117e`):
  * positions from table `0x138c` (30 pairs `{y,x}`: x=20+48*col,
    y=26+30*row).
  * cell border outline `(x,y)-(x+48,y+30)` magenta when flag bit `0x20` set.
  * text centered horizontally in 48px cell, y=cell_y+12, 8x8 font, white
    (`0x482` table -> 3); omitted when value 0 or flags `0x50`.
  * safe zone markers `0x11080`: corner brackets at `(x+1,y+1)`,
    `(x+47,y+1)`, `(x+1,y+29)`, `(x+47,y+29)`, 8px arms.
* **Entities**
  * muncher entity 0, troggles entities 1..3, 22-byte struct at `0x59a0`.
  * entity pixel position = cell top-left; sprite frames: 4 directions ×3
    frames (frames 0..11), frame 12..15 eating/special, small icon frames
    16..18.  Muncher sheet `0x3ee`; troggle sheet `0x3ef+species-1`.

* **Entity/job engine and gameplay (exact state machines)**
  * Original scheduler jobs are reproduced: job 4 is the muncher controller
    (`0x944d`, args 2 respawn/`0x95e3`, 3 move-update/`0x94e6`, 4 input/`0x947f`,
    5 munch-completion/`0x93a9`); jobs 1..3 are troggle controllers (`0x9e8a`,
    args 1 spawn/`0x8416`, 2 speed/order, 3 update/`0x9f19`, 4 pause/`0xa049`,
    5 chomp animation/`0x9d41`).
  * Entity pixel movement `0x871a` uses speeds `0x5ab4=12` / `0x5ab6=10`
    (12/10 horizontal/vertical) and snaps on arrival; animation tick `0x7f5b`
    cycles frame around direction bases 2/5/8/11 (walking) and 12 (eating).
    Eating runs the 7-tick cycle 12,13,14,13,12,13,14 and then restores the
    idle frame 15 and input-wait job state (`0x9aa1`).
  * Troggle AI `0x8099`/`0x96b9`: normalus straight, laborus/assistus random
    ±1 turn, timidus flees within 0x60 px, smarticus chases within 0x60 px
    and 50% at 0x61..0xc0 px; safe-zone retries random ±1 turn; out-of-bounds
    moves leave the board and respawn after the difficulty delay.
  * Collision overlap `0x8277` uses exact cell-distance margins (15 px
    vertical, 24 px horizontal) and job-state checks; muncher cannot pass
    through a troggle and the chomp animation ends the muncher after 0x15
    frames.
  * Level clear: no positive cells remaining triggers the original 2-tick
    transition to the next level (`0x9789` equivalent), preserving score and
    lives while regenerating targets/cells/troggles.
  * Random range helper `0xa7e:0x844` uses Turbo C LCG
    `seed = seed*0x015a4e35+1; lo + ((seed>>16)&0x7fff) % (hi-lo)`.
  * Cell generation `0xf787` and exact operand/relation rules (`0xffd1`,
    `0xfce3`, `0xfe22`), operator glyph codes 0x02/0x04/0x06/0x08, and
    species cell effects `0x81de` (laborus regenerate, assistus clear,
    smarticus restore) are ported.
  * Wrong-answer and eaten-by-troggle explanations use the original modal
    box at `(21,87)-(307,115)` with "Press SPACE BAR to continue." at y=108;
    gameplay pauses until dismissed.

* **Game logic** (ported from `m_0f710.asm`, `m_07e70.asm` and tables):
  * target ranges from config `0x34..0x47`, max multiplier `0x48`, equality ops
    `0x4a..0x4d`, inequality ops `0x4e..0x51`, sequence flags `0x2e..0x33`.
  * cell generation for Multiples/Factors/Primes/Equality/Inequality with
    original operand/divisor/prime rules; board regenerated until >=2 correct.
  * safe zone count table `0x6b4`, troggle count `0x58e`, speed `0x5a6`,
    species weights `0x5be`, score table `0x654` (5..70 then 75), extra life at
    1000 and every 10000 points, max score 1,000,000.
  * troggle species: 1 normalus straight, 2 laborus random + cell clear,
    3 timidus flees within 3 cells, 4 assistus random + cell refresh,
    5 smarticus chases within 3 cells / random mid-range; safe zones block
    troggles; contact kills muncher; lives <0 -> game over -> Hall of Fame
    name entry if qualified (score >= 50).
  * controls: arrows / IJKM / A,Z; Space munch; Enter pause; Esc quit prompt.

## 4. Sound and music (`src/sound.c`, `src/opl_emu.cpp`, DOSBox Staging Nuked OPL3)

* **Embedded original resources**
  * `NM.RES` `GSND`, `PSND` and the five `ADLI` banks stay compiled into
    `src/assets.c`; `src/sound.c` decodes them directly with the recovered
    MECC sequencer instead of loading files at runtime.
  * `NM.RES` stream tables are 256 little-endian word offsets; each stream
    starts with a channel byte (`0..8` OPL channel, `9` conductor) and a
    priority byte, followed by the bytecode stream at `+2`.
  * The sequencer uses PIT divisor `0x0555`, one driver tick per 12 timer
    interrupts, and the original 12-entry F-number table, 128-word PC-speaker
    frequency table (`0x06d4`, preserving the original `0x61 = 1009` entry),
    loop/jump/subroutine opcodes, gate timing, and the 43 Number Munchers
    11-byte OPL patches.
* **Resident wrapper and device state** (`0x10d20`, `0x10d2b`)
  * `DS:586a` is the effects flag (Alt+S), `DS:61b8` the music flag (Alt+M),
    and `CS:3ae` the active device (`0` = PC speaker, nonzero = AdLib/OPL;
    Alt+P).  `GSND 0` retires all nine channels and preserves the runtime
    `BD` depth bits; the `0x10d2b` wrapper gates effects on `0x586a`, gates
    music-class events (`bit 0x80`) on music enabled + non-speaker device,
    and adds `3` to scene-bank events while `DS:138a` is set.
  * Alt+S submits descending stream 1 when muting / ascending stream 2 when
    enabling (bypassing the new flag).  Alt+M stops all channels, waits the
    original 50 ms, submits stream 1 (or stream 2 on enabling).  Alt+P follows
    the original asymmetric branch: switching to speaker with music enabled
    stops all channels; switching back only restarts demo music in state 2.
* **Continuous OPL2 playback**
  * `src/opl_emu.cpp` wraps the Nuked OPL3 core from DOSBox Staging, vendored
    as `src/nuked/opl3.c`, `src/nuked/opl3.h`, `src/nuked/wf_rom.h` (license in
    `src/nuked/opl3_LICENSE.txt`), configured as DOSBox's `OplMode::Opl2`
    (49,716 Hz, `OPL3_Reset` + DOSBox tone-generator init, buffered register
    writes, mono left output).
  * `src/sound.c` runs one continuously clocked chip: channel 0 receives
    replaceable gameplay effects while the conductor stream 16 (`GSND 16`,
    8 tracks on channels 1..8, 7,680 ticks = 105,431 ms) loops in the
    attract/demo path.  Register write timestamps are preserved, and the audio
    callback resamples to the opened SDL device rate only when the device
    rejects the native rate.
  * PC-speaker mode synthesizes the original PIT channel-2 integer divisor
    square wave (`0x1234DD / frequency`, frequencies `<=18 Hz` silent, ±9000
    amplitude) from the decoded speaker write timeline.
* **Triggered original streams**
  * 3: Troggle spawn/warning banner begins (`0x9c60`).
  * 7/8: correct/wrong munch chew starts (`0x8a69`/`0x8a76`).
  * 9: Troggle warning/retreat/caught actor installed (`0x8edb`).
  * 10: player-bite terminal removes Muncher (`0x9dd4`).
  * 11: Troggle retires from safe zone, timeout-square activation, or as
    cannibal victim (`0x99fc`, `0x9e58`, `0x9f93`, `0x9fde`).
  * 12: Muncher respawn/collision job begins (`0x96ae`).
  * 13/14: first two pages of the pre-game Information group (`0x12338`,
    `0x1234b`).
  * 15: ordinary board completion (`0xa1c4`).
  * 0x90/16: attract/demo conductor music.  It starts only when the demo
    begins and loops through board/feedback/hold/Wipe/Hall/logo transitions;
    demo exit and normal `game_start` retire it with GSND 0.
  * 0xA6/38: cutscene/ADLI conductor score.  The wrapper strips bit 0x80 to
    stream 38 of the currently loaded ADLI bank (PSND has no stream 38, so
    speaker mode is silent).  The conductor sets the global rate with 0xA6,
    writes BD depth bits for 0xAE/0xAF, and launches tracks with 0x82; the
    driver keeps one slot per OPL channel, so later launches replace earlier
    ones on the same channel.  The five bank scores are 17516/18368/19191/
    26495/19562 ms and are played once (tracks end with opcode 0x88).
  * OPL init writes the original driver's `REG 01h=20h` (waveform select
    enable), `REG 08h=00h` and `REG BDh=00h`.  The complete original 0x16D5
    track-launch reset sequence is emitted, including the final
    zero-frequency key-on (`B0=20h`); Nuked OPL3 models this OPL2 behavior as
    silent.
  * Streams 4/5: periodic Time Out square activates/expires.  The recurring
    safe-zone jobs (`DS:069c` limits `2,2,2,2,2,2,2,1,1,1,1,1`, `DS:06b4`
    initially active `1,1,1,0,...`, random(0,210)+210 periods, interior 3x4
    row/column selection at `0x895e`, handler `0x9937`) are ported.

## 5. Attract/demo mode (`src/game.c`, `src/ui.c`)

* The main title menu (`ST_MENU`, PCX `0x1779`) starts a 30-second idle timer
  (`ui_update`).  Any menu key resets it; expiry enters the demo (`0x89ad`
  main-screen action 2) and stops normal menu input.
* Demo setup picks `random(0,9)` (0..8), advances the pressure tier and visible
  level through board generation, selects an enabled component game like
  Challenge, and installs the demo controller job 7 / selector 5 at `0x9856`
  (initial 30 original ticks; subsequent `random(0,30)+15` = 15..44 original
  ticks).  The chooser at `0x85c1` munches positive current cells, tries
  negative cells 1-in-10, otherwise scans up to four adjacent directions
  clockwise for a positive answer and otherwise injects the initial random
  direction.
* Demo HUD draws `Demo` at (30,6) and replaces score/lives with the centered
  `Press a key for Muncher Menu` prompt at y=187.  Demo Hall uses the same
  Hall resources with the any-key footer (and empty-list baselines 120/129).
* Board completion in demo calls the hall transition directly (no user level
  increment or stream 15).  Wrong-answer/eaten feedback holds for 150 original
  ticks; then a 39-frame restored-board hold (~0.56 s) precedes the clean
  (7-frame) or collision (6-frame) Wipe, Hall (450 original ticks), 6-frame
  Hall-to-logo Wipe, logo splash (450 ticks), 9-frame logo-to-board Wipe, and
  the next demo board.  Original tick constants are converted to the fixed
  60 Hz update clock.
* Any key exits demo back to the title menu and retires the score with GSND 0.
  Alt+S returns without exiting demo; Alt+M/P rejoin the selector dispatcher
  and exit demo after toggling, matching the original shortcut split.

## 6. Deterministic original-vs-port playthrough test (`tests/test_playthrough.c`)

CTest target `nm_playthrough_tests` runs the original DOS gameplay/scheduler
routines under Unicorn from the original screen-action 4 game start
(`0x1218:0x6b1`) and the reconstructed C game with the same config, seed,
60 Hz frame clock, public PIT tick accumulator and key events.  It plays each
board mode 0..5 through two completed boards into level 3, including correct
munching, movement, scoring, level progression, safe-zone and troggle
spawn/entry, comparing original DGROUP state/RNG and the reconstructed state
every frame.

The test renders the original DGROUP state with an independent reference
renderer over the embedded original PCX/BTMP/font resources (board border,
cells, safe markers, entity `0x11f26` clipping/stretch, HUD, lives icons,
Troggle banner) and requires `memcmp(g_fb, ref, 320*200) == 0` every frame.
Original rendering/sound/blocking-wait side-effect boundaries are stubbed in
the VM harness; input is injected into both engines at identical frames.

Timing fixes made for 1:1 lockstep: gameplay scheduler jobs now run at the
original public PIT tick rate (`1193182 / (1365*30)` Hz) via a fractional
accumulator instead of once per 60 Hz frame; key/event-mask jobs also run on
the immediate pending event pass (`0x2bf2`) used by the original main loop;
safe-zone/demo/attract job timer counts stay in original public ticks; board
clear performs the original screen-action 6/5 two-pass transition and cutscene
order shuffle (`0xf101`, consuming RNG on every board clear while index 0);
inequality decoy result generation uses the full 6-entry wrong delta table
(`0x1238`, including 0); Challenge mode selection occurs after target
advancement; and `0x871a` arrival reproduces the original unchecked
`cell == -1` flag clear at `DS:0x5a3b` (high byte of cell 29's value).

Additional 1:1 corrections from expanded playback comparison: HUD icon state
`0x9a3e` starts/resets the 60-tick job-6 timer only when state != 2 and does not
re-add the redraw event itself; safe-zone job args use original 1=active /
2=inactive values, retain the prior extra cell number, and activation checks
for an idle muncher on the newly safe cell; muncher idle/spawn preserve the
original animation counter/dir fields; mouse negative-cell movement implements
`0x7fd4` tie-breaking and consumes the queued negative key when adjacent (cell
0 included as queued zero), and mouse arrival mapping defaults unknown keys to
left like `0x9220`; the non-original continuous collision check in
`game_board_tick` was removed (contact stays in original job handlers);
wrong-answer modal displayed values derive from `-value` / `-(value+1)` as in
`0x1056:0x22`; `kill_muncher` leaves job 4 alone when lives go negative and
eaten/wrong paths run the post-modal icon update and game-over entry; demo
component selection writes back `selected_mode` only in demo mode; and muncher
deployment preserves the original `0x871a` arrival side effect.  The
playthrough test now also compares expression operand/op arrays, saved cells,
selected mode, munch value, all three troggle order slots, and gameplay job
slots/reload/count/extra fields, and adds a mouse-input scenario plus
difficulty-preset/sequence-mode scenarios (38,568 pixel/state checks).

Expanded full parity tests cover the remaining original flow paths:
wrong-answer modals in numeric/equality/inequality modes through four lost
lives and game-over entry (modal fields and modal pixels checked against
original DGROUP/state), eaten-by-troggle modal/species/exclamation RNG and
respawn, and the attract/demo board from screen action 2 through demo
controller decisions, challenge component selection, munching, movement and
terminal event. The playthrough harness also models the original blocking
`0x10d2:0x223(15)` board-clear wait in screen action 6 across 60 Hz frames,
including the deferred `0x1243e`/`0xf101` completion and the post-wait full
scheduler pass; C board-clear timing now matches this 16-tick wait. Demo
gameplay job timing was aligned to the public PIT schedule with pending
event passes, demo troggle species/speed RNG order was corrected to the
original two-loop form, and the demo controller's negative-cell fallthrough
to direction selection was restored.

## 7. PCX Effects Wipe engine and transition integration

`src/gfx.c` now ports the original PCX Effects 1.03 effect 6 (Wipe) engine
(`0x1faf0` API config, `0x1fce:0x08` driver, `0x206b0`/`0x20805` effect
handlers).  The port reproduces the original four VGA blits per iteration:
two vertical strips and two horizontal strips, with mode 1 expanding from the
screen centre and mode 2 contracting from the edges.  Band step is the
original speed setting (10 for game/cutscene transitions), horizontal bands
freeze once they reach the half-height, and the frame count is
`ceil(160 / speed)` (16 frames at speed 10).  Solid and live transition modes
are both supported; live mode snapshots the destination screen once and
reveals it through the same cumulative blit pattern.

Transition integration now uses the real two-phase screen actions:

* `game_start` (0x1175a) runs the original edge-in cyan wipe to resource
  `0x17a3` (palette index 11), then sets DAC entry 0 to dark blue and runs the
  centre-out wipe to resource `0x17a5` index 0.  Gameplay input/updates are
  held while the 16+16 wipe frames run, matching the original blocking wipe
  call sequence before board setup finishes.
* The cutscene phases (`start_level_cartoon` / `game_update`) present the
  edge-in cyan wipe, 15-public-PIT-tick cyan hold, scene resource/bank load,
  white palette entry 0, centre-out white wipe (resource `0x17a5`), 10 ms
  pre-music delay and scene play in the original order.  `game_draw` applies
  the transition overlay on top of the scene/board draw.
* The previous generic live wipe on every UI state change was removed.
  UI wipes now follow the original action call sites: title setup
  (0x1289d -> 0x1220d) runs the black centre-out wipe over the version screen
  before drawing the title PCX/palette, and Hall setup (0x12927) runs
  0x12b1f's cyan edge-in wipe followed by 0x1220d's black centre-out wipe
  before drawing the Hall screen.  Other UI screens draw directly as in the
  original.

The complete PCX Effects 1.03 library is now ported, not only effect 6:
effects 0..9 (Wipe, Split, Crush, Slide, Sand, Drip, Explode, Diagonal,
Spiral, Random) reproduce the original handlers at `0x1fce0`/`0x20950`,
including all orientation paths, the `0x2095e`/`0x2098b` grid-cell helpers,
the `0x20e9f` PRNG state machine and the exact PIT-derived sequencer/sample
timing.  `gfx_transition_begin_effect_solid/live` select any effect and
`gfx_effect_set_seed` controls the Random seed (the existing
`gfx_transition_begin_solid/live` wrappers select effect 6).
`tests/test_effects.c` executes the original drivers under Unicorn with a
bounded original-memory event logger (delay markers split frames) and
compares every rendered frame pixel-for-pixel for all effects/orientations
and solid/live modes (effect 6 over six speeds as before).  `tests/test_cutscene.c` adds C
integration checks for both board-entry wipe phases, palette timing, the
cutscene cyan/white wipe frame counts, 31-update 15-tick hold, white palette
setup and transition to scene play.

Prime-number wrong-answer modals are now covered end-to-end as well.  The
original factor-example string (`0x107f9..0x1085a`) is
`Example: <f1><0x06><f2>=<value>` where `0x06` is the original multiplication
glyph and there are no spaces around `0x06` or `=`; the C modal now matches
this layout (previously it rendered `"Example: %d x %d = %d"`).  The
playthrough flow now runs mode 2 through four wrong answers/game-over, and
`test_factor_example_oracle` compares `factor_example_10b8b` with original
`0x10b8b` for every composite value 1..199 across four RNG seeds (612 cases),
including odd composites using a patched integer-sqrt stub in place of the
Turbo C x87-emulator `INT 37h` block, verifying both divisor output strings
and RNG consumption.

`tests/test_cutscene.c` now also calls the transition-integration checks that
were previously defined (and adds `c_level_clear_cartoon_cycle`): a level-3
board clear runs through the deferred wait15 window, prepares the shuffled
cartoon order, starts the chosen scene, advances cyan/white transitions into
scene play, runs the full script animation to teardown, verifies the
interruptible 50-tick teardown hold and 15-tick sound wait, and confirms the
scene bank is cleared and level 4 starts with no pending board clear.  Board
rendering also preserves the pre-wipe palette (DAC entry 0 black) during the
first board-entry wipe so the palette changes exactly between the cyan wipe
and the centre-out dark-blue wipe.

Resident sound wrapper parity is now oracle-tested by `tests/test_sound.c`
(`nm_sound_tests`).  The original `0x10d2b` dispatcher is executed under
Unicorn with the sequencer queue entry `0x0:0x930` and delay helper
`0x2617:2` replaced by logging stubs; C `sound_event` is compared for accepted
stream IDs, effect delays and final effect/music option flags across eight
state combinations (effects on/off, music on/off, AdLib/speaker, scene bank
active/inactive) and fourteen event classes (Alt+S, Alt+M toggles, demo score
0x90, scene score 0xA6, ordinary effects, music-class bit-0x80 streams).
This found and fixed one dispatcher mismatch: C previously ignored
music-class events other than streams 16 and 38, while the original forwards
`id & 0x7f` for every music-class event; stream 0 now retires all channels and
streams 1..15 play the corresponding GSND stream.

Joystick polling (`ui_poll_joystick`) now follows the original `0x133b0` /
`0x1330c` direction and button mapping instead of a priority chain: it builds
the original 6-bit mask (axis-1 low=up 0x01, axis-0 high=right 0x02,
axis-1 high=down 0x04, axis-0 low=left 0x08, button 1=Enter 0x10, button
0=Space 0x20) and applies the DS:0x54c 64-entry key table semantics, so
opposite-direction combinations yield no key and button bits override
directions (button 0 over button 1).  `tests/test_ui.c` (`nm_ui_tests`) reads
the original key table directly from `re/work/NM_UNP.EXE` and compares all
324 axis/boundary/button combinations, disabled/uncalibrated gates, press-edge
and held-direction repeat behavior, plus the original midpoint calibration
threshold formulas for X/Y low/high bounds.

Fixed an SDL input routing defect: `SDL_TEXTINPUT` was previously forwarded to
`ui_text_input` only in name entry, so typed characters never reached the
Set Password editor or the Options password prompt in the real SDL app.  Text
input is now routed for name entry, password editor and password prompt
(`src/main.c`).  `nm_ui_tests` also exercises the password editor/prompt
flows (case-insensitive match, rejection modal input blocking, hint-cancel
restore, empty-password clear) and the Set Content range dialog (out-of-range
error, lower/upper acceptance, per-dialog cancel and whole-screen Escape
restore).

Ported the complete original Options -> Erase Hall of Fame flow
(`0x157ee`, `0x14f02`, `0x0a20:0x0f1`).  The selection screen now always lists
all six modes (the DS:0x4e8 table does not filter by enabled config) plus
`" Erase ALL Lists "` as the seventh item.  Selecting a mode opens the original
per-mode entry editor: load that mode's Hall entries into a working list,
navigate with arrows, remove the selected entry with Space (the original also
accepts extended Delete 0xfb), commit with Enter (writes the modified list and
saves config), or discard with Escape (restores the original list).  Empty
lists show the original empty-HOF message and return after a key.  Only
`" Erase ALL Lists "` opens the long warning screen and generic Yes/No dialog
(initial selection No, arrows/Y/N select, Enter confirms, Escape cancels) and
returns to Options after confirmation.  `nm_ui_tests` covers the mode list
wraparound, per-entry delete/cancel/save behavior, empty mode behavior,
Erase-ALL confirmation/cancel/accept, and config persistence.

Aligned the three generic Yes/No dialogs with the original
`0x1218:0x0def` list widget (`0x12f6f`): the play-instructions prompt, the
play-again prompt, and the in-game quit confirmation now treat Left/Y as
select-Yes, Right/N as select-No, Up/Down as no change, Esc as cancel, and any
other non-selection key (including Enter/Space/letters) as confirming the
current selection.  Previously Y/N acted immediately and quit confirmation
ignored non-Enter confirm keys.  `nm_ui_tests` exercises selection-only Y/N
behavior, confirmation on Enter/Space/other keys, Escape cancellation, and the
quit-confirm Yes/No abort semantics.

Aligned the Hall-of-Fame name-entry screen with `0xc5b:0xc2e` / `0xc8d3`:
Escape or an empty input now still commits the entry (falling back to
`"The Unknown Muncher"`) instead of skipping the Hall.  The header selects the
original three message variants: normal qualifier, new best score, and perfect
1,000,000 score, each followed by `"Congratulations!"`; the name prompt is now
centered instead of drawn offscreen.  `nm_ui_tests` covers best-score/default
insertion on Escape, normal qualifier insertion on Enter, and perfect-score
message selection/empty-Enter default behavior.

Closed the remaining catalogued parity gaps around transitions, Hall/UI
layouts, calibration, content range editing, mouse selection, and joystick
timing:

* **Board-entry wipes on every level**: `next_level` (`0x9789`) now starts the
  `0x1175a` two-phase cyan edge-in / dark-blue centre-out Wipe itself, so
  normal level progression, cutscene teardown, demo start and demo restart all
  perform the same blocking transition before gameplay resumes.  The
  playthrough oracle harness still neutralizes the wipe because it stubs
  `0x115b:0x1aa` to direct flag initialization.
* **Attract/demo screen-action cycle**: replaced the hand-matched attract wipe
  frames in `src/draw.c` with the real PCX Effects Wipe engine and the original
  action sequence: demo terminal modal `0x10cc4` 150-tick hold (wrong/eaten
  only), action-3 `0x1243e` 15-tick hold, cyan edge-in Wipe, black/index-0
  centre-out Wipe, Hall 450-tick timer, action-1 black Wipe, title 450-tick
  timer, then action-2 `0x89ad -> 0x9789` board-entry Wipe.  `test_cutscene.c`
  now runs a full attract cycle frame-by-frame and checks the modal feedback
  hold separately.
* **Hall of Fame flow/layout**: menu and game-over Hall calls now use the
  original arg-7 wait semantics (ESC/Enter/Space only); main-menu entry and
  game-over Hall no longer start the action-3 wipes (only the demo Hall
  transition does), and the footer switches between `"Press a key for Muncher
  Menu"` and `" Press Space Bar to continue."` according to that arg.
* **Name entry / Erase-ALL screens**: ported the exact `0xc8d3` name-entry
  static text-box assembly (`\nCongratulations!\n` + selected header + six
  blank lines + prompt), `0xc3` text-box geometry, and `(50,96)-(268,115)`
  name field with text at `(55,101)`.  Erase-ALL now draws the exact
  DS:0x221e padded warning string in a `0xc0` centred text box and Yes/No at
  DS:0x22c4 coordinates `(105,121)` / `(155,121)`, and uses the generic
  any-confirm-key Yes/No semantics.
* **Options/calibration/content**: joystick option label now shows the action
  (`OFF` when enabled, `ON` when disabled) as in `0xeef5`; calibration follows
  the original six-step sequence (Center, left, right, up, down, ready),
  auto-starts at Center when attached, shows the separate attach prompt only
  while detached, and uses the original `0xc3` modal boxes/text.  Set Content
  range dialogs now use `DS:0x2026` per-row allowable bounds (2-20, 3-99,
  2-199, 1-50, 1-50), title `Modify Range:<mode name>`, original label/value
  coordinates and delayed commit after both limits validate, including the
  low>upper error path.
* **Generic widget mouse behavior**: clicks on list items now follow the
  original `0xd430` select-then-activate semantics (clicking a different row
  moves selection without activating; clicking the already-selected row
  activates), including Yes/No dialogs and Erase-ALL.
* **Joystick state machine**: `ui_poll_joystick` now ports the complete
  `0x133b0` button edge state, repeat timing (`0x17fc` delay, clock compare
  against `delay/2`, pending/last-key deduplication) and lookup table
  semantics, driven by the UI 29.1375 Hz tick accumulator.  `nm_ui_tests`
  now also runs the original `0x133b0` body under Unicorn with port-I/O stubs
  and compares 49 timed axis/button/edge steps including timer and pending-key
  state byte-for-byte.

Further screen-action and dialog parity fixes:

* Action 1 title setup (`0x1289d`) now performs both the `0x12b1f` cyan
  edge-in Wipe and the `0x1220d` black centre-out Wipe, then submits sound
  event 12 before drawing the title PCX/prompt.  The attract Hall-to-logo
  transition uses the same cyan-then-black wipe pair (`ATTRACT_WIPE_SPLASH`
  followed by `ATTRACT_WIPE_SPLASH_BLACK`).
* Options password prompt/editor footers use the original `0xa7e:658`
  box geometry and strings, and the rejected-password modal uses the original
  `0xc3` text box plus the `0xa7e:0x906` "Press Space Bar to continue."
  prompt.
* Set Content Help uses the original `flags=0, top=28` page boxes and
  `0xa7e:0x906` bottom prompt; max-multiplier dialog uses the original
  title/labels/coordinates and two-stage accept/cancel workflow texts.

Added an original-vs-C UI pixel oracle (`tests/test_ui_render.c`, CTest
`nm_ui_render_tests`) that runs original UI drawing paths under Unicorn with
low-level graphics primitives intercepted and replayed into the framebuffer.
It initially verifies the generic text box (seven flag/top/alignment cases),
title action, Erase-ALL confirmation and play-again prompt pixel-for-pixel.
This exposed and fixed:
* Non-centred text-box lines always start at x=0 (the original `0xade8` flag
  test is dead against an immediate zero; bit `0x10` never left-margins).
* Play-again prompt centring uses `164 - width/2` from `0x1056:0xc`.
* Erase-ALL footer text uses the original `DS:0x256c` string without a trailing
  newline, so the bottom box height/top and line positions match `0xa7e:0x658`.

Extended the Unicorn UI pixel oracle to main menu, mode/Hall-of-Fame
selection, prompt instructions, options menu, erase-all/erase-mode selection,
the Set Content table, all four Set Content dialogs, and Help pages.  Fixes:
* Footer text-box strings now match the original per-screen trailing-newline
  behavior (Erase-ALL, Difficulty, erase selection, content screens).
* `MECC5X8.GFT` now embeds all 256 glyph slots from the original font,
  including low-code math symbols 0x02/0x04/0x06/0x08 used by Set Content;
  `gfx` proportional measuring/rendering indexes by raw character code.
* Set Content row layout now matches `0x15961`/`0x14af1`: 8x8 row labels at
  x=5, padded field strings at x=93/125/193/257 (`" yes "`, `%4d - %-4d`,
  `"  random  "`/`" in order "`, `" up to N "`), blank cells for Primes
  sequence and non-applicable Other fields, and Challenge `" --- "` override
  when at most one of the first five modes is enabled.
* Set Content dialogs match their original geometry and dynamic field widths:
  range labels at y=65/81/105/121 with helper-sized input boxes, max-multiplier
  breakdown lines from `0x1513b` (`The highest munch-able number is ...` and
  `( n x n = n )`), Operations rows spaced 24px in 8x8 font with selection
  only on the Use column, and no non-original block cursor in static fields.
* Content footer strings and max-multiplier/operations/help boxes now match
  the original `0xa7e:658`/`0xa7e:0x906` text-box calls.

Added password prompt/editor pixel-oracle coverage and extended the harness to
execute the original `0x13c8:0x262` text input routine end-to-end up to its
`0x13d6e` cursor wait (with `0x1f3d:0x4e` font drawing replayed).  Fixes:
* Password prompt uses the original centered 10-char field at (110,80)-(208,99)
  with inner text at (115,85), underline cursor at y=93..95, and the hint drawn
  as centered MECC5X8 text at y=120 (matching `0xa7e:0x2e3` and
  `0xafbb`/`0x658`).
* Password editor uses the original password field text at y=55 with cursor at
  y=63..65, and displays the existing hint copy (`DS:0xe2b` from options setup
  `0xec8f`) in MECC5X8 at (6,100).
* Content range/maxmult/password input fields now include the original 3-row
  underline cursor at box top +13 and removed the non-original static block
  cursor; range/maxmult dialogs match byte-for-byte with the original input
  routine's initial render.

Added Hall of Fame name-entry pixel-oracle coverage for all three message kinds
(ordinary, best-score, perfect) running original `0xc8d3` through the shared
text-input/cursor path.  The name field's underline cursor now uses the
original 3-row geometry at (x, box_top+13)-(x+8, box_top+15), matching the
original `0x13c8:0x262`/`0x13d6e` input rendering; text/layout matched for all
three headers.

Added calibration pixel-oracle coverage for the no-joystick attach prompt and
the present/step-0 center prompt, executing original `0x1305d` with joystick
I/O hooks (`0x13244`/`0x131f2`/`0x131cb`) and capturing at the original modal
wait. Both screens match the reconstructed `draw_option_calibrate` layout.

Expanded calibration oracle coverage to all six present-stick prompts
(center/left/right/up/down/ready) plus the attach prompt by scripting the
original modal wait sequence (`0x13d1..` loop), total 35 UI pixel-oracle
screens.

Expanded the UI render oracle to cover enabled/disabled Options joystick label
variants, mode/Hall-of-Fame select lists with 2/3/all enabled modes and
non-zero initial selections, alternate Set Content configuration (single
enabled row, in-order sequence, multi-digit range/max multiplier, varied
operator bits), and the rejected-password modal via scripted original input
(`0x13c8:0x262` -> `0x13d6e` -> `0xaf6a`).  This exposed and fixed a real
password-prompt mismatch: the normal prompt footer was drawn after the
rejection modal, leaving its border/text visible; it now draws before the
modal so the modal overlays it exactly like `0xecc4`/`0xaf6a`.

Expanded UI parity coverage to Hall of Fame display, erase-mode Hall screens,
and text-only Information pages (now 57 original-vs-C pixel-oracle checks):

* Hall of Fame display (`0x12478`): entries are drawn in the proportional
  MECC5X8 font, not 8x8: rank is right-aligned to x=57, `". "` starts at x=57
  and advances the cursor, names therefore start at x=66 for every rank, and
  scores are right-aligned to x=262 (with `Perfect` at >=1,000,000).  Verified
  empty lists, 10-entry lists, highlight, and attract/Muncher-Menu footers.
  Original text style handling was also recovered from `0x1d79:e3`/`0x1dd1a`:
  style bit 0x20 is transparent text; style 0 is opaque and fills each glyph
  cell with the current background color.  The highlight path uses opaque
  white-on-black text, so its black background covers only each drawn string's
  cell rectangle (rank, `. `, name, score), not the gaps between them.
* Erase-mode Hall screens (`0x0a2f1`): non-empty items start at (40,38) with
  the generic widget's `" 1. Name "` prefix layout at 11px steps; the footer
  has three lines ending at `Escape: Cancel changes` with no trailing newline
  (y=167/176/185).  Empty lists draw the centered 4-line
  `"\nThere are currently no entries in the\nHall of Fame.\n"` box followed
  by the centered `"\nPress Space Bar to continue.\n"` footer.
* Information pages (`0x1223a`): added a test resource-provider hook for
  `0x15d2:0x2f9` built from the embedded 11-page DATA table plus no-op
  release/sprite hooks for skipping non-target pages.  Text-only pages 0, 2,
  3, 4, 5, 8, 9 and 10 match original rendering byte-for-byte.

Completed Information/instructions page oracle coverage for all 11 pages
(0..10), including the sprite-bearing character/Troggle pages, by replaying
`0x120d2 -> 0x11f26` sprite draws in the render oracle from original metadata
arguments; total 60 original-vs-C UI screen checks at that point.

Added content-editor error-modal pixel-oracle coverage via scripted original
text/key input (`0x13d6e` cursor keys and `0xb125` widget keys).  This exposed
and fixed the original validation feedback path:
* Invalid range/max-multiplier input now displays the original centered
  `0xc3` modal (`Allowable range: ...` / `The value entered      ` /
  `must be in this range. `) plus the `0x46` `Press Space Bar to continue.`
  footer over the dialog hierarchy; dismissing the modal clears the input and
  returns to the same input substage (the low>upper error returns to the lower
  limit input, preserving the underlying upper-limit glyph remnants behind
  the modal exactly like `0x1451c`).
* All-operations-off validation shows the original centered `0xc3` modal
  `At least one operation must be` / `set to "on".                  ` with
  the same footer; while that modal is active the ops base is redrawn without
  the selection highlight, matching the original widget redraw.
* Error modal waits ignore non-dismiss keys (only Space/Enter/Esc dismiss), now
  reflected in the white-box UI tests; total UI pixel-oracle coverage is 65
  screens.

Added a full quit-confirmation pixel oracle (`0x0c5b3` prompt box plus the
generic Yes/No widget labels/highlight), bringing UI pixel-oracle coverage to
66 screens, and a white-box content operations-dialog modal test.  Also fixed
in-game quit-confirm mouse input to use the original generic widget
select-then-activate behavior: clicking the non-selected choice only moves the
selection, while clicking the already-selected Yes/No confirms it; previously
a single click on either choice always confirmed immediately.

Extended UI parity coverage and fixed another generic-widget mouse path:

* Per-entry Erase Hall of Fame mouse input now follows the original
  select-then-activate semantics: clicking a different entry moves the
  selection, while clicking the selected entry converts to Enter and
  accepts/saves the working list.  Added a 10-entry erase-list oracle screen
  and white-box mouse coverage.
* Added password-editor hint-state pixel oracle (scripted Enter from the
  password field into the prefilled hint editor) and a typed-name Hall of Fame
  entry oracle (`Bob` with the underline cursor at the advanced position).
* UI pixel-oracle coverage is now 69 original-vs-C screens; UI white-box tests
  are 571 checks.

Closed the remaining library/input/timing gaps:

* **Full PCX Effects 0..9** with all special orientations (Diagonal 5/6/9,
  Spiral 2/1, Random RNG, Sand/Drip modes), verified frame-by-frame against
  the original Unicorn oracle (16,164 checks).
* **Content editor mouse semantics**: the Set Content table now uses the
  original select-then-activate click behavior, and the Operations dialog
  supports clicking a row to select it and clicking the selected row to
  toggle it (with all-off error-modal blocking).
* **Exact sound timing**: decoded OPL/speaker writes carry exact sequencer
  tick counts and are scheduled at exact sample positions using the original
  12*PIT-divisor (`16380/1193182` s) tick period instead of truncated integer
  milliseconds; selftest still validates the original millisecond report and
  additionally checks the exact tick positions.
* **Information-page sprite clipping** now follows the original four
  sequential independent clips in `0x11f26` rather than an else-if chain.

UI pixel-oracle coverage remains 69 original-vs-C screens; UI white-box tests
are 584 checks; effects oracle is 16,164 checks.

* **Configuration write-error dialog**: replaced the simplified overlay with
  the original `0x07a9:1` window: black solid-fill `bar3d` rectangle
  `(60,65)-(260,135)` with white border, and the five original text lines at
  x=68 with baseline coordinates 80/90/100/115/125.  Added an original-vs-C
  pixel oracle for the dialog (70 UI screens) and white-box overlay/dismiss
  checks.

Fixed menu input coverage and title intro sound:

* Numbered list screens now match the generic `0xe00b` widget input paths:
  Up/Left and Down/Right select previous/next with wrap, Home/End jump to the
  first/last item, and digit keys select numbered items (including the
  original two-digit `0`/`1` rule).  Applied to main menu, Options,
  Difficulty, Mode/Hall select, Erase select and erase-entry lists.
* SDL key mapping now includes Home/End/PageUp/PageDown, keypad cursor/digit
  behavior with NumLock state, and forwards all otherwise-unmapped keyboard
  keys as non-zero key events so original "press any key" waits accept them.
* Pressing a key to leave the version page now enters via `ui_enter_title`
  (running the original action-1 wipes) instead of skipping directly to the
  title screen.
* Action 1 now submits sound event 13 after drawing the title/splash (in
  addition to event 12 before the draw), matching `0x12919` in both normal
  title entry and the attract/demo splash cycle.  Added white-box tests for
  list inputs and observed title sound events 12/13.

Complete source-vs-original audit pass (2026-12-17):

* **CPU-speed detection** (`0xc9ad`): fast-machine branch now selects 8/6 px
  speeds and slow machines 12/10, matching the original comparison.
* **Prime composite decoys** (`0x10151`): now draw from
  `primes[idx]+1 .. primes[idx+2]-2`, rejecting `primes[idx+1]`, instead of
  only the adjacent prime gap.
* **Scheduler/job flags**: job-5 completion raises event 5 (`0x9917`), troggle
  spawn raises event 5 only when job 5 is first created (`0x9c0c`), and the
  original `0x61bc`/`0x17fe` redraw/input side effects are tracked in
  `game.c`/`troggle.c`.
* **Troggle/muncher gameplay**: species cell effects (`0x81de`) no longer set
  dirty flags or raise event 3; overlap checks update the `0x61bc` side effect;
  muncher movement skips troggles whose target is neither unset nor the
  muncher cell (`0x953e`); `kill_muncher` marks cell `-1` through the original
  DS:0x5a3b alias; demo negative munches set game-over state; score is not
  clamped in `add_score` and is clamped only on name entry (`0xc66b`).
* **Event queue**: reserved-slot 9-key capacity, pending re-arm on pop, event
  set pending arm, and `input_clear` clearing the shared count/event-1 word
  now match `0x1674e`/`0x1687d`/`0x16963`/`0x167fb`.
* **Sound/input**: Alt+P stops channels regardless of the music flag when
  switching to speaker; keyboard repeat is forwarded; digits 2/4/6/8 map to
  movement arrows in gameplay.
* **Cutscenes/transitions**: scene setup stops sound before the 15-tick wait;
  15-tick `0x10d2:0x223(15)` waits use the original strict > deadline (16 tick
  transitions), including cutscene holds and attract action-3 hold.  PCX
  Effects frames now use the original calibrated 2-unit delay (~19.77 ms,
  ~1.186 60 Hz ticks) through `gfx_transition_advance_60hz`, while the frame
  oracle uses `gfx_transition_advance_frame`.
* **UI input/state**: menu and options selection are preserved across their
  sub-screen loops; mode select remembers the last chosen mode (`DS:1532`);
  Set Content blocks Enter when no games are enabled with the original
  `0x21d0` modal and skips masked rows/columns (`0x1cf6`); Left/Home editing
  keys work in name/password/content fields; empty numeric-input Enter is
  ignored; Set Content mouse ignores inactive cells; title/demo exits perform
  the original 15-tick wait (16 transitions) before the main menu; the
  attract-menu idle timeout uses 900 original PIT ticks.
* **Drawing/scene**: wrong-answer/eaten modals have no white outline (only the
  black bar clear); the Troggle banner splits `"Trogg"` at y=67 and `"le!"` at
  y=108 (the outline border is retained—it is present at `0x11869`); info-page
  sprite clipping uses the original else-if chain; zero-duration scene moves
  set the thread dirty flag.
* **Config**: config 0x52 calibration bit is left untouched on load and
  stripped only while writing the save buffer (`0xc23b`).

Residual platform/diagnostic exclusions documented by the audit: malformed
config-file error dialogs and original DOS command-line `.cfg` selection;
scene opcode `0xfe` per-thread callback and effect-9 timer seeding (neither is
used by the shipped game flow/scripts); DOS low-level timing/input/CGA/EGA
paths remain intentionally replaced.

Test coverage after the audit: UI white-box 668 checks, cutscene/oracle 48,501
checks, PCX Effects oracle 16,164 checks, plus original-vs-C UI pixel oracle
(70 screens) and playthrough/gameplay/sound suites.

Board render order fix (0x1117e): the muncher is now drawn after the eaten-cell
interior clears but before the dirty-cell text/borders/safe markers, with
troggles drawn afterward.  This keeps the magenta cell-dividing lines visible
over the muncher while it moves between cells.

Ghidra conformance audit (2026-12-17): headless Ghidra 11.1.2 was run over
`NM_UNP.EXE` (825 functions, 823 decompiled) and compared to `src/`; see
`re/notes/ghidra_audit.md` and `re/tools/ghidra/` for the full methodology,
fixed mismatches, and residual platform/latent exclusions.

Render-order audit (2026-12-17): see `re/notes/render_order_audit.md` for
z-order findings/fixes (quit-confirm over modal, demo modal prompt, scene
previous-state compositing, opcode callback/dirty ordering, scene clear index,
banner/safe-marker order) and remaining pixel-equivalent/latent differences.
