024f50  61                 popa
024f51  50                 push ax
024f52  0E                 push cs
024f53  E808FF             call 0x34e5e
024f56  EB00               jmp short 0x4f58
024f58  5D                 pop bp
024f59  CB                 retf
024f5a  55                 push bp
024f5b  8BEC               mov bp,sp
024f5d  56                 push si
024f5e  57                 push di
024f5f  FC                 cld
024f60  1E                 push ds
024f61  C47E06             les di,[bp+0x6]
024f64  8BD7               mov dx,di
024f66  32C0               xor al,al
024f68  B9FFFF             mov cx,0xffff
024f6b  F2AE               repne scasb
024f6d  06                 push es
024f6e  8D75FF             lea si,[di-0x1]
024f71  C47E0A             les di,[bp+0xa]
024f74  B9FFFF             mov cx,0xffff
024f77  F2AE               repne scasb
024f79  F7D1               not cx
024f7b  2BF9               sub di,cx
024f7d  06                 push es
024f7e  1F                 pop ds
024f7f  07                 pop es
024f80  87F7               xchg si,di
024f82  F7C60100           test si,0x1
024f86  7402               jz 0x24f8a
024f88  A4                 movsb
024f89  49                 dec cx
024f8a  D1E9               shr cx,1
024f8c  F3A5               rep movsw
024f8e  7301               jnc 0x24f91
