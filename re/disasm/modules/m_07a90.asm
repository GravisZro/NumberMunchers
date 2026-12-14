007a90  CB                 retf
007a91  55                 push bp
007a92  8BEC               mov bp,sp
007a94  83EC12             sub sp,byte +0x12
007a97  56                 push si
007a98  57                 push di
007a99  B88700             mov ax,0x87
007a9c  50                 push ax
007a9d  B80401             mov ax,0x104
007aa0  50                 push ax
007aa1  B84100             mov ax,0x41
007aa4  50                 push ax
007aa5  B83C00             mov ax,0x3c
007aa8  50                 push ax
007aa9  9A4A3B0000         call 0x0:0x3b4a
007aae  83C408             add sp,byte +0x8
007ab1  8BF8               mov di,ax
007ab3  9A06035F0B         call 0xb5f:0x306
007ab8  8846FF             mov [bp-0x1],al
007abb  803EAF0300         cmp byte [0x3af],0x0
007ac0  7519               jnz 0x7adb
007ac2  8BC7               mov ax,di
007ac4  33D2               xor dx,dx
007ac6  52                 push dx
007ac7  50                 push ax
007ac8  9A03024524         call 0x2445:0x203
007acd  83C404             add sp,byte +0x4
007ad0  89166057           mov [0x5760],dx
007ad4  A35E57             mov [0x575e],ax
007ad7  0BD0               or dx,ax
007ad9  7425               jz 0x7b00
007adb  FF366057           push word [0x5760]
007adf  FF365E57           push word [0x575e]
007ae3  B88700             mov ax,0x87
007ae6  50                 push ax
007ae7  B80401             mov ax,0x104
007aea  50                 push ax
007aeb  B84100             mov ax,0x41
007aee  50                 push ax
007aef  B83C00             mov ax,0x3c
007af2  50                 push ax
007af3  9ACB460000         call 0x0:0x46cb
007af8  83C40C             add sp,byte +0xc
007afb  C606AF0301         mov byte [0x3af],0x1
007b00  16                 push ss
007b01  8D46F4             lea ax,[bp-0xc]
007b04  50                 push ax
007b05  9A9E370000         call 0x0:0x379e
007b0a  83C404             add sp,byte +0x4
007b0d  16                 push ss
007b0e  8D46FA             lea ax,[bp-0x6]
007b11  50                 push ax
007b12  9A53380000         call 0x0:0x3853
007b17  83C404             add sp,byte +0x4
007b1a  33C0               xor ax,ax
007b1c  50                 push ax
007b1d  B80100             mov ax,0x1
007b20  50                 push ax
007b21  9A70380000         call 0x0:0x3870
007b26  83C404             add sp,byte +0x4
007b29  B80300             mov ax,0x3
007b2c  50                 push ax
007b2d  9AC1430000         call 0x0:0x43c1
007b32  44                 inc sp
007b33  44                 inc sp
007b34  9A5400FF1C         call 0x1cff:0x54
007b39  8BF0               mov si,ax
007b3b  16                 push ss
007b3c  8D46F0             lea ax,[bp-0x10]
007b3f  50                 push ax
007b40  16                 push ss
007b41  8D46F2             lea ax,[bp-0xe]
007b44  50                 push ax
007b45  9A02009C1D         call 0x1d9c:0x2
007b4a  B80100             mov ax,0x1
007b4d  50                 push ax
007b4e  B80200             mov ax,0x2
007b51  50                 push ax
007b52  9A5600791D         call 0x1d79:0x56
007b57  FF36AC5A           push word [0x5aac]
007b5b  9A0800FF1C         call 0x1cff:0x8
007b60  B80300             mov ax,0x3
007b63  50                 push ax
007b64  33C0               xor ax,ax
007b66  50                 push ax
007b67  9A0C00791D         call 0x1d79:0xc
007b6c  33C0               xor ax,ax
007b6e  50                 push ax
007b6f  33C0               xor ax,ax
007b71  50                 push ax
007b72  B88700             mov ax,0x87
007b75  50                 push ax
007b76  B80401             mov ax,0x104
007b79  50                 push ax
007b7a  B84100             mov ax,0x41
007b7d  50                 push ax
007b7e  B83C00             mov ax,0x3c
007b81  50                 push ax
007b82  9ABA420000         call 0x0:0x42ba
007b87  83C40C             add sp,byte +0xc
007b8a  FF7608             push word [bp+0x8]
007b8d  FF7606             push word [bp+0x6]
007b90  B84400             mov ax,0x44
007b93  50                 push ax
007b94  B85000             mov ax,0x50
007b97  50                 push ax
007b98  9A4E003D1F         call 0x1f3d:0x4e
007b9d  FF760C             push word [bp+0xc]
007ba0  FF760A             push word [bp+0xa]
007ba3  B84400             mov ax,0x44
007ba6  50                 push ax
007ba7  B85A00             mov ax,0x5a
007baa  50                 push ax
007bab  9A4E003D1F         call 0x1f3d:0x4e
007bb0  FF7610             push word [bp+0x10]
007bb3  FF760E             push word [bp+0xe]
007bb6  B84400             mov ax,0x44
007bb9  50                 push ax
007bba  B86400             mov ax,0x64
007bbd  50                 push ax
007bbe  9A4E003D1F         call 0x1f3d:0x4e
007bc3  FF7614             push word [bp+0x14]
007bc6  FF7612             push word [bp+0x12]
007bc9  B84400             mov ax,0x44
007bcc  50                 push ax
007bcd  B87300             mov ax,0x73
007bd0  50                 push ax
007bd1  9A4E003D1F         call 0x1f3d:0x4e
007bd6  FF7618             push word [bp+0x18]
007bd9  FF7616             push word [bp+0x16]
007bdc  B84400             mov ax,0x44
007bdf  50                 push ax
007be0  B87D00             mov ax,0x7d
007be3  50                 push ax
007be4  9A4E003D1F         call 0x1f3d:0x4e
007be9  9A03000626         call 0x2606:0x3
007bee  8846EF             mov [bp-0x11],al
007bf1  807EEF1B           cmp byte [bp-0x11],0x1b
007bf5  7404               jz 0x7bfb
007bf7  C646EF20           mov byte [bp-0x11],0x20
007bfb  FF76F8             push word [bp-0x8]
007bfe  FF76F6             push word [bp-0xa]
007c01  FF76F4             push word [bp-0xc]
007c04  9ABC370000         call 0x0:0x37bc
007c09  83C406             add sp,byte +0x6
007c0c  FF76FC             push word [bp-0x4]
007c0f  FF76FA             push word [bp-0x6]
007c12  9A70380000         call 0x0:0x3870
007c17  83C404             add sp,byte +0x4
007c1a  56                 push si
007c1b  9A0800FF1C         call 0x1cff:0x8
007c20  FF76F0             push word [bp-0x10]
007c23  FF76F2             push word [bp-0xe]
007c26  9A0C00791D         call 0x1d79:0xc
007c2b  803EAF0300         cmp byte [0x3af],0x0
007c30  7430               jz 0x7c62
007c32  33C0               xor ax,ax
007c34  50                 push ax
007c35  FF366057           push word [0x5760]
007c39  FF365E57           push word [0x575e]
007c3d  B84100             mov ax,0x41
007c40  50                 push ax
007c41  B83C00             mov ax,0x3c
007c44  50                 push ax
007c45  9A7B3B0000         call 0x0:0x3b7b
007c4a  83C40A             add sp,byte +0xa
007c4d  FF366057           push word [0x5760]
007c51  FF365E57           push word [0x575e]
007c55  9ADB02AC25         call 0x25ac:0x2db
007c5a  83C404             add sp,byte +0x4
007c5d  C606AF0300         mov byte [0x3af],0x0
007c62  807EFF00           cmp byte [bp-0x1],0x0
007c66  7405               jz 0x7c6d
007c68  9A85065F0B         call 0xb5f:0x685
007c6d  8A46EF             mov al,[bp-0x11]
007c70  EB00               jmp short 0x7c72
007c72  5F                 pop di
007c73  5E                 pop si
007c74  8BE5               mov sp,bp
007c76  5D                 pop bp
007c77  CB                 retf
007c78  50                 push ax
007c79  53                 push bx
007c7a  51                 push cx
007c7b  52                 push dx
007c7c  06                 push es
007c7d  1E                 push ds
007c7e  56                 push si
007c7f  57                 push di
007c80  55                 push bp
007c81  BD3427             mov bp,0x2734
007c84  8EDD               mov ds,bp
007c86  8BEC               mov bp,sp
007c88  83EC34             sub sp,byte +0x34
007c8b  C746FA0000         mov word [bp-0x6],0x0
007c90  C746F80000         mov word [bp-0x8],0x0
007c95  8B4610             mov ax,[bp+0x10]
007c98  B108               mov cl,0x8
007c9a  D3E8               shr ax,cl
007c9c  24FF               and al,0xff
007c9e  8846F7             mov [bp-0x9],al
007ca1  8B4610             mov ax,[bp+0x10]
007ca4  B10F               mov cl,0xf
007ca6  D3E8               shr ax,cl
007ca8  2401               and al,0x1
007caa  A25657             mov [0x5756],al
007cad  8A4602             mov al,[bp+0x2]
007cb0  24FF               and al,0xff
007cb2  A25A57             mov [0x575a],al
007cb5  8A4610             mov al,[bp+0x10]
007cb8  24FF               and al,0xff
007cba  A25757             mov [0x5757],al
007cbd  8A46F7             mov al,[bp-0x9]
007cc0  2401               and al,0x1
007cc2  A26257             mov [0x5762],al
007cc5  8A46F7             mov al,[bp-0x9]
007cc8  D0E8               shr al,1
007cca  2403               and al,0x3
007ccc  A25C57             mov [0x575c],al
007ccf  8A46F7             mov al,[bp-0x9]
007cd2  2408               and al,0x8
007cd4  A25857             mov [0x5758],al
007cd7  8A46F7             mov al,[bp-0x9]
007cda  2410               and al,0x10
007cdc  A25957             mov [0x5759],al
007cdf  8A46F7             mov al,[bp-0x9]
007ce2  2420               and al,0x20
007ce4  A25B57             mov [0x575b],al
007ce7  BA0100             mov dx,0x1
007cea  B8A086             mov ax,0x86a0
007ced  52                 push dx
007cee  50                 push ax
007cef  9A18005226         call 0x2652:0x18
007cf4  99                 cwd
007cf5  52                 push dx
007cf6  50                 push ax
007cf7  9A81250000         call 0x0:0x2581
007cfc  05A086             add ax,0x86a0
007cff  83D201             adc dx,byte +0x1
007d02  8956FE             mov [bp-0x2],dx
007d05  8946FC             mov [bp-0x4],ax
007d08  803E5A570C         cmp byte [0x575a],0xc
007d0d  753C               jnz 0x7d4b
007d0f  FF06B003           inc word [0x3b0]
007d13  A1B003             mov ax,[0x3b0]
007d16  BB0600             mov bx,0x6
007d19  99                 cwd
007d1a  F7FB               idiv bx
007d1c  8916B003           mov [0x3b0],dx
007d20  833EB00305         cmp word [0x3b0],byte +0x5
007d25  7424               jz 0x7d4b
007d27  EB00               jmp short 0x7d29
007d29  8B56FA             mov dx,[bp-0x6]
007d2c  8B46F8             mov ax,[bp-0x8]
007d2f  8346F801           add word [bp-0x8],byte +0x1
007d33  8356FA00           adc word [bp-0x6],byte +0x0
007d37  3B56FE             cmp dx,[bp-0x2]
007d3a  72ED               jc 0x7d29
007d3c  7505               jnz 0x7d43
007d3e  3B46FC             cmp ax,[bp-0x4]
007d41  72E6               jc 0x7d29
007d43  C746100100         mov word [bp+0x10],0x1
007d48  E9EA00             jmp 0x7e35
007d4b  C706B0030000       mov word [0x3b0],0x0
007d51  8C5EDC             mov [bp-0x24],ds
007d54  C746DAB203         mov word [bp-0x26],0x3b2
007d59  8C5ED8             mov [bp-0x28],ds
007d5c  C746D6C503         mov word [bp-0x2a],0x3c5
007d61  8CDB               mov bx,ds
007d63  8EC3               mov es,bx
007d65  BBC503             mov bx,0x3c5
007d68  8C46D4             mov [bp-0x2c],es
007d6b  895ED2             mov [bp-0x2e],bx
007d6e  8C46D0             mov [bp-0x30],es
007d71  895ECE             mov [bp-0x32],bx
007d74  A05A57             mov al,[0x575a]
007d77  B400               mov ah,0x0
007d79  0BC0               or ax,ax
007d7b  740C               jz 0x7d89
007d7d  3D0200             cmp ax,0x2
007d80  7421               jz 0x7da3
007d82  3D0900             cmp ax,0x9
007d85  7426               jz 0x7dad
007d87  EB36               jmp short 0x7dbf
007d89  8C5ED0             mov [bp-0x30],ds
007d8c  C746CEC603         mov word [bp-0x32],0x3c6
007d91  8C5ED4             mov [bp-0x2c],ds
007d94  C746D2D803         mov word [bp-0x2e],0x3d8
007d99  8C5ED8             mov [bp-0x28],ds
007d9c  C746D6EC03         mov word [bp-0x2a],0x3ec
007da1  EB4B               jmp short 0x7dee
007da3  8C5ED4             mov [bp-0x2c],ds
007da6  C746D2FF03         mov word [bp-0x2e],0x3ff
007dab  EB41               jmp short 0x7dee
007dad  8C5ED0             mov [bp-0x30],ds
007db0  C746CE1704         mov word [bp-0x32],0x417
007db5  8C5ED4             mov [bp-0x2c],ds
007db8  C746D22C04         mov word [bp-0x2e],0x42c
007dbd  EB2F               jmp short 0x7dee
007dbf  8C5ED4             mov [bp-0x2c],ds
007dc2  C746D23C04         mov word [bp-0x2e],0x43c
007dc7  A05A57             mov al,[0x575a]
007dca  B400               mov ah,0x0
007dcc  50                 push ax
007dcd  1E                 push ds
007dce  B84D04             mov ax,0x44d
007dd1  50                 push ax
007dd2  16                 push ss
007dd3  8D46DE             lea ax,[bp-0x22]
007dd6  50                 push ax
007dd7  9A3A009726         call 0x2697:0x3a
007ddc  83C40A             add sp,byte +0xa
007ddf  8CD3               mov bx,ss
007de1  8EC3               mov es,bx
007de3  8D5EDE             lea bx,[bp-0x22]
007de6  8C46D8             mov [bp-0x28],es
007de9  895ED6             mov [bp-0x2a],bx
007dec  EB00               jmp short 0x7dee
007dee  FF76DC             push word [bp-0x24]
007df1  FF76DA             push word [bp-0x26]
007df4  1E                 push ds
007df5  B86304             mov ax,0x463
007df8  50                 push ax
007df9  FF76D8             push word [bp-0x28]
007dfc  FF76D6             push word [bp-0x2a]
007dff  FF76D4             push word [bp-0x2c]
007e02  FF76D2             push word [bp-0x2e]
007e05  FF76D0             push word [bp-0x30]
007e08  FF76CE             push word [bp-0x32]
007e0b  0E                 push cs
007e0c  E882FC             call 0x7a91
007e0f  83C414             add sp,byte +0x14
007e12  8846CD             mov [bp-0x33],al
007e15  8A46CD             mov al,[bp-0x33]
007e18  98                 cbw
007e19  3D1B00             cmp ax,0x1b
007e1c  740E               jz 0x7e2c
007e1e  3D2000             cmp ax,0x20
007e21  7402               jz 0x7e25
007e23  EB0E               jmp short 0x7e33
007e25  C746100100         mov word [bp+0x10],0x1
007e2a  EB09               jmp short 0x7e35
007e2c  C746100300         mov word [bp+0x10],0x3
007e31  EB02               jmp short 0x7e35
007e33  EB00               jmp short 0x7e35
007e35  8BE5               mov sp,bp
007e37  5D                 pop bp
007e38  5F                 pop di
007e39  5E                 pop si
007e3a  1F                 pop ds
007e3b  07                 pop es
007e3c  5A                 pop dx
007e3d  59                 pop cx
007e3e  5B                 pop bx
007e3f  58                 pop ax
007e40  CF                 iret
007e41  B82400             mov ax,0x24
007e44  50                 push ax
007e45  9A0F003026         call 0x2630:0xf
007e4a  44                 inc sp
007e4b  44                 inc sp
007e4c  89165457           mov [0x5754],dx
007e50  A35257             mov [0x5752],ax
007e53  0E                 push cs
007e54  B8E801             mov ax,0x1e8
007e57  50                 push ax
007e58  B82400             mov ax,0x24
007e5b  50                 push ax
007e5c  9A21003026         call 0x2630:0x21
007e61  83C406             add sp,byte +0x6
007e64  CB                 retf
007e65  FF365457           push word [0x5754]
007e69  FF365257           push word [0x5752]
007e6d  B82400             mov ax,0x24
