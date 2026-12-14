026af0  44                 inc sp
026af1  FFAC22C0           jmp far [si-0x3fde]
026af5  75F0               jnz 0x36ae7
026af7  8BC2               mov ax,dx
026af9  8CDA               mov dx,ds
026afb  1F                 pop ds
026afc  5E                 pop si
026afd  5D                 pop bp
026afe  CB                 retf
026aff  55                 push bp
026b00  8BEC               mov bp,sp
026b02  56                 push si
026b03  57                 push di
026b04  8CDA               mov dx,ds
026b06  FC                 cld
026b07  C47E0A             les di,[bp+0xa]
026b0a  8BF7               mov si,di
026b0c  8B460E             mov ax,[bp+0xe]
026b0f  8BC8               mov cx,ax
026b11  E31E               jcxz 0x26b31
026b13  8BD8               mov bx,ax
026b15  32C0               xor al,al
026b17  F2AE               repne scasb
026b19  2BD9               sub bx,cx
026b1b  8BCB               mov cx,bx
026b1d  8BFE               mov di,si
026b1f  C57606             lds si,[bp+0x6]
026b22  F3A6               repe cmpsb
026b24  8A44FF             mov al,[si-0x1]
026b27  268A5DFF           mov bl,[es:di-0x1]
026b2b  32E4               xor ah,ah
026b2d  8AFC               mov bh,ah
026b2f  2B                 db 0x2b
