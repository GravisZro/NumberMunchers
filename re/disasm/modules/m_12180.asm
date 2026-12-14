012180  7606               jna 0x12188
012182  0E                 push cs
012183  E85FFD             call 0x21ee5
012186  8BE5               mov sp,bp
012188  5D                 pop bp
012189  CB                 retf
01218a  9A7D009A0C         call 0xc9a:0x7d
01218f  9A36001812         call 0x1218:0x36
012194  9A0D075216         call 0x1652:0x70d
012199  BB3615             mov bx,0x1536
01219c  8CDA               mov dx,ds
01219e  8BC3               mov ax,bx
0121a0  B91400             mov cx,0x14
0121a3  9A5C260000         call 0x0:0x265c
0121a8  9AAF015216         call 0x1652:0x1af
0121ad  83C414             add sp,byte +0x14
0121b0  9A5E021812         call 0x1218:0x25e
0121b5  CB                 retf
0121b6  55                 push bp
0121b7  8BEC               mov bp,sp
0121b9  83EC0E             sub sp,byte +0xe
0121bc  16                 push ss
0121bd  8D46F2             lea ax,[bp-0xe]
0121c0  50                 push ax
0121c1  33D2               xor dx,dx
0121c3  B82C01             mov ax,0x12c
0121c6  52                 push dx
0121c7  50                 push ax
0121c8  9A45097E0A         call 0xa7e:0x945
0121cd  83C408             add sp,byte +0x8
0121d0  8BE5               mov sp,bp
0121d2  5D                 pop bp
0121d3  CB                 retf
0121d4  55                 push bp
0121d5  8BEC               mov bp,sp
0121d7  837E0601           cmp word [bp+0x6],byte +0x1
0121db  7507               jnz 0x121e4
0121dd  C746060200         mov word [bp+0x6],0x2
0121e2  EB05               jmp short 0x21e9
0121e4  C746060100         mov word [bp+0x6],0x1
0121e9  C606705900         mov byte [0x5970],0x0
0121ee  FF7606             push word [bp+0x6]
0121f1  B86400             mov ax,0x64
0121f4  50                 push ax
0121f5  9A14055216         call 0x1652:0x514
0121fa  8BE5               mov sp,bp
0121fc  B80100             mov ax,0x1
0121ff  50                 push ax
012200  B80200             mov ax,0x2
012203  50                 push ax
012204  9A43045216         call 0x1652:0x443
012209  8BE5               mov sp,bp
01220b  5D                 pop bp
01220c  CB                 retf
01220d  55                 push bp
01220e  8BEC               mov bp,sp
012210  83EC02             sub sp,byte +0x2
012213  9A06035F0B         call 0xb5f:0x306
012218  8846FF             mov [bp-0x1],al
01221b  B80100             mov ax,0x1
01221e  50                 push ax
01221f  9A2200FB10         call 0x10fb:0x22
012224  44                 inc sp
012225  44                 inc sp
012226  9AA800FB10         call 0x10fb:0xa8
01222b  807EFF00           cmp byte [bp-0x1],0x0
01222f  7405               jz 0x12236
012231  9A85065F0B         call 0xb5f:0x685
012236  8BE5               mov sp,bp
012238  5D                 pop bp
012239  CB                 retf
01223a  55                 push bp
01223b  8BEC               mov bp,sp
01223d  83EC1E             sub sp,byte +0x1e
012240  B80100             mov ax,0x1
012243  50                 push ax
012244  B80700             mov ax,0x7
012247  50                 push ax
012248  9AF902D215         call 0x15d2:0x2f9
01224d  83C404             add sp,byte +0x4
012250  8956F6             mov [bp-0xa],dx
012253  8946F4             mov [bp-0xc],ax
012256  C45EF4             les bx,[bp-0xc]
012259  43                 inc bx
01225a  43                 inc bx
01225b  8C46FA             mov [bp-0x6],es
01225e  895EF8             mov [bp-0x8],bx
012261  9A29007E0A         call 0xa7e:0x29
012266  FF36AC5A           push word [0x5aac]
01226a  9A0800FF1C         call 0x1cff:0x8
01226f  9A70021812         call 0x1218:0x270
012274  A0BE61             mov al,[0x61be]
012277  B400               mov ah,0x0
012279  8BD8               mov bx,ax
01227b  8A878204           mov al,[bx+0x482]
01227f  98                 cbw
012280  50                 push ax
012281  33C0               xor ax,ax
012283  50                 push ax
012284  9A0C00791D         call 0x1d79:0xc
012289  C746EA0300         mov word [bp-0x16],0x3
01228e  C746E80B00         mov word [bp-0x18],0xb
012293  C746EE3C01         mov word [bp-0x12],0x13c
012298  C746ECB900         mov word [bp-0x14],0xb9
01229d  837E0601           cmp word [bp+0x6],byte +0x1
0122a1  750C               jnz 0x122af
0122a3  C746F00500         mov word [bp-0x10],0x5
0122a8  C746E80B00         mov word [bp-0x18],0xb
0122ad  EB0A               jmp short 0x22b9
0122af  C746F00600         mov word [bp-0x10],0x6
0122b4  C746E81800         mov word [bp-0x18],0x18
0122b9  8B4606             mov ax,[bp+0x6]
0122bc  D1E0               shl ax,1
0122be  C45EF8             les bx,[bp-0x8]
0122c1  03D8               add bx,ax
0122c3  268B07             mov ax,[es:bx]
0122c6  C45EF4             les bx,[bp-0xc]
0122c9  03D8               add bx,ax
0122cb  8C46FE             mov [bp-0x2],es
0122ce  895EFC             mov [bp-0x4],bx
0122d1  C746E20000         mov word [bp-0x1e],0x0
0122d6  E9E100             jmp 0x123ba
0122d9  16                 push ss
0122da  8D46E8             lea ax,[bp-0x18]
0122dd  50                 push ax
0122de  9A0900CF10         call 0x10cf:0x9
0122e3  83C404             add sp,byte +0x4
0122e6  C746E40000         mov word [bp-0x1c],0x0
0122eb  EB35               jmp short 0x2322
0122ed  8B46E4             mov ax,[bp-0x1c]
0122f0  BA0A00             mov dx,0xa
0122f3  F7E2               mul dx
0122f5  050F00             add ax,0xf
0122f8  50                 push ax
0122f9  B80C00             mov ax,0xc
0122fc  50                 push ax
0122fd  9A85360000         call 0x0:0x3685
012302  83C404             add sp,byte +0x4
012305  8B46E4             mov ax,[bp-0x1c]
012308  BA2800             mov dx,0x28
01230b  F7E2               mul dx
01230d  8B4EFE             mov cx,[bp-0x2]
012310  8B5EFC             mov bx,[bp-0x4]
012313  03D8               add bx,ax
012315  51                 push cx
012316  53                 push bx
012317  9ADF008B13         call 0x138b:0xdf
01231c  83C404             add sp,byte +0x4
01231f  FF46E4             inc word [bp-0x1c]
012322  837EE411           cmp word [bp-0x1c],byte +0x11
012326  7CC5               jl 0x122ed
012328  837E0601           cmp word [bp+0x6],byte +0x1
01232c  7524               jnz 0x12352
01232e  837EE200           cmp word [bp-0x1e],byte +0x0
012332  750D               jnz 0x12341
012334  B80D00             mov ax,0xd
012337  50                 push ax
012338  9A0B00D210         call 0x10d2:0xb
01233d  44                 inc sp
01233e  44                 inc sp
01233f  EB11               jmp short 0x2352
012341  837EE201           cmp word [bp-0x1e],byte +0x1
012345  750B               jnz 0x12352
012347  B80E00             mov ax,0xe
01234a  50                 push ax
01234b  9A0B00D210         call 0x10d2:0xb
012350  44                 inc sp
012351  44                 inc sp
012352  C746E60000         mov word [bp-0x1a],0x0
012357  EB38               jmp short 0x2391
012359  8B46E6             mov ax,[bp-0x1a]
01235c  D1E0               shl ax,1
01235e  D1E0               shl ax,1
012360  C45EFC             les bx,[bp-0x4]
012363  03D8               add bx,ax
012365  2683BFAA02FF       cmp word [es:bx+0x2aa],byte -0x1
01236b  7E21               jng 0x1238e
01236d  8B46E6             mov ax,[bp-0x1a]
012370  D1E0               shl ax,1
012372  D1E0               shl ax,1
012374  C45EFC             les bx,[bp-0x4]
012377  03D8               add bx,ax
012379  26FFB7AA02         push word [es:bx+0x2aa]
01237e  26FFB7A802         push word [es:bx+0x2a8]
012383  FF76E6             push word [bp-0x1a]
012386  9A4202E911         call 0x11e9:0x242
01238b  83C406             add sp,byte +0x6
01238e  FF46E6             inc word [bp-0x1a]
012391  837EE606           cmp word [bp-0x1a],byte +0x6
012395  7CC2               jl 0x12359
012397  B8BF00             mov ax,0xbf
01239a  50                 push ax
01239b  B83200             mov ax,0x32
01239e  50                 push ax
01239f  9A940D1812         call 0x1218:0xd94
0123a4  83C404             add sp,byte +0x4
0123a7  8946F2             mov [bp-0xe],ax
0123aa  837EF200           cmp word [bp-0xe],byte +0x0
0123ae  7402               jz 0x123b2
0123b0  EB13               jmp short 0x23c5
0123b2  8146FCC002         add word [bp-0x4],0x2c0
0123b7  FF46E2             inc word [bp-0x1e]
0123ba  8B46E2             mov ax,[bp-0x1e]
0123bd  3B46F0             cmp ax,[bp-0x10]
0123c0  7D03               jnl 0x123c5
0123c2  E914FF             jmp 0x122d9
0123c5  B80100             mov ax,0x1
0123c8  50                 push ax
0123c9  B80700             mov ax,0x7
0123cc  50                 push ax
0123cd  9A6F06D215         call 0x15d2:0x66f
0123d2  83C404             add sp,byte +0x4
0123d5  8B46F2             mov ax,[bp-0xe]
0123d8  EB00               jmp short 0x23da
0123da  8BE5               mov sp,bp
0123dc  5D                 pop bp
0123dd  CB                 retf
0123de  9A99055216         call 0x1652:0x599
0123e3  9A0B00050D         call 0xd05:0xb
0123e8  9AE600D210         call 0x10d2:0xe6
0123ed  EBEF               jmp short 0x23de
0123ef  CB                 retf
0123f0  55                 push bp
0123f1  8BEC               mov bp,sp
0123f3  83EC02             sub sp,byte +0x2
0123f6  A0BE61             mov al,[0x61be]
0123f9  B400               mov ah,0x0
0123fb  8BD8               mov bx,ax
0123fd  8A877E04           mov al,[bx+0x47e]
012401  98                 cbw
012402  50                 push ax
012403  9AC1430000         call 0x0:0x43c1
012408  44                 inc sp
012409  44                 inc sp
01240a  C746FE0000         mov word [bp-0x2],0x0
01240f  EB23               jmp short 0x2434
012411  B8BC00             mov ax,0xbc
012414  2B46FE             sub ax,[bp-0x2]
012417  50                 push ax
012418  B83F01             mov ax,0x13f
01241b  2B46FE             sub ax,[bp-0x2]
01241e  50                 push ax
01241f  8B46FE             mov ax,[bp-0x2]
012422  050700             add ax,0x7
012425  50                 push ax
012426  FF76FE             push word [bp-0x2]
012429  9ABE007E0A         call 0xa7e:0xbe
01242e  83C408             add sp,byte +0x8
012431  FF46FE             inc word [bp-0x2]
012434  837EFE02           cmp word [bp-0x2],byte +0x2
012438  7ED7               jng 0x12411
01243a  8BE5               mov sp,bp
01243c  5D                 pop bp
01243d  CB                 retf
01243e  55                 push bp
01243f  8BEC               mov bp,sp
012441  83EC02             sub sp,byte +0x2
012444  B80F00             mov ax,0xf
012447  50                 push ax
012448  9A2302D210         call 0x10d2:0x223
01244d  44                 inc sp
01244e  44                 inc sp
01244f  C70630150000       mov word [0x1530],0x0
012455  9AB6025216         call 0x1652:0x2b6
01245a  C746FE0000         mov word [bp-0x2],0x0
01245f  EB0D               jmp short 0x246e
012461  FF76FE             push word [bp-0x2]
012464  9A5500E911         call 0x11e9:0x55
012469  44                 inc sp
01246a  44                 inc sp
01246b  FF46FE             inc word [bp-0x2]
01246e  837EFE06           cmp word [bp-0x2],byte +0x6
012472  7CED               jl 0x12461
012474  8BE5               mov sp,bp
012476  5D                 pop bp
012477  CB                 retf
012478  55                 push bp
012479  8BEC               mov bp,sp
01247b  81EC1C01           sub sp,0x11c
01247f  8D5EF4             lea bx,[bp-0xc]
012482  16                 push ss
012483  53                 push bx
012484  BB4C15             mov bx,0x154c
012487  1E                 push ds
012488  53                 push bx
012489  B90C00             mov cx,0xc
01248c  9A40260000         call 0x0:0x2640
012491  FF36AC5A           push word [0x5aac]
012495  9A0800FF1C         call 0x1cff:0x8
01249a  B82000             mov ax,0x20
01249d  50                 push ax
01249e  9AE300791D         call 0x1d79:0xe3
0124a3  FF364260           push word [0x6042]
0124a7  9AD700200A         call 0xa20:0xd7
0124ac  44                 inc sp
0124ad  44                 inc sp
0124ae  FF366658           push word [0x5866]
0124b2  FF366458           push word [0x5864]
0124b6  1E                 push ds
0124b7  B87059             mov ax,0x5970
0124ba  50                 push ax
0124bb  9A4504200A         call 0xa20:0x445
0124c0  83C408             add sp,byte +0x8
0124c3  A34A15             mov [0x154a],ax
0124c6  9A1205200A         call 0xa20:0x512
0124cb  8986E4FE           mov [bp-0x11c],ax
0124cf  803EBE6100         cmp byte [0x61be],0x0
0124d4  740D               jz 0x124e3
0124d6  B87317             mov ax,0x1773
0124d9  50                 push ax
0124da  9A000D1812         call 0x1218:0xd00
0124df  44                 inc sp
0124e0  44                 inc sp
0124e1  EB0B               jmp short 0x24ee
0124e3  B87217             mov ax,0x1772
0124e6  50                 push ax
0124e7  9A000D1812         call 0x1218:0xd00
0124ec  44                 inc sp
0124ed  44                 inc sp
0124ee  C746F61E00         mov word [bp-0xa],0x1e
0124f3  803EBE6100         cmp byte [0x61be],0x0
0124f8  7416               jz 0x12510
0124fa  C746F80000         mov word [bp-0x8],0x0
0124ff  A0BE61             mov al,[0x61be]
012502  B400               mov ah,0x0
012504  8BD8               mov bx,ax
012506  8A878204           mov al,[bx+0x482]
01250a  98                 cbw
01250b  8946FA             mov [bp-0x6],ax
01250e  EB14               jmp short 0x2524
012510  A0BE61             mov al,[0x61be]
012513  B400               mov ah,0x0
012515  8BD8               mov bx,ax
012517  8A878204           mov al,[bx+0x482]
01251b  98                 cbw
01251c  8946F8             mov [bp-0x8],ax
01251f  C746FA0000         mov word [bp-0x6],0x0
012524  1E                 push ds
012525  B8CE16             mov ax,0x16ce
012528  50                 push ax
012529  16                 push ss
01252a  8D86ECFE           lea ax,[bp-0x114]
01252e  50                 push ax
01252f  9A0900FE24         call 0x24fe:0x9
012534  83C408             add sp,byte +0x8
012537  A14260             mov ax,[0x6042]
01253a  3D0500             cmp ax,0x5
01253d  7603               jna 0x12542
01253f  E99300             jmp 0x125d5
012542  8BD8               mov bx,ax
012544  D1E3               shl bx,1
012546  2EFFA7CB03         jmp [cs:bx+0x3cb]
01254b  D7                 xlatb
01254c  03EC               add bp,sp
01254e  0301               add ax,[bx+di]
012550  0416               add al,0x16
012552  042B               add al,0x2b
012554  0440               add al,0x40
012556  041E               add al,0x1e
012558  B8EF16             mov ax,0x16ef
01255b  50                 push ax
01255c  16                 push ss
01255d  8D86ECFE           lea ax,[bp-0x114]
012561  50                 push ax
012562  9A0A00F524         call 0x24f5:0xa
012567  83C408             add sp,byte +0x8
01256a  EB6B               jmp short 0x25d7
01256c  1E                 push ds
01256d  B8F916             mov ax,0x16f9
012570  50                 push ax
012571  16                 push ss
012572  8D86ECFE           lea ax,[bp-0x114]
012576  50                 push ax
012577  9A0A00F524         call 0x24f5:0xa
01257c  83C408             add sp,byte +0x8
01257f  EB56               jmp short 0x25d7
012581  1E                 push ds
012582  B80117             mov ax,0x1701
012585  50                 push ax
012586  16                 push ss
012587  8D86ECFE           lea ax,[bp-0x114]
01258b  50                 push ax
01258c  9A0A00F524         call 0x24f5:0xa
012591  83C408             add sp,byte +0x8
012594  EB41               jmp short 0x25d7
012596  1E                 push ds
012597  B80817             mov ax,0x1708
01259a  50                 push ax
01259b  16                 push ss
01259c  8D86ECFE           lea ax,[bp-0x114]
0125a0  50                 push ax
0125a1  9A0A00F524         call 0x24f5:0xa
0125a6  83C408             add sp,byte +0x8
0125a9  EB2C               jmp short 0x25d7
0125ab  1E                 push ds
0125ac  B81117             mov ax,0x1711
0125af  50                 push ax
0125b0  16                 push ss
0125b1  8D86ECFE           lea ax,[bp-0x114]
0125b5  50                 push ax
0125b6  9A0A00F524         call 0x24f5:0xa
0125bb  83C408             add sp,byte +0x8
0125be  EB17               jmp short 0x25d7
0125c0  1E                 push ds
0125c1  B81C17             mov ax,0x171c
0125c4  50                 push ax
0125c5  16                 push ss
0125c6  8D86ECFE           lea ax,[bp-0x114]
0125ca  50                 push ax
0125cb  9A0A00F524         call 0x24f5:0xa
0125d0  83C408             add sp,byte +0x8
0125d3  EB02               jmp short 0x25d7
0125d5  EB00               jmp short 0x25d7
0125d7  16                 push ss
0125d8  8D86ECFE           lea ax,[bp-0x114]
0125dc  50                 push ax
0125dd  16                 push ss
0125de  8D46F4             lea ax,[bp-0xc]
0125e1  50                 push ax
0125e2  9A15047E0A         call 0xa7e:0x415
0125e7  83C408             add sp,byte +0x8
0125ea  83BEE4FE00         cmp word [bp-0x11c],byte +0x0
0125ef  751A               jnz 0x1260b
0125f1  C746F66100         mov word [bp-0xa],0x61
0125f6  1E                 push ds
0125f7  B82617             mov ax,0x1726
0125fa  50                 push ax
0125fb  16                 push ss
0125fc  8D46F4             lea ax,[bp-0xc]
0125ff  50                 push ax
012600  9A15047E0A         call 0xa7e:0x415
012605  83C408             add sp,byte +0x8
012608  E9CF01             jmp 0x127da
01260b  FF36B05A           push word [0x5ab0]
01260f  9A0800FF1C         call 0x1cff:0x8
012614  9A50077E0A         call 0xa7e:0x750
012619  8946EC             mov [bp-0x14],ax
01261c  9AE0360000         call 0x0:0x36e0
012621  05C7FF             add ax,0xffc7
012624  8946EE             mov [bp-0x12],ax
012627  C786E6FE0000       mov word [bp-0x11a],0x0
01262d  E99D01             jmp 0x127cd
012630  8B86E6FE           mov ax,[bp-0x11a]
012634  3B064A15           cmp ax,[0x154a]
012638  754A               jnz 0x12684
01263a  803EBE6100         cmp byte [0x61be],0x0
01263f  7417               jz 0x12658
012641  A0BE61             mov al,[0x61be]
012644  B400               mov ah,0x0
012646  8BD8               mov bx,ax
012648  8A878204           mov al,[bx+0x482]
01264c  98                 cbw
01264d  50                 push ax
01264e  33C0               xor ax,ax
012650  50                 push ax
012651  9A0C00791D         call 0x1d79:0xc
012656  EB16               jmp short 0x266e
012658  A0BE61             mov al,[0x61be]
01265b  B400               mov ah,0x0
01265d  8BD8               mov bx,ax
01265f  8A878204           mov al,[bx+0x482]
012663  98                 cbw
012664  50                 push ax
012665  B80200             mov ax,0x2
012668  50                 push ax
012669  9A0C00791D         call 0x1d79:0xc
01266e  33C0               xor ax,ax
012670  50                 push ax
012671  9AE300791D         call 0x1d79:0xe3
012676  C70666580000       mov word [0x5866],0x0
01267c  C70664580000       mov word [0x5864],0x0
012682  EB3C               jmp short 0x26c0
012684  803EBE6100         cmp byte [0x61be],0x0
012689  7417               jz 0x126a2
01268b  33C0               xor ax,ax
01268d  50                 push ax
01268e  A0BE61             mov al,[0x61be]
012691  B400               mov ah,0x0
012693  8BD8               mov bx,ax
012695  8A878204           mov al,[bx+0x482]
012699  98                 cbw
01269a  50                 push ax
01269b  9A0C00791D         call 0x1d79:0xc
0126a0  EB15               jmp short 0x26b7
0126a2  A0BE61             mov al,[0x61be]
0126a5  B400               mov ah,0x0
0126a7  8BD8               mov bx,ax
0126a9  8A878204           mov al,[bx+0x482]
0126ad  98                 cbw
0126ae  50                 push ax
0126af  33C0               xor ax,ax
0126b1  50                 push ax
0126b2  9A0C00791D         call 0x1d79:0xc
0126b7  B82000             mov ax,0x20
0126ba  50                 push ax
0126bb  9AE300791D         call 0x1d79:0xe3
0126c0  16                 push ss
0126c1  8D46F0             lea ax,[bp-0x10]
0126c4  50                 push ax
0126c5  8B86E6FE           mov ax,[bp-0x11a]
0126c9  40                 inc ax
0126ca  50                 push ax
0126cb  9A82067E0A         call 0xa7e:0x682
0126d0  83C406             add sp,byte +0x6
0126d3  8B86E6FE           mov ax,[bp-0x11a]
0126d7  F766EC             mul word [bp-0x14]
0126da  056100             add ax,0x61
0126dd  50                 push ax
0126de  16                 push ss
0126df  8D46F0             lea ax,[bp-0x10]
0126e2  50                 push ax
0126e3  9A240C7E0A         call 0xa7e:0xc24
0126e8  83C404             add sp,byte +0x4
0126eb  BA3900             mov dx,0x39
0126ee  2BD0               sub dx,ax
0126f0  52                 push dx
0126f1  9A85360000         call 0x0:0x3685
0126f6  83C404             add sp,byte +0x4
0126f9  16                 push ss
0126fa  8D46F0             lea ax,[bp-0x10]
0126fd  50                 push ax
0126fe  9ADF008B13         call 0x138b:0xdf
012703  83C404             add sp,byte +0x4
012706  1E                 push ds
012707  B85217             mov ax,0x1752
01270a  50                 push ax
01270b  9ADF008B13         call 0x138b:0xdf
012710  83C404             add sp,byte +0x4
012713  16                 push ss
012714  8D86ECFE           lea ax,[bp-0x114]
012718  50                 push ax
012719  16                 push ss
01271a  8D86E8FE           lea ax,[bp-0x118]
01271e  50                 push ax
01271f  FFB6E6FE           push word [bp-0x11a]
012723  9AAF04200A         call 0xa20:0x4af
012728  83C40A             add sp,byte +0xa
01272b  16                 push ss
01272c  8D86ECFE           lea ax,[bp-0x114]
012730  50                 push ax
012731  9ADF008B13         call 0x138b:0xdf
012736  83C404             add sp,byte +0x4
012739  83BEEAFE0F         cmp word [bp-0x116],byte +0xf
01273e  7C1F               jl 0x1275f
012740  7508               jnz 0x1274a
012742  81BEE8FE4042       cmp word [bp-0x118],0x4240
012748  7215               jc 0x1275f
01274a  1E                 push ds
01274b  B85517             mov ax,0x1755
01274e  50                 push ax
01274f  16                 push ss
012750  8D86ECFE           lea ax,[bp-0x114]
012754  50                 push ax
012755  9A0900FE24         call 0x24fe:0x9
01275a  83C408             add sp,byte +0x8
01275d  EB16               jmp short 0x2775
01275f  16                 push ss
012760  8D86ECFE           lea ax,[bp-0x114]
012764  50                 push ax
012765  FFB6EAFE           push word [bp-0x116]
012769  FFB6E8FE           push word [bp-0x118]
01276d  9AA2067E0A         call 0xa7e:0x6a2
012772  83C408             add sp,byte +0x8
012775  8B86E6FE           mov ax,[bp-0x11a]
012779  F766EC             mul word [bp-0x14]
01277c  056100             add ax,0x61
01277f  50                 push ax
012780  16                 push ss
012781  8D86ECFE           lea ax,[bp-0x114]
012785  50                 push ax
012786  9A240C7E0A         call 0xa7e:0xc24
01278b  83C404             add sp,byte +0x4
01278e  8B56EE             mov dx,[bp-0x12]
012791  2BD0               sub dx,ax
012793  52                 push dx
012794  9A85360000         call 0x0:0x3685
012799  83C404             add sp,byte +0x4
01279c  16                 push ss
01279d  8D86ECFE           lea ax,[bp-0x114]
0127a1  50                 push ax
0127a2  9ADF008B13         call 0x138b:0xdf
0127a7  83C404             add sp,byte +0x4
0127aa  8B86E6FE           mov ax,[bp-0x11a]
0127ae  3B064A15           cmp ax,[0x154a]
0127b2  7515               jnz 0x127c9
0127b4  A0BE61             mov al,[0x61be]
0127b7  B400               mov ah,0x0
0127b9  8BD8               mov bx,ax
0127bb  8A878204           mov al,[bx+0x482]
0127bf  98                 cbw
0127c0  50                 push ax
0127c1  33C0               xor ax,ax
0127c3  50                 push ax
0127c4  9A0C00791D         call 0x1d79:0xc
0127c9  FF86E6FE           inc word [bp-0x11a]
0127cd  8B86E6FE           mov ax,[bp-0x11a]
0127d1  3B86E4FE           cmp ax,[bp-0x11c]
0127d5  7D03               jnl 0x127da
0127d7  E956FE             jmp 0x12630
0127da  FF36AC5A           push word [0x5aac]
0127de  9A0800FF1C         call 0x1cff:0x8
0127e3  9AEF360000         call 0x0:0x36ef
0127e8  50                 push ax
0127e9  9A50077E0A         call 0xa7e:0x750
0127ee  5A                 pop dx
0127ef  2BD0               sub dx,ax
0127f1  8956F6             mov [bp-0xa],dx
0127f4  837E0607           cmp word [bp+0x6],byte +0x7
0127f8  7521               jnz 0x1281b
0127fa  1E                 push ds
0127fb  B85D17             mov ax,0x175d
0127fe  50                 push ax
0127ff  16                 push ss
012800  8D46F4             lea ax,[bp-0xc]
012803  50                 push ax
012804  9A15047E0A         call 0xa7e:0x415
012809  83C408             add sp,byte +0x8
01280c  1E                 push ds
01280d  B86408             mov ax,0x864
012810  50                 push ax
012811  9AA90B7E0A         call 0xa7e:0xba9
012816  83C404             add sp,byte +0x4
012819  EB12               jmp short 0x282d
01281b  1E                 push ds
01281c  B87B17             mov ax,0x177b
01281f  50                 push ax
012820  16                 push ss
012821  8D46F4             lea ax,[bp-0xc]
012824  50                 push ax
012825  9A15047E0A         call 0xa7e:0x415
01282a  83C408             add sp,byte +0x8
01282d  8BE5               mov sp,bp
01282f  5D                 pop bp
012830  CB                 retf
012831  55                 push bp
012832  8BEC               mov bp,sp
012834  A0BE61             mov al,[0x61be]
012837  B400               mov ah,0x0
012839  8BD8               mov bx,ax
01283b  8A878204           mov al,[bx+0x482]
01283f  98                 cbw
012840  A38615             mov [0x1586],ax
012843  9A0D075216         call 0x1652:0x70d
012848  8BE5               mov sp,bp
01284a  8B4606             mov ax,[bp+0x6]
01284d  A37015             mov [0x1570],ax
012850  BB6C15             mov bx,0x156c
012853  8CDA               mov dx,ds
012855  8BC3               mov ax,bx
012857  B91400             mov cx,0x14
01285a  9A5C260000         call 0x0:0x265c
01285f  9AAF015216         call 0x1652:0x1af
012864  8BE5               mov sp,bp
012866  FF7606             push word [bp+0x6]
012869  9AD4045216         call 0x1652:0x4d4
01286e  8BE5               mov sp,bp
012870  FF7606             push word [bp+0x6]
012873  9ADF045216         call 0x1652:0x4df
012878  8BE5               mov sp,bp
01287a  8B4606             mov ax,[bp+0x6]
01287d  48                 dec ax
01287e  3D0600             cmp ax,0x6
012881  7603               jna 0x12886
012883  E9DB01             jmp 0x12a61
012886  8BD8               mov bx,ax
012888  D1E3               shl bx,1
01288a  2EFFA70F07         jmp [cs:bx+0x70f]
01288f  1D07FB             sbb ax,0xfb07
012892  07                 pop es
012893  A7                 cmpsw
012894  07                 pop es
012895  BB08C9             mov bx,0xc908
012898  08D2               or dl,dl
01289a  0811               or [bx+di],dl
01289c  089A9F09           or [bp+si+0x99f],bl
0128a0  1812               sbb [bp+si],dl
0128a2  8BE5               mov sp,bp
0128a4  0E                 push cs
0128a5  E865F9             call 0x1220d
0128a8  8BE5               mov sp,bp
0128aa  B80C00             mov ax,0xc
0128ad  50                 push ax
0128ae  9A0B00D210         call 0x10d2:0xb
0128b3  8BE5               mov sp,bp
0128b5  803EBE6100         cmp byte [0x61be],0x0
0128ba  740D               jz 0x128c9
0128bc  B87517             mov ax,0x1775
0128bf  50                 push ax
0128c0  9A000D1812         call 0x1218:0xd00
0128c5  8BE5               mov sp,bp
0128c7  EB0B               jmp short 0x28d4
0128c9  B87417             mov ax,0x1774
0128cc  50                 push ax
0128cd  9A000D1812         call 0x1218:0xd00
0128d2  8BE5               mov sp,bp
0128d4  1E                 push ds
0128d5  B89817             mov ax,0x1798
0128d8  50                 push ax
0128d9  1E                 push ds
0128da  B88015             mov ax,0x1580
0128dd  50                 push ax
0128de  9A15047E0A         call 0xa7e:0x415
0128e3  8BE5               mov sp,bp
0128e5  C7065C150100       mov word [0x155c],0x1
0128eb  C70666150000       mov word [0x1566],0x0
0128f1  C7066415C201       mov word [0x1564],0x1c2
0128f7  33D2               xor dx,dx
0128f9  B8C201             mov ax,0x1c2
0128fc  89166215           mov [0x1562],dx
012900  A36015             mov [0x1560],ax
012903  BB5815             mov bx,0x1558
012906  8CDA               mov dx,ds
012908  8BC3               mov ax,bx
01290a  B91400             mov cx,0x14
01290d  9A5C260000         call 0x0:0x265c
012912  9AAF015216         call 0x1652:0x1af
012917  8BE5               mov sp,bp
012919  B80D00             mov ax,0xd
01291c  50                 push ax
01291d  9A0B00D210         call 0x10d2:0xb
012922  8BE5               mov sp,bp
012924  E93A01             jmp 0x12a61
012927  0E                 push cs
012928  E813FB             call 0x1243e
01292b  8BE5               mov sp,bp
01292d  9A9F091812         call 0x1218:0x99f
012932  8BE5               mov sp,bp
012934  0E                 push cs
012935  E8D5F8             call 0x1220d
012938  8BE5               mov sp,bp
01293a  FF364260           push word [0x6042]
01293e  0E                 push cs
01293f  E836FB             call 0x12478
012942  8BE5               mov sp,bp
012944  C7065C150300       mov word [0x155c],0x3
01294a  C70666150000       mov word [0x1566],0x0
012950  C7066415C201       mov word [0x1564],0x1c2
012956  33D2               xor dx,dx
012958  B8C201             mov ax,0x1c2
01295b  89166215           mov [0x1562],dx
01295f  A36015             mov [0x1560],ax
012962  BB5815             mov bx,0x1558
012965  8CDA               mov dx,ds
012967  8BC3               mov ax,bx
012969  B91400             mov cx,0x14
01296c  9A5C260000         call 0x0:0x265c
012971  9AAF015216         call 0x1652:0x1af
012976  8BE5               mov sp,bp
012978  E9E600             jmp 0x12a61
01297b  9A0A02C90B         call 0xbc9:0x20a
012980  8BE5               mov sp,bp
012982  C6066C5901         mov byte [0x596c],0x1
012987  9A3D0BE707         call 0x7e7:0xb3d
01298c  8BE5               mov sp,bp
01298e  E9D000             jmp 0x12a61
012991  9AB313430D         call 0xd43:0x13b3
012996  8BE5               mov sp,bp
012998  0BC0               or ax,ax
01299a  753A               jnz 0x129d6
01299c  803E881300         cmp byte [0x1388],0x0
0129a1  7422               jz 0x129c5
0129a3  803EBA6100         cmp byte [0x61ba],0x0
0129a8  741B               jz 0x129c5
0129aa  9A86080000         call 0x0:0x886
0129af  8BE5               mov sp,bp
0129b1  0BC0               or ax,ax
0129b3  7410               jz 0x129c5
0129b5  C6068C0501         mov byte [0x58c],0x1
0129ba  B89000             mov ax,0x90
0129bd  50                 push ax
0129be  9A0B00D210         call 0x10d2:0xb
0129c3  8BE5               mov sp,bp
0129c5  B80200             mov ax,0x2
0129c8  50                 push ax
0129c9  B86400             mov ax,0x64
0129cc  50                 push ax
0129cd  9A14055216         call 0x1652:0x514
0129d2  8BE5               mov sp,bp
0129d4  EB54               jmp short 0x2a2a
0129d6  9AEA081812         call 0x1218:0x8ea
0129db  8BE5               mov sp,bp
0129dd  0BC0               or ax,ax
0129df  7511               jnz 0x129f2
0129e1  B80700             mov ax,0x7
0129e4  50                 push ax
0129e5  B86400             mov ax,0x64
0129e8  50                 push ax
0129e9  9A14055216         call 0x1652:0x514
0129ee  8BE5               mov sp,bp
0129f0  EB38               jmp short 0x2a2a
0129f2  33C0               xor ax,ax
0129f4  50                 push ax
0129f5  FF363215           push word [0x1532]
0129f9  9AED091812         call 0x1218:0x9ed
0129fe  8BE5               mov sp,bp
012a00  0AC0               or al,al
012a02  7511               jnz 0x12a15
012a04  B80700             mov ax,0x7
012a07  50                 push ax
012a08  B86400             mov ax,0x64
012a0b  50                 push ax
012a0c  9A14055216         call 0x1652:0x514
012a11  8BE5               mov sp,bp
012a13  EB15               jmp short 0x2a2a
012a15  A14260             mov ax,[0x6042]
012a18  A33215             mov [0x1532],ax
012a1b  B80400             mov ax,0x4
012a1e  50                 push ax
012a1f  B86400             mov ax,0x64
012a22  50                 push ax
012a23  9A14055216         call 0x1652:0x514
012a28  8BE5               mov sp,bp
012a2a  B80100             mov ax,0x1
012a2d  50                 push ax
012a2e  B80200             mov ax,0x2
012a31  50                 push ax
012a32  9A43045216         call 0x1652:0x443
012a37  8BE5               mov sp,bp
012a39  EB26               jmp short 0x2a61
012a3b  C6066C5900         mov byte [0x596c],0x0
012a40  9A3D0BE707         call 0x7e7:0xb3d
012a45  8BE5               mov sp,bp
012a47  EB18               jmp short 0x2a61
012a49  9A1919E707         call 0x7e7:0x1919
012a4e  8BE5               mov sp,bp
012a50  EB0F               jmp short 0x2a61
012a52  0E                 push cs
012a53  E8E8F9             call 0x1243e
012a56  8BE5               mov sp,bp
012a58  9A0100100F         call 0xf10:0x1
012a5d  8BE5               mov sp,bp
012a5f  EB00               jmp short 0x2a61
012a61  9ADB025216         call 0x1652:0x2db
012a66  8BE5               mov sp,bp
012a68  5D                 pop bp
012a69  CB                 retf
012a6a  55                 push bp
012a6b  8BEC               mov bp,sp
012a6d  83EC0E             sub sp,byte +0xe
012a70  16                 push ss
012a71  8D46F2             lea ax,[bp-0xe]
012a74  50                 push ax
012a75  1E                 push ds
012a76  B88C15             mov ax,0x158c
012a79  50                 push ax
012a7a  B90C00             mov cx,0xc
012a7d  9A40260000         call 0x0:0x2640
012a82  C746FE0000         mov word [bp-0x2],0x0
012a87  9A29007E0A         call 0xa7e:0x29
012a8c  0E                 push cs
012a8d  E860F9             call 0x123f0
012a90  B85500             mov ax,0x55
012a93  50                 push ax
012a94  B83C00             mov ax,0x3c
012a97  50                 push ax
012a98  9A85360000         call 0x0:0x3685
012a9d  83C404             add sp,byte +0x4
012aa0  A0BE61             mov al,[0x61be]
012aa3  B400               mov ah,0x0
012aa5  8BD8               mov bx,ax
012aa7  8A878204           mov al,[bx+0x482]
012aab  98                 cbw
012aac  50                 push ax
012aad  33C0               xor ax,ax
012aaf  50                 push ax
012ab0  9A0C00791D         call 0x1d79:0xc
012ab5  FF36AC5A           push word [0x5aac]
012ab9  9A0800FF1C         call 0x1cff:0x8
012abe  33C0               xor ax,ax
012ac0  50                 push ax
012ac1  9AE300791D         call 0x1d79:0xe3
012ac6  1E                 push ds
012ac7  B8B517             mov ax,0x17b5
012aca  50                 push ax
012acb  9ADF008B13         call 0x138b:0xdf
012ad0  83C404             add sp,byte +0x4
012ad3  B80200             mov ax,0x2
012ad6  50                 push ax
012ad7  16                 push ss
012ad8  8D46F2             lea ax,[bp-0xe]
012adb  50                 push ax
012adc  9AEF0D1812         call 0x1218:0xdef
012ae1  83C406             add sp,byte +0x6
012ae4  B400               mov ah,0x0
012ae6  3D1B00             cmp ax,0x1b
012ae9  740C               jz 0x12af7
012aeb  3D5900             cmp ax,0x59
012aee  740B               jz 0x12afb
012af0  3DFF00             cmp ax,0xff
012af3  7402               jz 0x12af7
012af5  EB13               jmp short 0x2b0a
012af7  33C0               xor ax,ax
012af9  EB20               jmp short 0x2b1b
012afb  B80100             mov ax,0x1
012afe  50                 push ax
012aff  0E                 push cs
012b00  E837F7             call 0x1223a
012b03  44                 inc sp
012b04  44                 inc sp
012b05  8946FE             mov [bp-0x2],ax
012b08  EB00               jmp short 0x2b0a
012b0a  837EFE00           cmp word [bp-0x2],byte +0x0
012b0e  7406               jz 0x12b16
012b10  33C0               xor ax,ax
012b12  EB07               jmp short 0x2b1b
012b14  EB05               jmp short 0x2b1b
012b16  B80100             mov ax,0x1
012b19  EB00               jmp short 0x2b1b
012b1b  8BE5               mov sp,bp
012b1d  5D                 pop bp
012b1e  CB                 retf
012b1f  55                 push bp
012b20  8BEC               mov bp,sp
012b22  83EC02             sub sp,byte +0x2
012b25  9A06035F0B         call 0xb5f:0x306
012b2a  8846FF             mov [bp-0x1],al
012b2d  9A0F00FB10         call 0x10fb:0xf
012b32  B80200             mov ax,0x2
012b35  50                 push ax
012b36  9A2200FB10         call 0x10fb:0x22
012b3b  44                 inc sp
012b3c  44                 inc sp
012b3d  807EFF00           cmp byte [bp-0x1],0x0
012b41  7405               jz 0x12b48
012b43  9A85065F0B         call 0xb5f:0x685
012b48  8BE5               mov sp,bp
012b4a  5D                 pop bp
012b4b  CB                 retf
012b4c  B80700             mov ax,0x7
012b4f  50                 push ax
012b50  B86400             mov ax,0x64
012b53  50                 push ax
012b54  9A14055216         call 0x1652:0x514
012b59  83C404             add sp,byte +0x4
012b5c  B80100             mov ax,0x1
012b5f  50                 push ax
012b60  B80200             mov ax,0x2
012b63  50                 push ax
012b64  9A43045216         call 0x1652:0x443
012b69  83C404             add sp,byte +0x4
012b6c  CB                 retf
012b6d  55                 push bp
012b6e  8BEC               mov bp,sp
012b70  81ECD200           sub sp,0xd2
012b74  C78636FF0100       mov word [bp-0xca],0x1
012b7a  16                 push ss
012b7b  8D8638FF           lea ax,[bp-0xc8]
012b7f  50                 push ax
012b80  1E                 push ds
012b81  B89815             mov ax,0x1598
012b84  50                 push ax
012b85  B90100             mov cx,0x1
012b88  9A40260000         call 0x0:0x2640
012b8d  C7865AFF8000       mov word [bp-0xa6],0x80
012b93  16                 push ss
012b94  8D865CFF           lea ax,[bp-0xa4]
012b98  50                 push ax
012b99  1E                 push ds
012b9a  B89A15             mov ax,0x159a
012b9d  50                 push ax
012b9e  B90800             mov cx,0x8
012ba1  9A40260000         call 0x0:0x2640
012ba6  16                 push ss
012ba7  8D8664FF           lea ax,[bp-0x9c]
012bab  50                 push ax
012bac  1E                 push ds
012bad  B8A215             mov ax,0x15a2
012bb0  50                 push ax
012bb1  B99000             mov cx,0x90
012bb4  9A40260000         call 0x0:0x2640
012bb9  8D5EF4             lea bx,[bp-0xc]
012bbc  16                 push ss
012bbd  53                 push bx
012bbe  BB3216             mov bx,0x1632
012bc1  1E                 push ds
012bc2  53                 push bx
012bc3  B90C00             mov cx,0xc
012bc6  9A40260000         call 0x0:0x2640
012bcb  9A0A02C90B         call 0xbc9:0x20a
012bd0  8C9E3CFF           mov [bp-0xc4],ds
012bd4  C7863AFFCF17       mov word [bp-0xc6],0x17cf
012bda  C7862EFF0000       mov word [bp-0xd2],0x0
012be0  C78630FF0000       mov word [bp-0xd0],0x0
012be6  E9EF00             jmp 0x12cd8
012be9  8B9E2EFF           mov bx,[bp-0xd2]
012bed  80BF5A5A00         cmp byte [bx+0x5a5a],0x0
012bf2  7503               jnz 0x12bf7
012bf4  E9DD00             jmp 0x12cd4
012bf7  FF8630FF           inc word [bp-0xd0]
012bfb  8B862EFF           mov ax,[bp-0xd2]
012bff  3D0500             cmp ax,0x5
012c02  7603               jna 0x12c07
012c04  E9CB00             jmp 0x12cd2
012c07  8BD8               mov bx,ax
012c09  D1E3               shl bx,1
012c0b  2EFFA7900A         jmp [cs:bx+0xa90]
012c10  9C                 pushf
012c11  0ABB0ADA           or bh,[bp+di-0x25f6]
012c15  0AF8               or bh,al
012c17  0A160B34           or dl,[0x340b]
012c1b  0B8B16D2           or cx,[bp+di-0x2dea]
012c1f  04A1               add al,0xa1
012c21  D004               rol byte [si],1
012c23  8B9E30FF           mov bx,[bp-0xd0]
012c27  D1E3               shl bx,1
012c29  D1E3               shl bx,1
012c2b  8D8E3AFF           lea cx,[bp-0xc6]
012c2f  03D9               add bx,cx
012c31  36895702           mov [ss:bx+0x2],dx
012c35  368907             mov [ss:bx],ax
012c38  E99900             jmp 0x12cd4
012c3b  8B16D604           mov dx,[0x4d6]
012c3f  A1D404             mov ax,[0x4d4]
012c42  8B9E30FF           mov bx,[bp-0xd0]
012c46  D1E3               shl bx,1
012c48  D1E3               shl bx,1
012c4a  8D8E3AFF           lea cx,[bp-0xc6]
012c4e  03D9               add bx,cx
012c50  36895702           mov [ss:bx+0x2],dx
012c54  368907             mov [ss:bx],ax
012c57  E97A00             jmp 0x12cd4
012c5a  8B16DA04           mov dx,[0x4da]
012c5e  A1D804             mov ax,[0x4d8]
012c61  8B9E30FF           mov bx,[bp-0xd0]
012c65  D1E3               shl bx,1
012c67  D1E3               shl bx,1
012c69  8D8E3AFF           lea cx,[bp-0xc6]
012c6d  03D9               add bx,cx
012c6f  36895702           mov [ss:bx+0x2],dx
012c73  368907             mov [ss:bx],ax
012c76  EB5C               jmp short 0x2cd4
012c78  8B16DE04           mov dx,[0x4de]
012c7c  A1DC04             mov ax,[0x4dc]
012c7f  8B9E30FF           mov bx,[bp-0xd0]
012c83  D1E3               shl bx,1
012c85  D1E3               shl bx,1
012c87  8D8E3AFF           lea cx,[bp-0xc6]
012c8b  03D9               add bx,cx
012c8d  36895702           mov [ss:bx+0x2],dx
012c91  368907             mov [ss:bx],ax
012c94  EB3E               jmp short 0x2cd4
012c96  8B16E204           mov dx,[0x4e2]
012c9a  A1E004             mov ax,[0x4e0]
012c9d  8B9E30FF           mov bx,[bp-0xd0]
012ca1  D1E3               shl bx,1
012ca3  D1E3               shl bx,1
012ca5  8D8E3AFF           lea cx,[bp-0xc6]
012ca9  03D9               add bx,cx
012cab  36895702           mov [ss:bx+0x2],dx
012caf  368907             mov [ss:bx],ax
012cb2  EB20               jmp short 0x2cd4
012cb4  8B16E604           mov dx,[0x4e6]
012cb8  A1E404             mov ax,[0x4e4]
012cbb  8B9E30FF           mov bx,[bp-0xd0]
012cbf  D1E3               shl bx,1
012cc1  D1E3               shl bx,1
012cc3  8D8E3AFF           lea cx,[bp-0xc6]
012cc7  03D9               add bx,cx
012cc9  36895702           mov [ss:bx+0x2],dx
012ccd  368907             mov [ss:bx],ax
012cd0  EB02               jmp short 0x2cd4
012cd2  EB00               jmp short 0x2cd4
012cd4  FF862EFF           inc word [bp-0xd2]
012cd8  83BE2EFF05         cmp word [bp-0xd2],byte +0x5
012cdd  7F03               jg 0x12ce2
012cdf  E907FF             jmp 0x12be9
012ce2  8B9E30FF           mov bx,[bp-0xd0]
012ce6  43                 inc bx
012ce7  D1E3               shl bx,1
012ce9  D1E3               shl bx,1
012ceb  8D863AFF           lea ax,[bp-0xc6]
012cef  03D8               add bx,ax
012cf1  368C5F02           mov [ss:bx+0x2],ds
012cf5  36C707D017         mov word [ss:bx],0x17d0
012cfa  83BE30FF01         cmp word [bp-0xd0],byte +0x1
012cff  752A               jnz 0x12d2b
012d01  C7862EFF0000       mov word [bp-0xd2],0x0
012d07  EB1B               jmp short 0x2d24
012d09  8B9E2EFF           mov bx,[bp-0xd2]
012d0d  80BF5A5A00         cmp byte [bx+0x5a5a],0x0
012d12  740C               jz 0x12d20
012d14  8B862EFF           mov ax,[bp-0xd2]
012d18  A34260             mov [0x6042],ax
012d1b  B001               mov al,0x1
012d1d  E95C01             jmp 0x12e7c
012d20  FF862EFF           inc word [bp-0xd2]
012d24  83BE2EFF05         cmp word [bp-0xd2],byte +0x5
012d29  7EDE               jng 0x12d09
012d2b  8B8630FF           mov ax,[bp-0xd0]
012d2f  3D0200             cmp ax,0x2
012d32  740C               jz 0x12d40
012d34  3D0300             cmp ax,0x3
012d37  740E               jz 0x12d47
012d39  3D0400             cmp ax,0x4
012d3c  7409               jz 0x12d47
012d3e  EB0C               jmp short 0x2d4c
012d40  83865CFF14         add word [bp-0xa4],byte +0x14
012d45  EB07               jmp short 0x2d4e
012d47  83865CFF0A         add word [bp-0xa4],byte +0xa
012d4c  EB00               jmp short 0x2d4e
012d4e  9A29007E0A         call 0xa7e:0x29
012d53  0E                 push cs
012d54  E899F6             call 0x123f0
012d57  FF36AC5A           push word [0x5aac]
012d5b  9A0800FF1C         call 0x1cff:0x8
012d60  A0BE61             mov al,[0x61be]
012d63  B400               mov ah,0x0
012d65  8BD8               mov bx,ax
012d67  8A878204           mov al,[bx+0x482]
012d6b  98                 cbw
012d6c  50                 push ax
012d6d  33C0               xor ax,ax
012d6f  50                 push ax
012d70  9A0C00791D         call 0x1d79:0xc
012d75  B82000             mov ax,0x20
012d78  50                 push ax
012d79  9AE300791D         call 0x1d79:0xe3
012d7e  B8AA00             mov ax,0xaa
012d81  50                 push ax
012d82  B80A00             mov ax,0xa
012d85  50                 push ax
012d86  9A85360000         call 0x0:0x3685
012d8b  83C404             add sp,byte +0x4
012d8e  1E                 push ds
012d8f  B83E16             mov ax,0x163e
012d92  50                 push ax
012d93  9ADF008B13         call 0x138b:0xdf
012d98  83C404             add sp,byte +0x4
012d9b  A0BE61             mov al,[0x61be]
012d9e  B400               mov ah,0x0
012da0  8BD8               mov bx,ax
012da2  8A878204           mov al,[bx+0x482]
012da6  98                 cbw
012da7  8946F8             mov [bp-0x8],ax
012daa  A0BE61             mov al,[0x61be]
012dad  B400               mov ah,0x0
012daf  8BD8               mov bx,ax
012db1  8A878204           mov al,[bx+0x482]
012db5  98                 cbw
012db6  8946FE             mov [bp-0x2],ax
012db9  16                 push ss
012dba  8B4608             mov ax,[bp+0x8]
012dbd  BA4800             mov dx,0x48
012dc0  F7E2               mul dx
012dc2  8D9664FF           lea dx,[bp-0x9c]
012dc6  03C2               add ax,dx
012dc8  50                 push ax
012dc9  16                 push ss
012dca  8D46F4             lea ax,[bp-0xc]
012dcd  50                 push ax
012dce  9A15047E0A         call 0xa7e:0x415
012dd3  83C408             add sp,byte +0x8
012dd6  C78636FF0100       mov word [bp-0xca],0x1
012ddc  8B5E06             mov bx,[bp+0x6]
012ddf  80BF5A5A00         cmp byte [bx+0x5a5a],0x0
012de4  7424               jz 0x12e0a
012de6  C7862EFF0000       mov word [bp-0xd2],0x0
012dec  EB13               jmp short 0x2e01
012dee  8B9E2EFF           mov bx,[bp-0xd2]
012df2  80BF5A5A00         cmp byte [bx+0x5a5a],0x0
012df7  7404               jz 0x12dfd
012df9  FF8636FF           inc word [bp-0xca]
012dfd  FF862EFF           inc word [bp-0xd2]
012e01  8B862EFF           mov ax,[bp-0xd2]
012e05  3B4606             cmp ax,[bp+0x6]
012e08  7CE4               jl 0x12dee
012e0a  FFB636FF           push word [bp-0xca]
012e0e  16                 push ss
012e0f  8D865CFF           lea ax,[bp-0xa4]
012e13  50                 push ax
012e14  16                 push ss
012e15  8D8633FF           lea ax,[bp-0xcd]
012e19  50                 push ax
012e1a  FFB65AFF           push word [bp-0xa6]
012e1e  16                 push ss
012e1f  8D863AFF           lea ax,[bp-0xc6]
012e23  50                 push ax
012e24  16                 push ss
012e25  8D8638FF           lea ax,[bp-0xc8]
012e29  50                 push ax
012e2a  9ADB0B430D         call 0xd43:0xbdb
012e2f  83C414             add sp,byte +0x14
012e32  898634FF           mov [bp-0xcc],ax
012e36  80BE33FF1B         cmp byte [bp-0xcd],0x1b
012e3b  7407               jz 0x12e44
012e3d  83BE34FF00         cmp word [bp-0xcc],byte +0x0
012e42  750B               jnz 0x12e4f
012e44  9A29007E0A         call 0xa7e:0x29
012e49  B000               mov al,0x0
012e4b  EB2F               jmp short 0x2e7c
012e4d  EB2D               jmp short 0x2e7c
012e4f  C7862EFFFFFF       mov word [bp-0xd2],0xffff
012e55  EB13               jmp short 0x2e6a
012e57  FF862EFF           inc word [bp-0xd2]
012e5b  8B9E2EFF           mov bx,[bp-0xd2]
012e5f  80BF5A5A00         cmp byte [bx+0x5a5a],0x0
012e64  7404               jz 0x12e6a
012e66  FF8E34FF           dec word [bp-0xcc]
012e6a  83BE34FF00         cmp word [bp-0xcc],byte +0x0
012e6f  7FE6               jg 0x12e57
012e71  8B862EFF           mov ax,[bp-0xd2]
012e75  A34260             mov [0x6042],ax
012e78  B001               mov al,0x1
012e7a  EB00               jmp short 0x2e7c
012e7c  8BE5               mov sp,bp
012e7e  5D                 pop bp
012e7f  CB                 retf
012e80  55                 push bp
012e81  8BEC               mov bp,sp
012e83  83EC08             sub sp,byte +0x8
012e86  FF7606             push word [bp+0x6]
012e89  9AAD05D215         call 0x15d2:0x5ad
012e8e  44                 inc sp
012e8f  44                 inc sp
012e90  8956FE             mov [bp-0x2],dx
012e93  8946FC             mov [bp-0x4],ax
012e96  C746F80000         mov word [bp-0x8],0x0
012e9b  C746FA0000         mov word [bp-0x6],0x0
012ea0  803EBE6100         cmp byte [0x61be],0x0
012ea5  7416               jz 0x12ebd
012ea7  33C0               xor ax,ax
012ea9  50                 push ax
012eaa  33C0               xor ax,ax
012eac  50                 push ax
012ead  33C0               xor ax,ax
012eaf  50                 push ax
012eb0  33C0               xor ax,ax
012eb2  50                 push ax
012eb3  9A91440000         call 0x0:0x4491
012eb8  83C408             add sp,byte +0x8
012ebb  EB0A               jmp short 0x2ec7
012ebd  33C0               xor ax,ax
012ebf  50                 push ax
012ec0  9AF1390000         call 0x0:0x39f1
012ec5  44                 inc sp
012ec6  44                 inc sp
012ec7  33C0               xor ax,ax
012ec9  50                 push ax
012eca  C45EFC             les bx,[bp-0x4]
012ecd  268B4708           mov ax,[es:bx+0x8]
012ed1  0346FA             add ax,[bp-0x6]
012ed4  50                 push ax
012ed5  C45EFC             les bx,[bp-0x4]
012ed8  268B470A           mov ax,[es:bx+0xa]
012edc  0346F8             add ax,[bp-0x8]
012edf  50                 push ax
012ee0  FF76FA             push word [bp-0x6]
012ee3  FF76F8             push word [bp-0x8]
012ee6  C45EFC             les bx,[bp-0x4]
012ee9  26FF7704           push word [es:bx+0x4]
012eed  C45EFC             les bx,[bp-0x4]
012ef0  26FF7706           push word [es:bx+0x6]
012ef4  C45EFC             les bx,[bp-0x4]
012ef7  26FF7702           push word [es:bx+0x2]
012efb  26FF37             push word [es:bx]
012efe  9A81038B13         call 0x138b:0x381
012f03  83C412             add sp,byte +0x12
012f06  FF7606             push word [bp+0x6]
012f09  9AD606D215         call 0x15d2:0x6d6
012f0e  44                 inc sp
012f0f  44                 inc sp
012f10  8BE5               mov sp,bp
012f12  5D                 pop bp
012f13  CB                 retf
012f14  55                 push bp
012f15  8BEC               mov bp,sp
012f17  83EC02             sub sp,byte +0x2
012f1a  A0BE61             mov al,[0x61be]
012f1d  B400               mov ah,0x0
012f1f  8BD8               mov bx,ax
012f21  8A878204           mov al,[bx+0x482]
012f25  98                 cbw
012f26  50                 push ax
012f27  33C0               xor ax,ax
012f29  50                 push ax
012f2a  9A0C00791D         call 0x1d79:0xc
012f2f  FF7608             push word [bp+0x8]
012f32  FF7606             push word [bp+0x6]
012f35  9A85360000         call 0x0:0x3685
012f3a  83C404             add sp,byte +0x4
012f3d  1E                 push ds
012f3e  B8D117             mov ax,0x17d1
012f41  50                 push ax
012f42  9ADF008B13         call 0x138b:0xdf
012f47  83C404             add sp,byte +0x4
012f4a  1E                 push ds
012f4b  B86408             mov ax,0x864
012f4e  50                 push ax
012f4f  9AA90B7E0A         call 0xa7e:0xba9
012f54  83C404             add sp,byte +0x4
012f57  8846FF             mov [bp-0x1],al
012f5a  807EFF1B           cmp byte [bp-0x1],0x1b
012f5e  7507               jnz 0x12f67
012f60  B80100             mov ax,0x1
012f63  EB06               jmp short 0x2f6b
012f65  EB04               jmp short 0x2f6b
012f67  33C0               xor ax,ax
012f69  EB00               jmp short 0x2f6b
012f6b  8BE5               mov sp,bp
012f6d  5D                 pop bp
012f6e  CB                 retf
012f6f  55                 push bp
012f70  8BEC               mov bp,sp
012f72  83EC72             sub sp,byte +0x72
012f75  16                 push ss
012f76  8D4694             lea ax,[bp-0x6c]
012f79  50                 push ax
012f7a  1E                 push ds
012f7b  B86416             mov ax,0x1664
012f7e  50                 push ax
012f7f  B90900             mov cx,0x9
012f82  9A40260000         call 0x0:0x2640
012f87  16                 push ss
012f88  8D469E             lea ax,[bp-0x62]
012f8b  50                 push ax
012f8c  1E                 push ds
012f8d  B86E16             mov ax,0x166e
012f90  50                 push ax
012f91  B96000             mov cx,0x60
012f94  9A40260000         call 0x0:0x2640
012f99  8B460A             mov ax,[bp+0xa]
012f9c  8946FE             mov [bp-0x2],ax
012f9f  C746900000         mov word [bp-0x70],0x0
012fa4  E98E00             jmp 0x13035
012fa7  FF76FE             push word [bp-0x2]
012faa  FF7608             push word [bp+0x8]
012fad  FF7606             push word [bp+0x6]
012fb0  16                 push ss
012fb1  8D4693             lea ax,[bp-0x6d]
012fb4  50                 push ax
012fb5  33C0               xor ax,ax
012fb7  50                 push ax
012fb8  16                 push ss
012fb9  8D469E             lea ax,[bp-0x62]
012fbc  50                 push ax
012fbd  16                 push ss
012fbe  8D4694             lea ax,[bp-0x6c]
012fc1  50                 push ax
012fc2  9ADB0B430D         call 0xd43:0xbdb
012fc7  83C414             add sp,byte +0x14
012fca  89468E             mov [bp-0x72],ax
012fcd  8A4693             mov al,[bp-0x6d]
012fd0  B400               mov ah,0x0
012fd2  3DC800             cmp ax,0xc8
012fd5  743B               jz 0x13012
012fd7  7F1A               jg 0x12ff3
012fd9  3D6E00             cmp ax,0x6e
012fdc  742D               jz 0x1300b
012fde  7F0C               jg 0x12fec
012fe0  3D4E00             cmp ax,0x4e
012fe3  7426               jz 0x1300b
012fe5  3D5900             cmp ax,0x59
012fe8  741A               jz 0x13004
012fea  EB42               jmp short 0x302e
012fec  3D7900             cmp ax,0x79
012fef  7413               jz 0x13004
012ff1  EB3B               jmp short 0x302e
012ff3  3DCB00             cmp ax,0xcb
012ff6  741C               jz 0x13014
012ff8  3DCD00             cmp ax,0xcd
012ffb  7424               jz 0x13021
012ffd  3DD000             cmp ax,0xd0
