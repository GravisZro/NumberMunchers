023a90  0022               add [bp+si],ah
023a92  00EB               add bl,ch
023a94  04CD               add al,0xcd
023a96  37                 aaa
023a97  6E                 outsb
023a98  0E                 push cs
023a99  8BE5               mov sp,bp
023a9b  5D                 pop bp
023a9c  CA1400             retf 0x14
023a9f  55                 push bp
023aa0  8BEC               mov bp,sp
023aa2  C45E06             les bx,[bp+0x6]
023aa5  26833F04           cmp word [es:bx],byte +0x4
023aa9  750E               jnz 0x23ab9
023aab  CD39               int 0x39
023aad  06                 push es
023aae  704B               jo 0x23afb
023ab0  CD3C               int 0x3c
023ab2  DD5F16             fstp qword [bx+0x16]
023ab5  CD3D               int 0x3d
023ab7  EB09               jmp short 0x3ac2
023ab9  C45E06             les bx,[bp+0x6]
023abc  26833F05           cmp word [es:bx],byte +0x5
