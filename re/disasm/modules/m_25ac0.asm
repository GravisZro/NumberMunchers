025ac0  CB                 retf
025ac1  55                 push bp
025ac2  8BEC               mov bp,sp
025ac4  FF7608             push word [bp+0x8]
025ac7  FF7606             push word [bp+0x6]
025aca  9ADB02AC25         call 0x25ac:0x2db
025acf  8BE5               mov sp,bp
025ad1  5D                 pop bp
025ad2  CB                 retf
025ad3  55                 push bp
025ad4  8BEC               mov bp,sp
025ad6  83EC04             sub sp,byte +0x4
025ad9  33C9               xor cx,cx
025adb  33DB               xor bx,bx
025add  8B16EE4C           mov dx,[0x4cee]
025ae1  A1EC4C             mov ax,[0x4cec]
025ae4  9AE7230000         call 0x0:0x23e7
025ae9  7456               jz 0x25b41
025aeb  C41EEC4C           les bx,[0x4cec]
025aef  26C45F0C           les bx,[es:bx+0xc]
025af3  8C46FE             mov [bp-0x2],es
025af6  895EFC             mov [bp-0x4],bx
025af9  8B5608             mov dx,[bp+0x8]
025afc  8B4606             mov ax,[bp+0x6]
025aff  C41EEC4C           les bx,[0x4cec]
025b03  2689570E           mov [es:bx+0xe],dx
025b07  2689470C           mov [es:bx+0xc],ax
025b0b  8B5608             mov dx,[bp+0x8]
025b0e  8B4606             mov ax,[bp+0x6]
025b11  C45EFC             les bx,[bp-0x4]
025b14  2689570A           mov [es:bx+0xa],dx
025b18  26894708           mov [es:bx+0x8],ax
025b1c  8B56FE             mov dx,[bp-0x2]
025b1f  8B46FC             mov ax,[bp-0x4]
025b22  C45E06             les bx,[bp+0x6]
025b25  2689570E           mov [es:bx+0xe],dx
025b29  2689470C           mov [es:bx+0xc],ax
025b2d  8B16EE4C           mov dx,[0x4cee]
025b31  A1EC4C             mov ax,[0x4cec]
025b34  C45E06             les bx,[bp+0x6]
025b37  2689570A           mov [es:bx+0xa],dx
025b3b  26894708           mov [es:bx+0x8],ax
025b3f  EB2D               jmp short 0x5b6e
025b41  C45E06             les bx,[bp+0x6]
025b44  8C06EE4C           mov [0x4cee],es
025b48  891EEC4C           mov [0x4cec],bx
025b4c  8B5608             mov dx,[bp+0x8]
025b4f  8B4606             mov ax,[bp+0x6]
025b52  C45E06             les bx,[bp+0x6]
025b55  2689570A           mov [es:bx+0xa],dx
025b59  26894708           mov [es:bx+0x8],ax
025b5d  8B5608             mov dx,[bp+0x8]
025b60  8B4606             mov ax,[bp+0x6]
025b63  C45E06             les bx,[bp+0x6]
025b66  2689570E           mov [es:bx+0xe],dx
025b6a  2689470C           mov [es:bx+0xc],ax
025b6e  8BE5               mov sp,bp
025b70  5D                 pop bp
025b71  CB                 retf
025b72  55                 push bp
025b73  8BEC               mov bp,sp
025b75  83EC04             sub sp,byte +0x4
025b78  C45E0A             les bx,[bp+0xa]
025b7b  268B5702           mov dx,[es:bx+0x2]
025b7f  268B07             mov ax,[es:bx]
025b82  C45E06             les bx,[bp+0x6]
025b85  260107             add [es:bx],ax
025b88  26115702           adc [es:bx+0x2],dx
025b8c  8B4E0C             mov cx,[bp+0xc]
025b8f  8B5E0A             mov bx,[bp+0xa]
025b92  8B16EA4C           mov dx,[0x4cea]
025b96  A1E84C             mov ax,[0x4ce8]
025b99  9AE7230000         call 0x0:0x23e7
025b9e  750D               jnz 0x25bad
025ba0  C45E06             les bx,[bp+0x6]
025ba3  8C06EA4C           mov [0x4cea],es
025ba7  891EE84C           mov [0x4ce8],bx
025bab  EB2C               jmp short 0x5bd9
025bad  C45E0A             les bx,[bp+0xa]
025bb0  268B4F02           mov cx,[es:bx+0x2]
025bb4  268B1F             mov bx,[es:bx]
025bb7  8B560C             mov dx,[bp+0xc]
025bba  8B460A             mov ax,[bp+0xa]
025bbd  9A8C230000         call 0x0:0x238c
025bc2  8956FE             mov [bp-0x2],dx
025bc5  8946FC             mov [bp-0x4],ax
025bc8  8B5608             mov dx,[bp+0x8]
025bcb  8B4606             mov ax,[bp+0x6]
025bce  C45EFC             les bx,[bp-0x4]
025bd1  26895706           mov [es:bx+0x6],dx
025bd5  26894704           mov [es:bx+0x4],ax
025bd9  FF760C             push word [bp+0xc]
025bdc  FF760A             push word [bp+0xa]
025bdf  9A17004524         call 0x2445:0x17
025be4  59                 pop cx
025be5  59                 pop cx
025be6  8BE5               mov sp,bp
025be8  5D                 pop bp
025be9  CB                 retf
025bea  55                 push bp
025beb  8BEC               mov bp,sp
025bed  83EC04             sub sp,byte +0x4
025bf0  8B0EEA4C           mov cx,[0x4cea]
025bf4  8B1EE84C           mov bx,[0x4ce8]
025bf8  8B16E64C           mov dx,[0x4ce6]
025bfc  A1E44C             mov ax,[0x4ce4]
025bff  9AE7230000         call 0x0:0x23e7
025c04  752C               jnz 0x25c32
025c06  FF36E64C           push word [0x4ce6]
025c0a  FF36E44C           push word [0x4ce4]
025c0e  9A92007624         call 0x2476:0x92
025c13  59                 pop cx
025c14  59                 pop cx
025c15  C706EA4C0000       mov word [0x4cea],0x0
025c1b  C706E84C0000       mov word [0x4ce8],0x0
025c21  33DB               xor bx,bx
025c23  8EC3               mov es,bx
025c25  33DB               xor bx,bx
025c27  8C06E64C           mov [0x4ce6],es
025c2b  891EE44C           mov [0x4ce4],bx
025c2f  E99900             jmp 0x25ccb
025c32  C41EE84C           les bx,[0x4ce8]
025c36  26C45F04           les bx,[es:bx+0x4]
025c3a  8C46FE             mov [bp-0x2],es
025c3d  895EFC             mov [bp-0x4],bx
025c40  C45EFC             les bx,[bp-0x4]
025c43  268B5702           mov dx,[es:bx+0x2]
025c47  268B07             mov ax,[es:bx]
025c4a  250100             and ax,0x1
025c4d  81E20000           and dx,0x0
025c51  0BD0               or dx,ax
025c53  755C               jnz 0x25cb1
025c55  FF76FE             push word [bp-0x2]
025c58  FF76FC             push word [bp-0x4]
025c5b  9A17004524         call 0x2445:0x17
025c60  59                 pop cx
025c61  59                 pop cx
025c62  8B0EE64C           mov cx,[0x4ce6]
025c66  8B1EE44C           mov bx,[0x4ce4]
025c6a  8B56FE             mov dx,[bp-0x2]
025c6d  8B46FC             mov ax,[bp-0x4]
025c70  9AE7230000         call 0x0:0x23e7
025c75  751C               jnz 0x25c93
025c77  C706EA4C0000       mov word [0x4cea],0x0
025c7d  C706E84C0000       mov word [0x4ce8],0x0
025c83  33DB               xor bx,bx
025c85  8EC3               mov es,bx
025c87  33DB               xor bx,bx
025c89  8C06E64C           mov [0x4ce6],es
025c8d  891EE44C           mov [0x4ce4],bx
025c91  EB0F               jmp short 0x5ca2
025c93  C45EFC             les bx,[bp-0x4]
025c96  26C45F04           les bx,[es:bx+0x4]
025c9a  8C06EA4C           mov [0x4cea],es
025c9e  891EE84C           mov [0x4ce8],bx
025ca2  FF76FE             push word [bp-0x2]
025ca5  FF76FC             push word [bp-0x4]
025ca8  9A92007624         call 0x2476:0x92
025cad  59                 pop cx
025cae  59                 pop cx
025caf  EB1A               jmp short 0x5ccb
025cb1  FF36EA4C           push word [0x4cea]
025cb5  FF36E84C           push word [0x4ce8]
025cb9  9A92007624         call 0x2476:0x92
025cbe  59                 pop cx
025cbf  59                 pop cx
025cc0  C45EFC             les bx,[bp-0x4]
025cc3  8C06EA4C           mov [0x4cea],es
025cc7  891EE84C           mov [0x4ce8],bx
025ccb  8BE5               mov sp,bp
025ccd  5D                 pop bp
025cce  CB                 retf
025ccf  55                 push bp
025cd0  8BEC               mov bp,sp
025cd2  83EC08             sub sp,byte +0x8
025cd5  C45E06             les bx,[bp+0x6]
025cd8  26832F01           sub word [es:bx],byte +0x1
025cdc  26835F0200         sbb word [es:bx+0x2],byte +0x0
025ce1  C45E06             les bx,[bp+0x6]
025ce4  268B4F02           mov cx,[es:bx+0x2]
025ce8  268B1F             mov bx,[es:bx]
025ceb  8B5608             mov dx,[bp+0x8]
025cee  8B4606             mov ax,[bp+0x6]
025cf1  9A8C230000         call 0x0:0x238c
025cf6  8956FA             mov [bp-0x6],dx
025cf9  8946F8             mov [bp-0x8],ax
025cfc  C45E06             les bx,[bp+0x6]
025cff  26C45F04           les bx,[es:bx+0x4]
025d03  8C46FE             mov [bp-0x2],es
025d06  895EFC             mov [bp-0x4],bx
025d09  C45EFC             les bx,[bp-0x4]
025d0c  268B5702           mov dx,[es:bx+0x2]
025d10  268B07             mov ax,[es:bx]
025d13  250100             and ax,0x1
025d16  81E20000           and dx,0x0
025d1a  0BD0               or dx,ax
025d1c  7545               jnz 0x25d63
025d1e  8B0EE64C           mov cx,[0x4ce6]
025d22  8B1EE44C           mov bx,[0x4ce4]
025d26  8B5608             mov dx,[bp+0x8]
025d29  8B4606             mov ax,[bp+0x6]
025d2c  9AE7230000         call 0x0:0x23e7
025d31  7430               jz 0x25d63
025d33  C45E06             les bx,[bp+0x6]
025d36  268B5702           mov dx,[es:bx+0x2]
025d3a  268B07             mov ax,[es:bx]
025d3d  C45EFC             les bx,[bp-0x4]
025d40  260107             add [es:bx],ax
025d43  26115702           adc [es:bx+0x2],dx
025d47  8B56FE             mov dx,[bp-0x2]
025d4a  8B46FC             mov ax,[bp-0x4]
025d4d  C45EF8             les bx,[bp-0x8]
025d50  26895706           mov [es:bx+0x6],dx
025d54  26894704           mov [es:bx+0x4],ax
025d58  C45EFC             les bx,[bp-0x4]
025d5b  8C4608             mov [bp+0x8],es
025d5e  895E06             mov [bp+0x6],bx
025d61  EB0C               jmp short 0x5d6f
025d63  FF7608             push word [bp+0x8]
025d66  FF7606             push word [bp+0x6]
025d69  0E                 push cs
025d6a  E866FD             call 0x25ad3
025d6d  59                 pop cx
025d6e  59                 pop cx
025d6f  C45EF8             les bx,[bp-0x8]
025d72  268B5702           mov dx,[es:bx+0x2]
025d76  268B07             mov ax,[es:bx]
025d79  250100             and ax,0x1
025d7c  81E20000           and dx,0x0
025d80  0BD0               or dx,ax
025d82  7513               jnz 0x25d97
025d84  FF76FA             push word [bp-0x6]
025d87  FF76F8             push word [bp-0x8]
025d8a  FF7608             push word [bp+0x8]
025d8d  FF7606             push word [bp+0x6]
025d90  0E                 push cs
025d91  E8DEFD             call 0x25b72
025d94  83C408             add sp,byte +0x8
025d97  8BE5               mov sp,bp
025d99  5D                 pop bp
025d9a  CB                 retf
025d9b  55                 push bp
025d9c  8BEC               mov bp,sp
025d9e  8B4606             mov ax,[bp+0x6]
025da1  0B4608             or ax,[bp+0x8]
025da4  7502               jnz 0x25da8
025da6  EB3E               jmp short 0x5de6
025da8  8B5608             mov dx,[bp+0x8]
025dab  8B4606             mov ax,[bp+0x6]
025dae  B9FFFF             mov cx,0xffff
025db1  BBF8FF             mov bx,0xfff8
025db4  9A8C230000         call 0x0:0x238c
025db9  895608             mov [bp+0x8],dx
025dbc  894606             mov [bp+0x6],ax
025dbf  8B0EEA4C           mov cx,[0x4cea]
025dc3  8B1EE84C           mov bx,[0x4ce8]
025dc7  8B5608             mov dx,[bp+0x8]
025dca  8B4606             mov ax,[bp+0x6]
025dcd  9AE7230000         call 0x0:0x23e7
025dd2  7506               jnz 0x25dda
025dd4  0E                 push cs
025dd5  E812FE             call 0x25bea
025dd8  EB0C               jmp short 0x5de6
025dda  FF7608             push word [bp+0x8]
025ddd  FF7606             push word [bp+0x6]
