024c20  55                 push bp
024c21  8BEC               mov bp,sp
024c23  1E                 push ds
024c24  B43F               mov ah,0x3f
024c26  8B5E06             mov bx,[bp+0x6]
024c29  8B4E0C             mov cx,[bp+0xc]
024c2c  C55608             lds dx,[bp+0x8]
024c2f  CD21               int 0x21
024c31  1F                 pop ds
024c32  7202               jc 0x24c36
024c34  EB08               jmp short 0x4c3e
024c36  50                 push ax
024c37  9A04003B24         call 0x243b:0x4
024c3c  EB00               jmp short 0x4c3e
024c3e  5D                 pop bp
024c3f  CB                 retf
