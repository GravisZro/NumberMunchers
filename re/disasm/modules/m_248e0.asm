0248e0  9A04003B24         call 0x243b:0x4
0248e5  58                 pop ax
0248e6  EB00               jmp short 0x48e8
0248e8  5D                 pop bp
0248e9  CB                 retf
0248ea  55                 push bp
0248eb  8BEC               mov bp,sp
0248ed  1E                 push ds
0248ee  8B4E04             mov cx,[bp+0x4]
0248f1  B43C               mov ah,0x3c
0248f3  C55606             lds dx,[bp+0x6]
0248f6  CD21               int 0x21
0248f8  1F                 pop ds
0248f9  7202               jc 0x248fd
0248fb  EB08               jmp short 0x4905
0248fd  50                 push ax
0248fe  9A04003B24         call 0x243b:0x4
024903  EB00               jmp short 0x4905
024905  5D                 pop bp
024906  C20600             ret 0x6
024909  55                 push bp
02490a  8BEC               mov bp,sp
02490c  8B5E04             mov bx,[bp+0x4]
02490f  2BC9               sub cx,cx
024911  2BD2               sub dx,dx
024913  B440               mov ah,0x40
024915  CD21               int 0x21
024917  EB00               jmp short 0x4919
024919  5D                 pop bp
02491a  C20200             ret 0x2
02491d  55                 push bp
02491e  8BEC               mov bp,sp
024920  83EC04             sub sp,byte +0x4
024923  56                 push si
024924  57                 push di
024925  8B7E0A             mov di,[bp+0xa]
024928  F7C700C0           test di,0xc000
02492c  7508               jnz 0x24936
02492e  A1AC4F             mov ax,[0x4fac]
024931  2500C0             and ax,0xc000
024934  0BF8               or di,ax
024936  F7C70001           test di,0x100
02493a  7503               jnz 0x2493f
02493c  E99F00             jmp 0x249de
02493f  A1AE4F             mov ax,[0x4fae]
024942  21460C             and [bp+0xc],ax
024945  8B460C             mov ax,[bp+0xc]
024948  A98001             test ax,0x180
02494b  7509               jnz 0x24956
02494d  B80100             mov ax,0x1
024950  50                 push ax
024951  9A04003B24         call 0x243b:0x4
024956  33C0               xor ax,ax
024958  50                 push ax
024959  FF7608             push word [bp+0x8]
02495c  FF7606             push word [bp+0x6]
02495f  9A0D000725         call 0x2507:0xd
024964  83C406             add sp,byte +0x6
024967  8946FC             mov [bp-0x4],ax
02496a  3DFFFF             cmp ax,0xffff
02496d  7513               jnz 0x24982
02496f  F7460C8000         test word [bp+0xc],0x80
024974  7404               jz 0x2497a
024976  33C0               xor ax,ax
024978  EB03               jmp short 0x497d
02497a  B80100             mov ax,0x1
02497d  8946FC             mov [bp-0x4],ax
024980  EB16               jmp short 0x4998
024982  F7C70004           test di,0x400
024986  740E               jz 0x24996
024988  B85000             mov ax,0x50
02498b  50                 push ax
02498c  9A04003B24         call 0x243b:0x4
024991  E9F000             jmp 0x24a84
024994  EB02               jmp short 0x4998
024996  EB46               jmp short 0x49de
024998  F7C7F000           test di,0xf0
02499c  7424               jz 0x249c2
02499e  FF7608             push word [bp+0x8]
0249a1  FF7606             push word [bp+0x6]
0249a4  33C0               xor ax,ax
0249a6  50                 push ax
0249a7  E840FF             call 0x248ea
0249aa  8BF0               mov si,ax
0249ac  8BC6               mov ax,si
0249ae  0BC0               or ax,ax
0249b0  7D05               jnl 0x249b7
0249b2  8BC6               mov ax,si
0249b4  E9CD00             jmp 0x24a84
0249b7  56                 push si
0249b8  9A0500B324         call 0x24b3:0x5
0249bd  59                 pop cx
0249be  EB23               jmp short 0x49e3
0249c0  EB19               jmp short 0x49db
0249c2  FF7608             push word [bp+0x8]
0249c5  FF7606             push word [bp+0x6]
0249c8  FF76FC             push word [bp-0x4]
0249cb  E81CFF             call 0x248ea
0249ce  8BF0               mov si,ax
0249d0  8BC6               mov ax,si
0249d2  0BC0               or ax,ax
0249d4  7D05               jnl 0x249db
0249d6  8BC6               mov ax,si
0249d8  E9A900             jmp 0x24a84
0249db  E98100             jmp 0x24a5f
0249de  C746FC0000         mov word [bp-0x4],0x0
0249e3  57                 push di
0249e4  FF7608             push word [bp+0x8]
0249e7  FF7606             push word [bp+0x6]
0249ea  9A0A00A824         call 0x24a8:0xa
0249ef  83C406             add sp,byte +0x6
0249f2  8BF0               mov si,ax
0249f4  8BC6               mov ax,si
0249f6  0BC0               or ax,ax
0249f8  7C65               jl 0x24a5f
0249fa  33C0               xor ax,ax
0249fc  50                 push ax
0249fd  56                 push si
0249fe  9A0700AD24         call 0x24ad:0x7
024a03  59                 pop cx
024a04  59                 pop cx
024a05  8946FE             mov [bp-0x2],ax
024a08  A98000             test ax,0x80
024a0b  7426               jz 0x24a33
024a0d  81CF0020           or di,0x2000
024a11  F7C70080           test di,0x8000
024a15  741A               jz 0x24a31
024a17  8B46FE             mov ax,[bp-0x2]
024a1a  25FF00             and ax,0xff
024a1d  0D2000             or ax,0x20
024a20  33D2               xor dx,dx
024a22  52                 push dx
024a23  50                 push ax
024a24  B80100             mov ax,0x1
024a27  50                 push ax
024a28  56                 push si
024a29  9A0700AD24         call 0x24ad:0x7
024a2e  83C408             add sp,byte +0x8
024a31  EB0A               jmp short 0x4a3d
024a33  F7C70002           test di,0x200
024a37  7404               jz 0x24a3d
024a39  56                 push si
024a3a  E8CCFE             call 0x24909
024a3d  837EFC00           cmp word [bp-0x4],byte +0x0
024a41  741C               jz 0x24a5f
024a43  F7C7F000           test di,0xf0
024a47  7416               jz 0x24a5f
024a49  B80100             mov ax,0x1
024a4c  50                 push ax
024a4d  B80100             mov ax,0x1
024a50  50                 push ax
024a51  FF7608             push word [bp+0x8]
024a54  FF7606             push word [bp+0x6]
024a57  9A0D000725         call 0x2507:0xd
024a5c  83C408             add sp,byte +0x8
024a5f  0BF6               or si,si
024a61  7C1D               jl 0x24a80
024a63  F7C70003           test di,0x300
024a67  7405               jz 0x24a6e
024a69  B80010             mov ax,0x1000
024a6c  EB02               jmp short 0x4a70
024a6e  33C0               xor ax,ax
024a70  8BD7               mov dx,di
024a72  81E2FFF8           and dx,0xf8ff
024a76  0BC2               or ax,dx
024a78  8BDE               mov bx,si
024a7a  D1E3               shl bx,1
024a7c  8987844F           mov [bx+0x4f84],ax
