020d50  5F                 pop di
020d51  5E                 pop si
020d52  07                 pop es
020d53  1F                 pop ds
020d54  8BE5               mov sp,bp
020d56  5D                 pop bp
020d57  CA0A00             retf 0xa
020d5a  55                 push bp
020d5b  8BEC               mov bp,sp
020d5d  83EC02             sub sp,byte +0x2
020d60  1E                 push ds
020d61  06                 push es
020d62  56                 push si
020d63  57                 push di
020d64  B83427             mov ax,0x2734
020d67  8ED8               mov ds,ax
020d69  51                 push cx
020d6a  8B4E06             mov cx,[bp+0x6]
020d6d  83F900             cmp cx,byte +0x0
020d70  7406               jz 0x20d78
020d72  33C0               xor ax,ax
020d74  33C0               xor ax,ax
020d76  E2FA               loop 0xd72
020d78  59                 pop cx
020d79  C746FE0000         mov word [bp-0x2],0x0
020d7e  8B46FE             mov ax,[bp-0x2]
020d81  5F                 pop di
020d82  5E                 pop si
020d83  07                 pop es
020d84  1F                 pop ds
020d85  8BE5               mov sp,bp
020d87  5D                 pop bp
020d88  CA0200             retf 0x2
020d8b  55                 push bp
020d8c  8BEC               mov bp,sp
020d8e  83EC06             sub sp,byte +0x6
020d91  1E                 push ds
020d92  06                 push es
020d93  56                 push si
020d94  57                 push di
020d95  B83427             mov ax,0x2734
020d98  8ED8               mov ds,ax
020d9a  B80000             mov ax,0x0
020d9d  8EC0               mov es,ax
020d9f  BF6C04             mov di,0x46c
020da2  268B1D             mov bx,[es:di]
020da5  268B5502           mov dx,[es:di+0x2]
020da9  83C312             add bx,byte +0x12
020dac  83D200             adc dx,byte +0x0
020daf  33C9               xor cx,cx
020db1  BEF401             mov si,0x1f4
020db4  56                 push si
020db5  9A0A00D520         call 0x20d5:0xa
020dba  41                 inc cx
020dbb  263B5502           cmp dx,[es:di+0x2]
020dbf  77F3               ja 0x20db4
020dc1  263B1D             cmp bx,[es:di]
020dc4  77EE               ja 0x20db4
020dc6  8BC6               mov ax,si
020dc8  F7E1               mul cx
020dca  B96400             mov cx,0x64
020dcd  F7F1               div cx
020dcf  A33049             mov [0x4930],ax
020dd2  C746FE0000         mov word [bp-0x2],0x0
020dd7  8B46FE             mov ax,[bp-0x2]
020dda  5F                 pop di
020ddb  5E                 pop si
020ddc  07                 pop es
020ddd  1F                 pop ds
020dde  8BE5               mov sp,bp
020de0  5D                 pop bp
020de1  CB                 retf
020de2  55                 push bp
020de3  8BEC               mov bp,sp
020de5  83EC02             sub sp,byte +0x2
020de8  1E                 push ds
020de9  06                 push es
020dea  56                 push si
020deb  57                 push di
020dec  B83427             mov ax,0x2734
020def  8ED8               mov ds,ax
020df1  51                 push cx
020df2  8B4E06             mov cx,[bp+0x6]
020df5  83F900             cmp cx,byte +0x0
020df8  740C               jz 0x20e06
020dfa  8B363049           mov si,[0x4930]
020dfe  56                 push si
020dff  9A0A00D520         call 0x20d5:0xa
020e04  E2F8               loop 0xdfe
020e06  833E324900         cmp word [0x4932],byte +0x0
020e0b  741A               jz 0x20e27
020e0d  55                 push bp
020e0e  B401               mov ah,0x1
020e10  CD16               int 0x16
020e12  5D                 pop bp
020e13  7412               jz 0x20e27
020e15  55                 push bp
020e16  B400               mov ah,0x0
020e18  CD16               int 0x16
020e1a  5D                 pop bp
020e1b  3C1B               cmp al,0x1b
020e1d  7508               jnz 0x20e27
020e1f  F9                 stc
020e20  C746FEECFF         mov word [bp-0x2],0xffec
020e25  EB06               jmp short 0xe2d
020e27  F8                 clc
020e28  C746FE0000         mov word [bp-0x2],0x0
020e2d  59                 pop cx
020e2e  8B46FE             mov ax,[bp-0x2]
020e31  5F                 pop di
020e32  5E                 pop si
020e33  07                 pop es
020e34  1F                 pop ds
020e35  8BE5               mov sp,bp
020e37  5D                 pop bp
020e38  CA0200             retf 0x2
020e3b  55                 push bp
020e3c  8BEC               mov bp,sp
020e3e  83EC02             sub sp,byte +0x2
020e41  1E                 push ds
020e42  06                 push es
020e43  56                 push si
020e44  57                 push di
020e45  B83427             mov ax,0x2734
020e48  8ED8               mov ds,ax
020e4a  8B4606             mov ax,[bp+0x6]
020e4d  3D0100             cmp ax,0x1
020e50  7408               jz 0x20e5a
020e52  C70632490000       mov word [0x4932],0x0
020e58  EB06               jmp short 0xe60
020e5a  C70632490100       mov word [0x4932],0x1
020e60  C746FE0000         mov word [bp-0x2],0x0
020e65  8B46FE             mov ax,[bp-0x2]
020e68  5F                 pop di
020e69  5E                 pop si
020e6a  07                 pop es
020e6b  1F                 pop ds
020e6c  8BE5               mov sp,bp
020e6e  5D                 pop bp
020e6f  CA                 db 0xca
