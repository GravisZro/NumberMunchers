#include "orig_vm.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include <unicorn/unicorn.h>

#define ORIG_DGROUP_PARA 0x2734u
#define ORIG_DGROUP_LINEAR (ORIG_DGROUP_PARA * 16u)
#define ORIG_STACK_PARA 0xF000u /* leaves 0x30000..0xF0000 for oracle event logs */
#define ORIG_STACK_TOP 0xff00u
#define ORIG_SENTINEL_PARA 0xf000u
#define ORIG_SENTINEL_IP 0xfff0u
#define ORIG_SENTINEL_LINEAR (ORIG_SENTINEL_PARA * 16u + ORIG_SENTINEL_IP)

struct OrigVm {
    uc_engine *uc;
    uint32_t load_size;
};

typedef struct {
    OrigVm *vm;
    OrigVmCodeHook fn;
    void *user;
} OrigHookCtx;

static void orig_hook_bridge(uc_engine *uc, uint64_t address, uint32_t size,
                             void *user_data)
{
    (void)uc; (void)size;
    OrigHookCtx *ctx = (OrigHookCtx *)user_data;
    if (getenv("NM_HOOK_DEBUG"))
        fprintf(stderr, "HOOK %05x\n", (unsigned)address);
    ctx->fn(ctx->vm, ctx->user, (uint32_t)address);
}

void orig_vm_add_hook(OrigVm *vm, uint32_t begin, uint32_t end,
                      OrigVmCodeHook fn, void *user)
{
    OrigHookCtx *ctx = malloc(sizeof(*ctx));
    if (!ctx) abort();
    ctx->vm = vm;
    ctx->fn = fn;
    ctx->user = user;
    uc_hook hh;
    uc_err err = uc_hook_add(vm->uc, &hh, UC_HOOK_CODE, orig_hook_bridge,
                             ctx, begin, end);
    if (err != UC_ERR_OK) {
        fprintf(stderr, "orig_vm: uc_hook_add failed: %s\n", uc_strerror(err));
        abort();
    }
}

uint16_t orig_vm_get_sp(OrigVm *vm)
{
    uint16_t v = 0;
    uc_reg_read(vm->uc, UC_X86_REG_SP, &v);
    return v;
}

uint16_t orig_vm_get_ss(OrigVm *vm)
{
    uint16_t v = 0;
    uc_reg_read(vm->uc, UC_X86_REG_SS, &v);
    return v;
}

uint16_t orig_vm_stack16(OrigVm *vm, int word_index_from_sp)
{
    uint32_t addr = (uint32_t)orig_vm_get_ss(vm) * 16u +
                    (uint32_t)(uint16_t)(orig_vm_get_sp(vm) +
                                         (uint16_t)(word_index_from_sp * 2));
    return orig_vm_read16(vm, addr);
}

void orig_vm_hook_return_far_cleanup(OrigVm *vm, uint16_t ax, uint16_t dx,
                                     uint16_t argbytes)
{
    uint16_t ip = orig_vm_stack16(vm, 0);
    uint16_t cs = orig_vm_stack16(vm, 1);
    uint16_t sp = (uint16_t)(orig_vm_get_sp(vm) + 4u + argbytes);
    uc_reg_write(vm->uc, UC_X86_REG_AX, &ax);
    uc_reg_write(vm->uc, UC_X86_REG_DX, &dx);
    uc_reg_write(vm->uc, UC_X86_REG_SP, &sp);
    uc_reg_write(vm->uc, UC_X86_REG_IP, &ip);
    uc_reg_write(vm->uc, UC_X86_REG_CS, &cs);
}

void orig_vm_hook_return_far(OrigVm *vm, uint16_t ax, uint16_t dx)
{
    orig_vm_hook_return_far_cleanup(vm, ax, dx, 0);
}

void orig_vm_set_ax_dx(OrigVm *vm, uint16_t ax, uint16_t dx)
{
    uc_reg_write(vm->uc, UC_X86_REG_AX, &ax);
    uc_reg_write(vm->uc, UC_X86_REG_DX, &dx);
}

static uint32_t ds_linear(uint16_t off)
{
    return ORIG_DGROUP_LINEAR + (uint32_t)off;
}

OrigVm *orig_vm_open(const char *exe_path)
{
    FILE *f = fopen(exe_path, "rb");
    if (!f) {
        fprintf(stderr, "orig_vm: cannot open %s\n", exe_path);
        return NULL;
    }
    if (fseek(f, 0, SEEK_END) != 0) { fclose(f); return NULL; }
    long size = ftell(f);
    if (size < 0x20) { fclose(f); return NULL; }
    rewind(f);

    uint8_t *raw = malloc((size_t)size);
    if (!raw) { fclose(f); return NULL; }
    if (fread(raw, 1, (size_t)size, f) != (size_t)size) {
        free(raw);
        fclose(f);
        return NULL;
    }
    fclose(f);

    if (raw[0] != 'M' || raw[1] != 'Z') {
        fprintf(stderr, "orig_vm: %s is not an MZ executable\n", exe_path);
        free(raw);
        return NULL;
    }
    uint16_t hdr_para = (uint16_t)(raw[8] | (raw[9] << 8));
    uint32_t hdr_size = (uint32_t)hdr_para * 16u;
    if (hdr_size >= (uint32_t)size) {
        fprintf(stderr, "orig_vm: invalid MZ header size in %s\n", exe_path);
        free(raw);
        return NULL;
    }
    uint32_t load_size = (uint32_t)size - hdr_size;

    OrigVm *vm = calloc(1, sizeof(*vm));
    if (!vm) { free(raw); return NULL; }
    vm->load_size = load_size;

    uc_err err = uc_open(UC_ARCH_X86, UC_MODE_16, &vm->uc);
    if (err != UC_ERR_OK) {
        fprintf(stderr, "orig_vm: uc_open failed: %s\n", uc_strerror(err));
        orig_vm_close(vm);
        free(raw);
        return NULL;
    }
    err = uc_mem_map(vm->uc, 0, 0x100000, UC_PROT_ALL);
    if (err != UC_ERR_OK) {
        fprintf(stderr, "orig_vm: uc_mem_map failed: %s\n", uc_strerror(err));
        orig_vm_close(vm);
        free(raw);
        return NULL;
    }
    /* Load segment 0: no MZ relocations need to be applied, because the
       file's segment words already equal their load-module paragraph values. */
    err = uc_mem_write(vm->uc, 0, raw + hdr_size, load_size);
    free(raw);
    if (err != UC_ERR_OK) {
        fprintf(stderr, "orig_vm: uc_mem_write image failed: %s\n",
                uc_strerror(err));
        orig_vm_close(vm);
        return NULL;
    }

    uint8_t hlt = 0xf4;
    uc_mem_write(vm->uc, ORIG_SENTINEL_LINEAR, &hlt, 1);
    return vm;
}

void orig_vm_close(OrigVm *vm)
{
    if (!vm) return;
    if (vm->uc) uc_close(vm->uc);
    free(vm);
}

static int reg_write(OrigVm *vm, int reg, uint32_t value)
{
    uc_err err = uc_reg_write(vm->uc, reg, &value);
    if (err != UC_ERR_OK) {
        fprintf(stderr, "orig_vm: uc_reg_write(%d) failed: %s\n",
                reg, uc_strerror(err));
        return -1;
    }
    return 0;
}

int orig_vm_call(OrigVm *vm, uint16_t cs, uint16_t ip,
                 const uint16_t *args, int nargs,
                 uint16_t *ret_ax, uint16_t *ret_dx)
{
    if (nargs < 0 || nargs > 16) return -1;
    uint32_t sp = ORIG_STACK_TOP;
    uint32_t ss_linear = (uint32_t)ORIG_STACK_PARA * 16u;
    uint16_t frame[2 + 16];
    frame[0] = ORIG_SENTINEL_IP;
    frame[1] = ORIG_SENTINEL_PARA;
    for (int i = 0; i < nargs; i++) frame[2 + i] = args[i];
    /* C cdecl: caller pushes arguments right-to-left, so the first argument is
       at the lowest address immediately above the far return address. */
    uc_err err = uc_mem_write(vm->uc, ss_linear + sp, frame,
                              (size_t)(2 + nargs) * sizeof(uint16_t));
    if (err != UC_ERR_OK) {
        fprintf(stderr, "orig_vm: stack write failed: %s\n", uc_strerror(err));
        return -1;
    }

    if (reg_write(vm, UC_X86_REG_DS, ORIG_DGROUP_PARA) ||
        reg_write(vm, UC_X86_REG_ES, ORIG_DGROUP_PARA) ||
        reg_write(vm, UC_X86_REG_SS, ORIG_STACK_PARA) ||
        reg_write(vm, UC_X86_REG_SP, (uint16_t)sp) ||
        reg_write(vm, UC_X86_REG_BP, 0) ||
        reg_write(vm, UC_X86_REG_CS, cs) ||
        reg_write(vm, UC_X86_REG_IP, ip) ||
        reg_write(vm, UC_X86_REG_AX, 0) ||
        reg_write(vm, UC_X86_REG_DX, 0) ||
        reg_write(vm, UC_X86_REG_FLAGS, 0x202))
        return -1;

    uint32_t begin = (uint32_t)cs * 16u + (uint32_t)ip;
    err = uc_emu_start(vm->uc, begin, ORIG_SENTINEL_LINEAR, 0, 2000000);
    if (err != UC_ERR_OK) {
        uint16_t cur_cs = 0, cur_ip = 0;
        uc_reg_read(vm->uc, UC_X86_REG_CS, &cur_cs);
        uc_reg_read(vm->uc, UC_X86_REG_IP, &cur_ip);
        fprintf(stderr, "orig_vm: emulation failed at %04x:%04x: %s\n",
                cur_cs, cur_ip, uc_strerror(err));
        return -1;
    }
    uint16_t ax = 0, dx = 0;
    uc_reg_read(vm->uc, UC_X86_REG_AX, &ax);
    uc_reg_read(vm->uc, UC_X86_REG_DX, &dx);
    if (ret_ax) *ret_ax = ax;
    if (ret_dx) *ret_dx = dx;
    return 0;
}

void orig_vm_read(OrigVm *vm, uint32_t linear, void *buf, size_t len)
{
    uc_err err = uc_mem_read(vm->uc, linear, buf, len);
    if (err != UC_ERR_OK) {
        fprintf(stderr, "orig_vm: read %08x+%zu failed: %s\n",
                linear, len, uc_strerror(err));
        abort();
    }
}

void orig_vm_write(OrigVm *vm, uint32_t linear, const void *buf, size_t len)
{
    uc_err err = uc_mem_write(vm->uc, linear, buf, len);
    if (err != UC_ERR_OK) {
        fprintf(stderr, "orig_vm: write %08x+%zu failed: %s\n",
                linear, len, uc_strerror(err));
        abort();
    }
}

uint16_t orig_vm_read16(OrigVm *vm, uint32_t linear)
{
    uint16_t v = 0;
    orig_vm_read(vm, linear, &v, sizeof(v));
    return v;
}

void orig_vm_write16(OrigVm *vm, uint32_t linear, uint16_t value)
{
    orig_vm_write(vm, linear, &value, sizeof(value));
}

uint8_t orig_vm_read8(OrigVm *vm, uint32_t linear)
{
    uint8_t v = 0;
    orig_vm_read(vm, linear, &v, 1);
    return v;
}

void orig_vm_write8(OrigVm *vm, uint32_t linear, uint8_t value)
{
    orig_vm_write(vm, linear, &value, 1);
}

uint16_t orig_vm_ds16(OrigVm *vm, uint16_t off)
{
    return orig_vm_read16(vm, ds_linear(off));
}

void orig_vm_ds_write16(OrigVm *vm, uint16_t off, uint16_t value)
{
    orig_vm_write16(vm, ds_linear(off), value);
}

uint8_t orig_vm_ds8(OrigVm *vm, uint16_t off)
{
    return orig_vm_read8(vm, ds_linear(off));
}

void orig_vm_ds_write8(OrigVm *vm, uint16_t off, uint8_t value)
{
    orig_vm_write8(vm, ds_linear(off), value);
}

void orig_vm_ds_write(OrigVm *vm, uint16_t off, const void *buf, size_t len)
{
    orig_vm_write(vm, ds_linear(off), buf, len);
}

void orig_vm_ds_read(OrigVm *vm, uint16_t off, void *buf, size_t len)
{
    orig_vm_read(vm, ds_linear(off), buf, len);
}

void orig_vm_patch(OrigVm *vm, uint32_t linear, const uint8_t *bytes,
                   size_t len)
{
    orig_vm_write(vm, linear, bytes, len);
}

void orig_vm_patch_retf(OrigVm *vm, uint16_t seg, uint16_t off)
{
    uint8_t retf = 0xcb;
    orig_vm_write8(vm, (uint32_t)seg * 16u + off, retf);
}
