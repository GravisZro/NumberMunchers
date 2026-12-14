# Number Munchers (1990, MECC) reverse-engineering notes

## Binary / unpacking
- `original/NM.EXE` is an LZEXE v0.91 packed MS-DOS MZ executable.
- Unpacked with `unlzexe` (kept as `re/NM_UNP.EXE`, load-module image as
  `re/work/NM_CODE.BIN`).
- MZ header of the unpacked image: header size 0x2e00 (large relocation table),
  CS:IP = 0:0, SS:SP = 0x2d70:0xe6.
- Full linear 16-bit disassembly: `re/disasm/NM_CODE.asm`; per-Turbo-C-module
  disassemblies with corrected near-call targets: `re/disasm/modules/`.
- Code is Turbo C (large model). Data segment is loaded at paragraph 0x2734
  (load offset 0x27340). All DS offsets in the notes/disassembly are relative
  to that data segment.

## Resource files (`NM.RES`, `NMCGA.RES`, `NCGA.RES`)
MECC resource container format:
- Header at offset 0: `uint16_t data_start`, `uint16_t unknown`.
- Named resources follow: 4-byte name, `uint16_t`, `uint16_t record_offset`
  (offset of a 16-byte directory record in the same file).
- Directory records from after the name table to `data_start`:
  `uint32_t id, uint32_t file_offset, uint32_t length, uint32_t flags`.
- `NM.RES` named resources: `CONF` (MECC config, 2188 bytes, same layout as
  `NM.CFG`), `DATA` (help pages), `GSND`, `PSND`, `ADLI`, `SCPT` (sound data).
- `NM.RES` record id 2 (92 bytes) is the prime table: all 46 primes <= 199.
- `NMCGA.RES` / `NCGA.RES` contain PCX images, sprite metadata (`BTMP`) etc.

`NM.RES` `DATA`:
- 6-byte header: `02 00 06 00 86 10`.
- 11 help pages, each 0x2c0 bytes. Each page is 17 lines x 40 characters,
  NUL-padded; last 24 bytes are small metadata. Extracted into `src/assets.h`.

## Config format (`NM.CFG` / `CONF` resource)
Header starts with `"MECC"`, version 1, product name "Number Munchers".
Relevant fields (offsets in file):
- `0x26` uint16: difficulty level index (0..10).
- `0x28 + i` (6 bytes): content row `i` enabled flag (i=0..5:
  Multiples, Factors, Primes, Equality, Inequality, Challenge).
- `0x2e + i` (6 bytes): sequence flag for row i (0=random, 1=in order).
- `0x34 + i*2` (5 words): low range for rows 0..4.
- `0x3e + i*2` (5 words): high range for rows 0..4.
- `0x48` word: Multiples max multiplier (row 0 "other").
- `0x4a..0x4d` (4 bytes): Equality enabled operations bit flags
  (add, sub, mul, div).
- `0x4e..0x51` (4 bytes): Inequality enabled operations bit flags.
- `0x52`: flags / joystick etc.
- `0x15e` word: saved joystick/sound-related value.
- `0x160 + n*0x132` (6 entries): Hall of Fame lists, each 0x132 bytes.
  (Entry `0x4fc` in the supplied NM.CFG contains name "Cloudy".)

## Difficulty presets
At DS 0x1d1a there are 11 presets of 60 bytes = 6 content rows x 5 words
`{use, low, high, sequence, other}`:
- Row 0 Multiples: `other` = max multiplier.
- Row 1 Factors.
- Row 2 Primes (sequence always 0; no range in original config UI).
- Row 3 Equality: `other` = operation bitmask (bit0 add, bit1 sub,
  bit2 mul, bit3 div).
- Row 4 Inequality: `other` = operation bitmask.
- Row 5 Challenge (use=1, others 0).
Difficulty names (DS 0x22fd..): 3rd Grade Easy/Advanced, 4th Grade Easy/Advanced,
5th, 6th, 7th, 8th Grade and Above.

## Game board and state
- Board is 6 columns x 5 rows = 30 cells.
- Cell positions: x = 20 + col*48, y = 26 + row*30 (320x200 VGA mode).
- Cell values at DS 0x5a00 (30 int16):
  - 0 = empty/eaten.
  - positive = correct answer.
  - negative = wrong answer/decoy.
  - For expression modes the sign encodes correctness; operands/op are stored
    per cell at 0x5f8c/0x5fc8/0x6044 and formatted as `a op b`.
- Cell flags at DS 0x5a3c (30 bytes): bit7 eaten, bit6 troggle, bit5 animation,
  bit4/3 special troggle/eaten markers.
- Safe zone flags at DS 0x5a8a (30 bytes): nonzero = safe zone (troggles may not
  enter). Difficulty preset table 0x6b4 gives 1 safe zone for levels 0..2,
  0 later (additional safe-zone events exist in original).
- Muncher is entity 0 in the 22-byte entity array at DS 0x59a0; troggles are
  entities 1..3. Muncher cell index at 0x59a4, target cell 0x59a6, animation
  state 0x59a8, pixel x/y at 0x59ae/0x59ac, target pixel x/y at 0x59b2/0x59b0,
  last munched value at 0x59b4.

## Target / cell generation (module at 0xf710)
- Targets/ranges per mode:
  - Multiples: target 0x609e, low/high 0x60bc/0x60be, max multiplier 0x61ac.
  - Factors: target 0x608e, low/high 0x60d0/0x60d2, divisor list 0x60a0.
  - Primes: current max prime index 0x6098, max index 0x60b8, prime table
    pointer 0x60d4 (resource id 2).
  - Equality: target 0x60ce, low/high 0x61a8/0x61aa.
  - Inequality: target 0x61a4, low/high 0x61ae/0x61b0, relation 0x6040
    (0 = Less Than, 1 = Not Equal to, 2 = Greater Than).
- `0xfa23` advances targets each new board: if sequence flag set, increment and
  wrap low..high; otherwise pick random in [low, high) different from current.
  Primes max index increments each board (clamped to high).
- Cell generation (`0xf787`) randomly picks correct (positive) or decoy
  (negative), 50/50:
  - Multiples correct = target * rand(1..maxmult);
    decoy = random 1..target*maxmult not divisible by target (negative).
  - Factors: divisor list of target (target, proper divisors..., 1);
    correct = random divisor; decoy = random number strictly between two
    consecutive divisors (negative).
  - Primes: correct = random prime from primes[0..max_prime_idx];
    decoy = non-prime (1/4 for tiny max index, otherwise random non-prime).
  - Equality: expression generated to equal target using a random enabled
    operation (`0xffd1`); decoy expression equals a nearby different value
    (target +/- 1..10).
  - Inequality: expression generated to satisfy relation to target; decoy
    violates it (less/greater/equal appropriately).
- Operand generation (`0xffd1`) for result `T`:
  - Add: b=min(T,9), a=rand(0..b), b=T-a, randomly swap a/b.
  - Sub: b=rand(0..9), a=T+b.
  - Mul: pick divisor a of T, b=T/a, randomly swap.
  - Div: b=rand(1..min(9,100/T)), a=T*b.
- Board is regenerated until at least 2 cells are positive (`0xfb52`).
- Muncher starts at a random inner cell col 1..4, row 1..3; that cell is
  cleared to 0.

## Gameplay / scoring / levels
- Score is 32-bit at 0x5864/0x5866. Points per correct munch = table at DS 0x654
  indexed by displayed level: 5,5,5,10,15,20,... up to 70 for level 16, then 75.
- Maximum score 1,000,000 (0xF4240) triggers perfect-score/game-over path.
- Extra muncher awarded when crossing 1000 and each 10000 point boundary
  (increments 0x5998, sound if <=3).
- Lives/munchers counter 0x5998 starts at 3. On wrong answer or troggle catch
  it is decremented; if <0 game over. Otherwise muncher respawns.
- Level counter 0x5868 displayed starts at 1 and increments each board.
  Internal difficulty index 0x5ab2 starts -1, increments per board and caps at
  11 for difficulty tables. Each cleared board (no positive cells left)
  advances to the next level; score/lives persist.
- Troggles per level table 0x58e:
  `1,1,1,2,2,2,2,3,3,3,3,3`.
- Troggle base speed table 0x5a6:
  `300,300,270,270,240,210,180,150,120,90,60,30` (+ rand(0..89) initial delay).
- Troggle species weights table 0x5be, 5 weights per difficulty level:
  species 1=normalus (Reggie), 2=laborus (Worker), 3=timidus (Bashful),
  4=assistus (Helper), 5=smarticus (Smartie).
  - Reggie: straight movement (turns only at blocked edge).
  - Bashful: random turns; flees from muncher when within ~2 cells.
  - Smartie: random turns; chases muncher when close/mid-range.
  - Worker/Helper: random turns; original code has cell refresh/clear effects
    when passing cells.
- Troggles spawn just outside a random row/col and move onto the board; they
  cannot enter safe-zone cells. Contact with muncher kills the muncher.
- Munching a wrong cell also clears that cell and shows the explanation text
  (e.g. "X is not a multiple of Y", "X is not a factor of Y",
  "The number \"X\" is not prime.").

## Controls (from original key handler / README)
- Move: arrows, I/J/K/M (I up, J left, K right, M down), also A (up), Z (down).
- Munch: Space Bar.
- Pause/time out: Enter.
- Quit/back: Escape.
- Sound toggles: Alt+S (effects), Alt+M (music), Alt+P (speaker/Adlib).

## Simple C reimplementation (`src/`)
- Uses SDL2 and CMake, 320x200 logical framebuffer scaled 2x.
- Implements main menu, information pages, hall of fame, difficulty presets,
  simple content editing, all six game modes, target/cell generation, muncher
  movement/munching, scoring/extra lives, level progression, safe zones and
  troggles with the species behaviors described above.
- Assets: help pages and 6x11 bitmap font generated into `src/assets.h` by
  `re/tools/gen_assets.py`.
