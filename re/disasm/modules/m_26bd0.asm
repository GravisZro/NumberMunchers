026bd0  8BC3               mov ax,bx
026bd2  48                 dec ax
026bd3  8CC2               mov dx,es
026bd5  EB00               jmp short 0x6bd7
026bd7  5F                 pop di
026bd8  5E                 pop si
026bd9  5D                 pop bp
026bda  CB                 retf
026bdb  55                 push bp
026bdc  8BEC               mov bp,sp
026bde  56                 push si
026bdf  FC                 cld
026be0  1E                 push ds
026be1  C57606             lds si,[bp+0x6]
026be4  8BD6               mov dx,si
026be6  EB0B               jmp short 0x6bf3
026be8  2C61               sub al,0x61
026bea  3C19               cmp al,0x19
026bec  7705               ja 0x26bf3
026bee  0441               add al,0x41
026bf0  8844FF             mov [si-0x1],al
026bf3  AC                 lodsb
026bf4  22C0               and al,al
026bf6  75F0               jnz 0x26be8
026bf8  8BC2               mov ax,dx
026bfa  8CDA               mov dx,ds
026bfc  1F                 pop ds
026bfd  5E                 pop si
026bfe  5D                 pop bp
026bff  CB                 retf
