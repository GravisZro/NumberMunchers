00c5b0  EB00               jmp short 0xc5b2
00c5b2  CB                 retf
00c5b3  55                 push bp
00c5b4  8BEC               mov bp,sp
00c5b6  83EC32             sub sp,byte +0x32
00c5b9  16                 push ss
00c5ba  8D46D2             lea ax,[bp-0x2e]
00c5bd  50                 push ax
00c5be  1E                 push ds
00c5bf  B86809             mov ax,0x968
00c5c2  50                 push ax
00c5c3  B92100             mov cx,0x21
00c5c6  9A40260000         call 0x0:0x2640
00c5cb  16                 push ss
00c5cc  8D46F4             lea ax,[bp-0xc]
00c5cf  50                 push ax
00c5d0  1E                 push ds
00c5d1  B88A09             mov ax,0x98a
00c5d4  50                 push ax
00c5d5  B90C00             mov cx,0xc
00c5d8  9A40260000         call 0x0:0x2640
00c5dd  FF36AC5A           push word [0x5aac]
00c5e1  9A0800FF1C         call 0x1cff:0x8
00c5e6  16                 push ss
00c5e7  8D46D2             lea ax,[bp-0x2e]
00c5ea  50                 push ax
00c5eb  33C0               xor ax,ax
00c5ed  50                 push ax
00c5ee  B8C300             mov ax,0xc3
00c5f1  50                 push ax
00c5f2  9ADB077E0A         call 0xa7e:0x7db
00c5f7  83C408             add sp,byte +0x8
00c5fa  8946D0             mov [bp-0x30],ax
00c5fd  B80200             mov ax,0x2
00c600  50                 push ax
00c601  16                 push ss
00c602  8D46F4             lea ax,[bp-0xc]
00c605  50                 push ax
00c606  9AEF0D1812         call 0x1218:0xdef
00c60b  83C406             add sp,byte +0x6
00c60e  8846CF             mov [bp-0x31],al
00c611  FF76D0             push word [bp-0x30]
00c614  9A80087E0A         call 0xa7e:0x880
00c619  44                 inc sp
00c61a  44                 inc sp
00c61b  807ECF59           cmp byte [bp-0x31],0x59
00c61f  7505               jnz 0xc626
00c621  B80100             mov ax,0x1
00c624  EB02               jmp short 0xc628
00c626  33C0               xor ax,ax
00c628  EB00               jmp short 0xc62a
00c62a  8BE5               mov sp,bp
00c62c  5D                 pop bp
00c62d  CB                 retf
00c62e  55                 push bp
00c62f  8BEC               mov bp,sp
00c631  83EC32             sub sp,byte +0x32
00c634  16                 push ss
00c635  8D46E8             lea ax,[bp-0x18]
00c638  50                 push ax
00c639  1E                 push ds
00c63a  B89609             mov ax,0x996
00c63d  50                 push ax
00c63e  B91400             mov cx,0x14
00c641  9A40260000         call 0x0:0x2640
00c646  C746FE0000         mov word [bp-0x2],0x0
00c64b  EB0D               jmp short 0xc65a
00c64d  FF76FE             push word [bp-0x2]
00c650  9A5500E911         call 0x11e9:0x55
00c655  44                 inc sp
00c656  44                 inc sp
00c657  FF46FE             inc word [bp-0x2]
00c65a  837EFE06           cmp word [bp-0x2],byte +0x6
00c65e  7CED               jl 0xc64d
00c660  FF364260           push word [0x6042]
00c664  9AD700200A         call 0xa20:0xd7
00c669  44                 inc sp
00c66a  44                 inc sp
00c66b  833E66580F         cmp word [0x5866],byte +0xf
00c670  7C16               jl 0xc688
00c672  7F08               jg 0xc67c
00c674  813E64584042       cmp word [0x5864],0x4240
00c67a  760C               jna 0xc688
00c67c  C70666580F00       mov word [0x5866],0xf
00c682  C70664584042       mov word [0x5864],0x4240
00c688  FF366658           push word [0x5866]
00c68c  FF366458           push word [0x5864]
00c690  9A7D05200A         call 0xa20:0x57d
00c695  83C404             add sp,byte +0x4
00c698  8946FC             mov [bp-0x4],ax
00c69b  837EFCFF           cmp word [bp-0x4],byte -0x1
00c69f  7F03               jg 0xc6a4
00c6a1  E9A000             jmp 0xc744
00c6a4  833E66580F         cmp word [0x5866],byte +0xf
00c6a9  751A               jnz 0xc6c5
00c6ab  813E64584042       cmp word [0x5864],0x4240
00c6b1  7512               jnz 0xc6c5
00c6b3  16                 push ss
00c6b4  8D46CE             lea ax,[bp-0x32]
00c6b7  50                 push ax
00c6b8  B80300             mov ax,0x3
00c6bb  50                 push ax
00c6bc  0E                 push cs
00c6bd  E81302             call 0xc8d3
00c6c0  83C406             add sp,byte +0x6
00c6c3  EB28               jmp short 0xc6ed
00c6c5  837EFC00           cmp word [bp-0x4],byte +0x0
00c6c9  7512               jnz 0xc6dd
00c6cb  16                 push ss
00c6cc  8D46CE             lea ax,[bp-0x32]
00c6cf  50                 push ax
00c6d0  B80200             mov ax,0x2
00c6d3  50                 push ax
00c6d4  0E                 push cs
00c6d5  E8FB01             call 0xc8d3
00c6d8  83C406             add sp,byte +0x6
00c6db  EB10               jmp short 0xc6ed
00c6dd  16                 push ss
00c6de  8D46CE             lea ax,[bp-0x32]
00c6e1  50                 push ax
00c6e2  B80100             mov ax,0x1
00c6e5  50                 push ax
00c6e6  0E                 push cs
00c6e7  E8E901             call 0xc8d3
00c6ea  83C406             add sp,byte +0x6
00c6ed  807ECE00           cmp byte [bp-0x32],0x0
00c6f1  7512               jnz 0xc705
00c6f3  16                 push ss
00c6f4  8D46E8             lea ax,[bp-0x18]
00c6f7  50                 push ax
00c6f8  16                 push ss
00c6f9  8D46CE             lea ax,[bp-0x32]
00c6fc  50                 push ax
00c6fd  9A0900FE24         call 0x24fe:0x9
00c702  83C408             add sp,byte +0x8
00c705  16                 push ss
00c706  8D46CE             lea ax,[bp-0x32]
00c709  50                 push ax
00c70a  1E                 push ds
00c70b  B87059             mov ax,0x5970
00c70e  50                 push ax
00c70f  9A0900FE24         call 0x24fe:0x9
00c714  83C408             add sp,byte +0x8
00c717  1E                 push ds
00c718  B8BE5C             mov ax,0x5cbe
00c71b  50                 push ax
00c71c  FF364260           push word [0x6042]
00c720  9AB102C90B         call 0xbc9:0x2b1
00c725  83C406             add sp,byte +0x6
00c728  16                 push ss
00c729  8D46CE             lea ax,[bp-0x32]
00c72c  50                 push ax
00c72d  FF366658           push word [0x5866]
00c731  FF366458           push word [0x5864]
00c735  9A0800200A         call 0xa20:0x8
00c73a  83C408             add sp,byte +0x8
00c73d  9AC000200A         call 0xa20:0xc0
00c742  EB11               jmp short 0xc755
00c744  C606705900         mov byte [0x5970],0x0
00c749  C70666580000       mov word [0x5866],0x0
00c74f  C70664580000       mov word [0x5864],0x0
00c755  8BE5               mov sp,bp
00c757  5D                 pop bp
00c758  CB                 retf
00c759  55                 push bp
00c75a  8BEC               mov bp,sp
00c75c  81EC0E01           sub sp,0x10e
00c760  16                 push ss
00c761  8D46F4             lea ax,[bp-0xc]
00c764  50                 push ax
00c765  1E                 push ds
00c766  B8AA09             mov ax,0x9aa
00c769  50                 push ax
00c76a  B90C00             mov cx,0xc
00c76d  9A40260000         call 0x0:0x2640
00c772  9A29007E0A         call 0xa7e:0x29
00c777  9A70021812         call 0x1218:0x270
00c77c  A0BE61             mov al,[0x61be]
00c77f  B400               mov ah,0x0
00c781  8BD8               mov bx,ax
00c783  8A878204           mov al,[bx+0x482]
00c787  98                 cbw
00c788  50                 push ax
00c789  33C0               xor ax,ax
00c78b  50                 push ax
00c78c  9A0C00791D         call 0x1d79:0xc
00c791  FF36AC5A           push word [0x5aac]
00c795  9A0800FF1C         call 0x1cff:0x8
00c79a  33C0               xor ax,ax
00c79c  50                 push ax
00c79d  9AE300791D         call 0x1d79:0xe3
00c7a2  1E                 push ds
00c7a3  B88A0A             mov ax,0xa8a
00c7a6  50                 push ax
00c7a7  16                 push ss
00c7a8  8D86F2FE           lea ax,[bp-0x10e]
00c7ac  50                 push ax
00c7ad  9A0900FE24         call 0x24fe:0x9
00c7b2  83C408             add sp,byte +0x8
00c7b5  A14260             mov ax,[0x6042]
00c7b8  3D0500             cmp ax,0x5
00c7bb  7603               jna 0xc7c0
00c7bd  E99300             jmp 0xc853
00c7c0  8BD8               mov bx,ax
00c7c2  D1E3               shl bx,1
00c7c4  2EFFA71902         jmp [cs:bx+0x219]
00c7c9  25023A             and ax,0x3a02
00c7cc  024F02             add cl,[bx+0x2]
00c7cf  64027902           add bh,[fs:bx+di+0x2]
00c7d3  8E02               mov es,[bp+si]
00c7d5  1E                 push ds
00c7d6  B89F0A             mov ax,0xa9f
00c7d9  50                 push ax
00c7da  16                 push ss
00c7db  8D86F2FE           lea ax,[bp-0x10e]
00c7df  50                 push ax
00c7e0  9A0A00F524         call 0x24f5:0xa
00c7e5  83C408             add sp,byte +0x8
00c7e8  EB6B               jmp short 0xc855
00c7ea  1E                 push ds
00c7eb  B8A90A             mov ax,0xaa9
00c7ee  50                 push ax
00c7ef  16                 push ss
00c7f0  8D86F2FE           lea ax,[bp-0x10e]
00c7f4  50                 push ax
00c7f5  9A0A00F524         call 0x24f5:0xa
00c7fa  83C408             add sp,byte +0x8
00c7fd  EB56               jmp short 0xc855
00c7ff  1E                 push ds
00c800  B8B10A             mov ax,0xab1
00c803  50                 push ax
00c804  16                 push ss
00c805  8D86F2FE           lea ax,[bp-0x10e]
00c809  50                 push ax
00c80a  9A0A00F524         call 0x24f5:0xa
00c80f  83C408             add sp,byte +0x8
00c812  EB41               jmp short 0xc855
00c814  1E                 push ds
00c815  B8B80A             mov ax,0xab8
00c818  50                 push ax
00c819  16                 push ss
00c81a  8D86F2FE           lea ax,[bp-0x10e]
00c81e  50                 push ax
00c81f  9A0A00F524         call 0x24f5:0xa
00c824  83C408             add sp,byte +0x8
00c827  EB2C               jmp short 0xc855
00c829  1E                 push ds
00c82a  B8C10A             mov ax,0xac1
00c82d  50                 push ax
00c82e  16                 push ss
00c82f  8D86F2FE           lea ax,[bp-0x10e]
00c833  50                 push ax
00c834  9A0A00F524         call 0x24f5:0xa
00c839  83C408             add sp,byte +0x8
00c83c  EB17               jmp short 0xc855
00c83e  1E                 push ds
00c83f  B8CC0A             mov ax,0xacc
00c842  50                 push ax
00c843  16                 push ss
00c844  8D86F2FE           lea ax,[bp-0x10e]
00c848  50                 push ax
00c849  9A0A00F524         call 0x24f5:0xa
00c84e  83C408             add sp,byte +0x8
00c851  EB02               jmp short 0xc855
00c853  EB00               jmp short 0xc855
00c855  1E                 push ds
00c856  B8D60A             mov ax,0xad6
00c859  50                 push ax
00c85a  16                 push ss
00c85b  8D86F2FE           lea ax,[bp-0x10e]
00c85f  50                 push ax
00c860  9A0A00F524         call 0x24f5:0xa
00c865  83C408             add sp,byte +0x8
00c868  16                 push ss
00c869  8D86F2FE           lea ax,[bp-0x10e]
00c86d  50                 push ax
00c86e  9A240C7E0A         call 0xa7e:0xc24
00c873  83C404             add sp,byte +0x4
00c876  50                 push ax
00c877  9A0C005610         call 0x1056:0xc
00c87c  44                 inc sp
00c87d  44                 inc sp
00c87e  8946F2             mov [bp-0xe],ax
00c881  B85500             mov ax,0x55
00c884  50                 push ax
00c885  FF76F2             push word [bp-0xe]
00c888  9A85360000         call 0x0:0x3685
00c88d  83C404             add sp,byte +0x4
00c890  16                 push ss
00c891  8D86F2FE           lea ax,[bp-0x10e]
00c895  50                 push ax
00c896  9ADF008B13         call 0x138b:0xdf
00c89b  83C404             add sp,byte +0x4
00c89e  B80100             mov ax,0x1
00c8a1  50                 push ax
00c8a2  16                 push ss
00c8a3  8D46F4             lea ax,[bp-0xc]
00c8a6  50                 push ax
00c8a7  9AEF0D1812         call 0x1218:0xdef
00c8ac  83C406             add sp,byte +0x6
00c8af  B400               mov ah,0x0
00c8b1  3D1B00             cmp ax,0x1b
00c8b4  740C               jz 0xc8c2
00c8b6  3D4E00             cmp ax,0x4e
00c8b9  7410               jz 0xc8cb
00c8bb  3D5900             cmp ax,0x59
00c8be  7406               jz 0xc8c6
00c8c0  EB0D               jmp short 0xc8cf
00c8c2  33C0               xor ax,ax
00c8c4  EB09               jmp short 0xc8cf
00c8c6  B80100             mov ax,0x1
00c8c9  EB04               jmp short 0xc8cf
00c8cb  33C0               xor ax,ax
00c8cd  EB00               jmp short 0xc8cf
00c8cf  8BE5               mov sp,bp
00c8d1  5D                 pop bp
00c8d2  CB                 retf
00c8d3  55                 push bp
00c8d4  8BEC               mov bp,sp
00c8d6  83EC44             sub sp,byte +0x44
00c8d9  16                 push ss
00c8da  8D46BC             lea ax,[bp-0x44]
00c8dd  50                 push ax
00c8de  1E                 push ds
00c8df  B8360A             mov ax,0xa36
00c8e2  50                 push ax
00c8e3  B91000             mov cx,0x10
00c8e6  9A40260000         call 0x0:0x2640
00c8eb  16                 push ss
00c8ec  8D46D8             lea ax,[bp-0x28]
00c8ef  50                 push ax
00c8f0  1E                 push ds
00c8f1  B8620A             mov ax,0xa62
00c8f4  50                 push ax
00c8f5  B92800             mov cx,0x28
00c8f8  9A40260000         call 0x0:0x2640
00c8fd  8B5E06             mov bx,[bp+0x6]
00c900  D1E3               shl bx,1
00c902  D1E3               shl bx,1
00c904  8D46BC             lea ax,[bp-0x44]
00c907  03D8               add bx,ax
00c909  36FF7702           push word [ss:bx+0x2]
00c90d  36FF37             push word [ss:bx]
00c910  1E                 push ds
00c911  B8C809             mov ax,0x9c8
00c914  50                 push ax
00c915  9A0900FE24         call 0x24fe:0x9
00c91a  83C408             add sp,byte +0x8
00c91d  16                 push ss
00c91e  8D46D8             lea ax,[bp-0x28]
00c921  50                 push ax
00c922  1E                 push ds
00c923  B8B609             mov ax,0x9b6
00c926  50                 push ax
00c927  9A0A00F524         call 0x24f5:0xa
00c92c  83C408             add sp,byte +0x8
00c92f  1E                 push ds
00c930  B8B609             mov ax,0x9b6
00c933  50                 push ax
00c934  B80A00             mov ax,0xa
00c937  50                 push ax
00c938  B8C300             mov ax,0xc3
00c93b  50                 push ax
00c93c  9ADB077E0A         call 0xa7e:0x7db
00c941  83C408             add sp,byte +0x8
00c944  8946CC             mov [bp-0x34],ax
00c947  C746D06000         mov word [bp-0x30],0x60
00c94c  FF36AC5A           push word [0x5aac]
00c950  B81900             mov ax,0x19
00c953  50                 push ax
00c954  16                 push ss
00c955  8D46CE             lea ax,[bp-0x32]
00c958  50                 push ax
00c959  B80100             mov ax,0x1
00c95c  50                 push ax
00c95d  16                 push ss
00c95e  8D46D0             lea ax,[bp-0x30]
00c961  50                 push ax
00c962  9AE3027E0A         call 0xa7e:0x2e3
00c967  83C40E             add sp,byte +0xe
00c96a  8B46D0             mov ax,[bp-0x30]
00c96d  A34E0A             mov [0xa4e],ax
00c970  8B46D2             mov ax,[bp-0x2e]
00c973  A34C0A             mov [0xa4c],ax
00c976  C45E08             les bx,[bp+0x8]
00c979  8C065E0A           mov [0xa5e],es
00c97d  891E5C0A           mov [0xa5c],bx
00c981  C45E08             les bx,[bp+0x8]
00c984  26C60700           mov byte [es:bx],0x0
00c988  1E                 push ds
00c989  B84C0A             mov ax,0xa4c
00c98c  50                 push ax
00c98d  9A6202C813         call 0x13c8:0x262
00c992  83C404             add sp,byte +0x4
00c995  FF76CE             push word [bp-0x32]
00c998  9A80087E0A         call 0xa7e:0x880
00c99d  44                 inc sp
00c99e  44                 inc sp
00c99f  FF                 db 0xff
