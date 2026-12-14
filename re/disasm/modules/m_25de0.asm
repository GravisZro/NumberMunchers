025de0  0E                 push cs
025de1  E8EBFE             call 0x35ccf
025de4  8BE5               mov sp,bp
025de6  5D                 pop bp
025de7  CB                 retf
025de8  55                 push bp
025de9  8BEC               mov bp,sp
025deb  1E                 push ds
025dec  C55606             lds dx,[bp+0x6]
025def  B43C               mov ah,0x3c
025df1  8B4E04             mov cx,[bp+0x4]
025df4  CD21               int 0x21
025df6  1F                 pop ds
025df7  7202               jc 0x25dfb
025df9  EB08               jmp short 0x5e03
025dfb  50                 push ax
025dfc  9A04003B24         call 0x243b:0x4
025e01  EB00               jmp short 0x5e03
025e03  5D                 pop bp
025e04  C20600             ret 0x6
025e07  55                 push bp
025e08  8BEC               mov bp,sp
025e0a  56                 push si
025e0b  57                 push di
025e0c  8B7E0A             mov di,[bp+0xa]
025e0f  233EAE4F           and di,[0x4fae]
025e13  FF7608             push word [bp+0x8]
025e16  FF7606             push word [bp+0x6]
025e19  F7C78000           test di,0x80
025e1d  7404               jz 0x25e23
025e1f  33C0               xor ax,ax
025e21  EB03               jmp short 0x5e26
025e23  B80100             mov ax,0x1
025e26  50                 push ax
025e27  E8BEFF             call 0x25de8
025e2a  8BF0               mov si,ax
025e2c  0BF6               or si,si
025e2e  7C32               jl 0x25e62
025e30  C706E04C3127       mov word [0x4ce0],0x2731
025e36  C706DE4C0F00       mov word [0x4cde],0xf
025e3c  33C0               xor ax,ax
025e3e  50                 push ax
025e3f  56                 push si
025e40  9A0700AD24         call 0x24ad:0x7
025e45  59                 pop cx
025e46  59                 pop cx
025e47  A98000             test ax,0x80
025e4a  7405               jz 0x25e51
025e4c  B80020             mov ax,0x2000
025e4f  EB02               jmp short 0x5e53
025e51  33C0               xor ax,ax
025e53  0B06AC4F           or ax,[0x4fac]
025e57  0D0410             or ax,0x1004
025e5a  8BDE               mov bx,si
025e5c  D1E3               shl bx,1
025e5e  89                 db 0x89
025e5f  87                 db 0x87
