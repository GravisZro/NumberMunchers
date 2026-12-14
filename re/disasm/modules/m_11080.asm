011080  55                 push bp
011081  8BEC               mov bp,sp
011083  83EC02             sub sp,byte +0x2
011086  8B4608             mov ax,[bp+0x8]
011089  051E00             add ax,0x1e
01108c  50                 push ax
01108d  8B4606             mov ax,[bp+0x6]
011090  053000             add ax,0x30
011093  50                 push ax
011094  FF7608             push word [bp+0x8]
011097  FF7606             push word [bp+0x6]
01109a  9AAC015F0B         call 0xb5f:0x1ac
01109f  83C408             add sp,byte +0x8
0110a2  8846FF             mov [bp-0x1],al
0110a5  8B4608             mov ax,[bp+0x8]
0110a8  050900             add ax,0x9
0110ab  50                 push ax
0110ac  8B4606             mov ax,[bp+0x6]
0110af  40                 inc ax
0110b0  50                 push ax
0110b1  9A85360000         call 0x0:0x3685
0110b6  83C404             add sp,byte +0x4
0110b9  B8F8FF             mov ax,0xfff8
0110bc  50                 push ax
0110bd  33C0               xor ax,ax
0110bf  50                 push ax
0110c0  9A69370000         call 0x0:0x3769
0110c5  83C404             add sp,byte +0x4
0110c8  33C0               xor ax,ax
0110ca  50                 push ax
0110cb  B80800             mov ax,0x8
0110ce  50                 push ax
0110cf  9A69370000         call 0x0:0x3769
0110d4  83C404             add sp,byte +0x4
0110d7  8B4608             mov ax,[bp+0x8]
0110da  40                 inc ax
0110db  50                 push ax
0110dc  8B4606             mov ax,[bp+0x6]
0110df  052700             add ax,0x27
0110e2  50                 push ax
0110e3  9A85360000         call 0x0:0x3685
0110e8  83C404             add sp,byte +0x4
0110eb  33C0               xor ax,ax
0110ed  50                 push ax
0110ee  B80800             mov ax,0x8
0110f1  50                 push ax
0110f2  9A69370000         call 0x0:0x3769
0110f7  83C404             add sp,byte +0x4
0110fa  B80800             mov ax,0x8
0110fd  50                 push ax
0110fe  33C0               xor ax,ax
011100  50                 push ax
011101  9A69370000         call 0x0:0x3769
011106  83C404             add sp,byte +0x4
011109  8B4608             mov ax,[bp+0x8]
01110c  051500             add ax,0x15
01110f  50                 push ax
011110  8B4606             mov ax,[bp+0x6]
011113  052F00             add ax,0x2f
011116  50                 push ax
011117  9A85360000         call 0x0:0x3685
01111c  83C404             add sp,byte +0x4
01111f  B80800             mov ax,0x8
011122  50                 push ax
011123  33C0               xor ax,ax
011125  50                 push ax
011126  9A69370000         call 0x0:0x3769
01112b  83C404             add sp,byte +0x4
01112e  33C0               xor ax,ax
011130  50                 push ax
011131  B8F8FF             mov ax,0xfff8
011134  50                 push ax
011135  9A69370000         call 0x0:0x3769
01113a  83C404             add sp,byte +0x4
01113d  8B4608             mov ax,[bp+0x8]
011140  051500             add ax,0x15
011143  50                 push ax
011144  8B4606             mov ax,[bp+0x6]
011147  40                 inc ax
011148  50                 push ax
011149  9A85360000         call 0x0:0x3685
01114e  83C404             add sp,byte +0x4
011151  B80800             mov ax,0x8
011154  50                 push ax
011155  33C0               xor ax,ax
011157  50                 push ax
011158  9A69370000         call 0x0:0x3769
01115d  83C404             add sp,byte +0x4
011160  33C0               xor ax,ax
011162  50                 push ax
011163  B80800             mov ax,0x8
011166  50                 push ax
011167  9A69370000         call 0x0:0x3769
01116c  83C404             add sp,byte +0x4
01116f  807EFF00           cmp byte [bp-0x1],0x0
011173  7405               jz 0x1117a
011175  9A85065F0B         call 0xb5f:0x685
01117a  8BE5               mov sp,bp
01117c  5D                 pop bp
01117d  CB                 retf
01117e  55                 push bp
01117f  8BEC               mov bp,sp
011181  83EC1A             sub sp,byte +0x1a
011184  C746E60000         mov word [bp-0x1a],0x0
011189  C646FF00           mov byte [bp-0x1],0x0
01118d  803E301500         cmp byte [0x1530],0x0
011192  750C               jnz 0x111a0
011194  803E6C5900         cmp byte [0x596c],0x0
011199  7505               jnz 0x111a0
01119b  C746E61E00         mov word [bp-0x1a],0x1e
0111a0  E97B00             jmp 0x1121e
0111a3  8B5EE6             mov bx,[bp-0x1a]
0111a6  F6873C5AA0         test byte [bx+0x5a3c],0xa0
0111ab  746E               jz 0x1121b
0111ad  C646FF01           mov byte [bp-0x1],0x1
0111b1  8B5EE6             mov bx,[bp-0x1a]
0111b4  F6873C5A80         test byte [bx+0x5a3c],0x80
0111b9  7460               jz 0x1121b
0111bb  8B5EE6             mov bx,[bp-0x1a]
0111be  D1E3               shl bx,1
0111c0  D1E3               shl bx,1
0111c2  81C38C13           add bx,0x138c
0111c6  8CD8               mov ax,ds
0111c8  8EC0               mov es,ax
0111ca  268B07             mov ax,[es:bx]
0111cd  8946EA             mov [bp-0x16],ax
0111d0  8B5EE6             mov bx,[bp-0x1a]
0111d3  D1E3               shl bx,1
0111d5  D1E3               shl bx,1
0111d7  81C38C13           add bx,0x138c
0111db  8CD8               mov ax,ds
0111dd  8EC0               mov es,ax
0111df  268B4702           mov ax,[es:bx+0x2]
0111e3  8946E8             mov [bp-0x18],ax
0111e6  8B46E8             mov ax,[bp-0x18]
0111e9  40                 inc ax
0111ea  8946F0             mov [bp-0x10],ax
0111ed  8B46EA             mov ax,[bp-0x16]
0111f0  40                 inc ax
0111f1  8946EE             mov [bp-0x12],ax
0111f4  8B46E8             mov ax,[bp-0x18]
0111f7  052F00             add ax,0x2f
0111fa  8946F4             mov [bp-0xc],ax
0111fd  8B46EA             mov ax,[bp-0x16]
011200  051D00             add ax,0x1d
011203  8946F2             mov [bp-0xe],ax
011206  16                 push ss
011207  8D46EE             lea ax,[bp-0x12]
01120a  50                 push ax
01120b  9A0900CF10         call 0x10cf:0x9
011210  83C404             add sp,byte +0x4
011213  8B5EE6             mov bx,[bp-0x1a]
011216  808F3C5A20         or byte [bx+0x5a3c],0x20
01121b  FF46E6             inc word [bp-0x1a]
01121e  837EE61E           cmp word [bp-0x1a],byte +0x1e
011222  7D03               jnl 0x11227
011224  E97CFF             jmp 0x111a3
011227  807EFF00           cmp byte [bp-0x1],0x0
01122b  7503               jnz 0x11230
01122d  E99B02             jmp 0x114cb
011230  833EA8590F         cmp word [0x59a8],byte +0xf
011235  7507               jnz 0x1123e
011237  803EBC6100         cmp byte [0x61bc],0x0
01123c  740E               jz 0x1124c
01123e  33C0               xor ax,ax
011240  50                 push ax
011241  0E                 push cs
011242  E88A02             call 0x114cf
011245  44                 inc sp
011246  44                 inc sp
011247  C606BC6100         mov byte [0x61bc],0x0
01124c  FF36AC5A           push word [0x5aac]
011250  9A0800FF1C         call 0x1cff:0x8
011255  C746E60000         mov word [bp-0x1a],0x0
01125a  E92B02             jmp 0x11488
01125d  8B5EE6             mov bx,[bp-0x1a]
011260  F6873C5A20         test byte [bx+0x5a3c],0x20
011265  7503               jnz 0x1126a
011267  E92101             jmp 0x1138b
01126a  8B5EE6             mov bx,[bp-0x1a]
01126d  D1E3               shl bx,1
01126f  83BF005A00         cmp word [bx+0x5a00],byte +0x0
011274  7503               jnz 0x11279
011276  E9A100             jmp 0x1131a
011279  8B5EE6             mov bx,[bp-0x1a]
01127c  F6873C5A50         test byte [bx+0x5a3c],0x50
011281  7403               jz 0x11286
011283  E99400             jmp 0x1131a
011286  8B5EE6             mov bx,[bp-0x1a]
011289  D1E3               shl bx,1
01128b  D1E3               shl bx,1
01128d  81C38C13           add bx,0x138c
011291  8CD8               mov ax,ds
011293  8EC0               mov es,ax
011295  268B07             mov ax,[es:bx]
011298  8946EA             mov [bp-0x16],ax
01129b  8B5EE6             mov bx,[bp-0x1a]
01129e  D1E3               shl bx,1
0112a0  D1E3               shl bx,1
0112a2  81C38C13           add bx,0x138c
0112a6  8CD8               mov ax,ds
0112a8  8EC0               mov es,ax
0112aa  268B4702           mov ax,[es:bx+0x2]
0112ae  8946E8             mov [bp-0x18],ax
0112b1  A0BE61             mov al,[0x61be]
0112b4  B400               mov ah,0x0
0112b6  8BD8               mov bx,ax
0112b8  8A878204           mov al,[bx+0x482]
0112bc  98                 cbw
0112bd  50                 push ax
0112be  33C0               xor ax,ax
0112c0  50                 push ax
0112c1  9A0C00791D         call 0x1d79:0xc
0112c6  1E                 push ds
0112c7  8B46E6             mov ax,[bp-0x1a]
0112ca  BA0600             mov dx,0x6
0112cd  F7E2               mul dx
0112cf  05F060             add ax,0x60f0
0112d2  50                 push ax
0112d3  9A240C7E0A         call 0xa7e:0xc24
0112d8  83C404             add sp,byte +0x4
0112db  50                 push ax
0112dc  B83000             mov ax,0x30
0112df  5A                 pop dx
0112e0  2BC2               sub ax,dx
0112e2  BB0200             mov bx,0x2
0112e5  99                 cwd
0112e6  F7FB               idiv bx
0112e8  0346E8             add ax,[bp-0x18]
0112eb  8946F8             mov [bp-0x8],ax
0112ee  8B46EA             mov ax,[bp-0x16]
0112f1  050C00             add ax,0xc
0112f4  8946FA             mov [bp-0x6],ax
0112f7  FF76FA             push word [bp-0x6]
0112fa  FF76F8             push word [bp-0x8]
0112fd  9A85360000         call 0x0:0x3685
011302  83C404             add sp,byte +0x4
011305  1E                 push ds
011306  8B46E6             mov ax,[bp-0x1a]
011309  BA0600             mov dx,0x6
01130c  F7E2               mul dx
01130e  05F060             add ax,0x60f0
011311  50                 push ax
011312  9ADF008B13         call 0x138b:0xdf
011317  83C404             add sp,byte +0x4
01131a  8B5EE6             mov bx,[bp-0x1a]
01131d  D1E3               shl bx,1
01131f  D1E3               shl bx,1
011321  81C38C13           add bx,0x138c
011325  8CD8               mov ax,ds
011327  8EC0               mov es,ax
011329  268B07             mov ax,[es:bx]
01132c  8946EA             mov [bp-0x16],ax
01132f  8B5EE6             mov bx,[bp-0x1a]
011332  D1E3               shl bx,1
011334  D1E3               shl bx,1
011336  81C38C13           add bx,0x138c
01133a  8CD8               mov ax,ds
01133c  8EC0               mov es,ax
01133e  268B4702           mov ax,[es:bx+0x2]
011342  8946E8             mov [bp-0x18],ax
011345  8B46E8             mov ax,[bp-0x18]
011348  8946F0             mov [bp-0x10],ax
01134b  8B46EA             mov ax,[bp-0x16]
01134e  8946EE             mov [bp-0x12],ax
011351  8B46E8             mov ax,[bp-0x18]
011354  053000             add ax,0x30
011357  8946F4             mov [bp-0xc],ax
01135a  8B46EA             mov ax,[bp-0x16]
01135d  051E00             add ax,0x1e
011360  8946F2             mov [bp-0xe],ax
011363  A0BE61             mov al,[0x61be]
011366  B400               mov ah,0x0
011368  8BD8               mov bx,ax
01136a  8A877E04           mov al,[bx+0x47e]
01136e  98                 cbw
01136f  50                 push ax
011370  9AC1430000         call 0x0:0x43c1
011375  44                 inc sp
011376  44                 inc sp
011377  FF76F2             push word [bp-0xe]
01137a  FF76F4             push word [bp-0xc]
01137d  FF76EE             push word [bp-0x12]
011380  FF76F0             push word [bp-0x10]
011383  9ABE007E0A         call 0xa7e:0xbe
011388  83C408             add sp,byte +0x8
01138b  8B5EE6             mov bx,[bp-0x1a]
01138e  80BF8A5A00         cmp byte [bx+0x5a8a],0x0
011393  7503               jnz 0x11398
011395  E98B00             jmp 0x11423
011398  8B5EE6             mov bx,[bp-0x1a]
01139b  D1E3               shl bx,1
01139d  D1E3               shl bx,1
01139f  81C38C13           add bx,0x138c
0113a3  8CD8               mov ax,ds
0113a5  8EC0               mov es,ax
0113a7  268B07             mov ax,[es:bx]
0113aa  8946EA             mov [bp-0x16],ax
0113ad  8B5EE6             mov bx,[bp-0x1a]
0113b0  D1E3               shl bx,1
0113b2  D1E3               shl bx,1
0113b4  81C38C13           add bx,0x138c
0113b8  8CD8               mov ax,ds
0113ba  8EC0               mov es,ax
0113bc  268B4702           mov ax,[es:bx+0x2]
0113c0  8946E8             mov [bp-0x18],ax
0113c3  8B5EE6             mov bx,[bp-0x1a]
0113c6  80BF8A5A01         cmp byte [bx+0x5a8a],0x1
0113cb  752D               jnz 0x113fa
0113cd  8B5EE6             mov bx,[bp-0x1a]
0113d0  80BF3C5A00         cmp byte [bx+0x5a3c],0x0
0113d5  7423               jz 0x113fa
0113d7  A0BE61             mov al,[0x61be]
0113da  B400               mov ah,0x0
0113dc  8BD8               mov bx,ax
0113de  8A878204           mov al,[bx+0x482]
0113e2  98                 cbw
0113e3  50                 push ax
0113e4  9AC1430000         call 0x0:0x43c1
0113e9  44                 inc sp
0113ea  44                 inc sp
0113eb  FF76EA             push word [bp-0x16]
0113ee  FF76E8             push word [bp-0x18]
0113f1  0E                 push cs
0113f2  E88BFC             call 0x11080
0113f5  83C404             add sp,byte +0x4
0113f8  EB29               jmp short 0x1423
0113fa  8B5EE6             mov bx,[bp-0x1a]
0113fd  80BF8A5A03         cmp byte [bx+0x5a8a],0x3
011402  751F               jnz 0x11423
011404  33C0               xor ax,ax
011406  50                 push ax
011407  9AC1430000         call 0x0:0x43c1
01140c  44                 inc sp
01140d  44                 inc sp
01140e  FF76EA             push word [bp-0x16]
011411  FF76E8             push word [bp-0x18]
011414  0E                 push cs
011415  E868FC             call 0x11080
011418  83C404             add sp,byte +0x4
01141b  8B5EE6             mov bx,[bp-0x1a]
01141e  C6878A5A00         mov byte [bx+0x5a8a],0x0
011423  8B5EE6             mov bx,[bp-0x1a]
011426  F6873C5A08         test byte [bx+0x5a3c],0x8
01142b  7458               jz 0x11485
01142d  8B5EE6             mov bx,[bp-0x1a]
011430  D1E3               shl bx,1
011432  D1E3               shl bx,1
011434  81C38C13           add bx,0x138c
011438  8CD8               mov ax,ds
01143a  8EC0               mov es,ax
01143c  268B07             mov ax,[es:bx]
01143f  8946EA             mov [bp-0x16],ax
011442  8B5EE6             mov bx,[bp-0x1a]
011445  D1E3               shl bx,1
011447  D1E3               shl bx,1
011449  81C38C13           add bx,0x138c
01144d  8CD8               mov ax,ds
01144f  8EC0               mov es,ax
011451  268B4702           mov ax,[es:bx+0x2]
011455  8946E8             mov [bp-0x18],ax
011458  8B46E8             mov ax,[bp-0x18]
01145b  40                 inc ax
01145c  8946F0             mov [bp-0x10],ax
01145f  8B46EA             mov ax,[bp-0x16]
011462  40                 inc ax
011463  8946EE             mov [bp-0x12],ax
011466  8B46E8             mov ax,[bp-0x18]
011469  052F00             add ax,0x2f
01146c  8946F4             mov [bp-0xc],ax
01146f  8B46EA             mov ax,[bp-0x16]
011472  051D00             add ax,0x1d
011475  8946F2             mov [bp-0xe],ax
011478  16                 push ss
011479  8D46EE             lea ax,[bp-0x12]
01147c  50                 push ax
01147d  9A0900CF10         call 0x10cf:0x9
011482  83C404             add sp,byte +0x4
011485  FF46E6             inc word [bp-0x1a]
011488  837EE61E           cmp word [bp-0x1a],byte +0x1e
01148c  7D03               jnl 0x11491
01148e  E9CCFD             jmp 0x1125d
011491  C746EC0000         mov word [bp-0x14],0x0
011496  EB12               jmp short 0x14aa
011498  8B5EEC             mov bx,[bp-0x14]
01149b  D1E3               shl bx,1
01149d  FFB7845A           push word [bx+0x5a84]
0114a1  0E                 push cs
0114a2  E82A00             call 0x114cf
0114a5  44                 inc sp
0114a6  44                 inc sp
0114a7  FF46EC             inc word [bp-0x14]
0114aa  8B46EC             mov ax,[bp-0x14]
0114ad  3B069E59           cmp ax,[0x599e]
0114b1  7CE5               jl 0x11498
0114b3  C746EC0000         mov word [bp-0x14],0x0
0114b8  EB0B               jmp short 0x14c5
0114ba  8B5EEC             mov bx,[bp-0x14]
0114bd  80A73C5A40         and byte [bx+0x5a3c],0x40
0114c2  FF46EC             inc word [bp-0x14]
0114c5  837EEC1E           cmp word [bp-0x14],byte +0x1e
0114c9  7CEF               jl 0x114ba
0114cb  8BE5               mov sp,bp
0114cd  5D                 pop bp
0114ce  CB                 retf
0114cf  55                 push bp
0114d0  8BEC               mov bp,sp
0114d2  83EC04             sub sp,byte +0x4
0114d5  C746FC0000         mov word [bp-0x4],0x0
0114da  C746FE0000         mov word [bp-0x2],0x0
0114df  8B4606             mov ax,[bp+0x6]
0114e2  BA1600             mov dx,0x16
0114e5  F7E2               mul dx
0114e7  8BD8               mov bx,ax
0114e9  81C3A059           add bx,0x59a0
0114ed  8CD8               mov ax,ds
0114ef  8EC0               mov es,ax
0114f1  26837F08FF         cmp word [es:bx+0x8],byte -0x1
0114f6  7503               jnz 0x114fb
0114f8  E99000             jmp 0x1158b
0114fb  8B4606             mov ax,[bp+0x6]
0114fe  BA1600             mov dx,0x16
011501  F7E2               mul dx
011503  8BD8               mov bx,ax
011505  81C3A059           add bx,0x59a0
011509  8CD8               mov ax,ds
01150b  8EC0               mov es,ax
01150d  26837F0400         cmp word [es:bx+0x4],byte +0x0
011512  7C24               jl 0x11538
011514  8B4606             mov ax,[bp+0x6]
011517  BA1600             mov dx,0x16
01151a  F7E2               mul dx
01151c  8BD8               mov bx,ax
01151e  81C3A059           add bx,0x59a0
011522  8CD8               mov ax,ds
011524  8EC0               mov es,ax
011526  268B5F04           mov bx,[es:bx+0x4]
01152a  808F3C5A20         or byte [bx+0x5a3c],0x20
01152f  8A873C5A           mov al,[bx+0x5a3c]
011533  B400               mov ah,0x0
011535  8946FC             mov [bp-0x4],ax
011538  8B4606             mov ax,[bp+0x6]
01153b  BA1600             mov dx,0x16
01153e  F7E2               mul dx
011540  8BD8               mov bx,ax
011542  81C3A059           add bx,0x59a0
011546  8CD8               mov ax,ds
011548  8EC0               mov es,ax
01154a  26837F0600         cmp word [es:bx+0x6],byte +0x0
01154f  7C24               jl 0x11575
011551  8B4606             mov ax,[bp+0x6]
011554  BA1600             mov dx,0x16
011557  F7E2               mul dx
011559  8BD8               mov bx,ax
01155b  81C3A059           add bx,0x59a0
01155f  8CD8               mov ax,ds
011561  8EC0               mov es,ax
011563  268B5F06           mov bx,[es:bx+0x6]
011567  808F3C5A20         or byte [bx+0x5a3c],0x20
01156c  8A873C5A           mov al,[bx+0x5a3c]
011570  B400               mov ah,0x0
011572  8946FE             mov [bp-0x2],ax
011575  837EFC00           cmp word [bp-0x4],byte +0x0
011579  7506               jnz 0x11581
01157b  837EFE00           cmp word [bp-0x2],byte +0x0
01157f  740A               jz 0x1158b
011581  FF7606             push word [bp+0x6]
011584  9A9600E911         call 0x11e9:0x96
011589  44                 inc sp
01158a  44                 inc sp
01158b  8BE5               mov sp,bp
01158d  5D                 pop bp
01158e  CB                 retf
01158f  55                 push bp
011590  8BEC               mov bp,sp
011592  83EC02             sub sp,byte +0x2
011595  C746FE1E00         mov word [bp-0x2],0x1e
01159a  EB08               jmp short 0x15a4
01159c  8B5EFE             mov bx,[bp-0x2]
01159f  C6873C5A20         mov byte [bx+0x5a3c],0x20
0115a4  8B46FE             mov ax,[bp-0x2]
0115a7  FF4EFE             dec word [bp-0x2]
0115aa  0BC0               or ax,ax
0115ac  75EE               jnz 0x1159c
0115ae  0E                 push cs
0115af  E8                 db 0xe8
