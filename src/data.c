#include "data.h"
#include <string.h>
#include <stdio.h>

/* Exact tables extracted from re/work/NM_CODE.BIN data segment. */
const ContentRow nm_difficulty[11][6] = {
    {{0,2,5,1,5},{0,3,5,1,0},{0,2,25,0,0},{1,1,20,1,15},{1,1,10,1,3},{1,0,0,0,0}},
    {{1,2,5,1,5},{1,3,25,1,0},{0,2,25,0,0},{1,1,20,1,15},{1,1,20,1,3},{1,0,0,0,0}},
    {{1,2,9,1,5},{1,3,25,1,0},{0,2,50,0,0},{1,1,24,1,15},{1,1,20,1,3},{1,0,0,0,0}},
    {{1,2,9,2,9},{1,3,64,2,0},{0,2,50,0,0},{1,1,24,2,15},{1,1,20,2,7},{1,0,0,0,0}},
    {{1,2,9,2,9},{1,3,64,2,0},{0,2,50,0,0},{1,1,24,2,15},{1,1,24,2,15},{1,0,0,0,0}},
    {{1,2,11,2,13},{1,3,81,2,0},{1,2,50,0,0},{1,1,50,2,15},{1,1,24,2,15},{1,0,0,0,0}},
    {{1,2,11,2,13},{1,3,81,2,0},{1,2,50,0,0},{1,1,50,2,15},{1,1,50,2,15},{1,0,0,0,0}},
    {{1,2,12,2,13},{1,3,99,2,0},{1,2,99,0,0},{1,1,50,2,15},{1,1,50,2,15},{1,0,0,0,0}},
    {{1,2,12,2,18},{1,3,99,2,0},{1,2,99,0,0},{1,1,50,2,15},{1,1,50,2,15},{1,0,0,0,0}},
    {{1,2,20,2,20},{1,3,99,2,0},{1,2,199,0,0},{1,1,50,2,15},{1,1,50,2,15},{1,0,0,0,0}},
    {{1,2,20,2,50},{1,3,99,2,0},{1,2,199,0,0},{1,1,50,2,15},{1,1,50,2,15},{1,0,0,0,0}},
};
const char *nm_difficulty_names[11] = {
    " 3rd Grade Easy ", " 3rd Grade Advanced ", " 4th Grade Easy ",
    " 4th Grade Advanced ", " 5th Grade Easy ", " 5th Grade Advanced ",
    " 6th Grade Easy ", " 6th Grade Advanced ", " 7th Grade Easy ",
    " 7th Grade Advanced ", " 8th Grade and Above "
};
const int nm_troggle_count[12] = {1,1,1,2,2,2,2,3,3,3,3,3};
const int nm_troggle_speed[12] = {300,300,270,270,240,210,180,150,120,90,60,30};
const int nm_species_weights[11][5] = {
    {100,0,0,0,0},{90,0,10,0,0},{80,0,10,10,0},{70,10,10,10,0},
    {60,10,10,10,10},{50,15,10,15,10},{45,15,15,15,10},
    {40,15,15,15,15},{35,15,20,15,15},{30,15,20,20,15},
    {25,20,20,20,15}
};
const int nm_safe_zone_count[12] = {1,1,1,0,0,0,0,0,0,0,0,0};
const int nm_score_table[17] = {5,5,5,10,15,20,25,30,35,40,45,50,55,60,65,70,75};
const int16_t nm_cell_bounds[30][2] = {
    {26,20},{26,68},{26,116},{26,164},{26,212},{26,260},
    {56,20},{56,68},{56,116},{56,164},{56,212},{56,260},
    {86,20},{86,68},{86,116},{86,164},{86,212},{86,260},
    {116,20},{116,68},{116,116},{116,164},{116,212},{116,260},
    {146,20},{146,68},{146,116},{146,164},{146,212},{146,260},
};
const char *nm_mode_names[6] = {
    " Multiples ", " Factors ", " Primes ", " Equality ", " Inequality ", " Challenge "
};
const char *nm_species_names[5] = {
    "normalus", "laborus", "timidus", "assistus", "smarticus"
};
/* Table at DS 0x47a: indices 0..10, used with [0x61be] (VGA=1) to pick
   standard colors.  Exact bytes: 1,1,2,12,2,2,3,14,3,3,0 */
const uint8_t nm_color_table[11] = {1,1,2,12,2,2,3,14,3,3,0};

uint8_t g_cfg[CFG_SIZE];

void cfg_set_defaults(void) {
    memcpy(g_cfg, nm_conf_default, CFG_SIZE);
}

int cfg_get_word(int off) {
    if (off < 0 || off + 2 > CFG_SIZE) return 0;
    return g_cfg[off] | (g_cfg[off+1] << 8);
}
void cfg_set_word(int off, int v) {
    if (off < 0 || off + 2 > CFG_SIZE) return;
    g_cfg[off] = (uint8_t)(v & 0xff);
    g_cfg[off+1] = (uint8_t)((v >> 8) & 0xff);
}
int cfg_get_byte(int off) {
    if (off < 0 || off >= CFG_SIZE) return 0;
    return g_cfg[off];
}
void cfg_set_byte(int off, int v) {
    if (off < 0 || off >= CFG_SIZE) return;
    g_cfg[off] = (uint8_t)v;
}

int cfg_load_file(void) {
    FILE *f = fopen("nm.cfg", "rb");
    if (!f) return 0;
    uint8_t buf[CFG_SIZE];
    size_t n = fread(buf, 1, CFG_SIZE, f);
    fclose(f);
    if (n != CFG_SIZE) return 0;
    if (memcmp(buf, "MECC", 4) != 0) return 0;
    memcpy(g_cfg, buf, CFG_SIZE);
    /* 0xc09b loads config 0x52 without modifying the in-memory byte; the
       calibration bit is stripped only while writing the save buffer. */
    return 1;
}

int cfg_save_file(void) {
    FILE *f = fopen("nm.cfg", "wb");
    if (!f) return 0;
    uint8_t out[CFG_SIZE];
    memcpy(out, g_cfg, CFG_SIZE);
    /* 0xc23b..0xc244: persisted config stores only enabled bit 0 at 0x52. */
    out[0x52] &= (uint8_t)~0x02;
    size_t n = fwrite(out, 1, CFG_SIZE, f);
    fclose(f);
    return n == CFG_SIZE;
}

static uint8_t *hof_block(int mode) {
    if (mode < 0 || mode >= HOF_MODES) mode = 0;
    return g_cfg + HOF_BLOCK_BASE + mode * HOF_BLOCK_SIZE;
}

void hof_load_mode(int mode, HofEntry *out, int *count) {
    uint8_t *b = hof_block(mode);
    int n = b[0] | (b[1] << 8);
    if (n < 0) n = 0;
    if (n > HOF_MAX) n = HOF_MAX;
    *count = n;
    for (int i = 0; i < HOF_MAX; i++) {
        uint8_t *e = b + 6 + i * HOF_ENTRY_SIZE;
        memset(&out[i], 0, sizeof(out[i]));
        if (i < n) {
            memcpy(out[i].name, e, 25);
            out[i].name[25] = 0;
            out[i].score = (uint32_t)e[26] | ((uint32_t)e[27] << 8) |
                           ((uint32_t)e[28] << 16) | ((uint32_t)e[29] << 24);
        }
    }
}

void hof_save_mode(int mode, const HofEntry *in, int count) {
    uint8_t *b = hof_block(mode);
    if (count < 0) count = 0;
    if (count > HOF_MAX) count = HOF_MAX;
    b[0] = (uint8_t)(count & 0xff);
    b[1] = (uint8_t)((count >> 8) & 0xff);
    for (int i = 0; i < HOF_MAX; i++) {
        uint8_t *e = b + 6 + i * HOF_ENTRY_SIZE;
        memset(e, 0, HOF_ENTRY_SIZE);
        if (i < count) {
            strncpy((char *)e, in[i].name, 25);
            uint32_t sc = in[i].score;
            e[26] = (uint8_t)(sc & 0xff);
            e[27] = (uint8_t)((sc >> 8) & 0xff);
            e[28] = (uint8_t)((sc >> 16) & 0xff);
            e[29] = (uint8_t)((sc >> 24) & 0xff);
        }
    }
}

void hof_clear_mode(int mode) {
    uint8_t *b = hof_block(mode);
    b[0] = b[1] = 0;
    for (int i = 0; i < HOF_MAX; i++)
        memset(b + 6 + i * HOF_ENTRY_SIZE, 0, HOF_ENTRY_SIZE);
}

void hof_clear_all(void) {
    for (int m = 0; m < HOF_MODES; m++) hof_clear_mode(m);
}

int hof_qualifies(const HofEntry *list, int count, uint32_t score) {
    /* Original 0xa7e:0x? (0xa77d): fail if score < 50; if fewer than 10
       entries it always qualifies, otherwise it must beat an existing one. */
    if (score < 50) return 0;
    if (count < HOF_MAX) return 1;
    for (int i = 0; i < count; i++)
        if (score > list[i].score) return 1;
    return 0;
}

int hof_insert_mode(int mode, const char *name, uint32_t score) {
    HofEntry list[HOF_MAX];
    int count = 0;
    hof_load_mode(mode, list, &count);
    if (!hof_qualifies(list, count, score)) return -1;
    int pos = 0;
    while (pos < count && list[pos].score >= score) pos++;
    if (pos >= HOF_MAX) pos = HOF_MAX - 1;
    if (count < HOF_MAX) count++;
    for (int i = count - 1; i > pos; i--) list[i] = list[i - 1];
    memset(&list[pos], 0, sizeof(list[pos]));
    strncpy(list[pos].name, name, 25);
    list[pos].name[25] = 0;
    list[pos].score = score;
    hof_save_mode(mode, list, count);
    return pos;
}
