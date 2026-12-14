/* Small C wrapper around the vendored BSD-3-Clause ymfm YM3812 core. */
#include "ymfm_opl.h"
#include <cstdint>

namespace {
class OplInterface final : public ymfm::ymfm_interface {};
struct OplChip {
    OplInterface intf;
    ymfm::ym3812 chip{intf};
};
}

extern "C" {

void *nm_opl_create(void) {
    try { return new OplChip(); } catch (...) { return nullptr; }
}

void nm_opl_destroy(void *chip) {
    delete static_cast<OplChip *>(chip);
}

void nm_opl_reset(void *chip) {
    if (!chip) return;
    static_cast<OplChip *>(chip)->chip.reset();
}

void nm_opl_write(void *chip, uint8_t reg, uint8_t value) {
    if (!chip) return;
    OplChip *c = static_cast<OplChip *>(chip);
    c->chip.write_address(reg);
    c->chip.write_data(value);
}

uint32_t nm_opl_sample_rate(void *chip) {
    if (!chip) return 0;
    return static_cast<OplChip *>(chip)->chip.sample_rate(3579545u);
}

void nm_opl_generate(void *chip, int16_t *out, int count) {
    if (!chip || !out || count <= 0) return;
    OplChip *c = static_cast<OplChip *>(chip);
    for (int i = 0; i < count; i++) {
        ymfm::ym3812::output_data generated;
        c->chip.generate(&generated);
        generated.clamp16();
        out[i] = static_cast<int16_t>(generated.data[0]);
    }
}

}
