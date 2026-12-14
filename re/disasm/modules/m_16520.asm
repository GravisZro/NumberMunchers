016520  5D                 pop bp
016521  CB                 retf
016522  55                 push bp
016523  8BEC               mov bp,sp
016525  83EC06             sub sp,byte +0x6
016528  8C5EFE             mov [bp-0x2],ds
01652b  C746FC422D         mov word [bp-0x4],0x2d42
016530  C746FA0F00         mov word [bp-0x6],0xf
016535  EB18               jmp short 0x654f
016537  C45EFC             les bx,[bp-0x4]
01653a  26833FFF           cmp word [es:bx],byte -0x1
01653e  7408               jz 0x16548
016540  8B46FA             mov ax,[bp-0x6]
016543  A3F82B             mov [0x2bf8],ax
016546  EB0D               jmp short 0x6555
016548  FF4EFA             dec word [bp-0x6]
01654b  836EFC14           sub word [bp-0x4],byte +0x14
01654f  837EFA00           cmp word [bp-0x6],byte +0x0
016553  7FE2               jg 0x16537
016555  8BE5               mov sp,bp
016557  5D                 pop bp
016558  CB                 retf
016559  55                 push bp
01655a  8BEC               mov bp,sp
01655c  83EC08             sub sp,byte +0x8
01655f  A1F62B             mov ax,[0x2bf6]
016562  214606             and [bp+0x6],ax
016565  8C5EFE             mov [bp-0x2],ds
016568  C746FC162C         mov word [bp-0x4],0x2c16
01656d  C746F80000         mov word [bp-0x8],0x0
016572  E9EE00             jmp 0x16663
016575  C646FB00           mov byte [bp-0x5],0x0
016579  C45EFC             les bx,[bp-0x4]
01657c  26833F00           cmp word [es:bx],byte +0x0
016580  7D03               jnl 0x16585
016582  E9D700             jmp 0x1665c
016585  8B4606             mov ax,[bp+0x6]
016588  C45EFC             les bx,[bp-0x4]
01658b  26854706           test [es:bx+0x6],ax
01658f  7503               jnz 0x16594
016591  E9C800             jmp 0x1665c
016594  C45EFC             les bx,[bp-0x4]
016597  268B4706           mov ax,[es:bx+0x6]
01659b  48                 dec ax
01659c  3D0F00             cmp ax,0xf
01659f  7603               jna 0x165a4
0165a1  E98000             jmp 0x16624
0165a4  8BD8               mov bx,ax
0165a6  D1E3               shl bx,1
0165a8  2EFFA78D00         jmp [cs:bx+0x8d]
0165ad  AD                 lodsw
0165ae  00C3               add bl,al
0165b0  0004               add [si],al
0165b2  01C3               add bx,ax
0165b4  0004               add [si],al
0165b6  0104               add [si],ax
0165b8  0104               add [si],ax
0165ba  01C3               add bx,ax
0165bc  0004               add [si],al
0165be  0104               add [si],ax
0165c0  0104               add [si],ax
0165c2  0104               add [si],ax
0165c4  0104               add [si],ax
0165c6  0104               add [si],ax
0165c8  0104               add [si],ax
0165ca  01FE               add si,di
0165cc  00C4               add ah,al
0165ce  5E                 pop si
0165cf  FC                 cld
0165d0  268B5F08           mov bx,[es:bx+0x8]
0165d4  D1E3               shl bx,1
0165d6  83BFFC2B00         cmp word [bx+0x2bfc],byte +0x0
0165db  7404               jz 0x165e1
0165dd  C646FB01           mov byte [bp-0x5],0x1
0165e1  EB54               jmp short 0x6637
0165e3  C45EFC             les bx,[bp-0x4]
0165e6  26836F0C01         sub word [es:bx+0xc],byte +0x1
0165eb  26835F0E00         sbb word [es:bx+0xe],byte +0x0
0165f0  268B570E           mov dx,[es:bx+0xe]
0165f4  268B470C           mov ax,[es:bx+0xc]
0165f8  0BD2               or dx,dx
0165fa  7F20               jg 0x1661c
0165fc  7504               jnz 0x16602
0165fe  0BC0               or ax,ax
016600  771A               ja 0x1661c
016602  C45EFC             les bx,[bp-0x4]
016605  268B570A           mov dx,[es:bx+0xa]
016609  268B4708           mov ax,[es:bx+0x8]
01660d  C45EFC             les bx,[bp-0x4]
016610  2689570E           mov [es:bx+0xe],dx
016614  2689470C           mov [es:bx+0xc],ax
016618  C646FB01           mov byte [bp-0x5],0x1
01661c  EB19               jmp short 0x6637
01661e  C646FB01           mov byte [bp-0x5],0x1
016622  EB13               jmp short 0x6637
016624  1E                 push ds
016625  B8722D             mov ax,0x2d72
016628  50                 push ax
016629  B818FC             mov ax,0xfc18
01662c  50                 push ax
01662d  9A0101330D         call 0xd33:0x101
016632  83C406             add sp,byte +0x6
016635  EB00               jmp short 0x6637
016637  807EFB00           cmp byte [bp-0x5],0x0
01663b  741F               jz 0x1665c
01663d  C45EFC             les bx,[bp-0x4]
016640  268B07             mov ax,[es:bx]
016643  A3F02B             mov [0x2bf0],ax
016646  C45EFC             les bx,[bp-0x4]
016649  26FF7704           push word [es:bx+0x4]
01664d  C45EFC             les bx,[bp-0x4]
016650  26FF7702           push word [es:bx+0x2]
016654  9A04005713         call 0x1357:0x4
016659  83C404             add sp,byte +0x4
01665c  8346FC14           add word [bp-0x4],byte +0x14
016660  FF46F8             inc word [bp-0x8]
016663  8B46F8             mov ax,[bp-0x8]
016666  3B06F82B           cmp ax,[0x2bf8]
01666a  7F03               jg 0x1666f
01666c  E906FF             jmp 0x16575
01666f  8BE5               mov sp,bp
016671  5D                 pop bp
016672  CB                 retf
016673  55                 push bp
016674  8BEC               mov bp,sp
016676  83EC06             sub sp,byte +0x6
016679  837E0600           cmp word [bp+0x6],byte +0x0
01667d  7506               jnz 0x16685
01667f  A1F02B             mov ax,[0x2bf0]
016682  894606             mov [bp+0x6],ax
016685  8C5EFE             mov [bp-0x2],ds
016688  C746FC162C         mov word [bp-0x4],0x2c16
01668d  C746FA0000         mov word [bp-0x6],0x0
016692  EB1A               jmp short 0x66ae
016694  C45EFC             les bx,[bp-0x4]
016697  268B07             mov ax,[es:bx]
01669a  3B4606             cmp ax,[bp+0x6]
01669d  7508               jnz 0x166a7
01669f  8B56FE             mov dx,[bp-0x2]
0166a2  8B46FC             mov ax,[bp-0x4]
0166a5  EB24               jmp short 0x66cb
0166a7  8346FC14           add word [bp-0x4],byte +0x14
0166ab  FF46FA             inc word [bp-0x6]
0166ae  837EFA10           cmp word [bp-0x6],byte +0x10
0166b2  7CE0               jl 0x16694
0166b4  1E                 push ds
0166b5  B87A2D             mov ax,0x2d7a
0166b8  50                 push ax
0166b9  B818FC             mov ax,0xfc18
0166bc  50                 push ax
0166bd  9A0101330D         call 0xd33:0x101
0166c2  83C406             add sp,byte +0x6
0166c5  33D2               xor dx,dx
0166c7  33C0               xor ax,ax
0166c9  EB00               jmp short 0x66cb
0166cb  8BE5               mov sp,bp
0166cd  5D                 pop bp
0166ce  CB                 retf
0166cf  55                 push bp
0166d0  8BEC               mov bp,sp
0166d2  83EC04             sub sp,byte +0x4
0166d5  FF7606             push word [bp+0x6]
0166d8  9A71025216         call 0x1652:0x271
0166dd  44                 inc sp
0166de  44                 inc sp
0166df  0AC0               or al,al
0166e1  7413               jz 0x166f6
0166e3  1E                 push ds
0166e4  B8832D             mov ax,0x2d83
0166e7  50                 push ax
0166e8  B818FC             mov ax,0xfc18
0166eb  50                 push ax
0166ec  9A0101330D         call 0xd33:0x101
0166f1  83C406             add sp,byte +0x6
0166f4  EB54               jmp short 0x674a
0166f6  B8FFFF             mov ax,0xffff
0166f9  50                 push ax
0166fa  9A71025216         call 0x1652:0x271
0166ff  44                 inc sp
016700  44                 inc sp
016701  0AC0               or al,al
016703  7513               jnz 0x16718
016705  1E                 push ds
016706  B88C2D             mov ax,0x2d8c
016709  50                 push ax
01670a  B818FC             mov ax,0xfc18
01670d  50                 push ax
01670e  9A0101330D         call 0xd33:0x101
016713  83C406             add sp,byte +0x6
016716  EB32               jmp short 0x674a
016718  B8FFFF             mov ax,0xffff
01671b  50                 push ax
01671c  0E                 push cs
01671d  E853FF             call 0x16673
016720  44                 inc sp
016721  44                 inc sp
016722  8956FE             mov [bp-0x2],dx
016725  8946FC             mov [bp-0x4],ax
016728  C45EFC             les bx,[bp-0x4]
01672b  06                 push es
01672c  53                 push bx
01672d  8D5E06             lea bx,[bp+0x6]
016730  16                 push ss
016731  53                 push bx
016732  B91400             mov cx,0x14
016735  9A40260000         call 0x0:0x2640
01673a  0E                 push cs
01673b  E8E4FD             call 0x16522
01673e  837E0C01           cmp word [bp+0xc],byte +0x1
016742  7506               jnz 0x1674a
016744  C706F22B0100       mov word [0x2bf2],0x1
01674a  8BE5               mov sp,bp
01674c  5D                 pop bp
01674d  CB                 retf
01674e  55                 push bp
01674f  8BEC               mov bp,sp
016751  A1F42B             mov ax,[0x2bf4]
016754  40                 inc ax
016755  3B06FA2B           cmp ax,[0x2bfa]
016759  7434               jz 0x1678f
01675b  833EF42B09         cmp word [0x2bf4],byte +0x9
016760  7507               jnz 0x16769
016762  833EFA2B00         cmp word [0x2bfa],byte +0x0
016767  7426               jz 0x1678f
016769  8A4606             mov al,[bp+0x6]
01676c  8B1EF42B           mov bx,[0x2bf4]
016770  88870C2C           mov [bx+0x2c0c],al
016774  FF06F42B           inc word [0x2bf4]
016778  833EF42B0A         cmp word [0x2bf4],byte +0xa
01677d  7C06               jl 0x16785
01677f  C706F42B0000       mov word [0x2bf4],0x0
016785  FF06FE2B           inc word [0x2bfe]
016789  C706F22B0100       mov word [0x2bf2],0x1
01678f  5D                 pop bp
016790  CB                 retf
016791  55                 push bp
016792  8BEC               mov bp,sp
016794  83EC06             sub sp,byte +0x6
016797  837E0600           cmp word [bp+0x6],byte +0x0
01679b  7506               jnz 0x167a3
01679d  A1F02B             mov ax,[0x2bf0]
0167a0  894606             mov [bp+0x6],ax
0167a3  8C5EFE             mov [bp-0x2],ds
0167a6  C746FC162C         mov word [bp-0x4],0x2c16
0167ab  C746FA0000         mov word [bp-0x6],0x0
0167b0  EB16               jmp short 0x67c8
0167b2  C45EFC             les bx,[bp-0x4]
0167b5  268B07             mov ax,[es:bx]
0167b8  3B4606             cmp ax,[bp+0x6]
0167bb  7504               jnz 0x167c1
0167bd  B001               mov al,0x1
0167bf  EB11               jmp short 0x67d2
0167c1  8346FC14           add word [bp-0x4],byte +0x14
0167c5  FF46FA             inc word [bp-0x6]
0167c8  837EFA10           cmp word [bp-0x6],byte +0x10
0167cc  7CE4               jl 0x167b2
0167ce  B000               mov al,0x0
0167d0  EB00               jmp short 0x67d2
0167d2  8BE5               mov sp,bp
0167d4  5D                 pop bp
0167d5  CB                 retf
0167d6  55                 push bp
0167d7  8BEC               mov bp,sp
0167d9  83EC02             sub sp,byte +0x2
0167dc  C746FE0000         mov word [bp-0x2],0x0
0167e1  EB0E               jmp short 0x67f1
0167e3  8B5EFE             mov bx,[bp-0x2]
0167e6  D1E3               shl bx,1
0167e8  C787FC2B0000       mov word [bx+0x2bfc],0x0
0167ee  FF46FE             inc word [bp-0x2]
0167f1  837EFE08           cmp word [bp-0x2],byte +0x8
0167f5  7CEC               jl 0x167e3
0167f7  8BE5               mov sp,bp
0167f9  5D                 pop bp
0167fa  CB                 retf
0167fb  55                 push bp
0167fc  8BEC               mov bp,sp
0167fe  83EC0E             sub sp,byte +0xe
016801  33C0               xor ax,ax
016803  A3FA2B             mov [0x2bfa],ax
016806  A3F42B             mov [0x2bf4],ax
016809  C706FE2B0000       mov word [0x2bfe],0x0
01680f  EB00               jmp short 0x6811
016811  16                 push ss
016812  8D46F2             lea ax,[bp-0xe]
016815  50                 push ax
016816  B8FFFF             mov ax,0xffff
016819  50                 push ax
01681a  9A9B025F0B         call 0xb5f:0x29b
01681f  83C406             add sp,byte +0x6
016822  0AC0               or al,al
016824  75EB               jnz 0x16811
016826  8BE5               mov sp,bp
016828  5D                 pop bp
016829  CB                 retf
01682a  55                 push bp
01682b  8BEC               mov bp,sp
01682d  83EC04             sub sp,byte +0x4
016830  FF7606             push word [bp+0x6]
016833  0E                 push cs
016834  E83CFE             call 0x16673
016837  44                 inc sp
016838  44                 inc sp
016839  8956FE             mov [bp-0x2],dx
01683c  8946FC             mov [bp-0x4],ax
01683f  C45EFC             les bx,[bp-0x4]
016842  26C707FFFF         mov word [es:bx],0xffff
016847  0E                 push cs
016848  E8D7FC             call 0x16522
01684b  8BE5               mov sp,bp
01684d  5D                 pop bp
01684e  CB                 retf
01684f  55                 push bp
016850  8BEC               mov bp,sp
016852  BB1463             mov bx,0x6314
016855  1E                 push ds
016856  53                 push bx
016857  FF7606             push word [bp+0x6]
01685a  0E                 push cs
01685b  E815FE             call 0x16673
01685e  44                 inc sp
01685f  44                 inc sp
016860  8BD8               mov bx,ax
016862  8EC2               mov es,dx
016864  06                 push es
016865  53                 push bx
016866  B91400             mov cx,0x14
016869  9A40260000         call 0x0:0x2640
01686e  8CDA               mov dx,ds
016870  B81463             mov ax,0x6314
016873  EB00               jmp short 0x6875
016875  5D                 pop bp
016876  CB                 retf
016877  A1F02B             mov ax,[0x2bf0]
01687a  EB00               jmp short 0x687c
01687c  CB                 retf
01687d  55                 push bp
01687e  8BEC               mov bp,sp
016880  83EC02             sub sp,byte +0x2
016883  C646FF00           mov byte [bp-0x1],0x0
016887  A1F42B             mov ax,[0x2bf4]
01688a  3B06FA2B           cmp ax,[0x2bfa]
01688e  7428               jz 0x168b8
016890  8B1EFA2B           mov bx,[0x2bfa]
016894  8A870C2C           mov al,[bx+0x2c0c]
016898  8846FF             mov [bp-0x1],al
01689b  FF06FA2B           inc word [0x2bfa]
01689f  833EFA2B0A         cmp word [0x2bfa],byte +0xa
0168a4  7C06               jl 0x168ac
0168a6  C706FA2B0000       mov word [0x2bfa],0x0
0168ac  FF0EFE2B           dec word [0x2bfe]
0168b0  7406               jz 0x168b8
0168b2  C706F22B0100       mov word [0x2bf2],0x1
0168b8  8A46FF             mov al,[bp-0x1]
0168bb  EB00               jmp short 0x68bd
0168bd  8BE5               mov sp,bp
0168bf  5D                 pop bp
0168c0  CB                 retf
0168c1  55                 push bp
0168c2  8BEC               mov bp,sp
0168c4  FF7606             push word [bp+0x6]
0168c7  0E                 push cs
0168c8  E8A8FD             call 0x16673
0168cb  8BE5               mov sp,bp
0168cd  8BD8               mov bx,ax
0168cf  8EC2               mov es,dx
0168d1  268B5712           mov dx,[es:bx+0x12]
0168d5  268B4710           mov ax,[es:bx+0x10]
0168d9  EB00               jmp short 0x68db
0168db  5D                 pop bp
0168dc  CB                 retf
0168dd  55                 push bp
0168de  8BEC               mov bp,sp
0168e0  FF7606             push word [bp+0x6]
0168e3  0E                 push cs
0168e4  E88CFD             call 0x16673
0168e7  8BE5               mov sp,bp
0168e9  8BD8               mov bx,ax
0168eb  8EC2               mov es,dx
0168ed  268B4704           mov ax,[es:bx+0x4]
0168f1  EB00               jmp short 0x68f3
0168f3  5D                 pop bp
0168f4  CB                 retf
0168f5  A1F42B             mov ax,[0x2bf4]
0168f8  3B06FA2B           cmp ax,[0x2bfa]
0168fc  740C               jz 0x1690a
0168fe  8B1EFA2B           mov bx,[0x2bfa]
016902  8A870C2C           mov al,[bx+0x2c0c]
016906  EB06               jmp short 0x690e
016908  EB04               jmp short 0x690e
01690a  B000               mov al,0x0
01690c  EB00               jmp short 0x690e
01690e  CB                 retf
01690f  55                 push bp
016910  8BEC               mov bp,sp
016912  83EC04             sub sp,byte +0x4
016915  FF7606             push word [bp+0x6]
016918  0E                 push cs
016919  E857FD             call 0x16673
01691c  44                 inc sp
01691d  44                 inc sp
01691e  8956FE             mov [bp-0x2],dx
016921  8946FC             mov [bp-0x4],ax
016924  8B560A             mov dx,[bp+0xa]
016927  8B4608             mov ax,[bp+0x8]
01692a  C45EFC             les bx,[bp-0x4]
01692d  2689570A           mov [es:bx+0xa],dx
016931  26894708           mov [es:bx+0x8],ax
016935  8BE5               mov sp,bp
016937  5D                 pop bp
016938  CB                 retf
016939  55                 push bp
01693a  8BEC               mov bp,sp
01693c  83EC04             sub sp,byte +0x4
01693f  FF7606             push word [bp+0x6]
016942  0E                 push cs
016943  E82DFD             call 0x16673
016946  44                 inc sp
016947  44                 inc sp
016948  8956FE             mov [bp-0x2],dx
01694b  8946FC             mov [bp-0x4],ax
01694e  8B560A             mov dx,[bp+0xa]
016951  8B4608             mov ax,[bp+0x8]
016954  C45EFC             les bx,[bp-0x4]
016957  2689570E           mov [es:bx+0xe],dx
01695b  2689470C           mov [es:bx+0xc],ax
01695f  8BE5               mov sp,bp
016961  5D                 pop bp
016962  CB                 retf
016963  55                 push bp
016964  8BEC               mov bp,sp
016966  837E0600           cmp word [bp+0x6],byte +0x0
01696a  7C20               jl 0x1698c
01696c  837E0608           cmp word [bp+0x6],byte +0x8
016970  7D1A               jnl 0x1698c
016972  8B4608             mov ax,[bp+0x8]
016975  8B5E06             mov bx,[bp+0x6]
016978  D1E3               shl bx,1
01697a  8987FC2B           mov [bx+0x2bfc],ax
01697e  837E0800           cmp word [bp+0x8],byte +0x0
016982  7406               jz 0x1698a
016984  C706F22B0100       mov word [0x2bf2],0x1
01698a  EB10               jmp short 0x699c
01698c  1E                 push ds
01698d  B8952D             mov ax,0x2d95
016990  50                 push ax
016991  B818FC             mov ax,0xfc18
016994  50                 push ax
016995  9A0101330D         call 0xd33:0x101
01699a  8BE5               mov sp,bp
01699c  5D                 pop bp
01699d  CB                 retf
01699e  55                 push bp
01699f  8BEC               mov bp,sp
0169a1  83EC04             sub sp,byte +0x4
0169a4  FF7606             push word [bp+0x6]
0169a7  0E                 push cs
0169a8  E8E6FD             call 0x16791
0169ab  44                 inc sp
0169ac  44                 inc sp
0169ad  0AC0               or al,al
0169af  7513               jnz 0x169c4
0169b1  1E                 push ds
0169b2  B89F2D             mov ax,0x2d9f
0169b5  50                 push ax
0169b6  B818FC             mov ax,0xfc18
0169b9  50                 push ax
0169ba  9A0101330D         call 0xd33:0x101
0169bf  83C406             add sp,byte +0x6
0169c2  EB21               jmp short 0x69e5
0169c4  FF7606             push word [bp+0x6]
0169c7  0E                 push cs
0169c8  E8A8FC             call 0x16673
0169cb  44                 inc sp
0169cc  44                 inc sp
0169cd  8956FE             mov [bp-0x2],dx
0169d0  8946FC             mov [bp-0x4],ax
0169d3  C45EFC             les bx,[bp-0x4]
0169d6  06                 push es
0169d7  53                 push bx
0169d8  8D5E06             lea bx,[bp+0x6]
0169db  16                 push ss
0169dc  53                 push bx
0169dd  B91400             mov cx,0x14
0169e0  9A40260000         call 0x0:0x2640
0169e5  8BE5               mov sp,bp
0169e7  5D                 pop bp
0169e8  CB                 retf
0169e9  55                 push bp
0169ea  8BEC               mov bp,sp
0169ec  8B4606             mov ax,[bp+0x6]
0169ef  A3F62B             mov [0x2bf6],ax
0169f2  5D                 pop bp
0169f3  CB                 retf
0169f4  55                 push bp
0169f5  8BEC               mov bp,sp
0169f7  8B4606             mov ax,[bp+0x6]
0169fa  A3EA2B             mov [0x2bea],ax
0169fd  5D                 pop bp
0169fe  CB                 retf
0169ff  55                 push bp
016a00  8BEC               mov bp,sp
016a02  8B4606             mov ax,[bp+0x6]
016a05  A3EC2B             mov [0x2bec],ax
016a08  5D                 pop bp
016a09  CB                 retf
016a0a  55                 push bp
016a0b  8BEC               mov bp,sp
016a0d  83EC04             sub sp,byte +0x4
016a10  FF7606             push word [bp+0x6]
016a13  0E                 push cs
016a14  E85CFC             call 0x16673
016a17  44                 inc sp
016a18  44                 inc sp
016a19  8956FE             mov [bp-0x2],dx
016a1c  8946FC             mov [bp-0x4],ax
016a1f  8B560A             mov dx,[bp+0xa]
016a22  8B4608             mov ax,[bp+0x8]
016a25  C45EFC             les bx,[bp-0x4]
016a28  26895712           mov [es:bx+0x12],dx
016a2c  26894710           mov [es:bx+0x10],ax
016a30  8BE5               mov sp,bp
016a32  5D                 pop bp
016a33  CB                 retf
016a34  55                 push bp
016a35  8BEC               mov bp,sp
016a37  83EC04             sub sp,byte +0x4
016a3a  FF7606             push word [bp+0x6]
016a3d  0E                 push cs
016a3e  E832FC             call 0x16673
016a41  44                 inc sp
016a42  44                 inc sp
016a43  8956FE             mov [bp-0x2],dx
016a46  8946FC             mov [bp-0x4],ax
016a49  8B4608             mov ax,[bp+0x8]
016a4c  C45EFC             les bx,[bp-0x4]
016a4f  26894704           mov [es:bx+0x4],ax
016a53  8BE5               mov sp,bp
016a55  5D                 pop bp
016a56  CB                 retf
016a57  55                 push bp
016a58  8BEC               mov bp,sp
016a5a  83EC04             sub sp,byte +0x4
016a5d  FF7606             push word [bp+0x6]
016a60  0E                 push cs
016a61  E80FFC             call 0x16673
016a64  44                 inc sp
016a65  44                 inc sp
016a66  8956FE             mov [bp-0x2],dx
016a69  8946FC             mov [bp-0x4],ax
016a6c  8B4608             mov ax,[bp+0x8]
016a6f  99                 cwd
016a70  C45EFC             les bx,[bp-0x4]
016a73  2689570E           mov [es:bx+0xe],dx
016a77  2689470C           mov [es:bx+0xc],ax
016a7b  C45EFC             les bx,[bp-0x4]
016a7e  2689570A           mov [es:bx+0xa],dx
016a82  26894708           mov [es:bx+0x8],ax
016a86  8BE5               mov sp,bp
016a88  5D                 pop bp
016a89  CB                 retf
016a8a  55                 push bp
016a8b  8BEC               mov bp,sp
016a8d  83EC04             sub sp,byte +0x4
016a90  FF7606             push word [bp+0x6]
016a93  0E                 push cs
016a94  E8DCFB             call 0x16673
016a97  44                 inc sp
016a98  44                 inc sp
016a99  8956FE             mov [bp-0x2],dx
016a9c  8946FC             mov [bp-0x4],ax
016a9f  8B4608             mov ax,[bp+0x8]
016aa2  C45EFC             les bx,[bp-0x4]
016aa5  26894706           mov [es:bx+0x6],ax
016aa9  837E0801           cmp word [bp+0x8],byte +0x1
016aad  7506               jnz 0x16ab5
016aaf  C706F22B0100       mov word [0x2bf2],0x1
016ab5  8BE5               mov sp,bp
016ab7  5D                 pop bp
016ab8  CB                 retf
016ab9  55                 push bp
016aba  8BEC               mov bp,sp
016abc  83EC06             sub sp,byte +0x6
016abf  C746FE0000         mov word [bp-0x2],0x0
016ac4  803EEE2B00         cmp byte [0x2bee],0x0
016ac9  7503               jnz 0x16ace
016acb  E95B01             jmp 0x16c29
016ace  9A7C080000         call 0x0:0x87c
016ad3  8956FC             mov [bp-0x4],dx
016ad6  8946FA             mov [bp-0x6],ax
016ad9  8306562D01         add word [0x2d56],byte +0x1
016ade  8316582D00         adc word [0x2d58],byte +0x0
016ae3  A16E2D             mov ax,[0x2d6e]
016ae6  0B06702D           or ax,[0x2d70]
016aea  7514               jnz 0x16b00
016aec  8B56FC             mov dx,[bp-0x4]
016aef  8B46FA             mov ax,[bp-0x6]
016af2  8916702D           mov [0x2d70],dx
016af6  A36E2D             mov [0x2d6e],ax
016af9  8916682D           mov [0x2d68],dx
016afd  A3662D             mov [0x2d66],ax
016b00  F706F62B1000       test word [0x2bf6],0x10
016b06  7404               jz 0x16b0c
016b08  8346FE10           add word [bp-0x2],byte +0x10
016b0c  833EF22B00         cmp word [0x2bf2],byte +0x0
016b11  7409               jz 0x16b1c
016b13  FF46FE             inc word [bp-0x2]
016b16  C706F22B0000       mov word [0x2bf2],0x0
016b1c  8B56FC             mov dx,[bp-0x4]
016b1f  8B46FA             mov ax,[bp-0x6]
016b22  3B16702D           cmp dx,[0x2d70]
016b26  7715               ja 0x16b3d
016b28  7206               jc 0x16b30
016b2a  3B066E2D           cmp ax,[0x2d6e]
016b2e  730D               jnc 0x16b3d
016b30  8B56FC             mov dx,[bp-0x4]
016b33  8B46FA             mov ax,[bp-0x6]
016b36  8916702D           mov [0x2d70],dx
016b3a  A36E2D             mov [0x2d6e],ax
016b3d  8B56FC             mov dx,[bp-0x4]
016b40  8B46FA             mov ax,[bp-0x6]
016b43  3B16702D           cmp dx,[0x2d70]
016b47  7303               jnc 0x16b4c
016b49  E9C300             jmp 0x16c0f
016b4c  7709               ja 0x16b57
016b4e  3B066E2D           cmp ax,[0x2d6e]
016b52  7703               ja 0x16b57
016b54  E9B800             jmp 0x16c0f
016b57  8B16702D           mov dx,[0x2d70]
016b5b  A16E2D             mov ax,[0x2d6e]
016b5e  050100             add ax,0x1
016b61  83D200             adc dx,byte +0x0
016b64  3B56FC             cmp dx,[bp-0x4]
016b67  772D               ja 0x16b96
016b69  7205               jc 0x16b70
016b6b  3B46FA             cmp ax,[bp-0x6]
016b6e  7326               jnc 0x16b96
016b70  83065E2D01         add word [0x2d5e],byte +0x1
016b75  8316602D00         adc word [0x2d60],byte +0x0
016b7a  8B56FC             mov dx,[bp-0x4]
016b7d  8B46FA             mov ax,[bp-0x6]
016b80  2B066E2D           sub ax,[0x2d6e]
016b84  1B16702D           sbb dx,[0x2d70]
016b88  05FFFF             add ax,0xffff
016b8b  83D2FF             adc dx,byte -0x1
016b8e  01065A2D           add [0x2d5a],ax
016b92  11165C2D           adc [0x2d5c],dx
016b96  8B56FC             mov dx,[bp-0x4]
016b99  8B46FA             mov ax,[bp-0x6]
016b9c  8916702D           mov [0x2d70],dx
016ba0  A36E2D             mov [0x2d6e],ax
016ba3  83066A2D01         add word [0x2d6a],byte +0x1
016ba8  83166C2D00         adc word [0x2d6c],byte +0x0
016bad  8346FE02           add word [bp-0x2],byte +0x2
016bb1  833E6C2D00         cmp word [0x2d6c],byte +0x0
016bb6  7257               jc 0x16c0f
016bb8  7507               jnz 0x16bc1
016bba  833E6A2D1E         cmp word [0x2d6a],byte +0x1e
016bbf  724E               jc 0x16c0f
016bc1  8346FE04           add word [bp-0x2],byte +0x4
016bc5  8306622D01         add word [0x2d62],byte +0x1
016bca  8316642D00         adc word [0x2d64],byte +0x0
016bcf  C7066C2D0000       mov word [0x2d6c],0x0
016bd5  C7066A2D0000       mov word [0x2d6a],0x0
016bdb  833E642D00         cmp word [0x2d64],byte +0x0
016be0  7C2D               jl 0x16c0f
016be2  7507               jnz 0x16beb
016be4  833E622D3C         cmp word [0x2d62],byte +0x3c
016be9  7224               jc 0x16c0f
016beb  8346FE08           add word [bp-0x2],byte +0x8
016bef  33D2               xor dx,dx
016bf1  33C0               xor ax,ax
016bf3  8916642D           mov [0x2d64],dx
016bf7  A3622D             mov [0x2d62],ax
016bfa  8916602D           mov [0x2d60],dx
016bfe  A35E2D             mov [0x2d5e],ax
016c01  89165C2D           mov [0x2d5c],dx
016c05  A35A2D             mov [0x2d5a],ax
016c08  8916582D           mov [0x2d58],dx
016c0c  A3562D             mov [0x2d56],ax
016c0f  837EFE00           cmp word [bp-0x2],byte +0x0
016c13  7414               jz 0x16c29
016c15  C706F22B0100       mov word [0x2bf2],0x1
016c1b  814EFE0100         or word [bp-0x2],0x1
016c20  FF76FE             push word [bp-0x2]
016c23  0E                 push cs
016c24  E832F9             call 0x16559
016c27  44                 inc sp
016c28  44                 inc sp
016c29  8BE5               mov sp,bp
016c2b  5D                 pop bp
016c2c  CB                 retf
016c2d  55                 push bp
016c2e  8BEC               mov bp,sp
016c30  83EC06             sub sp,byte +0x6
016c33  C606EE2B01         mov byte [0x2bee],0x1
016c38  C706EA2BFFFF       mov word [0x2bea],0xffff
016c3e  0E                 push cs
016c3f  E8B9FB             call 0x167fb
016c42  0E                 push cs
016c43  E890FB             call 0x167d6
016c46  C706F62BFFFF       mov word [0x2bf6],0xffff
016c4c  C706F22B0100       mov word [0x2bf2],0x1
016c52  8C5EFE             mov [bp-0x2],ds
016c55  C746FC162C         mov word [bp-0x4],0x2c16
016c5a  C746FA0000         mov word [bp-0x6],0x0
016c5f  EB0F               jmp short 0x6c70
016c61  C45EFC             les bx,[bp-0x4]
016c64  26C707FFFF         mov word [es:bx],0xffff
016c69  8346FC14           add word [bp-0x4],byte +0x14
016c6d  FF46FA             inc word [bp-0x6]
016c70  837EFA10           cmp word [bp-0x6],byte +0x10
016c74  7CEB               jl 0x16c61
016c76  8BE5               mov sp,bp
016c78  5D                 pop bp
016c79  CB                 retf
016c7a  55                 push bp
016c7b  8BEC               mov bp,sp
016c7d  8B4606             mov ax,[bp+0x6]
016c80  0B4608             or ax,[bp+0x8]
016c83  7405               jz 0x16c8a
016c85  B80100             mov ax,0x1
016c88  EB02               jmp short 0x6c8c
016c8a  33C0               xor ax,ax
016c8c  A2EE2B             mov [0x2bee],al
016c8f  5D                 pop bp
