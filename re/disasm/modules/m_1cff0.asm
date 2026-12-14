01cff0  07                 pop es
01cff1  1F                 pop ds
01cff2  8BE5               mov sp,bp
01cff4  5D                 pop bp
01cff5  CA0200             retf 0x2
01cff8  55                 push bp
01cff9  8BEC               mov bp,sp
01cffb  83EC02             sub sp,byte +0x2
01cffe  1E                 push ds
01cfff  06                 push es
01d000  56                 push si
01d001  57                 push di
01d002  B83427             mov ax,0x2734
01d005  8ED8               mov ds,ax
01d007  8B4606             mov ax,[bp+0x6]
01d00a  50                 push ax
01d00b  9A9A01651C         call 0x1c65:0x19a
01d010  3D0000             cmp ax,0x0
01d013  7405               jz 0x1d01a
01d015  8946FE             mov [bp-0x2],ax
01d018  EB1D               jmp short 0xd037
01d01a  8BFB               mov di,bx
01d01c  8BC2               mov ax,dx
01d01e  8EC0               mov es,ax
01d020  8B4606             mov ax,[bp+0x6]
01d023  263905             cmp [es:di],ax
01d026  7407               jz 0x1d02f
01d028  C746FE2FF8         mov word [bp-0x2],0xf82f
01d02d  EB08               jmp short 0xd037
01d02f  A36B40             mov [0x406b],ax
01d032  C746FE0000         mov word [bp-0x2],0x0
01d037  8B46FE             mov ax,[bp-0x2]
01d03a  5F                 pop di
01d03b  5E                 pop si
01d03c  07                 pop es
01d03d  1F                 pop ds
01d03e  8BE5               mov sp,bp
01d040  5D                 pop bp
01d041  CA0200             retf 0x2
01d044  55                 push bp
01d045  8BEC               mov bp,sp
01d047  83EC02             sub sp,byte +0x2
01d04a  1E                 push ds
01d04b  06                 push es
01d04c  56                 push si
01d04d  57                 push di
01d04e  B83427             mov ax,0x2734
01d051  8ED8               mov ds,ax
01d053  A16B40             mov ax,[0x406b]
01d056  8946FE             mov [bp-0x2],ax
01d059  3D0000             cmp ax,0x0
01d05c  7C05               jl 0x1d063
01d05e  3D3200             cmp ax,0x32
01d061  7E05               jng 0x1d068
01d063  C746FE2FF8         mov word [bp-0x2],0xf82f
01d068  8B46FE             mov ax,[bp-0x2]
01d06b  5F                 pop di
01d06c  5E                 pop si
01d06d  07                 pop es
01d06e  1F                 pop ds
01d06f  8BE5               mov sp,bp
01d071  5D                 pop bp
01d072  CB                 retf
01d073  55                 push bp
01d074  8BEC               mov bp,sp
01d076  83EC02             sub sp,byte +0x2
01d079  1E                 push ds
01d07a  06                 push es
01d07b  56                 push si
01d07c  57                 push di
01d07d  B83427             mov ax,0x2734
01d080  8ED8               mov ds,ax
01d082  8B460A             mov ax,[bp+0xa]
01d085  50                 push ax
01d086  9A9A01651C         call 0x1c65:0x19a
01d08b  3D0000             cmp ax,0x0
01d08e  7405               jz 0x1d095
01d090  8946FE             mov [bp-0x2],ax
01d093  EB19               jmp short 0xd0ae
01d095  8BF3               mov si,bx
01d097  8BC2               mov ax,dx
01d099  8ED8               mov ds,ax
01d09b  8B4608             mov ax,[bp+0x8]
01d09e  8EC0               mov es,ax
01d0a0  8B7E06             mov di,[bp+0x6]
01d0a3  B91800             mov cx,0x18
01d0a6  FC                 cld
01d0a7  F3A4               rep movsb
01d0a9  C746FE0000         mov word [bp-0x2],0x0
01d0ae  8B46FE             mov ax,[bp-0x2]
01d0b1  5F                 pop di
01d0b2  5E                 pop si
01d0b3  07                 pop es
01d0b4  1F                 pop ds
01d0b5  8BE5               mov sp,bp
01d0b7  5D                 pop bp
01d0b8  CA0600             retf 0x6
01d0bb  55                 push bp
01d0bc  8BEC               mov bp,sp
01d0be  83EC02             sub sp,byte +0x2
01d0c1  1E                 push ds
01d0c2  06                 push es
01d0c3  56                 push si
01d0c4  57                 push di
01d0c5  B83427             mov ax,0x2734
01d0c8  8ED8               mov ds,ax
01d0ca  33C0               xor ax,ax
01d0cc  50                 push ax
01d0cd  9A9A01651C         call 0x1c65:0x19a
01d0d2  8BF3               mov si,bx
01d0d4  BB0100             mov bx,0x1
01d0d7  B93200             mov cx,0x32
01d0da  83C618             add si,byte +0x18
01d0dd  833CFF             cmp word [si],byte -0x1
01d0e0  740A               jz 0x1d0ec
01d0e2  43                 inc bx
01d0e3  E2F5               loop 0xd0da
01d0e5  C746FE2EF8         mov word [bp-0x2],0xf82e
01d0ea  EB03               jmp short 0xd0ef
01d0ec  895EFE             mov [bp-0x2],bx
01d0ef  8B46FE             mov ax,[bp-0x2]
01d0f2  5F                 pop di
01d0f3  5E                 pop si
01d0f4  07                 pop es
01d0f5  1F                 pop ds
01d0f6  8BE5               mov sp,bp
01d0f8  5D                 pop bp
01d0f9  CB                 retf
01d0fa  55                 push bp
01d0fb  8BEC               mov bp,sp
01d0fd  83EC04             sub sp,byte +0x4
01d100  1E                 push ds
01d101  06                 push es
01d102  56                 push si
01d103  57                 push di
01d104  B83427             mov ax,0x2734
01d107  8ED8               mov ds,ax
01d109  9ACB00FF1C         call 0x1cff:0xcb
01d10e  3D0000             cmp ax,0x0
01d111  7F07               jg 0x1d11a
01d113  C746FE2EF8         mov word [bp-0x2],0xf82e
01d118  EB65               jmp short 0xd17f
01d11a  8946FC             mov [bp-0x4],ax
01d11d  50                 push ax
01d11e  9A9A01651C         call 0x1c65:0x19a
01d123  53                 push bx
01d124  8BFB               mov di,bx
01d126  8BC2               mov ax,dx
01d128  8EC0               mov es,ax
01d12a  33C0               xor ax,ax
01d12c  50                 push ax
01d12d  9A9A01651C         call 0x1c65:0x19a
01d132  8BF3               mov si,bx
01d134  B91800             mov cx,0x18
01d137  FC                 cld
01d138  F3A4               rep movsb
01d13a  5F                 pop di
01d13b  8B46FC             mov ax,[bp-0x4]
01d13e  268905             mov [es:di],ax
01d141  8B4608             mov ax,[bp+0x8]
01d144  26894504           mov [es:di+0x4],ax
01d148  8B5E06             mov bx,[bp+0x6]
01d14b  26895D02           mov [es:di+0x2],bx
01d14f  50                 push ax
01d150  53                 push bx
01d151  9ABD02231D         call 0x1d23:0x2bd
01d156  3D0000             cmp ax,0x0
01d159  7405               jz 0x1d160
01d15b  8946FE             mov [bp-0x2],ax
01d15e  EB1F               jmp short 0xd17f
01d160  8BC2               mov ax,dx
01d162  8ED8               mov ds,ax
01d164  8BF3               mov si,bx
01d166  8B4432             mov ax,[si+0x32]
01d169  26894514           mov [es:di+0x14],ax
01d16d  26C745120000       mov word [es:di+0x12],0x0
01d173  26C745160000       mov word [es:di+0x16],0x0
01d179  8B46FC             mov ax,[bp-0x4]
01d17c  8946FE             mov [bp-0x2],ax
01d17f  8B46FE             mov ax,[bp-0x2]
01d182  5F                 pop di
01d183  5E                 pop si
01d184  07                 pop es
01d185  1F                 pop ds
01d186  8BE5               mov sp,bp
01d188  5D                 pop bp
01d189  CA0400             retf 0x4
01d18c  55                 push bp
01d18d  8BEC               mov bp,sp
01d18f  83EC04             sub sp,byte +0x4
01d192  1E                 push ds
01d193  06                 push es
01d194  56                 push si
01d195  57                 push di
01d196  B83427             mov ax,0x2734
01d199  8ED8               mov ds,ax
01d19b  9ACB00FF1C         call 0x1cff:0xcb
01d1a0  3D0000             cmp ax,0x0
01d1a3  7F07               jg 0x1d1ac
01d1a5  C746FE2EF8         mov word [bp-0x2],0xf82e
01d1aa  EB3C               jmp short 0xd1e8
01d1ac  8946FC             mov [bp-0x4],ax
01d1af  50                 push ax
01d1b0  9A9A01651C         call 0x1c65:0x19a
01d1b5  53                 push bx
01d1b6  8BFB               mov di,bx
01d1b8  8BC2               mov ax,dx
01d1ba  8EC0               mov es,ax
01d1bc  8B4606             mov ax,[bp+0x6]
01d1bf  50                 push ax
01d1c0  9A9A01651C         call 0x1c65:0x19a
01d1c5  3D0000             cmp ax,0x0
01d1c8  7405               jz 0x1d1cf
01d1ca  8946FE             mov [bp-0x2],ax
01d1cd  EB19               jmp short 0xd1e8
01d1cf  8BF3               mov si,bx
01d1d1  8BC2               mov ax,dx
01d1d3  8ED8               mov ds,ax
01d1d5  B91800             mov cx,0x18
01d1d8  FC                 cld
01d1d9  F3A4               rep movsb
01d1db  5F                 pop di
01d1dc  8B46FC             mov ax,[bp-0x4]
01d1df  268905             mov [es:di],ax
01d1e2  8B46FC             mov ax,[bp-0x4]
01d1e5  8946FE             mov [bp-0x2],ax
01d1e8  8B46FE             mov ax,[bp-0x2]
01d1eb  5F                 pop di
01d1ec  5E                 pop si
01d1ed  07                 pop es
01d1ee  1F                 pop ds
01d1ef  8BE5               mov sp,bp
01d1f1  5D                 pop bp
01d1f2  CA0200             retf 0x2
01d1f5  55                 push bp
01d1f6  8BEC               mov bp,sp
01d1f8  83EC02             sub sp,byte +0x2
01d1fb  1E                 push ds
01d1fc  06                 push es
01d1fd  56                 push si
01d1fe  57                 push di
01d1ff  B83427             mov ax,0x2734
01d202  8ED8               mov ds,ax
01d204  8B4606             mov ax,[bp+0x6]
01d207  50                 push ax
01d208  9A9A01651C         call 0x1c65:0x19a
01d20d  3D0000             cmp ax,0x0
01d210  7405               jz 0x1d217
01d212  8946FE             mov [bp-0x2],ax
01d215  EB10               jmp short 0xd227
01d217  8BFB               mov di,bx
01d219  8BC2               mov ax,dx
01d21b  8EC0               mov es,ax
01d21d  26C705FFFF         mov word [es:di],0xffff
01d222  C746FE0000         mov word [bp-0x2],0x0
01d227  8B46FE             mov ax,[bp-0x2]
01d22a  5F                 pop di
01d22b  5E                 pop si
01d22c  07                 pop es
01d22d  1F                 pop ds
01d22e  8BE5               mov sp,bp
