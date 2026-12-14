0269f0  760E               jna 0x26a00
0269f2  9A2F004725         call 0x2547:0x2f
0269f7  EB00               jmp short 0x69f9
0269f9  5D                 pop bp
0269fa  CB                 retf
0269fb  55                 push bp
0269fc  8BEC               mov bp,sp
0269fe  83EC08             sub sp,byte +0x8
026a01  16                 push ss
026a02  8D46FC             lea ax,[bp-0x4]
026a05  50                 push ax
026a06  16                 push ss
026a07  8D46F8             lea ax,[bp-0x8]
026a0a  50                 push ax
026a0b  C45E06             les bx,[bp+0x6]
026a0e  26FF7702           push word [es:bx+0x2]
026a12  26FF37             push word [es:bx]
026a15  9A3301C026         call 0x26c0:0x133
026a1a  83C40C             add sp,byte +0xc
026a1d  16                 push ss
026a1e  8D46F8             lea ax,[bp-0x8]
026a21  50                 push ax
026a22  9A0E008E26         call 0x268e:0xe
026a27  59                 pop cx
026a28  59                 pop cx
026a29  16                 push ss
026a2a  8D46FC             lea ax,[bp-0x4]
026a2d  50                 push ax
026a2e  9A23008E26         call 0x268e:0x23
026a33  59                 pop cx
026a34  59                 pop cx
026a35  33C0               xor ax,ax
026a37  EB00               jmp short 0x6a39
026a39  8BE5               mov sp,bp
026a3b  5D                 pop bp
026a3c  CB                 retf
026a3d  55                 push bp
026a3e  8BEC               mov bp,sp
026a40  83EC0C             sub sp,byte +0xc
026a43  16                 push ss
026a44  8D46F4             lea ax,[bp-0xc]
026a47  50                 push ax
026a48  9A07002426         call 0x2624:0x7
026a4d  59                 pop cx
026a4e  59                 pop cx
026a4f  16                 push ss
026a50  8D46F8             lea ax,[bp-0x8]
026a53  50                 push ax
026a54  9A1D002426         call 0x2624:0x1d
026a59  59                 pop cx
026a5a  59                 pop cx
026a5b  16                 push ss
026a5c  8D46F8             lea ax,[bp-0x8]
026a5f  50                 push ax
026a60  16                 push ss
026a61  8D46F4             lea ax,[bp-0xc]
026a64  50                 push ax
026a65  9A0000C026         call 0x26c0:0x0
026a6a  83C408             add sp,byte +0x8
026a6d  8956FE             mov [bp-0x2],dx
026a70  8946FC             mov [bp-0x4],ax
026a73  8B4606             mov ax,[bp+0x6]
026a76  0B4608             or ax,[bp+0x8]
026a79  7410               jz 0x26a8b
026a7b  8B56FE             mov dx,[bp-0x2]
026a7e  8B46FC             mov ax,[bp-0x4]
026a81  C45E06             les bx,[bp+0x6]
026a84  26895702           mov [es:bx+0x2],dx
026a88  268907             mov [es:bx],ax
026a8b  8B56FE             mov dx,[bp-0x2]
026a8e  8B                 db 0x8b
026a8f  46                 inc si
