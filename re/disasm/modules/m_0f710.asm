00f710  26833FFF           cmp word [es:bx],byte -0x1
00f714  75BB               jnz 0x1f6d1
00f716  8BE5               mov sp,bp
00f718  5D                 pop bp
00f719  CB                 retf
00f71a  55                 push bp
00f71b  8BEC               mov bp,sp
00f71d  FF760A             push word [bp+0xa]
00f720  FF7608             push word [bp+0x8]
00f723  1E                 push ds
00f724  8B4606             mov ax,[bp+0x6]
00f727  BA0600             mov dx,0x6
00f72a  F7E2               mul dx
00f72c  05F060             add ax,0x60f0
00f72f  50                 push ax
00f730  9A0900FE24         call 0x24fe:0x9
00f735  8BE5               mov sp,bp
00f737  5D                 pop bp
00f738  CB                 retf
00f739  55                 push bp
00f73a  8BEC               mov bp,sp
00f73c  81EC0201           sub sp,0x102
00f740  C786FEFE0000       mov word [bp-0x102],0x0
00f746  EB34               jmp short 0xf77c
00f748  8B9EFEFE           mov bx,[bp-0x102]
00f74c  D1E3               shl bx,1
00f74e  83BF005A00         cmp word [bx+0x5a00],byte +0x0
00f753  7423               jz 0xf778
00f755  16                 push ss
00f756  8D8600FF           lea ax,[bp-0x100]
00f75a  50                 push ax
00f75b  FFB6FEFE           push word [bp-0x102]
00f75f  9AE60C710F         call 0xf71:0xce6
00f764  83C406             add sp,byte +0x6
00f767  16                 push ss
00f768  8D8600FF           lea ax,[bp-0x100]
00f76c  50                 push ax
00f76d  FFB6FEFE           push word [bp-0x102]
00f771  0E                 push cs
00f772  E8A5FF             call 0xf71a
00f775  83C406             add sp,byte +0x6
00f778  FF86FEFE           inc word [bp-0x102]
00f77c  83BEFEFE1E         cmp word [bp-0x102],byte +0x1e
00f781  7CC5               jl 0xf748
00f783  8BE5               mov sp,bp
00f785  5D                 pop bp
00f786  CB                 retf
00f787  55                 push bp
00f788  8BEC               mov bp,sp
00f78a  81EC0201           sub sp,0x102
00f78e  C706885F0000       mov word [0x5f88],0x0
00f794  C7068A5F0000       mov word [0x5f8a],0x0
00f79a  B80200             mov ax,0x2
00f79d  50                 push ax
00f79e  33C0               xor ax,ax
00f7a0  50                 push ax
00f7a1  9A44087E0A         call 0xa7e:0x844
00f7a6  83C404             add sp,byte +0x4
00f7a9  0BD0               or dx,ax
00f7ab  744C               jz 0xf7f9
00f7ad  A18C60             mov ax,[0x608c]
00f7b0  3D0400             cmp ax,0x4
00f7b3  7740               ja 0xf7f5
00f7b5  8BD8               mov bx,ax
00f7b7  D1E3               shl bx,1
00f7b9  2EFFA7AE00         jmp [cs:bx+0xae]
00f7be  B800C1             mov ax,0xc100
00f7c1  00CA               add dl,cl
00f7c3  00D3               add bl,dl
00f7c5  00DC               add ah,bl
00f7c7  000EE801           add [0x1e8],cl
00f7cb  07                 pop es
00f7cc  8946FE             mov [bp-0x2],ax
00f7cf  EB26               jmp short 0xf7f7
00f7d1  0E                 push cs
00f7d2  E88504             call 0xfc5a
00f7d5  8946FE             mov [bp-0x2],ax
00f7d8  EB1D               jmp short 0xf7f7
00f7da  0E                 push cs
00f7db  E85707             call 0xff35
00f7de  8946FE             mov [bp-0x2],ax
00f7e1  EB14               jmp short 0xf7f7
00f7e3  0E                 push cs
00f7e4  E8A203             call 0xfb89
00f7e7  8946FE             mov [bp-0x2],ax
00f7ea  EB0B               jmp short 0xf7f7
00f7ec  0E                 push cs
00f7ed  E8F304             call 0xfce3
00f7f0  8946FE             mov [bp-0x2],ax
00f7f3  EB02               jmp short 0xf7f7
00f7f5  EB00               jmp short 0xf7f7
00f7f7  EB4A               jmp short 0xf843
00f7f9  A18C60             mov ax,[0x608c]
00f7fc  3D0400             cmp ax,0x4
00f7ff  7740               ja 0xf841
00f801  8BD8               mov bx,ax
00f803  D1E3               shl bx,1
00f805  2EFFA7FA00         jmp [cs:bx+0xfa]
00f80a  0401               add al,0x1
00f80c  0D0116             or ax,0x1601
00f80f  011F               add [bx],bx
00f811  0128               add [bx+si],bp
00f813  010EE8E9           add [0xe9e8],cx
00f817  06                 push es
00f818  8946FE             mov [bp-0x2],ax
00f81b  EB26               jmp short 0xf843
00f81d  0E                 push cs
00f81e  E85304             call 0xfc74
00f821  8946FE             mov [bp-0x2],ax
00f824  EB1D               jmp short 0xf843
00f826  0E                 push cs
00f827  E82907             call 0xff53
00f82a  8946FE             mov [bp-0x2],ax
00f82d  EB14               jmp short 0xf843
00f82f  0E                 push cs
00f830  E86603             call 0xfb99
00f833  8946FE             mov [bp-0x2],ax
00f836  EB0B               jmp short 0xf843
00f838  0E                 push cs
00f839  E8E605             call 0xfe22
00f83c  8946FE             mov [bp-0x2],ax
00f83f  EB02               jmp short 0xf843
00f841  EB00               jmp short 0xf843
00f843  8B46FE             mov ax,[bp-0x2]
00f846  8B5E06             mov bx,[bp+0x6]
00f849  D1E3               shl bx,1
00f84b  8987005A           mov [bx+0x5a00],ax
00f84f  A1885F             mov ax,[0x5f88]
00f852  8B5E06             mov bx,[bp+0x6]
00f855  D1E3               shl bx,1
00f857  89878C5F           mov [bx+0x5f8c],ax
00f85b  A18A5F             mov ax,[0x5f8a]
00f85e  8B5E06             mov bx,[bp+0x6]
00f861  D1E3               shl bx,1
00f863  8987C85F           mov [bx+0x5fc8],ax
00f867  A1CA60             mov ax,[0x60ca]
00f86a  8B5E06             mov bx,[bp+0x6]
00f86d  D1E3               shl bx,1
00f86f  89874460           mov [bx+0x6044],ax
00f873  A14060             mov ax,[0x6040]
00f876  8B5E06             mov bx,[bp+0x6]
00f879  D1E3               shl bx,1
00f87b  89870460           mov [bx+0x6004],ax
00f87f  16                 push ss
00f880  8D86FEFE           lea ax,[bp-0x102]
00f884  50                 push ax
00f885  FF7606             push word [bp+0x6]
00f888  9AE60C710F         call 0xf71:0xce6
00f88d  83C406             add sp,byte +0x6
00f890  16                 push ss
00f891  8D86FEFE           lea ax,[bp-0x102]
00f895  50                 push ax
00f896  FF7606             push word [bp+0x6]
00f899  0E                 push cs
00f89a  E87DFE             call 0xf71a
00f89d  83C406             add sp,byte +0x6
00f8a0  8BE5               mov sp,bp
00f8a2  5D                 pop bp
00f8a3  CB                 retf
00f8a4  55                 push bp
00f8a5  8BEC               mov bp,sp
00f8a7  83EC06             sub sp,byte +0x6
00f8aa  C7069860FFFF       mov word [0x6098],0xffff
00f8b0  C706C0600000       mov word [0x60c0],0x0
00f8b6  C706B8600100       mov word [0x60b8],0x1
00f8bc  C746FA0100         mov word [bp-0x6],0x1
00f8c1  EB3A               jmp short 0xf8fd
00f8c3  8B46FA             mov ax,[bp-0x6]
00f8c6  D1E0               shl ax,1
00f8c8  C41ED460           les bx,[0x60d4]
00f8cc  03D8               add bx,ax
00f8ce  268B07             mov ax,[es:bx]
00f8d1  8946FE             mov [bp-0x2],ax
00f8d4  A16A5A             mov ax,[0x5a6a]
00f8d7  3B46FE             cmp ax,[bp-0x2]
00f8da  7C0D               jl 0xf8e9
00f8dc  8B46FA             mov ax,[bp-0x6]
00f8df  A3C060             mov [0x60c0],ax
00f8e2  8B46FA             mov ax,[bp-0x6]
00f8e5  48                 dec ax
00f8e6  A39860             mov [0x6098],ax
00f8e9  8B46FE             mov ax,[bp-0x2]
00f8ec  3B06745A           cmp ax,[0x5a74]
00f8f0  7F06               jg 0xf8f8
00f8f2  FF06B860           inc word [0x60b8]
00f8f6  EB02               jmp short 0xf8fa
00f8f8  EB09               jmp short 0xf903
00f8fa  FF46FA             inc word [bp-0x6]
00f8fd  837EFA2E           cmp word [bp-0x6],byte +0x2e
00f901  7CC0               jl 0xf8c3
00f903  A1665A             mov ax,[0x5a66]
00f906  A3BC60             mov [0x60bc],ax
00f909  A1705A             mov ax,[0x5a70]
00f90c  A3BE60             mov [0x60be],ax
00f90f  A17A5A             mov ax,[0x5a7a]
00f912  A3AC61             mov [0x61ac],ax
00f915  A1BC60             mov ax,[0x60bc]
00f918  48                 dec ax
00f919  A39E60             mov [0x609e],ax
00f91c  A1685A             mov ax,[0x5a68]
00f91f  A3D060             mov [0x60d0],ax
00f922  A1725A             mov ax,[0x5a72]
00f925  A3D260             mov [0x60d2],ax
00f928  A1D060             mov ax,[0x60d0]
00f92b  48                 dec ax
00f92c  A38E60             mov [0x608e],ax
00f92f  A16C5A             mov ax,[0x5a6c]
00f932  A3A861             mov [0x61a8],ax
00f935  A1765A             mov ax,[0x5a76]
00f938  A3AA61             mov [0x61aa],ax
00f93b  A1A861             mov ax,[0x61a8]
00f93e  48                 dec ax
00f93f  A3CE60             mov [0x60ce],ax
00f942  A16E5A             mov ax,[0x5a6e]
00f945  A3AE61             mov [0x61ae],ax
00f948  A1785A             mov ax,[0x5a78]
00f94b  A3B061             mov [0x61b0],ax
00f94e  A1AE61             mov ax,[0x61ae]
00f951  48                 dec ax
00f952  A3A461             mov [0x61a4],ax
00f955  C746FA0000         mov word [bp-0x6],0x0
00f95a  EB15               jmp short 0xf971
00f95c  8B5EFA             mov bx,[bp-0x6]
00f95f  8A87605A           mov al,[bx+0x5a60]
00f963  B400               mov ah,0x0
00f965  8B5EFA             mov bx,[bp-0x6]
00f968  D1E3               shl bx,1
00f96a  8987E460           mov [bx+0x60e4],ax
00f96e  FF46FA             inc word [bp-0x6]
00f971  837EFA06           cmp word [bp-0x6],byte +0x6
00f975  7CE5               jl 0xf95c
00f977  C7069A600000       mov word [0x609a],0x0
00f97d  C746FC0000         mov word [bp-0x4],0x0
00f982  C746FA0000         mov word [bp-0x6],0x0
00f987  EB20               jmp short 0xf9a9
00f989  8B5EFA             mov bx,[bp-0x6]
00f98c  80BF5A5A00         cmp byte [bx+0x5a5a],0x0
00f991  7413               jz 0xf9a6
00f993  8B46FA             mov ax,[bp-0x6]
00f996  8B5EFC             mov bx,[bp-0x4]
00f999  D1E3               shl bx,1
00f99b  89878060           mov [bx+0x6080],ax
00f99f  FF46FC             inc word [bp-0x4]
00f9a2  FF069A60           inc word [0x609a]
00f9a6  FF46FA             inc word [bp-0x6]
00f9a9  837EFA05           cmp word [bp-0x6],byte +0x5
00f9ad  7CDA               jl 0xf989
00f9af  C706BA600000       mov word [0x60ba],0x0
00f9b5  C746FC0000         mov word [bp-0x4],0x0
00f9ba  C746FA0000         mov word [bp-0x6],0x0
00f9bf  EB20               jmp short 0xf9e1
00f9c1  8B5EFA             mov bx,[bp-0x6]
00f9c4  80BF7C5A00         cmp byte [bx+0x5a7c],0x0
00f9c9  7413               jz 0xf9de
00f9cb  8B46FA             mov ax,[bp-0x6]
00f9ce  8B5EFC             mov bx,[bp-0x4]
00f9d1  D1E3               shl bx,1
00f9d3  89879060           mov [bx+0x6090],ax
00f9d7  FF46FC             inc word [bp-0x4]
00f9da  FF06BA60           inc word [0x60ba]
00f9de  FF46FA             inc word [bp-0x6]
00f9e1  837EFA04           cmp word [bp-0x6],byte +0x4
00f9e5  7CDA               jl 0xf9c1
00f9e7  C706D8600000       mov word [0x60d8],0x0
00f9ed  C746FC0000         mov word [bp-0x4],0x0
00f9f2  C746FA0000         mov word [bp-0x6],0x0
00f9f7  EB20               jmp short 0xfa19
00f9f9  8B5EFA             mov bx,[bp-0x6]
00f9fc  80BF805A00         cmp byte [bx+0x5a80],0x0
00fa01  7413               jz 0xfa16
00fa03  8B46FA             mov ax,[bp-0x6]
00fa06  8B5EFC             mov bx,[bp-0x4]
00fa09  D1E3               shl bx,1
00fa0b  8987C260           mov [bx+0x60c2],ax
00fa0f  FF46FC             inc word [bp-0x4]
00fa12  FF06D860           inc word [0x60d8]
00fa16  FF46FA             inc word [bp-0x6]
00fa19  837EFA04           cmp word [bp-0x6],byte +0x4
00fa1d  7CDA               jl 0xf9f9
00fa1f  8BE5               mov sp,bp
00fa21  5D                 pop bp
00fa22  CB                 retf
00fa23  55                 push bp
00fa24  8BEC               mov bp,sp
00fa26  83EC04             sub sp,byte +0x4
00fa29  833EE46000         cmp word [0x60e4],byte +0x0
00fa2e  7415               jz 0xfa45
00fa30  FF069E60           inc word [0x609e]
00fa34  A19E60             mov ax,[0x609e]
00fa37  3B06BE60           cmp ax,[0x60be]
00fa3b  7E06               jng 0xfa43
00fa3d  A1BC60             mov ax,[0x60bc]
00fa40  A39E60             mov [0x609e],ax
00fa43  EB07               jmp short 0xfa4c
00fa45  0E                 push cs
00fa46  E84808             call 0x10291
00fa49  A39E60             mov [0x609e],ax
00fa4c  833EE66000         cmp word [0x60e6],byte +0x0
00fa51  7415               jz 0xfa68
00fa53  FF068E60           inc word [0x608e]
00fa57  A18E60             mov ax,[0x608e]
00fa5a  3B06D260           cmp ax,[0x60d2]
00fa5e  7E06               jng 0xfa66
00fa60  A1D060             mov ax,[0x60d0]
00fa63  A38E60             mov [0x608e],ax
00fa66  EB07               jmp short 0xfa6f
00fa68  0E                 push cs
00fa69  E89D07             call 0x10209
00fa6c  A38E60             mov [0x608e],ax
00fa6f  833EEA6000         cmp word [0x60ea],byte +0x0
00fa74  7415               jz 0xfa8b
00fa76  FF06CE60           inc word [0x60ce]
00fa7a  A1CE60             mov ax,[0x60ce]
00fa7d  3B06AA61           cmp ax,[0x61aa]
00fa81  7E06               jng 0xfa89
00fa83  A1A861             mov ax,[0x61a8]
00fa86  A3CE60             mov [0x60ce],ax
00fa89  EB07               jmp short 0xfa92
00fa8b  0E                 push cs
00fa8c  E83607             call 0x101c5
00fa8f  A3CE60             mov [0x60ce],ax
00fa92  833EEC6000         cmp word [0x60ec],byte +0x0
00fa97  7415               jz 0xfaae
00fa99  FF06A461           inc word [0x61a4]
00fa9d  A1A461             mov ax,[0x61a4]
00faa0  3B06B061           cmp ax,[0x61b0]
00faa4  7E06               jng 0xfaac
00faa6  A1AE61             mov ax,[0x61ae]
00faa9  A3A461             mov [0x61a4],ax
00faac  EB07               jmp short 0xfab5
00faae  0E                 push cs
00faaf  E89B07             call 0x1024d
00fab2  A3A461             mov [0x61a4],ax
00fab5  FF069860           inc word [0x6098]
00fab9  A19860             mov ax,[0x6098]
00fabc  3B06B860           cmp ax,[0x60b8]
00fac0  7C04               jl 0xfac6
00fac2  FF0E9860           dec word [0x6098]
00fac6  1E                 push ds
00fac7  B8A060             mov ax,0x60a0
00faca  50                 push ax
00facb  FF368E60           push word [0x608e]
00facf  0E                 push cs
00fad0  E81F06             call 0x100f2
00fad3  83C406             add sp,byte +0x6
00fad6  A3CC60             mov [0x60cc],ax
00fad9  833E426005         cmp word [0x6042],byte +0x5
00fade  7407               jz 0xfae7
00fae0  803E6C5900         cmp byte [0x596c],0x0
00fae5  7429               jz 0xfb10
00fae7  FF369A60           push word [0x609a]
00faeb  33C0               xor ax,ax
00faed  50                 push ax
00faee  9A44087E0A         call 0xa7e:0x844
00faf3  83C404             add sp,byte +0x4
00faf6  8BD8               mov bx,ax
00faf8  D1E3               shl bx,1
00fafa  8B878060           mov ax,[bx+0x6080]
00fafe  A38C60             mov [0x608c],ax
00fb01  803E6C5900         cmp byte [0x596c],0x0
00fb06  7406               jz 0xfb0e
00fb08  A18C60             mov ax,[0x608c]
00fb0b  A34260             mov [0x6042],ax
00fb0e  EB06               jmp short 0xfb16
00fb10  A14260             mov ax,[0x6042]
00fb13  A38C60             mov [0x608c],ax
00fb16  833E8C6004         cmp word [0x608c],byte +0x4
00fb1b  750F               jnz 0xfb2c
00fb1d  833EA46101         cmp word [0x61a4],byte +0x1
00fb22  7508               jnz 0xfb2c
00fb24  C70640600200       mov word [0x6040],0x2
00fb2a  EB12               jmp short 0xfb3e
00fb2c  B80300             mov ax,0x3
00fb2f  50                 push ax
00fb30  33C0               xor ax,ax
00fb32  50                 push ax
00fb33  9A44087E0A         call 0xa7e:0x844
00fb38  83C404             add sp,byte +0x4
00fb3b  A34060             mov [0x6040],ax
00fb3e  A18C60             mov ax,[0x608c]
00fb41  A3A85A             mov [0x5aa8],ax
00fb44  833E8C6004         cmp word [0x608c],byte +0x4
00fb49  7507               jnz 0xfb52
00fb4b  A14060             mov ax,[0x6040]
00fb4e  0106A85A           add [0x5aa8],ax
00fb52  C746FE0000         mov word [bp-0x2],0x0
00fb57  C746FC0000         mov word [bp-0x4],0x0
00fb5c  EB1B               jmp short 0xfb79
00fb5e  FF76FC             push word [bp-0x4]
00fb61  0E                 push cs
00fb62  E822FC             call 0xf787
00fb65  44                 inc sp
00fb66  44                 inc sp
00fb67  8B5EFC             mov bx,[bp-0x4]
00fb6a  D1E3               shl bx,1
00fb6c  83BF005A00         cmp word [bx+0x5a00],byte +0x0
00fb71  7E03               jng 0xfb76
00fb73  FF46FE             inc word [bp-0x2]
00fb76  FF46FC             inc word [bp-0x4]
00fb79  837EFC1E           cmp word [bp-0x4],byte +0x1e
00fb7d  7CDF               jl 0xfb5e
00fb7f  837EFE02           cmp word [bp-0x2],byte +0x2
00fb83  7CCD               jl 0xfb52
00fb85  8BE5               mov sp,bp
00fb87  5D                 pop bp
00fb88  CB                 retf
00fb89  FF36CE60           push word [0x60ce]
00fb8d  0E                 push cs
00fb8e  E84004             call 0xffd1
00fb91  44                 inc sp
00fb92  44                 inc sp
00fb93  A1CE60             mov ax,[0x60ce]
00fb96  EB00               jmp short 0xfb98
00fb98  CB                 retf
00fb99  55                 push bp
00fb9a  8BEC               mov bp,sp
00fb9c  83EC04             sub sp,byte +0x4
00fb9f  833ECE6001         cmp word [0x60ce],byte +0x1
00fba4  7507               jnz 0xfbad
00fba6  C746FE0100         mov word [bp-0x2],0x1
00fbab  EB12               jmp short 0xfbbf
00fbad  B80200             mov ax,0x2
00fbb0  50                 push ax
00fbb1  33C0               xor ax,ax
00fbb3  50                 push ax
00fbb4  9A44087E0A         call 0xa7e:0x844
00fbb9  83C404             add sp,byte +0x4
00fbbc  8946FE             mov [bp-0x2],ax
00fbbf  8B46FE             mov ax,[bp-0x2]
00fbc2  0BC0               or ax,ax
00fbc4  7408               jz 0xfbce
00fbc6  3D0100             cmp ax,0x1
00fbc9  745A               jz 0xfc25
00fbcb  E97700             jmp 0xfc45
00fbce  833ECE600B         cmp word [0x60ce],byte +0xb
00fbd3  7D2E               jnl 0xfc03
00fbd5  833ECE6004         cmp word [0x60ce],byte +0x4
00fbda  7E05               jng 0xfbe1
00fbdc  B80400             mov ax,0x4
00fbdf  EB03               jmp short 0xfbe4
00fbe1  A1CE60             mov ax,[0x60ce]
00fbe4  8946FE             mov [bp-0x2],ax
00fbe7  8B46FE             mov ax,[bp-0x2]
00fbea  48                 dec ax
00fbeb  50                 push ax
00fbec  33C0               xor ax,ax
00fbee  50                 push ax
00fbef  9A44087E0A         call 0xa7e:0x844
00fbf4  83C404             add sp,byte +0x4
00fbf7  8B16CE60           mov dx,[0x60ce]
00fbfb  2BD0               sub dx,ax
00fbfd  4A                 dec dx
00fbfe  8956FC             mov [bp-0x4],dx
00fc01  EB20               jmp short 0xfc23
00fc03  B80500             mov ax,0x5
00fc06  50                 push ax
00fc07  33C0               xor ax,ax
00fc09  50                 push ax
00fc0a  9A44087E0A         call 0xa7e:0x844
00fc0f  83C404             add sp,byte +0x4
00fc12  8BD8               mov bx,ax
00fc14  D1E3               shl bx,1
00fc16  8B872E12           mov ax,[bx+0x122e]
00fc1a  8B16CE60           mov dx,[0x60ce]
00fc1e  2BD0               sub dx,ax
00fc20  8956FC             mov [bp-0x4],dx
00fc23  EB20               jmp short 0xfc45
00fc25  B80500             mov ax,0x5
00fc28  50                 push ax
00fc29  33C0               xor ax,ax
00fc2b  50                 push ax
00fc2c  9A44087E0A         call 0xa7e:0x844
00fc31  83C404             add sp,byte +0x4
00fc34  8BD8               mov bx,ax
00fc36  D1E3               shl bx,1
00fc38  8B872E12           mov ax,[bx+0x122e]
00fc3c  0306CE60           add ax,[0x60ce]
00fc40  8946FC             mov [bp-0x4],ax
00fc43  EB00               jmp short 0xfc45
00fc45  FF76FC             push word [bp-0x4]
00fc48  0E                 push cs
00fc49  E88503             call 0xffd1
00fc4c  44                 inc sp
00fc4d  44                 inc sp
00fc4e  33C0               xor ax,ax
00fc50  2B46FC             sub ax,[bp-0x4]
00fc53  48                 dec ax
00fc54  EB00               jmp short 0xfc56
00fc56  8BE5               mov sp,bp
00fc58  5D                 pop bp
00fc59  CB                 retf
00fc5a  FF36CC60           push word [0x60cc]
00fc5e  33C0               xor ax,ax
00fc60  50                 push ax
00fc61  9A44087E0A         call 0xa7e:0x844
00fc66  83C404             add sp,byte +0x4
00fc69  8BD8               mov bx,ax
00fc6b  D1E3               shl bx,1
00fc6d  8B87A060           mov ax,[bx+0x60a0]
00fc71  EB00               jmp short 0xfc73
00fc73  CB                 retf
00fc74  55                 push bp
00fc75  8BEC               mov bp,sp
00fc77  83EC08             sub sp,byte +0x8
00fc7a  A1CC60             mov ax,[0x60cc]
00fc7d  48                 dec ax
00fc7e  50                 push ax
00fc7f  33C0               xor ax,ax
00fc81  50                 push ax
00fc82  9A44087E0A         call 0xa7e:0x844
00fc87  83C404             add sp,byte +0x4
00fc8a  8946F8             mov [bp-0x8],ax
00fc8d  8B5EF8             mov bx,[bp-0x8]
00fc90  D1E3               shl bx,1
00fc92  8B87A060           mov ax,[bx+0x60a0]
00fc96  8B5EF8             mov bx,[bp-0x8]
00fc99  43                 inc bx
00fc9a  D1E3               shl bx,1
00fc9c  2B87A060           sub ax,[bx+0x60a0]
00fca0  48                 dec ax
00fca1  8946FC             mov [bp-0x4],ax
00fca4  837EFC00           cmp word [bp-0x4],byte +0x0
00fca8  7E13               jng 0xfcbd
00fcaa  FF76FC             push word [bp-0x4]
00fcad  33C0               xor ax,ax
00fcaf  50                 push ax
00fcb0  9A44087E0A         call 0xa7e:0x844
00fcb5  83C404             add sp,byte +0x4
00fcb8  8946FA             mov [bp-0x6],ax
00fcbb  EB05               jmp short 0xfcc2
00fcbd  C746FAFFFF         mov word [bp-0x6],0xffff
00fcc2  837EFA00           cmp word [bp-0x6],byte +0x0
00fcc6  7CB2               jl 0xfc7a
00fcc8  8B5EF8             mov bx,[bp-0x8]
00fccb  D1E3               shl bx,1
00fccd  8B87A060           mov ax,[bx+0x60a0]
00fcd1  2B46FA             sub ax,[bp-0x6]
00fcd4  48                 dec ax
00fcd5  8946FE             mov [bp-0x2],ax
00fcd8  8B46FE             mov ax,[bp-0x2]
00fcdb  F7D8               neg ax
00fcdd  EB00               jmp short 0xfcdf
00fcdf  8BE5               mov sp,bp
00fce1  5D                 pop bp
00fce2  CB                 retf
00fce3  55                 push bp
00fce4  8BEC               mov bp,sp
00fce6  83EC04             sub sp,byte +0x4
00fce9  A14060             mov ax,[0x6040]
00fcec  0BC0               or ax,ax
00fcee  7410               jz 0xfd00
00fcf0  3D0100             cmp ax,0x1
00fcf3  7464               jz 0xfd59
00fcf5  3D0200             cmp ax,0x2
00fcf8  7503               jnz 0xfcfd
00fcfa  E9F200             jmp 0xfdef
00fcfd  E91001             jmp 0xfe10
00fd00  833EA4610B         cmp word [0x61a4],byte +0xb
00fd05  7D2E               jnl 0xfd35
00fd07  833EA46104         cmp word [0x61a4],byte +0x4
00fd0c  7E05               jng 0xfd13
00fd0e  B80400             mov ax,0x4
00fd11  EB03               jmp short 0xfd16
00fd13  A1A461             mov ax,[0x61a4]
00fd16  8946FE             mov [bp-0x2],ax
00fd19  8B46FE             mov ax,[bp-0x2]
00fd1c  48                 dec ax
00fd1d  50                 push ax
00fd1e  33C0               xor ax,ax
00fd20  50                 push ax
00fd21  9A44087E0A         call 0xa7e:0x844
00fd26  83C404             add sp,byte +0x4
00fd29  8B16A461           mov dx,[0x61a4]
00fd2d  2BD0               sub dx,ax
00fd2f  4A                 dec dx
00fd30  8956FC             mov [bp-0x4],dx
00fd33  EB21               jmp short 0xfd56
00fd35  B80500             mov ax,0x5
00fd38  50                 push ax
00fd39  33C0               xor ax,ax
00fd3b  50                 push ax
00fd3c  9A44087E0A         call 0xa7e:0x844
00fd41  83C404             add sp,byte +0x4
00fd44  8BD8               mov bx,ax
00fd46  43                 inc bx
00fd47  D1E3               shl bx,1
00fd49  8B873812           mov ax,[bx+0x1238]
00fd4d  8B16A461           mov dx,[0x61a4]
00fd51  2BD0               sub dx,ax
00fd53  8956FC             mov [bp-0x4],dx
00fd56  E9B700             jmp 0xfe10
00fd59  B80200             mov ax,0x2
00fd5c  50                 push ax
00fd5d  33C0               xor ax,ax
00fd5f  50                 push ax
00fd60  9A44087E0A         call 0xa7e:0x844
00fd65  83C404             add sp,byte +0x4
00fd68  0BC0               or ax,ax
00fd6a  7408               jz 0xfd74
00fd6c  3D0100             cmp ax,0x1
00fd6f  745B               jz 0xfdcc
00fd71  E97900             jmp 0xfded
00fd74  833EA4610B         cmp word [0x61a4],byte +0xb
00fd79  7D2E               jnl 0xfda9
00fd7b  833EA46104         cmp word [0x61a4],byte +0x4
00fd80  7E05               jng 0xfd87
00fd82  B80400             mov ax,0x4
00fd85  EB03               jmp short 0xfd8a
00fd87  A1A461             mov ax,[0x61a4]
00fd8a  8946FE             mov [bp-0x2],ax
00fd8d  8B46FE             mov ax,[bp-0x2]
00fd90  48                 dec ax
00fd91  50                 push ax
00fd92  33C0               xor ax,ax
00fd94  50                 push ax
00fd95  9A44087E0A         call 0xa7e:0x844
00fd9a  83C404             add sp,byte +0x4
00fd9d  40                 inc ax
00fd9e  8B16A461           mov dx,[0x61a4]
00fda2  2BD0               sub dx,ax
00fda4  8956FC             mov [bp-0x4],dx
00fda7  EB21               jmp short 0xfdca
00fda9  B80500             mov ax,0x5
00fdac  50                 push ax
00fdad  33C0               xor ax,ax
00fdaf  50                 push ax
00fdb0  9A44087E0A         call 0xa7e:0x844
00fdb5  83C404             add sp,byte +0x4
00fdb8  8BD8               mov bx,ax
00fdba  43                 inc bx
00fdbb  D1E3               shl bx,1
00fdbd  8B873812           mov ax,[bx+0x1238]
00fdc1  8B16A461           mov dx,[0x61a4]
00fdc5  2BD0               sub dx,ax
00fdc7  8956FC             mov [bp-0x4],dx
00fdca  EB21               jmp short 0xfded
00fdcc  B80500             mov ax,0x5
00fdcf  50                 push ax
00fdd0  33C0               xor ax,ax
00fdd2  50                 push ax
00fdd3  9A44087E0A         call 0xa7e:0x844
00fdd8  83C404             add sp,byte +0x4
00fddb  8BD8               mov bx,ax
00fddd  43                 inc bx
00fdde  D1E3               shl bx,1
00fde0  8B873812           mov ax,[bx+0x1238]
00fde4  0306A461           add ax,[0x61a4]
00fde8  8946FC             mov [bp-0x4],ax
00fdeb  EB00               jmp short 0xfded
00fded  EB21               jmp short 0xfe10
00fdef  B80500             mov ax,0x5
00fdf2  50                 push ax
00fdf3  33C0               xor ax,ax
00fdf5  50                 push ax
00fdf6  9A44087E0A         call 0xa7e:0x844
00fdfb  83C404             add sp,byte +0x4
00fdfe  8BD8               mov bx,ax
00fe00  43                 inc bx
00fe01  D1E3               shl bx,1
00fe03  8B873812           mov ax,[bx+0x1238]
00fe07  0306A461           add ax,[0x61a4]
00fe0b  8946FC             mov [bp-0x4],ax
00fe0e  EB00               jmp short 0xfe10
00fe10  FF76FC             push word [bp-0x4]
00fe13  0E                 push cs
00fe14  E8BE04             call 0x102d5
00fe17  44                 inc sp
00fe18  44                 inc sp
00fe19  B80100             mov ax,0x1
00fe1c  EB00               jmp short 0xfe1e
00fe1e  8BE5               mov sp,bp
00fe20  5D                 pop bp
00fe21  CB                 retf
00fe22  55                 push bp
00fe23  8BEC               mov bp,sp
00fe25  83EC04             sub sp,byte +0x4
00fe28  A14060             mov ax,[0x6040]
00fe2b  0BC0               or ax,ax
00fe2d  740D               jz 0xfe3c
00fe2f  3D0100             cmp ax,0x1
00fe32  7428               jz 0xfe5c
00fe34  3D0200             cmp ax,0x2
00fe37  742B               jz 0xfe64
00fe39  E97C00             jmp 0xfeb8
00fe3c  B80600             mov ax,0x6
00fe3f  50                 push ax
00fe40  33C0               xor ax,ax
00fe42  50                 push ax
00fe43  9A44087E0A         call 0xa7e:0x844
00fe48  83C404             add sp,byte +0x4
00fe4b  8BD8               mov bx,ax
00fe4d  D1E3               shl bx,1
00fe4f  8B873812           mov ax,[bx+0x1238]
00fe53  0306A461           add ax,[0x61a4]
00fe57  8946FC             mov [bp-0x4],ax
00fe5a  EB5C               jmp short 0xfeb8
00fe5c  A1A461             mov ax,[0x61a4]
00fe5f  8946FC             mov [bp-0x4],ax
00fe62  EB54               jmp short 0xfeb8
00fe64  833EA4610B         cmp word [0x61a4],byte +0xb
00fe69  7D2B               jnl 0xfe96
00fe6b  833EA46104         cmp word [0x61a4],byte +0x4
00fe70  7E05               jng 0xfe77
00fe72  B80400             mov ax,0x4
00fe75  EB03               jmp short 0xfe7a
00fe77  A1A461             mov ax,[0x61a4]
00fe7a  8946FE             mov [bp-0x2],ax
00fe7d  FF76FE             push word [bp-0x2]
00fe80  33C0               xor ax,ax
00fe82  50                 push ax
00fe83  9A44087E0A         call 0xa7e:0x844
00fe88  83C404             add sp,byte +0x4
00fe8b  8B16A461           mov dx,[0x61a4]
00fe8f  2BD0               sub dx,ax
00fe91  8956FC             mov [bp-0x4],dx
00fe94  EB20               jmp short 0xfeb6
00fe96  B80600             mov ax,0x6
00fe99  50                 push ax
00fe9a  33C0               xor ax,ax
00fe9c  50                 push ax
00fe9d  9A44087E0A         call 0xa7e:0x844
00fea2  83C404             add sp,byte +0x4
00fea5  8BD8               mov bx,ax
00fea7  D1E3               shl bx,1
00fea9  8B873812           mov ax,[bx+0x1238]
00fead  8B16A461           mov dx,[0x61a4]
00feb1  2BD0               sub dx,ax
00feb3  8956FC             mov [bp-0x4],dx
00feb6  EB00               jmp short 0xfeb8
00feb8  FF76FC             push word [bp-0x4]
00febb  0E                 push cs
00febc  E81604             call 0x102d5
00febf  44                 inc sp
00fec0  44                 inc sp
00fec1  33C0               xor ax,ax
00fec3  2B46FC             sub ax,[bp-0x4]
00fec6  48                 dec ax
00fec7  EB00               jmp short 0xfec9
00fec9  8BE5               mov sp,bp
00fecb  5D                 pop bp
00fecc  CB                 retf
00fecd  55                 push bp
00fece  8BEC               mov bp,sp
00fed0  83EC02             sub sp,byte +0x2
00fed3  FF36AC61           push word [0x61ac]
00fed7  33C0               xor ax,ax
00fed9  50                 push ax
00feda  9A44087E0A         call 0xa7e:0x844
00fedf  83C404             add sp,byte +0x4
00fee2  050100             add ax,0x1
00fee5  83D200             adc dx,byte +0x0
00fee8  52                 push dx
00fee9  50                 push ax
00feea  A19E60             mov ax,[0x609e]
00feed  99                 cwd
00feee  5B                 pop bx
00feef  59                 pop cx
00fef0  9A08240000         call 0x0:0x2408
00fef5  8946FE             mov [bp-0x2],ax
00fef8  8B46FE             mov ax,[bp-0x2]
00fefb  EB00               jmp short 0xfefd
00fefd  8BE5               mov sp,bp
00feff  5D                 pop bp
00ff00  CB                 retf
00ff01  55                 push bp
00ff02  8BEC               mov bp,sp
00ff04  83EC02             sub sp,byte +0x2
00ff07  A19E60             mov ax,[0x609e]
00ff0a  F726AC61           mul word [0x61ac]
00ff0e  50                 push ax
00ff0f  33C0               xor ax,ax
00ff11  50                 push ax
00ff12  9A44087E0A         call 0xa7e:0x844
00ff17  83C404             add sp,byte +0x4
00ff1a  40                 inc ax
00ff1b  8946FE             mov [bp-0x2],ax
00ff1e  8B46FE             mov ax,[bp-0x2]
00ff21  99                 cwd
00ff22  F73E9E60           idiv word [0x609e]
00ff26  0BD2               or dx,dx
00ff28  74DD               jz 0xff07
00ff2a  8B46FE             mov ax,[bp-0x2]
00ff2d  F7D8               neg ax
00ff2f  EB00               jmp short 0xff31
00ff31  8BE5               mov sp,bp
00ff33  5D                 pop bp
00ff34  CB                 retf
00ff35  A19860             mov ax,[0x6098]
00ff38  40                 inc ax
00ff39  50                 push ax
00ff3a  33C0               xor ax,ax
00ff3c  50                 push ax
00ff3d  9A44087E0A         call 0xa7e:0x844
00ff42  83C404             add sp,byte +0x4
00ff45  D1E0               shl ax,1
00ff47  C41ED460           les bx,[0x60d4]
00ff4b  03D8               add bx,ax
00ff4d  268B07             mov ax,[es:bx]
00ff50  EB00               jmp short 0xff52
00ff52  CB                 retf
00ff53  55                 push bp
00ff54  8BEC               mov bp,sp
00ff56  83EC04             sub sp,byte +0x4
00ff59  833E986003         cmp word [0x6098],byte +0x3
00ff5e  7D3A               jnl 0xff9a
00ff60  833E986002         cmp word [0x6098],byte +0x2
00ff65  7D07               jnl 0xff6e
00ff67  C746FE0100         mov word [bp-0x2],0x1
00ff6c  EB2A               jmp short 0xff98
00ff6e  B80200             mov ax,0x2
00ff71  50                 push ax
00ff72  33C0               xor ax,ax
00ff74  50                 push ax
00ff75  9A44087E0A         call 0xa7e:0x844
00ff7a  83C404             add sp,byte +0x4
00ff7d  0BC0               or ax,ax
00ff7f  7407               jz 0xff88
00ff81  3D0100             cmp ax,0x1
00ff84  7409               jz 0xff8f
00ff86  EB0E               jmp short 0xff96
00ff88  C746FE0100         mov word [bp-0x2],0x1
00ff8d  EB09               jmp short 0xff98
00ff8f  C746FE0400         mov word [bp-0x2],0x4
00ff94  EB02               jmp short 0xff98
00ff96  EB00               jmp short 0xff98
00ff98  EB2C               jmp short 0xffc6
00ff9a  A19860             mov ax,[0x6098]
00ff9d  48                 dec ax
00ff9e  50                 push ax
00ff9f  33C0               xor ax,ax
00ffa1  50                 push ax
00ffa2  9A44087E0A         call 0xa7e:0x844
00ffa7  83C404             add sp,byte +0x4
00ffaa  8946FC             mov [bp-0x4],ax
00ffad  837EFC00           cmp word [bp-0x4],byte +0x0
00ffb1  7507               jnz 0xffba
00ffb3  C746FE0100         mov word [bp-0x2],0x1
00ffb8  EB0C               jmp short 0xffc6
00ffba  FF76FC             push word [bp-0x4]
00ffbd  0E                 push cs
00ffbe  E89001             call 0x10151
00ffc1  44                 inc sp
00ffc2  44                 inc sp
00ffc3  8946FE             mov [bp-0x2],ax
00ffc6  8B46FE             mov ax,[bp-0x2]
00ffc9  F7D8               neg ax
00ffcb  EB00               jmp short 0xffcd
00ffcd  8BE5               mov sp,bp
00ffcf  5D                 pop bp
00ffd0  CB                 retf
00ffd1  55                 push bp
00ffd2  8BEC               mov bp,sp
00ffd4  83EC02             sub sp,byte +0x2
00ffd7  FF36BA60           push word [0x60ba]
00ffdb  33C0               xor ax,ax
00ffdd  50                 push ax
00ffde  9A44087E0A         call 0xa7e:0x844
00ffe3  83C404             add sp,byte +0x4
00ffe6  8BD8               mov bx,ax
00ffe8  D1E3               shl bx,1
00ffea  8B879060           mov ax,[bx+0x6090]
00ffee  A3CA60             mov [0x60ca],ax
00fff1  A1CA60             mov ax,[0x60ca]
00fff4  3D0300             cmp ax,0x3
00fff7  7603               jna 0xfffc
00fff9  E9F000             jmp 0x100ec
00fffc  8BD8               mov bx,ax
00fffe  D1E3               shl bx,1
010000  2EFFA7F508         jmp [cs:bx+0x8f5]
010005  FD                 std
010006  083F               or [bx],bh
010008  095E09             or [bp+0x9],bx
01000b  A7                 cmpsw
01000c  09837E06           or [bp+di+0x67e],ax
010010  097E05             or [bp+0x5],di
010013  B80900             mov ax,0x9
010016  EB03               jmp short 0x1b
010018  8B4606             mov ax,[bp+0x6]
01001b  8946FE             mov [bp-0x2],ax
01001e  8B46FE             mov ax,[bp-0x2]
010021  40                 inc ax
010022  50                 push ax
010023  33C0               xor ax,ax
010025  50                 push ax
010026  9A44087E0A         call 0xa7e:0x844
01002b  83C404             add sp,byte +0x4
01002e  A3885F             mov [0x5f88],ax
010031  8B4606             mov ax,[bp+0x6]
010034  2B06885F           sub ax,[0x5f88]
010038  A38A5F             mov [0x5f8a],ax
01003b  1E                 push ds
01003c  B88A5F             mov ax,0x5f8a
01003f  50                 push ax
010040  1E                 push ds
010041  B8885F             mov ax,0x5f88
010044  50                 push ax
010045  0E                 push cs
010046  E8E804             call 0x10531
010049  83C408             add sp,byte +0x8
01004c  E99F00             jmp 0x100ee
01004f  B80A00             mov ax,0xa
010052  50                 push ax
010053  33C0               xor ax,ax
010055  50                 push ax
010056  9A44087E0A         call 0xa7e:0x844
01005b  83C404             add sp,byte +0x4
01005e  A38A5F             mov [0x5f8a],ax
010061  8B4606             mov ax,[bp+0x6]
010064  03068A5F           add ax,[0x5f8a]
010068  A3885F             mov [0x5f88],ax
01006b  E98000             jmp 0x100ee
01006e  1E                 push ds
01006f  B8A060             mov ax,0x60a0
010072  50                 push ax
010073  FF7606             push word [bp+0x6]
010076  0E                 push cs
010077  E87800             call 0x100f2
01007a  83C406             add sp,byte +0x6
01007d  8946FE             mov [bp-0x2],ax
010080  FF76FE             push word [bp-0x2]
010083  33C0               xor ax,ax
010085  50                 push ax
010086  9A44087E0A         call 0xa7e:0x844
01008b  83C404             add sp,byte +0x4
01008e  8BD8               mov bx,ax
010090  D1E3               shl bx,1
010092  8B87A060           mov ax,[bx+0x60a0]
010096  A3885F             mov [0x5f88],ax
010099  8B4606             mov ax,[bp+0x6]
01009c  99                 cwd
01009d  F73E885F           idiv word [0x5f88]
0100a1  A38A5F             mov [0x5f8a],ax
0100a4  1E                 push ds
0100a5  B88A5F             mov ax,0x5f8a
0100a8  50                 push ax
0100a9  1E                 push ds
0100aa  B8885F             mov ax,0x5f88
0100ad  50                 push ax
0100ae  0E                 push cs
0100af  E87F04             call 0x10531
0100b2  83C408             add sp,byte +0x8
0100b5  EB37               jmp short 0xee
0100b7  B86400             mov ax,0x64
0100ba  99                 cwd
0100bb  F77E06             idiv word [bp+0x6]
0100be  A38A5F             mov [0x5f8a],ax
0100c1  833E8A5F09         cmp word [0x5f8a],byte +0x9
0100c6  7E05               jng 0x100cd
0100c8  B80900             mov ax,0x9
0100cb  EB03               jmp short 0xd0
0100cd  A18A5F             mov ax,[0x5f8a]
0100d0  50                 push ax
0100d1  33C0               xor ax,ax
0100d3  50                 push ax
0100d4  9A44087E0A         call 0xa7e:0x844
0100d9  83C404             add sp,byte +0x4
0100dc  40                 inc ax
0100dd  A38A5F             mov [0x5f8a],ax
0100e0  8B4606             mov ax,[bp+0x6]
0100e3  F7268A5F           mul word [0x5f8a]
0100e7  A3885F             mov [0x5f88],ax
0100ea  EB02               jmp short 0xee
0100ec  EB00               jmp short 0xee
0100ee  8BE5               mov sp,bp
0100f0  5D                 pop bp
0100f1  CB                 retf
0100f2  55                 push bp
0100f3  8BEC               mov bp,sp
0100f5  83EC04             sub sp,byte +0x4
0100f8  8B4606             mov ax,[bp+0x6]
0100fb  C45E08             les bx,[bp+0x8]
0100fe  268907             mov [es:bx],ax
010101  C746FE0100         mov word [bp-0x2],0x1
010106  8B4606             mov ax,[bp+0x6]
010109  48                 dec ax
01010a  8946FC             mov [bp-0x4],ax
01010d  EB21               jmp short 0x130
01010f  8B4606             mov ax,[bp+0x6]
010112  99                 cwd
010113  F77EFC             idiv word [bp-0x4]
010116  0BD2               or dx,dx
010118  7513               jnz 0x1012d
01011a  8B46FC             mov ax,[bp-0x4]
01011d  8B56FE             mov dx,[bp-0x2]
010120  D1E2               shl dx,1
010122  C45E08             les bx,[bp+0x8]
010125  03DA               add bx,dx
010127  268907             mov [es:bx],ax
01012a  FF46FE             inc word [bp-0x2]
01012d  FF4EFC             dec word [bp-0x4]
010130  837EFC01           cmp word [bp-0x4],byte +0x1
010134  7FD9               jg 0x1010f
010136  8B46FE             mov ax,[bp-0x2]
010139  D1E0               shl ax,1
01013b  C45E08             les bx,[bp+0x8]
01013e  03D8               add bx,ax
010140  26C7070100         mov word [es:bx],0x1
010145  FF46FE             inc word [bp-0x2]
010148  8B46FE             mov ax,[bp-0x2]
01014b  EB00               jmp short 0x14d
01014d  8BE5               mov sp,bp
01014f  5D                 pop bp
010150  CB                 retf
010151  55                 push bp
010152  8BEC               mov bp,sp
010154  83EC08             sub sp,byte +0x8
010157  FF4606             inc word [bp+0x6]
01015a  8B4606             mov ax,[bp+0x6]
01015d  48                 dec ax
01015e  8946FA             mov [bp-0x6],ax
010161  8B4606             mov ax,[bp+0x6]
010164  40                 inc ax
010165  8946FC             mov [bp-0x4],ax
010168  8B46FA             mov ax,[bp-0x6]
01016b  D1E0               shl ax,1
01016d  C41ED460           les bx,[0x60d4]
010171  03D8               add bx,ax
010173  268B07             mov ax,[es:bx]
010176  40                 inc ax
010177  8946FE             mov [bp-0x2],ax
01017a  8B46FC             mov ax,[bp-0x4]
01017d  D1E0               shl ax,1
01017f  C41ED460           les bx,[0x60d4]
010183  03D8               add bx,ax
010185  268B07             mov ax,[es:bx]
010188  8B56FA             mov dx,[bp-0x6]
01018b  D1E2               shl dx,1
01018d  C41ED460           les bx,[0x60d4]
010191  03DA               add bx,dx
010193  262B07             sub ax,[es:bx]
010196  48                 dec ax
010197  50                 push ax
010198  33C0               xor ax,ax
01019a  50                 push ax
01019b  9A44087E0A         call 0xa7e:0x844
0101a0  83C404             add sp,byte +0x4
0101a3  0346FE             add ax,[bp-0x2]
0101a6  8946F8             mov [bp-0x8],ax
0101a9  8B4606             mov ax,[bp+0x6]
0101ac  D1E0               shl ax,1
0101ae  C41ED460           les bx,[0x60d4]
0101b2  03D8               add bx,ax
0101b4  268B07             mov ax,[es:bx]
0101b7  3B46F8             cmp ax,[bp-0x8]
0101ba  74BE               jz 0x1017a
0101bc  8B46F8             mov ax,[bp-0x8]
0101bf  EB00               jmp short 0x1c1
0101c1  8BE5               mov sp,bp
0101c3  5D                 pop bp
0101c4  CB                 retf
0101c5  55                 push bp
0101c6  8BEC               mov bp,sp
0101c8  83EC02             sub sp,byte +0x2
0101cb  A1A861             mov ax,[0x61a8]
0101ce  3B06AA61           cmp ax,[0x61aa]
0101d2  7426               jz 0x101fa
0101d4  A1AA61             mov ax,[0x61aa]
0101d7  2B06A861           sub ax,[0x61a8]
0101db  40                 inc ax
0101dc  50                 push ax
0101dd  33C0               xor ax,ax
0101df  50                 push ax
0101e0  9A44087E0A         call 0xa7e:0x844
0101e5  83C404             add sp,byte +0x4
0101e8  0306A861           add ax,[0x61a8]
0101ec  8946FE             mov [bp-0x2],ax
0101ef  8B46FE             mov ax,[bp-0x2]
0101f2  3B06CE60           cmp ax,[0x60ce]
0101f6  74DC               jz 0x101d4
0101f8  EB06               jmp short 0x200
0101fa  A1A861             mov ax,[0x61a8]
0101fd  8946FE             mov [bp-0x2],ax
010200  8B46FE             mov ax,[bp-0x2]
010203  EB00               jmp short 0x205
010205  8BE5               mov sp,bp
010207  5D                 pop bp
010208  CB                 retf
010209  55                 push bp
01020a  8BEC               mov bp,sp
01020c  83EC02             sub sp,byte +0x2
01020f  A1D060             mov ax,[0x60d0]
010212  3B06D260           cmp ax,[0x60d2]
010216  7426               jz 0x1023e
010218  A1D260             mov ax,[0x60d2]
01021b  2B06D060           sub ax,[0x60d0]
01021f  40                 inc ax
010220  50                 push ax
010221  33C0               xor ax,ax
010223  50                 push ax
010224  9A44087E0A         call 0xa7e:0x844
010229  83C404             add sp,byte +0x4
01022c  0306D060           add ax,[0x60d0]
010230  8946FE             mov [bp-0x2],ax
010233  8B46FE             mov ax,[bp-0x2]
010236  3B068E60           cmp ax,[0x608e]
01023a  74DC               jz 0x10218
01023c  EB06               jmp short 0x244
01023e  A1D060             mov ax,[0x60d0]
010241  8946FE             mov [bp-0x2],ax
010244  8B46FE             mov ax,[bp-0x2]
010247  EB00               jmp short 0x249
010249  8BE5               mov sp,bp
01024b  5D                 pop bp
01024c  CB                 retf
01024d  55                 push bp
01024e  8BEC               mov bp,sp
010250  83EC02             sub sp,byte +0x2
010253  A1AE61             mov ax,[0x61ae]
010256  3B06B061           cmp ax,[0x61b0]
01025a  7426               jz 0x10282
01025c  A1B061             mov ax,[0x61b0]
01025f  2B06AE61           sub ax,[0x61ae]
010263  40                 inc ax
010264  50                 push ax
010265  33C0               xor ax,ax
010267  50                 push ax
010268  9A44087E0A         call 0xa7e:0x844
01026d  83C404             add sp,byte +0x4
010270  0306AE61           add ax,[0x61ae]
010274  8946FE             mov [bp-0x2],ax
010277  8B46FE             mov ax,[bp-0x2]
01027a  3B06A461           cmp ax,[0x61a4]
01027e  74DC               jz 0x1025c
010280  EB06               jmp short 0x288
010282  A1AE61             mov ax,[0x61ae]
010285  8946FE             mov [bp-0x2],ax
010288  8B46FE             mov ax,[bp-0x2]
01028b  EB00               jmp short 0x28d
01028d  8BE5               mov sp,bp
01028f  5D                 pop bp
010290  CB                 retf
010291  55                 push bp
010292  8BEC               mov bp,sp
010294  83EC02             sub sp,byte +0x2
010297  A1BC60             mov ax,[0x60bc]
01029a  3B06BE60           cmp ax,[0x60be]
01029e  7426               jz 0x102c6
0102a0  A1BE60             mov ax,[0x60be]
0102a3  2B06BC60           sub ax,[0x60bc]
0102a7  40                 inc ax
0102a8  50                 push ax
0102a9  33C0               xor ax,ax
0102ab  50                 push ax
0102ac  9A44087E0A         call 0xa7e:0x844
0102b1  83C404             add sp,byte +0x4
0102b4  0306BC60           add ax,[0x60bc]
0102b8  8946FE             mov [bp-0x2],ax
0102bb  8B46FE             mov ax,[bp-0x2]
0102be  3B069E60           cmp ax,[0x609e]
0102c2  74DC               jz 0x102a0
0102c4  EB06               jmp short 0x2cc
0102c6  A1BC60             mov ax,[0x60bc]
0102c9  8946FE             mov [bp-0x2],ax
0102cc  8B46FE             mov ax,[bp-0x2]
0102cf  EB00               jmp short 0x2d1
0102d1  8BE5               mov sp,bp
0102d3  5D                 pop bp
0102d4  CB                 retf
0102d5  55                 push bp
0102d6  8BEC               mov bp,sp
0102d8  83EC02             sub sp,byte +0x2
0102db  FF36D860           push word [0x60d8]
0102df  33C0               xor ax,ax
0102e1  50                 push ax
0102e2  9A44087E0A         call 0xa7e:0x844
0102e7  83C404             add sp,byte +0x4
0102ea  8BD8               mov bx,ax
0102ec  D1E3               shl bx,1
0102ee  8B87C260           mov ax,[bx+0x60c2]
0102f2  A3CA60             mov [0x60ca],ax
0102f5  A1CA60             mov ax,[0x60ca]
0102f8  3D0300             cmp ax,0x3
0102fb  7603               jna 0x10300
0102fd  E9F000             jmp 0x103f0
010300  8BD8               mov bx,ax
010302  D1E3               shl bx,1
010304  2EFFA7F90B         jmp [cs:bx+0xbf9]
010309  010C               add [si],cx
01030b  43                 inc bx
01030c  0C62               or al,0x62
01030e  0CAB               or al,0xab
010310  0C83               or al,0x83
010312  7E06               jng 0x1031a
010314  097E05             or [bp+0x5],di
010317  B80900             mov ax,0x9
01031a  EB03               jmp short 0x31f
01031c  8B4606             mov ax,[bp+0x6]
01031f  8946FE             mov [bp-0x2],ax
010322  8B46FE             mov ax,[bp-0x2]
010325  40                 inc ax
010326  50                 push ax
010327  33C0               xor ax,ax
010329  50                 push ax
01032a  9A44087E0A         call 0xa7e:0x844
01032f  83C404             add sp,byte +0x4
010332  A3885F             mov [0x5f88],ax
010335  8B4606             mov ax,[bp+0x6]
010338  2B06885F           sub ax,[0x5f88]
01033c  A38A5F             mov [0x5f8a],ax
01033f  1E                 push ds
010340  B88A5F             mov ax,0x5f8a
010343  50                 push ax
010344  1E                 push ds
010345  B8885F             mov ax,0x5f88
010348  50                 push ax
010349  0E                 push cs
01034a  E8E401             call 0x10531
01034d  83C408             add sp,byte +0x8
010350  E99F00             jmp 0x103f2
010353  B80A00             mov ax,0xa
010356  50                 push ax
010357  33C0               xor ax,ax
010359  50                 push ax
01035a  9A44087E0A         call 0xa7e:0x844
01035f  83C404             add sp,byte +0x4
010362  A38A5F             mov [0x5f8a],ax
010365  8B4606             mov ax,[bp+0x6]
010368  03068A5F           add ax,[0x5f8a]
01036c  A3885F             mov [0x5f88],ax
01036f  E98000             jmp 0x103f2
010372  1E                 push ds
010373  B8A060             mov ax,0x60a0
010376  50                 push ax
010377  FF7606             push word [bp+0x6]
01037a  0E                 push cs
01037b  E874FD             call 0x100f2
01037e  83C406             add sp,byte +0x6
010381  8946FE             mov [bp-0x2],ax
010384  FF76FE             push word [bp-0x2]
010387  33C0               xor ax,ax
010389  50                 push ax
01038a  9A44087E0A         call 0xa7e:0x844
01038f  83C404             add sp,byte +0x4
010392  8BD8               mov bx,ax
010394  D1E3               shl bx,1
010396  8B87A060           mov ax,[bx+0x60a0]
01039a  A3885F             mov [0x5f88],ax
01039d  8B4606             mov ax,[bp+0x6]
0103a0  99                 cwd
0103a1  F73E885F           idiv word [0x5f88]
0103a5  A38A5F             mov [0x5f8a],ax
0103a8  1E                 push ds
0103a9  B88A5F             mov ax,0x5f8a
0103ac  50                 push ax
0103ad  1E                 push ds
0103ae  B8885F             mov ax,0x5f88
0103b1  50                 push ax
0103b2  0E                 push cs
0103b3  E87B01             call 0x10531
0103b6  83C408             add sp,byte +0x8
0103b9  EB37               jmp short 0x3f2
0103bb  B86400             mov ax,0x64
0103be  99                 cwd
0103bf  F77E06             idiv word [bp+0x6]
0103c2  A38A5F             mov [0x5f8a],ax
0103c5  833E8A5F09         cmp word [0x5f8a],byte +0x9
0103ca  7E05               jng 0x103d1
0103cc  B80900             mov ax,0x9
0103cf  EB03               jmp short 0x3d4
0103d1  A18A5F             mov ax,[0x5f8a]
0103d4  50                 push ax
0103d5  33C0               xor ax,ax
0103d7  50                 push ax
0103d8  9A44087E0A         call 0xa7e:0x844
0103dd  83C404             add sp,byte +0x4
0103e0  40                 inc ax
0103e1  A38A5F             mov [0x5f8a],ax
0103e4  8B4606             mov ax,[bp+0x6]
0103e7  F7268A5F           mul word [0x5f8a]
0103eb  A3885F             mov [0x5f88],ax
0103ee  EB02               jmp short 0x3f2
0103f0  EB00               jmp short 0x3f2
0103f2  8BE5               mov sp,bp
0103f4  5D                 pop bp
0103f5  CB                 retf
0103f6  55                 push bp
0103f7  8BEC               mov bp,sp
0103f9  81EC0201           sub sp,0x102
0103fd  8B5E06             mov bx,[bp+0x6]
010400  D1E3               shl bx,1
010402  8B87005A           mov ax,[bx+0x5a00]
010406  8986FEFE           mov [bp-0x102],ax
01040a  83BEFEFE00         cmp word [bp-0x102],byte +0x0
01040f  7D0A               jnl 0x1041b
010411  8B86FEFE           mov ax,[bp-0x102]
010415  F7D8               neg ax
010417  8986FEFE           mov [bp-0x102],ax
01041b  A18C60             mov ax,[0x608c]
01041e  3D0400             cmp ax,0x4
010421  7603               jna 0x10426
010423  E90501             jmp 0x1052b
010426  8BD8               mov bx,ax
010428  D1E3               shl bx,1
01042a  2EFFA71F0D         jmp [cs:bx+0xd1f]
01042f  290D               sub [di],cx
010431  290D               sub [di],cx
010433  290D               sub [di],cx
010435  41                 inc cx
010436  0DAE0D             or ax,0xdae
010439  FF760A             push word [bp+0xa]
01043c  FF7608             push word [bp+0x8]
01043f  8B86FEFE           mov ax,[bp-0x102]
010443  99                 cwd
010444  52                 push dx
010445  50                 push ax
010446  9AA2067E0A         call 0xa7e:0x6a2
01044b  83C408             add sp,byte +0x8
01044e  E9DC00             jmp 0x1052d
010451  FF760A             push word [bp+0xa]
010454  FF7608             push word [bp+0x8]
010457  8B5E06             mov bx,[bp+0x6]
01045a  D1E3               shl bx,1
01045c  8B878C5F           mov ax,[bx+0x5f8c]
010460  99                 cwd
010461  52                 push dx
010462  50                 push ax
010463  9AA2067E0A         call 0xa7e:0x6a2
010468  83C408             add sp,byte +0x8
01046b  8B5E06             mov bx,[bp+0x6]
01046e  D1E3               shl bx,1
010470  8B9F4460           mov bx,[bx+0x6044]
010474  D1E3               shl bx,1
010476  D1E3               shl bx,1
010478  FFB71412           push word [bx+0x1214]
01047c  FFB71212           push word [bx+0x1212]
010480  FF760A             push word [bp+0xa]
010483  FF7608             push word [bp+0x8]
010486  9A0A00F524         call 0x24f5:0xa
01048b  83C408             add sp,byte +0x8
01048e  16                 push ss
01048f  8D8600FF           lea ax,[bp-0x100]
010493  50                 push ax
010494  8B5E06             mov bx,[bp+0x6]
010497  D1E3               shl bx,1
010499  8B87C85F           mov ax,[bx+0x5fc8]
01049d  99                 cwd
01049e  52                 push dx
01049f  50                 push ax
0104a0  9AA2067E0A         call 0xa7e:0x6a2
0104a5  83C408             add sp,byte +0x8
0104a8  16                 push ss
0104a9  8D8600FF           lea ax,[bp-0x100]
0104ad  50                 push ax
0104ae  FF760A             push word [bp+0xa]
0104b1  FF7608             push word [bp+0x8]
0104b4  9A0A00F524         call 0x24f5:0xa
0104b9  83C408             add sp,byte +0x8
0104bc  EB6F               jmp short 0x52d
0104be  FF760A             push word [bp+0xa]
0104c1  FF7608             push word [bp+0x8]
0104c4  8B5E06             mov bx,[bp+0x6]
0104c7  D1E3               shl bx,1
0104c9  8B878C5F           mov ax,[bx+0x5f8c]
0104cd  99                 cwd
0104ce  52                 push dx
0104cf  50                 push ax
0104d0  9AA2067E0A         call 0xa7e:0x6a2
0104d5  83C408             add sp,byte +0x8
0104d8  8B5E06             mov bx,[bp+0x6]
0104db  D1E3               shl bx,1
0104dd  8B9F4460           mov bx,[bx+0x6044]
0104e1  D1E3               shl bx,1
0104e3  D1E3               shl bx,1
0104e5  FFB71412           push word [bx+0x1214]
0104e9  FFB71212           push word [bx+0x1212]
0104ed  FF760A             push word [bp+0xa]
0104f0  FF7608             push word [bp+0x8]
0104f3  9A0A00F524         call 0x24f5:0xa
0104f8  83C408             add sp,byte +0x8
0104fb  16                 push ss
0104fc  8D8600FF           lea ax,[bp-0x100]
010500  50                 push ax
010501  8B5E06             mov bx,[bp+0x6]
010504  D1E3               shl bx,1
010506  8B87C85F           mov ax,[bx+0x5fc8]
01050a  99                 cwd
01050b  52                 push dx
01050c  50                 push ax
01050d  9AA2067E0A         call 0xa7e:0x6a2
010512  83C408             add sp,byte +0x8
010515  16                 push ss
010516  8D8600FF           lea ax,[bp-0x100]
01051a  50                 push ax
01051b  FF760A             push word [bp+0xa]
01051e  FF7608             push word [bp+0x8]
010521  9A0A00F524         call 0x24f5:0xa
010526  83C408             add sp,byte +0x8
010529  EB02               jmp short 0x52d
01052b  EB00               jmp short 0x52d
01052d  8BE5               mov sp,bp
01052f  5D                 pop bp
010530  CB                 retf
010531  55                 push bp
010532  8BEC               mov bp,sp
010534  83EC02             sub sp,byte +0x2
010537  B80200             mov ax,0x2
01053a  50                 push ax
01053b  33C0               xor ax,ax
01053d  50                 push ax
01053e  9A44087E0A         call 0xa7e:0x844
010543  83C404             add sp,byte +0x4
010546  0BD0               or dx,ax
010548  751E               jnz 0x10568
01054a  C45E06             les bx,[bp+0x6]
01054d  268B07             mov ax,[es:bx]
010550  8946FE             mov [bp-0x2],ax
010553  C45E0A             les bx,[bp+0xa]
010556  268B07             mov ax,[es:bx]
010559  C45E06             les bx,[bp+0x6]
01055c  268907             mov [es:bx],ax
01055f  8B                 db 0x8b
