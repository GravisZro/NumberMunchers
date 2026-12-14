01a190  58                 pop ax
01a191  CB                 retf
01a192  55                 push bp
01a193  8BEC               mov bp,sp
01a195  81EC8200           sub sp,0x82
01a199  1E                 push ds
01a19a  06                 push es
01a19b  56                 push si
01a19c  57                 push di
01a19d  B83427             mov ax,0x2734
01a1a0  8ED8               mov ds,ax
01a1a2  1E                 push ds
01a1a3  FC                 cld
01a1a4  8B460C             mov ax,[bp+0xc]
01a1a7  8ED8               mov ds,ax
01a1a9  8CD0               mov ax,ss
01a1ab  8EC0               mov es,ax
01a1ad  8B760A             mov si,[bp+0xa]
01a1b0  8BFD               mov di,bp
01a1b2  81EF8200           sub di,0x82
01a1b6  8C460C             mov [bp+0xc],es
01a1b9  897E0A             mov [bp+0xa],di
01a1bc  A4                 movsb
01a1bd  807CFF00           cmp byte [si-0x1],0x0
01a1c1  75F9               jnz 0x1a1bc
01a1c3  1F                 pop ds
01a1c4  1E                 push ds
01a1c5  8B560A             mov dx,[bp+0xa]
01a1c8  8B460C             mov ax,[bp+0xc]
01a1cb  8ED8               mov ds,ax
01a1cd  B000               mov al,0x0
01a1cf  B43D               mov ah,0x3d
01a1d1  CD21               int 0x21
01a1d3  1F                 pop ds
01a1d4  A3D436             mov [0x36d4],ax
01a1d7  7307               jnc 0x1a1e0
01a1d9  C746FEFFFF         mov word [bp-0x2],0xffff
01a1de  EB61               jmp short 0xa241
01a1e0  B83427             mov ax,0x2734
01a1e3  8EC0               mov es,ax
01a1e5  BFC42E             mov di,0x2ec4
01a1e8  833ED036FF         cmp word [0x36d0],byte -0x1
01a1ed  7409               jz 0x1a1f8
01a1ef  A1D036             mov ax,[0x36d0]
01a1f2  8EC0               mov es,ax
01a1f4  8B3ED236           mov di,[0x36d2]
01a1f8  C706D6360000       mov word [0x36d6],0x0
01a1fe  C706D8360000       mov word [0x36d8],0x0
01a204  1E                 push ds
01a205  8B1ED436           mov bx,[0x36d4]
01a209  8B0ECE36           mov cx,[0x36ce]
01a20d  8BD7               mov dx,di
01a20f  8CC0               mov ax,es
01a211  8ED8               mov ds,ax
01a213  B43F               mov ah,0x3f
01a215  CD21               int 0x21
01a217  1F                 pop ds
01a218  7307               jnc 0x1a221
01a21a  C746FEFDFF         mov word [bp-0x2],0xfffd
01a21f  EB18               jmp short 0xa239
01a221  8CC0               mov ax,es
01a223  50                 push ax
01a224  57                 push di
01a225  A1CE36             mov ax,[0x36ce]
01a228  50                 push ax
01a229  8B4608             mov ax,[bp+0x8]
01a22c  50                 push ax
01a22d  8B4606             mov ax,[bp+0x6]
01a230  50                 push ax
01a231  9A0000FD19         call 0x19fd:0x0
01a236  8946FE             mov [bp-0x2],ax
01a239  8B1ED436           mov bx,[0x36d4]
01a23d  B43E               mov ah,0x3e
01a23f  CD21               int 0x21
01a241  C706D436FFFF       mov word [0x36d4],0xffff
01a247  8B46FE             mov ax,[bp-0x2]
01a24a  5F                 pop di
01a24b  5E                 pop si
01a24c  07                 pop es
01a24d  1F                 pop ds
01a24e  8BE5               mov sp,bp
