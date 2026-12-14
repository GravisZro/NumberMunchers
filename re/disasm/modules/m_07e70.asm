007e70  50                 push ax
007e71  9A21003026         call 0x2630:0x21
007e76  83C406             add sp,byte +0x6
007e79  CB                 retf
007e7a  55                 push bp
007e7b  8BEC               mov bp,sp
007e7d  83EC04             sub sp,byte +0x4
007e80  803EAB5A00         cmp byte [0x5aab],0x0
007e85  7403               jz 0x7e8a
007e87  E9CD00             jmp 0x7f57
007e8a  8B166658           mov dx,[0x5866]
007e8e  A16458             mov ax,[0x5864]
007e91  8956FE             mov [bp-0x2],dx
007e94  8946FC             mov [bp-0x4],ax
007e97  833E685810         cmp word [0x5868],byte +0x10
007e9c  7F16               jg 0x7eb4
007e9e  8B1E6858           mov bx,[0x5868]
007ea2  4B                 dec bx
007ea3  D1E3               shl bx,1
007ea5  8B875406           mov ax,[bx+0x654]
007ea9  99                 cwd
007eaa  01066458           add [0x5864],ax
007eae  11166658           adc [0x5866],dx
007eb2  EB0A               jmp short 0x7ebe
007eb4  830664584B         add word [0x5864],byte +0x4b
007eb9  8316665800         adc word [0x5866],byte +0x0
007ebe  B80100             mov ax,0x1
007ec1  50                 push ax
007ec2  B80400             mov ax,0x4
007ec5  50                 push ax
007ec6  9A43045216         call 0x1652:0x443
007ecb  83C404             add sp,byte +0x4
007ece  833E66580F         cmp word [0x5866],byte +0xf
007ed3  7C12               jl 0x7ee7
007ed5  7508               jnz 0x7edf
007ed7  813E64584042       cmp word [0x5864],0x4240
007edd  7208               jc 0x7ee7
007edf  9A420AE707         call 0x7e7:0xa42
007ee4  E97000             jmp 0x7f57
007ee7  837EFE00           cmp word [bp-0x2],byte +0x0
007eeb  7F1A               jg 0x7f07
007eed  7C07               jl 0x7ef6
007eef  817EFCE803         cmp word [bp-0x4],0x3e8
007ef4  7311               jnc 0x7f07
007ef6  833E665800         cmp word [0x5866],byte +0x0
007efb  7F3E               jg 0x7f3b
007efd  7C08               jl 0x7f07
007eff  813E6458E803       cmp word [0x5864],0x3e8
007f05  7334               jnc 0x7f3b
007f07  33D2               xor dx,dx
007f09  B81027             mov ax,0x2710
007f0c  52                 push dx
007f0d  50                 push ax
007f0e  FF366658           push word [0x5866]
007f12  FF366458           push word [0x5864]
007f16  9A81250000         call 0x0:0x2581
007f1b  52                 push dx
007f1c  50                 push ax
007f1d  33D2               xor dx,dx
007f1f  B81027             mov ax,0x2710
007f22  52                 push dx
007f23  50                 push ax
007f24  FF76FE             push word [bp-0x2]
007f27  FF76FC             push word [bp-0x4]
007f2a  9A81250000         call 0x0:0x2581
007f2f  5B                 pop bx
007f30  59                 pop cx
007f31  3BCA               cmp cx,dx
007f33  7F22               jg 0x7f57
007f35  7C04               jl 0x7f3b
007f37  3BD8               cmp bx,ax
007f39  731C               jnc 0x7f57
007f3b  FF069859           inc word [0x5998]
007f3f  A19859             mov ax,[0x5998]
007f42  3D0300             cmp ax,0x3
007f45  7F10               jg 0x7f57
007f47  B80100             mov ax,0x1
007f4a  50                 push ax
007f4b  B80600             mov ax,0x6
007f4e  50                 push ax
007f4f  9A43045216         call 0x1652:0x443
007f54  83C404             add sp,byte +0x4
007f57  8BE5               mov sp,bp
007f59  5D                 pop bp
007f5a  CB                 retf
007f5b  55                 push bp
007f5c  8BEC               mov bp,sp
007f5e  83EC02             sub sp,byte +0x2
007f61  8B4606             mov ax,[bp+0x6]
007f64  BA1600             mov dx,0x16
007f67  F7E2               mul dx
007f69  8BD8               mov bx,ax
007f6b  81C3A059           add bx,0x59a0
007f6f  8CD8               mov ax,ds
007f71  8EC0               mov es,ax
007f73  26FF470A           inc word [es:bx+0xa]
007f77  268B470A           mov ax,[es:bx+0xa]
007f7b  8946FE             mov [bp-0x2],ax
007f7e  837EFE03           cmp word [bp-0x2],byte +0x3
007f82  7D18               jnl 0x7f9c
007f84  8B4606             mov ax,[bp+0x6]
007f87  BA1600             mov dx,0x16
007f8a  F7E2               mul dx
007f8c  8BD8               mov bx,ax
007f8e  81C3A059           add bx,0x59a0
007f92  8CD8               mov ax,ds
007f94  8EC0               mov es,ax
007f96  26FF4708           inc word [es:bx+0x8]
007f9a  EB34               jmp short 0x7fd0
007f9c  8B4606             mov ax,[bp+0x6]
007f9f  BA1600             mov dx,0x16
007fa2  F7E2               mul dx
007fa4  8BD8               mov bx,ax
007fa6  81C3A059           add bx,0x59a0
007faa  8CD8               mov ax,ds
007fac  8EC0               mov es,ax
007fae  26FF4F08           dec word [es:bx+0x8]
007fb2  837EFE04           cmp word [bp-0x2],byte +0x4
007fb6  7C18               jl 0x7fd0
007fb8  8B4606             mov ax,[bp+0x6]
007fbb  BA1600             mov dx,0x16
007fbe  F7E2               mul dx
007fc0  8BD8               mov bx,ax
007fc2  81C3A059           add bx,0x59a0
007fc6  8CD8               mov ax,ds
007fc8  8EC0               mov es,ax
007fca  26C7470A0000       mov word [es:bx+0xa],0x0
007fd0  8BE5               mov sp,bp
007fd2  5D                 pop bp
007fd3  CB                 retf
007fd4  55                 push bp
007fd5  8BEC               mov bp,sp
007fd7  83EC06             sub sp,byte +0x6
007fda  8A4606             mov al,[bp+0x6]
007fdd  98                 cbw
007fde  BB0600             mov bx,0x6
007fe1  99                 cwd
007fe2  F7FB               idiv bx
007fe4  A1A459             mov ax,[0x59a4]
007fe7  BB0600             mov bx,0x6
007fea  52                 push dx
007feb  99                 cwd
007fec  F7FB               idiv bx
007fee  58                 pop ax
007fef  2BC2               sub ax,dx
007ff1  8946FA             mov [bp-0x6],ax
007ff4  8A4606             mov al,[bp+0x6]
007ff7  98                 cbw
007ff8  BB0600             mov bx,0x6
007ffb  99                 cwd
007ffc  F7FB               idiv bx
007ffe  50                 push ax
007fff  A1A459             mov ax,[0x59a4]
008002  BB0600             mov bx,0x6
008005  99                 cwd
008006  F7FB               idiv bx
008008  5A                 pop dx
008009  2BD0               sub dx,ax
00800b  8956FC             mov [bp-0x4],dx
00800e  837EFC00           cmp word [bp-0x4],byte +0x0
008012  7C07               jl 0x801b
008014  C746FE0200         mov word [bp-0x2],0x2
008019  EB0D               jmp short 0x8028
00801b  C746FE0000         mov word [bp-0x2],0x0
008020  8B46FC             mov ax,[bp-0x4]
008023  F7D8               neg ax
008025  8946FC             mov [bp-0x4],ax
008028  837EFA00           cmp word [bp-0x6],byte +0x0
00802c  7C0F               jl 0x803d
00802e  8B46FA             mov ax,[bp-0x6]
008031  3B46FC             cmp ax,[bp-0x4]
008034  7E07               jng 0x803d
008036  C746FE0100         mov word [bp-0x2],0x1
00803b  EB15               jmp short 0x8052
00803d  837EFA00           cmp word [bp-0x6],byte +0x0
008041  7D0F               jnl 0x8052
008043  8B46FA             mov ax,[bp-0x6]
008046  F7D8               neg ax
008048  3B46FC             cmp ax,[bp-0x4]
00804b  7E05               jng 0x8052
00804d  C746FE0300         mov word [bp-0x2],0x3
008052  8B46FE             mov ax,[bp-0x2]
008055  3D0300             cmp ax,0x3
008058  7727               ja 0x8081
00805a  8BD8               mov bx,ax
00805c  D1E3               shl bx,1
00805e  2EFFA7F301         jmp [cs:bx+0x1f3]
008063  050200             add ax,0x2
008066  020B               add cl,[bp+di]
008068  02FB               add bh,bl
00806a  01FE               add si,di
00806c  46                 inc si
00806d  06                 push es
00806e  EB11               jmp short 0x8081
008070  FE4E06             dec byte [bp+0x6]
008073  EB0C               jmp short 0x8081
008075  80460606           add byte [bp+0x6],0x6
008079  EB06               jmp short 0x8081
00807b  806E0606           sub byte [bp+0x6],0x6
00807f  EB00               jmp short 0x8081
008081  8A4606             mov al,[bp+0x6]
008084  98                 cbw
008085  3B06A459           cmp ax,[0x59a4]
008089  7505               jnz 0x8090
00808b  9A5D035216         call 0x1652:0x35d
008090  8B46FE             mov ax,[bp-0x2]
008093  EB00               jmp short 0x8095
008095  8BE5               mov sp,bp
008097  5D                 pop bp
008098  CB                 retf
008099  55                 push bp
00809a  8BEC               mov bp,sp
00809c  83EC08             sub sp,byte +0x8
00809f  8B4606             mov ax,[bp+0x6]
0080a2  BA1600             mov dx,0x16
0080a5  F7E2               mul dx
0080a7  8BD8               mov bx,ax
0080a9  81C3A059           add bx,0x59a0
0080ad  8CD8               mov ax,ds
0080af  8EC0               mov es,ax
0080b1  268B4702           mov ax,[es:bx+0x2]
0080b5  8946FA             mov [bp-0x6],ax
0080b8  8B4606             mov ax,[bp+0x6]
0080bb  BA1600             mov dx,0x16
0080be  F7E2               mul dx
0080c0  8BD8               mov bx,ax
0080c2  81C3A059           add bx,0x59a0
0080c6  8CD8               mov ax,ds
0080c8  8EC0               mov es,ax
0080ca  268B07             mov ax,[es:bx]
0080cd  48                 dec ax
0080ce  3D0400             cmp ax,0x4
0080d1  7603               jna 0x80d6
0080d3  E9D100             jmp 0x81a7
0080d6  8BD8               mov bx,ax
0080d8  D1E3               shl bx,1
0080da  2EFFA76F02         jmp [cs:bx+0x26f]
0080df  37                 aaa
0080e0  030F               add cx,[bx]
0080e2  03B6020F           add si,[bp+0xf02]
0080e6  037902             add di,[bx+di+0x2]
0080e9  16                 push ss
0080ea  8D46FC             lea ax,[bp-0x4]
0080ed  50                 push ax
0080ee  16                 push ss
0080ef  8D46F8             lea ax,[bp-0x8]
0080f2  50                 push ax
0080f3  FF7606             push word [bp+0x6]
0080f6  0E                 push cs
0080f7  E8BF15             call 0x96b9
0080fa  83C40A             add sp,byte +0xa
0080fd  837EFC60           cmp word [bp-0x4],byte +0x60
008101  7E1A               jng 0x811d
008103  817EFCC000         cmp word [bp-0x4],0xc0
008108  7F19               jg 0x8123
00810a  B80200             mov ax,0x2
00810d  50                 push ax
00810e  33C0               xor ax,ax
008110  50                 push ax
008111  9A44087E0A         call 0xa7e:0x844
008116  83C404             add sp,byte +0x4
008119  0BD0               or dx,ax
00811b  7506               jnz 0x8123
00811d  8B46F8             mov ax,[bp-0x8]
008120  8946FA             mov [bp-0x6],ax
008123  E98300             jmp 0x81a9
008126  16                 push ss
008127  8D46FC             lea ax,[bp-0x4]
00812a  50                 push ax
00812b  16                 push ss
00812c  8D46F8             lea ax,[bp-0x8]
00812f  50                 push ax
008130  FF7606             push word [bp+0x6]
008133  0E                 push cs
008134  E88215             call 0x96b9
008137  83C40A             add sp,byte +0xa
00813a  837EFC60           cmp word [bp-0x4],byte +0x60
00813e  7F0B               jg 0x814b
008140  8B46F8             mov ax,[bp-0x8]
008143  05FEFF             add ax,0xfffe
008146  8946FA             mov [bp-0x6],ax
008149  EB32               jmp short 0x817d
00814b  B80A00             mov ax,0xa
00814e  50                 push ax
00814f  33C0               xor ax,ax
008151  50                 push ax
008152  9A44087E0A         call 0xa7e:0x844
008157  83C404             add sp,byte +0x4
00815a  8946FE             mov [bp-0x2],ax
00815d  837EFE02           cmp word [bp-0x2],byte +0x2
008161  7D05               jnl 0x8168
008163  FF46FA             inc word [bp-0x6]
008166  EB15               jmp short 0x817d
008168  837EFE04           cmp word [bp-0x2],byte +0x4
00816c  7D05               jnl 0x8173
00816e  FF4EFA             dec word [bp-0x6]
008171  EB0A               jmp short 0x817d
008173  837EFE06           cmp word [bp-0x2],byte +0x6
008177  7D04               jnl 0x817d
008179  8346FA02           add word [bp-0x6],byte +0x2
00817d  EB2A               jmp short 0x81a9
00817f  B80A00             mov ax,0xa
008182  50                 push ax
008183  33C0               xor ax,ax
008185  50                 push ax
008186  9A44087E0A         call 0xa7e:0x844
00818b  83C404             add sp,byte +0x4
00818e  8946FE             mov [bp-0x2],ax
008191  837EFE00           cmp word [bp-0x2],byte +0x0
008195  7505               jnz 0x819c
008197  FF4EFA             dec word [bp-0x6]
00819a  EB09               jmp short 0x81a5
00819c  837EFE01           cmp word [bp-0x2],byte +0x1
0081a0  7503               jnz 0x81a5
0081a2  FF46FA             inc word [bp-0x6]
0081a5  EB02               jmp short 0x81a9
0081a7  EB00               jmp short 0x81a9
0081a9  837EFA04           cmp word [bp-0x6],byte +0x4
0081ad  7C06               jl 0x81b5
0081af  836EFA04           sub word [bp-0x6],byte +0x4
0081b3  EB0A               jmp short 0x81bf
0081b5  837EFA00           cmp word [bp-0x6],byte +0x0
0081b9  7D04               jnl 0x81bf
0081bb  8346FA04           add word [bp-0x6],byte +0x4
0081bf  8B46FA             mov ax,[bp-0x6]
0081c2  50                 push ax
0081c3  8B4606             mov ax,[bp+0x6]
0081c6  BA1600             mov dx,0x16
0081c9  F7E2               mul dx
0081cb  8BD8               mov bx,ax
0081cd  81C3A059           add bx,0x59a0
0081d1  8CD8               mov ax,ds
0081d3  8EC0               mov es,ax
0081d5  58                 pop ax
0081d6  26894702           mov [es:bx+0x2],ax
0081da  8BE5               mov sp,bp
0081dc  5D                 pop bp
0081dd  CB                 retf
0081de  55                 push bp
0081df  8BEC               mov bp,sp
0081e1  83EC02             sub sp,byte +0x2
0081e4  8B4606             mov ax,[bp+0x6]
0081e7  BA1600             mov dx,0x16
0081ea  F7E2               mul dx
0081ec  8BD8               mov bx,ax
0081ee  81C3A059           add bx,0x59a0
0081f2  8CD8               mov ax,ds
0081f4  8EC0               mov es,ax
0081f6  268B4704           mov ax,[es:bx+0x4]
0081fa  8946FE             mov [bp-0x2],ax
0081fd  8B4606             mov ax,[bp+0x6]
008200  BA1600             mov dx,0x16
008203  F7E2               mul dx
008205  8BD8               mov bx,ax
008207  81C3A059           add bx,0x59a0
00820b  8CD8               mov ax,ds
00820d  8EC0               mov es,ax
00820f  268B07             mov ax,[es:bx]
008212  48                 dec ax
008213  3D0400             cmp ax,0x4
008216  7746               ja 0x825e
008218  8BD8               mov bx,ax
00821a  D1E3               shl bx,1
00821c  2EFFA7B103         jmp [cs:bx+0x3b1]
008221  C803E203           enter 0xe203,0x3
008225  C803BB03           enter 0xbb03,0x3
008229  EE                 out dx,al
00822a  038B5EFE           add cx,[bp+di-0x1a2]
00822e  D1E3               shl bx,1
008230  C787005A0000       mov word [bx+0x5a00],0x0
008236  EB3B               jmp short 0x8273
008238  8B5E06             mov bx,[bp+0x6]
00823b  4B                 dec bx
00823c  D1E3               shl bx,1
00823e  83BF4E0600         cmp word [bx+0x64e],byte +0x0
008243  750D               jnz 0x8252
008245  8B5EFE             mov bx,[bp-0x2]
008248  D1E3               shl bx,1
00824a  C787005A0000       mov word [bx+0x5a00],0x0
008250  EB21               jmp short 0x8273
008252  FF76FE             push word [bp-0x2]
008255  9A7700710F         call 0xf71:0x77
00825a  44                 inc sp
00825b  44                 inc sp
00825c  EB15               jmp short 0x8273
00825e  8B5E06             mov bx,[bp+0x6]
008261  4B                 dec bx
008262  D1E3               shl bx,1
008264  8B874E06           mov ax,[bx+0x64e]
008268  8B5EFE             mov bx,[bp-0x2]
00826b  D1E3               shl bx,1
00826d  8987005A           mov [bx+0x5a00],ax
008271  EB00               jmp short 0x8273
008273  8BE5               mov sp,bp
008275  5D                 pop bp
008276  CB                 retf
008277  55                 push bp
008278  8BEC               mov bp,sp
00827a  83EC08             sub sp,byte +0x8
00827d  8B4608             mov ax,[bp+0x8]
008280  BA1600             mov dx,0x16
008283  F7E2               mul dx
008285  8BD8               mov bx,ax
008287  81C3A059           add bx,0x59a0
00828b  8CD8               mov ax,ds
00828d  8EC0               mov es,ax
00828f  8C46FA             mov [bp-0x6],es
008292  895EF8             mov [bp-0x8],bx
008295  8C5EFE             mov [bp-0x2],ds
008298  C746FCA059         mov word [bp-0x4],0x59a0
00829d  FF7608             push word [bp+0x8]
0082a0  9ABD035216         call 0x1652:0x3bd
0082a5  44                 inc sp
0082a6  44                 inc sp
0082a7  3D0300             cmp ax,0x3
0082aa  7416               jz 0x82c2
0082ac  C45EF8             les bx,[bp-0x8]
0082af  268B4704           mov ax,[es:bx+0x4]
0082b3  3B4606             cmp ax,[bp+0x6]
0082b6  7505               jnz 0x82bd
0082b8  B80100             mov ax,0x1
0082bb  EB02               jmp short 0x82bf
0082bd  33C0               xor ax,ax
0082bf  E95001             jmp 0x8412
0082c2  C45EF8             les bx,[bp-0x8]
0082c5  268B4704           mov ax,[es:bx+0x4]
0082c9  3B4606             cmp ax,[bp+0x6]
0082cc  7403               jz 0x82d1
0082ce  E98800             jmp 0x8359
0082d1  C45EF8             les bx,[bp-0x8]
0082d4  268B4702           mov ax,[es:bx+0x2]
0082d8  3D0300             cmp ax,0x3
0082db  775F               ja 0x833c
0082dd  8BD8               mov bx,ax
0082df  D1E3               shl bx,1
0082e1  2EFFA77604         jmp [cs:bx+0x476]
0082e6  7E04               jng 0x82ec
0082e8  CC                 int3
0082e9  0498               add al,0x98
0082eb  04B2               add al,0xb2
0082ed  04C4               add al,0xc4
0082ef  5E                 pop si
0082f0  F8                 clc
0082f1  268B470C           mov ax,[es:bx+0xc]
0082f5  C45EF8             les bx,[bp-0x8]
0082f8  262B4710           sub ax,[es:bx+0x10]
0082fc  3D0F00             cmp ax,0xf
0082ff  7E05               jng 0x8306
008301  B001               mov al,0x1
008303  E90C01             jmp 0x8412
008306  EB4E               jmp short 0x8356
008308  C45EF8             les bx,[bp-0x8]
00830b  268B4710           mov ax,[es:bx+0x10]
00830f  C45EF8             les bx,[bp-0x8]
008312  262B470C           sub ax,[es:bx+0xc]
008316  3D0F00             cmp ax,0xf
008319  7E05               jng 0x8320
00831b  B001               mov al,0x1
00831d  E9F200             jmp 0x8412
008320  EB34               jmp short 0x8356
008322  C45EF8             les bx,[bp-0x8]
008325  268B470E           mov ax,[es:bx+0xe]
008329  C45EF8             les bx,[bp-0x8]
00832c  262B4712           sub ax,[es:bx+0x12]
008330  3D1800             cmp ax,0x18
008333  7E05               jng 0x833a
008335  B001               mov al,0x1
008337  E9D800             jmp 0x8412
00833a  EB1A               jmp short 0x8356
00833c  C45EF8             les bx,[bp-0x8]
00833f  268B4712           mov ax,[es:bx+0x12]
008343  C45EF8             les bx,[bp-0x8]
008346  262B470E           sub ax,[es:bx+0xe]
00834a  3D1800             cmp ax,0x18
00834d  7E05               jng 0x8354
00834f  B001               mov al,0x1
008351  E9BE00             jmp 0x8412
008354  EB00               jmp short 0x8356
008356  E9B500             jmp 0x840e
008359  C45EF8             les bx,[bp-0x8]
00835c  268B4706           mov ax,[es:bx+0x6]
008360  3B4606             cmp ax,[bp+0x6]
008363  7403               jz 0x8368
008365  E9A600             jmp 0x840e
008368  C45EFC             les bx,[bp-0x4]
00836b  268B4704           mov ax,[es:bx+0x4]
00836f  C45EF8             les bx,[bp-0x8]
008372  263B4704           cmp ax,[es:bx+0x4]
008376  7410               jz 0x8388
008378  C45EFC             les bx,[bp-0x4]
00837b  268B4706           mov ax,[es:bx+0x6]
00837f  C45EF8             les bx,[bp-0x8]
008382  263B4704           cmp ax,[es:bx+0x4]
008386  7505               jnz 0x838d
008388  C606BC6101         mov byte [0x61bc],0x1
00838d  C45EF8             les bx,[bp-0x8]
008390  268B4702           mov ax,[es:bx+0x2]
008394  3D0300             cmp ax,0x3
008397  775C               ja 0x83f5
008399  8BD8               mov bx,ax
00839b  D1E3               shl bx,1
00839d  2EFFA73205         jmp [cs:bx+0x532]
0083a2  3A05               cmp al,[di]
0083a4  8505               test [di],ax
0083a6  53                 push bx
0083a7  056C05             add ax,0x56c
0083aa  C45EF8             les bx,[bp-0x8]
0083ad  268B470C           mov ax,[es:bx+0xc]
0083b1  C45EF8             les bx,[bp-0x8]
0083b4  262B4710           sub ax,[es:bx+0x10]
0083b8  3D0F00             cmp ax,0xf
0083bb  7D04               jnl 0x83c1
0083bd  B001               mov al,0x1
0083bf  EB51               jmp short 0x8412
0083c1  EB4B               jmp short 0x840e
0083c3  C45EF8             les bx,[bp-0x8]
0083c6  268B4710           mov ax,[es:bx+0x10]
0083ca  C45EF8             les bx,[bp-0x8]
0083cd  262B470C           sub ax,[es:bx+0xc]
0083d1  3D0F00             cmp ax,0xf
0083d4  7D04               jnl 0x83da
0083d6  B001               mov al,0x1
0083d8  EB38               jmp short 0x8412
0083da  EB32               jmp short 0x840e
0083dc  C45EF8             les bx,[bp-0x8]
0083df  268B470E           mov ax,[es:bx+0xe]
0083e3  C45EF8             les bx,[bp-0x8]
0083e6  262B4712           sub ax,[es:bx+0x12]
0083ea  3D1800             cmp ax,0x18
0083ed  7D04               jnl 0x83f3
0083ef  B001               mov al,0x1
0083f1  EB1F               jmp short 0x8412
0083f3  EB19               jmp short 0x840e
0083f5  C45EF8             les bx,[bp-0x8]
0083f8  268B4712           mov ax,[es:bx+0x12]
0083fc  C45EF8             les bx,[bp-0x8]
0083ff  262B470E           sub ax,[es:bx+0xe]
008403  3D1800             cmp ax,0x18
008406  7D04               jnl 0x840c
008408  B001               mov al,0x1
00840a  EB06               jmp short 0x8412
00840c  EB00               jmp short 0x840e
00840e  B000               mov al,0x0
008410  EB00               jmp short 0x8412
008412  8BE5               mov sp,bp
008414  5D                 pop bp
008415  CB                 retf
008416  55                 push bp
008417  8BEC               mov bp,sp
008419  83EC0C             sub sp,byte +0xc
00841c  8B4606             mov ax,[bp+0x6]
00841f  BA1600             mov dx,0x16
008422  F7E2               mul dx
008424  8BD8               mov bx,ax
008426  81C3A059           add bx,0x59a0
00842a  8CD8               mov ax,ds
00842c  8EC0               mov es,ax
00842e  8C46FE             mov [bp-0x2],es
008431  895EFC             mov [bp-0x4],bx
008434  B80400             mov ax,0x4
008437  50                 push ax
008438  33C0               xor ax,ax
00843a  50                 push ax
00843b  9A44087E0A         call 0xa7e:0x844
008440  83C404             add sp,byte +0x4
008443  C45EFC             les bx,[bp-0x4]
008446  26894702           mov [es:bx+0x2],ax
00844a  3D0300             cmp ax,0x3
00844d  7603               jna 0x8452
00844f  E9BE00             jmp 0x8510
008452  8BD8               mov bx,ax
008454  D1E3               shl bx,1
008456  2EFFA7EB05         jmp [cs:bx+0x5eb]
00845b  69063006A006       imul ax,[0x630],word 0x6a0
008461  F305C746           rep add ax,0x46c7
008465  F4                 hlt
008466  06                 push es
008467  00C7               add bh,al
008469  46                 inc si
00846a  F8                 clc
00846b  0500B8             add ax,0xb800
00846e  050050             add ax,0x5000
008471  33C0               xor ax,ax
008473  50                 push ax
008474  9A44087E0A         call 0xa7e:0x844
008479  83C404             add sp,byte +0x4
00847c  8946FA             mov [bp-0x6],ax
00847f  8946F6             mov [bp-0xa],ax
008482  8B46F6             mov ax,[bp-0xa]
008485  BA0600             mov dx,0x6
008488  F7E2               mul dx
00848a  050500             add ax,0x5
00848d  C45EFC             les bx,[bp-0x4]
008490  26894706           mov [es:bx+0x6],ax
008494  C45EFC             les bx,[bp-0x4]
008497  26C747080900       mov word [es:bx+0x8],0x9
00849d  E9A100             jmp 0x8541
0084a0  C746F4FFFF         mov word [bp-0xc],0xffff
0084a5  C746F80000         mov word [bp-0x8],0x0
0084aa  B80500             mov ax,0x5
0084ad  50                 push ax
0084ae  33C0               xor ax,ax
0084b0  50                 push ax
0084b1  9A44087E0A         call 0xa7e:0x844
0084b6  83C404             add sp,byte +0x4
0084b9  8946FA             mov [bp-0x6],ax
0084bc  8946F6             mov [bp-0xa],ax
0084bf  8B46F6             mov ax,[bp-0xa]
0084c2  BA0600             mov dx,0x6
0084c5  F7E2               mul dx
0084c7  C45EFC             les bx,[bp-0x4]
0084ca  26894706           mov [es:bx+0x6],ax
0084ce  C45EFC             les bx,[bp-0x4]
0084d1  26C747080300       mov word [es:bx+0x8],0x3
0084d7  EB68               jmp short 0x8541
0084d9  B80600             mov ax,0x6
0084dc  50                 push ax
0084dd  33C0               xor ax,ax
0084df  50                 push ax
0084e0  9A44087E0A         call 0xa7e:0x844
0084e5  83C404             add sp,byte +0x4
0084e8  8946F8             mov [bp-0x8],ax
0084eb  8946F4             mov [bp-0xc],ax
0084ee  C746F60500         mov word [bp-0xa],0x5
0084f3  C746FA0400         mov word [bp-0x6],0x4
0084f8  8B46F4             mov ax,[bp-0xc]
0084fb  051800             add ax,0x18
0084fe  C45EFC             les bx,[bp-0x4]
008501  26894706           mov [es:bx+0x6],ax
008505  C45EFC             les bx,[bp-0x4]
008508  26C747080000       mov word [es:bx+0x8],0x0
00850e  EB31               jmp short 0x8541
008510  B80600             mov ax,0x6
008513  50                 push ax
008514  33C0               xor ax,ax
008516  50                 push ax
008517  9A44087E0A         call 0xa7e:0x844
00851c  83C404             add sp,byte +0x4
00851f  8946F8             mov [bp-0x8],ax
008522  8946F4             mov [bp-0xc],ax
008525  C45EFC             les bx,[bp-0x4]
008528  26894706           mov [es:bx+0x6],ax
00852c  C746F6FFFF         mov word [bp-0xa],0xffff
008531  C746FA0000         mov word [bp-0x6],0x0
008536  C45EFC             les bx,[bp-0x4]
008539  26C747080600       mov word [es:bx+0x8],0x6
00853f  EB00               jmp short 0x8541
008541  C45EFC             les bx,[bp-0x4]
008544  26C7470A0000       mov word [es:bx+0xa],0x0
00854a  C45EFC             les bx,[bp-0x4]
00854d  26C74704FFFF       mov word [es:bx+0x4],0xffff
008553  8B46F4             mov ax,[bp-0xc]
008556  BA3000             mov dx,0x30
008559  F7E2               mul dx
00855b  051400             add ax,0x14
00855e  C45EFC             les bx,[bp-0x4]
008561  2689470E           mov [es:bx+0xe],ax
008565  8B46F6             mov ax,[bp-0xa]
008568  BA1E00             mov dx,0x1e
00856b  F7E2               mul dx
00856d  051A00             add ax,0x1a
008570  C45EFC             les bx,[bp-0x4]
008573  2689470C           mov [es:bx+0xc],ax
008577  8B46F8             mov ax,[bp-0x8]
00857a  BA3000             mov dx,0x30
00857d  F7E2               mul dx
00857f  051400             add ax,0x14
008582  C45EFC             les bx,[bp-0x4]
008585  26894712           mov [es:bx+0x12],ax
008589  8B46FA             mov ax,[bp-0x6]
00858c  BA1E00             mov dx,0x1e
00858f  F7E2               mul dx
008591  051A00             add ax,0x1a
008594  C45EFC             les bx,[bp-0x4]
008597  26894710           mov [es:bx+0x10],ax
00859b  B80200             mov ax,0x2
00859e  50                 push ax
00859f  33C0               xor ax,ax
0085a1  50                 push ax
0085a2  9A14055216         call 0x1652:0x514
0085a7  83C404             add sp,byte +0x4
0085aa  B85A00             mov ax,0x5a
0085ad  50                 push ax
0085ae  33C0               xor ax,ax
0085b0  50                 push ax
0085b1  9A37055216         call 0x1652:0x537
0085b6  83C404             add sp,byte +0x4
0085b9  0E                 push cs
0085ba  E84F16             call 0x9c0c
0085bd  8BE5               mov sp,bp
0085bf  5D                 pop bp
0085c0  CB                 retf
0085c1  55                 push bp
0085c2  8BEC               mov bp,sp
0085c4  83EC10             sub sp,byte +0x10
0085c7  B81E00             mov ax,0x1e
0085ca  50                 push ax
0085cb  33C0               xor ax,ax
0085cd  50                 push ax
0085ce  9A44087E0A         call 0xa7e:0x844
0085d3  83C404             add sp,byte +0x4
0085d6  050F00             add ax,0xf
0085d9  50                 push ax
0085da  33C0               xor ax,ax
0085dc  50                 push ax
0085dd  9A37055216         call 0x1652:0x537
0085e2  83C404             add sp,byte +0x4
0085e5  A1A459             mov ax,[0x59a4]
0085e8  8946F0             mov [bp-0x10],ax
0085eb  8B5EF0             mov bx,[bp-0x10]
0085ee  D1E3               shl bx,1
0085f0  83BF005A00         cmp word [bx+0x5a00],byte +0x0
0085f5  7F1F               jg 0x8616
0085f7  8B5EF0             mov bx,[bp-0x10]
0085fa  D1E3               shl bx,1
0085fc  83BF005A00         cmp word [bx+0x5a00],byte +0x0
008601  7D20               jnl 0x8623
008603  B80A00             mov ax,0xa
008606  50                 push ax
008607  33C0               xor ax,ax
008609  50                 push ax
00860a  9A44087E0A         call 0xa7e:0x844
00860f  83C404             add sp,byte +0x4
008612  0BD0               or dx,ax
008614  750D               jnz 0x8623
008616  B020               mov al,0x20
008618  50                 push ax
008619  9A2E025216         call 0x1652:0x22e
00861e  44                 inc sp
00861f  44                 inc sp
008620  E9F300             jmp 0x8716
008623  B80400             mov ax,0x4
008626  50                 push ax
008627  33C0               xor ax,ax
008629  50                 push ax
00862a  9A44087E0A         call 0xa7e:0x844
00862f  83C404             add sp,byte +0x4
008632  8946FA             mov [bp-0x6],ax
008635  8B46F0             mov ax,[bp-0x10]
008638  BB0600             mov bx,0x6
00863b  99                 cwd
00863c  F7FB               idiv bx
00863e  8956F2             mov [bp-0xe],dx
008641  8B46F0             mov ax,[bp-0x10]
008644  BB0600             mov bx,0x6
008647  99                 cwd
008648  F7FB               idiv bx
00864a  8946F4             mov [bp-0xc],ax
00864d  C746FC0000         mov word [bp-0x4],0x0
008652  E97D00             jmp 0x86d2
008655  8B46F2             mov ax,[bp-0xe]
008658  8946F6             mov [bp-0xa],ax
00865b  8B46F4             mov ax,[bp-0xc]
00865e  8946F8             mov [bp-0x8],ax
008661  8B46FA             mov ax,[bp-0x6]
008664  3D0300             cmp ax,0x3
008667  7725               ja 0x868e
008669  8BD8               mov bx,ax
00866b  D1E3               shl bx,1
00866d  2EFFA70208         jmp [cs:bx+0x802]
008672  0A08               or cl,[bx+si]
008674  0F08               invd
008676  1408               adc al,0x8
008678  1908               sbb [bx+si],cx
00867a  FF4EF8             dec word [bp-0x8]
00867d  EB0F               jmp short 0x868e
00867f  FF46F6             inc word [bp-0xa]
008682  EB0A               jmp short 0x868e
008684  FF46F8             inc word [bp-0x8]
008687  EB05               jmp short 0x868e
008689  FF4EF6             dec word [bp-0xa]
00868c  EB00               jmp short 0x868e
00868e  837EF600           cmp word [bp-0xa],byte +0x0
008692  7C2E               jl 0x86c2
008694  837EF606           cmp word [bp-0xa],byte +0x6
008698  7D28               jnl 0x86c2
00869a  837EF800           cmp word [bp-0x8],byte +0x0
00869e  7C22               jl 0x86c2
0086a0  837EF805           cmp word [bp-0x8],byte +0x5
0086a4  7D1C               jnl 0x86c2
0086a6  8B46F8             mov ax,[bp-0x8]
0086a9  BA0600             mov dx,0x6
0086ac  F7E2               mul dx
0086ae  0346F6             add ax,[bp-0xa]
0086b1  8946F0             mov [bp-0x10],ax
0086b4  8B5EF0             mov bx,[bp-0x10]
0086b7  D1E3               shl bx,1
0086b9  83BF005A00         cmp word [bx+0x5a00],byte +0x0
0086be  7E02               jng 0x86c2
0086c0  EB19               jmp short 0x86db
0086c2  8B46FA             mov ax,[bp-0x6]
0086c5  40                 inc ax
0086c6  BB0400             mov bx,0x4
0086c9  99                 cwd
0086ca  F7FB               idiv bx
0086cc  8956FA             mov [bp-0x6],dx
0086cf  FF46FC             inc word [bp-0x4]
0086d2  837EFC04           cmp word [bp-0x4],byte +0x4
0086d6  7D03               jnl 0x86db
0086d8  E97AFF             jmp 0x8655
0086db  8B46FA             mov ax,[bp-0x6]
0086de  3D0300             cmp ax,0x3
0086e1  7729               ja 0x870c
0086e3  8BD8               mov bx,ax
0086e5  D1E3               shl bx,1
0086e7  2EFFA77C08         jmp [cs:bx+0x87c]
0086ec  8408               test [bx+si],cl
0086ee  8A08               mov cl,[bx+si]
0086f0  90                 nop
0086f1  089608C6           or [bp-0x39f8],dl
0086f5  46                 inc si
0086f6  FF49EB             dec word [bx+di-0x15]
0086f9  12C6               adc al,dh
0086fb  46                 inc si
0086fc  FF4BEB             dec word [bp+di-0x15]
0086ff  0CC6               or al,0xc6
008701  46                 inc si
008702  FF4DEB             dec word [di-0x15]
008705  06                 push es
008706  C646FF4A           mov byte [bp-0x1],0x4a
00870a  EB00               jmp short 0x870c
00870c  FF76FF             push word [bp-0x1]
00870f  9A2E025216         call 0x1652:0x22e
008714  44                 inc sp
008715  44                 inc sp
008716  8BE5               mov sp,bp
008718  5D                 pop bp
008719  CB                 retf
00871a  55                 push bp
00871b  8BEC               mov bp,sp
00871d  83EC08             sub sp,byte +0x8
008720  8B4606             mov ax,[bp+0x6]
008723  BA1600             mov dx,0x16
008726  F7E2               mul dx
008728  8BD8               mov bx,ax
00872a  81C3A059           add bx,0x59a0
00872e  8CD8               mov ax,ds
008730  8EC0               mov es,ax
008732  8C46FE             mov [bp-0x2],es
008735  895EFC             mov [bp-0x4],bx
008738  C45EFC             les bx,[bp-0x4]
00873b  268B4702           mov ax,[es:bx+0x2]
00873f  3D0300             cmp ax,0x3
008742  7603               jna 0x8747
008744  E98700             jmp 0x87ce
008747  8BD8               mov bx,ax
008749  D1E3               shl bx,1
00874b  2EFFA7E008         jmp [cs:bx+0x8e0]
008750  E8080F             call 0x965b
008753  0938               or [bx+si],di
008755  095E09             or [bp+0x9],bx
008758  A1B65A             mov ax,[0x5ab6]
00875b  C45EFC             les bx,[bp-0x4]
00875e  2629470C           sub [es:bx+0xc],ax
008762  C45EFC             les bx,[bp-0x4]
008765  268B470C           mov ax,[es:bx+0xc]
008769  C45EFC             les bx,[bp-0x4]
00876c  263B4710           cmp ax,[es:bx+0x10]
008770  7F05               jg 0x8777
008772  B80100             mov ax,0x1
008775  EB02               jmp short 0x8779
008777  33C0               xor ax,ax
008779  8846FB             mov [bp-0x5],al
00877c  E97800             jmp 0x87f7
00877f  A1B45A             mov ax,[0x5ab4]
008782  C45EFC             les bx,[bp-0x4]
008785  2601470E           add [es:bx+0xe],ax
008789  C45EFC             les bx,[bp-0x4]
00878c  268B470E           mov ax,[es:bx+0xe]
008790  050400             add ax,0x4
008793  C45EFC             les bx,[bp-0x4]
008796  263B4712           cmp ax,[es:bx+0x12]
00879a  7C05               jl 0x87a1
00879c  B80100             mov ax,0x1
00879f  EB02               jmp short 0x87a3
0087a1  33C0               xor ax,ax
0087a3  8846FB             mov [bp-0x5],al
0087a6  EB4F               jmp short 0x87f7
0087a8  A1B65A             mov ax,[0x5ab6]
0087ab  C45EFC             les bx,[bp-0x4]
0087ae  2601470C           add [es:bx+0xc],ax
0087b2  C45EFC             les bx,[bp-0x4]
0087b5  268B470C           mov ax,[es:bx+0xc]
0087b9  C45EFC             les bx,[bp-0x4]
0087bc  263B4710           cmp ax,[es:bx+0x10]
0087c0  7C05               jl 0x87c7
0087c2  B80100             mov ax,0x1
0087c5  EB02               jmp short 0x87c9
0087c7  33C0               xor ax,ax
0087c9  8846FB             mov [bp-0x5],al
0087cc  EB29               jmp short 0x87f7
0087ce  A1B45A             mov ax,[0x5ab4]
0087d1  C45EFC             les bx,[bp-0x4]
0087d4  2629470E           sub [es:bx+0xe],ax
0087d8  C45EFC             les bx,[bp-0x4]
0087db  268B470E           mov ax,[es:bx+0xe]
0087df  05FCFF             add ax,0xfffc
0087e2  C45EFC             les bx,[bp-0x4]
0087e5  263B4712           cmp ax,[es:bx+0x12]
0087e9  7F05               jg 0x87f0
0087eb  B80100             mov ax,0x1
0087ee  EB02               jmp short 0x87f2
0087f0  33C0               xor ax,ax
0087f2  8846FB             mov [bp-0x5],al
0087f5  EB00               jmp short 0x87f7
0087f7  C45EFC             les bx,[bp-0x4]
0087fa  268B4704           mov ax,[es:bx+0x4]
0087fe  8946F8             mov [bp-0x8],ax
008801  837EF8FF           cmp word [bp-0x8],byte -0x1
008805  7409               jz 0x8810
008807  FF76F8             push word [bp-0x8]
00880a  0E                 push cs
00880b  E84F19             call 0xa15d
00880e  44                 inc sp
00880f  44                 inc sp
008810  C45EFC             les bx,[bp-0x4]
008813  268B4706           mov ax,[es:bx+0x6]
008817  8946F8             mov [bp-0x8],ax
00881a  837EF8FF           cmp word [bp-0x8],byte -0x1
00881e  7409               jz 0x8829
008820  FF76F8             push word [bp-0x8]
008823  0E                 push cs
008824  E83619             call 0xa15d
008827  44                 inc sp
008828  44                 inc sp
008829  807EFB00           cmp byte [bp-0x5],0x0
00882d  750B               jnz 0x883a
00882f  FF7606             push word [bp+0x6]
008832  0E                 push cs
008833  E825F7             call 0x7f5b
008836  44                 inc sp
008837  44                 inc sp
008838  EB35               jmp short 0x886f
00883a  C45EFC             les bx,[bp-0x4]
00883d  268B5712           mov dx,[es:bx+0x12]
008841  268B4710           mov ax,[es:bx+0x10]
008845  C45EFC             les bx,[bp-0x4]
008848  2689570E           mov [es:bx+0xe],dx
00884c  2689470C           mov [es:bx+0xc],ax
008850  C45EFC             les bx,[bp-0x4]
008853  268B5F04           mov bx,[es:bx+0x4]
008857  80A73C5ABF         and byte [bx+0x5a3c],0xbf
00885c  8B46F8             mov ax,[bp-0x8]
00885f  C45EFC             les bx,[bp-0x4]
008862  26894704           mov [es:bx+0x4],ax
008866  C45EFC             les bx,[bp-0x4]
008869  26C74706FFFF       mov word [es:bx+0x6],0xffff
00886f  8A46FB             mov al,[bp-0x5]
008872  EB00               jmp short 0x8874
008874  8BE5               mov sp,bp
008876  5D                 pop bp
008877  CB                 retf
008878  55                 push bp
008879  8BEC               mov bp,sp
00887b  B80400             mov ax,0x4
00887e  50                 push ax
00887f  9ABD035216         call 0x1652:0x3bd
008884  8BE5               mov sp,bp
008886  3D0400             cmp ax,0x4
008889  7521               jnz 0x88ac
00888b  8B4606             mov ax,[bp+0x6]
00888e  BA1600             mov dx,0x16
008891  F7E2               mul dx
008893  8BD8               mov bx,ax
008895  81C3A059           add bx,0x59a0
008899  8CD8               mov ax,ds
00889b  8EC0               mov es,ax
00889d  268B4704           mov ax,[es:bx+0x4]
0088a1  3B06A459           cmp ax,[0x59a4]
0088a5  7505               jnz 0x88ac
0088a7  B80100             mov ax,0x1
0088aa  EB02               jmp short 0x88ae
0088ac  33C0               xor ax,ax
0088ae  EB00               jmp short 0x88b0
0088b0  5D                 pop bp
0088b1  CB                 retf
0088b2  33D2               xor dx,dx
0088b4  B80100             mov ax,0x1
0088b7  52                 push dx
0088b8  50                 push ax
0088b9  9A5A075216         call 0x1652:0x75a
0088be  83C404             add sp,byte +0x4
0088c1  803E6C5900         cmp byte [0x596c],0x0
0088c6  7553               jnz 0x891b
0088c8  9A7E005B0C         call 0xc5b:0x7e
0088cd  B80700             mov ax,0x7
0088d0  50                 push ax
0088d1  9AF8021812         call 0x1218:0x2f8
0088d6  44                 inc sp
0088d7  44                 inc sp
0088d8  9ABE021812         call 0x1218:0x2be
0088dd  9AA9015B0C         call 0xc5b:0x1a9
0088e2  3D0100             cmp ax,0x1
0088e5  7512               jnz 0x88f9
0088e7  B80400             mov ax,0x4
0088ea  50                 push ax
0088eb  B86400             mov ax,0x64
0088ee  50                 push ax
0088ef  9A14055216         call 0x1652:0x514
0088f4  83C404             add sp,byte +0x4
0088f7  EB10               jmp short 0x8909
0088f9  B80700             mov ax,0x7
0088fc  50                 push ax
0088fd  B86400             mov ax,0x64
008900  50                 push ax
008901  9A14055216         call 0x1652:0x514
008906  83C404             add sp,byte +0x4
008909  B80100             mov ax,0x1
00890c  50                 push ax
00890d  B80200             mov ax,0x2
008910  50                 push ax
008911  9A43045216         call 0x1652:0x443
008916  83C404             add sp,byte +0x4
008919  EB20               jmp short 0x893b
00891b  B80300             mov ax,0x3
00891e  50                 push ax
00891f  B86400             mov ax,0x64
008922  50                 push ax
008923  9A14055216         call 0x1652:0x514
008928  83C404             add sp,byte +0x4
00892b  B80100             mov ax,0x1
00892e  50                 push ax
00892f  B80200             mov ax,0x2
008932  50                 push ax
008933  9A43045216         call 0x1652:0x443
008938  83C404             add sp,byte +0x4
00893b  CB                 retf
00893c  55                 push bp
00893d  8BEC               mov bp,sp
00893f  83EC04             sub sp,byte +0x4
008942  FF7606             push word [bp+0x6]
008945  9AA1035216         call 0x1652:0x3a1
00894a  44                 inc sp
00894b  44                 inc sp
00894c  8956FE             mov [bp-0x2],dx
00894f  8946FC             mov [bp-0x4],ax
008952  8B56FE             mov dx,[bp-0x2]
008955  8B46FC             mov ax,[bp-0x4]
008958  EB00               jmp short 0x895a
00895a  8BE5               mov sp,bp
00895c  5D                 pop bp
00895d  CB                 retf
00895e  55                 push bp
00895f  8BEC               mov bp,sp
008961  83EC02             sub sp,byte +0x2
008964  B80300             mov ax,0x3
008967  50                 push ax
008968  33C0               xor ax,ax
00896a  50                 push ax
00896b  9A44087E0A         call 0xa7e:0x844
008970  83C404             add sp,byte +0x4
008973  050100             add ax,0x1
008976  83D200             adc dx,byte +0x0
008979  33C9               xor cx,cx
00897b  BB0600             mov bx,0x6
00897e  9A08240000         call 0x0:0x2408
008983  50                 push ax
008984  B80400             mov ax,0x4
008987  50                 push ax
008988  33C0               xor ax,ax
00898a  50                 push ax
00898b  9A44087E0A         call 0xa7e:0x844
008990  83C404             add sp,byte +0x4
008993  5A                 pop dx
008994  03D0               add dx,ax
008996  42                 inc dx
008997  8956FE             mov [bp-0x2],dx
00899a  8B5EFE             mov bx,[bp-0x2]
00899d  80BF8A5A00         cmp byte [bx+0x5a8a],0x0
0089a2  75C0               jnz 0x8964
0089a4  8B46FE             mov ax,[bp-0x2]
0089a7  EB00               jmp short 0x89a9
0089a9  8BE5               mov sp,bp
0089ab  5D                 pop bp
0089ac  CB                 retf
0089ad  803E6C5900         cmp byte [0x596c],0x0
0089b2  751B               jnz 0x89cf
0089b4  9A86080000         call 0x0:0x886
0089b9  0AC0               or al,al
0089bb  740A               jz 0x89c7
0089bd  C6068C0500         mov byte [0x58c],0x0
0089c2  9A0000D210         call 0x10d2:0x0
0089c7  C706B25AFFFF       mov word [0x5ab2],0xffff
0089cd  EB39               jmp short 0x8a08
0089cf  803EBA6100         cmp byte [0x61ba],0x0
0089d4  7420               jz 0x89f6
0089d6  9A86080000         call 0x0:0x886
0089db  0AC0               or al,al
0089dd  7417               jz 0x89f6
0089df  803E8C0500         cmp byte [0x58c],0x0
0089e4  7510               jnz 0x89f6
0089e6  B89000             mov ax,0x90
0089e9  50                 push ax
0089ea  9A0B00D210         call 0x10d2:0xb
0089ef  44                 inc sp
0089f0  44                 inc sp
0089f1  C6068C0501         mov byte [0x58c],0x1
0089f6  B80900             mov ax,0x9
0089f9  50                 push ax
0089fa  33C0               xor ax,ax
0089fc  50                 push ax
0089fd  9A44087E0A         call 0xa7e:0x844
008a02  83C404             add sp,byte +0x4
008a05  A3B25A             mov [0x5ab2],ax
008a08  A1B25A             mov ax,[0x5ab2]
008a0b  40                 inc ax
008a0c  A36858             mov [0x5868],ax
008a0f  C70698590300       mov word [0x5998],0x3
008a15  C70666580000       mov word [0x5866],0x0
008a1b  C70664580000       mov word [0x5864],0x0
008a21  C6069A5900         mov byte [0x599a],0x0
008a26  9A9401710F         call 0xf71:0x194
008a2b  9A1919E707         call 0x7e7:0x1919
008a30  CB                 retf
008a31  55                 push bp
008a32  8BEC               mov bp,sp
008a34  83EC16             sub sp,byte +0x16
008a37  A1A459             mov ax,[0x59a4]
008a3a  8946EA             mov [bp-0x16],ax
008a3d  8B5EEA             mov bx,[bp-0x16]
008a40  D1E3               shl bx,1
008a42  83BF005A00         cmp word [bx+0x5a00],byte +0x0
008a47  7503               jnz 0x8a4c
008a49  E9C000             jmp 0x8b0c
008a4c  8B5EEA             mov bx,[bp-0x16]
008a4f  80BF3C5A10         cmp byte [bx+0x5a3c],0x10
008a54  7503               jnz 0x8a59
008a56  E9B300             jmp 0x8b0c
008a59  8B5EEA             mov bx,[bp-0x16]
008a5c  D1E3               shl bx,1
008a5e  83BF005A00         cmp word [bx+0x5a00],byte +0x0
008a63  7E0D               jng 0x8a72
008a65  B80700             mov ax,0x7
008a68  50                 push ax
008a69  9A0B00D210         call 0x10d2:0xb
008a6e  44                 inc sp
008a6f  44                 inc sp
008a70  EB0B               jmp short 0x8a7d
008a72  B80800             mov ax,0x8
008a75  50                 push ax
008a76  9A0B00D210         call 0x10d2:0xb
008a7b  44                 inc sp
008a7c  44                 inc sp
008a7d  8B5EEA             mov bx,[bp-0x16]
008a80  D1E3               shl bx,1
008a82  8B87005A           mov ax,[bx+0x5a00]
008a86  A3B459             mov [0x59b4],ax
008a89  8B5EEA             mov bx,[bp-0x16]
008a8c  D1E3               shl bx,1
008a8e  C787005A0000       mov word [bx+0x5a00],0x0
008a94  8B5EEA             mov bx,[bp-0x16]
008a97  808F3C5A80         or byte [bx+0x5a3c],0x80
008a9c  C706A8590C00       mov word [0x59a8],0xc
008aa2  C706AA590000       mov word [0x59aa],0x0
008aa8  FF76EA             push word [bp-0x16]
008aab  0E                 push cs
008aac  E8AE16             call 0xa15d
008aaf  44                 inc sp
008ab0  44                 inc sp
008ab1  8D5EEC             lea bx,[bp-0x14]
008ab4  16                 push ss
008ab5  53                 push bx
008ab6  33C0               xor ax,ax
008ab8  50                 push ax
008ab9  9A2F035216         call 0x1652:0x32f
008abe  44                 inc sp
008abf  44                 inc sp
008ac0  52                 push dx
008ac1  50                 push ax
008ac2  B91400             mov cx,0x14
008ac5  9A40260000         call 0x0:0x2640
008aca  C746F20200         mov word [bp-0xe],0x2
008acf  C746FE0000         mov word [bp-0x2],0x0
008ad4  C746FC0000         mov word [bp-0x4],0x0
008ad9  C746FA0000         mov word [bp-0x6],0x0
008ade  C746F80100         mov word [bp-0x8],0x1
008ae3  33D2               xor dx,dx
008ae5  B80100             mov ax,0x1
008ae8  8956F6             mov [bp-0xa],dx
008aeb  8946F4             mov [bp-0xc],ax
008aee  C746F00500         mov word [bp-0x10],0x5
008af3  8D5EEC             lea bx,[bp-0x14]
008af6  8CD2               mov dx,ss
008af8  8BC3               mov ax,bx
008afa  B91400             mov cx,0x14
008afd  9A5C260000         call 0x0:0x265c
008b02  9A7E045216         call 0x1652:0x47e
008b07  83C414             add sp,byte +0x14
008b0a  EB04               jmp short 0x8b10
008b0c  0E                 push cs
008b0d  E8910F             call 0x9aa1
008b10  8BE5               mov sp,bp
008b12  5D                 pop bp
008b13  CB                 retf
008b14  55                 push bp
008b15  8BEC               mov bp,sp
008b17  83EC06             sub sp,byte +0x6
008b1a  C706A0590000       mov word [0x59a0],0x0
008b20  B80400             mov ax,0x4
008b23  50                 push ax
008b24  33C0               xor ax,ax
008b26  50                 push ax
008b27  9A44087E0A         call 0xa7e:0x844
008b2c  83C404             add sp,byte +0x4
008b2f  40                 inc ax
008b30  8946FC             mov [bp-0x4],ax
008b33  B80300             mov ax,0x3
008b36  50                 push ax
008b37  33C0               xor ax,ax
008b39  50                 push ax
008b3a  9A44087E0A         call 0xa7e:0x844
008b3f  83C404             add sp,byte +0x4
008b42  40                 inc ax
008b43  8946FE             mov [bp-0x2],ax
008b46  8B46FE             mov ax,[bp-0x2]
008b49  BA0600             mov dx,0x6
008b4c  F7E2               mul dx
008b4e  0346FC             add ax,[bp-0x4]
008b51  8946FA             mov [bp-0x6],ax
008b54  8B46FA             mov ax,[bp-0x6]
008b57  99                 cwd
008b58  89168606           mov [0x686],dx
008b5c  A38406             mov [0x684],ax
008b5f  8B5EFA             mov bx,[bp-0x6]
008b62  D1E3               shl bx,1
008b64  C787005A0000       mov word [bx+0x5a00],0x0
008b6a  B8FFFF             mov ax,0xffff
008b6d  A3A659             mov [0x59a6],ax
008b70  A3A459             mov [0x59a4],ax
008b73  8B46FC             mov ax,[bp-0x4]
008b76  BA3000             mov dx,0x30
008b79  F7E2               mul dx
008b7b  051400             add ax,0x14
008b7e  A3B259             mov [0x59b2],ax
008b81  A3AE59             mov [0x59ae],ax
008b84  8B46FE             mov ax,[bp-0x2]
008b87  BA1E00             mov dx,0x1e
008b8a  F7E2               mul dx
008b8c  051A00             add ax,0x1a
008b8f  A3B059             mov [0x59b0],ax
008b92  A3AC59             mov [0x59ac],ax
008b95  BB7406             mov bx,0x674
008b98  8CDA               mov dx,ds
008b9a  8BC3               mov ax,bx
008b9c  B91400             mov cx,0x14
008b9f  9A5C260000         call 0x0:0x265c
008ba4  9AAF015216         call 0x1652:0x1af
008ba9  83C414             add sp,byte +0x14
008bac  C606001801         mov byte [0x1800],0x1
008bb1  C606FE1701         mov byte [0x17fe],0x1
008bb6  8BE5               mov sp,bp
008bb8  5D                 pop bp
008bb9  CB                 retf
008bba  55                 push bp
008bbb  8BEC               mov bp,sp
008bbd  83EC08             sub sp,byte +0x8
008bc0  A1A459             mov ax,[0x59a4]
008bc3  8946F8             mov [bp-0x8],ax
008bc6  8B46F8             mov ax,[bp-0x8]
008bc9  BB0600             mov bx,0x6
008bcc  99                 cwd
008bcd  F7FB               idiv bx
008bcf  8956FC             mov [bp-0x4],dx
008bd2  8B46F8             mov ax,[bp-0x8]
008bd5  BB0600             mov bx,0x6
008bd8  99                 cwd
008bd9  F7FB               idiv bx
008bdb  8946FE             mov [bp-0x2],ax
008bde  8B4606             mov ax,[bp+0x6]
008be1  3D0300             cmp ax,0x3
008be4  7739               ja 0x8c1f
008be6  8BD8               mov bx,ax
008be8  D1E3               shl bx,1
008bea  2EFFA77F0D         jmp [cs:bx+0xd7f]
008bef  870D               xchg cx,[di]
008bf1  91                 xchg ax,cx
008bf2  0D9B0D             or ax,0xd9b
008bf5  A5                 movsw
008bf6  0DFF4E             or ax,0x4eff
008bf9  FEC7               inc bh
008bfb  46                 inc si
008bfc  FA                 cli
008bfd  0200               add al,[bx+si]
008bff  EB25               jmp short 0x8c26
008c01  FF46FC             inc word [bp-0x4]
008c04  C746FA0500         mov word [bp-0x6],0x5
008c09  EB1B               jmp short 0x8c26
008c0b  FF46FE             inc word [bp-0x2]
008c0e  C746FA0800         mov word [bp-0x6],0x8
008c13  EB11               jmp short 0x8c26
008c15  FF4EFC             dec word [bp-0x4]
008c18  C746FA0B00         mov word [bp-0x6],0xb
008c1d  EB07               jmp short 0x8c26
008c1f  C746FCFFFF         mov word [bp-0x4],0xffff
008c24  EB00               jmp short 0x8c26
008c26  837EFC00           cmp word [bp-0x4],byte +0x0
008c2a  7D03               jnl 0x8c2f
008c2c  E99100             jmp 0x8cc0
008c2f  837EFC06           cmp word [bp-0x4],byte +0x6
008c33  7C03               jl 0x8c38
008c35  E98800             jmp 0x8cc0
008c38  837EFE00           cmp word [bp-0x2],byte +0x0
008c3c  7D03               jnl 0x8c41
008c3e  E97F00             jmp 0x8cc0
008c41  837EFE05           cmp word [bp-0x2],byte +0x5
008c45  7D79               jnl 0x8cc0
008c47  8B4606             mov ax,[bp+0x6]
008c4a  A3A259             mov [0x59a2],ax
008c4d  8B46FC             mov ax,[bp-0x4]
008c50  BA3000             mov dx,0x30
008c53  F7E2               mul dx
008c55  051400             add ax,0x14
008c58  A3B259             mov [0x59b2],ax
008c5b  8B46FE             mov ax,[bp-0x2]
008c5e  BA1E00             mov dx,0x1e
008c61  F7E2               mul dx
008c63  051A00             add ax,0x1a
008c66  A3B059             mov [0x59b0],ax
008c69  8B46FE             mov ax,[bp-0x2]
008c6c  BA0600             mov dx,0x6
008c6f  F7E2               mul dx
008c71  0346FC             add ax,[bp-0x4]
008c74  A3A659             mov [0x59a6],ax
008c77  8B46FA             mov ax,[bp-0x6]
008c7a  A3A859             mov [0x59a8],ax
008c7d  C706AA590200       mov word [0x59aa],0x2
008c83  FF76F8             push word [bp-0x8]
008c86  0E                 push cs
008c87  E8D314             call 0xa15d
008c8a  44                 inc sp
008c8b  44                 inc sp
008c8c  B80300             mov ax,0x3
008c8f  50                 push ax
008c90  33C0               xor ax,ax
008c92  50                 push ax
008c93  9A14055216         call 0x1652:0x514
008c98  83C404             add sp,byte +0x4
008c9b  B80200             mov ax,0x2
008c9e  50                 push ax
008c9f  33C0               xor ax,ax
008ca1  50                 push ax
008ca2  9A6A055216         call 0x1652:0x56a
008ca7  83C404             add sp,byte +0x4
008caa  B80100             mov ax,0x1
008cad  50                 push ax
008cae  33C0               xor ax,ax
008cb0  50                 push ax
008cb1  9A37055216         call 0x1652:0x537
008cb6  83C404             add sp,byte +0x4
008cb9  C606FE1700         mov byte [0x17fe],0x0
008cbe  EB04               jmp short 0x8cc4
008cc0  0E                 push cs
008cc1  E8DD0D             call 0x9aa1
008cc4  8BE5               mov sp,bp
008cc6  5D                 pop bp
008cc7  CB                 retf
008cc8  55                 push bp
008cc9  8BEC               mov bp,sp
008ccb  83EC04             sub sp,byte +0x4
008cce  C70688060C00       mov word [0x688],0xc
008cd4  C7068C060100       mov word [0x68c],0x1
008cda  C746FC0000         mov word [bp-0x4],0x0
008cdf  EB5B               jmp short 0x8d3c
008ce1  B8D200             mov ax,0xd2
008ce4  50                 push ax
008ce5  33C0               xor ax,ax
008ce7  50                 push ax
008ce8  9A44087E0A         call 0xa7e:0x844
008ced  83C404             add sp,byte +0x4
008cf0  05D200             add ax,0xd2
008cf3  83D200             adc dx,byte +0x0
008cf6  89169606           mov [0x696],dx
008cfa  A39406             mov [0x694],ax
008cfd  89169206           mov [0x692],dx
008d01  A39006             mov [0x690],ax
008d04  0E                 push cs
008d05  E856FC             call 0x895e
008d08  8946FE             mov [bp-0x2],ax
008d0b  8B5EFE             mov bx,[bp-0x2]
008d0e  C6878A5A01         mov byte [bx+0x5a8a],0x1
008d13  8B46FE             mov ax,[bp-0x2]
008d16  99                 cwd
008d17  89169A06           mov [0x69a],dx
008d1b  A39806             mov [0x698],ax
008d1e  BB8806             mov bx,0x688
008d21  8CDA               mov dx,ds
008d23  8BC3               mov ax,bx
008d25  B91400             mov cx,0x14
008d28  9A5C260000         call 0x0:0x265c
008d2d  9AAF015216         call 0x1652:0x1af
008d32  83C414             add sp,byte +0x14
008d35  FF068806           inc word [0x688]
008d39  FF46FC             inc word [bp-0x4]
008d3c  8B1EB25A           mov bx,[0x5ab2]
008d40  D1E3               shl bx,1
008d42  8B87B406           mov ax,[bx+0x6b4]
008d46  3B46FC             cmp ax,[bp-0x4]
008d49  7F96               jg 0x8ce1
008d4b  C7068C060200       mov word [0x68c],0x2
008d51  C746FC0000         mov word [bp-0x4],0x0
008d56  EB41               jmp short 0x8d99
008d58  B8D200             mov ax,0xd2
008d5b  50                 push ax
008d5c  33C0               xor ax,ax
008d5e  50                 push ax
008d5f  9A44087E0A         call 0xa7e:0x844
008d64  83C404             add sp,byte +0x4
008d67  05D200             add ax,0xd2
008d6a  83D200             adc dx,byte +0x0
008d6d  89169606           mov [0x696],dx
008d71  A39406             mov [0x694],ax
008d74  89169206           mov [0x692],dx
008d78  A39006             mov [0x690],ax
008d7b  BB8806             mov bx,0x688
008d7e  8CDA               mov dx,ds
008d80  8BC3               mov ax,bx
008d82  B91400             mov cx,0x14
008d85  9A5C260000         call 0x0:0x265c
008d8a  9AAF015216         call 0x1652:0x1af
008d8f  83C414             add sp,byte +0x14
008d92  FF068806           inc word [0x688]
008d96  FF46FC             inc word [bp-0x4]
008d99  8B1EB25A           mov bx,[0x5ab2]
008d9d  D1E3               shl bx,1
008d9f  8B879C06           mov ax,[bx+0x69c]
008da3  8B1EB25A           mov bx,[0x5ab2]
008da7  D1E3               shl bx,1
008da9  2B87B406           sub ax,[bx+0x6b4]
008dad  3B46FC             cmp ax,[bp-0x4]
008db0  7FA6               jg 0x8d58
008db2  8BE5               mov sp,bp
008db4  5D                 pop bp
008db5  CB                 retf
008db6  55                 push bp
008db7  8BEC               mov bp,sp
008db9  83EC1A             sub sp,byte +0x1a
008dbc  8B4606             mov ax,[bp+0x6]
008dbf  BA1600             mov dx,0x16
008dc2  F7E2               mul dx
008dc4  8BD8               mov bx,ax
008dc6  81C3A059           add bx,0x59a0
008dca  8CD8               mov ax,ds
008dcc  8EC0               mov es,ax
008dce  8C46FE             mov [bp-0x2],es
008dd1  895EFC             mov [bp-0x4],bx
008dd4  C45EFC             les bx,[bp-0x4]
008dd7  26C747080C00       mov word [es:bx+0x8],0xc
008ddd  C45EFC             les bx,[bp-0x4]
008de0  26C7470A0000       mov word [es:bx+0xa],0x0
008de6  C45EFC             les bx,[bp-0x4]
008de9  26FF7704           push word [es:bx+0x4]
008ded  0E                 push cs
008dee  E86C13             call 0xa15d
008df1  44                 inc sp
008df2  44                 inc sp
008df3  8D5EE8             lea bx,[bp-0x18]
008df6  16                 push ss
008df7  53                 push bx
008df8  33C0               xor ax,ax
008dfa  50                 push ax
008dfb  9A2F035216         call 0x1652:0x32f
008e00  44                 inc sp
008e01  44                 inc sp
008e02  52                 push dx
008e03  50                 push ax
008e04  B91400             mov cx,0x14
008e07  9A40260000         call 0x0:0x2640
008e0c  C746EE0200         mov word [bp-0x12],0x2
008e11  C746FA0000         mov word [bp-0x6],0x0
008e16  C746F80000         mov word [bp-0x8],0x0
008e1b  C746F60000         mov word [bp-0xa],0x0
008e20  C746F40100         mov word [bp-0xc],0x1
008e25  33D2               xor dx,dx
008e27  B80100             mov ax,0x1
008e2a  8956F2             mov [bp-0xe],dx
008e2d  8946F0             mov [bp-0x10],ax
008e30  C746EC0500         mov word [bp-0x14],0x5
008e35  8D5EE8             lea bx,[bp-0x18]
008e38  8CD2               mov dx,ss
008e3a  8BC3               mov ax,bx
008e3c  B91400             mov cx,0x14
008e3f  9A5C260000         call 0x0:0x265c
008e44  9A7E045216         call 0x1652:0x47e
008e49  83C414             add sp,byte +0x14
008e4c  C45EFC             les bx,[bp-0x4]
008e4f  268B4704           mov ax,[es:bx+0x4]
008e53  3B06A459           cmp ax,[0x59a4]
008e57  7516               jnz 0x8e6f
008e59  B80400             mov ax,0x4
008e5c  50                 push ax
008e5d  9ABD035216         call 0x1652:0x3bd
008e62  44                 inc sp
008e63  44                 inc sp
008e64  3D0600             cmp ax,0x6
008e67  7506               jnz 0x8e6f
008e69  C706A859FFFF       mov word [0x59a8],0xffff
008e6f  C746E60000         mov word [bp-0x1a],0x0
008e74  EB58               jmp short 0x8ece
008e76  8B46E6             mov ax,[bp-0x1a]
008e79  40                 inc ax
008e7a  3B4606             cmp ax,[bp+0x6]
008e7d  744C               jz 0x8ecb
008e7f  C45EFC             les bx,[bp-0x4]
008e82  268B4704           mov ax,[es:bx+0x4]
008e86  50                 push ax
008e87  8B46E6             mov ax,[bp-0x1a]
008e8a  40                 inc ax
008e8b  BA1600             mov dx,0x16
008e8e  F7E2               mul dx
008e90  8BD8               mov bx,ax
008e92  81C3A059           add bx,0x59a0
008e96  8CD8               mov ax,ds
008e98  8EC0               mov es,ax
008e9a  58                 pop ax
008e9b  263B4704           cmp ax,[es:bx+0x4]
008e9f  752A               jnz 0x8ecb
008ea1  8B46E6             mov ax,[bp-0x1a]
008ea4  40                 inc ax
008ea5  50                 push ax
008ea6  9ABD035216         call 0x1652:0x3bd
008eab  44                 inc sp
008eac  44                 inc sp
008ead  3D0600             cmp ax,0x6
008eb0  7519               jnz 0x8ecb
008eb2  8B46E6             mov ax,[bp-0x1a]
008eb5  40                 inc ax
008eb6  BA1600             mov dx,0x16
008eb9  F7E2               mul dx
008ebb  8BD8               mov bx,ax
008ebd  81C3A059           add bx,0x59a0
008ec1  8CD8               mov ax,ds
008ec3  8EC0               mov es,ax
008ec5  26C74708FFFF       mov word [es:bx+0x8],0xffff
008ecb  FF46E6             inc word [bp-0x1a]
008ece  8B46E6             mov ax,[bp-0x1a]
008ed1  3B069E59           cmp ax,[0x599e]
008ed5  7C9F               jl 0x8e76
008ed7  B80900             mov ax,0x9
008eda  50                 push ax
008edb  9A0B00D210         call 0x10d2:0xb
008ee0  44                 inc sp
008ee1  44                 inc sp
008ee2  FF7606             push word [bp+0x6]
008ee5  0E                 push cs
008ee6  E8AA09             call 0x9893
008ee9  44                 inc sp
008eea  44                 inc sp
008eeb  8BE5               mov sp,bp
008eed  5D                 pop bp
008eee  CB                 retf
008eef  55                 push bp
008ef0  8BEC               mov bp,sp
008ef2  83EC08             sub sp,byte +0x8
008ef5  803EAB5A00         cmp byte [0x5aab],0x0
008efa  7508               jnz 0x8f04
008efc  C706D0060100       mov word [0x6d0],0x1
008f02  EB06               jmp short 0x8f0a
008f04  C706D0060600       mov word [0x6d0],0x6
008f0a  8B1EB25A           mov bx,[0x5ab2]
008f0e  D1E3               shl bx,1
008f10  8B878E05           mov ax,[bx+0x58e]
008f14  A39E59             mov [0x599e],ax
008f17  C746F80000         mov word [bp-0x8],0x0
008f1c  EB67               jmp short 0x8f85
008f1e  B86400             mov ax,0x64
008f21  50                 push ax
008f22  33C0               xor ax,ax
008f24  50                 push ax
008f25  9A44087E0A         call 0xa7e:0x844
008f2a  83C404             add sp,byte +0x4
008f2d  8946FC             mov [bp-0x4],ax
008f30  C746FE0000         mov word [bp-0x2],0x0
008f35  EB00               jmp short 0x8f37
008f37  A1B25A             mov ax,[0x5ab2]
008f3a  BA0A00             mov dx,0xa
008f3d  F7E2               mul dx
008f3f  8BD8               mov bx,ax
008f41  81C3BE05           add bx,0x5be
008f45  8CD8               mov ax,ds
008f47  8EC0               mov es,ax
008f49  8B46FE             mov ax,[bp-0x2]
008f4c  FF46FE             inc word [bp-0x2]
008f4f  D1E0               shl ax,1
008f51  03D8               add bx,ax
008f53  268B07             mov ax,[es:bx]
008f56  2946FC             sub [bp-0x4],ax
008f59  7FDC               jg 0x8f37
008f5b  8B46FE             mov ax,[bp-0x2]
008f5e  8B5EF8             mov bx,[bp-0x8]
008f61  D1E3               shl bx,1
008f63  8987F859           mov [bx+0x59f8],ax
008f67  8B46FE             mov ax,[bp-0x2]
008f6a  50                 push ax
008f6b  8B46F8             mov ax,[bp-0x8]
008f6e  40                 inc ax
008f6f  BA1600             mov dx,0x16
008f72  F7E2               mul dx
008f74  8BD8               mov bx,ax
008f76  81C3A059           add bx,0x59a0
008f7a  8CD8               mov ax,ds
008f7c  8EC0               mov es,ax
008f7e  58                 pop ax
008f7f  268907             mov [es:bx],ax
008f82  FF46F8             inc word [bp-0x8]
008f85  8B46F8             mov ax,[bp-0x8]
008f88  3B069E59           cmp ax,[0x599e]
008f8c  7C90               jl 0x8f1e
008f8e  A19E59             mov ax,[0x599e]
008f91  8946F8             mov [bp-0x8],ax
008f94  EB0E               jmp short 0x8fa4
008f96  8B5EF8             mov bx,[bp-0x8]
008f99  D1E3               shl bx,1
008f9b  C787F8590000       mov word [bx+0x59f8],0x0
008fa1  FF46F8             inc word [bp-0x8]
008fa4  837EF803           cmp word [bp-0x8],byte +0x3
008fa8  7CEC               jl 0x8f96
008faa  C746F80100         mov word [bp-0x8],0x1
008faf  E98B00             jmp 0x903d
008fb2  8B46F8             mov ax,[bp-0x8]
008fb5  A3CC06             mov [0x6cc],ax
008fb8  B85A00             mov ax,0x5a
008fbb  50                 push ax
008fbc  33C0               xor ax,ax
008fbe  50                 push ax
008fbf  9A44087E0A         call 0xa7e:0x844
008fc4  83C404             add sp,byte +0x4
008fc7  8B1EB25A           mov bx,[0x5ab2]
008fcb  D1E3               shl bx,1
008fcd  52                 push dx
008fce  50                 push ax
008fcf  8B87A605           mov ax,[bx+0x5a6]
008fd3  99                 cwd
008fd4  5B                 pop bx
008fd5  59                 pop cx
008fd6  03D8               add bx,ax
008fd8  13CA               adc cx,dx
008fda  890EDA06           mov [0x6da],cx
008fde  891ED806           mov [0x6d8],bx
008fe2  890ED606           mov [0x6d6],cx
008fe6  891ED406           mov [0x6d4],bx
008fea  8B46F8             mov ax,[bp-0x8]
008fed  8946FA             mov [bp-0x6],ax
008ff0  B8FFFF             mov ax,0xffff
008ff3  50                 push ax
008ff4  8B46FA             mov ax,[bp-0x6]
008ff7  BA1600             mov dx,0x16
008ffa  F7E2               mul dx
008ffc  8BD8               mov bx,ax
008ffe  81C3A059           add bx,0x59a0
009002  8CD8               mov ax,ds
009004  8EC0               mov es,ax
009006  58                 pop ax
009007  26894706           mov [es:bx+0x6],ax
00900b  50                 push ax
00900c  8B46FA             mov ax,[bp-0x6]
00900f  BA1600             mov dx,0x16
009012  F7E2               mul dx
009014  8BD8               mov bx,ax
009016  81C3A059           add bx,0x59a0
00901a  8CD8               mov ax,ds
00901c  8EC0               mov es,ax
00901e  58                 pop ax
00901f  26894704           mov [es:bx+0x4],ax
009023  BBCC06             mov bx,0x6cc
009026  8CDA               mov dx,ds
009028  8BC3               mov ax,bx
00902a  B91400             mov cx,0x14
00902d  9A5C260000         call 0x0:0x265c
009032  9AAF015216         call 0x1652:0x1af
009037  83C414             add sp,byte +0x14
00903a  FF46F8             inc word [bp-0x8]
00903d  A19E59             mov ax,[0x599e]
009040  40                 inc ax
009041  3B46F8             cmp ax,[bp-0x8]
009044  7E03               jng 0x9049
009046  E969FF             jmp 0x8fb2
009049  8BE5               mov sp,bp
00904b  5D                 pop bp
00904c  CB                 retf
00904d  55                 push bp
00904e  8BEC               mov bp,sp
009050  83EC0E             sub sp,byte +0xe
009053  FF7606             push word [bp+0x6]
009056  0E                 push cs
009057  E884F1             call 0x81de
00905a  44                 inc sp
00905b  44                 inc sp
00905c  0E                 push cs
00905d  E82311             call 0xa183
009060  0AC0               or al,al
009062  7503               jnz 0x9067
009064  E9B501             jmp 0x921c
009067  FF7606             push word [bp+0x6]
00906a  0E                 push cs
00906b  E82BF0             call 0x8099
00906e  44                 inc sp
00906f  44                 inc sp
009070  8B4606             mov ax,[bp+0x6]
009073  BA1600             mov dx,0x16
009076  F7E2               mul dx
009078  8BD8               mov bx,ax
00907a  81C3A059           add bx,0x59a0
00907e  8CD8               mov ax,ds
009080  8EC0               mov es,ax
009082  8C46FA             mov [bp-0x6],es
009085  895EF8             mov [bp-0x8],bx
009088  C646F700           mov byte [bp-0x9],0x0
00908c  C45EF8             les bx,[bp-0x8]
00908f  268B4702           mov ax,[es:bx+0x2]
009093  8946F4             mov [bp-0xc],ax
009096  C45EF8             les bx,[bp-0x8]
009099  268B4704           mov ax,[es:bx+0x4]
00909d  8946F2             mov [bp-0xe],ax
0090a0  8B46F2             mov ax,[bp-0xe]
0090a3  BB0600             mov bx,0x6
0090a6  99                 cwd
0090a7  F7FB               idiv bx
0090a9  8956FC             mov [bp-0x4],dx
0090ac  8B46F2             mov ax,[bp-0xe]
0090af  BB0600             mov bx,0x6
0090b2  99                 cwd
0090b3  F7FB               idiv bx
0090b5  8946FE             mov [bp-0x2],ax
0090b8  8B46F4             mov ax,[bp-0xc]
0090bb  3D0300             cmp ax,0x3
0090be  773B               ja 0x90fb
0090c0  8BD8               mov bx,ax
0090c2  D1E3               shl bx,1
0090c4  2EFFA75912         jmp [cs:bx+0x1259]
0090c9  61                 popa
0090ca  126F12             adc ch,[bx+0x12]
0090cd  7D12               jnl 0x90e1
0090cf  8B12               mov dx,[bp+si]
0090d1  FF4EFE             dec word [bp-0x2]
0090d4  C45EF8             les bx,[bp-0x8]
0090d7  26C747080200       mov word [es:bx+0x8],0x2
0090dd  EB2A               jmp short 0x9109
0090df  FF46FC             inc word [bp-0x4]
0090e2  C45EF8             les bx,[bp-0x8]
0090e5  26C747080500       mov word [es:bx+0x8],0x5
0090eb  EB1C               jmp short 0x9109
0090ed  FF46FE             inc word [bp-0x2]
0090f0  C45EF8             les bx,[bp-0x8]
0090f3  26C747080800       mov word [es:bx+0x8],0x8
0090f9  EB0E               jmp short 0x9109
0090fb  FF4EFC             dec word [bp-0x4]
0090fe  C45EF8             les bx,[bp-0x8]
009101  26C747080B00       mov word [es:bx+0x8],0xb
009107  EB00               jmp short 0x9109
009109  8B46FE             mov ax,[bp-0x2]
00910c  BA0600             mov dx,0x6
00910f  F7E2               mul dx
009111  0346FC             add ax,[bp-0x4]
009114  8946F2             mov [bp-0xe],ax
009117  837EFC00           cmp word [bp-0x4],byte +0x0
00911b  7C49               jl 0x9166
00911d  837EFC06           cmp word [bp-0x4],byte +0x6
009121  7D43               jnl 0x9166
009123  837EFE00           cmp word [bp-0x2],byte +0x0
009127  7C3D               jl 0x9166
009129  837EFE05           cmp word [bp-0x2],byte +0x5
00912d  7D37               jnl 0x9166
00912f  8B5EF2             mov bx,[bp-0xe]
009132  80BF8A5A00         cmp byte [bx+0x5a8a],0x0
009137  742D               jz 0x9166
009139  B80200             mov ax,0x2
00913c  50                 push ax
00913d  33C0               xor ax,ax
00913f  50                 push ax
009140  9A44087E0A         call 0xa7e:0x844
009145  83C404             add sp,byte +0x4
009148  D1E0               shl ax,1
00914a  48                 dec ax
00914b  0146F4             add [bp-0xc],ax
00914e  837EF404           cmp word [bp-0xc],byte +0x4
009152  7C06               jl 0x915a
009154  836EF404           sub word [bp-0xc],byte +0x4
009158  EB0A               jmp short 0x9164
00915a  837EF400           cmp word [bp-0xc],byte +0x0
00915e  7D04               jnl 0x9164
009160  8346F404           add word [bp-0xc],byte +0x4
009164  EB04               jmp short 0x916a
009166  C646F701           mov byte [bp-0x9],0x1
00916a  807EF700           cmp byte [bp-0x9],0x0
00916e  7503               jnz 0x9173
009170  E923FF             jmp 0x9096
009173  8B46F4             mov ax,[bp-0xc]
009176  C45EF8             les bx,[bp-0x8]
009179  26894702           mov [es:bx+0x2],ax
00917d  C45EF8             les bx,[bp-0x8]
009180  26C7470A0200       mov word [es:bx+0xa],0x2
009186  8B46FC             mov ax,[bp-0x4]
009189  BA3000             mov dx,0x30
00918c  F7E2               mul dx
00918e  051400             add ax,0x14
009191  C45EF8             les bx,[bp-0x8]
009194  26894712           mov [es:bx+0x12],ax
009198  8B46FE             mov ax,[bp-0x2]
00919b  BA1E00             mov dx,0x1e
00919e  F7E2               mul dx
0091a0  051A00             add ax,0x1a
0091a3  C45EF8             les bx,[bp-0x8]
0091a6  26894710           mov [es:bx+0x10],ax
0091aa  837EFC00           cmp word [bp-0x4],byte +0x0
0091ae  7C2A               jl 0x91da
0091b0  837EFC06           cmp word [bp-0x4],byte +0x6
0091b4  7D24               jnl 0x91da
0091b6  837EFE00           cmp word [bp-0x2],byte +0x0
0091ba  7C1E               jl 0x91da
0091bc  837EFE05           cmp word [bp-0x2],byte +0x5
0091c0  7D18               jnl 0x91da
0091c2  8B46F2             mov ax,[bp-0xe]
0091c5  C45EF8             les bx,[bp-0x8]
0091c8  26894706           mov [es:bx+0x6],ax
0091cc  C45EF8             les bx,[bp-0x8]
0091cf  268B5F06           mov bx,[es:bx+0x6]
0091d3  808F3C5A40         or byte [bx+0x5a3c],0x40
0091d8  EB09               jmp short 0x91e3
0091da  C45EF8             les bx,[bp-0x8]
0091dd  26C74706FFFF       mov word [es:bx+0x6],0xffff
0091e3  C45EF8             les bx,[bp-0x8]
0091e6  268B5F04           mov bx,[es:bx+0x4]
0091ea  808F3C5A60         or byte [bx+0x5a3c],0x60
0091ef  B80300             mov ax,0x3
0091f2  50                 push ax
0091f3  33C0               xor ax,ax
0091f5  50                 push ax
0091f6  9A14055216         call 0x1652:0x514
0091fb  83C404             add sp,byte +0x4
0091fe  8B1EB25A           mov bx,[0x5ab2]
009202  D1E3               shl bx,1
009204  FFB73606           push word [bx+0x636]
009208  33C0               xor ax,ax
00920a  50                 push ax
00920b  9A37055216         call 0x1652:0x537
009210  83C404             add sp,byte +0x4
009213  FF7606             push word [bp+0x6]
009216  0E                 push cs
009217  E87906             call 0x9893
00921a  44                 inc sp
00921b  44                 inc sp
00921c  8BE5               mov sp,bp
00921e  5D                 pop bp
00921f  CB                 retf
009220  55                 push bp
009221  8BEC               mov bp,sp
009223  8A4606             mov al,[bp+0x6]
009226  98                 cbw
009227  2D4900             sub ax,0x49
00922a  3D0400             cmp ax,0x4
00922d  7725               ja 0x9254
00922f  8BD8               mov bx,ax
009231  D1E3               shl bx,1
009233  2EFFA7C813         jmp [cs:bx+0x13c8]
009238  D213               rcl byte [bp+di],cl
00923a  E413               in al,0x13
00923c  D813               fcom dword [bp+di]
00923e  E413               in al,0x13
009240  DE13               ficom word [bp+di]
009242  C6460600           mov byte [bp+0x6],0x0
009246  EB12               jmp short 0x925a
009248  C6460601           mov byte [bp+0x6],0x1
00924c  EB0C               jmp short 0x925a
00924e  C6460602           mov byte [bp+0x6],0x2
009252  EB06               jmp short 0x925a
009254  C6460603           mov byte [bp+0x6],0x3
009258  EB00               jmp short 0x925a
00925a  8A4606             mov al,[bp+0x6]
00925d  98                 cbw
00925e  EB00               jmp short 0x9260
009260  5D                 pop bp
009261  CB                 retf
009262  55                 push bp
009263  8BEC               mov bp,sp
009265  83EC02             sub sp,byte +0x2
009268  A1A459             mov ax,[0x59a4]
00926b  8946FE             mov [bp-0x2],ax
00926e  C706A459FFFF       mov word [0x59a4],0xffff
009274  C706A659FFFF       mov word [0x59a6],0xffff
00927a  8B46FE             mov ax,[bp-0x2]
00927d  99                 cwd
00927e  52                 push dx
00927f  50                 push ax
009280  B80400             mov ax,0x4
009283  50                 push ax
009284  0E                 push cs
009285  E86708             call 0x9aef
009288  83C406             add sp,byte +0x6
00928b  FF76FE             push word [bp-0x2]
00928e  0E                 push cs
00928f  E8CB0E             call 0xa15d
009292  44                 inc sp
009293  44                 inc sp
009294  B80300             mov ax,0x3
009297  50                 push ax
009298  0E                 push cs
009299  E8A207             call 0x9a3e
00929c  44                 inc sp
00929d  44                 inc sp
00929e  9A76057A11         call 0x117a:0x576
0092a3  FF0E9859           dec word [0x5998]
0092a7  7C30               jl 0x92d9
0092a9  B80200             mov ax,0x2
0092ac  50                 push ax
0092ad  B80400             mov ax,0x4
0092b0  50                 push ax
0092b1  9A14055216         call 0x1652:0x514
0092b6  83C404             add sp,byte +0x4
0092b9  B80200             mov ax,0x2
0092bc  50                 push ax
0092bd  B80400             mov ax,0x4
0092c0  50                 push ax
0092c1  9A6A055216         call 0x1652:0x56a
0092c6  83C404             add sp,byte +0x4
0092c9  B80100             mov ax,0x1
0092cc  50                 push ax
0092cd  B80400             mov ax,0x4
0092d0  50                 push ax
0092d1  9A37055216         call 0x1652:0x537
0092d6  83C404             add sp,byte +0x4
0092d9  8BE5               mov sp,bp
0092db  5D                 pop bp
0092dc  CB                 retf
0092dd  55                 push bp
0092de  8BEC               mov bp,sp
0092e0  83EC04             sub sp,byte +0x4
0092e3  8B4606             mov ax,[bp+0x6]
0092e6  BA1600             mov dx,0x16
0092e9  F7E2               mul dx
0092eb  8BD8               mov bx,ax
0092ed  81C3A059           add bx,0x59a0
0092f1  8CD8               mov ax,ds
0092f3  8EC0               mov es,ax
0092f5  8C46FE             mov [bp-0x2],es
0092f8  895EFC             mov [bp-0x4],bx
0092fb  C45EFC             les bx,[bp-0x4]
0092fe  26837F04FF         cmp word [es:bx+0x4],byte -0x1
009303  7431               jz 0x9336
009305  C45EFC             les bx,[bp-0x4]
009308  268B5F04           mov bx,[es:bx+0x4]
00930c  80A73C5ABF         and byte [bx+0x5a3c],0xbf
009311  C45EFC             les bx,[bp-0x4]
009314  268B5F04           mov bx,[es:bx+0x4]
009318  808F3C5A80         or byte [bx+0x5a3c],0x80
00931d  B80100             mov ax,0x1
009320  50                 push ax
009321  B80300             mov ax,0x3
009324  50                 push ax
009325  9A43045216         call 0x1652:0x443
00932a  83C404             add sp,byte +0x4
00932d  C45EFC             les bx,[bp-0x4]
009330  26C74704FFFF       mov word [es:bx+0x4],0xffff
009336  C45EFC             les bx,[bp-0x4]
009339  26837F06FF         cmp word [es:bx+0x6],byte -0x1
00933e  7431               jz 0x9371
009340  C45EFC             les bx,[bp-0x4]
009343  268B5F06           mov bx,[es:bx+0x6]
009347  80A73C5ABF         and byte [bx+0x5a3c],0xbf
00934c  C45EFC             les bx,[bp-0x4]
00934f  268B5F06           mov bx,[es:bx+0x6]
009353  808F3C5A80         or byte [bx+0x5a3c],0x80
009358  B80100             mov ax,0x1
00935b  50                 push ax
00935c  B80300             mov ax,0x3
00935f  50                 push ax
009360  9A43045216         call 0x1652:0x443
009365  83C404             add sp,byte +0x4
009368  C45EFC             les bx,[bp-0x4]
00936b  26C74706FFFF       mov word [es:bx+0x6],0xffff
009371  B80100             mov ax,0x1
009374  50                 push ax
009375  FF7606             push word [bp+0x6]
009378  9A14055216         call 0x1652:0x514
00937d  83C404             add sp,byte +0x4
009380  B85A00             mov ax,0x5a
009383  50                 push ax
009384  33C0               xor ax,ax
009386  50                 push ax
009387  9A44087E0A         call 0xa7e:0x844
00938c  83C404             add sp,byte +0x4
00938f  8B1EB25A           mov bx,[0x5ab2]
009393  D1E3               shl bx,1
009395  0387A605           add ax,[bx+0x5a6]
009399  50                 push ax
00939a  FF7606             push word [bp+0x6]
00939d  9A37055216         call 0x1652:0x537
0093a2  83C404             add sp,byte +0x4
0093a5  8BE5               mov sp,bp
0093a7  5D                 pop bp
0093a8  CB                 retf
0093a9  55                 push bp
0093aa  8BEC               mov bp,sp
0093ac  83EC04             sub sp,byte +0x4
0093af  33C0               xor ax,ax
0093b1  50                 push ax
0093b2  0E                 push cs
0093b3  E8A5EB             call 0x7f5b
0093b6  44                 inc sp
0093b7  44                 inc sp
0093b8  FF36A459           push word [0x59a4]
0093bc  0E                 push cs
0093bd  E89D0D             call 0xa15d
0093c0  44                 inc sp
0093c1  44                 inc sp
0093c2  33C0               xor ax,ax
0093c4  50                 push ax
0093c5  0E                 push cs
0093c6  E873F5             call 0x893c
0093c9  44                 inc sp
0093ca  44                 inc sp
0093cb  8946FE             mov [bp-0x2],ax
0093ce  FF46FE             inc word [bp-0x2]
0093d1  8B46FE             mov ax,[bp-0x2]
0093d4  3D0700             cmp ax,0x7
0093d7  7C5F               jl 0x9438
0093d9  833EB45900         cmp word [0x59b4],byte +0x0
0093de  7E18               jng 0x93f8
0093e0  B80100             mov ax,0x1
0093e3  50                 push ax
0093e4  0E                 push cs
0093e5  E85606             call 0x9a3e
0093e8  44                 inc sp
0093e9  44                 inc sp
0093ea  0E                 push cs
0093eb  E88CEA             call 0x7e7a
0093ee  0E                 push cs
0093ef  E8AF06             call 0x9aa1
0093f2  0E                 push cs
0093f3  E88D0D             call 0xa183
0093f6  EB3E               jmp short 0x9436
0093f8  833EB45900         cmp word [0x59b4],byte +0x0
0093fd  7437               jz 0x9436
0093ff  A1A459             mov ax,[0x59a4]
009402  8946FC             mov [bp-0x4],ax
009405  0E                 push cs
009406  E859FE             call 0x9262
009409  FF76FC             push word [bp-0x4]
00940c  FF36B459           push word [0x59b4]
009410  9A22005610         call 0x1056:0x22
009415  83C404             add sp,byte +0x4
009418  B80300             mov ax,0x3
00941b  50                 push ax
00941c  0E                 push cs
00941d  E81E06             call 0x9a3e
009420  44                 inc sp
009421  44                 inc sp
009422  833E985900         cmp word [0x5998],byte +0x0
009427  7C07               jl 0x9430
009429  803E6C5900         cmp byte [0x596c],0x0
00942e  7406               jz 0x9436
009430  0E                 push cs
009431  E87EF4             call 0x88b2
009434  EB13               jmp short 0x9449
009436  EB11               jmp short 0x9449
009438  8B46FE             mov ax,[bp-0x2]
00943b  99                 cwd
00943c  52                 push dx
00943d  50                 push ax
00943e  B80400             mov ax,0x4
009441  50                 push ax
009442  0E                 push cs
009443  E8A906             call 0x9aef
009446  83C406             add sp,byte +0x6
009449  8BE5               mov sp,bp
00944b  5D                 pop bp
00944c  CB                 retf
00944d  55                 push bp
00944e  8BEC               mov bp,sp
009450  83EC02             sub sp,byte +0x2
009453  8B4606             mov ax,[bp+0x6]
009456  48                 dec ax
009457  48                 dec ax
009458  3D0400             cmp ax,0x4
00945b  7603               jna 0x9460
00945d  E98000             jmp 0x94e0
009460  8BD8               mov bx,ax
009462  D1E3               shl bx,1
009464  2EFFA7F915         jmp [cs:bx+0x15f9]
009469  03160916           add dx,[0x1609]
00946d  0F166816           movhps xmm5,qword [bx+si+0x16]
009471  6E                 outsb
009472  16                 push ss
009473  0E                 push cs
009474  E86C01             call 0x95e3
009477  EB69               jmp short 0x94e2
009479  0E                 push cs
00947a  E86900             call 0x94e6
00947d  EB63               jmp short 0x94e2
00947f  9AD5035216         call 0x1652:0x3d5
009484  8846FF             mov [bp-0x1],al
009487  807EFF00           cmp byte [bp-0x1],0x0
00948b  7F21               jg 0x94ae
00948d  8A46FF             mov al,[bp-0x1]
009490  98                 cbw
009491  F7D8               neg ax
009493  3B06A459           cmp ax,[0x59a4]
009497  7415               jz 0x94ae
009499  8A46FF             mov al,[bp-0x1]
00949c  F6D8               neg al
00949e  50                 push ax
00949f  0E                 push cs
0094a0  E831EB             call 0x7fd4
0094a3  44                 inc sp
0094a4  44                 inc sp
0094a5  50                 push ax
0094a6  0E                 push cs
0094a7  E810F7             call 0x8bba
0094aa  44                 inc sp
0094ab  44                 inc sp
0094ac  EB28               jmp short 0x94d6
0094ae  9A5D035216         call 0x1652:0x35d
0094b3  8846FF             mov [bp-0x1],al
0094b6  3C20               cmp al,0x20
0094b8  7406               jz 0x94c0
0094ba  807EFF00           cmp byte [bp-0x1],0x0
0094be  7F06               jg 0x94c6
0094c0  0E                 push cs
0094c1  E86DF5             call 0x8a31
0094c4  EB10               jmp short 0x94d6
0094c6  FF76FF             push word [bp-0x1]
0094c9  0E                 push cs
0094ca  E853FD             call 0x9220
0094cd  44                 inc sp
0094ce  44                 inc sp
0094cf  50                 push ax
0094d0  0E                 push cs
0094d1  E8E6F6             call 0x8bba
0094d4  44                 inc sp
0094d5  44                 inc sp
0094d6  EB0A               jmp short 0x94e2
0094d8  0E                 push cs
0094d9  E8CDFE             call 0x93a9
0094dc  EB04               jmp short 0x94e2
0094de  EB02               jmp short 0x94e2
0094e0  EB00               jmp short 0x94e2
0094e2  8BE5               mov sp,bp
0094e4  5D                 pop bp
0094e5  CB                 retf
0094e6  55                 push bp
0094e7  8BEC               mov bp,sp
0094e9  83EC0A             sub sp,byte +0xa
0094ec  33C0               xor ax,ax
0094ee  50                 push ax
0094ef  0E                 push cs
0094f0  E827F2             call 0x871a
0094f3  44                 inc sp
0094f4  44                 inc sp
0094f5  0AC0               or al,al
0094f7  7503               jnz 0x94fc
0094f9  E9E300             jmp 0x95df
0094fc  9AD5035216         call 0x1652:0x3d5
009501  8846FD             mov [bp-0x3],al
009504  8A46FD             mov al,[bp-0x3]
009507  98                 cbw
009508  0BC0               or ax,ax
00950a  7407               jz 0x9513
00950c  3D2000             cmp ax,0x20
00950f  7402               jz 0x9513
009511  EB07               jmp short 0x951a
009513  0E                 push cs
009514  E88A05             call 0x9aa1
009517  E9C500             jmp 0x95df
00951a  C646F900           mov byte [bp-0x7],0x0
00951e  A1A459             mov ax,[0x59a4]
009521  8946F6             mov [bp-0xa],ax
009524  C746FA0000         mov word [bp-0x6],0x0
009529  EB59               jmp short 0x9584
00952b  8B46FA             mov ax,[bp-0x6]
00952e  40                 inc ax
00952f  BA1600             mov dx,0x16
009532  F7E2               mul dx
009534  8BD8               mov bx,ax
009536  81C3A059           add bx,0x59a0
00953a  8CD8               mov ax,ds
00953c  8EC0               mov es,ax
00953e  268B4706           mov ax,[es:bx+0x6]
009542  8946FE             mov [bp-0x2],ax
009545  837EFEFF           cmp word [bp-0x2],byte -0x1
009549  740E               jz 0x9559
00954b  837EFEFF           cmp word [bp-0x2],byte -0x1
00954f  7430               jz 0x9581
009551  8B46FE             mov ax,[bp-0x2]
009554  3B46F6             cmp ax,[bp-0xa]
009557  7528               jnz 0x9581
009559  8B46FA             mov ax,[bp-0x6]
00955c  40                 inc ax
00955d  50                 push ax
00955e  FF76F6             push word [bp-0xa]
009561  0E                 push cs
009562  E812ED             call 0x8277
009565  83C404             add sp,byte +0x4
009568  0AC0               or al,al
00956a  7415               jz 0x9581
00956c  B80600             mov ax,0x6
00956f  50                 push ax
009570  33C0               xor ax,ax
009572  50                 push ax
009573  9A14055216         call 0x1652:0x514
009578  83C404             add sp,byte +0x4
00957b  C646F901           mov byte [bp-0x7],0x1
00957f  EB0C               jmp short 0x958d
009581  FF46FA             inc word [bp-0x6]
009584  8B46FA             mov ax,[bp-0x6]
009587  3B069E59           cmp ax,[0x599e]
00958b  7C9E               jl 0x952b
00958d  807EF900           cmp byte [bp-0x7],0x0
009591  754A               jnz 0x95dd
009593  807EFD00           cmp byte [bp-0x3],0x0
009597  7F20               jg 0x95b9
009599  8A46FD             mov al,[bp-0x3]
00959c  98                 cbw
00959d  F7D8               neg ax
00959f  3B46F6             cmp ax,[bp-0xa]
0095a2  7415               jz 0x95b9
0095a4  8A46FD             mov al,[bp-0x3]
0095a7  F6D8               neg al
0095a9  50                 push ax
0095aa  0E                 push cs
0095ab  E826EA             call 0x7fd4
0095ae  44                 inc sp
0095af  44                 inc sp
0095b0  50                 push ax
0095b1  0E                 push cs
0095b2  E805F6             call 0x8bba
0095b5  44                 inc sp
0095b6  44                 inc sp
0095b7  EB24               jmp short 0x95dd
0095b9  807EFD00           cmp byte [bp-0x3],0x0
0095bd  7F06               jg 0x95c5
0095bf  0E                 push cs
0095c0  E8DE04             call 0x9aa1
0095c3  EB18               jmp short 0x95dd
0095c5  9A5D035216         call 0x1652:0x35d
0095ca  50                 push ax
0095cb  0E                 push cs
0095cc  E851FC             call 0x9220
0095cf  44                 inc sp
0095d0  44                 inc sp
0095d1  50                 push ax
0095d2  0E                 push cs
0095d3  E8E4F5             call 0x8bba
0095d6  44                 inc sp
0095d7  44                 inc sp
0095d8  C606FE1701         mov byte [0x17fe],0x1
0095dd  EB00               jmp short 0x95df
0095df  8BE5               mov sp,bp
0095e1  5D                 pop bp
0095e2  CB                 retf
0095e3  55                 push bp
0095e4  8BEC               mov bp,sp
0095e6  83EC06             sub sp,byte +0x6
0095e9  0E                 push cs
0095ea  E8960B             call 0xa183
0095ed  0AC0               or al,al
0095ef  7503               jnz 0x95f4
0095f1  E9C100             jmp 0x96b5
0095f4  33C0               xor ax,ax
0095f6  50                 push ax
0095f7  0E                 push cs
0095f8  E841F3             call 0x893c
0095fb  44                 inc sp
0095fc  44                 inc sp
0095fd  8946FA             mov [bp-0x6],ax
009600  C746FE0400         mov word [bp-0x2],0x4
009605  C746FC0100         mov word [bp-0x4],0x1
00960a  EB40               jmp short 0x964c
00960c  8B46FC             mov ax,[bp-0x4]
00960f  BA1600             mov dx,0x16
009612  F7E2               mul dx
009614  8BD8               mov bx,ax
009616  81C3A059           add bx,0x59a0
00961a  8CD8               mov ax,ds
00961c  8EC0               mov es,ax
00961e  268B4704           mov ax,[es:bx+0x4]
009622  3B46FA             cmp ax,[bp-0x6]
009625  741B               jz 0x9642
009627  8B46FC             mov ax,[bp-0x4]
00962a  BA1600             mov dx,0x16
00962d  F7E2               mul dx
00962f  8BD8               mov bx,ax
009631  81C3A059           add bx,0x59a0
009635  8CD8               mov ax,ds
009637  8EC0               mov es,ax
009639  268B4706           mov ax,[es:bx+0x6]
00963d  3B46FA             cmp ax,[bp-0x6]
009640  7507               jnz 0x9649
009642  C746FE0200         mov word [bp-0x2],0x2
009647  EB0C               jmp short 0x9655
009649  FF46FC             inc word [bp-0x4]
00964c  A19E59             mov ax,[0x599e]
00964f  40                 inc ax
009650  3B46FC             cmp ax,[bp-0x4]
009653  7FB7               jg 0x960c
009655  837EFE04           cmp word [bp-0x2],byte +0x4
009659  755A               jnz 0x96b5
00965b  B80400             mov ax,0x4
00965e  50                 push ax
00965f  33C0               xor ax,ax
009661  50                 push ax
009662  9A14055216         call 0x1652:0x514
009667  83C404             add sp,byte +0x4
00966a  B80100             mov ax,0x1
00966d  50                 push ax
00966e  33C0               xor ax,ax
009670  50                 push ax
009671  9A6A055216         call 0x1652:0x56a
009676  83C404             add sp,byte +0x4
009679  33D2               xor dx,dx
00967b  B80100             mov ax,0x1
00967e  52                 push dx
00967f  50                 push ax
009680  33C0               xor ax,ax
009682  50                 push ax
009683  9AEF035216         call 0x1652:0x3ef
009688  83C406             add sp,byte +0x6
00968b  C706A8590F00       mov word [0x59a8],0xf
009691  8B46FA             mov ax,[bp-0x6]
009694  A3A459             mov [0x59a4],ax
009697  C606BC6101         mov byte [0x61bc],0x1
00969c  FF76FA             push word [bp-0x6]
00969f  0E                 push cs
0096a0  E8BA0A             call 0xa15d
0096a3  44                 inc sp
0096a4  44                 inc sp
0096a5  9ADB025216         call 0x1652:0x2db
0096aa  B80C00             mov ax,0xc
0096ad  50                 push ax
0096ae  9A0B00D210         call 0x10d2:0xb
0096b3  44                 inc sp
0096b4  44                 inc sp
0096b5  8BE5               mov sp,bp
0096b7  5D                 pop bp
0096b8  CB                 retf
0096b9  55                 push bp
0096ba  8BEC               mov bp,sp
0096bc  83EC06             sub sp,byte +0x6
0096bf  A1A459             mov ax,[0x59a4]
0096c2  8946FA             mov [bp-0x6],ax
0096c5  837EFAFF           cmp word [bp-0x6],byte -0x1
0096c9  740A               jz 0x96d5
0096cb  8B5EFA             mov bx,[bp-0x6]
0096ce  80BF8A5A01         cmp byte [bx+0x5a8a],0x1
0096d3  7513               jnz 0x96e8
0096d5  C45E0C             les bx,[bp+0xc]
0096d8  26C707A005         mov word [es:bx],0x5a0
0096dd  C45E08             les bx,[bp+0x8]
0096e0  26C7070000         mov word [es:bx],0x0
0096e5  E99D00             jmp 0x9785
0096e8  8B4606             mov ax,[bp+0x6]
0096eb  BA1600             mov dx,0x16
0096ee  F7E2               mul dx
0096f0  8BD8               mov bx,ax
0096f2  81C3A059           add bx,0x59a0
0096f6  8CD8               mov ax,ds
0096f8  8EC0               mov es,ax
0096fa  268B470E           mov ax,[es:bx+0xe]
0096fe  2B06AE59           sub ax,[0x59ae]
009702  C45E0C             les bx,[bp+0xc]
009705  268907             mov [es:bx],ax
009708  C45E0C             les bx,[bp+0xc]
00970b  26833F00           cmp word [es:bx],byte +0x0
00970f  7E0A               jng 0x971b
009711  C45E08             les bx,[bp+0x8]
009714  26C7070300         mov word [es:bx],0x3
009719  EB16               jmp short 0x9731
00971b  C45E08             les bx,[bp+0x8]
00971e  26C7070100         mov word [es:bx],0x1
009723  C45E0C             les bx,[bp+0xc]
009726  268B07             mov ax,[es:bx]
009729  F7D8               neg ax
00972b  C45E0C             les bx,[bp+0xc]
00972e  268907             mov [es:bx],ax
009731  8B4606             mov ax,[bp+0x6]
009734  BA1600             mov dx,0x16
009737  F7E2               mul dx
009739  8BD8               mov bx,ax
00973b  81C3A059           add bx,0x59a0
00973f  8CD8               mov ax,ds
009741  8EC0               mov es,ax
009743  268B470C           mov ax,[es:bx+0xc]
009747  2B06AC59           sub ax,[0x59ac]
00974b  8946FE             mov [bp-0x2],ax
00974e  837EFE00           cmp word [bp-0x2],byte +0x0
009752  7E07               jng 0x975b
009754  C746FC0000         mov word [bp-0x4],0x0
009759  EB0D               jmp short 0x9768
00975b  C746FC0200         mov word [bp-0x4],0x2
009760  8B46FE             mov ax,[bp-0x2]
009763  F7D8               neg ax
009765  8946FE             mov [bp-0x2],ax
009768  C45E0C             les bx,[bp+0xc]
00976b  268B07             mov ax,[es:bx]
00976e  3B46FE             cmp ax,[bp-0x2]
009771  7D09               jnl 0x977c
009773  8B46FC             mov ax,[bp-0x4]
009776  C45E08             les bx,[bp+0x8]
009779  268907             mov [es:bx],ax
00977c  8B46FE             mov ax,[bp-0x2]
00977f  C45E0C             les bx,[bp+0xc]
009782  260107             add [es:bx],ax
009785  8BE5               mov sp,bp
009787  5D                 pop bp
009788  CB                 retf
009789  55                 push bp
00978a  8BEC               mov bp,sp
00978c  83EC02             sub sp,byte +0x2
00978f  833EB25A0B         cmp word [0x5ab2],byte +0xb
009794  7D04               jnl 0x979a
009796  FF06B25A           inc word [0x5ab2]
00979a  FF066858           inc word [0x5868]
00979e  C7069C590200       mov word [0x599c],0x2
0097a4  C606FE5900         mov byte [0x59fe],0x0
0097a9  B80100             mov ax,0x1
0097ac  50                 push ax
0097ad  B80500             mov ax,0x5
0097b0  50                 push ax
0097b1  9A43045216         call 0x1652:0x443
0097b6  83C404             add sp,byte +0x4
0097b9  9A1303710F         call 0xf71:0x313
0097be  C746FE0000         mov word [bp-0x2],0x0
0097c3  EB0B               jmp short 0x97d0
0097c5  8B5EFE             mov bx,[bp-0x2]
0097c8  C6878A5A00         mov byte [bx+0x5a8a],0x0
0097cd  FF46FE             inc word [bp-0x2]
0097d0  837EFE1E           cmp word [bp-0x2],byte +0x1e
0097d4  7CEF               jl 0x97c5
0097d6  0E                 push cs
0097d7  E8EEF4             call 0x8cc8
0097da  0E                 push cs
0097db  E836F3             call 0x8b14
0097de  0E                 push cs
0097df  E80DF7             call 0x8eef
0097e2  B80300             mov ax,0x3
0097e5  50                 push ax
0097e6  9AC9045216         call 0x1652:0x4c9
0097eb  44                 inc sp
0097ec  44                 inc sp
0097ed  C70630150100       mov word [0x1530],0x1
0097f3  BBE006             mov bx,0x6e0
0097f6  8CDA               mov dx,ds
0097f8  8BC3               mov ax,bx
0097fa  B91400             mov cx,0x14
0097fd  9A5C260000         call 0x0:0x265c
009802  9AAF015216         call 0x1652:0x1af
009807  83C414             add sp,byte +0x14
00980a  BBF406             mov bx,0x6f4
00980d  8CDA               mov dx,ds
00980f  8BC3               mov ax,bx
009811  B91400             mov cx,0x14
009814  9A5C260000         call 0x0:0x265c
009819  9AAF015216         call 0x1652:0x1af
00981e  83C414             add sp,byte +0x14
009821  BB0807             mov bx,0x708
009824  8CDA               mov dx,ds
009826  8BC3               mov ax,bx
009828  B91400             mov cx,0x14
00982b  9A5C260000         call 0x0:0x265c
009830  9AAF015216         call 0x1652:0x1af
009835  83C414             add sp,byte +0x14
009838  BB1C07             mov bx,0x71c
00983b  8CDA               mov dx,ds
00983d  8BC3               mov ax,bx
00983f  B91400             mov cx,0x14
009842  9A5C260000         call 0x0:0x265c
009847  9AAF015216         call 0x1652:0x1af
00984c  83C414             add sp,byte +0x14
00984f  803E6C5900         cmp byte [0x596c],0x0
009854  7417               jz 0x986d
009856  BB3007             mov bx,0x730
009859  8CDA               mov dx,ds
00985b  8BC3               mov ax,bx
00985d  B91400             mov cx,0x14
009860  9A5C260000         call 0x0:0x265c
009865  9AAF015216         call 0x1652:0x1af
00986a  83C414             add sp,byte +0x14
00986d  C746FE0000         mov word [bp-0x2],0x0
009872  EB10               jmp short 0x9884
009874  8B46FE             mov ax,[bp-0x2]
009877  40                 inc ax
009878  8B5EFE             mov bx,[bp-0x2]
00987b  D1E3               shl bx,1
00987d  8987845A           mov [bx+0x5a84],ax
009881  FF46FE             inc word [bp-0x2]
009884  837EFE03           cmp word [bp-0x2],byte +0x3
009888  7CEA               jl 0x9874
00988a  9AAA015B11         call 0x115b:0x1aa
00988f  8BE5               mov sp,bp
009891  5D                 pop bp
009892  CB                 retf
009893  55                 push bp
009894  8BEC               mov bp,sp
009896  83EC06             sub sp,byte +0x6
009899  C746FC0000         mov word [bp-0x4],0x0
00989e  EB03               jmp short 0x98a3
0098a0  FF46FC             inc word [bp-0x4]
0098a3  8B5EFC             mov bx,[bp-0x4]
0098a6  D1E3               shl bx,1
0098a8  8B87845A           mov ax,[bx+0x5a84]
0098ac  3B4606             cmp ax,[bp+0x6]
0098af  75EF               jnz 0x98a0
0098b1  A19E59             mov ax,[0x599e]
0098b4  48                 dec ax
0098b5  8946FE             mov [bp-0x2],ax
0098b8  8B46FC             mov ax,[bp-0x4]
0098bb  3B46FE             cmp ax,[bp-0x2]
0098be  7D32               jnl 0x98f2
0098c0  8B46FC             mov ax,[bp-0x4]
0098c3  8946FA             mov [bp-0x6],ax
0098c6  EB16               jmp short 0x98de
0098c8  8B5EFA             mov bx,[bp-0x6]
0098cb  43                 inc bx
0098cc  D1E3               shl bx,1
0098ce  8B87845A           mov ax,[bx+0x5a84]
0098d2  8B5EFA             mov bx,[bp-0x6]
0098d5  D1E3               shl bx,1
0098d7  8987845A           mov [bx+0x5a84],ax
0098db  FF46FA             inc word [bp-0x6]
0098de  8B46FA             mov ax,[bp-0x6]
0098e1  3B46FE             cmp ax,[bp-0x2]
0098e4  7CE2               jl 0x98c8
0098e6  8B4606             mov ax,[bp+0x6]
0098e9  8B5EFE             mov bx,[bp-0x2]
0098ec  D1E3               shl bx,1
0098ee  8987845A           mov [bx+0x5a84],ax
0098f2  8BE5               mov sp,bp
0098f4  5D                 pop bp
0098f5  CB                 retf
0098f6  C7069C590200       mov word [0x599c],0x2
0098fc  B80100             mov ax,0x1
0098ff  50                 push ax
009900  B80600             mov ax,0x6
009903  50                 push ax
009904  9A43045216         call 0x1652:0x443
009909  83C404             add sp,byte +0x4
00990c  33C0               xor ax,ax
00990e  50                 push ax
00990f  9A0A035216         call 0x1652:0x30a
009914  44                 inc sp
009915  44                 inc sp
009916  CB                 retf
009917  B80100             mov ax,0x1
00991a  50                 push ax
00991b  B80500             mov ax,0x5
00991e  50                 push ax
00991f  9A43045216         call 0x1652:0x443
009924  83C404             add sp,byte +0x4
009927  C606FE5900         mov byte [0x59fe],0x0
00992c  33C0               xor ax,ax
00992e  50                 push ax
00992f  9A0A035216         call 0x1652:0x30a
009934  44                 inc sp
009935  44                 inc sp
009936  CB                 retf
009937  55                 push bp
009938  8BEC               mov bp,sp
00993a  83EC04             sub sp,byte +0x4
00993d  8B4606             mov ax,[bp+0x6]
009940  3D0100             cmp ax,0x1
009943  7408               jz 0x994d
009945  3D0200             cmp ax,0x2
009948  743D               jz 0x9987
00994a  E9EB00             jmp 0x9a38
00994d  33C0               xor ax,ax
00994f  50                 push ax
009950  0E                 push cs
009951  E8E8EF             call 0x893c
009954  44                 inc sp
009955  44                 inc sp
009956  8946FC             mov [bp-0x4],ax
009959  8B5EFC             mov bx,[bp-0x4]
00995c  C6878A5A03         mov byte [bx+0x5a8a],0x3
009961  FF76FC             push word [bp-0x4]
009964  0E                 push cs
009965  E8F507             call 0xa15d
009968  44                 inc sp
009969  44                 inc sp
00996a  B80200             mov ax,0x2
00996d  50                 push ax
00996e  33C0               xor ax,ax
009970  50                 push ax
009971  9A14055216         call 0x1652:0x514
009976  83C404             add sp,byte +0x4
009979  B80500             mov ax,0x5
00997c  50                 push ax
00997d  9A0B00D210         call 0x10d2:0xb
009982  44                 inc sp
009983  44                 inc sp
009984  E9B300             jmp 0x9a3a
009987  0E                 push cs
009988  E8D3EF             call 0x895e
00998b  8946FC             mov [bp-0x4],ax
00998e  8B5EFC             mov bx,[bp-0x4]
009991  C6878A5A01         mov byte [bx+0x5a8a],0x1
009996  FF76FC             push word [bp-0x4]
009999  0E                 push cs
00999a  E8C007             call 0xa15d
00999d  44                 inc sp
00999e  44                 inc sp
00999f  8B46FC             mov ax,[bp-0x4]
0099a2  99                 cwd
0099a3  52                 push dx
0099a4  50                 push ax
0099a5  33C0               xor ax,ax
0099a7  50                 push ax
0099a8  0E                 push cs
0099a9  E84301             call 0x9aef
0099ac  83C406             add sp,byte +0x6
0099af  B80100             mov ax,0x1
0099b2  50                 push ax
0099b3  33C0               xor ax,ax
0099b5  50                 push ax
0099b6  9A14055216         call 0x1652:0x514
0099bb  83C404             add sp,byte +0x4
0099be  C746FE0000         mov word [bp-0x2],0x0
0099c3  EB41               jmp short 0x9a06
0099c5  8B46FE             mov ax,[bp-0x2]
0099c8  40                 inc ax
0099c9  50                 push ax
0099ca  FF76FC             push word [bp-0x4]
0099cd  0E                 push cs
0099ce  E8A6E8             call 0x8277
0099d1  83C404             add sp,byte +0x4
0099d4  0AC0               or al,al
0099d6  742B               jz 0x9a03
0099d8  8B46FE             mov ax,[bp-0x2]
0099db  40                 inc ax
0099dc  50                 push ax
0099dd  0E                 push cs
0099de  E8FDE7             call 0x81de
0099e1  44                 inc sp
0099e2  44                 inc sp
0099e3  0E                 push cs
0099e4  E89C07             call 0xa183
0099e7  0AC0               or al,al
0099e9  7502               jnz 0x99ed
0099eb  EB4D               jmp short 0x9a3a
0099ed  8B46FE             mov ax,[bp-0x2]
0099f0  40                 inc ax
0099f1  50                 push ax
0099f2  0E                 push cs
0099f3  E8E7F8             call 0x92dd
0099f6  44                 inc sp
0099f7  44                 inc sp
0099f8  B80B00             mov ax,0xb
0099fb  50                 push ax
0099fc  9A0B00D210         call 0x10d2:0xb
009a01  44                 inc sp
009a02  44                 inc sp
009a03  FF46FE             inc word [bp-0x2]
009a06  8B46FE             mov ax,[bp-0x2]
009a09  3B069E59           cmp ax,[0x599e]
009a0d  7CB6               jl 0x99c5
009a0f  A1A459             mov ax,[0x59a4]
009a12  3B46FC             cmp ax,[bp-0x4]
009a15  7514               jnz 0x9a2b
009a17  B80400             mov ax,0x4
009a1a  50                 push ax
009a1b  9ABD035216         call 0x1652:0x3bd
009a20  44                 inc sp
009a21  44                 inc sp
009a22  3D0600             cmp ax,0x6
009a25  7504               jnz 0x9a2b
009a27  0E                 push cs
009a28  E87600             call 0x9aa1
009a2b  B80400             mov ax,0x4
009a2e  50                 push ax
009a2f  9A0B00D210         call 0x10d2:0xb
009a34  44                 inc sp
009a35  44                 inc sp
009a36  EB02               jmp short 0x9a3a
009a38  EB00               jmp short 0x9a3a
009a3a  8BE5               mov sp,bp
009a3c  5D                 pop bp
009a3d  CB                 retf
009a3e  55                 push bp
009a3f  8BEC               mov bp,sp
009a41  8B4606             mov ax,[bp+0x6]
009a44  3B069C59           cmp ax,[0x599c]
009a48  740F               jz 0x9a59
009a4a  B80100             mov ax,0x1
009a4d  50                 push ax
009a4e  B80600             mov ax,0x6
009a51  50                 push ax
009a52  9A43045216         call 0x1652:0x443
009a57  8BE5               mov sp,bp
009a59  8B4606             mov ax,[bp+0x6]
009a5c  A39C59             mov [0x599c],ax
009a5f  833E9C5902         cmp word [0x599c],byte +0x2
009a64  7439               jz 0x9a9f
009a66  B80600             mov ax,0x6
009a69  50                 push ax
009a6a  9A71025216         call 0x1652:0x271
009a6f  8BE5               mov sp,bp
009a71  0AC0               or al,al
009a73  7414               jz 0x9a89
009a75  33D2               xor dx,dx
009a77  B83C00             mov ax,0x3c
009a7a  52                 push dx
009a7b  50                 push ax
009a7c  B80600             mov ax,0x6
009a7f  50                 push ax
009a80  9A19045216         call 0x1652:0x419
009a85  8BE5               mov sp,bp
009a87  EB16               jmp short 0x9a9f
009a89  BB4407             mov bx,0x744
009a8c  8CDA               mov dx,ds
009a8e  8BC3               mov ax,bx
009a90  B91400             mov cx,0x14
009a93  9A5C260000         call 0x0:0x265c
009a98  9AAF015216         call 0x1652:0x1af
009a9d  8BE5               mov sp,bp
009a9f  5D                 pop bp
009aa0  CB                 retf
009aa1  B80400             mov ax,0x4
009aa4  50                 push ax
009aa5  B80400             mov ax,0x4
009aa8  50                 push ax
009aa9  9A14055216         call 0x1652:0x514
009aae  83C404             add sp,byte +0x4
009ab1  B80100             mov ax,0x1
009ab4  50                 push ax
009ab5  B80400             mov ax,0x4
009ab8  50                 push ax
009ab9  9A6A055216         call 0x1652:0x56a
009abe  83C404             add sp,byte +0x4
009ac1  33D2               xor dx,dx
009ac3  B80100             mov ax,0x1
009ac6  52                 push dx
009ac7  50                 push ax
009ac8  B80400             mov ax,0x4
009acb  50                 push ax
009acc  9AEF035216         call 0x1652:0x3ef
009ad1  83C406             add sp,byte +0x6
009ad4  C706A8590F00       mov word [0x59a8],0xf
009ada  C606BC6101         mov byte [0x61bc],0x1
009adf  FF36A459           push word [0x59a4]
009ae3  0E                 push cs
009ae4  E87606             call 0xa15d
009ae7  44                 inc sp
009ae8  44                 inc sp
009ae9  C606FE1701         mov byte [0x17fe],0x1
009aee  CB                 retf
009aef  55                 push bp
009af0  8BEC               mov bp,sp
009af2  83EC04             sub sp,byte +0x4
009af5  8B560A             mov dx,[bp+0xa]
009af8  8B4608             mov ax,[bp+0x8]
009afb  8956FE             mov [bp-0x2],dx
009afe  8946FC             mov [bp-0x4],ax
009b01  FF76FE             push word [bp-0x2]
009b04  FF76FC             push word [bp-0x4]
009b07  FF7606             push word [bp+0x6]
009b0a  9AEA045216         call 0x1652:0x4ea
009b0f  83C406             add sp,byte +0x6
009b12  8BE5               mov sp,bp
009b14  5D                 pop bp
009b15  CB                 retf
009b16  55                 push bp
009b17  8BEC               mov bp,sp
009b19  83EC02             sub sp,byte +0x2
009b1c  8B4606             mov ax,[bp+0x6]
009b1f  BA1600             mov dx,0x16
009b22  F7E2               mul dx
009b24  8BD8               mov bx,ax
009b26  81C3A059           add bx,0x59a0
009b2a  8CD8               mov ax,ds
009b2c  8EC0               mov es,ax
009b2e  268B5F04           mov bx,[es:bx+0x4]
009b32  D1E3               shl bx,1
009b34  8B87005A           mov ax,[bx+0x5a00]
009b38  8B5E06             mov bx,[bp+0x6]
009b3b  4B                 dec bx
009b3c  D1E3               shl bx,1
009b3e  89874E06           mov [bx+0x64e],ax
009b42  8B4606             mov ax,[bp+0x6]
009b45  BA1600             mov dx,0x16
009b48  F7E2               mul dx
009b4a  8BD8               mov bx,ax
009b4c  81C3A059           add bx,0x59a0
009b50  8CD8               mov ax,ds
009b52  8EC0               mov es,ax
009b54  268B5F04           mov bx,[es:bx+0x4]
009b58  808F3C5A58         or byte [bx+0x5a3c],0x58
009b5d  B80400             mov ax,0x4
009b60  50                 push ax
009b61  33C0               xor ax,ax
009b63  50                 push ax
009b64  9A14055216         call 0x1652:0x514
009b69  83C404             add sp,byte +0x4
009b6c  B85A00             mov ax,0x5a
009b6f  50                 push ax
009b70  33C0               xor ax,ax
009b72  50                 push ax
009b73  9A44087E0A         call 0xa7e:0x844
009b78  83C404             add sp,byte +0x4
009b7b  051E00             add ax,0x1e
009b7e  83D200             adc dx,byte +0x0
009b81  52                 push dx
009b82  50                 push ax
009b83  33C0               xor ax,ax
009b85  50                 push ax
009b86  0E                 push cs
009b87  E865FF             call 0x9aef
009b8a  83C406             add sp,byte +0x6
009b8d  B80100             mov ax,0x1
009b90  50                 push ax
009b91  33C0               xor ax,ax
009b93  50                 push ax
009b94  9A37055216         call 0x1652:0x537
009b99  83C404             add sp,byte +0x4
009b9c  8B4608             mov ax,[bp+0x8]
009b9f  3D0300             cmp ax,0x3
009ba2  7726               ja 0x9bca
009ba4  8BD8               mov bx,ax
009ba6  D1E3               shl bx,1
009ba8  2EFFA73D1D         jmp [cs:bx+0x1d3d]
009bad  45                 inc bp
009bae  1D4C1D             sbb ax,0x1d4c
009bb1  5A                 pop dx
009bb2  1D531D             sbb ax,0x1d53
009bb5  C746FE0100         mov word [bp-0x2],0x1
009bba  EB15               jmp short 0x9bd1
009bbc  C746FE0400         mov word [bp-0x2],0x4
009bc1  EB0E               jmp short 0x9bd1
009bc3  C746FE0A00         mov word [bp-0x2],0xa
009bc8  EB07               jmp short 0x9bd1
009bca  C746FE0F00         mov word [bp-0x2],0xf
009bcf  EB00               jmp short 0x9bd1
009bd1  8B46FE             mov ax,[bp-0x2]
009bd4  50                 push ax
009bd5  8B4606             mov ax,[bp+0x6]
009bd8  BA1600             mov dx,0x16
009bdb  F7E2               mul dx
009bdd  8BD8               mov bx,ax
009bdf  81C3A059           add bx,0x59a0
009be3  8CD8               mov ax,ds
009be5  8EC0               mov es,ax
009be7  58                 pop ax
009be8  26894708           mov [es:bx+0x8],ax
009bec  8B4606             mov ax,[bp+0x6]
009bef  BA1600             mov dx,0x16
009bf2  F7E2               mul dx
009bf4  8BD8               mov bx,ax
009bf6  81C3A059           add bx,0x59a0
009bfa  8CD8               mov ax,ds
009bfc  8EC0               mov es,ax
009bfe  26FF7704           push word [es:bx+0x4]
009c02  0E                 push cs
009c03  E85705             call 0xa15d
009c06  44                 inc sp
009c07  44                 inc sp
009c08  8BE5               mov sp,bp
009c0a  5D                 pop bp
009c0b  CB                 retf
009c0c  C606FE5901         mov byte [0x59fe],0x1
009c11  B80500             mov ax,0x5
009c14  50                 push ax
009c15  9A71025216         call 0x1652:0x271
009c1a  44                 inc sp
009c1b  44                 inc sp
009c1c  0AC0               or al,al
009c1e  7415               jz 0x9c35
009c20  33D2               xor dx,dx
009c22  B85A00             mov ax,0x5a
009c25  52                 push dx
009c26  50                 push ax
009c27  B80500             mov ax,0x5
009c2a  50                 push ax
009c2b  9A19045216         call 0x1652:0x419
009c30  83C406             add sp,byte +0x6
009c33  EB27               jmp short 0x9c5c
009c35  BB5807             mov bx,0x758
009c38  8CDA               mov dx,ds
009c3a  8BC3               mov ax,bx
009c3c  B91400             mov cx,0x14
009c3f  9A5C260000         call 0x0:0x265c
009c44  9AAF015216         call 0x1652:0x1af
009c49  83C414             add sp,byte +0x14
009c4c  B80100             mov ax,0x1
009c4f  50                 push ax
009c50  B80500             mov ax,0x5
009c53  50                 push ax
009c54  9A43045216         call 0x1652:0x443
009c59  83C404             add sp,byte +0x4
009c5c  B80300             mov ax,0x3
009c5f  50                 push ax
009c60  9A0B00D210         call 0x10d2:0xb
009c65  44                 inc sp
009c66  44                 inc sp
009c67  CB                 retf
009c68  833E301500         cmp word [0x1530],byte +0x0
009c6d  7430               jz 0x9c9f
009c6f  803E9A5900         cmp byte [0x599a],0x0
009c74  7507               jnz 0x9c7d
009c76  9A56067A11         call 0x117a:0x656
009c7b  EB05               jmp short 0x9c82
009c7d  9AC9067A11         call 0x117a:0x6c9
009c82  A09A59             mov al,[0x599a]
009c85  B400               mov ah,0x0
009c87  99                 cwd
009c88  52                 push dx
009c89  50                 push ax
009c8a  9A5A075216         call 0x1652:0x75a
009c8f  83C404             add sp,byte +0x4
009c92  A09A59             mov al,[0x599a]
009c95  F6D8               neg al
009c97  1AC0               sbb al,al
009c99  FEC0               inc al
009c9b  98                 cbw
009c9c  A29A59             mov [0x599a],al
009c9f  CB                 retf
009ca0  55                 push bp
009ca1  8BEC               mov bp,sp
009ca3  83EC02             sub sp,byte +0x2
009ca6  FF7608             push word [bp+0x8]
009ca9  FF7606             push word [bp+0x6]
009cac  0E                 push cs
009cad  E8C7E5             call 0x8277
009cb0  83C404             add sp,byte +0x4
009cb3  0AC0               or al,al
009cb5  7503               jnz 0x9cba
009cb7  E98300             jmp 0x9d3d
009cba  8B4606             mov ax,[bp+0x6]
009cbd  3B06A459           cmp ax,[0x59a4]
009cc1  7520               jnz 0x9ce3
009cc3  B80400             mov ax,0x4
009cc6  50                 push ax
009cc7  9ABD035216         call 0x1652:0x3bd
009ccc  44                 inc sp
009ccd  44                 inc sp
009cce  3D0400             cmp ax,0x4
009cd1  7510               jnz 0x9ce3
009cd3  B80600             mov ax,0x6
009cd6  50                 push ax
009cd7  B80400             mov ax,0x4
009cda  50                 push ax
009cdb  9A14055216         call 0x1652:0x514
009ce0  83C404             add sp,byte +0x4
009ce3  C746FE0000         mov word [bp-0x2],0x0
009ce8  EB4A               jmp short 0x9d34
009cea  8B46FE             mov ax,[bp-0x2]
009ced  40                 inc ax
009cee  3B4608             cmp ax,[bp+0x8]
009cf1  743E               jz 0x9d31
009cf3  8B46FE             mov ax,[bp-0x2]
009cf6  40                 inc ax
009cf7  BA1600             mov dx,0x16
009cfa  F7E2               mul dx
009cfc  8BD8               mov bx,ax
009cfe  81C3A059           add bx,0x59a0
009d02  8CD8               mov ax,ds
009d04  8EC0               mov es,ax
009d06  268B4704           mov ax,[es:bx+0x4]
009d0a  3B4606             cmp ax,[bp+0x6]
009d0d  7522               jnz 0x9d31
009d0f  8B46FE             mov ax,[bp-0x2]
009d12  40                 inc ax
009d13  50                 push ax
009d14  9ABD035216         call 0x1652:0x3bd
009d19  44                 inc sp
009d1a  44                 inc sp
009d1b  3D0400             cmp ax,0x4
009d1e  7511               jnz 0x9d31
009d20  B80600             mov ax,0x6
009d23  50                 push ax
009d24  8B46FE             mov ax,[bp-0x2]
009d27  40                 inc ax
009d28  50                 push ax
009d29  9A14055216         call 0x1652:0x514
009d2e  83C404             add sp,byte +0x4
009d31  FF46FE             inc word [bp-0x2]
009d34  8B46FE             mov ax,[bp-0x2]
009d37  3B069E59           cmp ax,[0x599e]
009d3b  7CAD               jl 0x9cea
009d3d  8BE5               mov sp,bp
009d3f  5D                 pop bp
009d40  CB                 retf
009d41  55                 push bp
009d42  8BEC               mov bp,sp
009d44  83EC06             sub sp,byte +0x6
009d47  FF7606             push word [bp+0x6]
009d4a  0E                 push cs
009d4b  E80DE2             call 0x7f5b
009d4e  44                 inc sp
009d4f  44                 inc sp
009d50  33C0               xor ax,ax
009d52  50                 push ax
009d53  0E                 push cs
009d54  E8E5EB             call 0x893c
009d57  44                 inc sp
009d58  44                 inc sp
009d59  8946FA             mov [bp-0x6],ax
009d5c  FF7606             push word [bp+0x6]
009d5f  0E                 push cs
009d60  E815EB             call 0x8878
009d63  44                 inc sp
009d64  44                 inc sp
009d65  0AC0               or al,al
009d67  7415               jz 0x9d7e
009d69  B80600             mov ax,0x6
009d6c  50                 push ax
009d6d  B80400             mov ax,0x4
009d70  50                 push ax
009d71  9A14055216         call 0x1652:0x514
009d76  83C404             add sp,byte +0x4
009d79  C746FA0000         mov word [bp-0x6],0x0
009d7e  8B4606             mov ax,[bp+0x6]
009d81  BA1600             mov dx,0x16
009d84  F7E2               mul dx
009d86  8BD8               mov bx,ax
009d88  81C3A059           add bx,0x59a0
009d8c  8CD8               mov ax,ds
009d8e  8EC0               mov es,ax
009d90  268B4704           mov ax,[es:bx+0x4]
009d94  8946FC             mov [bp-0x4],ax
009d97  FF46FA             inc word [bp-0x6]
009d9a  8B46FA             mov ax,[bp-0x6]
009d9d  3D1500             cmp ax,0x15
009da0  7D03               jnl 0x9da5
009da2  E9C800             jmp 0x9e6d
009da5  B80200             mov ax,0x2
009da8  50                 push ax
009da9  FF7606             push word [bp+0x6]
009dac  0E                 push cs
009dad  E866FD             call 0x9b16
009db0  83C404             add sp,byte +0x4
009db3  8B46FC             mov ax,[bp-0x4]
009db6  3B06A459           cmp ax,[0x59a4]
009dba  7559               jnz 0x9e15
009dbc  B80400             mov ax,0x4
009dbf  50                 push ax
009dc0  9ABD035216         call 0x1652:0x3bd
009dc5  44                 inc sp
009dc6  44                 inc sp
009dc7  3D0600             cmp ax,0x6
009dca  7549               jnz 0x9e15
009dcc  0E                 push cs
009dcd  E892F4             call 0x9262
009dd0  B80A00             mov ax,0xa
009dd3  50                 push ax
009dd4  9A0B00D210         call 0x10d2:0xb
009dd9  44                 inc sp
009dda  44                 inc sp
009ddb  8B4606             mov ax,[bp+0x6]
009dde  BA1600             mov dx,0x16
009de1  F7E2               mul dx
009de3  8BD8               mov bx,ax
009de5  81C3A059           add bx,0x59a0
009de9  8CD8               mov ax,ds
009deb  8EC0               mov es,ax
009ded  26FF37             push word [es:bx]
009df0  9A83045610         call 0x1056:0x483
009df5  44                 inc sp
009df6  44                 inc sp
009df7  B80300             mov ax,0x3
009dfa  50                 push ax
009dfb  0E                 push cs
009dfc  E83FFC             call 0x9a3e
009dff  44                 inc sp
009e00  44                 inc sp
009e01  833E985900         cmp word [0x5998],byte +0x0
009e06  7C07               jl 0x9e0f
009e08  803E6C5900         cmp byte [0x596c],0x0
009e0d  7406               jz 0x9e15
009e0f  0E                 push cs
009e10  E89FEA             call 0x88b2
009e13  EB71               jmp short 0x9e86
009e15  C746FE0000         mov word [bp-0x2],0x0
009e1a  EB46               jmp short 0x9e62
009e1c  8B46FE             mov ax,[bp-0x2]
009e1f  40                 inc ax
009e20  BA1600             mov dx,0x16
009e23  F7E2               mul dx
009e25  8BD8               mov bx,ax
009e27  81C3A059           add bx,0x59a0
009e2b  8CD8               mov ax,ds
009e2d  8EC0               mov es,ax
009e2f  268B4704           mov ax,[es:bx+0x4]
009e33  3B46FC             cmp ax,[bp-0x4]
009e36  7527               jnz 0x9e5f
009e38  8B46FE             mov ax,[bp-0x2]
009e3b  40                 inc ax
009e3c  50                 push ax
009e3d  9ABD035216         call 0x1652:0x3bd
009e42  44                 inc sp
009e43  44                 inc sp
009e44  3D0600             cmp ax,0x6
009e47  7516               jnz 0x9e5f
009e49  8B46FE             mov ax,[bp-0x2]
009e4c  40                 inc ax
009e4d  50                 push ax
009e4e  0E                 push cs
009e4f  E88BF4             call 0x92dd
009e52  44                 inc sp
009e53  44                 inc sp
009e54  B80B00             mov ax,0xb
009e57  50                 push ax
009e58  9A0B00D210         call 0x10d2:0xb
009e5d  44                 inc sp
009e5e  44                 inc sp
009e5f  FF46FE             inc word [bp-0x2]
009e62  8B46FE             mov ax,[bp-0x2]
009e65  3B069E59           cmp ax,[0x599e]
009e69  7CB1               jl 0x9e1c
009e6b  EB10               jmp short 0x9e7d
009e6d  8B46FA             mov ax,[bp-0x6]
009e70  99                 cwd
009e71  52                 push dx
009e72  50                 push ax
009e73  33C0               xor ax,ax
009e75  50                 push ax
009e76  0E                 push cs
009e77  E875FC             call 0x9aef
009e7a  83C406             add sp,byte +0x6
009e7d  FF76FC             push word [bp-0x4]
009e80  0E                 push cs
009e81  E8D902             call 0xa15d
009e84  44                 inc sp
009e85  44                 inc sp
009e86  8BE5               mov sp,bp
009e88  5D                 pop bp
009e89  CB                 retf
009e8a  55                 push bp
009e8b  8BEC               mov bp,sp
009e8d  83EC02             sub sp,byte +0x2
009e90  9A57035216         call 0x1652:0x357
009e95  8946FE             mov [bp-0x2],ax
009e98  8B4606             mov ax,[bp+0x6]
009e9b  48                 dec ax
009e9c  3D0500             cmp ax,0x5
009e9f  7772               ja 0x9f13
009ea1  8BD8               mov bx,ax
009ea3  D1E3               shl bx,1
009ea5  2EFFA73A20         jmp [cs:bx+0x203a]
009eaa  46                 inc si
009eab  205120             and [bx+di+0x20],dl
009eae  80208B             and byte [bx+si],0x8b
009eb1  209620A1           and [bp-0x5ee0],dl
009eb5  20FF               and bh,bh
009eb7  76FE               jna 0x9eb7
009eb9  0E                 push cs
009eba  E859E5             call 0x8416
009ebd  44                 inc sp
009ebe  44                 inc sp
009ebf  EB54               jmp short 0x9f15
009ec1  B80300             mov ax,0x3
009ec4  50                 push ax
009ec5  33C0               xor ax,ax
009ec7  50                 push ax
009ec8  9A14055216         call 0x1652:0x514
009ecd  83C404             add sp,byte +0x4
009ed0  8B1EB25A           mov bx,[0x5ab2]
009ed4  D1E3               shl bx,1
009ed6  FFB73606           push word [bx+0x636]
009eda  33C0               xor ax,ax
009edc  50                 push ax
009edd  9A37055216         call 0x1652:0x537
009ee2  83C404             add sp,byte +0x4
009ee5  FF76FE             push word [bp-0x2]
009ee8  0E                 push cs
009ee9  E8A7F9             call 0x9893
009eec  44                 inc sp
009eed  44                 inc sp
009eee  EB25               jmp short 0x9f15
009ef0  FF76FE             push word [bp-0x2]
009ef3  0E                 push cs
009ef4  E82200             call 0x9f19
009ef7  44                 inc sp
009ef8  44                 inc sp
009ef9  EB1A               jmp short 0x9f15
009efb  FF76FE             push word [bp-0x2]
009efe  0E                 push cs
009eff  E84701             call 0xa049
009f02  44                 inc sp
009f03  44                 inc sp
009f04  EB0F               jmp short 0x9f15
009f06  FF76FE             push word [bp-0x2]
009f09  0E                 push cs
009f0a  E834FE             call 0x9d41
009f0d  44                 inc sp
009f0e  44                 inc sp
009f0f  EB04               jmp short 0x9f15
009f11  EB02               jmp short 0x9f15
009f13  EB00               jmp short 0x9f15
009f15  8BE5               mov sp,bp
009f17  5D                 pop bp
009f18  CB                 retf
009f19  55                 push bp
009f1a  8BEC               mov bp,sp
009f1c  83EC04             sub sp,byte +0x4
009f1f  8B4606             mov ax,[bp+0x6]
009f22  BA1600             mov dx,0x16
009f25  F7E2               mul dx
009f27  8BD8               mov bx,ax
009f29  81C3A059           add bx,0x59a0
009f2d  8CD8               mov ax,ds
009f2f  8EC0               mov es,ax
009f31  268B4704           mov ax,[es:bx+0x4]
009f35  8946FC             mov [bp-0x4],ax
009f38  8B4606             mov ax,[bp+0x6]
009f3b  BA1600             mov dx,0x16
009f3e  F7E2               mul dx
009f40  8BD8               mov bx,ax
009f42  81C3A059           add bx,0x59a0
009f46  8CD8               mov ax,ds
009f48  8EC0               mov es,ax
009f4a  268B4706           mov ax,[es:bx+0x6]
009f4e  8946FE             mov [bp-0x2],ax
009f51  837EFCFF           cmp word [bp-0x4],byte -0x1
009f55  7446               jz 0x9f9d
009f57  8B5EFC             mov bx,[bp-0x4]
009f5a  80BF8A5A00         cmp byte [bx+0x5a8a],0x0
009f5f  743C               jz 0x9f9d
009f61  FF7606             push word [bp+0x6]
009f64  FF76FC             push word [bp-0x4]
009f67  0E                 push cs
009f68  E80CE3             call 0x8277
009f6b  83C404             add sp,byte +0x4
009f6e  0AC0               or al,al
009f70  742B               jz 0x9f9d
009f72  FF7606             push word [bp+0x6]
009f75  0E                 push cs
009f76  E865E2             call 0x81de
009f79  44                 inc sp
009f7a  44                 inc sp
009f7b  0E                 push cs
009f7c  E80402             call 0xa183
009f7f  0AC0               or al,al
009f81  7503               jnz 0x9f86
009f83  E9BF00             jmp 0xa045
009f86  FF7606             push word [bp+0x6]
009f89  0E                 push cs
009f8a  E850F3             call 0x92dd
009f8d  44                 inc sp
009f8e  44                 inc sp
009f8f  B80B00             mov ax,0xb
009f92  50                 push ax
009f93  9A0B00D210         call 0x10d2:0xb
009f98  44                 inc sp
009f99  44                 inc sp
009f9a  E9A800             jmp 0xa045
009f9d  837EFEFF           cmp word [bp-0x2],byte -0x1
009fa1  7444               jz 0x9fe7
009fa3  8B5EFE             mov bx,[bp-0x2]
009fa6  80BF8A5A00         cmp byte [bx+0x5a8a],0x0
009fab  743A               jz 0x9fe7
009fad  FF7606             push word [bp+0x6]
009fb0  FF76FE             push word [bp-0x2]
009fb3  0E                 push cs
009fb4  E8C0E2             call 0x8277
009fb7  83C404             add sp,byte +0x4
009fba  0AC0               or al,al
009fbc  7429               jz 0x9fe7
009fbe  FF7606             push word [bp+0x6]
009fc1  0E                 push cs
009fc2  E819E2             call 0x81de
009fc5  44                 inc sp
009fc6  44                 inc sp
009fc7  0E                 push cs
009fc8  E8B801             call 0xa183
009fcb  0AC0               or al,al
009fcd  7502               jnz 0x9fd1
009fcf  EB74               jmp short 0xa045
009fd1  FF7606             push word [bp+0x6]
009fd4  0E                 push cs
009fd5  E805F3             call 0x92dd
009fd8  44                 inc sp
009fd9  44                 inc sp
009fda  B80B00             mov ax,0xb
009fdd  50                 push ax
009fde  9A0B00D210         call 0x10d2:0xb
009fe3  44                 inc sp
009fe4  44                 inc sp
009fe5  EB5E               jmp short 0xa045
009fe7  FF7606             push word [bp+0x6]
009fea  FF76FE             push word [bp-0x2]
009fed  0E                 push cs
009fee  E8AFFC             call 0x9ca0
009ff1  83C404             add sp,byte +0x4
009ff4  FF7606             push word [bp+0x6]
009ff7  0E                 push cs
009ff8  E81FE7             call 0x871a
009ffb  44                 inc sp
009ffc  44                 inc sp
009ffd  0AC0               or al,al
009fff  7444               jz 0xa045
00a001  8B4606             mov ax,[bp+0x6]
00a004  BA1600             mov dx,0x16
00a007  F7E2               mul dx
00a009  8BD8               mov bx,ax
00a00b  81C3A059           add bx,0x59a0
00a00f  8CD8               mov ax,ds
00a011  8EC0               mov es,ax
00a013  26837F04FF         cmp word [es:bx+0x4],byte -0x1
00a018  7422               jz 0xa03c
00a01a  8B4606             mov ax,[bp+0x6]
00a01d  BA1600             mov dx,0x16
00a020  F7E2               mul dx
00a022  8BD8               mov bx,ax
00a024  81C3A059           add bx,0x59a0
00a028  8CD8               mov ax,ds
00a02a  8EC0               mov es,ax
00a02c  26FF7702           push word [es:bx+0x2]
00a030  FF7606             push word [bp+0x6]
00a033  0E                 push cs
00a034  E8DFFA             call 0x9b16
00a037  83C404             add sp,byte +0x4
00a03a  EB09               jmp short 0xa045
00a03c  FF7606             push word [bp+0x6]
00a03f  0E                 push cs
00a040  E89AF2             call 0x92dd
00a043  44                 inc sp
00a044  44                 inc sp
00a045  8BE5               mov sp,bp
00a047  5D                 pop bp
00a048  CB                 retf
00a049  55                 push bp
00a04a  8BEC               mov bp,sp
00a04c  83EC04             sub sp,byte +0x4
00a04f  33C0               xor ax,ax
00a051  50                 push ax
00a052  0E                 push cs
00a053  E8E6E8             call 0x893c
00a056  44                 inc sp
00a057  44                 inc sp
00a058  8946FC             mov [bp-0x4],ax
00a05b  FF4EFC             dec word [bp-0x4]
00a05e  8B46FC             mov ax,[bp-0x4]
00a061  99                 cwd
00a062  52                 push dx
00a063  50                 push ax
00a064  33C0               xor ax,ax
00a066  50                 push ax
00a067  0E                 push cs
00a068  E884FA             call 0x9aef
00a06b  83C406             add sp,byte +0x6
00a06e  837EFC00           cmp word [bp-0x4],byte +0x0
00a072  7D05               jnl 0xa079
00a074  B80100             mov ax,0x1
00a077  EB02               jmp short 0xa07b
00a079  33C0               xor ax,ax
00a07b  8846FF             mov [bp-0x1],al
00a07e  FF7606             push word [bp+0x6]
00a081  0E                 push cs
00a082  E8F3E7             call 0x8878
00a085  44                 inc sp
00a086  44                 inc sp
00a087  0AC0               or al,al
00a089  7420               jz 0xa0ab
00a08b  B80600             mov ax,0x6
00a08e  50                 push ax
00a08f  B80400             mov ax,0x4
00a092  50                 push ax
00a093  9A14055216         call 0x1652:0x514
00a098  83C404             add sp,byte +0x4
00a09b  FF7606             push word [bp+0x6]
00a09e  0E                 push cs
00a09f  E814ED             call 0x8db6
00a0a2  44                 inc sp
00a0a3  44                 inc sp
00a0a4  C646FF00           mov byte [bp-0x1],0x0
00a0a8  E99F00             jmp 0xa14a
00a0ab  8B4606             mov ax,[bp+0x6]
00a0ae  BA1600             mov dx,0x16
00a0b1  F7E2               mul dx
00a0b3  8BD8               mov bx,ax
00a0b5  81C3A059           add bx,0x59a0
00a0b9  8CD8               mov ax,ds
00a0bb  8EC0               mov es,ax
00a0bd  268B4704           mov ax,[es:bx+0x4]
00a0c1  3B06A459           cmp ax,[0x59a4]
00a0c5  751F               jnz 0xa0e6
00a0c7  B80400             mov ax,0x4
00a0ca  50                 push ax
00a0cb  9ABD035216         call 0x1652:0x3bd
00a0d0  44                 inc sp
00a0d1  44                 inc sp
00a0d2  3D0600             cmp ax,0x6
00a0d5  750F               jnz 0xa0e6
00a0d7  FF7606             push word [bp+0x6]
00a0da  0E                 push cs
00a0db  E8D8EC             call 0x8db6
00a0de  44                 inc sp
00a0df  44                 inc sp
00a0e0  C646FF00           mov byte [bp-0x1],0x0
00a0e4  EB64               jmp short 0xa14a
00a0e6  C746FC0000         mov word [bp-0x4],0x0
00a0eb  EB54               jmp short 0xa141
00a0ed  8B4606             mov ax,[bp+0x6]
00a0f0  BA1600             mov dx,0x16
00a0f3  F7E2               mul dx
00a0f5  8BD8               mov bx,ax
00a0f7  81C3A059           add bx,0x59a0
00a0fb  8CD8               mov ax,ds
00a0fd  8EC0               mov es,ax
00a0ff  268B4704           mov ax,[es:bx+0x4]
00a103  50                 push ax
00a104  8B46FC             mov ax,[bp-0x4]
00a107  40                 inc ax
00a108  BA1600             mov dx,0x16
00a10b  F7E2               mul dx
00a10d  8BD8               mov bx,ax
00a10f  81C3A059           add bx,0x59a0
00a113  8CD8               mov ax,ds
00a115  8EC0               mov es,ax
00a117  58                 pop ax
00a118  263B4704           cmp ax,[es:bx+0x4]
00a11c  7520               jnz 0xa13e
00a11e  8B46FC             mov ax,[bp-0x4]
00a121  40                 inc ax
00a122  50                 push ax
00a123  9ABD035216         call 0x1652:0x3bd
00a128  44                 inc sp
00a129  44                 inc sp
00a12a  3D0600             cmp ax,0x6
00a12d  750F               jnz 0xa13e
00a12f  FF7606             push word [bp+0x6]
00a132  0E                 push cs
00a133  E880EC             call 0x8db6
00a136  44                 inc sp
00a137  44                 inc sp
00a138  C646FF00           mov byte [bp-0x1],0x0
00a13c  EB0C               jmp short 0xa14a
00a13e  FF46FC             inc word [bp-0x4]
00a141  8B46FC             mov ax,[bp-0x4]
00a144  3B069E59           cmp ax,[0x599e]
00a148  7CA3               jl 0xa0ed
00a14a  807EFF00           cmp byte [bp-0x1],0x0
00a14e  7409               jz 0xa159
00a150  FF7606             push word [bp+0x6]
00a153  0E                 push cs
00a154  E8F6EE             call 0x904d
00a157  44                 inc sp
00a158  44                 inc sp
00a159  8BE5               mov sp,bp
00a15b  5D                 pop bp
00a15c  CB                 retf
00a15d  55                 push bp
00a15e  8BEC               mov bp,sp
00a160  8B5E06             mov bx,[bp+0x6]
00a163  F6873C5A80         test byte [bx+0x5a3c],0x80
00a168  7508               jnz 0xa172
00a16a  8B5E06             mov bx,[bp+0x6]
00a16d  808F3C5A20         or byte [bx+0x5a3c],0x20
00a172  B80100             mov ax,0x1
00a175  50                 push ax
00a176  B80300             mov ax,0x3
00a179  50                 push ax
00a17a  9A43045216         call 0x1652:0x443
00a17f  8BE5               mov sp,bp
00a181  5D                 pop bp
00a182  CB                 retf
00a183  55                 push bp
00a184  8BEC               mov bp,sp
00a186  83EC02             sub sp,byte +0x2
00a189  C746FE0000         mov word [bp-0x2],0x0
00a18e  EB13               jmp short 0xa1a3
00a190  8B5EFE             mov bx,[bp-0x2]
00a193  D1E3               shl bx,1
00a195  83BF005A00         cmp word [bx+0x5a00],byte +0x0
00a19a  7E04               jng 0xa1a0
00a19c  B001               mov al,0x1
00a19e  EB64               jmp short 0xa204
00a1a0  FF46FE             inc word [bp-0x2]
00a1a3  837EFE1E           cmp word [bp-0x2],byte +0x1e
00a1a7  7CE7               jl 0xa190
00a1a9  803E6C5900         cmp byte [0x596c],0x0
00a1ae  754C               jnz 0xa1fc
00a1b0  B86400             mov ax,0x64
00a1b3  50                 push ax
00a1b4  9ABD035216         call 0x1652:0x3bd
00a1b9  44                 inc sp
00a1ba  44                 inc sp
00a1bb  3D0600             cmp ax,0x6
00a1be  743A               jz 0xa1fa
00a1c0  B80F00             mov ax,0xf
00a1c3  50                 push ax
00a1c4  9A0B00D210         call 0x10d2:0xb
00a1c9  44                 inc sp
00a1ca  44                 inc sp
00a1cb  B80600             mov ax,0x6
00a1ce  50                 push ax
00a1cf  B86400             mov ax,0x64
00a1d2  50                 push ax
00a1d3  9A14055216         call 0x1652:0x514
00a1d8  83C404             add sp,byte +0x4
00a1db  B80100             mov ax,0x1
00a1de  50                 push ax
00a1df  B80200             mov ax,0x2
00a1e2  50                 push ax
00a1e3  9A43045216         call 0x1652:0x443
00a1e8  83C404             add sp,byte +0x4
00a1eb  33C0               xor ax,ax
00a1ed  50                 push ax
00a1ee  B80300             mov ax,0x3
00a1f1  50                 push ax
00a1f2  9A43045216         call 0x1652:0x443
00a1f7  83C404             add sp,byte +0x4
00a1fa  EB04               jmp short 0xa200
00a1fc  0E                 push cs
00a1fd  E8B2E6             call 0x88b2
