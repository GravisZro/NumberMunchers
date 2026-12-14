024da0  5F                 pop di
024da1  5E                 pop si
024da2  8BE5               mov sp,bp
024da4  5D                 pop bp
024da5  CB                 retf
024da6  55                 push bp
024da7  8BEC               mov bp,sp
024da9  8B5E06             mov bx,[bp+0x6]
024dac  D1E3               shl bx,1
024dae  F787844F0008       test word [bx+0x4f84],0x800
024db4  7412               jz 0x24dc8
024db6  B80200             mov ax,0x2
024db9  50                 push ax
024dba  33C0               xor ax,ax
024dbc  50                 push ax
024dbd  50                 push ax
024dbe  FF7606             push word [bp+0x6]
024dc1  9A0100E324         call 0x24e3:0x1
024dc6  8BE5               mov sp,bp
024dc8  1E                 push ds
024dc9  B440               mov ah,0x40
024dcb  8B5E06             mov bx,[bp+0x6]
024dce  8B4E0C             mov cx,[bp+0xc]
024dd1  C55608             lds dx,[bp+0x8]
024dd4  CD21               int 0x21
024dd6  1F                 pop ds
024dd7  720F               jc 0x24de8
024dd9  50                 push ax
024dda  8B5E06             mov bx,[bp+0x6]
024ddd  D1E3               shl bx,1
024ddf  818F844F0010       or word [bx+0x4f84],0x1000
024de5  58                 pop ax
024de6  EB08               jmp short 0x4df0
024de8  50                 push ax
024de9  9A04003B24         call 0x243b:0x4
024dee  EB00               jmp short 0x4df0
