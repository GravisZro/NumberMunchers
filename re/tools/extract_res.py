#!/usr/bin/env python3
"""Extract records from MECC .RES files used by Number Munchers (1990)."""
import struct, os, sys

def extract(fn, outdir, prefix):
    d = open(fn, 'rb').read()
    data_start = struct.unpack('<H', d[:2])[0]
    pos = 4
    names = []
    while pos < data_start:
        name = d[pos:pos+4]
        if not all(32 <= c < 127 for c in name):
            break
        w1, w2 = struct.unpack('<HH', d[pos+4:pos+8])
        names.append((name.decode('latin1'), w1, w2))
        pos += 8
        if w2 == data_start:
            break
    os.makedirs(outdir, exist_ok=True)
    records = {}
    for p in range(pos, data_start, 16):
        rid, off, length, flag = struct.unpack('<4I', d[p:p+16])
        records[p] = (rid, off, length, flag)
        open(os.path.join(outdir, f'{prefix}_{p:04x}_{rid:04x}.bin'), 'wb').write(d[off:off+length])
    for name, w1, w2 in names:
        if w2 in records:
            rid, off, length, flag = records[w2]
            open(os.path.join(outdir, f'{prefix}_{name}.bin'), 'wb').write(d[off:off+length])
    print(prefix, 'records', len(records), 'named', names)

if __name__ == '__main__':
    out = 're/work/resources'
    extract('original/NM.RES', out, 'NM')
    extract('original/NMCGA.RES', out, 'NMCGA')
    extract('original/NCGA.RES', out, 'NCGA')
