024f90  A4                 movsb
024f91  8BC2               mov ax,dx
024f93  8CC2               mov dx,es
024f95  1F                 pop ds
024f96  EB00               jmp short 0x4f98
024f98  5F                 pop di
024f99  5E                 pop si
024f9a  5D                 pop bp
024f9b  CB                 retf
024f9c  55                 push bp
024f9d  8BEC               mov bp,sp
024f9f  56                 push si
024fa0  57                 push di
024fa1  FC                 cld
024fa2  C47E06             les di,[bp+0x6]
024fa5  32C0               xor al,al
024fa7  B9FFFF             mov cx,0xffff
024faa  F2AE               repne scasb
024fac  8BC1               mov ax,cx
024fae  F7D0               not ax
