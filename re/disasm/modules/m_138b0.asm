0138b0  50                 push ax
0138b1  9A14055216         call 0x1652:0x514
0138b6  8BE5               mov sp,bp
0138b8  5D                 pop bp
0138b9  CB                 retf
0138ba  55                 push bp
0138bb  8BEC               mov bp,sp
0138bd  83EC08             sub sp,byte +0x8
0138c0  FF760C             push word [bp+0xc]
0138c3  FF760E             push word [bp+0xe]
0138c6  FF7610             push word [bp+0x10]
0138c9  9A6B00D919         call 0x19d9:0x6b
0138ce  059000             add ax,0x90
0138d1  83D200             adc dx,byte +0x0
0138d4  8956FA             mov [bp-0x6],dx
0138d7  8946F8             mov [bp-0x8],ax
0138da  FF76FA             push word [bp-0x6]
0138dd  FF76F8             push word [bp-0x8]
0138e0  9A03024524         call 0x2445:0x203
0138e5  83C404             add sp,byte +0x4
0138e8  8956FE             mov [bp-0x2],dx
0138eb  8946FC             mov [bp-0x4],ax
0138ee  0BD0               or dx,ax
0138f0  7505               jnz 0x138f7
0138f2  B8E6FF             mov ax,0xffe6
0138f5  EB20               jmp short 0x3917
0138f7  8B56FE             mov dx,[bp-0x2]
0138fa  42                 inc dx
0138fb  33C0               xor ax,ax
0138fd  8956FE             mov [bp-0x2],dx
013900  8946FC             mov [bp-0x4],ax
013903  8B56FE             mov dx,[bp-0x2]
013906  8B46FC             mov ax,[bp-0x4]
013909  C45E08             les bx,[bp+0x8]
01390c  26895702           mov [es:bx+0x2],dx
013910  268907             mov [es:bx],ax
013913  33C0               xor ax,ax
013915  EB00               jmp short 0x3917
013917  8BE5               mov sp,bp
013919  5D                 pop bp
01391a  CB                 retf
01391b  55                 push bp
01391c  8BEC               mov bp,sp
01391e  83EC04             sub sp,byte +0x4
013921  56                 push si
013922  57                 push di
013923  8B7608             mov si,[bp+0x8]
013926  4E                 dec si
013927  BF0800             mov di,0x8
01392a  8BD6               mov dx,si
01392c  8BC7               mov ax,di
01392e  8956FE             mov [bp-0x2],dx
013931  8946FC             mov [bp-0x4],ax
013934  FF76FE             push word [bp-0x2]
013937  FF76FC             push word [bp-0x4]
01393a  9ADB02AC25         call 0x25ac:0x2db
01393f  83C404             add sp,byte +0x4
013942  5F                 pop di
013943  5E                 pop si
013944  8BE5               mov sp,bp
013946  5D                 pop bp
013947  CB                 retf
013948  55                 push bp
013949  8BEC               mov bp,sp
01394b  83EC04             sub sp,byte +0x4
01394e  8B460C             mov ax,[bp+0xc]
013951  056400             add ax,0x64
013954  50                 push ax
013955  9A02004524         call 0x2445:0x2
01395a  44                 inc sp
01395b  44                 inc sp
01395c  8956FE             mov [bp-0x2],dx
01395f  8946FC             mov [bp-0x4],ax
013962  0BD0               or dx,ax
013964  7505               jnz 0x1396b
013966  B8E6FF             mov ax,0xffe6
013969  EB20               jmp short 0x398b
01396b  8B56FE             mov dx,[bp-0x2]
01396e  42                 inc dx
01396f  33C0               xor ax,ax
013971  8956FE             mov [bp-0x2],dx
013974  8946FC             mov [bp-0x4],ax
013977  8B56FE             mov dx,[bp-0x2]
01397a  8B46FC             mov ax,[bp-0x4]
01397d  C45E08             les bx,[bp+0x8]
013980  26895702           mov [es:bx+0x2],dx
013984  268907             mov [es:bx],ax
013987  33C0               xor ax,ax
013989  EB00               jmp short 0x398b
01398b  8BE5               mov sp,bp
01398d  5D                 pop bp
01398e  CB                 retf
01398f  55                 push bp
013990  8BEC               mov bp,sp
013992  83EC10             sub sp,byte +0x10
013995  56                 push si
013996  57                 push di
013997  16                 push ss
013998  8D46F4             lea ax,[bp-0xc]
01399b  50                 push ax
01399c  16                 push ss
01399d  8D46F6             lea ax,[bp-0xa]
0139a0  50                 push ax
0139a1  9AED029C1D         call 0x1d9c:0x2ed
0139a6  16                 push ss
0139a7  8D46F8             lea ax,[bp-0x8]
0139aa  50                 push ax
0139ab  16                 push ss
0139ac  8D46FA             lea ax,[bp-0x6]
0139af  50                 push ax
0139b0  9A80029C1D         call 0x1d9c:0x280
0139b5  9ACA360000         call 0x0:0x36ca
0139ba  8946F0             mov [bp-0x10],ax
0139bd  9AD5360000         call 0x0:0x36d5
0139c2  8946F2             mov [bp-0xe],ax
0139c5  9AB6009C1D         call 0x1d9c:0xb6
0139ca  8946FC             mov [bp-0x4],ax
0139cd  3D0800             cmp ax,0x8
0139d0  7412               jz 0x139e4
0139d2  8B7EF6             mov di,[bp-0xa]
0139d5  FF7608             push word [bp+0x8]
0139d8  FF7606             push word [bp+0x6]
0139db  9A8C00611F         call 0x1f61:0x8c
0139e0  8BF0               mov si,ax
0139e2  EB13               jmp short 0x39f7
0139e4  FF7608             push word [bp+0x8]
0139e7  FF7606             push word [bp+0x6]
0139ea  9A3D00611F         call 0x1f61:0x3d
0139ef  F766F6             mul word [bp-0xa]
0139f2  8BF8               mov di,ax
0139f4  8B76F4             mov si,[bp-0xc]
0139f7  8B46F2             mov ax,[bp-0xe]
0139fa  03C7               add ax,di
0139fc  50                 push ax
0139fd  8B46F0             mov ax,[bp-0x10]
013a00  03C6               add ax,si
013a02  50                 push ax
013a03  FF76F2             push word [bp-0xe]
013a06  FF76F0             push word [bp-0x10]
013a09  9AAC015F0B         call 0xb5f:0x1ac
013a0e  83C408             add sp,byte +0x8
013a11  8846FF             mov [bp-0x1],al
013a14  FF7608             push word [bp+0x8]
013a17  FF7606             push word [bp+0x6]
013a1a  FF76F0             push word [bp-0x10]
013a1d  8B46F2             mov ax,[bp-0xe]
013a20  0346F8             add ax,[bp-0x8]
013a23  50                 push ax
013a24  9A4E003D1F         call 0x1f3d:0x4e
013a29  837EFC08           cmp word [bp-0x4],byte +0x8
013a2d  7413               jz 0x13a42
013a2f  FF76F2             push word [bp-0xe]
013a32  8B46F0             mov ax,[bp-0x10]
013a35  03C6               add ax,si
013a37  50                 push ax
013a38  9A85360000         call 0x0:0x3685
013a3d  83C404             add sp,byte +0x4
013a40  EB17               jmp short 0x3a59
013a42  8B46F2             mov ax,[bp-0xe]
013a45  03C7               add ax,di
013a47  2B46F6             sub ax,[bp-0xa]
013a4a  50                 push ax
013a4b  8B46F0             mov ax,[bp-0x10]
013a4e  03C6               add ax,si
013a50  50                 push ax
013a51  9A85360000         call 0x0:0x3685
013a56  83C404             add sp,byte +0x4
013a59  807EFF00           cmp byte [bp-0x1],0x0
013a5d  7405               jz 0x13a64
013a5f  9A85065F0B         call 0xb5f:0x685
013a64  5F                 pop di
013a65  5E                 pop si
013a66  8BE5               mov sp,bp
013a68  5D                 pop bp
013a69  CB                 retf
013a6a  55                 push bp
013a6b  8BEC               mov bp,sp
013a6d  837E0801           cmp word [bp+0x8],byte +0x1
013a71  7577               jnz 0x13aea
013a73  8B4606             mov ax,[bp+0x6]
013a76  BA0C00             mov dx,0xc
013a79  F7E2               mul dx
013a7b  8BD8               mov bx,ax
013a7d  81C35A19           add bx,0x195a
013a81  8CD8               mov ax,ds
013a83  8EC0               mov es,ax
013a85  268B4708           mov ax,[es:bx+0x8]
013a89  260B470A           or ax,[es:bx+0xa]
013a8d  7558               jnz 0x13ae7
013a8f  8B4606             mov ax,[bp+0x6]
013a92  BA0C00             mov dx,0xc
013a95  F7E2               mul dx
013a97  8BD8               mov bx,ax
013a99  81C35A19           add bx,0x195a
013a9d  8CD8               mov ax,ds
013a9f  8EC0               mov es,ax
013aa1  26FF7702           push word [es:bx+0x2]
013aa5  26FF37             push word [es:bx]
013aa8  8B4606             mov ax,[bp+0x6]
013aab  BA0C00             mov dx,0xc
013aae  F7E2               mul dx
013ab0  8BD8               mov bx,ax
013ab2  81C35A19           add bx,0x195a
013ab6  8CD8               mov ax,ds
013ab8  8EC0               mov es,ax
013aba  26FF7706           push word [es:bx+0x6]
013abe  26FF7704           push word [es:bx+0x4]
013ac2  0E                 push cs
013ac3  E8A100             call 0x13b67
013ac6  90                 nop
013ac7  8BE5               mov sp,bp
013ac9  52                 push dx
013aca  50                 push ax
013acb  8B4606             mov ax,[bp+0x6]
013ace  BA0C00             mov dx,0xc
013ad1  F7E2               mul dx
013ad3  8BD8               mov bx,ax
013ad5  81C35A19           add bx,0x195a
013ad9  8CD8               mov ax,ds
013adb  8EC0               mov es,ax
013add  58                 pop ax
013ade  5A                 pop dx
013adf  2689570A           mov [es:bx+0xa],dx
013ae3  26894708           mov [es:bx+0x8],ax
013ae7  EB78               jmp short 0x3b61
013ae9  90                 nop
013aea  8B4606             mov ax,[bp+0x6]
013aed  BA0C00             mov dx,0xc
013af0  F7E2               mul dx
013af2  8BD8               mov bx,ax
013af4  81C35A19           add bx,0x195a
013af8  8CD8               mov ax,ds
013afa  8EC0               mov es,ax
013afc  268B4708           mov ax,[es:bx+0x8]
013b00  260B470A           or ax,[es:bx+0xa]
013b04  745B               jz 0x13b61
013b06  8B4606             mov ax,[bp+0x6]
013b09  BA0C00             mov dx,0xc
013b0c  F7E2               mul dx
013b0e  8BD8               mov bx,ax
013b10  81C35A19           add bx,0x195a
013b14  8CD8               mov ax,ds
013b16  8EC0               mov es,ax
013b18  26C41F             les bx,[es:bx]
013b1b  26FF37             push word [es:bx]
013b1e  9A0502FF1C         call 0x1cff:0x205
013b23  8B4606             mov ax,[bp+0x6]
013b26  BA0C00             mov dx,0xc
013b29  F7E2               mul dx
013b2b  8BD8               mov bx,ax
013b2d  81C35A19           add bx,0x195a
013b31  8CD8               mov ax,ds
013b33  8EC0               mov es,ax
013b35  26FF770A           push word [es:bx+0xa]
013b39  26FF7708           push word [es:bx+0x8]
013b3d  0E                 push cs
013b3e  E8DAFD             call 0x1391b
013b41  8BE5               mov sp,bp
013b43  8B4606             mov ax,[bp+0x6]
013b46  BA0C00             mov dx,0xc
013b49  F7E2               mul dx
013b4b  8BD8               mov bx,ax
013b4d  81C35A19           add bx,0x195a
013b51  8CD8               mov ax,ds
013b53  8EC0               mov es,ax
013b55  26C7470A0000       mov word [es:bx+0xa],0x0
013b5b  26C747080000       mov word [es:bx+0x8],0x0
013b61  B000               mov al,0x0
013b63  EB00               jmp short 0x3b65
013b65  5D                 pop bp
013b66  CB                 retf
013b67  55                 push bp
013b68  8BEC               mov bp,sp
013b6a  83EC08             sub sp,byte +0x8
013b6d  FF7608             push word [bp+0x8]
013b70  FF7606             push word [bp+0x6]
013b73  9A6100231D         call 0x1d23:0x61
013b78  8956FE             mov [bp-0x2],dx
013b7b  8946FC             mov [bp-0x4],ax
013b7e  FF76FE             push word [bp-0x2]
013b81  FF76FC             push word [bp-0x4]
013b84  16                 push ss
013b85  8D46F8             lea ax,[bp-0x8]
013b88  50                 push ax
013b89  B80100             mov ax,0x1
013b8c  50                 push ax
013b8d  0E                 push cs
013b8e  E8B7FD             call 0x13948
013b91  83C40A             add sp,byte +0xa
013b94  3DE6FF             cmp ax,0xffe6
013b97  752C               jnz 0x13bc5
013b99  1E                 push ds
013b9a  B87003             mov ax,0x370
013b9d  50                 push ax
013b9e  1E                 push ds
013b9f  B88619             mov ax,0x1986
013ba2  50                 push ax
013ba3  1E                 push ds
013ba4  B87319             mov ax,0x1973
013ba7  50                 push ax
013ba8  1E                 push ds
013ba9  B88303             mov ax,0x383
013bac  50                 push ax
013bad  1E                 push ds
013bae  B87219             mov ax,0x1972
013bb1  50                 push ax
013bb2  9A0100A907         call 0x7a9:0x1
013bb7  83C414             add sp,byte +0x14
013bba  B80B00             mov ax,0xb
013bbd  50                 push ax
013bbe  9A2F06C90B         call 0xbc9:0x62f
013bc3  44                 inc sp
013bc4  44                 inc sp
013bc5  FF7608             push word [bp+0x8]
013bc8  FF7606             push word [bp+0x6]
013bcb  FF76FA             push word [bp-0x6]
013bce  FF76F8             push word [bp-0x8]
013bd1  9A0C00571D         call 0x1d57:0xc
013bd6  0BC0               or ax,ax
013bd8  7513               jnz 0x13bed
013bda  FF76FA             push word [bp-0x6]
013bdd  FF76F8             push word [bp-0x8]
013be0  9A0A01FF1C         call 0x1cff:0x10a
013be5  C45E0A             les bx,[bp+0xa]
013be8  268907             mov [es:bx],ax
013beb  EB2D               jmp short 0x3c1a
013bed  1E                 push ds
013bee  B87003             mov ax,0x370
013bf1  50                 push ax
013bf2  1E                 push ds
013bf3  B88819             mov ax,0x1988
013bf6  50                 push ax
013bf7  FF7608             push word [bp+0x8]
013bfa  FF7606             push word [bp+0x6]
013bfd  1E                 push ds
013bfe  B89B03             mov ax,0x39b
013c01  50                 push ax
013c02  1E                 push ds
013c03  B88719             mov ax,0x1987
013c06  50                 push ax
013c07  9A0100A907         call 0x7a9:0x1
013c0c  83C414             add sp,byte +0x14
013c0f  B80B00             mov ax,0xb
013c12  50                 push ax
013c13  9A2F06C90B         call 0xbc9:0x62f
013c18  44                 inc sp
013c19  44                 inc sp
013c1a  C45E0A             les bx,[bp+0xa]
013c1d  26FF37             push word [es:bx]
013c20  9A0800FF1C         call 0x1cff:0x8
013c25  8B56FA             mov dx,[bp-0x6]
013c28  8B46F8             mov ax,[bp-0x8]
013c2b  EB00               jmp short 0x3c2d
013c2d  8BE5               mov sp,bp
013c2f  5D                 pop bp
013c30  CB                 retf
013c31  55                 push bp
013c32  8BEC               mov bp,sp
013c34  83EC02             sub sp,byte +0x2
013c37  56                 push si
013c38  FF7614             push word [bp+0x14]
013c3b  FF7612             push word [bp+0x12]
013c3e  FF7610             push word [bp+0x10]
013c41  FF760E             push word [bp+0xe]
013c44  9AAC015F0B         call 0xb5f:0x1ac
013c49  83C408             add sp,byte +0x8
013c4c  8846FF             mov [bp-0x1],al
013c4f  FF7608             push word [bp+0x8]
013c52  FF7606             push word [bp+0x6]
013c55  FF760A             push word [bp+0xa]
013c58  FF760C             push word [bp+0xc]
013c5b  FF760E             push word [bp+0xe]
013c5e  FF7610             push word [bp+0x10]
013c61  FF7612             push word [bp+0x12]
013c64  FF7614             push word [bp+0x14]
013c67  FF7616             push word [bp+0x16]
013c6a  9A0400251A         call 0x1a25:0x4
013c6f  8BF0               mov si,ax
013c71  807EFF00           cmp byte [bp-0x1],0x0
013c75  7405               jz 0x13c7c
013c77  9A85065F0B         call 0xb5f:0x685
013c7c  8BC6               mov ax,si
013c7e  EB00               jmp short 0x3c80
