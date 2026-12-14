026b60  8B5608             mov dx,[bp+0x8]
026b63  8B4606             mov ax,[bp+0x6]
026b66  EB00               jmp short 0x6b68
026b68  5F                 pop di
026b69  5E                 pop si
026b6a  5D                 pop bp
026b6b  CB                 retf
026b6c  55                 push bp
026b6d  8BEC               mov bp,sp
026b6f  56                 push si
026b70  57                 push di
026b71  C45E0A             les bx,[bp+0xa]
026b74  26803F00           cmp byte [es:bx],0x0
026b78  7509               jnz 0x26b83
026b7a  8B5608             mov dx,[bp+0x8]
026b7d  8B4606             mov ax,[bp+0x6]
026b80  EB55               jmp short 0x6bd7
026b82  90                 nop
026b83  1E                 push ds
026b84  FC                 cld
026b85  C47E06             les di,[bp+0x6]
026b88  06                 push es
026b89  8BDF               mov bx,di
026b8b  33C0               xor ax,ax
026b8d  B9FFFF             mov cx,0xffff
026b90  F2AE               repne scasb
026b92  F7D1               not cx
026b94  87CA               xchg cx,dx
026b96  C47E0A             les di,[bp+0xa]
026b99  06                 push es
026b9a  8BEF               mov bp,di
026b9c  33C0               xor ax,ax
026b9e  B9FFFF             mov cx,0xffff
026ba1  F2AE               repne scasb
026ba3  41                 inc cx
026ba4  F7D1               not cx
026ba6  1F                 pop ds
026ba7  07                 pop es
026ba8  8BF5               mov si,bp
026baa  AC                 lodsb
026bab  87FB               xchg di,bx
026bad  87CA               xchg cx,dx
026baf  F2AE               repne scasb
026bb1  8BDF               mov bx,di
026bb3  7504               jnz 0x26bb9
026bb5  3BCA               cmp cx,dx
026bb7  7309               jnc 0x26bc2
026bb9  33DB               xor bx,bx
026bbb  8EC3               mov es,bx
026bbd  BB0100             mov bx,0x1
026bc0  EB0D               jmp short 0x6bcf
026bc2  87CA               xchg cx,dx
026bc4  E309               jcxz 0x26bcf
026bc6  8BC1               mov ax,cx
026bc8  49                 dec cx
026bc9  F3A6               repe cmpsb
026bcb  8BC8               mov cx,ax
026bcd  75D9               jnz 0x26ba8
026bcf  1F                 pop ds
