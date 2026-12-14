024fb0  48                 dec ax
024fb1  EB00               jmp short 0x4fb3
024fb3  5F                 pop di
024fb4  5E                 pop si
024fb5  5D                 pop bp
024fb6  CB                 retf
024fb7  55                 push bp
024fb8  8BEC               mov bp,sp
024fba  56                 push si
024fbb  57                 push di
024fbc  8CDA               mov dx,ds
024fbe  FC                 cld
024fbf  33C0               xor ax,ax
024fc1  8BD8               mov bx,ax
024fc3  C47E0A             les di,[bp+0xa]
024fc6  8BF7               mov si,di
024fc8  32C0               xor al,al
024fca  B9FFFF             mov cx,0xffff
024fcd  F2AE               repne scasb
024fcf  F7D1               not cx
024fd1  8BFE               mov di,si
024fd3  C57606             lds si,[bp+0x6]
024fd6  F3A6               repe cmpsb
024fd8  8A44FF             mov al,[si-0x1]
024fdb  268A5DFF           mov bl,[es:di-0x1]
024fdf  2B                 db 0x2b
