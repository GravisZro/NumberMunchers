00bc90  02EB               add ch,bl
00bc92  0BB80100           or di,[bx+si+0x1]
00bc96  CD33               int 0x33
00bc98  C7069A080000       mov word [0x89a],0x0
00bc9e  CB                 retf
00bc9f  55                 push bp
00bca0  8BEC               mov bp,sp
00bca2  83EC0C             sub sp,byte +0xc
00bca5  16                 push ss
00bca6  8D46F8             lea ax,[bp-0x8]
00bca9  50                 push ax
00bcaa  1E                 push ds
00bcab  B8B408             mov ax,0x8b4
00bcae  50                 push ax
00bcaf  B90500             mov cx,0x5
00bcb2  9A40260000         call 0x0:0x2640
00bcb7  33D2               xor dx,dx
00bcb9  B88C08             mov ax,0x88c
00bcbc  52                 push dx
00bcbd  50                 push ax
00bcbe  33D2               xor dx,dx
00bcc0  B80100             mov ax,0x1
00bcc3  52                 push dx
00bcc4  50                 push ax
00bcc5  9A00009F25         call 0x259f:0x0
00bcca  83C408             add sp,byte +0x8
00bccd  8916AA08           mov [0x8aa],dx
00bcd1  A3A808             mov [0x8a8],ax
00bcd4  A1A808             mov ax,[0x8a8]
00bcd7  0B06AA08           or ax,[0x8aa]
00bcdb  7511               jnz 0xbcee
00bcdd  1E                 push ds
00bcde  B83809             mov ax,0x938
00bce1  50                 push ax
00bce2  FF367F00           push word [0x7f]
00bce6  9A0101330D         call 0xd33:0x101
00bceb  83C406             add sp,byte +0x6
00bcee  33C0               xor ax,ax
00bcf0  A36E59             mov [0x596e],ax
00bcf3  A39659             mov [0x5996],ax
00bcf6  C606F25D00         mov byte [0x5df2],0x0
00bcfb  C6066C5800         mov byte [0x586c],0x0
00bd00  833E6B0001         cmp word [0x6b],byte +0x1
00bd05  7F03               jg 0xbd0a
00bd07  E94601             jmp 0xbe50
00bd0a  C746FE0100         mov word [bp-0x2],0x1
00bd0f  E93201             jmp 0xbe44
00bd12  8B46FE             mov ax,[bp-0x2]
00bd15  D1E0               shl ax,1
00bd17  D1E0               shl ax,1
00bd19  C41E6D00           les bx,[0x6d]
00bd1d  03D8               add bx,ax
00bd1f  26FF7702           push word [es:bx+0x2]
00bd23  26FF37             push word [es:bx]
00bd26  9A0A00AD26         call 0x26ad:0xa
00bd2b  83C404             add sp,byte +0x4
00bd2e  8B5EFE             mov bx,[bp-0x2]
00bd31  D1E3               shl bx,1
00bd33  D1E3               shl bx,1
00bd35  52                 push dx
00bd36  50                 push ax
00bd37  53                 push bx
00bd38  C41E6D00           les bx,[0x6d]
00bd3c  58                 pop ax
00bd3d  03D8               add bx,ax
00bd3f  58                 pop ax
00bd40  5A                 pop dx
00bd41  26895702           mov [es:bx+0x2],dx
00bd45  268907             mov [es:bx],ax
00bd48  1E                 push ds
00bd49  B84209             mov ax,0x942
00bd4c  50                 push ax
00bd4d  8B46FE             mov ax,[bp-0x2]
00bd50  D1E0               shl ax,1
00bd52  D1E0               shl ax,1
00bd54  C41E6D00           les bx,[0x6d]
00bd58  03D8               add bx,ax
00bd5a  26FF7702           push word [es:bx+0x2]
00bd5e  26FF37             push word [es:bx]
00bd61  9A0700FB24         call 0x24fb:0x7
00bd66  83C408             add sp,byte +0x8
00bd69  0BC0               or ax,ax
00bd6b  7509               jnz 0xbd76
00bd6d  C706A6080000       mov word [0x8a6],0x0
00bd73  E9CB00             jmp 0xbe41
00bd76  1E                 push ds
00bd77  B84609             mov ax,0x946
00bd7a  50                 push ax
00bd7b  8B46FE             mov ax,[bp-0x2]
00bd7e  D1E0               shl ax,1
00bd80  D1E0               shl ax,1
00bd82  C41E6D00           les bx,[0x6d]
00bd86  03D8               add bx,ax
00bd88  26FF7702           push word [es:bx+0x2]
00bd8c  26FF37             push word [es:bx]
00bd8f  9A0700FB24         call 0x24fb:0x7
00bd94  83C408             add sp,byte +0x8
00bd97  0BC0               or ax,ax
00bd99  7509               jnz 0xbda4
00bd9b  C706A6080800       mov word [0x8a6],0x8
00bda1  E99D00             jmp 0xbe41
00bda4  1E                 push ds
00bda5  B84A09             mov ax,0x94a
00bda8  50                 push ax
00bda9  8B46FE             mov ax,[bp-0x2]
00bdac  D1E0               shl ax,1
00bdae  D1E0               shl ax,1
00bdb0  C41E6D00           les bx,[0x6d]
00bdb4  03D8               add bx,ax
00bdb6  26FF7702           push word [es:bx+0x2]
00bdba  26FF37             push word [es:bx]
00bdbd  9A0700FB24         call 0x24fb:0x7
00bdc2  83C408             add sp,byte +0x8
00bdc5  0BC0               or ax,ax
00bdc7  7507               jnz 0xbdd0
00bdc9  C606F25D01         mov byte [0x5df2],0x1
00bdce  EB71               jmp short 0xbe41
00bdd0  8B46FE             mov ax,[bp-0x2]
00bdd3  D1E0               shl ax,1
00bdd5  D1E0               shl ax,1
00bdd7  C41E6D00           les bx,[0x6d]
00bddb  03D8               add bx,ax
00bddd  26FF7702           push word [es:bx+0x2]
00bde1  26FF37             push word [es:bx]
00bde4  1E                 push ds
00bde5  B86C58             mov ax,0x586c
00bde8  50                 push ax
00bde9  9A0900FE24         call 0x24fe:0x9
00bdee  83C408             add sp,byte +0x8
00bdf1  1E                 push ds
00bdf2  B86C58             mov ax,0x586c
00bdf5  50                 push ax
00bdf6  9A0B00BD26         call 0x26bd:0xb
00bdfb  83C404             add sp,byte +0x4
00bdfe  1E                 push ds
00bdff  B85209             mov ax,0x952
00be02  50                 push ax
00be03  1E                 push ds
00be04  B86C58             mov ax,0x586c
00be07  50                 push ax
00be08  9A0C00B626         call 0x26b6:0xc
00be0d  83C408             add sp,byte +0x8
00be10  8956F6             mov [bp-0xa],dx
00be13  8946F4             mov [bp-0xc],ax
00be16  0BD0               or dx,ax
00be18  7514               jnz 0xbe2e
00be1a  16                 push ss
00be1b  8D46F8             lea ax,[bp-0x8]
00be1e  50                 push ax
00be1f  1E                 push ds
00be20  B86C58             mov ax,0x586c
00be23  50                 push ax
00be24  9A0A00F524         call 0x24f5:0xa
00be29  83C408             add sp,byte +0x8
00be2c  EB13               jmp short 0xbe41
00be2e  16                 push ss
00be2f  8D46F8             lea ax,[bp-0x8]
00be32  50                 push ax
00be33  FF76F6             push word [bp-0xa]
00be36  FF76F4             push word [bp-0xc]
00be39  9A0900FE24         call 0x24fe:0x9
00be3e  83C408             add sp,byte +0x8
00be41  FF46FE             inc word [bp-0x2]
00be44  8B46FE             mov ax,[bp-0x2]
00be47  3B066B00           cmp ax,[0x6b]
00be4b  7D03               jnl 0xbe50
00be4d  E9C2FE             jmp 0xbd12
00be50  803E6C5800         cmp byte [0x586c],0x0
00be55  7512               jnz 0xbe69
00be57  1E                 push ds
00be58  B85409             mov ax,0x954
00be5b  50                 push ax
00be5c  1E                 push ds
00be5d  B86C58             mov ax,0x586c
00be60  50                 push ax
00be61  9A0900FE24         call 0x24fe:0x9
00be66  83C408             add sp,byte +0x8
00be69  9A2B08C90B         call 0xbc9:0x82b
00be6e  8BE5               mov sp,bp
00be70  5D                 pop bp
00be71  CB                 retf
00be72  55                 push bp
00be73  8BEC               mov bp,sp
00be75  0E                 push cs
00be76  E8F005             call 0xc469
00be79  8BE5               mov sp,bp
00be7b  0E                 push cs
00be7c  E8E504             call 0xc364
00be7f  8BE5               mov sp,bp
00be81  FF760A             push word [bp+0xa]
00be84  FF7608             push word [bp+0x8]
00be87  FF7606             push word [bp+0x6]
00be8a  9ADB02C90B         call 0xbc9:0x2db
00be8f  8BE5               mov sp,bp
00be91  9A5F02C90B         call 0xbc9:0x25f
00be96  8BE5               mov sp,bp
00be98  5D                 pop bp
00be99  CB                 retf
00be9a  0E                 push cs
00be9b  E8CB05             call 0xc469
00be9e  0E                 push cs
00be9f  E8C204             call 0xc364
00bea2  9A0103C90B         call 0xbc9:0x301
00bea7  9A5F02C90B         call 0xbc9:0x25f
00beac  CB                 retf
00bead  1E                 push ds
00beae  B86C58             mov ax,0x586c
00beb1  50                 push ax
00beb2  9A5A00D215         call 0x15d2:0x5a
00beb7  83C404             add sp,byte +0x4
00beba  A3F45D             mov [0x5df4],ax
00bebd  3DFFFF             cmp ax,0xffff
00bec0  7514               jnz 0xbed6
00bec2  B88001             mov ax,0x180
00bec5  50                 push ax
00bec6  1E                 push ds
00bec7  B86C58             mov ax,0x586c
00beca  50                 push ax
00becb  9A2700DE25         call 0x25de:0x27
00bed0  83C406             add sp,byte +0x6
00bed3  A3F45D             mov [0x5df4],ax
00bed6  813EF45DE903       cmp word [0x5df4],0x3e9
00bedc  740C               jz 0xbeea
00bede  833EF45DFF         cmp word [0x5df4],byte -0x1
00bee3  7405               jz 0xbeea
00bee5  B80100             mov ax,0x1
00bee8  EB02               jmp short 0xbeec
00beea  33C0               xor ax,ax
00beec  EB00               jmp short 0xbeee
00beee  CB                 retf
00beef  FF36F45D           push word [0x5df4]
00bef3  9A0400B024         call 0x24b0:0x4
00bef8  44                 inc sp
00bef9  44                 inc sp
00befa  CB                 retf
00befb  55                 push bp
00befc  8BEC               mov bp,sp
00befe  1E                 push ds
00beff  B85B09             mov ax,0x95b
00bf02  50                 push ax
00bf03  1E                 push ds
00bf04  B86C58             mov ax,0x586c
00bf07  50                 push ax
00bf08  9A0700A926         call 0x26a9:0x7
00bf0d  8BE5               mov sp,bp
00bf0f  0BC0               or ax,ax
00bf11  750E               jnz 0xbf21
00bf13  807E0600           cmp byte [bp+0x6],0x0
00bf17  7406               jz 0xbf1f
00bf19  C706A4080100       mov word [0x8a4],0x1
00bf1f  EB1E               jmp short 0xbf3f
00bf21  9AB8340000         call 0x0:0x34b8
00bf26  8BE5               mov sp,bp
00bf28  FF760A             push word [bp+0xa]
00bf2b  FF7608             push word [bp+0x8]
00bf2e  9A04004225         call 0x2542:0x4
00bf33  8BE5               mov sp,bp
00bf35  33C0               xor ax,ax
00bf37  50                 push ax
00bf38  9A10003E24         call 0x243e:0x10
00bf3d  8BE5               mov sp,bp
00bf3f  5D                 pop bp
00bf40  CB                 retf
00bf41  55                 push bp
00bf42  8BEC               mov bp,sp
00bf44  1E                 push ds
00bf45  B86C58             mov ax,0x586c
00bf48  50                 push ax
00bf49  9A5A00D215         call 0x15d2:0x5a
00bf4e  8BE5               mov sp,bp
00bf50  A3F45D             mov [0x5df4],ax
00bf53  0E                 push cs
00bf54  E80D04             call 0xc364
00bf57  8BE5               mov sp,bp
00bf59  FF760A             push word [bp+0xa]
00bf5c  FF7608             push word [bp+0x8]
00bf5f  FF7606             push word [bp+0x6]
00bf62  9ADB02C90B         call 0xbc9:0x2db
00bf67  8BE5               mov sp,bp
00bf69  5D                 pop bp
00bf6a  CB                 retf
00bf6b  55                 push bp
00bf6c  8BEC               mov bp,sp
00bf6e  C45E08             les bx,[bp+0x8]
00bf71  06                 push es
00bf72  53                 push bx
00bf73  8B4606             mov ax,[bp+0x6]
00bf76  BA3201             mov dx,0x132
00bf79  F7E2               mul dx
00bf7b  C41EA808           les bx,[0x8a8]
00bf7f  03D8               add bx,ax
00bf81  81C36001           add bx,0x160
00bf85  06                 push es
00bf86  53                 push bx
00bf87  B93201             mov cx,0x132
00bf8a  9A40260000         call 0x0:0x2640
00bf8f  5D                 pop bp
00bf90  CB                 retf
00bf91  55                 push bp
00bf92  8BEC               mov bp,sp
00bf94  83EC02             sub sp,byte +0x2
00bf97  8B16AA08           mov dx,[0x8aa]
00bf9b  A1A808             mov ax,[0x8a8]
00bf9e  055300             add ax,0x53
00bfa1  52                 push dx
00bfa2  50                 push ax
00bfa3  1E                 push ds
00bfa4  B86457             mov ax,0x5764
00bfa7  50                 push ax
00bfa8  9A0900FE24         call 0x24fe:0x9
00bfad  83C408             add sp,byte +0x8
00bfb0  8B16AA08           mov dx,[0x8aa]
00bfb4  A1A808             mov ax,[0x8a8]
00bfb7  055301             add ax,0x153
00bfba  52                 push dx
00bfbb  50                 push ax
00bfbc  1E                 push ds
00bfbd  B88A59             mov ax,0x598a
00bfc0  50                 push ax
00bfc1  9A0900FE24         call 0x24fe:0x9
00bfc6  83C408             add sp,byte +0x8
00bfc9  C746FE0000         mov word [bp-0x2],0x0
00bfce  EB27               jmp short 0xbff7
00bfd0  C41EA808           les bx,[0x8a8]
00bfd4  035EFE             add bx,[bp-0x2]
00bfd7  268A4728           mov al,[es:bx+0x28]
00bfdb  8B5EFE             mov bx,[bp-0x2]
00bfde  88875A5A           mov [bx+0x5a5a],al
00bfe2  C41EA808           les bx,[0x8a8]
00bfe6  035EFE             add bx,[bp-0x2]
00bfe9  268A472E           mov al,[es:bx+0x2e]
00bfed  8B5EFE             mov bx,[bp-0x2]
00bff0  8887605A           mov [bx+0x5a60],al
00bff4  FF46FE             inc word [bp-0x2]
00bff7  837EFE06           cmp word [bp-0x2],byte +0x6
00bffb  7CD3               jl 0xbfd0
00bffd  C746FE0000         mov word [bp-0x2],0x0
00c002  EB33               jmp short 0xc037
00c004  8B46FE             mov ax,[bp-0x2]
00c007  D1E0               shl ax,1
00c009  C41EA808           les bx,[0x8a8]
00c00d  03D8               add bx,ax
00c00f  268B4734           mov ax,[es:bx+0x34]
00c013  8B5EFE             mov bx,[bp-0x2]
00c016  D1E3               shl bx,1
00c018  8987665A           mov [bx+0x5a66],ax
00c01c  8B46FE             mov ax,[bp-0x2]
00c01f  D1E0               shl ax,1
00c021  C41EA808           les bx,[0x8a8]
00c025  03D8               add bx,ax
00c027  268B473E           mov ax,[es:bx+0x3e]
00c02b  8B5EFE             mov bx,[bp-0x2]
00c02e  D1E3               shl bx,1
00c030  8987705A           mov [bx+0x5a70],ax
00c034  FF46FE             inc word [bp-0x2]
00c037  837EFE05           cmp word [bp-0x2],byte +0x5
00c03b  7CC7               jl 0xc004
00c03d  C41EA808           les bx,[0x8a8]
00c041  268B4748           mov ax,[es:bx+0x48]
00c045  A37A5A             mov [0x5a7a],ax
00c048  C746FE0000         mov word [bp-0x2],0x0
00c04d  EB27               jmp short 0xc076
00c04f  C41EA808           les bx,[0x8a8]
00c053  035EFE             add bx,[bp-0x2]
00c056  268A474A           mov al,[es:bx+0x4a]
00c05a  8B5EFE             mov bx,[bp-0x2]
00c05d  88877C5A           mov [bx+0x5a7c],al
00c061  C41EA808           les bx,[0x8a8]
00c065  035EFE             add bx,[bp-0x2]
00c068  268A474E           mov al,[es:bx+0x4e]
00c06c  8B5EFE             mov bx,[bp-0x2]
00c06f  8887805A           mov [bx+0x5a80],al
00c073  FF46FE             inc word [bp-0x2]
00c076  837EFE04           cmp word [bp-0x2],byte +0x4
00c07a  7CD3               jl 0xc04f
00c07c  C41EA808           les bx,[0x8a8]
00c080  268B4726           mov ax,[es:bx+0x26]
00c084  A3AE5A             mov [0x5aae],ax
00c087  C41EA808           les bx,[0x8a8]
00c08b  268B875E01         mov ax,[es:bx+0x15e]
00c090  A36E59             mov [0x596e],ax
00c093  C41EA808           les bx,[0x8a8]
00c097  268A4752           mov al,[es:bx+0x52]
00c09b  0806AA5A           or [0x5aaa],al
00c09f  F606AA5A01         test byte [0x5aaa],0x1
00c0a4  745D               jz 0xc103
00c0a6  A0AA5A             mov al,[0x5aaa]
00c0a9  B400               mov ah,0x0
00c0ab  250200             and ax,0x2
00c0ae  3D0200             cmp ax,0x2
00c0b1  7450               jz 0xc103
00c0b3  C41EA808           les bx,[0x8a8]
00c0b7  2683BF860000       cmp word [es:bx+0x86],byte +0x0
00c0bd  7444               jz 0xc103
00c0bf  C41EA808           les bx,[0x8a8]
00c0c3  268B878600         mov ax,[es:bx+0x86]
00c0c8  A3E261             mov [0x61e2],ax
00c0cb  C41EA808           les bx,[0x8a8]
00c0cf  268B878800         mov ax,[es:bx+0x88]
00c0d4  A3E461             mov [0x61e4],ax
00c0d7  C41EA808           les bx,[0x8a8]
00c0db  268B878C00         mov ax,[es:bx+0x8c]
00c0e0  A3E661             mov [0x61e6],ax
00c0e3  C41EA808           les bx,[0x8a8]
00c0e7  268B878A00         mov ax,[es:bx+0x8a]
00c0ec  A3E861             mov [0x61e8],ax
00c0ef  800EAA5A02         or byte [0x5aaa],0x2
00c0f4  C606FE1701         mov byte [0x17fe],0x1
00c0f9  9A06035F0B         call 0xb5f:0x306
00c0fe  C606960800         mov byte [0x896],0x0
00c103  8BE5               mov sp,bp
00c105  5D                 pop bp
00c106  CB                 retf
00c107  55                 push bp
00c108  8BEC               mov bp,sp
00c10a  8B4606             mov ax,[bp+0x6]
00c10d  BA3201             mov dx,0x132
00c110  F7E2               mul dx
00c112  C41EA808           les bx,[0x8a8]
00c116  03D8               add bx,ax
00c118  81C36001           add bx,0x160
00c11c  06                 push es
00c11d  53                 push bx
00c11e  C45E08             les bx,[bp+0x8]
00c121  06                 push es
00c122  53                 push bx
00c123  B93201             mov cx,0x132
00c126  9A40260000         call 0x0:0x2640
00c12b  0E                 push cs
00c12c  E84B04             call 0xc57a
00c12f  8BE5               mov sp,bp
00c131  0E                 push cs
00c132  E8BAFD             call 0xbeef
00c135  8BE5               mov sp,bp
00c137  5D                 pop bp
00c138  CB                 retf
00c139  55                 push bp
00c13a  8BEC               mov bp,sp
00c13c  83EC02             sub sp,byte +0x2
00c13f  1E                 push ds
00c140  B86457             mov ax,0x5764
00c143  50                 push ax
00c144  8B16AA08           mov dx,[0x8aa]
00c148  A1A808             mov ax,[0x8a8]
00c14b  055300             add ax,0x53
00c14e  52                 push dx
00c14f  50                 push ax
00c150  9A0900FE24         call 0x24fe:0x9
00c155  83C408             add sp,byte +0x8
00c158  1E                 push ds
00c159  B88A59             mov ax,0x598a
00c15c  50                 push ax
00c15d  8B16AA08           mov dx,[0x8aa]
00c161  A1A808             mov ax,[0x8a8]
00c164  055301             add ax,0x153
00c167  52                 push dx
00c168  50                 push ax
00c169  9A0900FE24         call 0x24fe:0x9
00c16e  83C408             add sp,byte +0x8
00c171  C746FE0000         mov word [bp-0x2],0x0
00c176  EB27               jmp short 0xc19f
00c178  8B5EFE             mov bx,[bp-0x2]
00c17b  8A875A5A           mov al,[bx+0x5a5a]
00c17f  C41EA808           les bx,[0x8a8]
00c183  035EFE             add bx,[bp-0x2]
00c186  26884728           mov [es:bx+0x28],al
00c18a  8B5EFE             mov bx,[bp-0x2]
00c18d  8A87605A           mov al,[bx+0x5a60]
00c191  C41EA808           les bx,[0x8a8]
00c195  035EFE             add bx,[bp-0x2]
00c198  2688472E           mov [es:bx+0x2e],al
00c19c  FF46FE             inc word [bp-0x2]
00c19f  837EFE06           cmp word [bp-0x2],byte +0x6
00c1a3  7CD3               jl 0xc178
00c1a5  C746FE0000         mov word [bp-0x2],0x0
00c1aa  EB33               jmp short 0xc1df
00c1ac  8B5EFE             mov bx,[bp-0x2]
00c1af  D1E3               shl bx,1
00c1b1  8B87665A           mov ax,[bx+0x5a66]
00c1b5  8B56FE             mov dx,[bp-0x2]
00c1b8  D1E2               shl dx,1
00c1ba  C41EA808           les bx,[0x8a8]
00c1be  03DA               add bx,dx
00c1c0  26894734           mov [es:bx+0x34],ax
00c1c4  8B5EFE             mov bx,[bp-0x2]
00c1c7  D1E3               shl bx,1
00c1c9  8B87705A           mov ax,[bx+0x5a70]
00c1cd  8B56FE             mov dx,[bp-0x2]
00c1d0  D1E2               shl dx,1
00c1d2  C41EA808           les bx,[0x8a8]
00c1d6  03DA               add bx,dx
00c1d8  2689473E           mov [es:bx+0x3e],ax
00c1dc  FF46FE             inc word [bp-0x2]
00c1df  837EFE05           cmp word [bp-0x2],byte +0x5
00c1e3  7CC7               jl 0xc1ac
00c1e5  A17A5A             mov ax,[0x5a7a]
00c1e8  C41EA808           les bx,[0x8a8]
00c1ec  26894748           mov [es:bx+0x48],ax
00c1f0  C746FE0000         mov word [bp-0x2],0x0
00c1f5  EB27               jmp short 0xc21e
00c1f7  8B5EFE             mov bx,[bp-0x2]
00c1fa  8A877C5A           mov al,[bx+0x5a7c]
00c1fe  C41EA808           les bx,[0x8a8]
00c202  035EFE             add bx,[bp-0x2]
00c205  2688474A           mov [es:bx+0x4a],al
00c209  8B5EFE             mov bx,[bp-0x2]
00c20c  8A87805A           mov al,[bx+0x5a80]
00c210  C41EA808           les bx,[0x8a8]
00c214  035EFE             add bx,[bp-0x2]
00c217  2688474E           mov [es:bx+0x4e],al
00c21b  FF46FE             inc word [bp-0x2]
00c21e  837EFE04           cmp word [bp-0x2],byte +0x4
00c222  7CD3               jl 0xc1f7
00c224  A1AE5A             mov ax,[0x5aae]
00c227  C41EA808           les bx,[0x8a8]
00c22b  26894726           mov [es:bx+0x26],ax
00c22f  A16E59             mov ax,[0x596e]
00c232  C41EA808           les bx,[0x8a8]
00c236  2689875E01         mov [es:bx+0x15e],ax
00c23b  A0AA5A             mov al,[0x5aaa]
00c23e  24FD               and al,0xfd
00c240  C41EA808           les bx,[0x8a8]
00c244  26884752           mov [es:bx+0x52],al
00c248  F606AA5A02         test byte [0x5aaa],0x2
00c24d  7430               jz 0xc27f
00c24f  A1E261             mov ax,[0x61e2]
00c252  C41EA808           les bx,[0x8a8]
00c256  2689878600         mov [es:bx+0x86],ax
00c25b  A1E461             mov ax,[0x61e4]
00c25e  C41EA808           les bx,[0x8a8]
00c262  2689878800         mov [es:bx+0x88],ax
00c267  A1E661             mov ax,[0x61e6]
00c26a  C41EA808           les bx,[0x8a8]
00c26e  2689878C00         mov [es:bx+0x8c],ax
00c273  A1E861             mov ax,[0x61e8]
00c276  C41EA808           les bx,[0x8a8]
00c27a  2689878A00         mov [es:bx+0x8a],ax
00c27f  0E                 push cs
00c280  E8F702             call 0xc57a
00c283  B400               mov ah,0x0
00c285  EB00               jmp short 0xc287
00c287  8BE5               mov sp,bp
00c289  5D                 pop bp
00c28a  CB                 retf
00c28b  FF36AA08           push word [0x8aa]
00c28f  FF36A808           push word [0x8a8]
00c293  9ADB02AC25         call 0x25ac:0x2db
00c298  83C404             add sp,byte +0x4
00c29b  B8E803             mov ax,0x3e8
00c29e  50                 push ax
00c29f  B80800             mov ax,0x8
00c2a2  50                 push ax
00c2a3  9AF902D215         call 0x15d2:0x2f9
00c2a8  83C404             add sp,byte +0x4
00c2ab  8916AA08           mov [0x8aa],dx
00c2af  A3A808             mov [0x8a8],ax
00c2b2  0E                 push cs
00c2b3  E8F7FB             call 0xbead
00c2b6  0AC0               or al,al
00c2b8  7404               jz 0xc2be
00c2ba  0E                 push cs
00c2bb  E8BC02             call 0xc57a
00c2be  CB                 retf
00c2bf  55                 push bp
00c2c0  8BEC               mov bp,sp
00c2c2  83EC02             sub sp,byte +0x2
00c2c5  9AB8340000         call 0x0:0x34b8
00c2ca  FF36AA08           push word [0x8aa]
00c2ce  FF36A808           push word [0x8a8]
00c2d2  9ADB02AC25         call 0x25ac:0x2db
00c2d7  83C404             add sp,byte +0x4
00c2da  C746FE0000         mov word [bp-0x2],0x0
00c2df  EB11               jmp short 0xc2f2
00c2e1  33C0               xor ax,ax
00c2e3  50                 push ax
00c2e4  FF76FE             push word [bp-0x2]
00c2e7  9ABA018B13         call 0x138b:0x1ba
00c2ec  83C404             add sp,byte +0x4
00c2ef  FF46FE             inc word [bp-0x2]
00c2f2  837EFE02           cmp word [bp-0x2],byte +0x2
00c2f6  7CE9               jl 0xc2e1
00c2f8  C746FE0000         mov word [bp-0x2],0x0
00c2fd  EB0D               jmp short 0xc30c
00c2ff  FF76FE             push word [bp-0x2]
00c302  9A5500E911         call 0x11e9:0x55
00c307  44                 inc sp
00c308  44                 inc sp
00c309  FF46FE             inc word [bp-0x2]
00c30c  837EFE06           cmp word [bp-0x2],byte +0x6
00c310  7CED               jl 0xc2ff
00c312  33C0               xor ax,ax
00c314  50                 push ax
00c315  9A30090000         call 0x0:0x930
00c31a  44                 inc sp
00c31b  44                 inc sp
00c31c  9AE5080000         call 0x0:0x8e5
00c321  9AD503A907         call 0x7a9:0x3d5
00c326  FF36FE5D           push word [0x5dfe]
00c32a  9A14002226         call 0x2622:0x14
00c32f  44                 inc sp
00c330  44                 inc sp
00c331  FF36FC5D           push word [0x5dfc]
00c335  FF36FA5D           push word [0x5dfa]
00c339  B80900             mov ax,0x9
00c33c  50                 push ax
00c33d  9A21003026         call 0x2630:0x21
00c342  83C406             add sp,byte +0x6
00c345  803EF25D00         cmp byte [0x5df2],0x0
00c34a  7505               jnz 0xc351
00c34c  9A0C025F0B         call 0xb5f:0x20c
00c351  9A3C014807         call 0x748:0x13c
00c356  FF7606             push word [bp+0x6]
00c359  9A10003E24         call 0x243e:0x10
00c35e  44                 inc sp
00c35f  44                 inc sp
00c360  8BE5               mov sp,bp
00c362  5D                 pop bp
00c363  CB                 retf
00c364  B88C08             mov ax,0x88c
00c367  50                 push ax
00c368  FF36AA08           push word [0x8aa]
00c36c  FF36A808           push word [0x8a8]
00c370  FF36F45D           push word [0x5df4]
00c374  9A0B00B524         call 0x24b5:0xb
00c379  83C408             add sp,byte +0x8
00c37c  EB00               jmp short 0xc37e
00c37e  CB                 retf
00c37f  55                 push bp
00c380  8BEC               mov bp,sp
00c382  83EC04             sub sp,byte +0x4
00c385  1E                 push ds
00c386  B8BE5C             mov ax,0x5cbe
00c389  50                 push ax
00c38a  33C0               xor ax,ax
00c38c  50                 push ax
00c38d  0E                 push cs
00c38e  E8B0FB             call 0xbf41
00c391  83C406             add sp,byte +0x6
00c394  C746FE0100         mov word [bp-0x2],0x1
00c399  E97F00             jmp 0xc41b
00c39c  8B46FE             mov ax,[bp-0x2]
00c39f  BA3201             mov dx,0x132
00c3a2  F7E2               mul dx
00c3a4  C41EA808           les bx,[0x8a8]
00c3a8  03D8               add bx,ax
00c3aa  26C78760010000     mov word [es:bx+0x160],0x0
00c3b1  C746FC0000         mov word [bp-0x4],0x0
00c3b6  EB5A               jmp short 0xc412
00c3b8  B000               mov al,0x0
00c3ba  50                 push ax
00c3bb  B81A00             mov ax,0x1a
00c3be  50                 push ax
00c3bf  8B46FE             mov ax,[bp-0x2]
00c3c2  BA3201             mov dx,0x132
00c3c5  F7E2               mul dx
00c3c7  8B0EAA08           mov cx,[0x8aa]
00c3cb  8B1EA808           mov bx,[0x8a8]
00c3cf  03D8               add bx,ax
00c3d1  8B46FC             mov ax,[bp-0x4]
00c3d4  BA1E00             mov dx,0x1e
00c3d7  F7E2               mul dx
00c3d9  03D8               add bx,ax
00c3db  81C36601           add bx,0x166
00c3df  51                 push cx
00c3e0  53                 push bx
00c3e1  9A08000325         call 0x2503:0x8
00c3e6  83C408             add sp,byte +0x8
00c3e9  8B46FE             mov ax,[bp-0x2]
00c3ec  BA3201             mov dx,0x132
00c3ef  F7E2               mul dx
00c3f1  C41EA808           les bx,[0x8a8]
00c3f5  03D8               add bx,ax
00c3f7  8B46FC             mov ax,[bp-0x4]
00c3fa  BA1E00             mov dx,0x1e
00c3fd  F7E2               mul dx
00c3ff  03D8               add bx,ax
00c401  26C78782010000     mov word [es:bx+0x182],0x0
00c408  26C78780010000     mov word [es:bx+0x180],0x0
00c40f  FF46FC             inc word [bp-0x4]
00c412  837EFC0A           cmp word [bp-0x4],byte +0xa
00c416  7CA0               jl 0xc3b8
00c418  FF46FE             inc word [bp-0x2]
00c41b  837EFE06           cmp word [bp-0x2],byte +0x6
00c41f  7D03               jnl 0xc424
00c421  E978FF             jmp 0xc39c
00c424  C706BE5C0000       mov word [0x5cbe],0x0
00c42a  C746FC0000         mov word [bp-0x4],0x0
00c42f  EB1F               jmp short 0xc450
00c431  B000               mov al,0x0
00c433  50                 push ax
00c434  B81A00             mov ax,0x1a
00c437  50                 push ax
00c438  1E                 push ds
00c439  8B46FC             mov ax,[bp-0x4]
00c43c  BA1E00             mov dx,0x1e
00c43f  F7E2               mul dx
00c441  05C45C             add ax,0x5cc4
00c444  50                 push ax
00c445  9A08000325         call 0x2503:0x8
00c44a  83C408             add sp,byte +0x8
00c44d  FF46FC             inc word [bp-0x4]
00c450  837EFC0A           cmp word [bp-0x4],byte +0xa
00c454  7CDB               jl 0xc431
00c456  1E                 push ds
00c457  B8BE5C             mov ax,0x5cbe
00c45a  50                 push ax
00c45b  33C0               xor ax,ax
00c45d  50                 push ax
00c45e  0E                 push cs
00c45f  E8A5FC             call 0xc107
00c462  83C406             add sp,byte +0x6
00c465  8BE5               mov sp,bp
00c467  5D                 pop bp
00c468  CB                 retf
00c469  1E                 push ds
00c46a  B86C58             mov ax,0x586c
00c46d  50                 push ax
00c46e  9A0A00D215         call 0x15d2:0xa
00c473  83C404             add sp,byte +0x4
00c476  A3F45D             mov [0x5df4],ax
00c479  833EF45DFF         cmp word [0x5df4],byte -0x1
00c47e  7405               jz 0xc485
00c480  B80100             mov ax,0x1
00c483  EB02               jmp short 0xc487
00c485  33C0               xor ax,ax
00c487  EB00               jmp short 0xc489
00c489  CB                 retf
00c48a  B80400             mov ax,0x4
00c48d  50                 push ax
00c48e  1E                 push ds
00c48f  B86209             mov ax,0x962
00c492  50                 push ax
00c493  FF36AA08           push word [0x8aa]
00c497  FF36A808           push word [0x8a8]
00c49b  9A0F00AF26         call 0x26af:0xf
00c4a0  83C40A             add sp,byte +0xa
00c4a3  0BC0               or ax,ax
00c4a5  750F               jnz 0xc4b6
00c4a7  C41EA808           les bx,[0x8a8]
00c4ab  26837F0401         cmp word [es:bx+0x4],byte +0x1
00c4b0  7F04               jg 0xc4b6
00c4b2  B001               mov al,0x1
00c4b4  EB04               jmp short 0xc4ba
00c4b6  B000               mov al,0x0
00c4b8  EB00               jmp short 0xc4ba
00c4ba  CB                 retf
00c4bb  55                 push bp
00c4bc  8BEC               mov bp,sp
00c4be  81EC8000           sub sp,0x80
00c4c2  16                 push ss
00c4c3  8D4680             lea ax,[bp-0x80]
00c4c6  50                 push ax
00c4c7  1E                 push ds
00c4c8  B8B908             mov ax,0x8b9
00c4cb  50                 push ax
00c4cc  B93D00             mov cx,0x3d
00c4cf  9A40260000         call 0x0:0x2640
00c4d4  16                 push ss
00c4d5  8D46BE             lea ax,[bp-0x42]
00c4d8  50                 push ax
00c4d9  1E                 push ds
00c4da  B8F608             mov ax,0x8f6
00c4dd  50                 push ax
00c4de  B94200             mov cx,0x42
00c4e1  9A40260000         call 0x0:0x2640
00c4e6  0E                 push cs
00c4e7  E87FFF             call 0xc469
00c4ea  0AC0               or al,al
00c4ec  750F               jnz 0xc4fd
00c4ee  16                 push ss
00c4ef  8D46BE             lea ax,[bp-0x42]
00c4f2  50                 push ax
00c4f3  B001               mov al,0x1
00c4f5  50                 push ax
00c4f6  0E                 push cs
00c4f7  E801FA             call 0xbefb
00c4fa  83C406             add sp,byte +0x6
00c4fd  FF36F45D           push word [0x5df4]
00c501  9A0A00E625         call 0x25e6:0xa
00c506  44                 inc sp
00c507  44                 inc sp
00c508  0BD2               or dx,dx
00c50a  7505               jnz 0xc511
00c50c  3D8C08             cmp ax,0x88c
00c50f  740F               jz 0xc520
00c511  16                 push ss
00c512  8D4680             lea ax,[bp-0x80]
00c515  50                 push ax
00c516  B001               mov al,0x1
00c518  50                 push ax
00c519  0E                 push cs
00c51a  E8DEF9             call 0xbefb
00c51d  83C406             add sp,byte +0x6
00c520  0E                 push cs
00c521  E840FE             call 0xc364
00c524  0E                 push cs
00c525  E8C7F9             call 0xbeef
00c528  0E                 push cs
00c529  E85EFF             call 0xc48a
00c52c  0AC0               or al,al
00c52e  750F               jnz 0xc53f
00c530  16                 push ss
00c531  8D4680             lea ax,[bp-0x80]
00c534  50                 push ax
00c535  B001               mov al,0x1
00c537  50                 push ax
00c538  0E                 push cs
00c539  E8BFF9             call 0xbefb
00c53c  83C406             add sp,byte +0x6
00c53f  0E                 push cs
00c540  E84EFA             call 0xbf91
00c543  1E                 push ds
00c544  B8BE5C             mov ax,0x5cbe
00c547  50                 push ax
00c548  33C0               xor ax,ax
00c54a  50                 push ax
00c54b  0E                 push cs
00c54c  E81CFA             call 0xbf6b
00c54f  83C406             add sp,byte +0x6
00c552  833EBE5C0A         cmp word [0x5cbe],byte +0xa
00c557  7F0E               jg 0xc567
00c559  833EC05C0A         cmp word [0x5cc0],byte +0xa
00c55e  7507               jnz 0xc567
00c560  833EC25C19         cmp word [0x5cc2],byte +0x19
00c565  740F               jz 0xc576
00c567  16                 push ss
00c568  8D4680             lea ax,[bp-0x80]
00c56b  50                 push ax
00c56c  B001               mov al,0x1
00c56e  50                 push ax
00c56f  0E                 push cs
00c570  E888F9             call 0xbefb
00c573  83C406             add sp,byte +0x6
00c576  8BE5               mov sp,bp
00c578  5D                 pop bp
00c579  CB                 retf
00c57a  33C0               xor ax,ax
00c57c  50                 push ax
00c57d  33C0               xor ax,ax
00c57f  50                 push ax
00c580  50                 push ax
00c581  FF36F45D           push word [0x5df4]
00c585  9A0100E324         call 0x24e3:0x1
00c58a  83C408             add sp,byte +0x8
00c58d  B88C08             mov ax,0x88c
00c590  50                 push ax
00c591  FF36AA08           push word [0x8aa]
00c595  FF36A808           push word [0x8a8]
00c599  FF36F45D           push word [0x5df4]
00c59d  9A0000C424         call 0x24c4:0x0
00c5a2  83C408             add sp,byte +0x8
00c5a5  0BC0               or ax,ax
00c5a7  7F05               jg 0xc5ae
00c5a9  B80100             mov ax,0x1
00c5ac  EB02               jmp short 0xc5b0
00c5ae  33C0               xor ax,ax
