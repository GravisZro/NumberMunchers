#ifndef NM_TEST_ORIG_VM_H
#define NM_TEST_ORIG_VM_H

#include <stddef.h>
#include <stdint.h>

/* Minimal real-mode loader/runner for the unpacked original DOS executable
   (re/work/NM_UNP.EXE) using Unicorn.  The load module is mapped at linear 0
   and executed with DS=ES=DGROUP so original Turbo C large-model functions can
   be called directly with a C far-call stack frame. */
typedef struct OrigVm OrigVm;

OrigVm *orig_vm_open(const char *exe_path);
void orig_vm_close(OrigVm *vm);

int orig_vm_call(OrigVm *vm, uint16_t cs, uint16_t ip,
                 const uint16_t *args, int nargs,
                 uint16_t *ret_ax, uint16_t *ret_dx);

void orig_vm_read(OrigVm *vm, uint32_t linear, void *buf, size_t len);
void orig_vm_write(OrigVm *vm, uint32_t linear, const void *buf, size_t len);
uint16_t orig_vm_read16(OrigVm *vm, uint32_t linear);
void orig_vm_write16(OrigVm *vm, uint32_t linear, uint16_t value);
uint8_t orig_vm_read8(OrigVm *vm, uint32_t linear);
void orig_vm_write8(OrigVm *vm, uint32_t linear, uint8_t value);

/* Convenience wrappers for DGROUP (DS = paragraph 0x2734). */
uint16_t orig_vm_ds16(OrigVm *vm, uint16_t off);
void orig_vm_ds_write16(OrigVm *vm, uint16_t off, uint16_t value);
uint8_t orig_vm_ds8(OrigVm *vm, uint16_t off);
void orig_vm_ds_write8(OrigVm *vm, uint16_t off, uint8_t value);
void orig_vm_ds_write(OrigVm *vm, uint16_t off, const void *buf, size_t len);
void orig_vm_ds_read(OrigVm *vm, uint16_t off, void *buf, size_t len);

/* Patch code at physical linear address (used to neutralize scheduler/sound
   side-effect calls and to provide controlled return values). */
void orig_vm_patch(OrigVm *vm, uint32_t linear, const uint8_t *bytes,
                   size_t len);
void orig_vm_patch_retf(OrigVm *vm, uint16_t seg, uint16_t off);

/* Code hooks for low-level primitive interception (e.g. UI draw logging). */
typedef void (*OrigVmCodeHook)(OrigVm *vm, void *user, uint32_t addr);
void orig_vm_add_hook(OrigVm *vm, uint32_t begin, uint32_t end,
                      OrigVmCodeHook fn, void *user);

/* Stack/register access from inside a hook. */
uint16_t orig_vm_stack16(OrigVm *vm, int word_index_from_sp);
uint16_t orig_vm_get_sp(OrigVm *vm);
uint16_t orig_vm_get_ss(OrigVm *vm);
void orig_vm_hook_return_far(OrigVm *vm, uint16_t ax, uint16_t dx);
void orig_vm_set_ax_dx(OrigVm *vm, uint16_t ax, uint16_t dx);
void orig_vm_hook_return_far_cleanup(OrigVm *vm, uint16_t ax, uint16_t dx,
                                     uint16_t argbytes);

#endif
