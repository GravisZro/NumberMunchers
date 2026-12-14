024b30  EB00               jmp short 0x4b32
024b32  5E                 pop si
024b33  5D                 pop bp
024b34  CB                 retf
024b35  55                 push bp
024b36  8BEC               mov bp,sp
024b38  56                 push si
024b39  8B7606             mov si,[bp+0x6]
024b3c  B43E               mov ah,0x3e
024b3e  8BDE               mov bx,si
024b40  CD21               int 0x21
024b42  720C               jc 0x24b50
024b44  D1E3               shl bx,1
024b46  C787844FFFFF       mov word [bx+0x4f84],0xffff
024b4c  33C0               xor ax,ax
024b4e  EB08               jmp short 0x4b58
