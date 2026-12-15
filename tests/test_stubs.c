#include <stdint.h>
#include "port.h"

/* Headless replacements for the SDL2 platform bridge normally in src/main.c. */
int nm_joy_present(void) { return 0; }
void nm_joy_axes(int *x, int *y) { if (x) *x = 512; if (y) *y = 512; }
int nm_joy_button(int b) { (void)b; return 0; }
int nm_mouse_take_click(int *x, int *y) { (void)x; (void)y; return 0; }
void sdl_present(void) { }
