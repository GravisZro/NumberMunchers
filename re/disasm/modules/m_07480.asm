007480  268B4702           mov ax,[es:bx+0x2]
007484  C45E12             les bx,[bp+0x12]
007487  26894706           mov [es:bx+0x6],ax
00748b  5D                 pop bp
00748c  CB                 retf
00748d  55                 push bp
00748e  8BEC               mov bp,sp
007490  33C0               xor ax,ax
007492  50                 push ax
007493  1E                 push ds
007494  B89C00             mov ax,0x9c
007497  50                 push ax
007498  9A0200DF24         call 0x24df:0x2
00749d  8BE5               mov sp,bp
00749f  0BC0               or ax,ax
0074a1  7511               jnz 0x74b4
0074a3  FF760E             push word [bp+0xe]
0074a6  FF760C             push word [bp+0xc]
0074a9  9A7A034807         call 0x748:0x37a
0074ae  8BE5               mov sp,bp
0074b0  0BC0               or ax,ax
0074b2  7513               jnz 0x74c7
0074b4  837E0A00           cmp word [bp+0xa],byte +0x0
0074b8  7408               jz 0x74c2
0074ba  0E                 push cs
0074bb  E82B04             call 0x78e9
0074be  8BE5               mov sp,bp
0074c0  EB05               jmp short 0x74c7
0074c2  33C0               xor ax,ax
0074c4  E9CF00             jmp 0x7596
0074c7  C45E0C             les bx,[bp+0xc]
0074ca  26837F0400         cmp word [es:bx+0x4],byte +0x0
0074cf  7429               jz 0x74fa
0074d1  8B560E             mov dx,[bp+0xe]
0074d4  8B460C             mov ax,[bp+0xc]
0074d7  05BA00             add ax,0xba
0074da  52                 push dx
0074db  50                 push ax
0074dc  9A0C00F924         call 0x24f9:0xc
0074e1  8BE5               mov sp,bp
0074e3  0BC0               or ax,ax
0074e5  7513               jnz 0x74fa
0074e7  837E0A00           cmp word [bp+0xa],byte +0x0
0074eb  7408               jz 0x74f5
0074ed  0E                 push cs
0074ee  E84B04             call 0x793c
0074f1  8BE5               mov sp,bp
0074f3  EB05               jmp short 0x74fa
0074f5  33C0               xor ax,ax
0074f7  E99C00             jmp 0x7596
0074fa  8B4606             mov ax,[bp+0x6]
0074fd  0B4608             or ax,[bp+0x8]
007500  7427               jz 0x7529
007502  C45E0C             les bx,[bp+0xc]
007505  268B5702           mov dx,[es:bx+0x2]
007509  268B07             mov ax,[es:bx]
00750c  3B5608             cmp dx,[bp+0x8]
00750f  7505               jnz 0x7516
007511  3B4606             cmp ax,[bp+0x6]
007514  7413               jz 0x7529
007516  837E0A00           cmp word [bp+0xa],byte +0x0
00751a  7408               jz 0x7524
00751c  0E                 push cs
00751d  E81C04             call 0x793c
007520  8BE5               mov sp,bp
007522  EB05               jmp short 0x7529
007524  33C0               xor ax,ax
007526  E96D00             jmp 0x7596
007529  C45E0C             les bx,[bp+0xc]
00752c  26837F0600         cmp word [es:bx+0x6],byte +0x0
007531  7432               jz 0x7565
007533  C45E0C             les bx,[bp+0xc]
007536  26837F0E00         cmp word [es:bx+0xe],byte +0x0
00753b  7416               jz 0x7553
00753d  C45E0C             les bx,[bp+0xc]
007540  26FF4F0E           dec word [es:bx+0xe]
007544  FF760E             push word [bp+0xe]
007547  FF760C             push word [bp+0xc]
00754a  9A03044807         call 0x748:0x403
00754f  8BE5               mov sp,bp
007551  EB12               jmp short 0x7565
007553  837E0A00           cmp word [bp+0xa],byte +0x0
007557  7408               jz 0x7561
007559  0E                 push cs
00755a  E81E04             call 0x797b
00755d  8BE5               mov sp,bp
00755f  EB04               jmp short 0x7565
007561  33C0               xor ax,ax
007563  EB31               jmp short 0x7596
007565  C45E0C             les bx,[bp+0xc]
007568  26837F0A00         cmp word [es:bx+0xa],byte +0x0
00756d  7422               jz 0x7591
00756f  C45E0C             les bx,[bp+0xc]
007572  26837F0C00         cmp word [es:bx+0xc],byte +0x0
007577  7518               jnz 0x7591
007579  837E0A00           cmp word [bp+0xa],byte +0x0
00757d  740E               jz 0x758d
00757f  FF760E             push word [bp+0xe]
007582  FF760C             push word [bp+0xc]
007585  0E                 push cs
007586  E83104             call 0x79ba
007589  8BE5               mov sp,bp
00758b  EB04               jmp short 0x7591
00758d  33C0               xor ax,ax
00758f  EB05               jmp short 0x7596
007591  B80100             mov ax,0x1
007594  EB00               jmp short 0x7596
007596  5D                 pop bp
007597  CB                 retf
007598  56                 push si
007599  0E                 push cs
00759a  E85301             call 0x76f0
00759d  0BC0               or ax,ax
00759f  7414               jz 0x75b5
0075a1  0E                 push cs
0075a2  E89C01             call 0x7741
0075a5  8BF0               mov si,ax
0075a7  0BF6               or si,si
0075a9  7404               jz 0x75af
0075ab  0E                 push cs
0075ac  E86000             call 0x760f
0075af  8BC6               mov ax,si
0075b1  EB07               jmp short 0x75ba
0075b3  EB05               jmp short 0x75ba
0075b5  B80100             mov ax,0x1
0075b8  EB00               jmp short 0x75ba
0075ba  5E                 pop si
0075bb  CB                 retf
0075bc  56                 push si
0075bd  0E                 push cs
0075be  E82F01             call 0x76f0
0075c1  0BC0               or ax,ax
0075c3  7502               jnz 0x75c7
0075c5  EB46               jmp short 0x760d
0075c7  B80600             mov ax,0x6
0075ca  50                 push ax
0075cb  1E                 push ds
0075cc  B89C00             mov ax,0x9c
0075cf  50                 push ax
0075d0  9A0200DF24         call 0x24df:0x2
0075d5  83C406             add sp,byte +0x6
0075d8  0BC0               or ax,ax
0075da  7531               jnz 0x760d
0075dc  B80200             mov ax,0x2
0075df  50                 push ax
0075e0  1E                 push ds
0075e1  B89C00             mov ax,0x9c
0075e4  50                 push ax
0075e5  9A3D008E24         call 0x248e:0x3d
0075ea  83C406             add sp,byte +0x6
0075ed  8BF0               mov si,ax
0075ef  8BC6               mov ax,si
0075f1  0BC0               or ax,ax
0075f3  7D02               jnl 0x75f7
0075f5  EB16               jmp short 0x760d
0075f7  1E                 push ds
0075f8  B84E57             mov ax,0x574e
0075fb  50                 push ax
0075fc  56                 push si
0075fd  9A08009126         call 0x2691:0x8
007602  83C406             add sp,byte +0x6
007605  56                 push si
007606  9A0400B024         call 0x24b0:0x4
00760b  44                 inc sp
00760c  44                 inc sp
00760d  5E                 pop si
00760e  CB                 retf
00760f  55                 push bp
007610  8BEC               mov bp,sp
007612  83EC0C             sub sp,byte +0xc
007615  56                 push si
007616  16                 push ss
007617  8D46F4             lea ax,[bp-0xc]
00761a  50                 push ax
00761b  9A07002426         call 0x2624:0x7
007620  83C404             add sp,byte +0x4
007623  16                 push ss
007624  8D46F8             lea ax,[bp-0x8]
007627  50                 push ax
007628  9A1D002426         call 0x2624:0x1d
00762d  83C404             add sp,byte +0x4
007630  B80600             mov ax,0x6
007633  50                 push ax
007634  1E                 push ds
007635  B89C00             mov ax,0x9c
007638  50                 push ax
007639  9A0200DF24         call 0x24df:0x2
00763e  83C406             add sp,byte +0x6
007641  0BC0               or ax,ax
007643  7403               jz 0x7648
007645  E9A300             jmp 0x76eb
007648  B80400             mov ax,0x4
00764b  50                 push ax
00764c  1E                 push ds
00764d  B89C00             mov ax,0x9c
007650  50                 push ax
007651  9A3D008E24         call 0x248e:0x3d
007656  83C406             add sp,byte +0x6
007659  8BF0               mov si,ax
00765b  8BC6               mov ax,si
00765d  0BC0               or ax,ax
00765f  7D03               jnl 0x7664
007661  E98700             jmp 0x76eb
007664  16                 push ss
007665  8D46FC             lea ax,[bp-0x4]
007668  50                 push ax
007669  56                 push si
00766a  9A06002E26         call 0x262e:0x6
00766f  83C406             add sp,byte +0x6
007672  8A46F6             mov al,[bp-0xa]
007675  98                 cbw
007676  8166FEE0FF         and word [bp-0x2],0xffe0
00767b  251F00             and ax,0x1f
00767e  0946FE             or [bp-0x2],ax
007681  8A46F7             mov al,[bp-0x9]
007684  98                 cbw
007685  8166FE1FFE         and word [bp-0x2],0xfe1f
00768a  250F00             and ax,0xf
00768d  B90500             mov cx,0x5
007690  D3E0               shl ax,cl
007692  0946FE             or [bp-0x2],ax
007695  8B46F4             mov ax,[bp-0xc]
007698  0544F8             add ax,0xf844
00769b  8166FEFF01         and word [bp-0x2],0x1ff
0076a0  257F00             and ax,0x7f
0076a3  B90900             mov cx,0x9
0076a6  D3E0               shl ax,cl
0076a8  0946FE             or [bp-0x2],ax
0076ab  8A46F8             mov al,[bp-0x8]
0076ae  B400               mov ah,0x0
0076b0  8166FC1FF8         and word [bp-0x4],0xf81f
0076b5  253F00             and ax,0x3f
0076b8  B90500             mov cx,0x5
0076bb  D3E0               shl ax,cl
0076bd  0946FC             or [bp-0x4],ax
0076c0  8A46F9             mov al,[bp-0x7]
0076c3  B400               mov ah,0x0
0076c5  8166FCFF07         and word [bp-0x4],0x7ff
0076ca  251F00             and ax,0x1f
0076cd  B90B00             mov cx,0xb
0076d0  D3E0               shl ax,cl
0076d2  0946FC             or [bp-0x4],ax
0076d5  16                 push ss
0076d6  8D46FC             lea ax,[bp-0x4]
0076d9  50                 push ax
0076da  56                 push si
0076db  9A08009126         call 0x2691:0x8
0076e0  83C406             add sp,byte +0x6
0076e3  56                 push si
0076e4  9A0400B024         call 0x24b0:0x4
0076e9  44                 inc sp
0076ea  44                 inc sp
0076eb  5E                 pop si
0076ec  8BE5               mov sp,bp
0076ee  5D                 pop bp
0076ef  CB                 retf
0076f0  55                 push bp
0076f1  8BEC               mov bp,sp
0076f3  83EC10             sub sp,byte +0x10
0076f6  803E7D0003         cmp byte [0x7d],0x3
0076fb  7507               jnz 0x7704
0076fd  803E7E0000         cmp byte [0x7e],0x0
007702  7407               jz 0x770b
007704  803E7D0003         cmp byte [0x7d],0x3
007709  7304               jnc 0x770f
00770b  33C0               xor ax,ax
00770d  EB2E               jmp short 0x773d
00770f  C646F144           mov byte [bp-0xf],0x44
007713  C646F009           mov byte [bp-0x10],0x9
007717  C646F200           mov byte [bp-0xe],0x0
00771b  16                 push ss
00771c  8D46F0             lea ax,[bp-0x10]
00771f  50                 push ax
007720  16                 push ss
007721  8D46F0             lea ax,[bp-0x10]
007724  50                 push ax
007725  9A07003C26         call 0x263c:0x7
00772a  83C408             add sp,byte +0x8
00772d  F746F60010         test word [bp-0xa],0x1000
007732  7605               jna 0x7739
007734  B80100             mov ax,0x1
007737  EB02               jmp short 0x773b
007739  33C0               xor ax,ax
00773b  EB00               jmp short 0x773d
00773d  8BE5               mov sp,bp
00773f  5D                 pop bp
007740  CB                 retf
007741  55                 push bp
007742  8BEC               mov bp,sp
007744  83EC08             sub sp,byte +0x8
007747  56                 push si
007748  57                 push di
007749  16                 push ss
00774a  8D46F8             lea ax,[bp-0x8]
00774d  50                 push ax
00774e  9A07002426         call 0x2624:0x7
007753  83C404             add sp,byte +0x4
007756  16                 push ss
007757  8D46FC             lea ax,[bp-0x4]
00775a  50                 push ax
00775b  9A1D002426         call 0x2624:0x1d
007760  83C404             add sp,byte +0x4
007763  A15057             mov ax,[0x5750]
007766  B109               mov cl,0x9
007768  D3E8               shr ax,cl
00776a  A97F00             test ax,0x7f
00776d  7506               jnz 0x7775
00776f  B80100             mov ax,0x1
007772  E97F00             jmp 0x77f4
007775  A15057             mov ax,[0x5750]
007778  B109               mov cl,0x9
00777a  D3E8               shr ax,cl
00777c  257F00             and ax,0x7f
00777f  05BC07             add ax,0x7bc
007782  3B46F8             cmp ax,[bp-0x8]
007785  7524               jnz 0x77ab
007787  A15057             mov ax,[0x5750]
00778a  B105               mov cl,0x5
00778c  D3E8               shr ax,cl
00778e  250F00             and ax,0xf
007791  50                 push ax
007792  8A46FB             mov al,[bp-0x5]
007795  98                 cbw
007796  5A                 pop dx
007797  3BD0               cmp dx,ax
007799  7510               jnz 0x77ab
00779b  8A46FA             mov al,[bp-0x6]
00779e  98                 cbw
00779f  8B165057           mov dx,[0x5750]
0077a3  81E21F00           and dx,0x1f
0077a7  3BC2               cmp ax,dx
0077a9  7405               jz 0x77b0
0077ab  B80100             mov ax,0x1
0077ae  EB44               jmp short 0x77f4
0077b0  8B364E57           mov si,[0x574e]
0077b4  B105               mov cl,0x5
0077b6  D3EE               shr si,cl
0077b8  81E63F00           and si,0x3f
0077bc  A14E57             mov ax,[0x574e]
0077bf  B10B               mov cl,0xb
0077c1  D3E8               shr ax,cl
0077c3  251F00             and ax,0x1f
0077c6  BA3C00             mov dx,0x3c
0077c9  F7E2               mul dx
0077cb  03F0               add si,ax
0077cd  8A46FD             mov al,[bp-0x3]
0077d0  B400               mov ah,0x0
0077d2  BA3C00             mov dx,0x3c
0077d5  F7E2               mul dx
0077d7  8BF8               mov di,ax
0077d9  8A46FC             mov al,[bp-0x4]
0077dc  B400               mov ah,0x0
0077de  03F8               add di,ax
0077e0  8BC7               mov ax,di
0077e2  2BC6               sub ax,si
0077e4  3D1E00             cmp ax,0x1e
0077e7  7207               jc 0x77f0
0077e9  B80100             mov ax,0x1
0077ec  EB06               jmp short 0x77f4
0077ee  EB04               jmp short 0x77f4
0077f0  33C0               xor ax,ax
0077f2  EB00               jmp short 0x77f4
0077f4  5F                 pop di
0077f5  5E                 pop si
0077f6  8BE5               mov sp,bp
0077f8  5D                 pop bp
0077f9  CB                 retf
0077fa  55                 push bp
0077fb  8BEC               mov bp,sp
0077fd  56                 push si
0077fe  33C0               xor ax,ax
007800  50                 push ax
007801  B80180             mov ax,0x8001
007804  50                 push ax
007805  1E                 push ds
007806  B89C00             mov ax,0x9c
007809  50                 push ax
00780a  9A3D008E24         call 0x248e:0x3d
00780f  83C408             add sp,byte +0x8
007812  8BF0               mov si,ax
007814  8BC6               mov ax,si
007816  3DFFFF             cmp ax,0xffff
007819  7504               jnz 0x781f
00781b  33C0               xor ax,ax
00781d  EB61               jmp short 0x7880
00781f  1E                 push ds
007820  B84E57             mov ax,0x574e
007823  50                 push ax
007824  56                 push si
007825  9A06002E26         call 0x262e:0x6
00782a  83C406             add sp,byte +0x6
00782d  B85E01             mov ax,0x15e
007830  50                 push ax
007831  FF7608             push word [bp+0x8]
007834  FF7606             push word [bp+0x6]
007837  56                 push si
007838  9A0B00B524         call 0x24b5:0xb
00783d  83C408             add sp,byte +0x8
007840  3D5E01             cmp ax,0x15e
007843  740E               jz 0x7853
007845  56                 push si
007846  9A0400B024         call 0x24b0:0x4
00784b  44                 inc sp
00784c  44                 inc sp
00784d  33C0               xor ax,ax
00784f  EB2F               jmp short 0x7880
007851  EB2D               jmp short 0x7880
007853  56                 push si
007854  9A0400B024         call 0x24b0:0x4
007859  44                 inc sp
00785a  44                 inc sp
00785b  C45E06             les bx,[bp+0x6]
00785e  26837F0A00         cmp word [es:bx+0xa],byte +0x0
007863  740D               jz 0x7872
007865  0E                 push cs
007866  E82FFD             call 0x7598
007869  C45E06             les bx,[bp+0x6]
00786c  2689470C           mov [es:bx+0xc],ax
007870  EB09               jmp short 0x787b
007872  C45E06             les bx,[bp+0x6]
007875  26C7470C0100       mov word [es:bx+0xc],0x1
00787b  B80100             mov ax,0x1
00787e  EB00               jmp short 0x7880
007880  5E                 pop si
007881  5D                 pop bp
007882  CB                 retf
007883  55                 push bp
007884  8BEC               mov bp,sp
007886  56                 push si
007887  C45E06             les bx,[bp+0x6]
00788a  26837F0800         cmp word [es:bx+0x8],byte +0x0
00788f  7504               jnz 0x7895
007891  33C0               xor ax,ax
007893  EB51               jmp short 0x78e6
007895  B80480             mov ax,0x8004
007898  50                 push ax
007899  1E                 push ds
00789a  B89C00             mov ax,0x9c
00789d  50                 push ax
00789e  9A3D008E24         call 0x248e:0x3d
0078a3  83C406             add sp,byte +0x6
0078a6  8BF0               mov si,ax
0078a8  8BC6               mov ax,si
0078aa  3DFFFF             cmp ax,0xffff
0078ad  7504               jnz 0x78b3
0078af  33C0               xor ax,ax
0078b1  EB33               jmp short 0x78e6
0078b3  B85E01             mov ax,0x15e
0078b6  50                 push ax
0078b7  FF7608             push word [bp+0x8]
0078ba  FF7606             push word [bp+0x6]
0078bd  56                 push si
0078be  9A0000C424         call 0x24c4:0x0
0078c3  83C408             add sp,byte +0x8
0078c6  3D5E01             cmp ax,0x15e
0078c9  740E               jz 0x78d9
0078cb  56                 push si
0078cc  9A0400B024         call 0x24b0:0x4
0078d1  44                 inc sp
0078d2  44                 inc sp
0078d3  33C0               xor ax,ax
0078d5  EB0F               jmp short 0x78e6
0078d7  EB0D               jmp short 0x78e6
0078d9  56                 push si
0078da  9A0400B024         call 0x24b0:0x4
0078df  44                 inc sp
0078e0  44                 inc sp
0078e1  B80100             mov ax,0x1
0078e4  EB00               jmp short 0x78e6
0078e6  5E                 pop si
0078e7  5D                 pop bp
0078e8  CB                 retf
0078e9  9A0400ED25         call 0x25ed:0x4
0078ee  1E                 push ds
0078ef  B8AD00             mov ax,0xad
0078f2  50                 push ax
0078f3  1E                 push ds
0078f4  B8A700             mov ax,0xa7
0078f7  50                 push ax
0078f8  9A06001825         call 0x2518:0x6
0078fd  83C408             add sp,byte +0x8
007900  1E                 push ds
007901  B8D900             mov ax,0xd9
007904  50                 push ax
007905  1E                 push ds
007906  B8D500             mov ax,0xd5
007909  50                 push ax
00790a  9A06001825         call 0x2518:0x6
00790f  83C408             add sp,byte +0x8
007912  1E                 push ds
007913  B8F100             mov ax,0xf1
007916  50                 push ax
007917  1E                 push ds
007918  B8EC00             mov ax,0xec
00791b  50                 push ax
00791c  9A06001825         call 0x2518:0x6
007921  83C408             add sp,byte +0x8
007924  1E                 push ds
007925  B81F01             mov ax,0x11f
007928  50                 push ax
007929  1E                 push ds
00792a  B81901             mov ax,0x119
00792d  50                 push ax
00792e  9A06001825         call 0x2518:0x6
007933  83C408             add sp,byte +0x8
007936  9AB8054807         call 0x748:0x5b8
00793b  CB                 retf
00793c  9A0400ED25         call 0x25ed:0x4
007941  1E                 push ds
007942  B83001             mov ax,0x130
007945  50                 push ax
007946  9A06001825         call 0x2518:0x6
00794b  83C404             add sp,byte +0x4
00794e  1E                 push ds
00794f  B86001             mov ax,0x160
007952  50                 push ax
007953  9A06001825         call 0x2518:0x6
007958  83C404             add sp,byte +0x4
00795b  1E                 push ds
00795c  B89301             mov ax,0x193
00795f  50                 push ax
007960  9A06001825         call 0x2518:0x6
007965  83C404             add sp,byte +0x4
007968  1E                 push ds
007969  B8BC01             mov ax,0x1bc
00796c  50                 push ax
00796d  9A06001825         call 0x2518:0x6
007972  83C404             add sp,byte +0x4
007975  9AB8054807         call 0x748:0x5b8
00797a  CB                 retf
00797b  9A0400ED25         call 0x25ed:0x4
007980  1E                 push ds
007981  B8D601             mov ax,0x1d6
007984  50                 push ax
007985  9A06001825         call 0x2518:0x6
00798a  83C404             add sp,byte +0x4
00798d  1E                 push ds
00798e  B80002             mov ax,0x200
007991  50                 push ax
007992  9A06001825         call 0x2518:0x6
007997  83C404             add sp,byte +0x4
00799a  1E                 push ds
00799b  B80E02             mov ax,0x20e
00799e  50                 push ax
00799f  9A06001825         call 0x2518:0x6
0079a4  83C404             add sp,byte +0x4
0079a7  1E                 push ds
0079a8  B82B02             mov ax,0x22b
0079ab  50                 push ax
0079ac  9A06001825         call 0x2518:0x6
0079b1  83C404             add sp,byte +0x4
0079b4  9AB8054807         call 0x748:0x5b8
0079b9  CB                 retf
0079ba  55                 push bp
0079bb  8BEC               mov bp,sp
0079bd  9A0400ED25         call 0x25ed:0x4
0079c2  8BE5               mov sp,bp
0079c4  1E                 push ds
0079c5  B83C02             mov ax,0x23c
0079c8  50                 push ax
0079c9  9A06001825         call 0x2518:0x6
0079ce  8BE5               mov sp,bp
0079d0  1E                 push ds
0079d1  B85902             mov ax,0x259
0079d4  50                 push ax
0079d5  9A06001825         call 0x2518:0x6
0079da  8BE5               mov sp,bp
0079dc  1E                 push ds
0079dd  B89002             mov ax,0x290
0079e0  50                 push ax
0079e1  9A06001825         call 0x2518:0x6
0079e6  8BE5               mov sp,bp
0079e8  1E                 push ds
0079e9  B8C802             mov ax,0x2c8
0079ec  50                 push ax
0079ed  9A06001825         call 0x2518:0x6
0079f2  8BE5               mov sp,bp
0079f4  1E                 push ds
0079f5  B8DA02             mov ax,0x2da
0079f8  50                 push ax
0079f9  9A06001825         call 0x2518:0x6
0079fe  8BE5               mov sp,bp
007a00  1E                 push ds
007a01  B8F402             mov ax,0x2f4
007a04  50                 push ax
007a05  9A06001825         call 0x2518:0x6
007a0a  8BE5               mov sp,bp
007a0c  8B5608             mov dx,[bp+0x8]
007a0f  8B4606             mov ax,[bp+0x6]
007a12  059100             add ax,0x91
007a15  52                 push dx
007a16  50                 push ax
007a17  1E                 push ds
007a18  B82903             mov ax,0x329
007a1b  50                 push ax
007a1c  9A06001825         call 0x2518:0x6
007a21  8BE5               mov sp,bp
007a23  1E                 push ds
007a24  B85103             mov ax,0x351
007a27  50                 push ax
007a28  9A06001825         call 0x2518:0x6
007a2d  8BE5               mov sp,bp
007a2f  9AB8054807         call 0x748:0x5b8
007a34  8BE5               mov sp,bp
007a36  5D                 pop bp
007a37  CB                 retf
007a38  1E                 push ds
007a39  B85C03             mov ax,0x35c
007a3c  50                 push ax
007a3d  9A06001825         call 0x2518:0x6
007a42  83C404             add sp,byte +0x4
007a45  9A03000626         call 0x2606:0x3
007a4a  B80100             mov ax,0x1
007a4d  50                 push ax
007a4e  9A10003E24         call 0x243e:0x10
007a53  44                 inc sp
007a54  44                 inc sp
007a55  CB                 retf
007a56  56                 push si
007a57  B88001             mov ax,0x180
007a5a  50                 push ax
007a5b  B80481             mov ax,0x8104
007a5e  50                 push ax
007a5f  1E                 push ds
007a60  B89C00             mov ax,0x9c
007a63  50                 push ax
007a64  9A3D008E24         call 0x248e:0x3d
007a69  83C408             add sp,byte +0x8
007a6c  8BF0               mov si,ax
007a6e  8BC6               mov ax,si
007a70  0BC0               or ax,ax
007a72  7D0E               jnl 0x7a82
007a74  56                 push si
007a75  9A0400B024         call 0x24b0:0x4
007a7a  44                 inc sp
007a7b  44                 inc sp
007a7c  33C0               xor ax,ax
007a7e  EB0F               jmp short 0x7a8f
007a80  EB0D               jmp short 0x7a8f
007a82  56                 push si
007a83  9A0400B024         call 0x24b0:0x4
007a88  44                 inc sp
007a89  44                 inc sp
007a8a  B80100             mov ax,0x1
007a8d  EB00               jmp short 0x7a8f
007a8f  5E                 pop si
