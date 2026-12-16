#!/usr/bin/env python3
"""Generate built-in C arrays from the original Number Munchers files.

Everything the reconstructed game draws or plays is compiled into the
executable from these arrays; nothing is loaded from disk at runtime:

  - NMCGA.RES PCXF: indexed PCX images + 768-byte RGB palettes
  - NMCGA.RES BTMP: 12-byte sprite frame descriptors
  - MECC8X8.GFT / MECC5X8.GFT: original 8x8 and 5x8 bitmap fonts
  - NM.RES DATA id 1: 11 help/information pages (17x40 + 24-byte tail)
  - NM.RES DATA id 2: 46-prime table (92 bytes)
  - NM.RES CONF: default MECC configuration (2188 bytes)
  - NM.RES GSND/PSND/ADLI/SCPT: sound and music data
  - original/NM.CFG: saved configuration shipped with the disk
"""
import os, struct

RES_DIR = 're/work/resources'

def read(fn):
    return open(fn, 'rb').read()

def pcx_decode(data):
    assert data[0] == 0x0a and data[1] == 5 and data[3] == 8
    xmin, ymin, xmax, ymax = struct.unpack('<4H', data[4:12])
    w = xmax - xmin + 1
    h = ymax - ymin + 1
    bpl = struct.unpack('<H', data[66:68])[0]
    planes = data[65]
    assert planes == 1
    pos = 128
    out = bytearray()
    total = bpl * h
    while pos < len(data) and len(out) < total:
        b = data[pos]; pos += 1
        if b >= 0xc0:
            cnt = b & 0x3f
            if cnt == 0: cnt = 1
            val = data[pos]; pos += 1
            out.extend([val] * cnt)
        else:
            out.append(b)
    pix = bytearray(w * h)
    for y in range(h):
        pix[y*w:(y+1)*w] = out[y*bpl:y*bpl+w]
    pal = bytearray(768)
    if len(data) >= 769 and data[-769] == 0x0c:
        pal[:] = data[-768:]
    return w, h, bytes(pix), bytes(pal)

def parse_res(fn, prefix):
    """Parse a MECC resource file into {table_name: [(id, bytes)]}.

    Header: u16 data_start, u16 version.
    Named entries (8 bytes): 4-byte name, u16 w1, u16 table_offset.
    Directory records (16 bytes): u32 id, u32 file_offset, u32 length, u32 flags.
    Each named table runs from its table_offset to the next table_offset (or
    data_start for the last table).
    """
    d = read(fn)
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
    tables = {}
    starts = [p for _, _, p in names] + [data_start]
    for idx, (name, w1, w2) in enumerate(names):
        start = w2
        end = starts[idx + 1]
        recs = []
        for p in range(start, end, 16):
            rid, off, length, flags = struct.unpack('<4I', d[p:p+16])
            recs.append((rid, d[off:off+length]))
        tables[name] = recs
    return tables

def c_array(name, data, ctype='unsigned char', static=True):
    lines = [f'{"static " if static else ""}const {ctype} {name}[{len(data)}] = {{']
    for i in range(0, len(data), 24):
        chunk = data[i:i+24]
        lines.append('  ' + ','.join(str(x) for x in chunk) + ',')
    lines.append('};')
    return '\n'.join(lines)

# ---- NMCGA.RES tables ----
ncga = parse_res('original/NMCGA.RES', 'NMCGA')
btmp_records = {}   # id -> raw descriptor bytes
for rid, data in ncga['BTMP']:
    btmp_records[rid] = data
pcx_records = {}    # id -> (w,h,pixels,palette)
for rid, data in ncga['PCXF']:
    w, h, pix, pal = pcx_decode(data)
    pcx_records[rid] = (w, h, pix, pal)

# ---- NM.RES tables ----
nmres = parse_res('original/NM.RES', 'NM')
conf_res = next(data for rid, data in nmres['CONF'])
data_pages = next(data for rid, data in nmres['DATA'] if rid == 1)
prime_data = next(data for rid, data in nmres['DATA'] if rid == 2)
assert len(prime_data) == 92
assert len(data_pages) == 6 + 11 * 0x2c0
gsnd = nmres['GSND'][0][1]
psnd = nmres['PSND'][0][1]
adli = nmres['ADLI']
scpt = nmres['SCPT']
conf_saved = read('original/NM.CFG')
logo_w, logo_h, logo_pix, logo_pal = pcx_decode(read('original/LOGO.256'))
assert logo_w == 320 and logo_h == 55

# ---- Fonts ----
# MECC8X8.GFT: 8 rows of 256 bytes.  Each 7-pixel-wide glyph starts one bit
# before a byte boundary (BGI .GFT bit layout): the leftmost pixel is bit 0 of
# the previous byte, followed by bits 7..2 of the current byte.  The 8th bit
# of the 8-pixel cell is spacing.  Verified pixel-for-pixel against the
# original DOS screenshots (0x1f82 glyph renderer).
f8 = read('original/MECC8X8.GFT')
font8 = bytearray(256 * 8)
for row in range(8):
    base = 0x256 + row * 256
    for ch in range(256):
        cur = f8[base + ch]
        prev = f8[base + ((ch - 1) & 255)]
        bits7 = ((prev & 1) << 6) | ((cur >> 2) & 0x3f)
        font8[ch*8 + row] = (bits7 << 1) & 0xff
# MECC5X8.GFT: proportional 5x8 font with 256 glyph slots (codes 0..255;
# printable ASCII 0x20..0x7a plus the original low-code symbol glyphs used by
# the Set Content editor).
# Header table at file offset 0x54 has 257 cumulative bit offsets (one per
# character code 0..255); glyph c occupies bits [table[c], table[c+1]) in each
# of 8 row planes of 75 bytes starting at 0x256.
f5 = read('original/MECC5X8.GFT')
vals5 = struct.unpack('<257H', f5[0x54:0x54 + 514])
FONT5_FIRST = 0
FONT5_COUNT = 256
font5 = bytearray(FONT5_COUNT * 8)
font5_width = bytearray(FONT5_COUNT)
for ch in range(FONT5_COUNT):
    code = FONT5_FIRST + ch
    start = vals5[code]
    end = vals5[code + 1]
    width = end - start
    if width < 0 or width > 8:
        width = 0
    font5_width[ch] = width
    for row in range(8):
        base = 0x256 + row * 75
        bits = 0
        for k in range(width):
            bitpos = start + k
            b = f5[base + bitpos // 8]
            bit = (b >> (7 - (bitpos % 8))) & 1
            bits |= bit << (7 - k)
        font5[ch*8 + row] = bits

# Help pages: 17 lines x 40 chars, followed by a 24-byte metadata tail.
help_pages = bytearray(11 * 17 * 40)
help_meta = bytearray(11 * 24)
for p in range(11):
    off = 6 + p * 0x2c0
    block = data_pages[off:off+0x2c0]
    help_pages[p*680:(p+1)*680] = block[:680]
    help_meta[p*24:(p+1)*24] = block[680:704]

# ---- Emit assets.h ----
h = '''/* Auto-generated by re/tools/gen_assets.py from original MECC data. */
#ifndef NM_ASSETS_H
#define NM_ASSETS_H
#include <stdint.h>

typedef struct {
    uint16_t id;          /* resource id in NMCGA.RES PCXF table */
    uint16_t dir_off;     /* original directory record offset (reference) */
    int w, h;
    const uint8_t *pixels;  /* w*h indexed 8-bit pixels */
    const uint8_t *palette; /* 768-byte RGB palette from PCX */
} NmPcx;

typedef struct {
    uint32_t id;          /* image resource id */
    uint16_t a, b, c, d;  /* +4, +6, +8, +10 words: source rect */
} NmBtmpEntry;

typedef struct {
    uint16_t id;
    uint16_t dir_off;
    int count;
    const NmBtmpEntry *entries;
} NmBtmp;

typedef struct {
    uint16_t id;
    uint16_t len;
    const uint8_t *data;
} NmBlob;

#define NM_FONT8_COUNT 256
#define NM_FONT5_COUNT 256
#define NM_HELP_PAGES 11
#define NM_HELP_LINES 17
#define NM_HELP_COLS 40
#define NM_PRIME_COUNT 46
#define NM_CONF_SIZE 2188

extern const uint8_t nm_font8[NM_FONT8_COUNT][8];
extern const uint8_t nm_font5[NM_FONT5_COUNT][8];
extern const uint8_t nm_font5_width[NM_FONT5_COUNT];
extern const uint8_t nm_help_pages[NM_HELP_PAGES][NM_HELP_LINES][NM_HELP_COLS];
extern const uint8_t nm_help_meta[NM_HELP_PAGES][24];
extern const uint16_t nm_primes[NM_PRIME_COUNT];
extern const uint8_t nm_conf_default[NM_CONF_SIZE];
extern const uint8_t nm_conf_saved[NM_CONF_SIZE];
extern const uint8_t nm_logo256_pix[320 * 55];
extern const uint8_t nm_logo256_pal[768];
extern const uint8_t nm_gsnd[%d];
extern const uint8_t nm_psnd[%d];
extern const NmBlob nm_adli_list[];
extern const int nm_adli_count;
extern const NmBlob nm_scpt_list[];
extern const int nm_scpt_count;
extern const NmPcx nm_pcx_list[];
extern const int nm_pcx_count;
extern const NmBtmp nm_btmp_list[];
extern const int nm_btmp_count;

/* Look up original resources by their NMCGA.RES resource id. */
const NmPcx *nm_get_pcx(int id);
const NmBtmp *nm_get_btmp(int id);
const NmBlob *nm_get_adli(int id);
const NmBlob *nm_get_scpt(int id);

#endif
''' % (len(gsnd), len(psnd))
open('src/assets.h', 'w').write(h)

# ---- Emit assets.c ----
c = ['/* Auto-generated by re/tools/gen_assets.py. Do not edit by hand. */',
     '#include "assets.h"', '#include <stddef.h>', '']
c.append('const uint8_t nm_font8[NM_FONT8_COUNT][8] = {')
for ch in range(256):
    c.append('  {' + ','.join(str(x) for x in font8[ch*8:(ch+1)*8]) + '},')
c.append('};')
c.append('')
c.append('const uint8_t nm_font5[NM_FONT5_COUNT][8] = {')
for ch in range(FONT5_COUNT):
    c.append('  {' + ','.join(str(x) for x in font5[ch*8:(ch+1)*8]) + '},')
c.append('};')
c.append('')
c.append('const uint8_t nm_font5_width[NM_FONT5_COUNT] = {')
c.append('  ' + ','.join(str(x) for x in font5_width))
c.append('};')
c.append('')
c.append('const uint8_t nm_help_pages[NM_HELP_PAGES][NM_HELP_LINES][NM_HELP_COLS] = {')
for p in range(11):
    c.append('  {')
    for ln in range(17):
        row = help_pages[p*680 + ln*40:p*680 + (ln+1)*40]
        c.append('    {' + ','.join(str(x) for x in row) + '},')
    c.append('  },')
c.append('};')
c.append('')
c.append('const uint8_t nm_help_meta[NM_HELP_PAGES][24] = {')
for p in range(11):
    c.append('  {' + ','.join(str(x) for x in help_meta[p*24:(p+1)*24]) + '},')
c.append('};')
c.append('')
primes = [struct.unpack('<H', prime_data[i*2:i*2+2])[0] for i in range(46)]
c.append('const uint16_t nm_primes[NM_PRIME_COUNT] = {')
c.append('  ' + ','.join(str(p) for p in primes))
c.append('};')
c.append('')
c.append(c_array('nm_conf_default', conf_res, static=False))
c.append('')
c.append(c_array('nm_conf_saved', conf_saved, static=False))
c.append('')
c.append(c_array('nm_gsnd', gsnd, static=False))
c.append('')
c.append(c_array('nm_psnd', psnd, static=False))
c.append('')
c.append(c_array('nm_logo256_pix', logo_pix, static=False))
c.append('')
c.append(c_array('nm_logo256_pal', logo_pal, static=False))
c.append('')

def emit_blob_list(prefix, items, out_name):
    entries = []
    for rid, data in items:
        aname = f'{prefix}_{rid:04x}_data'
        c.append(c_array(aname, data))
        c.append('')
        entries.append((rid, len(data), aname))
    c.append(f'const NmBlob {out_name}[] = {{')
    for rid, ln, aname in entries:
        c.append(f'  {{0x{rid:04x}, {ln}, {aname}}},')
    c.append('};')
    c.append(f'const int {out_name[:-5]}_count = {len(entries)};')
    c.append('')
    return entries

emit_blob_list('nm_adli', adli, 'nm_adli_list')
emit_blob_list('nm_scpt', scpt, 'nm_scpt_list')

pcx_items = []
for rid, (w, h, pix, pal) in sorted(pcx_records.items()):
    pname = f'nm_pcx_{rid:04x}_pix'
    qname = f'nm_pcx_{rid:04x}_pal'
    c.append(c_array(pname, pix))
    c.append(c_array(qname, pal))
    c.append('')
    pcx_items.append((rid, w, h, pname, qname))
c.append('const NmPcx nm_pcx_list[] = {')
for rid, w, h, pname, qname in pcx_items:
    c.append(f'  {{0x{rid:04x}, 0, {w}, {h}, {pname}, {qname}}},')
c.append('};')
c.append(f'const int nm_pcx_count = {len(pcx_items)};')
c.append('')

btmp_items = []
for rid, data in sorted(btmp_records.items()):
    entries = []
    for i in range(0, len(data), 12):
        if i + 12 > len(data): break
        img_id, a, b, cc, d = struct.unpack('<IHHHH', data[i:i+12])
        entries.append((img_id, a, b, cc, d))
    ename = f'nm_btmp_{rid:04x}_entries'
    c.append(f'static const NmBtmpEntry {ename}[] = {{')
    for img_id, a, b, cc, d in entries:
        c.append(f'  {{0x{img_id:08x}, {a}, {b}, {cc}, {d}}},')
    c.append('};')
    btmp_items.append((rid, len(entries), ename))
c.append('')
c.append('const NmBtmp nm_btmp_list[] = {')
for rid, n, ename in btmp_items:
    c.append(f'  {{0x{rid:04x}, 0, {n}, {ename}}},')
c.append('};')
c.append(f'const int nm_btmp_count = {len(btmp_items)};')
c.append('')
c.append('''const NmPcx *nm_get_pcx(int id) {
    for (int i = 0; i < nm_pcx_count; i++)
        if (nm_pcx_list[i].id == id) return &nm_pcx_list[i];
    return 0;
}
const NmBtmp *nm_get_btmp(int id) {
    for (int i = 0; i < nm_btmp_count; i++)
        if (nm_btmp_list[i].id == id) return &nm_btmp_list[i];
    return 0;
}
const NmBlob *nm_get_adli(int id) {
    for (int i = 0; i < nm_adli_count; i++)
        if (nm_adli_list[i].id == id) return &nm_adli_list[i];
    return 0;
}
const NmBlob *nm_get_scpt(int id) {
    for (int i = 0; i < nm_scpt_count; i++)
        if (nm_scpt_list[i].id == id) return &nm_scpt_list[i];
    return 0;
}''')
open('src/assets.c', 'w').write('\n'.join(c) + '\n')
print('generated src/assets.h/c: pcx', len(pcx_items), 'btmp', len(btmp_items),
      'adli', len(adli), 'scpt', len(scpt), 'size', os.path.getsize('src/assets.c'))
