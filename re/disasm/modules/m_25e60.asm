025e60  844F8B             test [bx-0x75],cl
025e63  C6                 db 0xc6
025e64  EB00               jmp short 0x5e66
025e66  5F                 pop di
025e67  5E                 pop si
025e68  5D                 pop bp
025e69  CB                 retf
025e6a  55                 push bp
025e6b  8BEC               mov bp,sp
025e6d  83EC04             sub sp,byte +0x4
025e70  B80142             mov ax,0x4201
025e73  8B5E06             mov bx,[bp+0x6]
025e76  33C9               xor cx,cx
025e78  33D2               xor dx,dx
025e7a  CD21               int 0x21
025e7c  7224               jc 0x25ea2
025e7e  52                 push dx
025e7f  50                 push ax
025e80  B80242             mov ax,0x4202
025e83  33C9               xor cx,cx
025e85  33D2               xor dx,dx
025e87  CD21               int 0x21
025e89  8946FC             mov [bp-0x4],ax
025e8c  8956FE             mov [bp-0x2],dx
025e8f  5A                 pop dx
025e90  59                 pop cx
025e91  720F               jc 0x25ea2
025e93  B80042             mov ax,0x4200
025e96  CD21               int 0x21
025e98  7208               jc 0x25ea2
025e9a  8B56FE             mov dx,[bp-0x2]
025e9d  8B46FC             mov ax,[bp-0x4]
