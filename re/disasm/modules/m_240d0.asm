0240d0  CD3C               int 0x3c
0240d2  D91F               fstp dword [bx]
0240d4  CD3D               int 0x3d
0240d6  8BE5               mov sp,bp
0240d8  5D                 pop bp
0240d9  CB                 retf
0240da  CB                 retf
0240db  55                 push bp
0240dc  8BEC               mov bp,sp
0240de  CD39               int 0x39
0240e0  46                 inc si
0240e1  06                 push es
0240e2  8B460C             mov ax,[bp+0xc]
0240e5  D1E0               shl ax,1
0240e7  7405               jz 0x240ee
0240e9  7205               jc 0x240f0
0240eb  CD35               int 0x35
0240ed  FA                 cli
0240ee  EB2C               jmp short 0x411c
0240f0  CD39               int 0x39
0240f2  D8FF               fdivr st7
0240f4  36184CFF           sbb [ss:si-0x1],cl
0240f8  3616               ss push ss
0240fa  4C                 dec sp
0240fb  FF36144C           push word [0x4c14]
0240ff  FF36124C           push word [0x4c12]
024103  33C0               xor ax,ax
024105  50                 push ax
024106  50                 push ax
024107  16                 push ss
024108  8D4606             lea ax,[bp+0x6]
02410b  50                 push ax
02410c  1E                 push ds
02410d  B81A4C             mov ax,0x4c1a
