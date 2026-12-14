016c90  CB                 retf
016c91  00558B             add [di-0x75],dl
016c94  EC                 in al,dx
016c95  83EC02             sub sp,byte +0x2
016c98  1E                 push ds
016c99  06                 push es
016c9a  56                 push si
016c9b  57                 push di
016c9c  B83427             mov ax,0x2734
016c9f  8ED8               mov ds,ax
016ca1  8B4606             mov ax,[bp+0x6]
016ca4  3D0000             cmp ax,0x0
016ca7  7205               jc 0x16cae
016ca9  3D1500             cmp ax,0x15
016cac  7607               jna 0x16cb5
016cae  C746FEFAFF         mov word [bp-0x2],0xfffa
016cb3  EB08               jmp short 0x6cbd
016cb5  A3262E             mov [0x2e26],ax
016cb8  C746FE0000         mov word [bp-0x2],0x0
016cbd  8B46FE             mov ax,[bp-0x2]
016cc0  5F                 pop di
016cc1  5E                 pop si
016cc2  07                 pop es
016cc3  1F                 pop ds
016cc4  8BE5               mov sp,bp
016cc6  5D                 pop bp
016cc7  CA0200             retf 0x2
016cca  55                 push bp
016ccb  8BEC               mov bp,sp
016ccd  83EC02             sub sp,byte +0x2
016cd0  1E                 push ds
016cd1  06                 push es
016cd2  56                 push si
016cd3  57                 push di
016cd4  B83427             mov ax,0x2734
016cd7  8ED8               mov ds,ax
016cd9  C746FE0000         mov word [bp-0x2],0x0
016cde  A1262E             mov ax,[0x2e26]
016ce1  50                 push ax
016ce2  9A9F01C916         call 0x16c9:0x19f
016ce7  3D0000             cmp ax,0x0
016cea  7305               jnc 0x16cf1
016cec  8946FE             mov [bp-0x2],ax
016cef  EB70               jmp short 0x6d61
016cf1  8BF8               mov di,ax
016cf3  8BC2               mov ax,dx
016cf5  8EC0               mov es,ax
016cf7  8B5E06             mov bx,[bp+0x6]
016cfa  83FB01             cmp bx,byte +0x1
016cfd  7534               jnz 0x16d33
016cff  891E282E           mov [0x2e28],bx
016d03  C7062A2E0000       mov word [0x2e2a],0x0
016d09  26803D09           cmp byte [es:di],0x9
016d0d  741A               jz 0x16d29
016d0f  53                 push bx
016d10  55                 push bp
016d11  B40F               mov ah,0xf
016d13  CD10               int 0x10
016d15  5D                 pop bp
016d16  5B                 pop bx
016d17  263A4516           cmp al,[es:di+0x16]
016d1b  7444               jz 0x16d61
016d1d  268A4516           mov al,[es:di+0x16]
016d21  55                 push bp
016d22  B400               mov ah,0x0
016d24  CD10               int 0x10
016d26  5D                 pop bp
016d27  EB38               jmp short 0x6d61
016d29  B80200             mov ax,0x2
016d2c  9A410CC916         call 0x16c9:0xc41
016d31  EB2E               jmp short 0x6d61
016d33  83FB00             cmp bx,byte +0x0
016d36  7524               jnz 0x16d5c
016d38  891E282E           mov [0x2e28],bx
016d3c  C7062A2E0000       mov word [0x2e2a],0x0
016d42  26803D09           cmp byte [es:di],0x9
016d46  740A               jz 0x16d52
016d48  B003               mov al,0x3
016d4a  55                 push bp
016d4b  B400               mov ah,0x0
016d4d  CD10               int 0x10
016d4f  5D                 pop bp
016d50  EB0F               jmp short 0x6d61
016d52  B82000             mov ax,0x20
016d55  9A410CC916         call 0x16c9:0xc41
016d5a  EB05               jmp short 0x6d61
016d5c  C746FEF9FF         mov word [bp-0x2],0xfff9
016d61  8B46FE             mov ax,[bp-0x2]
016d64  5F                 pop di
016d65  5E                 pop si
016d66  07                 pop es
016d67  1F                 pop ds
016d68  8BE5               mov sp,bp
016d6a  5D                 pop bp
016d6b  CA0200             retf 0x2
016d6e  55                 push bp
016d6f  8BEC               mov bp,sp
016d71  83EC02             sub sp,byte +0x2
016d74  1E                 push ds
016d75  06                 push es
016d76  56                 push si
016d77  57                 push di
016d78  B83427             mov ax,0x2734
016d7b  8ED8               mov ds,ax
016d7d  A1262E             mov ax,[0x2e26]
016d80  8946FE             mov [bp-0x2],ax
016d83  3D0000             cmp ax,0x0
016d86  7C05               jl 0x16d8d
016d88  3D1500             cmp ax,0x15
016d8b  7E05               jng 0x16d92
016d8d  C746FEFAFF         mov word [bp-0x2],0xfffa
016d92  8B46FE             mov ax,[bp-0x2]
016d95  5F                 pop di
016d96  5E                 pop si
016d97  07                 pop es
016d98  1F                 pop ds
016d99  8BE5               mov sp,bp
016d9b  5D                 pop bp
016d9c  CB                 retf
016d9d  55                 push bp
016d9e  8BEC               mov bp,sp
016da0  83EC02             sub sp,byte +0x2
016da3  1E                 push ds
016da4  06                 push es
016da5  56                 push si
016da6  57                 push di
016da7  B83427             mov ax,0x2734
016daa  8ED8               mov ds,ax
016dac  8B4608             mov ax,[bp+0x8]
016daf  8EC0               mov es,ax
016db1  8B7E06             mov di,[bp+0x6]
016db4  B83427             mov ax,0x2734
016db7  8ED8               mov ds,ax
016db9  BEC22D             mov si,0x2dc2
016dbc  B90400             mov cx,0x4
016dbf  FC                 cld
016dc0  F3A4               rep movsb
016dc2  26C60500           mov byte [es:di],0x0
016dc6  C746FE0000         mov word [bp-0x2],0x0
016dcb  8B46FE             mov ax,[bp-0x2]
016dce  5F                 pop di
016dcf  5E                 pop si
016dd0  07                 pop es
016dd1  1F                 pop ds
016dd2  8BE5               mov sp,bp
016dd4  5D                 pop bp
016dd5  CA0400             retf 0x4
016dd8  55                 push bp
016dd9  8BEC               mov bp,sp
016ddb  83EC02             sub sp,byte +0x2
016dde  1E                 push ds
016ddf  06                 push es
016de0  56                 push si
016de1  57                 push di
016de2  B83427             mov ax,0x2734
016de5  8ED8               mov ds,ax
016de7  8B4606             mov ax,[bp+0x6]
016dea  3D0008             cmp ax,0x800
016ded  7319               jnc 0x16e08
016def  3D0000             cmp ax,0x0
016df2  750D               jnz 0x16e01
016df4  C706D036FFFF       mov word [0x36d0],0xffff
016dfa  C746FE0000         mov word [bp-0x2],0x0
016dff  EB21               jmp short 0x6e22
016e01  C746FEFEFF         mov word [bp-0x2],0xfffe
016e06  EB1A               jmp short 0x6e22
016e08  8B460A             mov ax,[bp+0xa]
016e0b  A3D036             mov [0x36d0],ax
016e0e  8B4608             mov ax,[bp+0x8]
016e11  A3D236             mov [0x36d2],ax
016e14  8B4606             mov ax,[bp+0x6]
016e17  2D0A00             sub ax,0xa
016e1a  A3CE36             mov [0x36ce],ax
016e1d  C746FE0000         mov word [bp-0x2],0x0
016e22  8B46FE             mov ax,[bp-0x2]
016e25  5F                 pop di
016e26  5E                 pop si
016e27  07                 pop es
016e28  1F                 pop ds
016e29  8BE5               mov sp,bp
016e2b  5D                 pop bp
016e2c  CA0600             retf 0x6
016e2f  55                 push bp
016e30  8BEC               mov bp,sp
016e32  83EC02             sub sp,byte +0x2
016e35  1E                 push ds
016e36  06                 push es
016e37  56                 push si
016e38  57                 push di
016e39  B83427             mov ax,0x2734
016e3c  8ED8               mov ds,ax
016e3e  8B4606             mov ax,[bp+0x6]
016e41  3D0000             cmp ax,0x0
016e44  7205               jc 0x16e4b
016e46  3D1500             cmp ax,0x15
016e49  7607               jna 0x16e52
016e4b  C746FEFAFF         mov word [bp-0x2],0xfffa
016e50  EB28               jmp short 0x6e7a
016e52  BFE736             mov di,0x36e7
016e55  B83800             mov ax,0x38
016e58  8B4E06             mov cx,[bp+0x6]
016e5b  F7E1               mul cx
016e5d  03F8               add di,ax
016e5f  B83427             mov ax,0x2734
016e62  8EC0               mov es,ax
016e64  8BC7               mov ax,di
016e66  8CC2               mov dx,es
016e68  268A1D             mov bl,[es:di]
016e6b  3A5E06             cmp bl,[bp+0x6]
016e6e  7407               jz 0x16e77
016e70  C746FE19FC         mov word [bp-0x2],0xfc19
016e75  EB03               jmp short 0x6e7a
016e77  8946FE             mov [bp-0x2],ax
016e7a  8B46FE             mov ax,[bp-0x2]
016e7d  5F                 pop di
016e7e  5E                 pop si
016e7f  07                 pop es
016e80  1F                 pop ds
016e81  8BE5               mov sp,bp
016e83  5D                 pop bp
016e84  CA0200             retf 0x2
016e87  55                 push bp
016e88  8BEC               mov bp,sp
016e8a  83EC02             sub sp,byte +0x2
016e8d  1E                 push ds
016e8e  06                 push es
016e8f  56                 push si
016e90  57                 push di
016e91  B83427             mov ax,0x2734
016e94  8ED8               mov ds,ax
016e96  8B460A             mov ax,[bp+0xa]
016e99  50                 push ax
016e9a  9A9F01C916         call 0x16c9:0x19f
016e9f  3D0000             cmp ax,0x0
016ea2  7307               jnc 0x16eab
016ea4  C746FE19FC         mov word [bp-0x2],0xfc19
016ea9  EB19               jmp short 0x6ec4
016eab  8BF0               mov si,ax
016ead  8BC2               mov ax,dx
016eaf  8ED8               mov ds,ax
016eb1  8B4608             mov ax,[bp+0x8]
016eb4  8EC0               mov es,ax
016eb6  8B7E06             mov di,[bp+0x6]
016eb9  B93800             mov cx,0x38
016ebc  FC                 cld
016ebd  F3A4               rep movsb
016ebf  C746FE0000         mov word [bp-0x2],0x0
016ec4  8B46FE             mov ax,[bp-0x2]
016ec7  5F                 pop di
016ec8  5E                 pop si
016ec9  07                 pop es
016eca  1F                 pop ds
016ecb  8BE5               mov sp,bp
016ecd  5D                 pop bp
016ece  CA0600             retf 0x6
016ed1  55                 push bp
016ed2  8BEC               mov bp,sp
016ed4  83EC02             sub sp,byte +0x2
016ed7  1E                 push ds
016ed8  06                 push es
016ed9  56                 push si
016eda  57                 push di
016edb  B83427             mov ax,0x2734
016ede  8ED8               mov ds,ax
016ee0  C746FE0000         mov word [bp-0x2],0x0
016ee5  C706262EFFFF       mov word [0x2e26],0xffff
016eeb  C706282EFFFF       mov word [0x2e28],0xffff
016ef1  C7062A2EFFFF       mov word [0x2e2a],0xffff
016ef7  C7062C2E0100       mov word [0x2e2c],0x1
016efd  C606E23600         mov byte [0x36e2],0x0
016f02  C606E33600         mov byte [0x36e3],0x0
016f07  C606E43600         mov byte [0x36e4],0x0
016f0c  C606E53600         mov byte [0x36e5],0x0
016f11  C606E63600         mov byte [0x36e6],0x0
016f16  BBE736             mov bx,0x36e7
016f19  B83800             mov ax,0x38
016f1c  B90000             mov cx,0x0
016f1f  F7E1               mul cx
016f21  03D8               add bx,ax
016f23  C60700             mov byte [bx],0x0
016f26  C6471604           mov byte [bx+0x16],0x4
016f2a  C6471702           mov byte [bx+0x17],0x2
016f2e  C747184001         mov word [bx+0x18],0x140
016f33  C7471AC800         mov word [bx+0x1a],0xc8
016f38  C6471C01           mov byte [bx+0x1c],0x1
016f3c  C6471D01           mov byte [bx+0x1d],0x1
016f40  C7471E00B8         mov word [bx+0x1e],0xb800
016f45  C747200000         mov word [bx+0x20],0x0
016f4a  C747220100         mov word [bx+0x22],0x1
016f4f  C747240000         mov word [bx+0x24],0x0
016f54  C747260000         mov word [bx+0x26],0x0
016f59  C747280000         mov word [bx+0x28],0x0
016f5e  C7472A0000         mov word [bx+0x2a],0x0
016f63  C7472C0000         mov word [bx+0x2c],0x0
016f68  C7472E0000         mov word [bx+0x2e],0x0
016f6d  C747300000         mov word [bx+0x30],0x0
016f72  C747320000         mov word [bx+0x32],0x0
016f77  C747340000         mov word [bx+0x34],0x0
016f7c  C747360000         mov word [bx+0x36],0x0
016f81  BBE736             mov bx,0x36e7
016f84  B83800             mov ax,0x38
016f87  B90100             mov cx,0x1
016f8a  F7E1               mul cx
016f8c  03D8               add bx,ax
016f8e  C60701             mov byte [bx],0x1
016f91  C6471606           mov byte [bx+0x16],0x6
016f95  C6471701           mov byte [bx+0x17],0x1
016f99  C747188002         mov word [bx+0x18],0x280
016f9e  C7471AC800         mov word [bx+0x1a],0xc8
016fa3  C6471C01           mov byte [bx+0x1c],0x1
016fa7  C6471D01           mov byte [bx+0x1d],0x1
016fab  C7471E00B8         mov word [bx+0x1e],0xb800
016fb0  C747200000         mov word [bx+0x20],0x0
016fb5  C747220200         mov word [bx+0x22],0x2
016fba  C747240000         mov word [bx+0x24],0x0
016fbf  C747260000         mov word [bx+0x26],0x0
016fc4  C747280000         mov word [bx+0x28],0x0
016fc9  C7472A0000         mov word [bx+0x2a],0x0
016fce  C7472C0000         mov word [bx+0x2c],0x0
016fd3  C7472E0000         mov word [bx+0x2e],0x0
016fd8  C747300000         mov word [bx+0x30],0x0
016fdd  C747320000         mov word [bx+0x32],0x0
016fe2  C747340000         mov word [bx+0x34],0x0
016fe7  C747360000         mov word [bx+0x36],0x0
016fec  BBE736             mov bx,0x36e7
016fef  B83800             mov ax,0x38
016ff2  B90200             mov cx,0x2
016ff5  F7E1               mul cx
016ff7  03D8               add bx,ax
016ff9  C60702             mov byte [bx],0x2
016ffc  C647160D           mov byte [bx+0x16],0xd
017000  C6471701           mov byte [bx+0x17],0x1
017004  C747184001         mov word [bx+0x18],0x140
017009  C7471AC800         mov word [bx+0x1a],0xc8
01700e  C6471C04           mov byte [bx+0x1c],0x4
017012  C6471D08           mov byte [bx+0x1d],0x8
017016  C7471E00A0         mov word [bx+0x1e],0xa000
01701b  C747200020         mov word [bx+0x20],0x2000
017020  C747220300         mov word [bx+0x22],0x3
017025  C747240000         mov word [bx+0x24],0x0
01702a  C747260000         mov word [bx+0x26],0x0
01702f  C747280000         mov word [bx+0x28],0x0
017034  C7472A0000         mov word [bx+0x2a],0x0
017039  C7472C0000         mov word [bx+0x2c],0x0
01703e  C7472E0000         mov word [bx+0x2e],0x0
017043  C747300000         mov word [bx+0x30],0x0
017048  C747320000         mov word [bx+0x32],0x0
01704d  C747340000         mov word [bx+0x34],0x0
017052  C747360000         mov word [bx+0x36],0x0
017057  BBE736             mov bx,0x36e7
01705a  B83800             mov ax,0x38
01705d  B90300             mov cx,0x3
017060  F7E1               mul cx
017062  03D8               add bx,ax
017064  C60703             mov byte [bx],0x3
017067  C647160E           mov byte [bx+0x16],0xe
01706b  C6471701           mov byte [bx+0x17],0x1
01706f  C747188002         mov word [bx+0x18],0x280
017074  C7471AC800         mov word [bx+0x1a],0xc8
017079  C6471C04           mov byte [bx+0x1c],0x4
01707d  C6471D04           mov byte [bx+0x1d],0x4
017081  C7471E00A0         mov word [bx+0x1e],0xa000
017086  C747200040         mov word [bx+0x20],0x4000
01708b  C747220300         mov word [bx+0x22],0x3
017090  C747240000         mov word [bx+0x24],0x0
017095  C747260000         mov word [bx+0x26],0x0
01709a  C747280000         mov word [bx+0x28],0x0
01709f  C7472A0000         mov word [bx+0x2a],0x0
0170a4  C7472C0000         mov word [bx+0x2c],0x0
0170a9  C7472E0000         mov word [bx+0x2e],0x0
0170ae  C747300000         mov word [bx+0x30],0x0
0170b3  C747320000         mov word [bx+0x32],0x0
0170b8  C747340000         mov word [bx+0x34],0x0
0170bd  C747360000         mov word [bx+0x36],0x0
0170c2  BBE736             mov bx,0x36e7
0170c5  B83800             mov ax,0x38
0170c8  B90400             mov cx,0x4
0170cb  F7E1               mul cx
0170cd  03D8               add bx,ax
0170cf  C60704             mov byte [bx],0x4
0170d2  C647160F           mov byte [bx+0x16],0xf
0170d6  C6471701           mov byte [bx+0x17],0x1
0170da  C747188002         mov word [bx+0x18],0x280
0170df  C7471A5E01         mov word [bx+0x1a],0x15e
0170e4  C6471C01           mov byte [bx+0x1c],0x1
0170e8  C6471D02           mov byte [bx+0x1d],0x2
0170ec  C7471E00A0         mov word [bx+0x1e],0xa000
0170f1  C747200080         mov word [bx+0x20],0x8000
0170f6  C747220000         mov word [bx+0x22],0x0
0170fb  C747240000         mov word [bx+0x24],0x0
017100  C747260000         mov word [bx+0x26],0x0
017105  C747280000         mov word [bx+0x28],0x0
01710a  C7472A0000         mov word [bx+0x2a],0x0
01710f  C7472C0000         mov word [bx+0x2c],0x0
017114  C7472E0000         mov word [bx+0x2e],0x0
017119  C747300000         mov word [bx+0x30],0x0
01711e  C747320000         mov word [bx+0x32],0x0
017123  C747340000         mov word [bx+0x34],0x0
017128  C747360000         mov word [bx+0x36],0x0
01712d  BBE736             mov bx,0x36e7
017130  B83800             mov ax,0x38
017133  B90500             mov cx,0x5
017136  F7E1               mul cx
017138  03D8               add bx,ax
01713a  C60705             mov byte [bx],0x5
01713d  C6471610           mov byte [bx+0x16],0x10
017141  C6471701           mov byte [bx+0x17],0x1
017145  C747188002         mov word [bx+0x18],0x280
01714a  C7471A5E01         mov word [bx+0x1a],0x15e
01714f  C6471C04           mov byte [bx+0x1c],0x4
017153  C6471D02           mov byte [bx+0x1d],0x2
017157  C7471E00A0         mov word [bx+0x1e],0xa000
01715c  C747200080         mov word [bx+0x20],0x8000
017161  C747220300         mov word [bx+0x22],0x3
017166  C747240000         mov word [bx+0x24],0x0
01716b  C747260000         mov word [bx+0x26],0x0
017170  C747280000         mov word [bx+0x28],0x0
017175  C7472A0000         mov word [bx+0x2a],0x0
01717a  C7472C0000         mov word [bx+0x2c],0x0
01717f  C7472E0000         mov word [bx+0x2e],0x0
017184  C747300000         mov word [bx+0x30],0x0
017189  C747320000         mov word [bx+0x32],0x0
01718e  C747340000         mov word [bx+0x34],0x0
017193  C747360000         mov word [bx+0x36],0x0
017198  BBE736             mov bx,0x36e7
01719b  B83800             mov ax,0x38
01719e  B90600             mov cx,0x6
0171a1  F7E1               mul cx
0171a3  03D8               add bx,ax
0171a5  C60706             mov byte [bx],0x6
0171a8  C6471611           mov byte [bx+0x16],0x11
0171ac  C6471701           mov byte [bx+0x17],0x1
0171b0  C747188002         mov word [bx+0x18],0x280
0171b5  C7471AE001         mov word [bx+0x1a],0x1e0
0171ba  C6471C01           mov byte [bx+0x1c],0x1
0171be  C6471D01           mov byte [bx+0x1d],0x1
0171c2  C7471E00A0         mov word [bx+0x1e],0xa000
0171c7  C747200000         mov word [bx+0x20],0x0
0171cc  C747220000         mov word [bx+0x22],0x0
0171d1  C747240000         mov word [bx+0x24],0x0
0171d6  C747260000         mov word [bx+0x26],0x0
0171db  C747280000         mov word [bx+0x28],0x0
0171e0  C7472A0000         mov word [bx+0x2a],0x0
0171e5  C7472C0000         mov word [bx+0x2c],0x0
0171ea  C7472E0000         mov word [bx+0x2e],0x0
0171ef  C747300000         mov word [bx+0x30],0x0
0171f4  C747320000         mov word [bx+0x32],0x0
0171f9  C747340000         mov word [bx+0x34],0x0
0171fe  C747360000         mov word [bx+0x36],0x0
017203  BBE736             mov bx,0x36e7
017206  B83800             mov ax,0x38
017209  B90700             mov cx,0x7
01720c  F7E1               mul cx
01720e  03D8               add bx,ax
017210  C60707             mov byte [bx],0x7
017213  C6471612           mov byte [bx+0x16],0x12
017217  C6471701           mov byte [bx+0x17],0x1
01721b  C747188002         mov word [bx+0x18],0x280
017220  C7471AE001         mov word [bx+0x1a],0x1e0
017225  C6471C04           mov byte [bx+0x1c],0x4
017229  C6471D01           mov byte [bx+0x1d],0x1
01722d  C7471E00A0         mov word [bx+0x1e],0xa000
017232  C747200000         mov word [bx+0x20],0x0
017237  C747220400         mov word [bx+0x22],0x4
01723c  C747240000         mov word [bx+0x24],0x0
017241  C747260000         mov word [bx+0x26],0x0
017246  C747280000         mov word [bx+0x28],0x0
01724b  C7472A0000         mov word [bx+0x2a],0x0
017250  C7472C0000         mov word [bx+0x2c],0x0
017255  C7472E0000         mov word [bx+0x2e],0x0
01725a  C747300000         mov word [bx+0x30],0x0
01725f  C747320000         mov word [bx+0x32],0x0
017264  C747340000         mov word [bx+0x34],0x0
017269  C747360000         mov word [bx+0x36],0x0
01726e  BBE736             mov bx,0x36e7
017271  B83800             mov ax,0x38
017274  B90800             mov cx,0x8
017277  F7E1               mul cx
017279  03D8               add bx,ax
01727b  C60708             mov byte [bx],0x8
01727e  C6471613           mov byte [bx+0x16],0x13
017282  C6471708           mov byte [bx+0x17],0x8
017286  C747184001         mov word [bx+0x18],0x140
01728b  C7471AC800         mov word [bx+0x1a],0xc8
017290  C6471C01           mov byte [bx+0x1c],0x1
017294  C6471D01           mov byte [bx+0x1d],0x1
017298  C7471E00A0         mov word [bx+0x1e],0xa000
01729d  C747200000         mov word [bx+0x20],0x0
0172a2  C747220500         mov word [bx+0x22],0x5
0172a7  C747240000         mov word [bx+0x24],0x0
0172ac  C747260000         mov word [bx+0x26],0x0
0172b1  C747280000         mov word [bx+0x28],0x0
0172b6  C7472A0000         mov word [bx+0x2a],0x0
0172bb  C7472C0000         mov word [bx+0x2c],0x0
0172c0  C7472E0000         mov word [bx+0x2e],0x0
0172c5  C747300000         mov word [bx+0x30],0x0
0172ca  C747320000         mov word [bx+0x32],0x0
0172cf  C747340000         mov word [bx+0x34],0x0
0172d4  C747360000         mov word [bx+0x36],0x0
0172d9  BBE736             mov bx,0x36e7
0172dc  B83800             mov ax,0x38
0172df  B90900             mov cx,0x9
0172e2  F7E1               mul cx
0172e4  03D8               add bx,ax
0172e6  C60709             mov byte [bx],0x9
0172e9  C6471600           mov byte [bx+0x16],0x0
0172ed  C6471701           mov byte [bx+0x17],0x1
0172f1  C74718D002         mov word [bx+0x18],0x2d0
0172f6  C7471A5C01         mov word [bx+0x1a],0x15c
0172fb  C6471C01           mov byte [bx+0x1c],0x1
0172ff  C6471D02           mov byte [bx+0x1d],0x2
017303  C7471E00B0         mov word [bx+0x1e],0xb000
017308  C747200080         mov word [bx+0x20],0x8000
01730d  C747220000         mov word [bx+0x22],0x0
017312  C747240000         mov word [bx+0x24],0x0
017317  C747260000         mov word [bx+0x26],0x0
01731c  C747280000         mov word [bx+0x28],0x0
017321  C7472A0000         mov word [bx+0x2a],0x0
017326  C7472C0000         mov word [bx+0x2c],0x0
01732b  C7472E0000         mov word [bx+0x2e],0x0
017330  C747300000         mov word [bx+0x30],0x0
017335  C747320000         mov word [bx+0x32],0x0
01733a  C747340000         mov word [bx+0x34],0x0
01733f  C747360000         mov word [bx+0x36],0x0
017344  BBE736             mov bx,0x36e7
017347  B83800             mov ax,0x38
01734a  B90A00             mov cx,0xa
01734d  F7E1               mul cx
01734f  03D8               add bx,ax
017351  C6070A             mov byte [bx],0xa
017354  C6471629           mov byte [bx+0x16],0x29
017358  C6471701           mov byte [bx+0x17],0x1
01735c  C747182003         mov word [bx+0x18],0x320
017361  C7471A5802         mov word [bx+0x1a],0x258
017366  C6471C04           mov byte [bx+0x1c],0x4
01736a  C6471D01           mov byte [bx+0x1d],0x1
01736e  C7471E00A0         mov word [bx+0x1e],0xa000
017373  C747200000         mov word [bx+0x20],0x0
017378  C747220400         mov word [bx+0x22],0x4
01737d  C747240000         mov word [bx+0x24],0x0
017382  C747260000         mov word [bx+0x26],0x0
017387  C747280000         mov word [bx+0x28],0x0
01738c  C7472A0000         mov word [bx+0x2a],0x0
017391  C7472C0000         mov word [bx+0x2c],0x0
017396  C7472E0000         mov word [bx+0x2e],0x0
01739b  C747300000         mov word [bx+0x30],0x0
0173a0  C747320000         mov word [bx+0x32],0x0
0173a5  C747340000         mov word [bx+0x34],0x0
0173aa  C747360000         mov word [bx+0x36],0x0
0173af  BBE736             mov bx,0x36e7
0173b2  B83800             mov ax,0x38
0173b5  B90B00             mov cx,0xb
0173b8  F7E1               mul cx
0173ba  03D8               add bx,ax
0173bc  C6070B             mov byte [bx],0xb
0173bf  C647162D           mov byte [bx+0x16],0x2d
0173c3  C6471708           mov byte [bx+0x17],0x8
0173c7  C747188002         mov word [bx+0x18],0x280
0173cc  C7471A5E01         mov word [bx+0x1a],0x15e
0173d1  C6471C01           mov byte [bx+0x1c],0x1
0173d5  C6471D01           mov byte [bx+0x1d],0x1
0173d9  C7471E00A0         mov word [bx+0x1e],0xa000
0173de  C747200000         mov word [bx+0x20],0x0
0173e3  C747220500         mov word [bx+0x22],0x5
0173e8  C747240000         mov word [bx+0x24],0x0
0173ed  C747260000         mov word [bx+0x26],0x0
0173f2  C747280000         mov word [bx+0x28],0x0
0173f7  C7472A0000         mov word [bx+0x2a],0x0
0173fc  C7472C0000         mov word [bx+0x2c],0x0
017401  C7472E0000         mov word [bx+0x2e],0x0
017406  C747300000         mov word [bx+0x30],0x0
01740b  C747320000         mov word [bx+0x32],0x0
017410  C747340000         mov word [bx+0x34],0x0
017415  C747360000         mov word [bx+0x36],0x0
01741a  BBE736             mov bx,0x36e7
01741d  B83800             mov ax,0x38
017420  B90C00             mov cx,0xc
017423  F7E1               mul cx
017425  03D8               add bx,ax
017427  C6070C             mov byte [bx],0xc
01742a  C647162E           mov byte [bx+0x16],0x2e
01742e  C6471708           mov byte [bx+0x17],0x8
017432  C747188002         mov word [bx+0x18],0x280
017437  C7471AE001         mov word [bx+0x1a],0x1e0
01743c  C6471C01           mov byte [bx+0x1c],0x1
017440  C6471D01           mov byte [bx+0x1d],0x1
017444  C7471E00A0         mov word [bx+0x1e],0xa000
017449  C747200000         mov word [bx+0x20],0x0
01744e  C747220500         mov word [bx+0x22],0x5
017453  C747240000         mov word [bx+0x24],0x0
017458  C747260000         mov word [bx+0x26],0x0
01745d  C747280000         mov word [bx+0x28],0x0
017462  C7472A0000         mov word [bx+0x2a],0x0
017467  C7472C0000         mov word [bx+0x2c],0x0
01746c  C7472E0000         mov word [bx+0x2e],0x0
017471  C747300000         mov word [bx+0x30],0x0
017476  C747320000         mov word [bx+0x32],0x0
01747b  C747340000         mov word [bx+0x34],0x0
017480  C747360000         mov word [bx+0x36],0x0
017485  BBE736             mov bx,0x36e7
017488  B83800             mov ax,0x38
01748b  B90D00             mov cx,0xd
01748e  F7E1               mul cx
017490  03D8               add bx,ax
017492  C6070D             mov byte [bx],0xd
017495  C6471630           mov byte [bx+0x16],0x30
017499  C6471708           mov byte [bx+0x17],0x8
01749d  C747182003         mov word [bx+0x18],0x320
0174a2  C7471A5802         mov word [bx+0x1a],0x258
0174a7  C6471C01           mov byte [bx+0x1c],0x1
0174ab  C6471D01           mov byte [bx+0x1d],0x1
0174af  C7471E00A0         mov word [bx+0x1e],0xa000
0174b4  C747200000         mov word [bx+0x20],0x0
0174b9  C747220500         mov word [bx+0x22],0x5
0174be  C747240000         mov word [bx+0x24],0x0
0174c3  C747260000         mov word [bx+0x26],0x0
0174c8  C747280000         mov word [bx+0x28],0x0
0174cd  C7472A0000         mov word [bx+0x2a],0x0
0174d2  C7472C0000         mov word [bx+0x2c],0x0
0174d7  C7472E0000         mov word [bx+0x2e],0x0
0174dc  C747300000         mov word [bx+0x30],0x0
0174e1  C747320000         mov word [bx+0x32],0x0
0174e6  C747340000         mov word [bx+0x34],0x0
0174eb  C747360000         mov word [bx+0x36],0x0
0174f0  BBE736             mov bx,0x36e7
0174f3  B83800             mov ax,0x38
0174f6  B90E00             mov cx,0xe
0174f9  F7E1               mul cx
0174fb  03D8               add bx,ax
0174fd  C6070E             mov byte [bx],0xe
017500  C6471658           mov byte [bx+0x16],0x58
017504  C6471701           mov byte [bx+0x17],0x1
017508  C747182003         mov word [bx+0x18],0x320
01750d  C7471A5802         mov word [bx+0x1a],0x258
017512  C6471C04           mov byte [bx+0x1c],0x4
017516  C6471D01           mov byte [bx+0x1d],0x1
01751a  C7471E00A0         mov word [bx+0x1e],0xa000
01751f  C747200000         mov word [bx+0x20],0x0
017524  C747220400         mov word [bx+0x22],0x4
017529  C747240000         mov word [bx+0x24],0x0
01752e  C747260000         mov word [bx+0x26],0x0
017533  C747280000         mov word [bx+0x28],0x0
017538  C7472A0000         mov word [bx+0x2a],0x0
01753d  C7472C0000         mov word [bx+0x2c],0x0
017542  C7472E0000         mov word [bx+0x2e],0x0
017547  C747300000         mov word [bx+0x30],0x0
01754c  C747320000         mov word [bx+0x32],0x0
017551  C747340000         mov word [bx+0x34],0x0
017556  C747360000         mov word [bx+0x36],0x0
01755b  BBE736             mov bx,0x36e7
01755e  B83800             mov ax,0x38
017561  B90F00             mov cx,0xf
017564  F7E1               mul cx
017566  03D8               add bx,ax
017568  C6070F             mov byte [bx],0xf
01756b  C6471659           mov byte [bx+0x16],0x59
01756f  C6471701           mov byte [bx+0x17],0x1
017573  C747182003         mov word [bx+0x18],0x320
017578  C7471A5802         mov word [bx+0x1a],0x258
01757d  C6471C01           mov byte [bx+0x1c],0x1
017581  C6471D01           mov byte [bx+0x1d],0x1
017585  C7471E00A0         mov word [bx+0x1e],0xa000
01758a  C747200000         mov word [bx+0x20],0x0
01758f  C747220000         mov word [bx+0x22],0x0
017594  C747240000         mov word [bx+0x24],0x0
017599  C747260000         mov word [bx+0x26],0x0
01759e  C747280000         mov word [bx+0x28],0x0
0175a3  C7472A0000         mov word [bx+0x2a],0x0
0175a8  C7472C0000         mov word [bx+0x2c],0x0
0175ad  C7472E0000         mov word [bx+0x2e],0x0
0175b2  C747300000         mov word [bx+0x30],0x0
0175b7  C747320000         mov word [bx+0x32],0x0
0175bc  C747340000         mov word [bx+0x34],0x0
0175c1  C747360000         mov word [bx+0x36],0x0
0175c6  BBE736             mov bx,0x36e7
0175c9  B83800             mov ax,0x38
0175cc  B91000             mov cx,0x10
0175cf  F7E1               mul cx
0175d1  03D8               add bx,ax
0175d3  C60710             mov byte [bx],0x10
0175d6  C647165E           mov byte [bx+0x16],0x5e
0175da  C6471708           mov byte [bx+0x17],0x8
0175de  C747188002         mov word [bx+0x18],0x280
0175e3  C7471A9001         mov word [bx+0x1a],0x190
0175e8  C6471C01           mov byte [bx+0x1c],0x1
0175ec  C6471D01           mov byte [bx+0x1d],0x1
0175f0  C7471E00A0         mov word [bx+0x1e],0xa000
0175f5  C747200000         mov word [bx+0x20],0x0
0175fa  C747220500         mov word [bx+0x22],0x5
0175ff  C747240000         mov word [bx+0x24],0x0
017604  C747260000         mov word [bx+0x26],0x0
017609  C747280000         mov word [bx+0x28],0x0
01760e  C7472A0000         mov word [bx+0x2a],0x0
017613  C7472C0000         mov word [bx+0x2c],0x0
017618  C7472E0000         mov word [bx+0x2e],0x0
01761d  C747300000         mov word [bx+0x30],0x0
017622  C747320000         mov word [bx+0x32],0x0
017627  C747340000         mov word [bx+0x34],0x0
01762c  C747360000         mov word [bx+0x36],0x0
017631  BBE736             mov bx,0x36e7
017634  B83800             mov ax,0x38
017637  B91100             mov cx,0x11
01763a  F7E1               mul cx
01763c  03D8               add bx,ax
01763e  C60711             mov byte [bx],0x11
017641  C647165F           mov byte [bx+0x16],0x5f
017645  C6471708           mov byte [bx+0x17],0x8
017649  C747188002         mov word [bx+0x18],0x280
01764e  C7471AE001         mov word [bx+0x1a],0x1e0
017653  C6471C01           mov byte [bx+0x1c],0x1
017657  C6471D01           mov byte [bx+0x1d],0x1
01765b  C7471E00A0         mov word [bx+0x1e],0xa000
017660  C747200000         mov word [bx+0x20],0x0
017665  C747220500         mov word [bx+0x22],0x5
01766a  C747240000         mov word [bx+0x24],0x0
01766f  C747260000         mov word [bx+0x26],0x0
017674  C747280000         mov word [bx+0x28],0x0
017679  C7472A0000         mov word [bx+0x2a],0x0
01767e  C7472C0000         mov word [bx+0x2c],0x0
017683  C7472E0000         mov word [bx+0x2e],0x0
017688  C747300000         mov word [bx+0x30],0x0
01768d  C747320000         mov word [bx+0x32],0x0
017692  C747340000         mov word [bx+0x34],0x0
017697  C747360000         mov word [bx+0x36],0x0
01769c  BBE736             mov bx,0x36e7
01769f  B83800             mov ax,0x38
0176a2  B91200             mov cx,0x12
0176a5  F7E1               mul cx
0176a7  03D8               add bx,ax
0176a9  C60712             mov byte [bx],0x12
0176ac  C6471616           mov byte [bx+0x16],0x16
0176b0  C6471701           mov byte [bx+0x17],0x1
0176b4  C747182003         mov word [bx+0x18],0x320
0176b9  C7471A5802         mov word [bx+0x1a],0x258
0176be  C6471C04           mov byte [bx+0x1c],0x4
0176c2  C6471D01           mov byte [bx+0x1d],0x1
0176c6  C7471E00A0         mov word [bx+0x1e],0xa000
0176cb  C747200000         mov word [bx+0x20],0x0
0176d0  C747220400         mov word [bx+0x22],0x4
0176d5  C747240000         mov word [bx+0x24],0x0
0176da  C747260000         mov word [bx+0x26],0x0
0176df  C747280000         mov word [bx+0x28],0x0
0176e4  C7472A0000         mov word [bx+0x2a],0x0
0176e9  C7472C0000         mov word [bx+0x2c],0x0
0176ee  C7472E0000         mov word [bx+0x2e],0x0
0176f3  C747300000         mov word [bx+0x30],0x0
0176f8  C747320000         mov word [bx+0x32],0x0
0176fd  C747340000         mov word [bx+0x34],0x0
017702  C747360000         mov word [bx+0x36],0x0
017707  BBE736             mov bx,0x36e7
01770a  B83800             mov ax,0x38
01770d  B91300             mov cx,0x13
017710  F7E1               mul cx
017712  03D8               add bx,ax
017714  C60713             mov byte [bx],0x13
017717  C647161A           mov byte [bx+0x16],0x1a
01771b  C6471708           mov byte [bx+0x17],0x8
01771f  C747188002         mov word [bx+0x18],0x280
017724  C7471A9001         mov word [bx+0x1a],0x190
017729  C6471C01           mov byte [bx+0x1c],0x1
01772d  C6471D01           mov byte [bx+0x1d],0x1
017731  C7471E00A0         mov word [bx+0x1e],0xa000
017736  C747200000         mov word [bx+0x20],0x0
01773b  C747220500         mov word [bx+0x22],0x5
017740  C747240000         mov word [bx+0x24],0x0
017745  C747260000         mov word [bx+0x26],0x0
01774a  C747280000         mov word [bx+0x28],0x0
01774f  C7472A0000         mov word [bx+0x2a],0x0
017754  C7472C0000         mov word [bx+0x2c],0x0
017759  C7472E0000         mov word [bx+0x2e],0x0
01775e  C747300000         mov word [bx+0x30],0x0
017763  C747320000         mov word [bx+0x32],0x0
017768  C747340000         mov word [bx+0x34],0x0
01776d  C747360000         mov word [bx+0x36],0x0
017772  BBE736             mov bx,0x36e7
017775  B83800             mov ax,0x38
017778  B91400             mov cx,0x14
01777b  F7E1               mul cx
01777d  03D8               add bx,ax
01777f  C60714             mov byte [bx],0x14
017782  C647161B           mov byte [bx+0x16],0x1b
017786  C6471708           mov byte [bx+0x17],0x8
01778a  C747188002         mov word [bx+0x18],0x280
01778f  C7471AE001         mov word [bx+0x1a],0x1e0
017794  C6471C01           mov byte [bx+0x1c],0x1
017798  C6471D01           mov byte [bx+0x1d],0x1
01779c  C7471E00A0         mov word [bx+0x1e],0xa000
0177a1  C747200000         mov word [bx+0x20],0x0
0177a6  C747220500         mov word [bx+0x22],0x5
0177ab  C747240000         mov word [bx+0x24],0x0
0177b0  C747260000         mov word [bx+0x26],0x0
0177b5  C747280000         mov word [bx+0x28],0x0
0177ba  C7472A0000         mov word [bx+0x2a],0x0
0177bf  C7472C0000         mov word [bx+0x2c],0x0
0177c4  C7472E0000         mov word [bx+0x2e],0x0
0177c9  C747300000         mov word [bx+0x30],0x0
0177ce  C747320000         mov word [bx+0x32],0x0
0177d3  C747340000         mov word [bx+0x34],0x0
0177d8  C747360000         mov word [bx+0x36],0x0
0177dd  BBE736             mov bx,0x36e7
0177e0  B83800             mov ax,0x38
0177e3  B91500             mov cx,0x15
0177e6  F7E1               mul cx
0177e8  03D8               add bx,ax
0177ea  C60715             mov byte [bx],0x15
0177ed  C647161D           mov byte [bx+0x16],0x1d
0177f1  C6471708           mov byte [bx+0x17],0x8
0177f5  C747182003         mov word [bx+0x18],0x320
0177fa  C7471A5802         mov word [bx+0x1a],0x258
0177ff  C6471C01           mov byte [bx+0x1c],0x1
017803  C6471D01           mov byte [bx+0x1d],0x1
017807  C7471E00A0         mov word [bx+0x1e],0xa000
01780c  C747200000         mov word [bx+0x20],0x0
017811  C747220500         mov word [bx+0x22],0x5
017816  C747240000         mov word [bx+0x24],0x0
01781b  C747260000         mov word [bx+0x26],0x0
017820  C747280000         mov word [bx+0x28],0x0
017825  C7472A0000         mov word [bx+0x2a],0x0
01782a  C7472C0000         mov word [bx+0x2c],0x0
01782f  C7472E0000         mov word [bx+0x2e],0x0
017834  C747300000         mov word [bx+0x30],0x0
017839  C747320000         mov word [bx+0x32],0x0
01783e  C747340000         mov word [bx+0x34],0x0
017843  C747360000         mov word [bx+0x36],0x0
017848  BEB73B             mov si,0x3bb7
01784b  C60435             mov byte [si],0x35
01784e  46                 inc si
01784f  C6042D             mov byte [si],0x2d
017852  46                 inc si
017853  C6042E             mov byte [si],0x2e
017856  46                 inc si
017857  C60407             mov byte [si],0x7
01785a  46                 inc si
01785b  C6045B             mov byte [si],0x5b
01785e  46                 inc si
01785f  C60402             mov byte [si],0x2
017862  46                 inc si
017863  C60457             mov byte [si],0x57
017866  46                 inc si
017867  C60457             mov byte [si],0x57
01786a  46                 inc si
01786b  C60402             mov byte [si],0x2
01786e  46                 inc si
01786f  C60403             mov byte [si],0x3
017872  46                 inc si
017873  C60400             mov byte [si],0x0
017876  46                 inc si
017877  C60400             mov byte [si],0x0
01787a  46                 inc si
01787b  BEC33B             mov si,0x3bc3
01787e  C60461             mov byte [si],0x61
017881  46                 inc si
017882  C60450             mov byte [si],0x50
017885  46                 inc si
017886  C60452             mov byte [si],0x52
017889  46                 inc si
01788a  C6040F             mov byte [si],0xf
01788d  46                 inc si
01788e  C60419             mov byte [si],0x19
017891  46                 inc si
017892  C60406             mov byte [si],0x6
017895  46                 inc si
017896  C60419             mov byte [si],0x19
017899  46                 inc si
01789a  C60419             mov byte [si],0x19
01789d  46                 inc si
01789e  C60402             mov byte [si],0x2
0178a1  46                 inc si
0178a2  C6040D             mov byte [si],0xd
0178a5  46                 inc si
0178a6  C6040B             mov byte [si],0xb
0178a9  46                 inc si
0178aa  C6040C             mov byte [si],0xc
0178ad  46                 inc si
0178ae  C706D036FFFF       mov word [0x36d0],0xffff
0178b4  C706D236FFFF       mov word [0x36d2],0xffff
0178ba  C706CE360008       mov word [0x36ce],0x800
0178c0  C706D436FFFF       mov word [0x36d4],0xffff
0178c6  8B46FE             mov ax,[bp-0x2]
0178c9  5F                 pop di
0178ca  5E                 pop si
0178cb  07                 pop es
0178cc  1F                 pop ds
0178cd  8BE5               mov sp,bp
0178cf  5D                 pop bp
0178d0  CB                 retf
0178d1  50                 push ax
0178d2  3C02               cmp al,0x2
0178d4  740D               jz 0x178e3
0178d6  BEC33B             mov si,0x3bc3
0178d9  BB2007             mov bx,0x720
0178dc  53                 push bx
0178dd  BBD007             mov bx,0x7d0
0178e0  53                 push bx
0178e1  EB0B               jmp short 0x78ee
0178e3  BEB73B             mov si,0x3bb7
0178e6  BB0000             mov bx,0x0
0178e9  53                 push bx
0178ea  BB0040             mov bx,0x4000
0178ed  53                 push bx
0178ee  8AE0               mov ah,al
0178f0  8AC4               mov al,ah
0178f2  BAB803             mov dx,0x3b8
0178f5  EE                 out dx,al
0178f6  B90C00             mov cx,0xc
0178f9  32E4               xor ah,ah
0178fb  FC                 cld
0178fc  8AC4               mov al,ah
0178fe  BAB403             mov dx,0x3b4
017901  EE                 out dx,al
017902  AC                 lodsb
017903  8AD8               mov bl,al
017905  8AC3               mov al,bl
017907  BAB503             mov dx,0x3b5
01790a  EE                 out dx,al
01790b  FEC4               inc ah
01790d  E2ED               loop 0x78fc
01790f  59                 pop cx
017910  B800B0             mov ax,0xb000
017913  8EC0               mov es,ax
017915  33FF               xor di,di
017917  58                 pop ax
017918  F3AB               rep stosw
01791a  5B                 pop bx
01791b  80C308             add bl,0x8
01791e  8AC3               mov al,bl
017920  BAB803             mov dx,0x3b8
017923  EE                 out dx,al
017924  CB                 retf
017925  55                 push bp
017926  8BEC               mov bp,sp
017928  83EC02             sub sp,byte +0x2
01792b  1E                 push ds
01792c  06                 push es
01792d  56                 push si
01792e  57                 push di
01792f  B83427             mov ax,0x2734
017932  8ED8               mov ds,ax
017934  8B4606             mov ax,[bp+0x6]
017937  3D0300             cmp ax,0x3
01793a  7408               jz 0x17944
01793c  3D0100             cmp ax,0x1
01793f  7403               jz 0x17944
017941  B80100             mov ax,0x1
017944  BABF03             mov dx,0x3bf
017947  EE                 out dx,al
017948  C746FE0000         mov word [bp-0x2],0x0
01794d  8B46FE             mov ax,[bp-0x2]
017950  5F                 pop di
017951  5E                 pop si
017952  07                 pop es
017953  1F                 pop ds
017954  8BE5               mov sp,bp
017956  5D                 pop bp
017957  CA0200             retf 0x2
01795a  55                 push bp
01795b  8BEC               mov bp,sp
01795d  83EC02             sub sp,byte +0x2
017960  1E                 push ds
017961  06                 push es
017962  56                 push si
017963  57                 push di
017964  B83427             mov ax,0x2734
017967  8ED8               mov ds,ax
017969  8B4606             mov ax,[bp+0x6]
01796c  3D0100             cmp ax,0x1
01796f  7408               jz 0x17979
017971  3D0000             cmp ax,0x0
017974  7403               jz 0x17979
017976  B80100             mov ax,0x1
017979  A32C2E             mov [0x2e2c],ax
01797c  C7                 db 0xc7
01797d  46                 inc si
01797e  FE00               inc byte [bx+si]
