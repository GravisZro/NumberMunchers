024fe0  C3                 ret
024fe1  8EDA               mov ds,dx
024fe3  EB00               jmp short 0x4fe5
024fe5  5F                 pop di
024fe6  5E                 pop si
024fe7  5D                 pop bp
024fe8  CB                 retf
024fe9  55                 push bp
024fea  8BEC               mov bp,sp
024fec  56                 push si
024fed  57                 push di
024fee  FC                 cld
024fef  C47E0A             les di,[bp+0xa]
024ff2  8BF7               mov si,di
024ff4  32C0               xor al,al
024ff6  B9FFFF             mov cx,0xffff
024ff9  F2AE               repne scasb
024ffb  F7D1               not cx
024ffd  1E                 push ds
024ffe  06                 push es
024fff  1F                 pop ds
025000  C47E06             les di,[bp+0x6]
025003  F3A4               rep movsb
025005  1F                 pop ds
025006  8B5608             mov dx,[bp+0x8]
025009  8B4606             mov ax,[bp+0x6]
02500c  EB00               jmp short 0x500e
02500e  5F                 pop di
02500f  5E                 pop si
