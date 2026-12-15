#include "port.h"

/* Original Turbo C rand(): LCG seed = seed * 0x015a4e35 + 1; the game's
   0xa7e:0x844 range helper returns lo + (((seed >> 16) & 0x7fff) % (hi-lo)). */
static uint32_t rng_state = 1;
void nm_seed_rng(uint32_t s) { rng_state = s ? s : 1; }
uint32_t nm_rand32(void) {
    rng_state = rng_state * 0x015a4e35u + 1u;
    return (rng_state >> 16) & 0x7fffu;
}
int nm_rand(int lo, int hi) {
    if (hi <= lo) return lo;
    uint32_t r = nm_rand32();
    return lo + (int)(r % (uint32_t)(hi - lo));
}
uint32_t nm_rng_get_state(void) { return rng_state; }
