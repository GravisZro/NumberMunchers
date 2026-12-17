#ifndef NM_DATA_H
#define NM_DATA_H
#include <stdint.h>
#include "assets.h"

#define CFG_SIZE 2188
#define HOF_MODES 6
#define HOF_MAX 10
#define HOF_ENTRY_SIZE 30
#define HOF_BLOCK_SIZE 0x132
#define HOF_BLOCK_BASE 0x160

typedef struct {
    int use, low, high, seq, other;
} ContentRow;

typedef struct {
    char name[26];
    uint32_t score;
} HofEntry;

/* Original tables from NM.EXE data segment */
extern const ContentRow nm_difficulty[11][6];
extern const char *nm_difficulty_names[11];
extern const int nm_troggle_count[12];
extern const int nm_troggle_speed[12];
extern const int nm_species_weights[11][5];
extern const int nm_safe_zone_count[12];
extern const int nm_score_table[17];
extern const int16_t nm_cell_bounds[30][2]; /* {y, x} */
extern const char *nm_mode_names[6];
extern const char *nm_species_names[5];
extern const uint8_t nm_color_table[11];

/* Runtime config (original 2188-byte MECC config file layout) */
extern uint8_t g_cfg[CFG_SIZE];

void cfg_set_defaults(void);
void cfg_set_path(const char *path);
const char *cfg_get_path(void);
#define CFG_LOAD_OPEN   (-1) /* cannot open the specified file */
#define CFG_LOAD_FORMAT (-2) /* length/magic/version/HoF format error */
int  cfg_load_file(void); /* 1 on success, CFG_LOAD_* on failure */
int  cfg_save_file(void);
int  cfg_get_word(int off);
void cfg_set_word(int off, int v);
int  cfg_get_byte(int off);
void cfg_set_byte(int off, int v);

/* Hall of Fame in config blocks */
void hof_load_mode(int mode, HofEntry *out, int *count);
void hof_save_mode(int mode, const HofEntry *in, int count);
void hof_clear_mode(int mode);
void hof_clear_all(void);
int  hof_qualifies(const HofEntry *list, int count, uint32_t score);
int  hof_insert_mode(int mode, const char *name, uint32_t score);

#endif
