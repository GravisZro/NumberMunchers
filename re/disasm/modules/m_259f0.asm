0259f0  55                 push bp
0259f1  8BEC               mov bp,sp
0259f3  83EC08             sub sp,byte +0x8
0259f6  56                 push si
0259f7  8B5608             mov dx,[bp+0x8]
0259fa  8B4606             mov ax,[bp+0x6]
0259fd  8B4E0C             mov cx,[bp+0xc]
025a00  8B5E0A             mov bx,[bp+0xa]
025a03  9A08240000         call 0x0:0x2408
025a08  895608             mov [bp+0x8],dx
025a0b  894606             mov [bp+0x6],ax
025a0e  FF7608             push word [bp+0x8]
025a11  FF7606             push word [bp+0x6]
025a14  9A03024524         call 0x2445:0x203
025a19  59                 pop cx
025a1a  59                 pop cx
025a1b  8956FA             mov [bp-0x6],dx
025a1e  8946F8             mov [bp-0x8],ax
025a21  0BD0               or dx,ax
025a23  7454               jz 0x25a79
025a25  C45EF8             les bx,[bp-0x8]
025a28  8C46FE             mov [bp-0x2],es
025a2b  895EFC             mov [bp-0x4],bx
025a2e  EB41               jmp short 0x5a71
025a30  837E0800           cmp word [bp+0x8],byte +0x0
025a34  720E               jc 0x25a44
025a36  7707               ja 0x25a3f
025a38  817E0600FA         cmp word [bp+0x6],0xfa00
025a3d  7605               jna 0x25a44
025a3f  BE00FA             mov si,0xfa00
025a42  EB03               jmp short 0x5a47
025a44  8B7606             mov si,[bp+0x6]
025a47  B000               mov al,0x0
025a49  50                 push ax
025a4a  56                 push si
025a4b  FF76FE             push word [bp-0x2]
025a4e  FF76FC             push word [bp-0x4]
025a51  9A08000325         call 0x2503:0x8
025a56  83C408             add sp,byte +0x8
025a59  8BDE               mov bx,si
025a5b  33C9               xor cx,cx
025a5d  8CD2               mov dx,ss
025a5f  8D46FC             lea ax,[bp-0x4]
025a62  9A09230000         call 0x0:0x2309
025a67  8BC6               mov ax,si
025a69  33D2               xor dx,dx
025a6b  294606             sub [bp+0x6],ax
025a6e  195608             sbb [bp+0x8],dx
025a71  8B4606             mov ax,[bp+0x6]
025a74  0B4608             or ax,[bp+0x8]
025a77  75B7               jnz 0x25a30
025a79  8B56FA             mov dx,[bp-0x6]
025a7c  8B46F8             mov ax,[bp-0x8]
025a7f  EB                 db 0xeb
