/* YM3812/AdLib-style sample generator built on the wavegen oscillators.
   The MECC bytecode decoder produces the original OPL register writes and
   timestamps; this layer turns those writes into PCM using wavegen waveform
   generators for each of the 18 operators (two per channel). */
#include "../wavegen/sine.h"
#include "../wavegen/triangle.h"
#include "../wavegen/sawtooth.h"
#include "../wavegen/base.h"

#include <cmath>
#include <cstdint>
#include <memory>

namespace {

constexpr int kSampleRate = 48000;
constexpr int kChannels = 9;
constexpr uint8_t kOperatorOffsets[kChannels] = {0, 1, 2, 8, 9, 10, 16, 17, 18};

enum Stage { ST_OFF = 0, ST_ATTACK, ST_DECAY, ST_SUSTAIN, ST_RELEASE };

struct Operator {
    uint8_t mult_raw = 1;
    uint8_t tl = 0;
    uint8_t ar_dr = 0;
    uint8_t sl_rr = 0;
    uint8_t wave = 0;
    bool key_on = false;
    int stage = ST_OFF;
    double env = 0.0;
    double level = 1.0;
    double mult = 1.0;
    double attack_inc = 0.01;
    double decay_inc = 0.01;
    double release_inc = 0.01;
    double sustain = 1.0;
    int osc_wave = -1;
    std::unique_ptr<wavegen::Base> osc;

};

struct Channel {
    Operator op[2];       /* 0 = modulator, 1 = carrier */
    uint8_t fb_cnt = 0;   /* C0: feedback bits / connection bit0 */
    uint8_t fnum_lo = 0;  /* A0 */
    uint8_t block_fnum = 0; /* B0 (key-on bit included) */
    bool key_on = false;
};

struct WaveSynth {
    Channel ch[kChannels];
    uint8_t regs[256]{};
};

double env_time(int rate, double base_seconds) {
    if (rate <= 0) return 10.0;
    return base_seconds * std::pow(2.0, 15 - rate);
}

void update_rates(Operator &o) {
    int ar = (o.ar_dr >> 4) & 0x0f;
    int dr = o.ar_dr & 0x0f;
    int sl = (o.sl_rr >> 4) & 0x0f;
    int rr = o.sl_rr & 0x0f;
    double attack_s = env_time(ar, 0.0005);
    double decay_s = env_time(dr, 0.0015);
    double release_s = env_time(rr, 0.0035);
    o.attack_inc = 1.0 / (attack_s * kSampleRate);
    o.decay_inc = 1.0 / (decay_s * kSampleRate);
    o.release_inc = 1.0 / (release_s * kSampleRate);
    o.sustain = std::pow(10.0, -(sl * 3.0) / 20.0);
    o.mult = (o.mult_raw & 0x0f) == 0 ? 0.5 : double(o.mult_raw & 0x0f);
    o.level = std::pow(10.0, -(double)o.tl * 0.75 / 20.0);
}

double channel_frequency(const Channel &c) {
    int fnum = (int(c.fnum_lo) | ((int(c.block_fnum) & 0x03) << 8)) & 0x3ff;
    int block = (c.block_fnum >> 2) & 0x07;
    if (fnum == 0) return 0.0;
    /* OPL2 phase relation: f = fnum * 49716 / 2^(20-block). */
    return double(fnum) * 49716.0 / std::pow(2.0, 20 - block);
}

void recreate_osc(Operator &o, double frequency) {
    double f = frequency * o.mult;
    std::unique_ptr<wavegen::Base> next;
    switch (o.wave & 0x03) {
    case 0:
        next = std::make_unique<wavegen::Sine>(f, 1.0L, kSampleRate);
        break;
    case 1:
        next = std::make_unique<wavegen::Triangle>(f, 1.0L, kSampleRate);
        break;
    case 2:
        next = std::make_unique<wavegen::Triangle>(f, 1.0L, kSampleRate);
        break;
    default:
        next = std::make_unique<wavegen::SawTooth>(f, 1.0L, kSampleRate);
        break;
    }
    o.osc = std::move(next);
    o.osc_wave = o.wave & 0x03;
}

void update_osc_frequency(Channel &c, int which) {
    Operator &o = c.op[which];
    if (!o.osc) return;
    if (o.osc_wave != (o.wave & 0x03)) {
        recreate_osc(o, channel_frequency(c));
        return;
    }
    o.osc->setFrequency((long double)(channel_frequency(c) * o.mult));
}

void key_off(Channel &c) {
    c.key_on = false;
    for (int i = 0; i < 2; i++) {
        if (c.op[i].stage != ST_OFF) c.op[i].stage = ST_RELEASE;
    }
}

void key_on(Channel &c) {
    c.key_on = true;
    double base = channel_frequency(c);
    for (int i = 0; i < 2; i++) {
        Operator &o = c.op[i];
        o.stage = ST_ATTACK;
        o.env = 0.0;
        o.key_on = true;
        recreate_osc(o, base); /* restart oscillator phase on note trigger */
    }
}

int find_operator(const int offset, int *out_ch, int *out_which) {
    for (int ch = 0; ch < kChannels; ch++) {
        for (int k = 0; k < 2; k++) {
            if (int(kOperatorOffsets[ch]) + k * 3 == offset) {
                *out_ch = ch;
                *out_which = k;
                return 1;
            }
        }
    }
    return 0;
}

void write_operator_reg(WaveSynth *s, int group, int offset, uint8_t value) {
    int ch, which;
    if (!find_operator(offset, &ch, &which)) return;
    Channel &c = s->ch[ch];
    Operator &o = c.op[which];
    if (group == 0x20) {
        o.mult_raw = value & 0x0f;
        update_rates(o);
        update_osc_frequency(c, which);
    } else if (group == 0x40) {
        o.tl = value & 0x3f;
        update_rates(o);
    } else if (group == 0x60) {
        o.ar_dr = value;
        update_rates(o);
    } else if (group == 0x80) {
        o.sl_rr = value;
        update_rates(o);
    } else if (group == 0xe0) {
        o.wave = value & 0x03;
        if (o.osc) recreate_osc(o, channel_frequency(c));
    }
}

void step_envelope(Operator &o) {
    switch (o.stage) {
    case ST_ATTACK:
        o.env += o.attack_inc;
        if (o.env >= 1.0) {
            o.env = 1.0;
            o.stage = ST_DECAY;
        }
        break;
    case ST_DECAY:
        if (o.env > o.sustain) {
            o.env -= o.decay_inc;
            if (o.env <= o.sustain) {
                o.env = o.sustain;
                o.stage = ST_SUSTAIN;
            }
        } else {
            o.stage = ST_SUSTAIN;
        }
        break;
    case ST_SUSTAIN:
        o.env = o.sustain;
        break;
    case ST_RELEASE:
        o.env -= o.release_inc;
        if (o.env <= 0.0) {
            o.env = 0.0;
            o.stage = ST_OFF;
        }
        break;
    default:
        break;
    }
}

void synth_write(WaveSynth *s, uint8_t reg, uint8_t value) {
    s->regs[reg] = value;
    if (reg >= 0x20 && reg <= 0x35) {
        write_operator_reg(s, 0x20, reg - 0x20, value);
    } else if (reg >= 0x40 && reg <= 0x55) {
        write_operator_reg(s, 0x40, reg - 0x40, value);
    } else if (reg >= 0x60 && reg <= 0x75) {
        write_operator_reg(s, 0x60, reg - 0x60, value);
    } else if (reg >= 0x80 && reg <= 0x95) {
        write_operator_reg(s, 0x80, reg - 0x80, value);
    } else if (reg >= 0xe0 && reg <= 0xf5) {
        write_operator_reg(s, 0xe0, reg - 0xe0, value);
    } else if (reg >= 0xa0 && reg <= 0xa8) {
        Channel &c = s->ch[reg - 0xa0];
        c.fnum_lo = value;
        update_osc_frequency(c, 0);
        update_osc_frequency(c, 1);
    } else if (reg >= 0xb0 && reg <= 0xb8) {
        Channel &c = s->ch[reg - 0xb0];
        bool new_key = (value & 0x20) != 0;
        c.block_fnum = value;
        if (new_key && !c.key_on) key_on(c);
        else if (!new_key && c.key_on) key_off(c);
        update_osc_frequency(c, 0);
        update_osc_frequency(c, 1);
    } else if (reg >= 0xc0 && reg <= 0xc8) {
        s->ch[reg - 0xc0].fb_cnt = value;
    }
}

int16_t synth_sample(WaveSynth *s) {
    double mix = 0.0;
    for (int ch = 0; ch < kChannels; ch++) {
        Channel &c = s->ch[ch];
        Operator &m = c.op[0];
        Operator &r = c.op[1];
        if (m.stage == ST_OFF && r.stage == ST_OFF) continue;
        step_envelope(m);
        step_envelope(r);
        double mod = 0.0, car = 0.0;
        if (m.stage != ST_OFF && m.osc) {
            mod = (double)m.osc->sample() * m.env * m.level;
        }
        if (r.stage != ST_OFF && r.osc) {
            car = (double)r.osc->sample() * r.env * r.level;
        }
        bool additive = (c.fb_cnt & 0x01) != 0;
        /* With CNT=0 the modulator colours the carrier (FM-style); with CNT=1
           both operators sound in parallel as in additive OPL mode. */
        mix += additive ? (car + mod) : (car + mod * 0.55);
    }
    double out = mix * 0.085;
    if (out > 1.0) out = 1.0;
    if (out < -1.0) out = -1.0;
    return (int16_t)std::lrint(out * 32767.0);
}

} // namespace

extern "C" {

void *nm_wave_create(void) {
    try { return new WaveSynth(); } catch (...) { return nullptr; }
}

void nm_wave_destroy(void *synth) {
    delete static_cast<WaveSynth *>(synth);
}

void nm_wave_reset(void *synth) {
    if (!synth) return;
    WaveSynth *s = static_cast<WaveSynth *>(synth);
    for (int i = 0; i < 256; i++) s->regs[i] = 0;
    for (int ch = 0; ch < kChannels; ch++) {
        Channel fresh;
        s->ch[ch] = Channel();
        (void)fresh;
    }
}

void nm_wave_write(void *synth, uint8_t reg, uint8_t value) {
    if (!synth) return;
    synth_write(static_cast<WaveSynth *>(synth), reg, value);
}

uint32_t nm_wave_sample_rate(void *synth) {
    (void)synth;
    return kSampleRate;
}

void nm_wave_generate(void *synth, int16_t *out, int count) {
    if (!synth || !out || count <= 0) return;
    WaveSynth *s = static_cast<WaveSynth *>(synth);
    for (int i = 0; i < count; i++) out[i] = synth_sample(s);
}

}
