00c9a0  76CC               jna 0x1c96e
00c9a2  9A80087E0A         call 0xa7e:0x880
00c9a7  44                 inc sp
00c9a8  44                 inc sp
00c9a9  8BE5               mov sp,bp
00c9ab  5D                 pop bp
00c9ac  CB                 retf
00c9ad  55                 push bp
00c9ae  8BEC               mov bp,sp
00c9b0  83EC06             sub sp,byte +0x6
00c9b3  C746FE0000         mov word [bp-0x2],0x0
00c9b8  9A7C080000         call 0x0:0x87c
00c9bd  050300             add ax,0x3
00c9c0  83D200             adc dx,byte +0x0
00c9c3  8956FC             mov [bp-0x4],dx
00c9c6  8946FA             mov [bp-0x6],ax
00c9c9  FF46FE             inc word [bp-0x2]
00c9cc  9A7C080000         call 0x0:0x87c
00c9d1  3B56FC             cmp dx,[bp-0x4]
00c9d4  72F3               jc 0xc9c9
00c9d6  7505               jnz 0xc9dd
00c9d8  3B46FA             cmp ax,[bp-0x6]
00c9db  72EC               jc 0xc9c9
00c9dd  817EFEC800         cmp word [bp-0x2],0xc8
00c9e2  7D14               jnl 0xc9f8
00c9e4  C706B45A0C00       mov word [0x5ab4],0xc
00c9ea  C706B65A0A00       mov word [0x5ab6],0xa
00c9f0  C706F85D0200       mov word [0x5df8],0x2
00c9f6  EB21               jmp short 0xca19
00c9f8  C706B45A0800       mov word [0x5ab4],0x8
00c9fe  C706B65A0600       mov word [0x5ab6],0x6
00ca04  803EBE6100         cmp byte [0x61be],0x0
00ca09  7408               jz 0xca13
00ca0b  C706F85D0200       mov word [0x5df8],0x2
00ca11  EB06               jmp short 0xca19
00ca13  C706F85D1400       mov word [0x5df8],0x14
00ca19  8BE5               mov sp,bp
00ca1b  5D                 pop bp
00ca1c  CB                 retf
00ca1d  55                 push bp
00ca1e  8BEC               mov bp,sp
00ca20  83EC02             sub sp,byte +0x2
00ca23  33C0               xor ax,ax
00ca25  50                 push ax
00ca26  1E                 push ds
00ca27  B8960B             mov ax,0xb96
00ca2a  50                 push ax
00ca2b  9A0200DF24         call 0x24df:0x2
00ca30  83C406             add sp,byte +0x6
00ca33  0BC0               or ax,ax
00ca35  7432               jz 0xca69
00ca37  1E                 push ds
00ca38  B89E0B             mov ax,0xb9e
00ca3b  50                 push ax
00ca3c  9A06001825         call 0x2518:0x6
00ca41  83C404             add sp,byte +0x4
00ca44  1E                 push ds
00ca45  B8BF0B             mov ax,0xbbf
00ca48  50                 push ax
00ca49  9A06001825         call 0x2518:0x6
00ca4e  83C404             add sp,byte +0x4
00ca51  1E                 push ds
00ca52  B8E20B             mov ax,0xbe2
00ca55  50                 push ax
00ca56  9A06001825         call 0x2518:0x6
00ca5b  83C404             add sp,byte +0x4
00ca5e  B80100             mov ax,0x1
00ca61  50                 push ax
00ca62  9A10003E24         call 0x243e:0x10
00ca67  44                 inc sp
00ca68  44                 inc sp
00ca69  9A0F00C90B         call 0xbc9:0xf
00ca6e  0E                 push cs
00ca6f  E8F300             call 0xcb65
00ca72  8946FE             mov [bp-0x2],ax
00ca75  9AB103A907         call 0x7a9:0x3b1
00ca7a  837EFE00           cmp word [bp-0x2],byte +0x0
00ca7e  7410               jz 0xca90
00ca80  1E                 push ds
00ca81  B8FF0B             mov ax,0xbff
00ca84  50                 push ax
00ca85  FF76FE             push word [bp-0x2]
00ca88  9A0101330D         call 0xd33:0x101
00ca8d  83C406             add sp,byte +0x6
00ca90  F606AA5A01         test byte [0x5aaa],0x1
00ca95  7505               jnz 0xca9c
00ca97  9A2F035F0B         call 0xb5f:0x32f
00ca9c  B80200             mov ax,0x2
00ca9f  50                 push ax
00caa0  B80700             mov ax,0x7
00caa3  50                 push ax
00caa4  9AF902D215         call 0x15d2:0x2f9
00caa9  83C404             add sp,byte +0x4
00caac  8916D660           mov [0x60d6],dx
00cab0  A3D460             mov [0x60d4],ax
00cab3  A1D460             mov ax,[0x60d4]
00cab6  0B06D660           or ax,[0x60d6]
00caba  752C               jnz 0xcae8
00cabc  1E                 push ds
00cabd  B87003             mov ax,0x370
00cac0  50                 push ax
00cac1  1E                 push ds
00cac2  B8280C             mov ax,0xc28
00cac5  50                 push ax
00cac6  1E                 push ds
00cac7  B81E0C             mov ax,0xc1e
00caca  50                 push ax
00cacb  1E                 push ds
00cacc  B8090C             mov ax,0xc09
00cacf  50                 push ax
00cad0  1E                 push ds
00cad1  B8080C             mov ax,0xc08
00cad4  50                 push ax
00cad5  9A0100A907         call 0x7a9:0x1
00cada  83C414             add sp,byte +0x14
00cadd  B80100             mov ax,0x1
00cae0  50                 push ax
00cae1  9A2F06C90B         call 0xbc9:0x62f
00cae6  44                 inc sp
00cae7  44                 inc sp
00cae8  33C0               xor ax,ax
00caea  50                 push ax
00caeb  50                 push ax
00caec  9A4D009F26         call 0x269f:0x4d
00caf1  83C404             add sp,byte +0x4
00caf4  50                 push ax
00caf5  9A07005226         call 0x2652:0x7
00cafa  44                 inc sp
00cafb  44                 inc sp
00cafc  9AE900D210         call 0x10d2:0xe9
00cb01  0E                 push cs
00cb02  E8A8FE             call 0xc9ad
00cb05  8BE5               mov sp,bp
00cb07  5D                 pop bp
00cb08  CB                 retf
00cb09  55                 push bp
00cb0a  8BEC               mov bp,sp
00cb0c  83EC06             sub sp,byte +0x6
00cb0f  1E                 push ds
00cb10  B83427             mov ax,0x2734
00cb13  8ED8               mov ds,ax
00cb15  16                 push ss
00cb16  8D46FA             lea ax,[bp-0x6]
00cb19  50                 push ax
00cb1a  9A0600A819         call 0x19a8:0x6
00cb1f  C746FE0000         mov word [bp-0x2],0x0
00cb24  EB2F               jmp short 0xcb55
00cb26  8B5EFE             mov bx,[bp-0x2]
00cb29  D1E3               shl bx,1
00cb2b  8D46FA             lea ax,[bp-0x6]
00cb2e  03D8               add bx,ax
00cb30  8CD0               mov ax,ss
00cb32  8EC0               mov es,ax
00cb34  26803F05           cmp byte [es:bx],0x5
00cb38  7414               jz 0xcb4e
00cb3a  8B5EFE             mov bx,[bp-0x2]
00cb3d  D1E3               shl bx,1
00cb3f  8D46FA             lea ax,[bp-0x6]
00cb42  03D8               add bx,ax
00cb44  8CD0               mov ax,ss
00cb46  8EC0               mov es,ax
00cb48  26803F04           cmp byte [es:bx],0x4
00cb4c  7504               jnz 0xcb52
00cb4e  33C0               xor ax,ax
00cb50  EB0E               jmp short 0xcb60
00cb52  FF46FE             inc word [bp-0x2]
00cb55  837EFE02           cmp word [bp-0x2],byte +0x2
00cb59  7CCB               jl 0xcb26
00cb5b  B8F5FF             mov ax,0xfff5
00cb5e  EB00               jmp short 0xcb60
00cb60  1F                 pop ds
00cb61  8BE5               mov sp,bp
00cb63  5D                 pop bp
00cb64  CB                 retf
00cb65  55                 push bp
00cb66  8BEC               mov bp,sp
00cb68  81ECF004           sub sp,0x4f0
00cb6c  56                 push si
00cb6d  16                 push ss
00cb6e  8D86A2FE           lea ax,[bp-0x15e]
00cb72  50                 push ax
00cb73  B80100             mov ax,0x1
00cb76  50                 push ax
00cb77  33D2               xor dx,dx
00cb79  B83901             mov ax,0x139
00cb7c  52                 push dx
00cb7d  50                 push ax
00cb7e  9A0D004807         call 0x748:0xd
00cb83  83C40A             add sp,byte +0xa
00cb86  8A86ACFE           mov al,[bp-0x154]
00cb8a  A2F65D             mov [0x5df6],al
00cb8d  9A5400330D         call 0xd33:0x54
00cb92  16                 push ss
00cb93  8D869EFE           lea ax,[bp-0x162]
00cb97  50                 push ax
00cb98  9A0600A819         call 0x19a8:0x6
00cb9d  80BE9EFE00         cmp byte [bp-0x162],0x0
00cba2  740E               jz 0xcbb2
00cba4  80BE9EFE80         cmp byte [bp-0x162],0x80
00cba9  721F               jc 0xcbca
00cbab  80BEA0FE80         cmp byte [bp-0x160],0x80
00cbb0  7218               jc 0xcbca
00cbb2  1E                 push ds
00cbb3  B8290C             mov ax,0xc29
00cbb6  50                 push ax
00cbb7  9A06001825         call 0x2518:0x6
00cbbc  83C404             add sp,byte +0x4
00cbbf  B80100             mov ax,0x1
00cbc2  50                 push ax
00cbc3  9A2F06C90B         call 0xbc9:0x62f
00cbc8  44                 inc sp
00cbc9  44                 inc sp
00cbca  833EA60800         cmp word [0x8a6],byte +0x0
00cbcf  7E1B               jng 0xcbec
00cbd1  A1A608             mov ax,[0x8a6]
00cbd4  3D0800             cmp ax,0x8
00cbd7  7402               jz 0xcbdb
00cbd9  EB0F               jmp short 0xcbea
00cbdb  0E                 push cs
00cbdc  E82AFF             call 0xcb09
00cbdf  3DF5FF             cmp ax,0xfff5
00cbe2  7506               jnz 0xcbea
00cbe4  C706A6080000       mov word [0x8a6],0x0
00cbea  EB00               jmp short 0xcbec
00cbec  833EA60800         cmp word [0x8a6],byte +0x0
00cbf1  7410               jz 0xcc03
00cbf3  833EA60800         cmp word [0x8a6],byte +0x0
00cbf8  7D2C               jnl 0xcc26
00cbfa  0E                 push cs
00cbfb  E80BFF             call 0xcb09
00cbfe  3DF5FF             cmp ax,0xfff5
00cc01  7523               jnz 0xcc26
00cc03  C606BE6100         mov byte [0x61be],0x0
00cc08  C78610FB0100       mov word [bp-0x4f0],0x1
00cc0e  C78612FB0100       mov word [bp-0x4ee],0x1
00cc14  C78614FE0000       mov word [bp-0x1ec],0x0
00cc1a  8C9E18FE           mov [bp-0x1e8],ds
00cc1e  C78616FE780B       mov word [bp-0x1ea],0xb78
00cc24  EB31               jmp short 0xcc57
00cc26  C606BE6101         mov byte [0x61be],0x1
00cc2b  0E                 push cs
00cc2c  B86901             mov ax,0x169
00cc2f  50                 push ax
00cc30  1E                 push ds
00cc31  B85D0C             mov ax,0xc5d
00cc34  50                 push ax
00cc35  9A50320000         call 0x0:0x3250
00cc3a  83C408             add sp,byte +0x8
00cc3d  898610FB           mov [bp-0x4f0],ax
00cc41  C78610FB0000       mov word [bp-0x4f0],0x0
00cc47  C78614FE0800       mov word [bp-0x1ec],0x8
00cc4d  8C9E18FE           mov [bp-0x1e8],ds
00cc51  C78616FE810B       mov word [bp-0x1ea],0xb81
00cc57  1E                 push ds
00cc58  B8640C             mov ax,0xc64
00cc5b  50                 push ax
00cc5c  16                 push ss
00cc5d  8D8612FB           lea ax,[bp-0x4ee]
00cc61  50                 push ax
00cc62  16                 push ss
00cc63  8D8610FB           lea ax,[bp-0x4f0]
00cc67  50                 push ax
00cc68  9AE82F0000         call 0x0:0x2fe8
00cc6d  83C40C             add sp,byte +0xc
00cc70  9A8C290000         call 0x0:0x298c
00cc75  8BF0               mov si,ax
00cc77  0BF6               or si,si
00cc79  7432               jz 0xccad
00cc7b  1E                 push ds
00cc7c  B8650C             mov ax,0xc65
00cc7f  50                 push ax
00cc80  9A06001825         call 0x2518:0x6
00cc85  83C404             add sp,byte +0x4
00cc88  1E                 push ds
00cc89  B8860C             mov ax,0xc86
00cc8c  50                 push ax
00cc8d  9A06001825         call 0x2518:0x6
00cc92  83C404             add sp,byte +0x4
00cc95  1E                 push ds
00cc96  B8A90C             mov ax,0xca9
00cc99  50                 push ax
00cc9a  9A06001825         call 0x2518:0x6
00cc9f  83C404             add sp,byte +0x4
00cca2  B80100             mov ax,0x1
00cca5  50                 push ax
00cca6  9A2F06C90B         call 0xbc9:0x62f
00ccab  44                 inc sp
00ccac  44                 inc sp
00ccad  33C0               xor ax,ax
00ccaf  50                 push ax
00ccb0  9ACA0CC916         call 0x16c9:0xcca
00ccb5  FFB614FE           push word [bp-0x1ec]
00ccb9  9A0200C916         call 0x16c9:0x2
00ccbe  FFB614FE           push word [bp-0x1ec]
00ccc2  9A0800651C         call 0x1c65:0x8
00ccc7  B80100             mov ax,0x1
00ccca  50                 push ax
00cccb  33C0               xor ax,ax
00cccd  50                 push ax
00ccce  9ABA018B13         call 0x138b:0x1ba
00ccd3  83C404             add sp,byte +0x4
00ccd6  B80100             mov ax,0x1
00ccd9  50                 push ax
00ccda  B80100             mov ax,0x1
00ccdd  50                 push ax
00ccde  9ABA018B13         call 0x138b:0x1ba
00cce3  83C404             add sp,byte +0x4
00cce6  A0BE61             mov al,[0x61be]
00cce9  B400               mov ah,0x0
00cceb  8BD8               mov bx,ax
00cced  8A878204           mov al,[bx+0x482]
00ccf1  98                 cbw
00ccf2  50                 push ax
00ccf3  33C0               xor ax,ax
00ccf5  50                 push ax
00ccf6  9A0C00791D         call 0x1d79:0xc
00ccfb  B80400             mov ax,0x4
00ccfe  50                 push ax
00ccff  9AA000791D         call 0x1d79:0xa0
00cd04  FF36AC5A           push word [0x5aac]
00cd08  9A0800FF1C         call 0x1cff:0x8
00cd0d  33C0               xor ax,ax
00cd0f  50                 push ax
00cd10  9AEF01791D         call 0x1d79:0x1ef
00cd15  33C0               xor ax,ax
00cd17  50                 push ax
00cd18  9AE300791D         call 0x1d79:0xe3
00cd1d  FFB614FE           push word [bp-0x1ec]
00cd21  FFB618FE           push word [bp-0x1e8]
00cd25  FFB616FE           push word [bp-0x1ea]
00cd29  16                 push ss
00cd2a  8D8614FB           lea ax,[bp-0x4ec]
00cd2e  50                 push ax
00cd2f  9A9C05F918         call 0x18f9:0x59c
00cd34  16                 push ss
00cd35  8D8614FB           lea ax,[bp-0x4ec]
00cd39  50                 push ax
00cd3a  9A0302F918         call 0x18f9:0x203
00cd3f  16                 push ss
00cd40  8D861EFE           lea ax,[bp-0x1e2]
00cd44  50                 push ax
00cd45  FFB618FE           push word [bp-0x1e8]
00cd49  FFB616FE           push word [bp-0x1ea]
00cd4d  0E                 push cs
00cd4e  E83C00             call 0xcd8d
00cd51  83C408             add sp,byte +0x8
00cd54  89961CFE           mov [bp-0x1e4],dx
00cd58  89861AFE           mov [bp-0x1e6],ax
00cd5c  16                 push ss
00cd5d  8D86A2FE           lea ax,[bp-0x15e]
00cd61  50                 push ax
00cd62  16                 push ss
00cd63  8D861EFE           lea ax,[bp-0x1e2]
00cd67  50                 push ax
00cd68  FFB61CFE           push word [bp-0x1e4]
00cd6c  FFB61AFE           push word [bp-0x1e6]
00cd70  0E                 push cs
00cd71  E88200             call 0xcdf6
00cd74  83C40C             add sp,byte +0xc
00cd77  9A9000330D         call 0xd33:0x90
00cd7c  0BF6               or si,si
00cd7e  7404               jz 0xcd84
00cd80  8BC6               mov ax,si
00cd82  EB04               jmp short 0xcd88
00cd84  33C0               xor ax,ax
00cd86  EB00               jmp short 0xcd88
00cd88  5E                 pop si
00cd89  8BE5               mov sp,bp
00cd8b  5D                 pop bp
00cd8c  CB                 retf
00cd8d  55                 push bp
00cd8e  8BEC               mov bp,sp
00cd90  83EC04             sub sp,byte +0x4
00cd93  FF7608             push word [bp+0x8]
00cd96  FF7606             push word [bp+0x6]
00cd99  FF760C             push word [bp+0xc]
00cd9c  FF760A             push word [bp+0xa]
00cd9f  9AA300DC18         call 0x18dc:0xa3
00cda4  C45E0A             les bx,[bp+0xa]
00cda7  268B470A           mov ax,[es:bx+0xa]
00cdab  C45E0A             les bx,[bp+0xa]
00cdae  262B4706           sub ax,[es:bx+0x6]
00cdb2  40                 inc ax
00cdb3  50                 push ax
00cdb4  C45E0A             les bx,[bp+0xa]
00cdb7  268B4708           mov ax,[es:bx+0x8]
00cdbb  C45E0A             les bx,[bp+0xa]
00cdbe  262B4704           sub ax,[es:bx+0x4]
00cdc2  40                 inc ax
00cdc3  50                 push ax
00cdc4  B80800             mov ax,0x8
00cdc7  50                 push ax
00cdc8  16                 push ss
00cdc9  8D46FC             lea ax,[bp-0x4]
00cdcc  50                 push ax
00cdcd  B80100             mov ax,0x1
00cdd0  50                 push ax
00cdd1  9A0A008B13         call 0x138b:0xa
00cdd6  83C40C             add sp,byte +0xc
00cdd9  FF7608             push word [bp+0x8]
00cddc  FF7606             push word [bp+0x6]
00cddf  FF76FE             push word [bp-0x2]
00cde2  FF76FC             push word [bp-0x4]
00cde5  9A0200191A         call 0x1a19:0x2
00cdea  8B56FE             mov dx,[bp-0x2]
00cded  8B46FC             mov ax,[bp-0x4]
00cdf0  EB00               jmp short 0xcdf2
00cdf2  8BE5               mov sp,bp
00cdf4  5D                 pop bp
00cdf5  CB                 retf
00cdf6  55                 push bp
00cdf7  8BEC               mov bp,sp
00cdf9  83EC38             sub sp,byte +0x38
00cdfc  C746C81E00         mov word [bp-0x38],0x1e
00ce01  8D5EF4             lea bx,[bp-0xc]
00ce04  16                 push ss
00ce05  53                 push bx
00ce06  BB8A0B             mov bx,0xb8a
00ce09  1E                 push ds
00ce0a  53                 push bx
00ce0b  B90C00             mov cx,0xc
00ce0e  9A40260000         call 0x0:0x2640
00ce13  A0BE61             mov al,[0x61be]
00ce16  B400               mov ah,0x0
00ce18  8BD8               mov bx,ax
00ce1a  8A878204           mov al,[bx+0x482]
00ce1e  98                 cbw
00ce1f  50                 push ax
00ce20  B80100             mov ax,0x1
00ce23  50                 push ax
00ce24  9A70380000         call 0x0:0x3870
00ce29  83C404             add sp,byte +0x4
00ce2c  B8C700             mov ax,0xc7
00ce2f  50                 push ax
00ce30  B83F01             mov ax,0x13f
00ce33  50                 push ax
00ce34  33C0               xor ax,ax
00ce36  50                 push ax
00ce37  33C0               xor ax,ax
00ce39  50                 push ax
00ce3a  9A97420000         call 0x0:0x4297
00ce3f  83C408             add sp,byte +0x8
00ce42  A0BE61             mov al,[0x61be]
00ce45  B400               mov ah,0x0
00ce47  8BD8               mov bx,ax
00ce49  8A878204           mov al,[bx+0x482]
00ce4d  98                 cbw
00ce4e  8946FA             mov [bp-0x6],ax
00ce51  A0BE61             mov al,[0x61be]
00ce54  B400               mov ah,0x0
00ce56  8BD8               mov bx,ax
00ce58  8A876404           mov al,[bx+0x464]
00ce5c  98                 cbw
00ce5d  8946F8             mov [bp-0x8],ax
00ce60  8B46C8             mov ax,[bp-0x38]
00ce63  8946F6             mov [bp-0xa],ax
00ce66  8B5610             mov dx,[bp+0x10]
00ce69  8B460E             mov ax,[bp+0xe]
00ce6c  053501             add ax,0x135
00ce6f  52                 push dx
00ce70  50                 push ax
00ce71  16                 push ss
00ce72  8D46F4             lea ax,[bp-0xc]
00ce75  50                 push ax
00ce76  9A15047E0A         call 0xa7e:0x415
00ce7b  83C408             add sp,byte +0x8
00ce7e  1E                 push ds
00ce7f  B8C60C             mov ax,0xcc6
00ce82  50                 push ax
00ce83  16                 push ss
00ce84  8D46D6             lea ax,[bp-0x2a]
00ce87  50                 push ax
00ce88  9A0900FE24         call 0x24fe:0x9
00ce8d  83C408             add sp,byte +0x8
00ce90  B80A00             mov ax,0xa
00ce93  50                 push ax
00ce94  16                 push ss
00ce95  8D46CE             lea ax,[bp-0x32]
00ce98  50                 push ax
00ce99  C45E0E             les bx,[bp+0xe]
00ce9c  26FF7712           push word [es:bx+0x12]
00cea0  9A9200E524         call 0x24e5:0x92
00cea5  83C408             add sp,byte +0x8
00cea8  52                 push dx
00cea9  50                 push ax
00ceaa  16                 push ss
00ceab  8D46D6             lea ax,[bp-0x2a]
00ceae  50                 push ax
00ceaf  9A0A00F524         call 0x24f5:0xa
00ceb4  83C408             add sp,byte +0x8
00ceb7  1E                 push ds
00ceb8  B8CF0C             mov ax,0xccf
00cebb  50                 push ax
00cebc  16                 push ss
00cebd  8D46D6             lea ax,[bp-0x2a]
00cec0  50                 push ax
00cec1  9A0A00F524         call 0x24f5:0xa
00cec6  83C408             add sp,byte +0x8
00cec9  B80A00             mov ax,0xa
00cecc  50                 push ax
00cecd  16                 push ss
00cece  8D46CE             lea ax,[bp-0x32]
00ced1  50                 push ax
00ced2  C45E0E             les bx,[bp+0xe]
00ced5  26FF7714           push word [es:bx+0x14]
00ced9  9A9200E524         call 0x24e5:0x92
00cede  83C408             add sp,byte +0x8
00cee1  52                 push dx
00cee2  50                 push ax
00cee3  16                 push ss
00cee4  8D46D6             lea ax,[bp-0x2a]
00cee7  50                 push ax
00cee8  9A0A00F524         call 0x24f5:0xa
00ceed  83C408             add sp,byte +0x8
00cef0  8B46C8             mov ax,[bp-0x38]
00cef3  050C00             add ax,0xc
00cef6  8946F6             mov [bp-0xa],ax
00cef9  16                 push ss
00cefa  8D46D6             lea ax,[bp-0x2a]
00cefd  50                 push ax
00cefe  16                 push ss
00ceff  8D46F4             lea ax,[bp-0xc]
00cf02  50                 push ax
00cf03  9A15047E0A         call 0xa7e:0x415
00cf08  83C408             add sp,byte +0x8
00cf0b  C45E0E             les bx,[bp+0xe]
00cf0e  26837F0401         cmp word [es:bx+0x4],byte +0x1
00cf13  7552               jnz 0xcf67
00cf15  C746F68C00         mov word [bp-0xa],0x8c
00cf1a  C45E0E             les bx,[bp+0xe]
00cf1d  26837F0A00         cmp word [es:bx+0xa],byte +0x0
00cf22  7514               jnz 0xcf38
00cf24  1E                 push ds
00cf25  B8D10C             mov ax,0xcd1
00cf28  50                 push ax
00cf29  16                 push ss
00cf2a  8D46F4             lea ax,[bp-0xc]
00cf2d  50                 push ax
00cf2e  9A15047E0A         call 0xa7e:0x415
00cf33  83C408             add sp,byte +0x8
00cf36  EB12               jmp short 0xcf4a
00cf38  1E                 push ds
00cf39  B8F10C             mov ax,0xcf1
00cf3c  50                 push ax
00cf3d  16                 push ss
00cf3e  8D46F4             lea ax,[bp-0xc]
00cf41  50                 push ax
00cf42  9A15047E0A         call 0xa7e:0x415
00cf47  83C408             add sp,byte +0x8
00cf4a  C746F69600         mov word [bp-0xa],0x96
00cf4f  8B5610             mov dx,[bp+0x10]
00cf52  8B460E             mov ax,[bp+0xe]
00cf55  05BA00             add ax,0xba
00cf58  52                 push dx
00cf59  50                 push ax
00cf5a  16                 push ss
00cf5b  8D46F4             lea ax,[bp-0xc]
00cf5e  50                 push ax
00cf5f  9A15047E0A         call 0xa7e:0x415
00cf64  83C408             add sp,byte +0x8
00cf67  C746F6B400         mov word [bp-0xa],0xb4
00cf6c  8B5610             mov dx,[bp+0x10]
00cf6f  8B460E             mov ax,[bp+0xe]
00cf72  051600             add ax,0x16
00cf75  52                 push dx
00cf76  50                 push ax
00cf77  16                 push ss
00cf78  8D46F4             lea ax,[bp-0xc]
00cf7b  50                 push ax
00cf7c  9A15047E0A         call 0xa7e:0x415
00cf81  83C408             add sp,byte +0x8
00cf84  C746CA0000         mov word [bp-0x36],0x0
00cf89  E9B300             jmp 0xd03f
00cf8c  817ECA3F01         cmp word [bp-0x36],0x13f
00cf91  7E05               jng 0xcf98
00cf93  C746CA3F01         mov word [bp-0x36],0x13f
00cf98  C746CC0000         mov word [bp-0x34],0x0
00cf9d  E98400             jmp 0xd024
00cfa0  8B46CC             mov ax,[bp-0x34]
00cfa3  BB0400             mov bx,0x4
00cfa6  99                 cwd
00cfa7  F7FB               idiv bx
00cfa9  0BD2               or dx,dx
00cfab  753A               jnz 0xcfe7
00cfad  FF7608             push word [bp+0x8]
00cfb0  FF7606             push word [bp+0x6]
00cfb3  C45E0A             les bx,[bp+0xa]
00cfb6  268B4708           mov ax,[es:bx+0x8]
00cfba  2B46CA             sub ax,[bp-0x36]
00cfbd  50                 push ax
00cfbe  C45E0A             les bx,[bp+0xa]
00cfc1  268B4706           mov ax,[es:bx+0x6]
00cfc5  0346CC             add ax,[bp-0x34]
00cfc8  50                 push ax
00cfc9  33C0               xor ax,ax
00cfcb  50                 push ax
00cfcc  8B46CC             mov ax,[bp-0x34]
00cfcf  054B00             add ax,0x4b
00cfd2  50                 push ax
00cfd3  FF76CA             push word [bp-0x36]
00cfd6  8B46CC             mov ax,[bp-0x34]
00cfd9  054C00             add ax,0x4c
00cfdc  50                 push ax
00cfdd  33C0               xor ax,ax
00cfdf  50                 push ax
00cfe0  9A0400251A         call 0x1a25:0x4
00cfe5  EB39               jmp short 0xd020
00cfe7  FF7608             push word [bp+0x8]
00cfea  FF7606             push word [bp+0x6]
00cfed  C45E0A             les bx,[bp+0xa]
00cff0  26FF7704           push word [es:bx+0x4]
00cff4  C45E0A             les bx,[bp+0xa]
00cff7  268B4706           mov ax,[es:bx+0x6]
00cffb  0346CC             add ax,[bp-0x34]
00cffe  50                 push ax
00cfff  B83F01             mov ax,0x13f
00d002  2B46CA             sub ax,[bp-0x36]
00d005  50                 push ax
00d006  8B46CC             mov ax,[bp-0x34]
00d009  054B00             add ax,0x4b
00d00c  50                 push ax
00d00d  B83F01             mov ax,0x13f
00d010  50                 push ax
00d011  8B46CC             mov ax,[bp-0x34]
00d014  054C00             add ax,0x4c
00d017  50                 push ax
00d018  33C0               xor ax,ax
00d01a  50                 push ax
00d01b  9A0400251A         call 0x1a25:0x4
00d020  8346CC02           add word [bp-0x34],byte +0x2
00d024  C45E0A             les bx,[bp+0xa]
00d027  268B470A           mov ax,[es:bx+0xa]
00d02b  C45E0A             les bx,[bp+0xa]
00d02e  262B4706           sub ax,[es:bx+0x6]
00d032  48                 dec ax
00d033  3B46CC             cmp ax,[bp-0x34]
00d036  7603               jna 0xd03b
00d038  E965FF             jmp 0xcfa0
00d03b  8346CA08           add word [bp-0x36],byte +0x8
00d03f  817ECA4001         cmp word [bp-0x36],0x140
00d044  7F03               jg 0xd049
00d046  E943FF             jmp 0xcf8c
00d049  FF7608             push word [bp+0x8]
00d04c  FF7606             push word [bp+0x6]
00d04f  9A                 db 0x9a
