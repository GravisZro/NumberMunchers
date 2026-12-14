024df0  5D                 pop bp
024df1  CB                 retf
024df2  55                 push bp
024df3  8BEC               mov bp,sp
024df5  56                 push si
024df6  33C0               xor ax,ax
024df8  50                 push ax
024df9  FF7608             push word [bp+0x8]
024dfc  FF7606             push word [bp+0x6]
024dff  9A0D000725         call 0x2507:0xd
024e04  83C406             add sp,byte +0x6
024e07  8BF0               mov si,ax
024e09  83FEFF             cmp si,byte -0x1
024e0c  7504               jnz 0x24e12
024e0e  8BC6               mov ax,si
024e10  EB1C               jmp short 0x4e2e
024e12  F7460A0200         test word [bp+0xa],0x2
024e17  7406               jz 0x24e1f
024e19  F7C60100           test si,0x1
024e1d  7504               jnz 0x24e23
024e1f  33C0               xor ax,ax
024e21  EB0B               jmp short 0x4e2e
024e23  C7067F000500       mov word [0x7f],0x5
024e29  B8FFFF             mov ax,0xffff
024e2c  EB00               jmp short 0x4e2e
024e2e  5E                 pop si
024e2f  5D                 pop bp
