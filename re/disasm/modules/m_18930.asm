018930  5F                 pop di
018931  5E                 pop si
018932  07                 pop es
018933  1F                 pop ds
018934  8BE5               mov sp,bp
018936  5D                 pop bp
018937  CA0E00             retf 0xe
01893a  55                 push bp
01893b  8BEC               mov bp,sp
01893d  81EC8400           sub sp,0x84
018941  1E                 push ds
018942  06                 push es
018943  56                 push si
018944  57                 push di
018945  B83427             mov ax,0x2734
018948  8ED8               mov ds,ax
01894a  1E                 push ds
01894b  FC                 cld
01894c  8B460E             mov ax,[bp+0xe]
01894f  8ED8               mov ds,ax
018951  8CD0               mov ax,ss
018953  8EC0               mov es,ax
018955  8B760C             mov si,[bp+0xc]
018958  8BFD               mov di,bp
01895a  81EF8400           sub di,0x84
01895e  8C460E             mov [bp+0xe],es
018961  897E0C             mov [bp+0xc],di
018964  A4                 movsb
018965  807CFF00           cmp byte [si-0x1],0x0
018969  75F9               jnz 0x18964
01896b  1F                 pop ds
01896c  1E                 push ds
01896d  8B560C             mov dx,[bp+0xc]
018970  8B460E             mov ax,[bp+0xe]
018973  8ED8               mov ds,ax
018975  B000               mov al,0x0
018977  B43D               mov ah,0x3d
018979  CD21               int 0x21
01897b  1F                 pop ds
01897c  A3D436             mov [0x36d4],ax
01897f  7307               jnc 0x18988
018981  C746FEFFFF         mov word [bp-0x2],0xffff
018986  EB68               jmp short 0x89f0
018988  B83427             mov ax,0x2734
01898b  8EC0               mov es,ax
01898d  BFC42E             mov di,0x2ec4
018990  833ED036FF         cmp word [0x36d0],byte -0x1
018995  7409               jz 0x189a0
018997  A1D036             mov ax,[0x36d0]
01899a  8EC0               mov es,ax
01899c  8B3ED236           mov di,[0x36d2]
0189a0  C706D6360000       mov word [0x36d6],0x0
0189a6  C706D8360000       mov word [0x36d8],0x0
0189ac  1E                 push ds
0189ad  8B1ED436           mov bx,[0x36d4]
0189b1  8B0ECE36           mov cx,[0x36ce]
0189b5  8BD7               mov dx,di
0189b7  8CC0               mov ax,es
0189b9  8ED8               mov ds,ax
0189bb  B43F               mov ah,0x3f
0189bd  CD21               int 0x21
0189bf  1F                 pop ds
0189c0  7307               jnc 0x189c9
0189c2  C746FEFDFF         mov word [bp-0x2],0xfffd
0189c7  EB1F               jmp short 0x89e8
0189c9  8CC0               mov ax,es
0189cb  50                 push ax
0189cc  57                 push di
0189cd  A1CE36             mov ax,[0x36ce]
0189d0  2D0A00             sub ax,0xa
0189d3  50                 push ax
0189d4  8B460A             mov ax,[bp+0xa]
0189d7  50                 push ax
0189d8  8B4608             mov ax,[bp+0x8]
0189db  50                 push ax
0189dc  8B4606             mov ax,[bp+0x6]
0189df  50                 push ax
0189e0  9A0E009817         call 0x1798:0xe
0189e5  8946FE             mov [bp-0x2],ax
0189e8  8B1ED436           mov bx,[0x36d4]
0189ec  B43E               mov ah,0x3e
0189ee  CD21               int 0x21
0189f0  C706D436FFFF       mov word [0x36d4],0xffff
0189f6  8B46FE             mov ax,[bp-0x2]
0189f9  5F                 pop di
0189fa  5E                 pop si
0189fb  07                 pop es
0189fc  1F                 pop ds
0189fd  8BE5               mov sp,bp
0189ff  5D                 pop bp
018a00  CA0A00             retf 0xa
018a03  55                 push bp
018a04  8BEC               mov bp,sp
018a06  83EC02             sub sp,byte +0x2
018a09  1E                 push ds
018a0a  06                 push es
018a0b  56                 push si
018a0c  57                 push di
018a0d  B83427             mov ax,0x2734
018a10  8ED8               mov ds,ax
018a12  53                 push bx
018a13  51                 push cx
018a14  52                 push dx
018a15  833ED436FF         cmp word [0x36d4],byte -0x1
018a1a  7503               jnz 0x18a1f
018a1c  F9                 stc
018a1d  EB50               jmp short 0x8a6f
018a1f  8CD8               mov ax,ds
018a21  8EC0               mov es,ax
018a23  BFC42E             mov di,0x2ec4
018a26  833ED036FF         cmp word [0x36d0],byte -0x1
018a2b  7409               jz 0x18a36
018a2d  A1D036             mov ax,[0x36d0]
018a30  8EC0               mov es,ax
018a32  8B3ED236           mov di,[0x36d2]
018a36  8B4606             mov ax,[bp+0x6]
018a39  2BC7               sub ax,di
018a3b  0106D836           add [0x36d8],ax
018a3f  7305               jnc 0x18a46
018a41  8306D63601         add word [0x36d6],byte +0x1
018a46  8B1ED436           mov bx,[0x36d4]
018a4a  8B0ED636           mov cx,[0x36d6]
018a4e  8B16D836           mov dx,[0x36d8]
018a52  B000               mov al,0x0
018a54  B442               mov ah,0x42
018a56  CD21               int 0x21
018a58  1E                 push ds
018a59  8B1ED436           mov bx,[0x36d4]
018a5d  8B0ECE36           mov cx,[0x36ce]
018a61  8BD7               mov dx,di
018a63  8CC0               mov ax,es
018a65  8ED8               mov ds,ax
018a67  B43F               mov ah,0x3f
018a69  CD21               int 0x21
018a6b  1F                 pop ds
018a6c  897EFE             mov [bp-0x2],di
018a6f  5A                 pop dx
018a70  59                 pop cx
018a71  5B                 pop bx
018a72  8B46FE             mov ax,[bp-0x2]
018a75  5F                 pop di
018a76  5E                 pop si
018a77  07                 pop es
018a78  1F                 pop ds
018a79  8BE5               mov sp,bp
018a7b  5D                 pop bp
018a7c  CA0200             retf 0x2
018a7f  00                 db 0x00
