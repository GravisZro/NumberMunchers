013c80  5E                 pop si
013c81  8BE5               mov sp,bp
013c83  5D                 pop bp
013c84  CB                 retf
013c85  55                 push bp
013c86  8BEC               mov bp,sp
013c88  83EC06             sub sp,byte +0x6
013c8b  B000               mov al,0x0
013c8d  50                 push ax
013c8e  B80001             mov ax,0x100
013c91  50                 push ax
013c92  FF7608             push word [bp+0x8]
013c95  FF7606             push word [bp+0x6]
013c98  9A08000325         call 0x2503:0x8
013c9d  83C408             add sp,byte +0x8
013ca0  FF760C             push word [bp+0xc]
013ca3  FF760A             push word [bp+0xa]
013ca6  9A0C00F924         call 0x24f9:0xc
013cab  83C404             add sp,byte +0x4
013cae  0BC0               or ax,ax
013cb0  751D               jnz 0x13ccf
013cb2  B04C               mov al,0x4c
013cb4  50                 push ax
013cb5  B85E00             mov ax,0x5e
013cb8  50                 push ax
013cb9  8B5608             mov dx,[bp+0x8]
013cbc  8B4606             mov ax,[bp+0x6]
013cbf  052000             add ax,0x20
013cc2  52                 push dx
013cc3  50                 push ax
013cc4  9A08000325         call 0x2503:0x8
013cc9  83C408             add sp,byte +0x8
013ccc  E97300             jmp 0x13d42
013ccf  C746FC0000         mov word [bp-0x4],0x0
013cd4  C746FA0000         mov word [bp-0x6],0x0
013cd9  EB57               jmp short 0x3d32
013cdb  807EFF2D           cmp byte [bp-0x1],0x2d
013cdf  7540               jnz 0x13d21
013ce1  C45E0A             les bx,[bp+0xa]
013ce4  035EFC             add bx,[bp-0x4]
013ce7  268A4701           mov al,[es:bx+0x1]
013ceb  3A46FF             cmp al,[bp-0x1]
013cee  7631               jna 0x13d21
013cf0  C45E0A             les bx,[bp+0xa]
013cf3  035EFC             add bx,[bp-0x4]
013cf6  4B                 dec bx
013cf7  268A07             mov al,[es:bx]
013cfa  B400               mov ah,0x0
013cfc  8946FA             mov [bp-0x6],ax
013cff  EB0D               jmp short 0x3d0e
013d01  C45E06             les bx,[bp+0x6]
013d04  035EFA             add bx,[bp-0x6]
013d07  26C6074C           mov byte [es:bx],0x4c
013d0b  FF46FA             inc word [bp-0x6]
013d0e  C45E0A             les bx,[bp+0xa]
013d11  035EFC             add bx,[bp-0x4]
013d14  268A4701           mov al,[es:bx+0x1]
013d18  B400               mov ah,0x0
013d1a  3B46FA             cmp ax,[bp-0x6]
013d1d  7DE2               jnl 0x13d01
013d1f  EB0E               jmp short 0x3d2f
013d21  8A46FF             mov al,[bp-0x1]
013d24  B400               mov ah,0x0
013d26  C45E06             les bx,[bp+0x6]
013d29  03D8               add bx,ax
013d2b  26C6074C           mov byte [es:bx],0x4c
013d2f  FF46FC             inc word [bp-0x4]
013d32  C45E0A             les bx,[bp+0xa]
013d35  035EFC             add bx,[bp-0x4]
013d38  268A07             mov al,[es:bx]
013d3b  8846FF             mov [bp-0x1],al
013d3e  0AC0               or al,al
013d40  7599               jnz 0x13cdb
013d42  C746FC0000         mov word [bp-0x4],0x0
013d47  EB11               jmp short 0x3d5a
013d49  8A46FF             mov al,[bp-0x1]
013d4c  B400               mov ah,0x0
013d4e  C45E06             les bx,[bp+0x6]
013d51  03D8               add bx,ax
013d53  26C60745           mov byte [es:bx],0x45
013d57  FF46FC             inc word [bp-0x4]
013d5a  C45E0E             les bx,[bp+0xe]
013d5d  035EFC             add bx,[bp-0x4]
013d60  268A07             mov al,[es:bx]
013d63  8846FF             mov [bp-0x1],al
013d66  0AC0               or al,al
013d68  75DF               jnz 0x13d49
013d6a  8BE5               mov sp,bp
013d6c  5D                 pop bp
013d6d  CB                 retf
013d6e  55                 push bp
013d6f  8BEC               mov bp,sp
013d71  83EC18             sub sp,byte +0x18
013d74  C646FE00           mov byte [bp-0x2],0x0
013d78  C606980801         mov byte [0x898],0x1
013d7d  9A06035F0B         call 0xb5f:0x306
013d82  8846FF             mov [bp-0x1],al
013d85  8B4608             mov ax,[bp+0x8]
013d88  03460C             add ax,[bp+0xc]
013d8b  50                 push ax
013d8c  8B4606             mov ax,[bp+0x6]
013d8f  03460A             add ax,[bp+0xa]
013d92  50                 push ax
013d93  FF7608             push word [bp+0x8]
013d96  FF7606             push word [bp+0x6]
013d99  9A4A3B0000         call 0x0:0x3b4a
013d9e  83C408             add sp,byte +0x8
013da1  8946FC             mov [bp-0x4],ax
013da4  8B46FC             mov ax,[bp-0x4]
013da7  33D2               xor dx,dx
013da9  52                 push dx
013daa  50                 push ax
013dab  9A03024524         call 0x2445:0x203
013db0  83C404             add sp,byte +0x4
013db3  8956EA             mov [bp-0x16],dx
013db6  8946E8             mov [bp-0x18],ax
013db9  0BD0               or dx,ax
013dbb  751C               jnz 0x13dd9
013dbd  9AB8340000         call 0x0:0x34b8
013dc2  1E                 push ds
013dc3  B88A19             mov ax,0x198a
013dc6  50                 push ax
013dc7  9A04004225         call 0x2542:0x4
013dcc  83C404             add sp,byte +0x4
013dcf  33C0               xor ax,ax
013dd1  50                 push ax
013dd2  9A2F06C90B         call 0xbc9:0x62f
013dd7  44                 inc sp
013dd8  44                 inc sp
013dd9  FF76EA             push word [bp-0x16]
013ddc  FF76E8             push word [bp-0x18]
013ddf  8B4608             mov ax,[bp+0x8]
013de2  03460C             add ax,[bp+0xc]
013de5  50                 push ax
013de6  8B4606             mov ax,[bp+0x6]
013de9  03460A             add ax,[bp+0xa]
013dec  50                 push ax
013ded  FF7608             push word [bp+0x8]
013df0  FF7606             push word [bp+0x6]
013df3  9ACB460000         call 0x0:0x46cb
013df8  83C40C             add sp,byte +0xc
013dfb  B80400             mov ax,0x4
013dfe  50                 push ax
013dff  FF76EA             push word [bp-0x16]
013e02  FF76E8             push word [bp-0x18]
013e05  FF7608             push word [bp+0x8]
013e08  FF7606             push word [bp+0x6]
013e0b  9A7B3B0000         call 0x0:0x3b7b
013e10  83C40A             add sp,byte +0xa
013e13  C746EC0000         mov word [bp-0x14],0x0
013e18  EB2E               jmp short 0x3e48
013e1a  16                 push ss
013e1b  8D46EE             lea ax,[bp-0x12]
013e1e  50                 push ax
013e1f  B8FFFF             mov ax,0xffff
013e22  50                 push ax
013e23  9A9B025F0B         call 0xb5f:0x29b
013e28  83C406             add sp,byte +0x6
013e2b  837EEE00           cmp word [bp-0x12],byte +0x0
013e2f  7409               jz 0x13e3a
013e31  B001               mov al,0x1
013e33  8846FE             mov [bp-0x2],al
013e36  B400               mov ah,0x0
013e38  EB0B               jmp short 0x3e45
013e3a  B83200             mov ax,0x32
013e3d  50                 push ax
013e3e  9A02001726         call 0x2617:0x2
013e43  44                 inc sp
013e44  44                 inc sp
013e45  FF46EC             inc word [bp-0x14]
013e48  837EEC03           cmp word [bp-0x14],byte +0x3
013e4c  7D06               jnl 0x13e54
013e4e  807EFE00           cmp byte [bp-0x2],0x0
013e52  74C6               jz 0x13e1a
013e54  33C0               xor ax,ax
013e56  50                 push ax
013e57  FF76EA             push word [bp-0x16]
013e5a  FF76E8             push word [bp-0x18]
013e5d  FF7608             push word [bp+0x8]
013e60  FF7606             push word [bp+0x6]
013e63  9A7B3B0000         call 0x0:0x3b7b
013e68  83C40A             add sp,byte +0xa
013e6b  C746EC0000         mov word [bp-0x14],0x0
013e70  EB2E               jmp short 0x3ea0
013e72  16                 push ss
013e73  8D46EE             lea ax,[bp-0x12]
013e76  50                 push ax
013e77  B8FFFF             mov ax,0xffff
013e7a  50                 push ax
013e7b  9A9B025F0B         call 0xb5f:0x29b
013e80  83C406             add sp,byte +0x6
013e83  837EEE00           cmp word [bp-0x12],byte +0x0
013e87  7409               jz 0x13e92
013e89  B001               mov al,0x1
013e8b  8846FE             mov [bp-0x2],al
013e8e  B400               mov ah,0x0
013e90  EB0B               jmp short 0x3e9d
013e92  B83200             mov ax,0x32
013e95  50                 push ax
013e96  9A02001726         call 0x2617:0x2
013e9b  44                 inc sp
013e9c  44                 inc sp
013e9d  FF46EC             inc word [bp-0x14]
013ea0  837EEC03           cmp word [bp-0x14],byte +0x3
013ea4  7D06               jnl 0x13eac
013ea6  807EFE00           cmp byte [bp-0x2],0x0
013eaa  74C6               jz 0x13e72
013eac  807EFE00           cmp byte [bp-0x2],0x0
013eb0  7503               jnz 0x13eb5
013eb2  E946FF             jmp 0x13dfb
013eb5  C606980800         mov byte [0x898],0x0
013eba  807EFF00           cmp byte [bp-0x1],0x0
013ebe  7405               jz 0x13ec5
013ec0  9A85065F0B         call 0xb5f:0x685
013ec5  817EF0FD00         cmp word [bp-0x10],0xfd
013eca  7506               jnz 0x13ed2
013ecc  B00D               mov al,0xd
013ece  EB0E               jmp short 0x3ede
013ed0  EB0C               jmp short 0x3ede
013ed2  FF76F0             push word [bp-0x10]
013ed5  9ABB035F0B         call 0xb5f:0x3bb
013eda  44                 inc sp
013edb  44                 inc sp
013edc  EB00               jmp short 0x3ede
013ede  8BE5               mov sp,bp
013ee0  5D                 pop bp
013ee1  CB                 retf
013ee2  55                 push bp
013ee3  8BEC               mov bp,sp
013ee5  81EC6801           sub sp,0x168
013ee9  56                 push si
013eea  57                 push di
013eeb  A0BE61             mov al,[0x61be]
013eee  B400               mov ah,0x0
013ef0  8BD8               mov bx,ax
013ef2  8A878204           mov al,[bx+0x482]
013ef6  98                 cbw
013ef7  50                 push ax
013ef8  33C0               xor ax,ax
013efa  50                 push ax
013efb  9A0C00791D         call 0x1d79:0xc
013f00  1E                 push ds
013f01  B8A419             mov ax,0x19a4
013f04  50                 push ax
013f05  9A240C7E0A         call 0xa7e:0xc24
013f0a  83C404             add sp,byte +0x4
013f0d  8BF8               mov di,ax
013f0f  9A50077E0A         call 0xa7e:0x750
013f14  898698FE           mov [bp-0x168],ax
013f18  9A0B007E0A         call 0xa7e:0xb
013f1d  8BF0               mov si,ax
013f1f  C45E06             les bx,[bp+0x6]
013f22  26FF770A           push word [es:bx+0xa]
013f26  26FF7708           push word [es:bx+0x8]
013f2a  C45E06             les bx,[bp+0x6]
013f2d  26FF770E           push word [es:bx+0xe]
013f31  26FF770C           push word [es:bx+0xc]
013f35  16                 push ss
013f36  8D86F8FE           lea ax,[bp-0x108]
013f3a  50                 push ax
013f3b  0E                 push cs
013f3c  E846FD             call 0x13c85
013f3f  83C40C             add sp,byte +0xc
013f42  C45E06             les bx,[bp+0x6]
013f45  26F6471480         test byte [es:bx+0x14],0x80
013f4a  741B               jz 0x13f67
013f4c  C45E06             les bx,[bp+0x6]
013f4f  26FF7712           push word [es:bx+0x12]
013f53  26FF7710           push word [es:bx+0x10]
013f57  16                 push ss
013f58  8D86A4FE           lea ax,[bp-0x15c]
013f5c  50                 push ax
013f5d  9A0900FE24         call 0x24fe:0x9
013f62  83C408             add sp,byte +0x8
013f65  EB10               jmp short 0x3f77
013f67  B000               mov al,0x0
013f69  C45E06             les bx,[bp+0x6]
013f6c  26C45F10           les bx,[es:bx+0x10]
013f70  268807             mov [es:bx],al
013f73  8886A4FE           mov [bp-0x15c],al
013f77  C45E06             les bx,[bp+0x6]
013f7a  268B4704           mov ax,[es:bx+0x4]
013f7e  48                 dec ax
013f7f  8986A2FE           mov [bp-0x15e],ax
013f83  C45E06             les bx,[bp+0x6]
013f86  268B07             mov ax,[es:bx]
013f89  8946FA             mov [bp-0x6],ax
013f8c  8B86A2FE           mov ax,[bp-0x15e]
013f90  F7E7               mul di
013f92  C45E06             les bx,[bp+0x6]
013f95  268B17             mov dx,[es:bx]
013f98  03D7               add dx,di
013f9a  03C2               add ax,dx
013f9c  8946FE             mov [bp-0x2],ax
013f9f  C45E06             les bx,[bp+0x6]
013fa2  268B4702           mov ax,[es:bx+0x2]
013fa6  8946F8             mov [bp-0x8],ax
013fa9  C45E06             les bx,[bp+0x6]
013fac  268B4702           mov ax,[es:bx+0x2]
013fb0  038698FE           add ax,[bp-0x168]
013fb4  48                 dec ax
013fb5  8946FC             mov [bp-0x4],ax
013fb8  FF76FC             push word [bp-0x4]
013fbb  FF76FE             push word [bp-0x2]
013fbe  FF76F8             push word [bp-0x8]
013fc1  FF76FA             push word [bp-0x6]
013fc4  9A4B007E0A         call 0xa7e:0x4b
013fc9  83C408             add sp,byte +0x8
013fcc  16                 push ss
013fcd  8D86A4FE           lea ax,[bp-0x15c]
013fd1  50                 push ax
013fd2  9A0C00F924         call 0x24f9:0xc
013fd7  83C404             add sp,byte +0x4
013fda  89869CFE           mov [bp-0x164],ax
013fde  16                 push ss
013fdf  8D86A4FE           lea ax,[bp-0x15c]
013fe3  50                 push ax
013fe4  C45E06             les bx,[bp+0x6]
013fe7  26FF37             push word [es:bx]
013fea  C45E06             les bx,[bp+0x6]
013fed  268B4702           mov ax,[es:bx+0x2]
013ff1  03C6               add ax,si
013ff3  50                 push ax
013ff4  9A4E003D1F         call 0x1f3d:0x4e
013ff9  C6869BFE00         mov byte [bp-0x165],0x0
013ffe  E9BD01             jmp 0x141be
014001  16                 push ss
014002  8D86A4FE           lea ax,[bp-0x15c]
014006  50                 push ax
014007  9A240C7E0A         call 0xa7e:0xc24
01400c  83C404             add sp,byte +0x4
01400f  C45E06             les bx,[bp+0x6]
014012  260307             add ax,[es:bx]
014015  89869EFE           mov [bp-0x162],ax
014019  C45E06             les bx,[bp+0x6]
01401c  268B4702           mov ax,[es:bx+0x2]
014020  03C6               add ax,si
014022  8986A0FE           mov [bp-0x160],ax
014026  B80200             mov ax,0x2
014029  50                 push ax
01402a  57                 push di
01402b  FFB6A0FE           push word [bp-0x160]
01402f  FFB69EFE           push word [bp-0x162]
014033  0E                 push cs
014034  E837FD             call 0x13d6e
014037  83C408             add sp,byte +0x8
01403a  88869BFE           mov [bp-0x165],al
01403e  80BE9BFE1B         cmp byte [bp-0x165],0x1b
014043  7414               jz 0x14059
014045  8A869BFE           mov al,[bp-0x165]
014049  B400               mov ah,0x0
01404b  8BD8               mov bx,ax
01404d  8D86F8FE           lea ax,[bp-0x108]
014051  03D8               add bx,ax
014053  36803F45           cmp byte [ss:bx],0x45
014057  7503               jnz 0x1405c
014059  E97C01             jmp 0x141d8
01405c  80BE9BFE0D         cmp byte [bp-0x165],0xd
014061  7510               jnz 0x14073
014063  C45E06             les bx,[bp+0x6]
014066  268B4706           mov ax,[es:bx+0x6]
01406a  3B869CFE           cmp ax,[bp-0x164]
01406e  7F03               jg 0x14073
014070  E92801             jmp 0x1419b
014073  8A869BFE           mov al,[bp-0x165]
014077  B400               mov ah,0x0
014079  3D0800             cmp ax,0x8
01407c  740D               jz 0x1408b
01407e  3DC700             cmp ax,0xc7
014081  745E               jz 0x140e1
014083  3DCB00             cmp ax,0xcb
014086  7403               jz 0x1408b
014088  E98200             jmp 0x1410d
01408b  83BE9CFE00         cmp word [bp-0x164],byte +0x0
014090  7E4C               jng 0x140de
014092  FF8E9CFE           dec word [bp-0x164]
014096  C45E06             les bx,[bp+0x6]
014099  26F6471480         test byte [es:bx+0x14],0x80
01409e  750F               jnz 0x140af
0140a0  C45E06             les bx,[bp+0x6]
0140a3  26C45F10           les bx,[es:bx+0x10]
0140a7  039E9CFE           add bx,[bp-0x164]
0140ab  26C60700           mov byte [es:bx],0x0
0140af  8D9EA4FE           lea bx,[bp-0x15c]
0140b3  039E9CFE           add bx,[bp-0x164]
0140b7  36C60700           mov byte [ss:bx],0x0
0140bb  FF76FC             push word [bp-0x4]
0140be  FF76FE             push word [bp-0x2]
0140c1  FF76F8             push word [bp-0x8]
0140c4  16                 push ss
0140c5  8D86A4FE           lea ax,[bp-0x15c]
0140c9  50                 push ax
0140ca  9A240C7E0A         call 0xa7e:0xc24
0140cf  83C404             add sp,byte +0x4
0140d2  0346FA             add ax,[bp-0x6]
0140d5  50                 push ax
0140d6  9A4B007E0A         call 0xa7e:0x4b
0140db  83C408             add sp,byte +0x8
0140de  E9B800             jmp 0x14199
0140e1  C7869CFE0000       mov word [bp-0x164],0x0
0140e7  FF76FC             push word [bp-0x4]
0140ea  FF76FE             push word [bp-0x2]
0140ed  FF76F8             push word [bp-0x8]
0140f0  FF76FA             push word [bp-0x6]
0140f3  9A4B007E0A         call 0xa7e:0x4b
0140f8  83C408             add sp,byte +0x8
0140fb  C45E06             les bx,[bp+0x6]
0140fe  268B07             mov ax,[es:bx]
014101  89869EFE           mov [bp-0x162],ax
014105  C686A4FE00         mov byte [bp-0x15c],0x0
01410a  E98C00             jmp 0x14199
01410d  8A869BFE           mov al,[bp-0x165]
014111  B400               mov ah,0x0
014113  8BD8               mov bx,ax
014115  8D86F8FE           lea ax,[bp-0x108]
014119  03D8               add bx,ax
01411b  36803F4C           cmp byte [ss:bx],0x4c
01411f  7576               jnz 0x14197
014121  8B869CFE           mov ax,[bp-0x164]
014125  3B86A2FE           cmp ax,[bp-0x15e]
014129  7F6C               jg 0x14197
01412b  C45E06             les bx,[bp+0x6]
01412e  26F6471480         test byte [es:bx+0x14],0x80
014133  7411               jz 0x14146
014135  8A869BFE           mov al,[bp-0x165]
014139  8D9EA4FE           lea bx,[bp-0x15c]
01413d  039E9CFE           add bx,[bp-0x164]
014141  368807             mov [ss:bx],al
014144  EB24               jmp short 0x416a
014146  8A869BFE           mov al,[bp-0x165]
01414a  C45E06             les bx,[bp+0x6]
01414d  26C45F10           les bx,[es:bx+0x10]
014151  039E9CFE           add bx,[bp-0x164]
014155  268807             mov [es:bx],al
014158  C45E06             les bx,[bp+0x6]
01415b  268A4714           mov al,[es:bx+0x14]
01415f  8D9EA4FE           lea bx,[bp-0x15c]
014163  039E9CFE           add bx,[bp-0x164]
014167  368807             mov [ss:bx],al
01416a  8D9EA5FE           lea bx,[bp-0x15b]
01416e  039E9CFE           add bx,[bp-0x164]
014172  36C60700           mov byte [ss:bx],0x0
014176  16                 push ss
014177  8D86A4FE           lea ax,[bp-0x15c]
01417b  03869CFE           add ax,[bp-0x164]
01417f  50                 push ax
014180  FFB69EFE           push word [bp-0x162]
014184  C45E06             les bx,[bp+0x6]
014187  268B4702           mov ax,[es:bx+0x2]
01418b  03C6               add ax,si
01418d  50                 push ax
01418e  9A4E003D1F         call 0x1f3d:0x4e
014193  FF869CFE           inc word [bp-0x164]
014197  EB00               jmp short 0x4199
014199  EB23               jmp short 0x41be
01419b  C45E06             les bx,[bp+0x6]
01419e  26F6471480         test byte [es:bx+0x14],0x80
0141a3  7419               jz 0x141be
0141a5  16                 push ss
0141a6  8D86A4FE           lea ax,[bp-0x15c]
0141aa  50                 push ax
0141ab  C45E06             les bx,[bp+0x6]
0141ae  26FF7712           push word [es:bx+0x12]
0141b2  26FF7710           push word [es:bx+0x10]
0141b6  9A0900FE24         call 0x24fe:0x9
0141bb  83C408             add sp,byte +0x8
0141be  80BE9BFE0D         cmp byte [bp-0x165],0xd
0141c3  7403               jz 0x141c8
0141c5  E939FE             jmp 0x14001
0141c8  C45E06             les bx,[bp+0x6]
0141cb  268B4706           mov ax,[es:bx+0x6]
0141cf  3B869CFE           cmp ax,[bp-0x164]
0141d3  7E03               jng 0x141d8
0141d5  E929FE             jmp 0x14001
0141d8  8A869BFE           mov al,[bp-0x165]
0141dc  EB00               jmp short 0x41de
0141de  5F                 pop di
0141df  5E                 pop si
