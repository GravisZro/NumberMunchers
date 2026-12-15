#!/usr/bin/env python3
"""Build a hacked copy of the unpacked original Number Munchers EXE that
displays the level-complete cutscenes directly after the startup version page.

Patches applied to re/NM_UNP.EXE (original LZEXE-unpacked NM.EXE):
  * DGROUP:1536 initial scheduler job descriptor action 1 (title screen) -> 6
    (the original cutscene action at 0x12a52).
  * 0x0F197 and 0x0F2E6: the "next action" immediate 5 (level clear) -> 6, so
    after a scene finishes the game immediately starts the next cutscene.
  * DGROUP:5F7A five-word scene-order table initialized to 0..4 (or all N
    with --scene N), matching the original level-1 initialization at 0x0F11B.
    The startup BSS clear end at 0x0000C7 is shortened from 0x63B6 to 0x5F7A
    so the loader keeps the seeded table (the remaining BSS bytes are already
    zero in the EXE image).
The original 0x0F101 cutscene action still shuffles the five-entry order and
cycles through all scenes.  Pass --scene 0..4 to repeat one scene forever.
"""
import argparse
import struct

LOAD_HEADER_SIZE = 0x2E00
DGROUP_LOAD = 0x27340          # load-module offset of data segment 0x2734
JOB_DESCRIPTOR = 0x1536        # 20-byte scheduler descriptor (action at +4)
SCENE_ORDER = 0x5F7A           # five word cartoon order table
CUTSCENE_ACTION = 6
TITLE_ACTION = 1
NEXT_ACTION_SITES = (0x0F197, 0x0F2E6)  # mov ax,5 instructions


def patch_word(data, offset, old, new):
    got = struct.unpack_from('<H', data, offset)[0]
    if got != old:
        raise SystemExit(f'unexpected word at {offset:#x}: {got:#x} (wanted {old:#x})')
    struct.pack_into('<H', data, offset, new)


def patch_mov_ax_5_to_6(data, offset):
    if data[offset:offset + 3] != b'\xb8\x05\x00':
        raise SystemExit(f'unexpected mov at {offset:#x}: {data[offset:offset+3].hex()}')
    data[offset:offset + 3] = b'\xb8\x06\x00'


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--input', default='re/NM_UNP.EXE',
                    help='unpacked original executable (default: re/NM_UNP.EXE)')
    ap.add_argument('--output', default='re/NM_CUTSCENES.EXE',
                    help='hacked executable output path')
    ap.add_argument('--scene', type=int, choices=range(5),
                    help='loop only scene N (0..4) instead of cycling all five')
    args = ap.parse_args()

    raw = bytearray(open(args.input, 'rb').read())
    if raw[:2] != b'MZ':
        raise SystemExit('input is not an MZ executable')
    hdr = struct.unpack_from('<H', raw, 8)[0] * 16
    if hdr != LOAD_HEADER_SIZE:
        raise SystemExit(f'unexpected MZ header size {hdr:#x}')

    # Scheduler descriptor: [id=0x64, command=0x64, action=1, type=0x10, ...]
    action_off = hdr + DGROUP_LOAD + JOB_DESCRIPTOR + 4
    patch_word(raw, action_off, TITLE_ACTION, CUTSCENE_ACTION)

    # Make scene teardown / skip paths request cutscene action 6, not action 5.
    for load_off in NEXT_ACTION_SITES:
        patch_mov_ax_5_to_6(raw, hdr + load_off)

    # Seed the five-entry cartoon order table in the loaded data image.  The
    # original cutscene shuffle at 0x0F137 still runs unless all entries match.
    order = [args.scene] * 5 if args.scene is not None else [0, 1, 2, 3, 4]
    order_off = hdr + DGROUP_LOAD + SCENE_ORDER
    for i, scene in enumerate(order):
        struct.pack_into('<H', raw, order_off + i * 2, scene)

    # Startup clears BSS [0x574E,0x63B6); stop that clear at the seeded order
    # table so the loader's nonzero words survive.  Everything above 0x5F7A is
    # already zero in the file image (MZ load module includes that region).
    bss_clear_end = hdr + 0x0C7
    if raw[bss_clear_end:bss_clear_end + 3] != b'\xb9\xb6\x63':
        raise SystemExit('unexpected BSS clear instruction at load offset 0x0C7')
    raw[bss_clear_end:bss_clear_end + 3] = b'\xb9\x7a\x5f'

    open(args.output, 'wb').write(raw)
    mode = f'looping scene {args.scene}' if args.scene is not None else 'cycling scenes 0..4'
    print(f'wrote {args.output}: direct cutscene startup ({mode})')


if __name__ == '__main__':
    main()
