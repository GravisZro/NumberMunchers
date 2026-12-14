0141e0  8BE5               mov sp,bp
0141e2  5D                 pop bp
0141e3  CB                 retf
0141e4  55                 push bp
0141e5  8BEC               mov bp,sp
0141e7  81EC9800           sub sp,0x98
0141eb  16                 push ss
0141ec  8D866CFF           lea ax,[bp-0x94]
0141f0  50                 push ax
0141f1  1E                 push ds
0141f2  B82A21             mov ax,0x212a
0141f5  50                 push ax
0141f6  B94000             mov cx,0x40
0141f9  9A40260000         call 0x0:0x2640
0141fe  C646BD00           mov byte [bp-0x43],0x0
014202  C646C300           mov byte [bp-0x3d],0x0
014206  33C0               xor ax,ax
014208  50                 push ax
014209  B80100             mov ax,0x1
01420c  50                 push ax
01420d  9A70380000         call 0x0:0x3870
014212  83C404             add sp,byte +0x4
014215  8B4606             mov ax,[bp+0x6]
014218  BA0A00             mov dx,0xa
01421b  F7E2               mul dx
01421d  8BD8               mov bx,ax
01421f  81C3EA1F           add bx,0x1fea
014223  8CD8               mov ax,ds
014225  8EC0               mov es,ax
014227  268B4702           mov ax,[es:bx+0x2]
01422b  89866AFF           mov [bp-0x96],ax
01422f  8B4606             mov ax,[bp+0x6]
014232  BA0A00             mov dx,0xa
014235  F7E2               mul dx
014237  8BD8               mov bx,ax
014239  81C3EA1F           add bx,0x1fea
01423d  8CD8               mov ax,ds
01423f  8EC0               mov es,ax
014241  268B4704           mov ax,[es:bx+0x4]
014245  898668FF           mov [bp-0x98],ax
014249  1E                 push ds
01424a  B8D223             mov ax,0x23d2
01424d  50                 push ax
01424e  16                 push ss
01424f  8D46C4             lea ax,[bp-0x3c]
014252  50                 push ax
014253  9A0900FE24         call 0x24fe:0x9
014258  83C408             add sp,byte +0x8
01425b  8B5E06             mov bx,[bp+0x6]
01425e  D1E3               shl bx,1
014260  D1E3               shl bx,1
014262  FFB7D204           push word [bx+0x4d2]
014266  FFB7D004           push word [bx+0x4d0]
01426a  16                 push ss
01426b  8D46C4             lea ax,[bp-0x3c]
01426e  50                 push ax
01426f  9A0A00F524         call 0x24f5:0xa
014274  83C408             add sp,byte +0x8
014277  16                 push ss
014278  8D46C4             lea ax,[bp-0x3c]
01427b  50                 push ax
01427c  9AE30A7E0A         call 0xa7e:0xae3
014281  83C404             add sp,byte +0x4
014284  1E                 push ds
014285  B8DD20             mov ax,0x20dd
014288  50                 push ax
014289  9A58067E0A         call 0xa7e:0x658
01428e  83C404             add sp,byte +0x4
014291  B82900             mov ax,0x29
014294  50                 push ax
014295  B80500             mov ax,0x5
014298  50                 push ax
014299  9A85360000         call 0x0:0x3685
01429e  83C404             add sp,byte +0x4
0142a1  1E                 push ds
0142a2  B8E023             mov ax,0x23e0
0142a5  50                 push ax
0142a6  9ADF008B13         call 0x138b:0xdf
0142ab  83C404             add sp,byte +0x4
0142ae  16                 push ss
0142af  8D46F6             lea ax,[bp-0xa]
0142b2  50                 push ax
0142b3  8B5E06             mov bx,[bp+0x6]
0142b6  D1E3               shl bx,1
0142b8  D1E3               shl bx,1
0142ba  81C32620           add bx,0x2026
0142be  8CD8               mov ax,ds
0142c0  8EC0               mov es,ax
0142c2  26FF37             push word [es:bx]
0142c5  9A82067E0A         call 0xa7e:0x682
0142ca  83C406             add sp,byte +0x6
0142cd  52                 push dx
0142ce  50                 push ax
0142cf  9ADF008B13         call 0x138b:0xdf
0142d4  83C404             add sp,byte +0x4
0142d7  1E                 push ds
0142d8  B8F223             mov ax,0x23f2
0142db  50                 push ax
0142dc  9ADF008B13         call 0x138b:0xdf
0142e1  83C404             add sp,byte +0x4
0142e4  16                 push ss
0142e5  8D46FC             lea ax,[bp-0x4]
0142e8  50                 push ax
0142e9  8B5E06             mov bx,[bp+0x6]
0142ec  D1E3               shl bx,1
0142ee  D1E3               shl bx,1
0142f0  81C32620           add bx,0x2026
0142f4  8CD8               mov ax,ds
0142f6  8EC0               mov es,ax
0142f8  26FF7702           push word [es:bx+0x2]
0142fc  9A82067E0A         call 0xa7e:0x682
014301  83C406             add sp,byte +0x6
014304  52                 push dx
014305  50                 push ax
014306  9ADF008B13         call 0x138b:0xdf
01430b  83C404             add sp,byte +0x4
01430e  16                 push ss
01430f  8D46FC             lea ax,[bp-0x4]
014312  50                 push ax
014313  9A0C00F924         call 0x24f9:0xc
014318  83C404             add sp,byte +0x4
01431b  8946FA             mov [bp-0x6],ax
01431e  B84100             mov ax,0x41
014321  50                 push ax
014322  B80500             mov ax,0x5
014325  50                 push ax
014326  9A85360000         call 0x0:0x3685
01432b  83C404             add sp,byte +0x4
01432e  1E                 push ds
01432f  B8F623             mov ax,0x23f6
014332  50                 push ax
014333  9ADF008B13         call 0x138b:0xdf
014338  83C404             add sp,byte +0x4
01433b  B84100             mov ax,0x41
01433e  50                 push ax
01433f  B8C500             mov ax,0xc5
014342  50                 push ax
014343  9A85360000         call 0x0:0x3685
014348  83C404             add sp,byte +0x4
01434b  16                 push ss
01434c  8D46F6             lea ax,[bp-0xa]
01434f  50                 push ax
014350  FFB66AFF           push word [bp-0x96]
014354  9A82067E0A         call 0xa7e:0x682
014359  83C406             add sp,byte +0x6
01435c  52                 push dx
01435d  50                 push ax
01435e  9ADF008B13         call 0x138b:0xdf
014363  83C404             add sp,byte +0x4
014366  B85100             mov ax,0x51
014369  50                 push ax
01436a  B80500             mov ax,0x5
01436d  50                 push ax
01436e  9A85360000         call 0x0:0x3685
014373  83C404             add sp,byte +0x4
014376  1E                 push ds
014377  B80B24             mov ax,0x240b
01437a  50                 push ax
01437b  9ADF008B13         call 0x138b:0xdf
014380  83C404             add sp,byte +0x4
014383  9A0B007E0A         call 0xa7e:0xb
014388  BA5100             mov dx,0x51
01438b  2BD0               sub dx,ax
01438d  8956B4             mov [bp-0x4c],dx
014390  C746B6C000         mov word [bp-0x4a],0xc0
014395  FF36AC5A           push word [0x5aac]
014399  FF76FA             push word [bp-0x6]
01439c  16                 push ss
01439d  8D46C0             lea ax,[bp-0x40]
0143a0  50                 push ax
0143a1  33C0               xor ax,ax
0143a3  50                 push ax
0143a4  16                 push ss
0143a5  8D46B4             lea ax,[bp-0x4c]
0143a8  50                 push ax
0143a9  9AE3027E0A         call 0xa7e:0x2e3
0143ae  83C40E             add sp,byte +0xe
0143b1  B86900             mov ax,0x69
0143b4  50                 push ax
0143b5  B80500             mov ax,0x5
0143b8  50                 push ax
0143b9  9A85360000         call 0x0:0x3685
0143be  83C404             add sp,byte +0x4
0143c1  1E                 push ds
0143c2  B82224             mov ax,0x2422
0143c5  50                 push ax
0143c6  9ADF008B13         call 0x138b:0xdf
0143cb  83C404             add sp,byte +0x4
0143ce  B86900             mov ax,0x69
0143d1  50                 push ax
0143d2  B8C500             mov ax,0xc5
0143d5  50                 push ax
0143d6  9A85360000         call 0x0:0x3685
0143db  83C404             add sp,byte +0x4
0143de  16                 push ss
0143df  8D46FC             lea ax,[bp-0x4]
0143e2  50                 push ax
0143e3  FFB668FF           push word [bp-0x98]
0143e7  9A82067E0A         call 0xa7e:0x682
0143ec  83C406             add sp,byte +0x6
0143ef  52                 push dx
0143f0  50                 push ax
0143f1  9ADF008B13         call 0x138b:0xdf
0143f6  83C404             add sp,byte +0x4
0143f9  B87900             mov ax,0x79
0143fc  50                 push ax
0143fd  B80500             mov ax,0x5
014400  50                 push ax
014401  9A85360000         call 0x0:0x3685
014406  83C404             add sp,byte +0x4
014409  1E                 push ds
01440a  B83824             mov ax,0x2438
01440d  50                 push ax
01440e  9ADF008B13         call 0x138b:0xdf
014413  83C404             add sp,byte +0x4
014416  9A0B007E0A         call 0xa7e:0xb
01441b  BA7900             mov dx,0x79
01441e  2BD0               sub dx,ax
014420  8956AC             mov [bp-0x54],dx
014423  C746AEC000         mov word [bp-0x52],0xc0
014428  FF36AC5A           push word [0x5aac]
01442c  FF76FA             push word [bp-0x6]
01442f  16                 push ss
014430  8D46BE             lea ax,[bp-0x42]
014433  50                 push ax
014434  33C0               xor ax,ax
014436  50                 push ax
014437  16                 push ss
014438  8D46AC             lea ax,[bp-0x54]
01443b  50                 push ax
01443c  9AE3027E0A         call 0xa7e:0x2e3
014441  83C40E             add sp,byte +0xe
014444  E90001             jmp 0x14547
014447  FF76FA             push word [bp-0x6]
01444a  8B5E06             mov bx,[bp+0x6]
01444d  D1E3               shl bx,1
01444f  D1E3               shl bx,1
014451  81C32620           add bx,0x2026
014455  8CD8               mov ax,ds
014457  8EC0               mov es,ax
014459  26FF7702           push word [es:bx+0x2]
01445d  8B5E06             mov bx,[bp+0x6]
014460  D1E3               shl bx,1
014462  D1E3               shl bx,1
014464  81C32620           add bx,0x2026
014468  8CD8               mov ax,ds
01446a  8EC0               mov es,ax
01446c  26FF37             push word [es:bx]
01446f  16                 push ss
014470  8D46F6             lea ax,[bp-0xa]
014473  50                 push ax
014474  16                 push ss
014475  8D46B4             lea ax,[bp-0x4c]
014478  50                 push ax
014479  9AB70D1E14         call 0x141e:0xdb7
01447e  83C40E             add sp,byte +0xe
014481  89866AFF           mov [bp-0x96],ax
014485  3DFFFF             cmp ax,0xffff
014488  7503               jnz 0x1448d
01448a  E9B600             jmp 0x14543
01448d  FF76FA             push word [bp-0x6]
014490  8B5E06             mov bx,[bp+0x6]
014493  D1E3               shl bx,1
014495  D1E3               shl bx,1
014497  81C32620           add bx,0x2026
01449b  8CD8               mov ax,ds
01449d  8EC0               mov es,ax
01449f  26FF7702           push word [es:bx+0x2]
0144a3  8B5E06             mov bx,[bp+0x6]
0144a6  D1E3               shl bx,1
0144a8  D1E3               shl bx,1
0144aa  81C32620           add bx,0x2026
0144ae  8CD8               mov ax,ds
0144b0  8EC0               mov es,ax
0144b2  26FF37             push word [es:bx]
0144b5  16                 push ss
0144b6  8D46FC             lea ax,[bp-0x4]
0144b9  50                 push ax
0144ba  16                 push ss
0144bb  8D46AC             lea ax,[bp-0x54]
0144be  50                 push ax
0144bf  9AB70D1E14         call 0x141e:0xdb7
0144c4  83C40E             add sp,byte +0xe
0144c7  898668FF           mov [bp-0x98],ax
0144cb  3DFFFF             cmp ax,0xffff
0144ce  7473               jz 0x14543
0144d0  8B866AFF           mov ax,[bp-0x96]
0144d4  3B8668FF           cmp ax,[bp-0x98]
0144d8  7F42               jg 0x1451c
0144da  8B866AFF           mov ax,[bp-0x96]
0144de  50                 push ax
0144df  8B4606             mov ax,[bp+0x6]
0144e2  BA0A00             mov dx,0xa
0144e5  F7E2               mul dx
0144e7  8BD8               mov bx,ax
0144e9  81C3EA1F           add bx,0x1fea
0144ed  8CD8               mov ax,ds
0144ef  8EC0               mov es,ax
0144f1  58                 pop ax
0144f2  26894702           mov [es:bx+0x2],ax
0144f6  8B8668FF           mov ax,[bp-0x98]
0144fa  50                 push ax
0144fb  8B4606             mov ax,[bp+0x6]
0144fe  BA0A00             mov dx,0xa
014501  F7E2               mul dx
014503  8BD8               mov bx,ax
014505  81C3EA1F           add bx,0x1fea
014509  8CD8               mov ax,ds
01450b  8EC0               mov es,ax
01450d  58                 pop ax
01450e  26894704           mov [es:bx+0x4],ax
014512  C646C301           mov byte [bp-0x3d],0x1
014516  C646BD01           mov byte [bp-0x43],0x1
01451a  EB25               jmp short 0x4541
01451c  B001               mov al,0x1
01451e  50                 push ax
01451f  16                 push ss
014520  8D866CFF           lea ax,[bp-0x94]
014524  50                 push ax
014525  9A8A077E0A         call 0xa7e:0x78a
01452a  83C406             add sp,byte +0x6
01452d  FF76B0             push word [bp-0x50]
014530  FF76B2             push word [bp-0x4e]
014533  FF76AC             push word [bp-0x54]
014536  FF76AE             push word [bp-0x52]
014539  9A4B007E0A         call 0xa7e:0x4b
01453e  83C408             add sp,byte +0x8
014541  EB04               jmp short 0x4547
014543  C646BD01           mov byte [bp-0x43],0x1
014547  807EBD00           cmp byte [bp-0x43],0x0
01454b  7503               jnz 0x14550
01454d  E9F7FE             jmp 0x14447
014550  FF76BE             push word [bp-0x42]
014553  9A80087E0A         call 0xa7e:0x880
014558  44                 inc sp
014559  44                 inc sp
01455a  FF76C0             push word [bp-0x40]
01455d  9A80087E0A         call 0xa7e:0x880
014562  44                 inc sp
014563  44                 inc sp
014564  8A46C3             mov al,[bp-0x3d]
014567  EB00               jmp short 0x4569
014569  8BE5               mov sp,bp
01456b  5D                 pop bp
01456c  CB                 retf
01456d  55                 push bp
01456e  8BEC               mov bp,sp
014570  83EC04             sub sp,byte +0x4
014573  C746FE0000         mov word [bp-0x2],0x0
014578  C746FC0000         mov word [bp-0x4],0x0
01457d  EB1E               jmp short 0x459d
01457f  8B46FC             mov ax,[bp-0x4]
014582  BA0A00             mov dx,0xa
014585  F7E2               mul dx
014587  8BD8               mov bx,ax
014589  81C3EA1F           add bx,0x1fea
01458d  8CD8               mov ax,ds
01458f  8EC0               mov es,ax
014591  26803F00           cmp byte [es:bx],0x0
014595  7403               jz 0x1459a
014597  FF46FE             inc word [bp-0x2]
01459a  FF46FC             inc word [bp-0x4]
01459d  837EFC05           cmp word [bp-0x4],byte +0x5
0145a1  7CDC               jl 0x1457f
0145a3  8B46FE             mov ax,[bp-0x2]
0145a6  EB00               jmp short 0x45a8
0145a8  8BE5               mov sp,bp
0145aa  5D                 pop bp
0145ab  CB                 retf
0145ac  55                 push bp
0145ad  8BEC               mov bp,sp
0145af  81ECA000           sub sp,0xa0
0145b3  16                 push ss
0145b4  8D8660FF           lea ax,[bp-0xa0]
0145b8  50                 push ax
0145b9  1E                 push ds
0145ba  B86A21             mov ax,0x216a
0145bd  50                 push ax
0145be  B94000             mov cx,0x40
0145c1  9A40260000         call 0x0:0x2640
0145c6  C646A100           mov byte [bp-0x5f],0x0
0145ca  C746A60100         mov word [bp-0x5a],0x1
0145cf  C746A80100         mov word [bp-0x58],0x1
0145d4  C646AB00           mov byte [bp-0x55],0x0
0145d8  C746AC0000         mov word [bp-0x54],0x0
0145dd  16                 push ss
0145de  8D46B0             lea ax,[bp-0x50]
0145e1  50                 push ax
0145e2  1E                 push ds
0145e3  B8AA21             mov ax,0x21aa
0145e6  50                 push ax
0145e7  B90300             mov cx,0x3
0145ea  9A40260000         call 0x0:0x2640
0145ef  16                 push ss
0145f0  8D46E8             lea ax,[bp-0x18]
0145f3  50                 push ax
0145f4  1E                 push ds
0145f5  B8AE21             mov ax,0x21ae
0145f8  50                 push ax
0145f9  B91800             mov cx,0x18
0145fc  9A40260000         call 0x0:0x2640
014601  9A29007E0A         call 0xa7e:0x29
014606  8B4606             mov ax,[bp+0x6]
014609  BA0A00             mov dx,0xa
01460c  F7E2               mul dx
01460e  8BD8               mov bx,ax
014610  81C3EA1F           add bx,0x1fea
014614  8CD8               mov ax,ds
014616  8EC0               mov es,ax
014618  268B4708           mov ax,[es:bx+0x8]
01461c  8946A2             mov [bp-0x5e],ax
01461f  1E                 push ds
014620  B86924             mov ax,0x2469
014623  50                 push ax
014624  16                 push ss
014625  8D46B6             lea ax,[bp-0x4a]
014628  50                 push ax
014629  9A0900FE24         call 0x24fe:0x9
01462e  83C408             add sp,byte +0x8
014631  837E0603           cmp word [bp+0x6],byte +0x3
014635  7517               jnz 0x1464e
014637  FF36DE04           push word [0x4de]
01463b  FF36DC04           push word [0x4dc]
01463f  16                 push ss
014640  8D46B6             lea ax,[bp-0x4a]
014643  50                 push ax
014644  9A0A00F524         call 0x24f5:0xa
014649  83C408             add sp,byte +0x8
01464c  EB15               jmp short 0x4663
01464e  FF36E204           push word [0x4e2]
014652  FF36E004           push word [0x4e0]
014656  16                 push ss
014657  8D46B6             lea ax,[bp-0x4a]
01465a  50                 push ax
01465b  9A0A00F524         call 0x24f5:0xa
014660  83C408             add sp,byte +0x8
014663  16                 push ss
014664  8D46B6             lea ax,[bp-0x4a]
014667  50                 push ax
014668  9AE30A7E0A         call 0xa7e:0xae3
01466d  83C404             add sp,byte +0x4
014670  B82100             mov ax,0x21
014673  50                 push ax
014674  B80500             mov ax,0x5
014677  50                 push ax
014678  9A85360000         call 0x0:0x3685
01467d  83C404             add sp,byte +0x4
014680  1E                 push ds
014681  B87724             mov ax,0x2477
014684  50                 push ax
014685  9ADF008B13         call 0x138b:0xdf
01468a  83C404             add sp,byte +0x4
01468d  B82100             mov ax,0x21
014690  50                 push ax
014691  B8C800             mov ax,0xc8
014694  50                 push ax
014695  9A85360000         call 0x0:0x3685
01469a  83C404             add sp,byte +0x4
01469d  1E                 push ds
01469e  B88124             mov ax,0x2481
0146a1  50                 push ax
0146a2  9ADF008B13         call 0x138b:0xdf
0146a7  83C404             add sp,byte +0x4
0146aa  B83100             mov ax,0x31
0146ad  50                 push ax
0146ae  B80500             mov ax,0x5
0146b1  50                 push ax
0146b2  9A85360000         call 0x0:0x3685
0146b7  83C404             add sp,byte +0x4
0146ba  1E                 push ds
0146bb  B88524             mov ax,0x2485
0146be  50                 push ax
0146bf  9ADF008B13         call 0x138b:0xdf
0146c4  83C404             add sp,byte +0x4
0146c7  B84900             mov ax,0x49
0146ca  50                 push ax
0146cb  B80500             mov ax,0x5
0146ce  50                 push ax
0146cf  9A85360000         call 0x0:0x3685
0146d4  83C404             add sp,byte +0x4
0146d7  1E                 push ds
0146d8  B89424             mov ax,0x2494
0146db  50                 push ax
0146dc  9ADF008B13         call 0x138b:0xdf
0146e1  83C404             add sp,byte +0x4
0146e4  B86100             mov ax,0x61
0146e7  50                 push ax
0146e8  B80500             mov ax,0x5
0146eb  50                 push ax
0146ec  9A85360000         call 0x0:0x3685
0146f1  83C404             add sp,byte +0x4
0146f4  1E                 push ds
0146f5  B8A624             mov ax,0x24a6
0146f8  50                 push ax
0146f9  9ADF008B13         call 0x138b:0xdf
0146fe  83C404             add sp,byte +0x4
014701  B87900             mov ax,0x79
014704  50                 push ax
014705  B80500             mov ax,0x5
014708  50                 push ax
014709  9A85360000         call 0x0:0x3685
01470e  83C404             add sp,byte +0x4
014711  1E                 push ds
014712  B8BB24             mov ax,0x24bb
014715  50                 push ax
014716  9ADF008B13         call 0x138b:0xdf
01471b  83C404             add sp,byte +0x4
01471e  1E                 push ds
01471f  B87E20             mov ax,0x207e
014722  50                 push ax
014723  9A58067E0A         call 0xa7e:0x658
014728  83C404             add sp,byte +0x4
01472b  E95C01             jmp 0x1488a
01472e  C746AE0000         mov word [bp-0x52],0x0
014733  EB56               jmp short 0x478b
014735  8B46A2             mov ax,[bp-0x5e]
014738  BA0100             mov dx,0x1
01473b  8A4EAE             mov cl,[bp-0x52]
01473e  D3E2               shl dx,cl
014740  85D0               test ax,dx
014742  7423               jz 0x14767
014744  1E                 push ds
014745  B8CA24             mov ax,0x24ca
014748  50                 push ax
014749  8B5EAE             mov bx,[bp-0x52]
01474c  43                 inc bx
01474d  D1E3               shl bx,1
01474f  D1E3               shl bx,1
014751  8D46E8             lea ax,[bp-0x18]
014754  03D8               add bx,ax
014756  36FF7702           push word [ss:bx+0x2]
01475a  36FF37             push word [ss:bx]
01475d  9A0900FE24         call 0x24fe:0x9
014762  83C408             add sp,byte +0x8
014765  EB21               jmp short 0x4788
014767  1E                 push ds
014768  B8CF24             mov ax,0x24cf
01476b  50                 push ax
01476c  8B5EAE             mov bx,[bp-0x52]
01476f  43                 inc bx
014770  D1E3               shl bx,1
014772  D1E3               shl bx,1
014774  8D46E8             lea ax,[bp-0x18]
014777  03D8               add bx,ax
014779  36FF7702           push word [ss:bx+0x2]
01477d  36FF37             push word [ss:bx]
014780  9A0900FE24         call 0x24fe:0x9
014785  83C408             add sp,byte +0x8
014788  FF46AE             inc word [bp-0x52]
01478b  837EAE04           cmp word [bp-0x52],byte +0x4
01478f  7CA4               jl 0x14735
014791  FF76A6             push word [bp-0x5a]
014794  1E                 push ds
014795  B81E1A             mov ax,0x1a1e
014798  50                 push ax
014799  16                 push ss
01479a  8D46A5             lea ax,[bp-0x5b]
01479d  50                 push ax
01479e  FF76AC             push word [bp-0x54]
0147a1  16                 push ss
0147a2  8D46E8             lea ax,[bp-0x18]
0147a5  50                 push ax
0147a6  16                 push ss
0147a7  8D46B0             lea ax,[bp-0x50]
0147aa  50                 push ax
0147ab  9ADB0B430D         call 0xd43:0xbdb
0147b0  83C414             add sp,byte +0x14
0147b3  8946A6             mov [bp-0x5a],ax
0147b6  8A46A5             mov al,[bp-0x5b]
0147b9  B400               mov ah,0x0
0147bb  3D2000             cmp ax,0x20
0147be  7503               jnz 0x147c3
0147c0  E98000             jmp 0x14843
0147c3  7F0D               jg 0x147d2
0147c5  3D0D00             cmp ax,0xd
0147c8  7410               jz 0x147da
0147ca  3D1B00             cmp ax,0x1b
0147cd  7464               jz 0x14833
0147cf  E9A400             jmp 0x14876
0147d2  3DFB00             cmp ax,0xfb
0147d5  7462               jz 0x14839
0147d7  E99C00             jmp 0x14876
0147da  837EA200           cmp word [bp-0x5e],byte +0x0
0147de  7440               jz 0x14820
0147e0  8B4606             mov ax,[bp+0x6]
0147e3  BA0A00             mov dx,0xa
0147e6  F7E2               mul dx
0147e8  8BD8               mov bx,ax
0147ea  81C3EA1F           add bx,0x1fea
0147ee  8CD8               mov ax,ds
0147f0  8EC0               mov es,ax
0147f2  268B4708           mov ax,[es:bx+0x8]
0147f6  3B46A2             cmp ax,[bp-0x5e]
0147f9  741F               jz 0x1481a
0147fb  8B46A2             mov ax,[bp-0x5e]
0147fe  50                 push ax
0147ff  8B4606             mov ax,[bp+0x6]
014802  BA0A00             mov dx,0xa
014805  F7E2               mul dx
014807  8BD8               mov bx,ax
014809  81C3EA1F           add bx,0x1fea
01480d  8CD8               mov ax,ds
01480f  8EC0               mov es,ax
014811  58                 pop ax
014812  26894708           mov [es:bx+0x8],ax
014816  C646A101           mov byte [bp-0x5f],0x1
01481a  C646AB01           mov byte [bp-0x55],0x1
01481e  EB11               jmp short 0x4831
014820  B001               mov al,0x1
014822  50                 push ax
014823  16                 push ss
014824  8D8660FF           lea ax,[bp-0xa0]
014828  50                 push ax
014829  9A8A077E0A         call 0xa7e:0x78a
01482e  83C406             add sp,byte +0x6
014831  EB43               jmp short 0x4876
014833  C646AB01           mov byte [bp-0x55],0x1
014837  EB3D               jmp short 0x4876
014839  8B46A6             mov ax,[bp-0x5a]
01483c  3B46A8             cmp ax,[bp-0x58]
01483f  7402               jz 0x14843
014841  EB33               jmp short 0x4876
014843  8B46A6             mov ax,[bp-0x5a]
014846  48                 dec ax
014847  8946B4             mov [bp-0x4c],ax
01484a  8B46A2             mov ax,[bp-0x5e]
01484d  BA0100             mov dx,0x1
014850  8A4EB4             mov cl,[bp-0x4c]
014853  D3E2               shl dx,cl
014855  85D0               test ax,dx
014857  7412               jz 0x1486b
014859  B80100             mov ax,0x1
01485c  8A4EB4             mov cl,[bp-0x4c]
01485f  D3E0               shl ax,cl
014861  BAFFFF             mov dx,0xffff
014864  2BD0               sub dx,ax
014866  2156A2             and [bp-0x5e],dx
014869  EB0B               jmp short 0x4876
01486b  B80100             mov ax,0x1
01486e  8A4EB4             mov cl,[bp-0x4c]
014871  D3E0               shl ax,cl
014873  0946A2             or [bp-0x5e],ax
014876  837EA600           cmp word [bp-0x5a],byte +0x0
01487a  7408               jz 0x14884
01487c  8B46A6             mov ax,[bp-0x5a]
01487f  8946A8             mov [bp-0x58],ax
014882  EB06               jmp short 0x488a
014884  8B46A8             mov ax,[bp-0x58]
014887  8946A6             mov [bp-0x5a],ax
01488a  807EAB00           cmp byte [bp-0x55],0x0
01488e  7503               jnz 0x14893
014890  E99BFE             jmp 0x1472e
014893  8A46A1             mov al,[bp-0x5f]
014896  EB00               jmp short 0x4898
014898  8BE5               mov sp,bp
01489a  5D                 pop bp
01489b  CB                 retf
01489c  55                 push bp
01489d  8BEC               mov bp,sp
01489f  81ECA601           sub sp,0x1a6
0148a3  16                 push ss
0148a4  8D865AFE           lea ax,[bp-0x1a6]
0148a8  50                 push ax
0148a9  1E                 push ds
0148aa  B8C621             mov ax,0x21c6
0148ad  50                 push ax
0148ae  B90A00             mov cx,0xa
0148b1  9A40260000         call 0x0:0x2640
0148b6  16                 push ss
0148b7  8D8664FE           lea ax,[bp-0x19c]
0148bb  50                 push ax
0148bc  1E                 push ds
0148bd  B8D021             mov ax,0x21d0
0148c0  50                 push ax
0148c1  B94400             mov cx,0x44
0148c4  9A40260000         call 0x0:0x2640
0148c9  C686A9FE01         mov byte [bp-0x157],0x1
0148ce  C686AAFE01         mov byte [bp-0x156],0x1
0148d3  C686ABFE00         mov byte [bp-0x155],0x0
0148d8  16                 push ss
0148d9  8D86ACFE           lea ax,[bp-0x154]
0148dd  50                 push ax
0148de  1E                 push ds
0148df  B81822             mov ax,0x2218
0148e2  50                 push ax
0148e3  B90600             mov cx,0x6
0148e6  9A40260000         call 0x0:0x2640
0148eb  C786B2FE8000       mov word [bp-0x14e],0x80
0148f1  C686B4FE00         mov byte [bp-0x14c],0x0
0148f6  C686B5FE00         mov byte [bp-0x14b],0x0
0148fb  9A29007E0A         call 0xa7e:0x29
014900  E9E005             jmp 0x14ee3
014903  80BEA9FE00         cmp byte [bp-0x157],0x0
014908  7503               jnz 0x1490d
01490a  E9DA01             jmp 0x14ae7
01490d  1E                 push ds
01490e  B8D524             mov ax,0x24d5
014911  50                 push ax
014912  9AE30A7E0A         call 0xa7e:0xae3
014917  83C404             add sp,byte +0x4
01491a  FF36AC5A           push word [0x5aac]
01491e  9A0800FF1C         call 0x1cff:0x8
014923  B81900             mov ax,0x19
014926  50                 push ax
014927  B80500             mov ax,0x5
01492a  50                 push ax
01492b  9A85360000         call 0x0:0x3685
014930  83C404             add sp,byte +0x4
014933  1E                 push ds
014934  B8E124             mov ax,0x24e1
014937  50                 push ax
014938  9ADF008B13         call 0x138b:0xdf
01493d  83C404             add sp,byte +0x4
014940  8B1E5E5F           mov bx,[0x5f5e]
014944  43                 inc bx
014945  D1E3               shl bx,1
014947  D1E3               shl bx,1
014949  FFB74020           push word [bx+0x2040]
01494d  FFB73E20           push word [bx+0x203e]
014951  9ADF008B13         call 0x138b:0xdf
014956  83C404             add sp,byte +0x4
014959  B82900             mov ax,0x29
01495c  50                 push ax
01495d  B80500             mov ax,0x5
014960  50                 push ax
014961  9A85360000         call 0x0:0x3685
014966  83C404             add sp,byte +0x4
014969  1E                 push ds
01496a  B8F524             mov ax,0x24f5
01496d  50                 push ax
01496e  9ADF008B13         call 0x138b:0xdf
014973  83C404             add sp,byte +0x4
014976  B82900             mov ax,0x29
014979  50                 push ax
01497a  B86000             mov ax,0x60
01497d  50                 push ax
01497e  9A85360000         call 0x0:0x3685
014983  83C404             add sp,byte +0x4
014986  1E                 push ds
014987  B8FA24             mov ax,0x24fa
01498a  50                 push ax
01498b  9ADF008B13         call 0x138b:0xdf
014990  83C404             add sp,byte +0x4
014993  B82900             mov ax,0x29
014996  50                 push ax
014997  B88000             mov ax,0x80
01499a  50                 push ax
01499b  9A85360000         call 0x0:0x3685
0149a0  83C404             add sp,byte +0x4
0149a3  1E                 push ds
0149a4  B8FF24             mov ax,0x24ff
0149a7  50                 push ax
0149a8  9ADF008B13         call 0x138b:0xdf
0149ad  83C404             add sp,byte +0x4
0149b0  B82900             mov ax,0x29
0149b3  50                 push ax
0149b4  B8C100             mov ax,0xc1
0149b7  50                 push ax
0149b8  9A85360000         call 0x0:0x3685
0149bd  83C404             add sp,byte +0x4
0149c0  1E                 push ds
0149c1  B80725             mov ax,0x2507
0149c4  50                 push ax
0149c5  9ADF008B13         call 0x138b:0xdf
0149ca  83C404             add sp,byte +0x4
0149cd  B82900             mov ax,0x29
0149d0  50                 push ax
0149d1  B80701             mov ax,0x107
0149d4  50                 push ax
0149d5  9A85360000         call 0x0:0x3685
0149da  83C404             add sp,byte +0x4
0149dd  1E                 push ds
0149de  B81125             mov ax,0x2511
0149e1  50                 push ax
0149e2  9ADF008B13         call 0x138b:0xdf
0149e7  83C404             add sp,byte +0x4
0149ea  B83C00             mov ax,0x3c
0149ed  50                 push ax
0149ee  B80500             mov ax,0x5
0149f1  50                 push ax
0149f2  9A85360000         call 0x0:0x3685
0149f7  83C404             add sp,byte +0x4
0149fa  1E                 push ds
0149fb  B81725             mov ax,0x2517
0149fe  50                 push ax
0149ff  9ADF008B13         call 0x138b:0xdf
014a04  83C404             add sp,byte +0x4
014a07  B84C00             mov ax,0x4c
014a0a  50                 push ax
014a0b  B80500             mov ax,0x5
014a0e  50                 push ax
014a0f  9A85360000         call 0x0:0x3685
014a14  83C404             add sp,byte +0x4
014a17  1E                 push ds
014a18  B82125             mov ax,0x2521
014a1b  50                 push ax
014a1c  9ADF008B13         call 0x138b:0xdf
014a21  83C404             add sp,byte +0x4
014a24  B85C00             mov ax,0x5c
014a27  50                 push ax
014a28  B80500             mov ax,0x5
014a2b  50                 push ax
014a2c  9A85360000         call 0x0:0x3685
014a31  83C404             add sp,byte +0x4
014a34  1E                 push ds
014a35  B82925             mov ax,0x2529
014a38  50                 push ax
014a39  9ADF008B13         call 0x138b:0xdf
014a3e  83C404             add sp,byte +0x4
014a41  B86C00             mov ax,0x6c
014a44  50                 push ax
014a45  B80500             mov ax,0x5
014a48  50                 push ax
014a49  9A85360000         call 0x0:0x3685
014a4e  83C404             add sp,byte +0x4
014a51  1E                 push ds
014a52  B83025             mov ax,0x2530
014a55  50                 push ax
014a56  9ADF008B13         call 0x138b:0xdf
014a5b  83C404             add sp,byte +0x4
014a5e  B87C00             mov ax,0x7c
014a61  50                 push ax
014a62  B80500             mov ax,0x5
014a65  50                 push ax
014a66  9A85360000         call 0x0:0x3685
014a6b  83C404             add sp,byte +0x4
014a6e  1E                 push ds
014a6f  B83925             mov ax,0x2539
014a72  50                 push ax
014a73  9ADF008B13         call 0x138b:0xdf
014a78  83C404             add sp,byte +0x4
014a7b  B88C00             mov ax,0x8c
014a7e  50                 push ax
014a7f  B80500             mov ax,0x5
014a82  50                 push ax
014a83  9A85360000         call 0x0:0x3685
014a88  83C404             add sp,byte +0x4
014a8b  1E                 push ds
014a8c  B84425             mov ax,0x2544
014a8f  50                 push ax
014a90  9ADF008B13         call 0x138b:0xdf
014a95  83C404             add sp,byte +0x4
014a98  1E                 push ds
014a99  B87E20             mov ax,0x207e
014a9c  50                 push ax
014a9d  9A58067E0A         call 0xa7e:0x658
014aa2  83C404             add sp,byte +0x4
014aa5  9AEF360000         call 0x0:0x36ef
014aaa  50                 push ax
014aab  9A50077E0A         call 0xa7e:0x750
014ab0  5A                 pop dx
014ab1  2BD0               sub dx,ax
014ab3  52                 push dx
014ab4  9AE0360000         call 0x0:0x36e0
014ab9  50                 push ax
014aba  16                 push ss
014abb  8D865AFE           lea ax,[bp-0x1a6]
014abf  50                 push ax
014ac0  9A240C7E0A         call 0xa7e:0xc24
014ac5  83C404             add sp,byte +0x4
014ac8  5A                 pop dx
014ac9  2BD0               sub dx,ax
014acb  52                 push dx
014acc  9A85360000         call 0x0:0x3685
014ad1  83C404             add sp,byte +0x4
014ad4  16                 push ss
014ad5  8D865AFE           lea ax,[bp-0x1a6]
014ad9  50                 push ax
014ada  9ADF008B13         call 0x138b:0xdf
014adf  83C404             add sp,byte +0x4
014ae2  C686A9FE00         mov byte [bp-0x157],0x0
014ae7  80BEAAFE00         cmp byte [bp-0x156],0x0
014aec  7503               jnz 0x14af1
014aee  E9D800             jmp 0x14bc9
014af1  FF36B05A           push word [0x5ab0]
014af5  9A0800FF1C         call 0x1cff:0x8
014afa  B80300             mov ax,0x3
014afd  50                 push ax
014afe  33C0               xor ax,ax
014b00  50                 push ax
014b01  9A0C00791D         call 0x1d79:0xc
014b06  33C0               xor ax,ax
014b08  50                 push ax
014b09  9AE300791D         call 0x1d79:0xe3
014b0e  C786B2FE0400       mov word [bp-0x14e],0x4
014b14  C786B6FE0000       mov word [bp-0x14a],0x0
014b1a  E99D00             jmp 0x14bba
014b1d  FFB6B6FE           push word [bp-0x14a]
014b21  9A81171E14         call 0x141e:0x1781
014b26  44                 inc sp
014b27  44                 inc sp
014b28  1E                 push ds
014b29  8B86B6FE           mov ax,[bp-0x14a]
014b2d  BA1400             mov dx,0x14
014b30  F7E2               mul dx
014b32  05A619             add ax,0x19a6
014b35  50                 push ax
014b36  16                 push ss
014b37  8D86C6FE           lea ax,[bp-0x13a]
014b3b  50                 push ax
014b3c  16                 push ss
014b3d  8B86B6FE           mov ax,[bp-0x14a]
014b41  BA3000             mov dx,0x30
014b44  F7E2               mul dx
014b46  8D96D2FE           lea dx,[bp-0x12e]
014b4a  03C2               add ax,dx
014b4c  50                 push ax
014b4d  FFB6B2FE           push word [bp-0x14e]
014b51  1E                 push ds
014b52  8B86B6FE           mov ax,[bp-0x14a]
014b56  BA4C00             mov dx,0x4c
014b59  F7E2               mul dx
014b5b  052E1B             add ax,0x1b2e
014b5e  50                 push ax
014b5f  9A0600430D         call 0xd43:0x6
014b64  83C412             add sp,byte +0x12
014b67  8B9EB6FE           mov bx,[bp-0x14a]
014b6b  D1E3               shl bx,1
014b6d  8D96BAFE           lea dx,[bp-0x146]
014b71  03DA               add bx,dx
014b73  368907             mov [ss:bx],ax
014b76  16                 push ss
014b77  8D86C6FE           lea ax,[bp-0x13a]
014b7b  50                 push ax
014b7c  16                 push ss
014b7d  8B86B6FE           mov ax,[bp-0x14a]
014b81  BA3000             mov dx,0x30
014b84  F7E2               mul dx
014b86  8D96D2FE           lea dx,[bp-0x12e]
014b8a  03C2               add ax,dx
014b8c  50                 push ax
014b8d  FFB6B2FE           push word [bp-0x14e]
014b91  8B9EB6FE           mov bx,[bp-0x14a]
014b95  D1E3               shl bx,1
014b97  8D86BAFE           lea ax,[bp-0x146]
014b9b  03D8               add bx,ax
014b9d  36FF37             push word [ss:bx]
014ba0  1E                 push ds
014ba1  8B86B6FE           mov ax,[bp-0x14a]
014ba5  BA4C00             mov dx,0x4c
014ba8  F7E2               mul dx
014baa  052E1B             add ax,0x1b2e
014bad  50                 push ax
014bae  9A4C01430D         call 0xd43:0x14c
014bb3  83C410             add sp,byte +0x10
014bb6  FF86B6FE           inc word [bp-0x14a]
014bba  83BEB6FE06         cmp word [bp-0x14a],byte +0x6
014bbf  7D03               jnl 0x14bc4
014bc1  E959FF             jmp 0x14b1d
014bc4  C686AAFE00         mov byte [bp-0x156],0x0
014bc9  C786B2FE0000       mov word [bp-0x14e],0x0
014bcf  FF361422           push word [0x2214]
014bd3  1E                 push ds
014bd4  A11622             mov ax,[0x2216]
014bd7  BA1400             mov dx,0x14
014bda  F7E2               mul dx
014bdc  05A619             add ax,0x19a6
014bdf  50                 push ax
014be0  16                 push ss
014be1  8D86A8FE           lea ax,[bp-0x158]
014be5  50                 push ax
014be6  FFB6B2FE           push word [bp-0x14e]
014bea  1E                 push ds
014beb  A11622             mov ax,[0x2216]
014bee  BA4C00             mov dx,0x4c
014bf1  F7E2               mul dx
014bf3  052E1B             add ax,0x1b2e
014bf6  50                 push ax
014bf7  16                 push ss
014bf8  8D86ACFE           lea ax,[bp-0x154]
014bfc  50                 push ax
014bfd  9ADB0B430D         call 0xd43:0xbdb
014c02  83C414             add sp,byte +0x14
014c05  A31422             mov [0x2214],ax
014c08  8A86A8FE           mov al,[bp-0x158]
014c0c  B400               mov ah,0x0
014c0e  3DBB00             cmp ax,0xbb
014c11  7503               jnz 0x14c16
014c13  E98D01             jmp 0x14da3
014c16  7F15               jg 0x14c2d
014c18  3D0D00             cmp ax,0xd
014c1b  7435               jz 0x14c52
014c1d  3D1B00             cmp ax,0x1b
014c20  7423               jz 0x14c45
014c22  3D2000             cmp ax,0x20
014c25  7503               jnz 0x14c2a
014c27  E97201             jmp 0x14d9c
014c2a  E98701             jmp 0x14db4
014c2d  3DC800             cmp ax,0xc8
014c30  7503               jnz 0x14c35
014c32  E99E00             jmp 0x14cd3
014c35  3DD000             cmp ax,0xd0
014c38  7468               jz 0x14ca2
014c3a  3DFC00             cmp ax,0xfc
014c3d  7503               jnz 0x14c42
014c3f  E9BC00             jmp 0x14cfe
014c42  E96F01             jmp 0x14db4
014c45  C686ABFE01         mov byte [bp-0x155],0x1
014c4a  9A2C1A1E14         call 0x141e:0x1a2c
014c4f  E96201             jmp 0x14db4
014c52  0E                 push cs
014c53  E817F9             call 0x1456d
014c56  0BC0               or ax,ax
014c58  7E22               jng 0x14c7c
014c5a  C686ABFE01         mov byte [bp-0x155],0x1
014c5f  0E                 push cs
014c60  E80AF9             call 0x1456d
014c63  3D0100             cmp ax,0x1
014c66  7505               jnz 0x14c6d
014c68  C6061C2000         mov byte [0x201c],0x0
014c6d  1E                 push ds
014c6e  B86C58             mov ax,0x586c
014c71  50                 push ax
014c72  9A5406A20E         call 0xea2:0x654
014c77  83C404             add sp,byte +0x4
014c7a  EB23               jmp short 0x4c9f
014c7c  FF36AC5A           push word [0x5aac]
014c80  9A0800FF1C         call 0x1cff:0x8
014c85  B001               mov al,0x1
014c87  50                 push ax
014c88  16                 push ss
014c89  8D8664FE           lea ax,[bp-0x19c]
014c8d  50                 push ax
014c8e  9A8A077E0A         call 0xa7e:0x78a
014c93  83C406             add sp,byte +0x6
014c96  FF36B05A           push word [0x5ab0]
014c9a  9A0800FF1C         call 0x1cff:0x8
014c9f  E91201             jmp 0x14db4
014ca2  FF061622           inc word [0x2216]
014ca6  A11622             mov ax,[0x2216]
014ca9  3D0600             cmp ax,0x6
014cac  7506               jnz 0x14cb4
014cae  C70616220000       mov word [0x2216],0x0
014cb4  A11622             mov ax,[0x2216]
014cb7  BA0600             mov dx,0x6
014cba  F7E2               mul dx
014cbc  8BD8               mov bx,ax
014cbe  81C3F61C           add bx,0x1cf6
014cc2  8CD8               mov ax,ds
014cc4  8EC0               mov es,ax
014cc6  031E1422           add bx,[0x2214]
014cca  26803F00           cmp byte [es:bx],0x0
014cce  74D2               jz 0x14ca2
014cd0  E9E100             jmp 0x14db4
014cd3  FF0E1622           dec word [0x2216]
014cd7  7D06               jnl 0x14cdf
014cd9  C70616220500       mov word [0x2216],0x5
014cdf  A11622             mov ax,[0x2216]
014ce2  BA0600             mov dx,0x6
014ce5  F7E2               mul dx
014ce7  8BD8               mov bx,ax
014ce9  81C3F61C           add bx,0x1cf6
014ced  8CD8               mov ax,ds
014cef  8EC0               mov es,ax
014cf1  031E1422           add bx,[0x2214]
014cf5  26803F00           cmp byte [es:bx],0x0
014cf9  74D8               jz 0x14cd3
014cfb  E9B600             jmp 0x14db4
014cfe  C686B5FE00         mov byte [bp-0x14b],0x0
014d03  EB00               jmp short 0x4d05
014d05  16                 push ss
014d06  8D46F2             lea ax,[bp-0xe]
014d09  50                 push ax
014d0a  B8FFFF             mov ax,0xffff
014d0d  50                 push ax
014d0e  9A9B025F0B         call 0xb5f:0x29b
014d13  83C406             add sp,byte +0x6
014d16  0AC0               or al,al
014d18  74EB               jz 0x14d05
014d1a  837EF202           cmp word [bp-0xe],byte +0x2
014d1e  7403               jz 0x14d23
014d20  E97700             jmp 0x14d9a
014d23  C786B8FE0000       mov word [bp-0x148],0x0
014d29  EB04               jmp short 0x4d2f
014d2b  FF86B8FE           inc word [bp-0x148]
014d2f  8B9EB8FE           mov bx,[bp-0x148]
014d33  D1E3               shl bx,1
014d35  8D86BAFE           lea ax,[bp-0x146]
014d39  03D8               add bx,ax
014d3b  36FF37             push word [ss:bx]
014d3e  16                 push ss
014d3f  8B86B8FE           mov ax,[bp-0x148]
014d43  BA3000             mov dx,0x30
014d46  F7E2               mul dx
014d48  8D96D2FE           lea dx,[bp-0x12e]
014d4c  03C2               add ax,dx
014d4e  50                 push ax
014d4f  16                 push ss
014d50  8D46F2             lea ax,[bp-0xe]
014d53  50                 push ax
014d54  9A7209430D         call 0xd43:0x972
014d59  83C40A             add sp,byte +0xa
014d5c  8986B6FE           mov [bp-0x14a],ax
014d60  0BC0               or ax,ax
014d62  7507               jnz 0x14d6b
014d64  83BEB8FE06         cmp word [bp-0x148],byte +0x6
014d69  7CC0               jl 0x14d2b
014d6b  83BEB8FE06         cmp word [bp-0x148],byte +0x6
014d70  7D24               jnl 0x14d96
014d72  A11622             mov ax,[0x2216]
014d75  3B86B8FE           cmp ax,[bp-0x148]
014d79  7509               jnz 0x14d84
014d7b  A11422             mov ax,[0x2214]
014d7e  3B86B6FE           cmp ax,[bp-0x14a]
014d82  7410               jz 0x14d94
014d84  8B86B8FE           mov ax,[bp-0x148]
014d88  A31622             mov [0x2216],ax
014d8b  8B86B6FE           mov ax,[bp-0x14a]
014d8f  A31422             mov [0x2214],ax
014d92  EB20               jmp short 0x4db4
014d94  EB02               jmp short 0x4d98
014d96  EB1C               jmp short 0x4db4
014d98  EB02               jmp short 0x4d9c
014d9a  EB18               jmp short 0x4db4
014d9c  C686B5FE01         mov byte [bp-0x14b],0x1
014da1  EB11               jmp short 0x4db4
014da3  9A010F1E14         call 0x141e:0xf01
014da8  B001               mov al,0x1
014daa  8886AAFE           mov [bp-0x156],al
014dae  8886A9FE           mov [bp-0x157],al
014db2  EB00               jmp short 0x4db4
014db4  80BEB5FE00         cmp byte [bp-0x14b],0x0
014db9  7503               jnz 0x14dbe
014dbb  E92501             jmp 0x14ee3
014dbe  C686AAFE01         mov byte [bp-0x156],0x1
014dc3  C686B5FE00         mov byte [bp-0x14b],0x0
014dc8  A11422             mov ax,[0x2214]
014dcb  48                 dec ax
014dcc  3D0300             cmp ax,0x3
014dcf  7603               jna 0x14dd4
014dd1  E90201             jmp 0x14ed6
014dd4  8BD8               mov bx,ax
014dd6  D1E3               shl bx,1
014dd8  2EFFA7FD0B         jmp [cs:bx+0xbfd]
014ddd  050C53             add ax,0x530c
014de0  0C73               or al,0x73
014de2  0CC5               or al,0xc5
014de4  0CA1               or al,0xa1
014de6  16                 push ss
014de7  22BA0A00           and bh,[bp+si+0xa]
014deb  F7E2               mul dx
014ded  8BD8               mov bx,ax
014def  81C3EA1F           add bx,0x1fea
014df3  8CD8               mov ax,ds
014df5  8EC0               mov es,ax
014df7  26803F00           cmp byte [es:bx],0x0
014dfb  7418               jz 0x14e15
014dfd  A11622             mov ax,[0x2216]
014e00  BA0A00             mov dx,0xa
014e03  F7E2               mul dx
014e05  8BD8               mov bx,ax
014e07  81C3EA1F           add bx,0x1fea
014e0b  8CD8               mov ax,ds
014e0d  8EC0               mov es,ax
014e0f  26C60700           mov byte [es:bx],0x0
014e13  EB16               jmp short 0x4e2b
014e15  A11622             mov ax,[0x2216]
014e18  BA0A00             mov dx,0xa
014e1b  F7E2               mul dx
014e1d  8BD8               mov bx,ax
014e1f  81C3EA1F           add bx,0x1fea
014e23  8CD8               mov ax,ds
014e25  8EC0               mov es,ax
014e27  26C60701           mov byte [es:bx],0x1
014e2b  C686B4FE01         mov byte [bp-0x14c],0x1
014e30  E9A500             jmp 0x14ed8
014e33  C686A9FE01         mov byte [bp-0x157],0x1
014e38  9A29007E0A         call 0xa7e:0x29
014e3d  FF361622           push word [0x2216]
014e41  0E                 push cs
014e42  E89FF3             call 0x141e4
014e45  44                 inc sp
014e46  44                 inc sp
014e47  8886B4FE           mov [bp-0x14c],al
014e4b  9A29007E0A         call 0xa7e:0x29
014e50  E98500             jmp 0x14ed8
014e53  A11622             mov ax,[0x2216]
014e56  BA0A00             mov dx,0xa
014e59  F7E2               mul dx
014e5b  8BD8               mov bx,ax
014e5d  81C3EA1F           add bx,0x1fea
014e61  8CD8               mov ax,ds
014e63  8EC0               mov es,ax
014e65  26837F0601         cmp word [es:bx+0x6],byte +0x1
014e6a  751A               jnz 0x14e86
014e6c  A11622             mov ax,[0x2216]
014e6f  BA0A00             mov dx,0xa
014e72  F7E2               mul dx
014e74  8BD8               mov bx,ax
014e76  81C3EA1F           add bx,0x1fea
014e7a  8CD8               mov ax,ds
014e7c  8EC0               mov es,ax
014e7e  26C747060200       mov word [es:bx+0x6],0x2
014e84  EB18               jmp short 0x4e9e
014e86  A11622             mov ax,[0x2216]
014e89  BA0A00             mov dx,0xa
014e8c  F7E2               mul dx
014e8e  8BD8               mov bx,ax
014e90  81C3EA1F           add bx,0x1fea
014e94  8CD8               mov ax,ds
014e96  8EC0               mov es,ax
014e98  26C747060100       mov word [es:bx+0x6],0x1
014e9e  C686B4FE01         mov byte [bp-0x14c],0x1
014ea3  EB33               jmp short 0x4ed8
014ea5  C686A9FE01         mov byte [bp-0x157],0x1
014eaa  9A29007E0A         call 0xa7e:0x29
014eaf  833E162200         cmp word [0x2216],byte +0x0
014eb4  750B               jnz 0x14ec1
014eb6  9A48101E14         call 0x141e:0x1048
014ebb  8886B4FE           mov [bp-0x14c],al
014ebf  EB0E               jmp short 0x4ecf
014ec1  FF361622           push word [0x2216]
014ec5  0E                 push cs
014ec6  E8E3F6             call 0x145ac
014ec9  44                 inc sp
014eca  44                 inc sp
014ecb  8886B4FE           mov [bp-0x14c],al
014ecf  9A29007E0A         call 0xa7e:0x29
014ed4  EB02               jmp short 0x4ed8
014ed6  EB00               jmp short 0x4ed8
014ed8  FF361622           push word [0x2216]
014edc  9A81171E14         call 0x141e:0x1781
014ee1  44                 inc sp
014ee2  44                 inc sp
014ee3  80BEABFE00         cmp byte [bp-0x155],0x0
014ee8  7503               jnz 0x14eed
014eea  E916FA             jmp 0x14903
014eed  FF36AC5A           push word [0x5aac]
014ef1  9A0800FF1C         call 0x1cff:0x8
014ef6  8A86B4FE           mov al,[bp-0x14c]
014efa  B400               mov ah,0x0
014efc  EB00               jmp short 0x4efe
014efe  8BE5               mov sp,bp
014f00  5D                 pop bp
014f01  CB                 retf
014f02  55                 push bp
014f03  8BEC               mov bp,sp
014f05  81ECB400           sub sp,0xb4
014f09  16                 push ss
014f0a  8D864EFF           lea ax,[bp-0xb2]
014f0e  50                 push ax
014f0f  1E                 push ds
014f10  B81E22             mov ax,0x221e
014f13  50                 push ax
014f14  B9A600             mov cx,0xa6
014f17  9A40260000         call 0x0:0x2640
014f1c  16                 push ss
014f1d  8D46F4             lea ax,[bp-0xc]
014f20  50                 push ax
014f21  1E                 push ds
014f22  B8C422             mov ax,0x22c4
014f25  50                 push ax
014f26  B90C00             mov cx,0xc
014f29  9A40260000         call 0x0:0x2640
014f2e  9A29007E0A         call 0xa7e:0x29
014f33  1E                 push ds
014f34  B84E25             mov ax,0x254e
014f37  50                 push ax
014f38  9AE30A7E0A         call 0xa7e:0xae3
014f3d  83C404             add sp,byte +0x4
014f40  1E                 push ds
014f41  B86C25             mov ax,0x256c
014f44  50                 push ax
014f45  9A58067E0A         call 0xa7e:0x658
014f4a  83C404             add sp,byte +0x4
014f4d  16                 push ss
014f4e  8D864EFF           lea ax,[bp-0xb2]
014f52  50                 push ax
014f53  33C0               xor ax,ax
014f55  50                 push ax
014f56  B8C000             mov ax,0xc0
014f59  50                 push ax
014f5a  9ADB077E0A         call 0xa7e:0x7db
014f5f  83C408             add sp,byte +0x8
014f62  B80200             mov ax,0x2
014f65  50                 push ax
014f66  16                 push ss
014f67  8D46F4             lea ax,[bp-0xc]
014f6a  50                 push ax
014f6b  9AEF0D1812         call 0x1218:0xdef
014f70  83C406             add sp,byte +0x6
014f73  3C59               cmp al,0x59
014f75  750C               jnz 0x14f83
014f77  9AEF06C90B         call 0xbc9:0x6ef
014f7c  C6864DFF01         mov byte [bp-0xb3],0x1
014f81  EB05               jmp short 0x4f88
014f83  C6864DFF00         mov byte [bp-0xb3],0x0
014f88  9A29007E0A         call 0xa7e:0x29
014f8d  8A864DFF           mov al,[bp-0xb3]
014f91  EB00               jmp short 0x4f93
014f93  8BE5               mov sp,bp
014f95  5D                 pop bp
014f96  CB                 retf
014f97  55                 push bp
014f98  8BEC               mov bp,sp
014f9a  81EC9A00           sub sp,0x9a
014f9e  C68669FF00         mov byte [bp-0x97],0x0
014fa3  C45E06             les bx,[bp+0x6]
014fa6  268B4702           mov ax,[es:bx+0x2]
014faa  A31421             mov [0x2114],ax
014fad  C45E06             les bx,[bp+0x6]
014fb0  268B07             mov ax,[es:bx]
014fb3  A31621             mov [0x2116],ax
014fb6  C45E0A             les bx,[bp+0xa]
014fb9  8C062621           mov [0x2126],es
014fbd  891E2421           mov [0x2124],bx
014fc1  8B4612             mov ax,[bp+0x12]
014fc4  A31821             mov [0x2118],ax
014fc7  E90301             jmp 0x150cd
014fca  C45E0A             les bx,[bp+0xa]
014fcd  26C60700           mov byte [es:bx],0x0
014fd1  1E                 push ds
014fd2  B81421             mov ax,0x2114
014fd5  50                 push ax
014fd6  9A6202C813         call 0x13c8:0x262
014fdb  83C404             add sp,byte +0x4
014fde  3C1B               cmp al,0x1b
014fe0  7503               jnz 0x14fe5
014fe2  E9DD00             jmp 0x150c2
014fe5  FF760C             push word [bp+0xc]
014fe8  FF760A             push word [bp+0xa]
014feb  9A03000E26         call 0x260e:0x3
014ff0  83C404             add sp,byte +0x4
014ff3  898666FF           mov [bp-0x9a],ax
014ff7  8B8666FF           mov ax,[bp-0x9a]
014ffb  3B460E             cmp ax,[bp+0xe]
014ffe  7C11               jl 0x15011
015000  8B8666FF           mov ax,[bp-0x9a]
015004  3B4610             cmp ax,[bp+0x10]
015007  7F08               jg 0x15011
015009  C68669FF01         mov byte [bp-0x97],0x1
01500e  E9AF00             jmp 0x150c0
015011  1E                 push ds
015012  B8A125             mov ax,0x25a1
015015  50                 push ax
015016  16                 push ss
015017  8D866AFF           lea ax,[bp-0x96]
01501b  50                 push ax
01501c  9A0900FE24         call 0x24fe:0x9
015021  83C408             add sp,byte +0x8
015024  FF760C             push word [bp+0xc]
015027  FF760A             push word [bp+0xa]
01502a  FF760E             push word [bp+0xe]
01502d  9A82067E0A         call 0xa7e:0x682
015032  83C406             add sp,byte +0x6
015035  52                 push dx
015036  50                 push ax
015037  16                 push ss
015038  8D866AFF           lea ax,[bp-0x96]
01503c  50                 push ax
01503d  9A0A00F524         call 0x24f5:0xa
015042  83C408             add sp,byte +0x8
015045  1E                 push ds
015046  B8B425             mov ax,0x25b4
015049  50                 push ax
01504a  16                 push ss
01504b  8D866AFF           lea ax,[bp-0x96]
01504f  50                 push ax
015050  9A0A00F524         call 0x24f5:0xa
015055  83C408             add sp,byte +0x8
015058  FF760C             push word [bp+0xc]
01505b  FF760A             push word [bp+0xa]
01505e  FF7610             push word [bp+0x10]
015061  9A82067E0A         call 0xa7e:0x682
015066  83C406             add sp,byte +0x6
015069  52                 push dx
01506a  50                 push ax
01506b  16                 push ss
01506c  8D866AFF           lea ax,[bp-0x96]
015070  50                 push ax
015071  9A0A00F524         call 0x24f5:0xa
015076  83C408             add sp,byte +0x8
015079  1E                 push ds
01507a  B8B825             mov ax,0x25b8
01507d  50                 push ax
01507e  16                 push ss
01507f  8D866AFF           lea ax,[bp-0x96]
015083  50                 push ax
015084  9A0A00F524         call 0x24f5:0xa
015089  83C408             add sp,byte +0x8
01508c  B001               mov al,0x1
01508e  50                 push ax
01508f  16                 push ss
015090  8D866AFF           lea ax,[bp-0x96]
015094  50                 push ax
015095  9A8A077E0A         call 0xa7e:0x78a
01509a  83C406             add sp,byte +0x6
01509d  C45E06             les bx,[bp+0x6]
0150a0  26FF7704           push word [es:bx+0x4]
0150a4  C45E06             les bx,[bp+0x6]
0150a7  26FF7706           push word [es:bx+0x6]
0150ab  C45E06             les bx,[bp+0x6]
0150ae  26FF37             push word [es:bx]
0150b1  C45E06             les bx,[bp+0x6]
0150b4  26FF7702           push word [es:bx+0x2]
0150b8  9A4B007E0A         call 0xa7e:0x4b
0150bd  83C408             add sp,byte +0x8
0150c0  EB0B               jmp short 0x50cd
0150c2  C78666FFFFFF       mov word [bp-0x9a],0xffff
0150c8  C68669FF01         mov byte [bp-0x97],0x1
0150cd  80BE69FF00         cmp byte [bp-0x97],0x0
0150d2  7503               jnz 0x150d7
0150d4  E9F3FE             jmp 0x14fca
0150d7  8B8666FF           mov ax,[bp-0x9a]
0150db  EB00               jmp short 0x50dd
0150dd  8BE5               mov sp,bp
0150df  5D                 pop bp
0150e0  CB                 retf
0150e1  55                 push bp
0150e2  8BEC               mov bp,sp
0150e4  83EC02             sub sp,byte +0x2
0150e7  C746FE1C00         mov word [bp-0x2],0x1c
0150ec  9A29007E0A         call 0xa7e:0x29
0150f1  1E                 push ds
0150f2  B8EB25             mov ax,0x25eb
0150f5  50                 push ax
0150f6  9AE30A7E0A         call 0xa7e:0xae3
0150fb  83C404             add sp,byte +0x4
0150fe  1E                 push ds
0150ff  B8FC25             mov ax,0x25fc
015102  50                 push ax
015103  FF76FE             push word [bp-0x2]
015106  33C0               xor ax,ax
015108  50                 push ax
015109  9ADB077E0A         call 0xa7e:0x7db
01510e  83C408             add sp,byte +0x8
015111  9A06097E0A         call 0xa7e:0x906
015116  3C1B               cmp al,0x1b
015118  7418               jz 0x15132
01511a  1E                 push ds
01511b  B81627             mov ax,0x2716
01511e  50                 push ax
01511f  FF76FE             push word [bp-0x2]
015122  33C0               xor ax,ax
015124  50                 push ax
015125  9ADB077E0A         call 0xa7e:0x7db
01512a  83C408             add sp,byte +0x8
01512d  9A06097E0A         call 0xa7e:0x906
015132  9A29007E0A         call 0xa7e:0x29
015137  8BE5               mov sp,bp
015139  5D                 pop bp
01513a  CB                 retf
01513b  55                 push bp
01513c  8BEC               mov bp,sp
01513e  83EC10             sub sp,byte +0x10
015141  FF7606             push word [bp+0x6]
015144  B80500             mov ax,0x5
015147  50                 push ax
015148  9A85360000         call 0x0:0x3685
01514d  83C404             add sp,byte +0x4
015150  1E                 push ds
015151  B8D028             mov ax,0x28d0
015154  50                 push ax
015155  9ADF008B13         call 0x138b:0xdf
01515a  83C404             add sp,byte +0x4
01515d  16                 push ss
01515e  8D46F0             lea ax,[bp-0x10]
015161  50                 push ax
015162  8B4608             mov ax,[bp+0x8]
015165  F7660A             mul word [bp+0xa]
015168  50                 push ax
015169  9A82067E0A         call 0xa7e:0x682
01516e  83C406             add sp,byte +0x6
015171  52                 push dx
015172  50                 push ax
015173  9ADF008B13         call 0x138b:0xdf
015178  83C404             add sp,byte +0x4
01517b  1E                 push ds
01517c  B8F228             mov ax,0x28f2
01517f  50                 push ax
015180  9ADF008B13         call 0x138b:0xdf
015185  83C404             add sp,byte +0x4
015188  9A50077E0A         call 0xa7e:0x750
01518d  034606             add ax,[bp+0x6]
015190  40                 inc ax
015191  50                 push ax
015192  B80800             mov ax,0x8
015195  50                 push ax
015196  9A85360000         call 0x0:0x3685
01519b  83C404             add sp,byte +0x4
01519e  1E                 push ds
01519f  B8F428             mov ax,0x28f4
0151a2  50                 push ax
0151a3  9ADF008B13         call 0x138b:0xdf
0151a8  83C404             add sp,byte +0x4
0151ab  16                 push ss
0151ac  8D46F0             lea ax,[bp-0x10]
0151af  50                 push ax
0151b0  FF7608             push word [bp+0x8]
0151b3  9A82067E0A         call 0xa7e:0x682
0151b8  83C406             add sp,byte +0x6
0151bb  52                 push dx
0151bc  50                 push ax
0151bd  9ADF008B13         call 0x138b:0xdf
0151c2  83C404             add sp,byte +0x4
0151c5  1E                 push ds
0151c6  B8F728             mov ax,0x28f7
0151c9  50                 push ax
0151ca  9ADF008B13         call 0x138b:0xdf
0151cf  83C404             add sp,byte +0x4
0151d2  16                 push ss
0151d3  8D46F0             lea ax,[bp-0x10]
0151d6  50                 push ax
0151d7  FF760A             push word [bp+0xa]
0151da  9A82067E0A         call 0xa7e:0x682
0151df  83C406             add sp,byte +0x6
0151e2  52                 push dx
0151e3  50                 push ax
0151e4  9ADF008B13         call 0x138b:0xdf
0151e9  83C404             add sp,byte +0x4
0151ec  1E                 push ds
0151ed  B8FB28             mov ax,0x28fb
0151f0  50                 push ax
0151f1  9ADF008B13         call 0x138b:0xdf
0151f6  83C404             add sp,byte +0x4
0151f9  16                 push ss
0151fa  8D46F0             lea ax,[bp-0x10]
0151fd  50                 push ax
0151fe  8B4608             mov ax,[bp+0x8]
015201  F7660A             mul word [bp+0xa]
015204  50                 push ax
015205  9A82067E0A         call 0xa7e:0x682
01520a  83C406             add sp,byte +0x6
01520d  52                 push dx
01520e  50                 push ax
01520f  9ADF008B13         call 0x138b:0xdf
015214  83C404             add sp,byte +0x4
015217  1E                 push ds
015218  B8FF28             mov ax,0x28ff
01521b  50                 push ax
01521c  9ADF008B13         call 0x138b:0xdf
015221  83C404             add sp,byte +0x4
015224  8BE5               mov sp,bp
015226  5D                 pop bp
015227  CB                 retf
015228  55                 push bp
015229  8BEC               mov bp,sp
01522b  83EC18             sub sp,byte +0x18
01522e  C646E900           mov byte [bp-0x17],0x0
015232  C746FA0000         mov word [bp-0x6],0x0
015237  16                 push ss
015238  8D46FC             lea ax,[bp-0x4]
01523b  50                 push ax
01523c  1E                 push ds
01523d  B8D022             mov ax,0x22d0
015240  50                 push ax
015241  B90400             mov cx,0x4
015244  9A40260000         call 0x0:0x2640
015249  1E                 push ds
01524a  B80329             mov ax,0x2903
01524d  50                 push ax
01524e  9AE30A7E0A         call 0xa7e:0xae3
015253  83C404             add sp,byte +0x4
015256  B82900             mov ax,0x29
015259  50                 push ax
01525a  B80500             mov ax,0x5
01525d  50                 push ax
01525e  9A85360000         call 0x0:0x3685
015263  83C404             add sp,byte +0x4
015266  1E                 push ds
015267  B81B29             mov ax,0x291b
01526a  50                 push ax
01526b  9ADF008B13         call 0x138b:0xdf
015270  83C404             add sp,byte +0x4
015273  16                 push ss
015274  8D46F6             lea ax,[bp-0xa]
015277  50                 push ax
015278  FF36EC1F           push word [0x1fec]
01527c  9A82067E0A         call 0xa7e:0x682
015281  83C406             add sp,byte +0x6
015284  52                 push dx
015285  50                 push ax
015286  9ADF008B13         call 0x138b:0xdf
01528b  83C404             add sp,byte +0x4
01528e  1E                 push ds
01528f  B83229             mov ax,0x2932
015292  50                 push ax
015293  9ADF008B13         call 0x138b:0xdf
015298  83C404             add sp,byte +0x4
01529b  16                 push ss
01529c  8D46F6             lea ax,[bp-0xa]
01529f  50                 push ax
0152a0  FF36EE1F           push word [0x1fee]
0152a4  9A82067E0A         call 0xa7e:0x682
0152a9  83C406             add sp,byte +0x6
0152ac  52                 push dx
0152ad  50                 push ax
0152ae  9ADF008B13         call 0x138b:0xdf
0152b3  83C404             add sp,byte +0x4
0152b6  E9C401             jmp 0x1547d
0152b9  8B46FA             mov ax,[bp-0x6]
0152bc  0BC0               or ax,ax
0152be  740B               jz 0x152cb
0152c0  3D0100             cmp ax,0x1
0152c3  7503               jnz 0x152c8
0152c5  E91E01             jmp 0x153e6
0152c8  E9B201             jmp 0x1547d
0152cb  A1F21F             mov ax,[0x1ff2]
0152ce  8946EA             mov [bp-0x16],ax
0152d1  B83900             mov ax,0x39
0152d4  50                 push ax
0152d5  B80500             mov ax,0x5
0152d8  50                 push ax
0152d9  9A85360000         call 0x0:0x3685
0152de  83C404             add sp,byte +0x4
0152e1  1E                 push ds
0152e2  B83629             mov ax,0x2936
0152e5  50                 push ax
0152e6  9ADF008B13         call 0x138b:0xdf
0152eb  83C404             add sp,byte +0x4
0152ee  16                 push ss
0152ef  8D46F6             lea ax,[bp-0xa]
0152f2  50                 push ax
0152f3  FF76EA             push word [bp-0x16]
0152f6  9A82067E0A         call 0xa7e:0x682
0152fb  83C406             add sp,byte +0x6
0152fe  52                 push dx
0152ff  50                 push ax
015300  9ADF008B13         call 0x138b:0xdf
015305  83C404             add sp,byte +0x4
015308  B85900             mov ax,0x59
01530b  50                 push ax
01530c  B80500             mov ax,0x5
01530f  50                 push ax
015310  9A85360000         call 0x0:0x3685
015315  83C404             add sp,byte +0x4
015318  1E                 push ds
015319  B85029             mov ax,0x2950
01531c  50                 push ax
01531d  9ADF008B13         call 0x138b:0xdf
015322  83C404             add sp,byte +0x4
015325  9A0B007E0A         call 0xa7e:0xb
01532a  BA5900             mov dx,0x59
01532d  2BD0               sub dx,ax
01532f  8956EC             mov [bp-0x14],dx
015332  C746EEDC00         mov word [bp-0x12],0xdc
015337  FF36AC5A           push word [0x5aac]
01533b  B80200             mov ax,0x2
01533e  50                 push ax
01533f  16                 push ss
015340  8D46F4             lea ax,[bp-0xc]
015343  50                 push ax
015344  33C0               xor ax,ax
015346  50                 push ax
015347  16                 push ss
015348  8D46EC             lea ax,[bp-0x14]
01534b  50                 push ax
01534c  9AE3027E0A         call 0xa7e:0x2e3
015351  83C40E             add sp,byte +0xe
015354  B86900             mov ax,0x69
015357  50                 push ax
015358  B80800             mov ax,0x8
01535b  50                 push ax
01535c  9A85360000         call 0x0:0x3685
015361  83C404             add sp,byte +0x4
015364  1E                 push ds
015365  B86B29             mov ax,0x296b
015368  50                 push ax
015369  9ADF008B13         call 0x138b:0xdf
01536e  83C404             add sp,byte +0x4
015371  FF76EA             push word [bp-0x16]
015374  FF36EE1F           push word [0x1fee]
015378  B88100             mov ax,0x81
01537b  50                 push ax
01537c  0E                 push cs
01537d  E8BBFD             call 0x1513b
015380  83C406             add sp,byte +0x6
015383  1E                 push ds
015384  B88529             mov ax,0x2985
015387  50                 push ax
015388  9A58067E0A         call 0xa7e:0x658
01538d  83C404             add sp,byte +0x4
015390  B80200             mov ax,0x2
015393  50                 push ax
015394  B83200             mov ax,0x32
015397  50                 push ax
015398  B80300             mov ax,0x3
01539b  50                 push ax
01539c  16                 push ss
01539d  8D46F6             lea ax,[bp-0xa]
0153a0  50                 push ax
0153a1  16                 push ss
0153a2  8D46EC             lea ax,[bp-0x14]
0153a5  50                 push ax
0153a6  0E                 push cs
0153a7  E8EDFB             call 0x14f97
0153aa  83C40E             add sp,byte +0xe
0153ad  8946EA             mov [bp-0x16],ax
0153b0  3DFFFF             cmp ax,0xffff
0153b3  7407               jz 0x153bc
0153b5  C746FA0100         mov word [bp-0x6],0x1
0153ba  EB05               jmp short 0x53c1
0153bc  C746FA0200         mov word [bp-0x6],0x2
0153c1  FF76F4             push word [bp-0xc]
0153c4  9A80087E0A         call 0xa7e:0x880
0153c9  44                 inc sp
0153ca  44                 inc sp
0153cb  B89900             mov ax,0x99
0153ce  50                 push ax
0153cf  B83F01             mov ax,0x13f
0153d2  50                 push ax
0153d3  B83900             mov ax,0x39
0153d6  50                 push ax
0153d7  B80100             mov ax,0x1
0153da  50                 push ax
0153db  9A4B007E0A         call 0xa7e:0x4b
0153e0  83C408             add sp,byte +0x8
0153e3  E99700             jmp 0x1547d
0153e6  B83900             mov ax,0x39
0153e9  50                 push ax
0153ea  B80500             mov ax,0x5
0153ed  50                 push ax
0153ee  9A85360000         call 0x0:0x3685
0153f3  83C404             add sp,byte +0x4
0153f6  1E                 push ds
0153f7  B8B929             mov ax,0x29b9
0153fa  50                 push ax
0153fb  9ADF008B13         call 0x138b:0xdf
015400  83C404             add sp,byte +0x4
015403  16                 push ss
015404  8D46F6             lea ax,[bp-0xa]
015407  50                 push ax
015408  FF76EA             push word [bp-0x16]
01540b  9A82067E0A         call 0xa7e:0x682
015410  83C406             add sp,byte +0x6
015413  52                 push dx
015414  50                 push ax
015415  9ADF008B13         call 0x138b:0xdf
01541a  83C404             add sp,byte +0x4
01541d  FF76EA             push word [bp-0x16]
015420  FF36EE1F           push word [0x1fee]
015424  B84900             mov ax,0x49
015427  50                 push ax
015428  0E                 push cs
015429  E80FFD             call 0x1513b
01542c  83C406             add sp,byte +0x6
01542f  1E                 push ds
015430  B8CF29             mov ax,0x29cf
015433  50                 push ax
015434  9A58067E0A         call 0xa7e:0x658
015439  83C404             add sp,byte +0x4
01543c  16                 push ss
01543d  8D46FC             lea ax,[bp-0x4]
015440  50                 push ax
015441  9AA90B7E0A         call 0xa7e:0xba9
015446  83C404             add sp,byte +0x4
015449  3C1B               cmp al,0x1b
01544b  751F               jnz 0x1546c
01544d  B89900             mov ax,0x99
015450  50                 push ax
015451  B83F01             mov ax,0x13f
015454  50                 push ax
015455  B83900             mov ax,0x39
015458  50                 push ax
015459  B80100             mov ax,0x1
01545c  50                 push ax
01545d  9A4B007E0A         call 0xa7e:0x4b
015462  83C408             add sp,byte +0x8
015465  C746FA0000         mov word [bp-0x6],0x0
01546a  EB0F               jmp short 0x547b
01546c  8B46EA             mov ax,[bp-0x16]
01546f  A3F21F             mov [0x1ff2],ax
015472  C646E901           mov byte [bp-0x17],0x1
015476  C746FA0200         mov word [bp-0x6],0x2
01547b  EB00               jmp short 0x547d
01547d  837EFA02           cmp word [bp-0x6],byte +0x2
015481  7403               jz 0x15486
015483  E933FE             jmp 0x152b9
015486  8A46E9             mov al,[bp-0x17]
015489  EB00               jmp short 0x548b
01548b  8BE5               mov sp,bp
01548d  5D                 pop bp
01548e  CB                 retf
01548f  55                 push bp
015490  8BEC               mov bp,sp
015492  83EC02             sub sp,byte +0x2
015495  C746FE0000         mov word [bp-0x2],0x0
01549a  E9CE00             jmp 0x1556b
01549d  8B46FE             mov ax,[bp-0x2]
0154a0  BA0A00             mov dx,0xa
0154a3  F7E2               mul dx
0154a5  C45E06             les bx,[bp+0x6]
0154a8  03D8               add bx,ax
0154aa  268A07             mov al,[es:bx]
0154ad  50                 push ax
0154ae  8B46FE             mov ax,[bp-0x2]
0154b1  BA0A00             mov dx,0xa
0154b4  F7E2               mul dx
0154b6  8BD8               mov bx,ax
0154b8  81C3EA1F           add bx,0x1fea
0154bc  8CD8               mov ax,ds
0154be  8EC0               mov es,ax
0154c0  58                 pop ax
0154c1  268807             mov [es:bx],al
0154c4  8B46FE             mov ax,[bp-0x2]
0154c7  BA0A00             mov dx,0xa
0154ca  F7E2               mul dx
0154cc  C45E06             les bx,[bp+0x6]
0154cf  03D8               add bx,ax
0154d1  268B4702           mov ax,[es:bx+0x2]
0154d5  50                 push ax
0154d6  8B46FE             mov ax,[bp-0x2]
0154d9  BA0A00             mov dx,0xa
0154dc  F7E2               mul dx
0154de  8BD8               mov bx,ax
0154e0  81C3EA1F           add bx,0x1fea
0154e4  8CD8               mov ax,ds
0154e6  8EC0               mov es,ax
0154e8  58                 pop ax
0154e9  26894702           mov [es:bx+0x2],ax
0154ed  8B46FE             mov ax,[bp-0x2]
0154f0  BA0A00             mov dx,0xa
0154f3  F7E2               mul dx
0154f5  C45E06             les bx,[bp+0x6]
0154f8  03D8               add bx,ax
0154fa  268B4704           mov ax,[es:bx+0x4]
0154fe  50                 push ax
0154ff  8B46FE             mov ax,[bp-0x2]
015502  BA0A00             mov dx,0xa
015505  F7E2               mul dx
015507  8BD8               mov bx,ax
015509  81C3EA1F           add bx,0x1fea
01550d  8CD8               mov ax,ds
01550f  8EC0               mov es,ax
015511  58                 pop ax
015512  26894704           mov [es:bx+0x4],ax
015516  8B46FE             mov ax,[bp-0x2]
015519  BA0A00             mov dx,0xa
01551c  F7E2               mul dx
01551e  C45E06             les bx,[bp+0x6]
015521  03D8               add bx,ax
015523  268B4706           mov ax,[es:bx+0x6]
015527  50                 push ax
015528  8B46FE             mov ax,[bp-0x2]
01552b  BA0A00             mov dx,0xa
01552e  F7E2               mul dx
015530  8BD8               mov bx,ax
015532  81C3EA1F           add bx,0x1fea
015536  8CD8               mov ax,ds
015538  8EC0               mov es,ax
01553a  58                 pop ax
01553b  26894706           mov [es:bx+0x6],ax
01553f  8B46FE             mov ax,[bp-0x2]
015542  BA0A00             mov dx,0xa
015545  F7E2               mul dx
015547  C45E06             les bx,[bp+0x6]
01554a  03D8               add bx,ax
01554c  268B4708           mov ax,[es:bx+0x8]
015550  50                 push ax
015551  8B46FE             mov ax,[bp-0x2]
015554  BA0A00             mov dx,0xa
015557  F7E2               mul dx
015559  8BD8               mov bx,ax
01555b  81C3EA1F           add bx,0x1fea
01555f  8CD8               mov ax,ds
015561  8EC0               mov es,ax
015563  58                 pop ax
015564  26894708           mov [es:bx+0x8],ax
015568  FF46FE             inc word [bp-0x2]
01556b  837EFE06           cmp word [bp-0x2],byte +0x6
01556f  7D03               jnl 0x15574
015571  E929FF             jmp 0x1549d
015574  8BE5               mov sp,bp
015576  5D                 pop bp
015577  CB                 retf
015578  55                 push bp
015579  8BEC               mov bp,sp
01557b  83EC04             sub sp,byte +0x4
01557e  C746FE0000         mov word [bp-0x2],0x0
015583  C746FC0000         mov word [bp-0x4],0x0
015588  EB53               jmp short 0x55dd
01558a  8B46FE             mov ax,[bp-0x2]
01558d  BA0A00             mov dx,0xa
015590  F7E2               mul dx
015592  8BD8               mov bx,ax
015594  81C3EA1F           add bx,0x1fea
015598  8CD8               mov ax,ds
01559a  8EC0               mov es,ax
01559c  268A07             mov al,[es:bx]
01559f  8B5EFC             mov bx,[bp-0x4]
0155a2  88875A5A           mov [bx+0x5a5a],al
0155a6  837EFE02           cmp word [bp-0x2],byte +0x2
0155aa  742B               jz 0x155d7
0155ac  8B46FE             mov ax,[bp-0x2]
0155af  BA0A00             mov dx,0xa
0155b2  F7E2               mul dx
0155b4  8BD8               mov bx,ax
0155b6  81C3EA1F           add bx,0x1fea
0155ba  8CD8               mov ax,ds
0155bc  8EC0               mov es,ax
0155be  26837F0601         cmp word [es:bx+0x6],byte +0x1
0155c3  750A               jnz 0x155cf
0155c5  8B5EFC             mov bx,[bp-0x4]
0155c8  C687605A01         mov byte [bx+0x5a60],0x1
0155cd  EB08               jmp short 0x55d7
0155cf  8B5EFC             mov bx,[bp-0x4]
0155d2  C687605A00         mov byte [bx+0x5a60],0x0
0155d7  FF46FC             inc word [bp-0x4]
0155da  FF46FE             inc word [bp-0x2]
0155dd  837EFE06           cmp word [bp-0x2],byte +0x6
0155e1  7CA7               jl 0x1558a
0155e3  C746FE0000         mov word [bp-0x2],0x0
0155e8  C746FC0000         mov word [bp-0x4],0x0
0155ed  EB44               jmp short 0x5633
0155ef  8B46FE             mov ax,[bp-0x2]
0155f2  BA0A00             mov dx,0xa
0155f5  F7E2               mul dx
0155f7  8BD8               mov bx,ax
0155f9  81C3EA1F           add bx,0x1fea
0155fd  8CD8               mov ax,ds
0155ff  8EC0               mov es,ax
015601  268B4702           mov ax,[es:bx+0x2]
015605  8B5EFC             mov bx,[bp-0x4]
015608  D1E3               shl bx,1
01560a  8987665A           mov [bx+0x5a66],ax
01560e  8B46FE             mov ax,[bp-0x2]
015611  BA0A00             mov dx,0xa
015614  F7E2               mul dx
015616  8BD8               mov bx,ax
015618  81C3EA1F           add bx,0x1fea
01561c  8CD8               mov ax,ds
01561e  8EC0               mov es,ax
015620  268B4704           mov ax,[es:bx+0x4]
015624  8B5EFC             mov bx,[bp-0x4]
015627  D1E3               shl bx,1
015629  8987705A           mov [bx+0x5a70],ax
01562d  FF46FC             inc word [bp-0x4]
015630  FF46FE             inc word [bp-0x2]
015633  837EFE05           cmp word [bp-0x2],byte +0x5
015637  7CB6               jl 0x155ef
015639  C746FC0000         mov word [bp-0x4],0x0
01563e  EB33               jmp short 0x5673
015640  B80100             mov ax,0x1
015643  8A4EFC             mov cl,[bp-0x4]
015646  D3E0               shl ax,cl
015648  23061020           and ax,[0x2010]
01564c  8A4EFC             mov cl,[bp-0x4]
01564f  D3F8               sar ax,cl
015651  8B5EFC             mov bx,[bp-0x4]
015654  88877C5A           mov [bx+0x5a7c],al
015658  B80100             mov ax,0x1
01565b  8A4EFC             mov cl,[bp-0x4]
01565e  D3E0               shl ax,cl
015660  23061A20           and ax,[0x201a]
015664  8A4EFC             mov cl,[bp-0x4]
015667  D3F8               sar ax,cl
015669  8B5EFC             mov bx,[bp-0x4]
01566c  8887805A           mov [bx+0x5a80],al
015670  FF46FC             inc word [bp-0x4]
015673  837EFC04           cmp word [bp-0x4],byte +0x4
015677  7CC7               jl 0x15640
015679  A1F21F             mov ax,[0x1ff2]
01567c  A37A5A             mov [0x5a7a],ax
01567f  8BE5               mov sp,bp
015681  5D                 pop bp
015682  CB                 retf
015683  55                 push bp
015684  8BEC               mov bp,sp
015686  83EC12             sub sp,byte +0x12
015689  C646F300           mov byte [bp-0xd],0x0
01568d  C746F4C000         mov word [bp-0xc],0xc0
015692  16                 push ss
015693  8D46F6             lea ax,[bp-0xa]
015696  50                 push ax
015697  1E                 push ds
015698  B8D422             mov ax,0x22d4
01569b  50                 push ax
01569c  B90100             mov cx,0x1
01569f  9A40260000         call 0x0:0x2640
0156a4  16                 push ss
0156a5  8D46F8             lea ax,[bp-0x8]
0156a8  50                 push ax
0156a9  1E                 push ds
0156aa  B8D622             mov ax,0x22d6
0156ad  50                 push ax
0156ae  B90800             mov cx,0x8
0156b1  9A40260000         call 0x0:0x2640
0156b6  FF4606             inc word [bp+0x6]
0156b9  8B4606             mov ax,[bp+0x6]
0156bc  8946F0             mov [bp-0x10],ax
0156bf  1E                 push ds
0156c0  B8FD29             mov ax,0x29fd
0156c3  50                 push ax
0156c4  9AE30A7E0A         call 0xa7e:0xae3
0156c9  83C404             add sp,byte +0x4
0156cc  B81900             mov ax,0x19
0156cf  50                 push ax
0156d0  B80500             mov ax,0x5
0156d3  50                 push ax
0156d4  9A85360000         call 0x0:0x3685
0156d9  83C404             add sp,byte +0x4
0156dc  1E                 push ds
0156dd  B80F2A             mov ax,0x2a0f
0156e0  50                 push ax
0156e1  9ADF008B13         call 0x138b:0xdf
0156e6  83C404             add sp,byte +0x4
0156e9  8B1E5E5F           mov bx,[0x5f5e]
0156ed  43                 inc bx
0156ee  D1E3               shl bx,1
0156f0  D1E3               shl bx,1
0156f2  FFB74020           push word [bx+0x2040]
0156f6  FFB73E20           push word [bx+0x203e]
0156fa  9ADF008B13         call 0x138b:0xdf
0156ff  83C404             add sp,byte +0x4
015702  B82500             mov ax,0x25
015705  50                 push ax
015706  B80500             mov ax,0x5
015709  50                 push ax
01570a  9A85360000         call 0x0:0x3685
01570f  83C404             add sp,byte +0x4
015712  1E                 push ds
015713  B8232A             mov ax,0x2a23
015716  50                 push ax
015717  9ADF008B13         call 0x138b:0xdf
01571c  83C404             add sp,byte +0x4
01571f  1E                 push ds
015720  B82A0F             mov ax,0xf2a
015723  50                 push ax
015724  1E                 push ds
015725  B8EA61             mov ax,0x61ea
015728  50                 push ax
015729  9A0900FE24         call 0x24fe:0x9
01572e  83C408             add sp,byte +0x8
015731  1E                 push ds
015732  B8332A             mov ax,0x2a33
015735  50                 push ax
015736  1E                 push ds
015737  B8EA61             mov ax,0x61ea
01573a  50                 push ax
01573b  9A0A00F524         call 0x24f5:0xa
015740  83C408             add sp,byte +0x8
015743  1E                 push ds
015744  B8EA61             mov ax,0x61ea
015747  50                 push ax
015748  9A58067E0A         call 0xa7e:0x658
01574d  83C404             add sp,byte +0x4
015750  C746F83100         mov word [bp-0x8],0x31
015755  E98400             jmp 0x157dc
015758  FF36AC5A           push word [0x5aac]
01575c  9A0800FF1C         call 0x1cff:0x8
015761  FF76F0             push word [bp-0x10]
015764  16                 push ss
015765  8D46F8             lea ax,[bp-0x8]
015768  50                 push ax
015769  16                 push ss
01576a  8D46EF             lea ax,[bp-0x11]
01576d  50                 push ax
01576e  FF76F4             push word [bp-0xc]
015771  1E                 push ds
015772  B83E20             mov ax,0x203e
015775  50                 push ax
015776  16                 push ss
015777  8D46F6             lea ax,[bp-0xa]
01577a  50                 push ax
01577b  9ADB0B430D         call 0xd43:0xbdb
015780  83C414             add sp,byte +0x14
015783  48                 dec ax
015784  8946F0             mov [bp-0x10],ax
015787  8B46F4             mov ax,[bp-0xc]
01578a  0D1000             or ax,0x10
01578d  8946F4             mov [bp-0xc],ax
015790  8A46EF             mov al,[bp-0x11]
015793  B400               mov ah,0x0
015795  3D0D00             cmp ax,0xd
015798  7413               jz 0x157ad
01579a  3D1B00             cmp ax,0x1b
01579d  7402               jz 0x157a1
01579f  EB39               jmp short 0x57da
0157a1  C646F301           mov byte [bp-0xd],0x1
0157a5  8B4606             mov ax,[bp+0x6]
0157a8  8946F0             mov [bp-0x10],ax
0157ab  EB2F               jmp short 0x57dc
0157ad  C646F301           mov byte [bp-0xd],0x1
0157b1  1E                 push ds
0157b2  8B46F0             mov ax,[bp-0x10]
0157b5  BA3C00             mov dx,0x3c
0157b8  F7E2               mul dx
0157ba  051A1D             add ax,0x1d1a
0157bd  50                 push ax
0157be  0E                 push cs
0157bf  E8CDFC             call 0x1548f
0157c2  83C404             add sp,byte +0x4
0157c5  8B46F0             mov ax,[bp-0x10]
0157c8  A35E5F             mov [0x5f5e],ax
0157cb  1E                 push ds
0157cc  B86C58             mov ax,0x586c
0157cf  50                 push ax
0157d0  9A5406A20E         call 0xea2:0x654
0157d5  83C404             add sp,byte +0x4
0157d8  EB02               jmp short 0x57dc
0157da  EB00               jmp short 0x57dc
0157dc  807EF300           cmp byte [bp-0xd],0x0
0157e0  7503               jnz 0x157e5
0157e2  E973FF             jmp 0x15758
0157e5  9A29007E0A         call 0xa7e:0x29
0157ea  8BE5               mov sp,bp
0157ec  5D                 pop bp
0157ed  CB                 retf
0157ee  55                 push bp
0157ef  8BEC               mov bp,sp
0157f1  83EC24             sub sp,byte +0x24
0157f4  16                 push ss
0157f5  8D46DE             lea ax,[bp-0x22]
0157f8  50                 push ax
0157f9  1E                 push ds
0157fa  B8DE22             mov ax,0x22de
0157fd  50                 push ax
0157fe  B91200             mov cx,0x12
015801  9A40260000         call 0x0:0x2640
015806  C646F100           mov byte [bp-0xf],0x0
01580a  C746F2C000         mov word [bp-0xe],0xc0
01580f  16                 push ss
015810  8D46F4             lea ax,[bp-0xc]
015813  50                 push ax
015814  1E                 push ds
015815  B8F222             mov ax,0x22f2
015818  50                 push ax
015819  B90200             mov cx,0x2
01581c  9A40260000         call 0x0:0x2640
015821  C646F701           mov byte [bp-0x9],0x1
015825  16                 push ss
015826  8D46F8             lea ax,[bp-0x8]
015829  50                 push ax
01582a  1E                 push ds
01582b  B8F422             mov ax,0x22f4
01582e  50                 push ax
01582f  B90800             mov cx,0x8
015832  9A40260000         call 0x0:0x2640
015837  8CD3               mov bx,ss
015839  8EC3               mov es,bx
01583b  8D5EDE             lea bx,[bp-0x22]
01583e  8C060605           mov [0x506],es
015842  891E0405           mov [0x504],bx
015846  E9F700             jmp 0x15940
015849  807EF700           cmp byte [bp-0x9],0x0
01584d  7464               jz 0x158b3
01584f  1E                 push ds
015850  B8402A             mov ax,0x2a40
015853  50                 push ax
015854  9AE30A7E0A         call 0xa7e:0xae3
015859  83C404             add sp,byte +0x4
01585c  B82900             mov ax,0x29
01585f  50                 push ax
015860  B80500             mov ax,0x5
015863  50                 push ax
015864  9A85360000         call 0x0:0x3685
015869  83C404             add sp,byte +0x4
01586c  1E                 push ds
01586d  B8542A             mov ax,0x2a54
015870  50                 push ax
015871  9ADF008B13         call 0x138b:0xdf
015876  83C404             add sp,byte +0x4
015879  1E                 push ds
01587a  B82A0F             mov ax,0xf2a
01587d  50                 push ax
01587e  1E                 push ds
01587f  B86A62             mov ax,0x626a
015882  50                 push ax
015883  9A0900FE24         call 0x24fe:0x9
015888  83C408             add sp,byte +0x8
01588b  1E                 push ds
01588c  B8742A             mov ax,0x2a74
01588f  50                 push ax
015890  1E                 push ds
015891  B86A62             mov ax,0x626a
015894  50                 push ax
015895  9A0A00F524         call 0x24f5:0xa
01589a  83C408             add sp,byte +0x8
01589d  1E                 push ds
01589e  B86A62             mov ax,0x626a
0158a1  50                 push ax
0158a2  9A58067E0A         call 0xa7e:0x658
0158a7  83C404             add sp,byte +0x4
0158aa  8166F2EFFF         and word [bp-0xe],0xffef
0158af  C646F700           mov byte [bp-0x9],0x0
0158b3  FF36AC5A           push word [0x5aac]
0158b7  9A0800FF1C         call 0x1cff:0x8
0158bc  FF36F022           push word [0x22f0]
0158c0  16                 push ss
0158c1  8D46F8             lea ax,[bp-0x8]
0158c4  50                 push ax
0158c5  16                 push ss
0158c6  8D46DD             lea ax,[bp-0x23]
0158c9  50                 push ax
0158ca  FF76F2             push word [bp-0xe]
0158cd  1E                 push ds
0158ce  B8E804             mov ax,0x4e8
0158d1  50                 push ax
0158d2  16                 push ss
0158d3  8D46F4             lea ax,[bp-0xc]
0158d6  50                 push ax
0158d7  9ADB0B430D         call 0xd43:0xbdb
0158dc  83C414             add sp,byte +0x14
0158df  A3F022             mov [0x22f0],ax
0158e2  8B46F2             mov ax,[bp-0xe]
0158e5  0D1000             or ax,0x10
0158e8  8946F2             mov [bp-0xe],ax
0158eb  8A46DD             mov al,[bp-0x23]
0158ee  B400               mov ah,0x0
0158f0  3D0D00             cmp ax,0xd
0158f3  7412               jz 0x15907
0158f5  3D1B00             cmp ax,0x1b
0158f8  7407               jz 0x15901
0158fa  3D2000             cmp ax,0x20
0158fd  7408               jz 0x15907
0158ff  EB3D               jmp short 0x593e
015901  C646F101           mov byte [bp-0xf],0x1
015905  EB39               jmp short 0x5940
015907  833EF02207         cmp word [0x22f0],byte +0x7
01590c  7514               jnz 0x15922
01590e  0E                 push cs
01590f  E8F0F5             call 0x14f02
015912  0AC0               or al,al
015914  7406               jz 0x1591c
015916  C646F101           mov byte [bp-0xf],0x1
01591a  EB04               jmp short 0x5920
01591c  C646F701           mov byte [bp-0x9],0x1
015920  EB1A               jmp short 0x593c
015922  9A29007E0A         call 0xa7e:0x29
015927  A1F022             mov ax,[0x22f0]
01592a  48                 dec ax
01592b  50                 push ax
01592c  9AF100200A         call 0xa20:0xf1
015931  44                 inc sp
015932  44                 inc sp
015933  9A29007E0A         call 0xa7e:0x29
015938  C646F701           mov byte [bp-0x9],0x1
01593c  EB02               jmp short 0x5940
01593e  EB00               jmp short 0x5940
015940  807EF100           cmp byte [bp-0xf],0x0
015944  7503               jnz 0x15949
015946  E900FF             jmp 0x15849
015949  9A29007E0A         call 0xa7e:0x29
01594e  8C1E0605           mov [0x506],ds
015952  C7060405CE04       mov word [0x504],0x4ce
015958  A1F022             mov ax,[0x22f0]
01595b  EB00               jmp short 0x595d
01595d  8BE5               mov sp,bp
01595f  5D                 pop bp
015960  CB                 retf
015961  55                 push bp
015962  8BEC               mov bp,sp
015964  83EC04             sub sp,byte +0x4
015967  8B4606             mov ax,[bp+0x6]
01596a  BA0A00             mov dx,0xa
01596d  F7E2               mul dx
01596f  8BD8               mov bx,ax
015971  81C3EA1F           add bx,0x1fea
015975  8CD8               mov ax,ds
015977  8EC0               mov es,ax
015979  26803F00           cmp byte [es:bx],0x0
01597d  741F               jz 0x1599e
01597f  1E                 push ds
015980  B8812A             mov ax,0x2a81
015983  50                 push ax
015984  8B4606             mov ax,[bp+0x6]
015987  BA2A00             mov dx,0x2a
01598a  F7E2               mul dx
01598c  05321A             add ax,0x1a32
01598f  8CDA               mov dx,ds
015991  40                 inc ax
015992  52                 push dx
015993  50                 push ax
015994  9A0900FE24         call 0x24fe:0x9
015999  83C408             add sp,byte +0x8
01599c  EB1D               jmp short 0x59bb
01599e  1E                 push ds
01599f  B8872A             mov ax,0x2a87
0159a2  50                 push ax
0159a3  8B4606             mov ax,[bp+0x6]
0159a6  BA2A00             mov dx,0x2a
0159a9  F7E2               mul dx
0159ab  05321A             add ax,0x1a32
0159ae  8CDA               mov dx,ds
0159b0  40                 inc ax
0159b1  52                 push dx
0159b2  50                 push ax
0159b3  9A0900FE24         call 0x24fe:0x9
0159b8  83C408             add sp,byte +0x8
0159bb  837E0605           cmp word [bp+0x6],byte +0x5
0159bf  751E               jnz 0x159df
0159c1  0E                 push cs
0159c2  E8A8EB             call 0x1456d
0159c5  3D0100             cmp ax,0x1
0159c8  7F12               jg 0x159dc
0159ca  1E                 push ds
0159cb  B88C2A             mov ax,0x2a8c
0159ce  50                 push ax
0159cf  1E                 push ds
0159d0  B8051B             mov ax,0x1b05
0159d3  50                 push ax
0159d4  9A0900FE24         call 0x24fe:0x9
0159d9  83C408             add sp,byte +0x8
0159dc  E92902             jmp 0x15c08
0159df  8B4606             mov ax,[bp+0x6]
0159e2  BA2A00             mov dx,0x2a
0159e5  F7E2               mul dx
0159e7  05321A             add ax,0x1a32
0159ea  8CDA               mov dx,ds
0159ec  050700             add ax,0x7
0159ef  52                 push dx
0159f0  50                 push ax
0159f1  8B4606             mov ax,[bp+0x6]
0159f4  BA0A00             mov dx,0xa
0159f7  F7E2               mul dx
0159f9  8BD8               mov bx,ax
0159fb  81C3EA1F           add bx,0x1fea
0159ff  8CD8               mov ax,ds
015a01  8EC0               mov es,ax
015a03  26FF7702           push word [es:bx+0x2]
015a07  9A82067E0A         call 0xa7e:0x682
015a0c  83C406             add sp,byte +0x6
015a0f  B80500             mov ax,0x5
015a12  50                 push ax
015a13  8B4606             mov ax,[bp+0x6]
015a16  BA2A00             mov dx,0x2a
015a19  F7E2               mul dx
015a1b  05321A             add ax,0x1a32
015a1e  8CDA               mov dx,ds
015a20  050700             add ax,0x7
015a23  52                 push dx
015a24  50                 push ax
015a25  9A95087E0A         call 0xa7e:0x895
015a2a  83C406             add sp,byte +0x6
015a2d  8B4606             mov ax,[bp+0x6]
015a30  BA2A00             mov dx,0x2a
015a33  F7E2               mul dx
015a35  8BD8               mov bx,ax
015a37  81C3321A           add bx,0x1a32
015a3b  8CD8               mov ax,ds
015a3d  8EC0               mov es,ax
015a3f  26C6470B20         mov byte [es:bx+0xb],0x20
015a44  1E                 push ds
015a45  B8922A             mov ax,0x2a92
015a48  50                 push ax
015a49  8B4606             mov ax,[bp+0x6]
015a4c  BA2A00             mov dx,0x2a
015a4f  F7E2               mul dx
015a51  05321A             add ax,0x1a32
015a54  8CDA               mov dx,ds
015a56  050E00             add ax,0xe
015a59  52                 push dx
015a5a  50                 push ax
015a5b  9A0900FE24         call 0x24fe:0x9
015a60  83C408             add sp,byte +0x8
015a63  8B4606             mov ax,[bp+0x6]
015a66  BA2A00             mov dx,0x2a
015a69  F7E2               mul dx
015a6b  05321A             add ax,0x1a32
015a6e  8CDA               mov dx,ds
015a70  050E00             add ax,0xe
015a73  52                 push dx
015a74  50                 push ax
015a75  8B4606             mov ax,[bp+0x6]
015a78  BA0A00             mov dx,0xa
015a7b  F7E2               mul dx
015a7d  8BD8               mov bx,ax
015a7f  81C3EA1F           add bx,0x1fea
015a83  8CD8               mov ax,ds
015a85  8EC0               mov es,ax
015a87  26FF7704           push word [es:bx+0x4]
015a8b  9A82067E0A         call 0xa7e:0x682
015a90  83C406             add sp,byte +0x6
015a93  8B4606             mov ax,[bp+0x6]
015a96  BA2A00             mov dx,0x2a
015a99  F7E2               mul dx
015a9b  05321A             add ax,0x1a32
015a9e  8CDA               mov dx,ds
015aa0  050700             add ax,0x7
015aa3  52                 push dx
015aa4  50                 push ax
015aa5  9A0C00F924         call 0x24f9:0xc
015aaa  83C404             add sp,byte +0x4
015aad  8946FE             mov [bp-0x2],ax
015ab0  3D0C00             cmp ax,0xc
015ab3  7D1A               jnl 0x15acf
015ab5  8B4606             mov ax,[bp+0x6]
015ab8  BA2A00             mov dx,0x2a
015abb  F7E2               mul dx
015abd  8BD8               mov bx,ax
015abf  81C3321A           add bx,0x1a32
015ac3  8CD8               mov ax,ds
015ac5  8EC0               mov es,ax
015ac7  035EFE             add bx,[bp-0x2]
015aca  26C6470720         mov byte [es:bx+0x7],0x20
015acf  8B4606             mov ax,[bp+0x6]
015ad2  BA0A00             mov dx,0xa
015ad5  F7E2               mul dx
015ad7  8BD8               mov bx,ax
015ad9  81C3EA1F           add bx,0x1fea
015add  8CD8               mov ax,ds
015adf  8EC0               mov es,ax
015ae1  26F747060100       test word [es:bx+0x6],0x1
015ae7  7421               jz 0x15b0a
015ae9  1E                 push ds
015aea  B8972A             mov ax,0x2a97
015aed  50                 push ax
015aee  8B4606             mov ax,[bp+0x6]
015af1  BA2A00             mov dx,0x2a
015af4  F7E2               mul dx
015af6  05321A             add ax,0x1a32
015af9  8CDA               mov dx,ds
015afb  051300             add ax,0x13
015afe  52                 push dx
015aff  50                 push ax
015b00  9A0900FE24         call 0x24fe:0x9
015b05  83C408             add sp,byte +0x8
015b08  EB39               jmp short 0x5b43
015b0a  8B4606             mov ax,[bp+0x6]
015b0d  BA0A00             mov dx,0xa
015b10  F7E2               mul dx
015b12  8BD8               mov bx,ax
015b14  81C3EA1F           add bx,0x1fea
015b18  8CD8               mov ax,ds
015b1a  8EC0               mov es,ax
015b1c  26F747060200       test word [es:bx+0x6],0x2
015b22  741F               jz 0x15b43
015b24  1E                 push ds
015b25  B8A22A             mov ax,0x2aa2
015b28  50                 push ax
015b29  8B4606             mov ax,[bp+0x6]
015b2c  BA2A00             mov dx,0x2a
015b2f  F7E2               mul dx
015b31  05321A             add ax,0x1a32
015b34  8CDA               mov dx,ds
015b36  051300             add ax,0x13
015b39  52                 push dx
015b3a  50                 push ax
015b3b  9A0900FE24         call 0x24fe:0x9
015b40  83C408             add sp,byte +0x8
015b43  837E0600           cmp word [bp+0x6],byte +0x0
015b47  754F               jnz 0x15b98
015b49  8B4606             mov ax,[bp+0x6]
015b4c  BA2A00             mov dx,0x2a
015b4f  F7E2               mul dx
015b51  05321A             add ax,0x1a32
015b54  8CDA               mov dx,ds
015b56  052500             add ax,0x25
015b59  52                 push dx
015b5a  50                 push ax
015b5b  8B4606             mov ax,[bp+0x6]
015b5e  BA0A00             mov dx,0xa
015b61  F7E2               mul dx
015b63  8BD8               mov bx,ax
015b65  81C3EA1F           add bx,0x1fea
015b69  8CD8               mov ax,ds
015b6b  8EC0               mov es,ax
015b6d  26FF7708           push word [es:bx+0x8]
015b71  9A82067E0A         call 0xa7e:0x682
015b76  83C406             add sp,byte +0x6
015b79  1E                 push ds
015b7a  B8AD2A             mov ax,0x2aad
015b7d  50                 push ax
015b7e  8B4606             mov ax,[bp+0x6]
015b81  BA2A00             mov dx,0x2a
015b84  F7E2               mul dx
015b86  05321A             add ax,0x1a32
015b89  8CDA               mov dx,ds
015b8b  051E00             add ax,0x1e
015b8e  52                 push dx
015b8f  50                 push ax
015b90  9A0A00F524         call 0x24f5:0xa
015b95  83C408             add sp,byte +0x8
015b98  837E0603           cmp word [bp+0x6],byte +0x3
015b9c  7406               jz 0x15ba4
015b9e  837E0604           cmp word [bp+0x6],byte +0x4
015ba2  7564               jnz 0x15c08
015ba4  C746FE0000         mov word [bp-0x2],0x0
015ba9  EB57               jmp short 0x5c02
015bab  B80100             mov ax,0x1
015bae  8A4EFE             mov cl,[bp-0x2]
015bb1  D3E0               shl ax,cl
015bb3  50                 push ax
015bb4  8B4606             mov ax,[bp+0x6]
015bb7  BA0A00             mov dx,0xa
015bba  F7E2               mul dx
015bbc  8BD8               mov bx,ax
015bbe  81C3EA1F           add bx,0x1fea
015bc2  8CD8               mov ax,ds
015bc4  8EC0               mov es,ax
015bc6  58                 pop ax
015bc7  26854708           test [es:bx+0x8],ax
015bcb  740C               jz 0x15bd9
015bcd  8A46FE             mov al,[bp-0x2]
015bd0  D0E0               shl al,1
015bd2  0402               add al,0x2
015bd4  8846FD             mov [bp-0x3],al
015bd7  EB04               jmp short 0x5bdd
015bd9  C646FD20           mov byte [bp-0x3],0x20
015bdd  8A46FD             mov al,[bp-0x3]
015be0  50                 push ax
015be1  8B4606             mov ax,[bp+0x6]
015be4  BA2A00             mov dx,0x2a
015be7  F7E2               mul dx
015be9  8BD8               mov bx,ax
015beb  81C3321A           add bx,0x1a32
015bef  8CD8               mov ax,ds
015bf1  8EC0               mov es,ax
015bf3  8B46FE             mov ax,[bp-0x2]
015bf6  D1E0               shl ax,1
015bf8  03D8               add bx,ax
015bfa  58                 pop ax
015bfb  2688471F           mov [es:bx+0x1f],al
015bff  FF46FE             inc word [bp-0x2]
015c02  837EFE04           cmp word [bp-0x2],byte +0x4
015c06  7CA3               jl 0x15bab
015c08  8BE5               mov sp,bp
015c0a  5D                 pop bp
015c0b  CB                 retf
015c0c  55                 push bp
015c0d  8BEC               mov bp,sp
015c0f  83EC04             sub sp,byte +0x4
015c12  C746FE0000         mov word [bp-0x2],0x0
015c17  C746FC0000         mov word [bp-0x4],0x0
015c1c  EB66               jmp short 0x5c84
015c1e  8B5EFC             mov bx,[bp-0x4]
015c21  8A875A5A           mov al,[bx+0x5a5a]
015c25  50                 push ax
015c26  8B46FE             mov ax,[bp-0x2]
015c29  BA0A00             mov dx,0xa
015c2c  F7E2               mul dx
015c2e  8BD8               mov bx,ax
015c30  81C3EA1F           add bx,0x1fea
015c34  8CD8               mov ax,ds
015c36  8EC0               mov es,ax
015c38  58                 pop ax
015c39  268807             mov [es:bx],al
015c3c  837EFE02           cmp word [bp-0x2],byte +0x2
015c40  743C               jz 0x15c7e
015c42  8B5EFC             mov bx,[bp-0x4]
015c45  80BF605A00         cmp byte [bx+0x5a60],0x0
015c4a  741A               jz 0x15c66
015c4c  8B46FE             mov ax,[bp-0x2]
015c4f  BA0A00             mov dx,0xa
015c52  F7E2               mul dx
015c54  8BD8               mov bx,ax
015c56  81C3EA1F           add bx,0x1fea
015c5a  8CD8               mov ax,ds
015c5c  8EC0               mov es,ax
015c5e  26C747060100       mov word [es:bx+0x6],0x1
015c64  EB18               jmp short 0x5c7e
015c66  8B46FE             mov ax,[bp-0x2]
015c69  BA0A00             mov dx,0xa
015c6c  F7E2               mul dx
015c6e  8BD8               mov bx,ax
015c70  81C3EA1F           add bx,0x1fea
015c74  8CD8               mov ax,ds
015c76  8EC0               mov es,ax
015c78  26C747060200       mov word [es:bx+0x6],0x2
015c7e  FF46FC             inc word [bp-0x4]
015c81  FF46FE             inc word [bp-0x2]
015c84  837EFE06           cmp word [bp-0x2],byte +0x6
015c88  7C94               jl 0x15c1e
015c8a  C746FE0000         mov word [bp-0x2],0x0
015c8f  C746FC0000         mov word [bp-0x4],0x0
015c94  EB48               jmp short 0x5cde
015c96  8B5EFC             mov bx,[bp-0x4]
015c99  D1E3               shl bx,1
015c9b  8B87665A           mov ax,[bx+0x5a66]
015c9f  50                 push ax
015ca0  8B46FE             mov ax,[bp-0x2]
015ca3  BA0A00             mov dx,0xa
015ca6  F7E2               mul dx
015ca8  8BD8               mov bx,ax
015caa  81C3EA1F           add bx,0x1fea
015cae  8CD8               mov ax,ds
015cb0  8EC0               mov es,ax
015cb2  58                 pop ax
015cb3  26894702           mov [es:bx+0x2],ax
015cb7  8B5EFC             mov bx,[bp-0x4]
015cba  D1E3               shl bx,1
015cbc  8B87705A           mov ax,[bx+0x5a70]
015cc0  50                 push ax
015cc1  8B46FE             mov ax,[bp-0x2]
015cc4  BA0A00             mov dx,0xa
015cc7  F7E2               mul dx
015cc9  8BD8               mov bx,ax
015ccb  81C3EA1F           add bx,0x1fea
015ccf  8CD8               mov ax,ds
015cd1  8EC0               mov es,ax
015cd3  58                 pop ax
015cd4  26894704           mov [es:bx+0x4],ax
015cd8  FF46FC             inc word [bp-0x4]
015cdb  FF46FE             inc word [bp-0x2]
015cde  837EFE05           cmp word [bp-0x2],byte +0x5
015ce2  7CB2               jl 0x15c96
015ce4  33C0               xor ax,ax
015ce6  A31A20             mov [0x201a],ax
015ce9  A31020             mov [0x2010],ax
015cec  C746FC0000         mov word [bp-0x4],0x0
015cf1  EB27               jmp short 0x5d1a
015cf3  8B5EFC             mov bx,[bp-0x4]
015cf6  8A877C5A           mov al,[bx+0x5a7c]
015cfa  B400               mov ah,0x0
015cfc  8A4EFC             mov cl,[bp-0x4]
015cff  D3E0               shl ax,cl
015d01  09061020           or [0x2010],ax
015d05  8B5EFC             mov bx,[bp-0x4]
015d08  8A87805A           mov al,[bx+0x5a80]
015d0c  B400               mov ah,0x0
015d0e  8A4EFC             mov cl,[bp-0x4]
015d11  D3E0               shl ax,cl
015d13  09061A20           or [0x201a],ax
015d17  FF46FC             inc word [bp-0x4]
015d1a  837EFC04           cmp word [bp-0x4],byte +0x4
015d1e  7CD3               jl 0x15cf3
