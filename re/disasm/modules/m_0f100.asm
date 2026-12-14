00f100  CB                 retf
00f101  55                 push bp
00f102  8BEC               mov bp,sp
00f104  83EC06             sub sp,byte +0x6
00f107  833E685801         cmp word [0x5868],byte +0x1
00f10c  7522               jnz 0xf130
00f10e  C7068E110000       mov word [0x118e],0x0
00f114  C746FA0000         mov word [bp-0x6],0x0
00f119  EB0F               jmp short 0xf12a
00f11b  8B46FA             mov ax,[bp-0x6]
00f11e  8B5EFA             mov bx,[bp-0x6]
00f121  D1E3               shl bx,1
00f123  89877A5F           mov [bx+0x5f7a],ax
00f127  FF46FA             inc word [bp-0x6]
00f12a  837EFA05           cmp word [bp-0x6],byte +0x5
00f12e  7CEB               jl 0xf11b
00f130  833E8E1100         cmp word [0x118e],byte +0x0
00f135  754C               jnz 0xf183
00f137  C746FA0000         mov word [bp-0x6],0x0
00f13c  EB3F               jmp short 0xf17d
00f13e  B80500             mov ax,0x5
00f141  50                 push ax
00f142  33C0               xor ax,ax
00f144  50                 push ax
00f145  9A44087E0A         call 0xa7e:0x844
00f14a  83C404             add sp,byte +0x4
00f14d  8946FC             mov [bp-0x4],ax
00f150  8B5EFC             mov bx,[bp-0x4]
00f153  D1E3               shl bx,1
00f155  8B877A5F           mov ax,[bx+0x5f7a]
00f159  8946FE             mov [bp-0x2],ax
00f15c  8B5EFA             mov bx,[bp-0x6]
00f15f  D1E3               shl bx,1
00f161  8B877A5F           mov ax,[bx+0x5f7a]
00f165  8B5EFC             mov bx,[bp-0x4]
00f168  D1E3               shl bx,1
00f16a  89877A5F           mov [bx+0x5f7a],ax
00f16e  8B46FE             mov ax,[bp-0x2]
00f171  8B5EFA             mov bx,[bp-0x6]
00f174  D1E3               shl bx,1
00f176  89877A5F           mov [bx+0x5f7a],ax
00f17a  FF46FA             inc word [bp-0x6]
00f17d  837EFA05           cmp word [bp-0x6],byte +0x5
00f181  7CBB               jl 0xf13e
00f183  A16858             mov ax,[0x5868]
00f186  BB0300             mov bx,0x3
00f189  99                 cwd
00f18a  F7FB               idiv bx
00f18c  0BD2               or dx,dx
00f18e  7507               jnz 0xf197
00f190  803EAB5A00         cmp byte [0x5aab],0x0
00f195  7423               jz 0xf1ba
00f197  B80500             mov ax,0x5
00f19a  50                 push ax
00f19b  B86400             mov ax,0x64
00f19e  50                 push ax
00f19f  9A14055216         call 0x1652:0x514
00f1a4  83C404             add sp,byte +0x4
00f1a7  B80100             mov ax,0x1
00f1aa  50                 push ax
00f1ab  B80200             mov ax,0x2
00f1ae  50                 push ax
00f1af  9A43045216         call 0x1652:0x443
00f1b4  83C404             add sp,byte +0x4
00f1b7  E9AD00             jmp 0xf267
00f1ba  C606980801         mov byte [0x898],0x1
00f1bf  9A06035F0B         call 0xb5f:0x306
00f1c4  A2845F             mov [0x5f84],al
00f1c7  9A0F00FB10         call 0x10fb:0xf
00f1cc  B80200             mov ax,0x2
00f1cf  50                 push ax
00f1d0  9A2200FB10         call 0x10fb:0x22
00f1d5  44                 inc sp
00f1d6  44                 inc sp
00f1d7  33C0               xor ax,ax
00f1d9  50                 push ax
00f1da  50                 push ax
00f1db  1E                 push ds
00f1dc  B8605F             mov ax,0x5f60
00f1df  50                 push ax
00f1e0  9A00002606         call 0x626:0x0
00f1e5  83C408             add sp,byte +0x8
00f1e8  8B1E8E11           mov bx,[0x118e]
00f1ec  D1E3               shl bx,1
00f1ee  FFB77A5F           push word [bx+0x5f7a]
00f1f2  9A0D00330F         call 0xf33:0xd
00f1f7  44                 inc sp
00f1f8  44                 inc sp
00f1f9  BB9011             mov bx,0x1190
00f1fc  8CDA               mov dx,ds
00f1fe  8BC3               mov ax,bx
00f200  B91400             mov cx,0x14
00f203  9A5C260000         call 0x0:0x265c
00f208  9AAF015216         call 0x1652:0x1af
00f20d  83C414             add sp,byte +0x14
00f210  C706745F0000       mov word [0x5f74],0x0
00f216  C706725F0000       mov word [0x5f72],0x0
00f21c  803EBE6100         cmp byte [0x61be],0x0
00f221  750C               jnz 0xf22f
00f223  33C0               xor ax,ax
00f225  50                 push ax
00f226  9AF1390000         call 0x0:0x39f1
00f22b  44                 inc sp
00f22c  44                 inc sp
00f22d  EB17               jmp short 0xf246
00f22f  B83F00             mov ax,0x3f
00f232  50                 push ax
00f233  B83F00             mov ax,0x3f
00f236  50                 push ax
00f237  B83F00             mov ax,0x3f
00f23a  50                 push ax
00f23b  33C0               xor ax,ax
00f23d  50                 push ax
00f23e  9A91440000         call 0x0:0x4491
00f243  83C408             add sp,byte +0x8
00f246  B80100             mov ax,0x1
00f249  50                 push ax
00f24a  9A2200FB10         call 0x10fb:0x22
00f24f  44                 inc sp
00f250  44                 inc sp
00f251  B80A00             mov ax,0xa
00f254  50                 push ax
00f255  9A02001726         call 0x2617:0x2
00f25a  44                 inc sp
00f25b  44                 inc sp
00f25c  B8A600             mov ax,0xa6
00f25f  50                 push ax
00f260  9A0B00D210         call 0x10d2:0xb
00f265  44                 inc sp
00f266  44                 inc sp
00f267  8BE5               mov sp,bp
00f269  5D                 pop bp
00f26a  CB                 retf
00f26b  A1625F             mov ax,[0x5f62]
00f26e  0B06645F           or ax,[0x5f64]
00f272  745D               jz 0xf2d1
00f274  9A7C080000         call 0x0:0x87c
00f279  8B0E745F           mov cx,[0x5f74]
00f27d  8B1E725F           mov bx,[0x5f72]
00f281  83C3FD             add bx,byte -0x3
00f284  83D1FF             adc cx,byte -0x1
00f287  3BD1               cmp dx,cx
00f289  7712               ja 0xf29d
00f28b  7204               jc 0xf291
00f28d  3BC3               cmp ax,bx
00f28f  730C               jnc 0xf29d
00f291  9A7C080000         call 0x0:0x87c
00f296  8916745F           mov [0x5f74],dx
00f29a  A3725F             mov [0x5f72],ax
00f29d  9A7C080000         call 0x0:0x87c
00f2a2  3B16745F           cmp dx,[0x5f74]
00f2a6  7227               jc 0xf2cf
00f2a8  7506               jnz 0xf2b0
00f2aa  3B06725F           cmp ax,[0x5f72]
00f2ae  721F               jc 0xf2cf
00f2b0  9A7C080000         call 0x0:0x87c
00f2b5  050300             add ax,0x3
00f2b8  83D200             adc dx,byte +0x0
00f2bb  8916745F           mov [0x5f74],dx
00f2bf  A3725F             mov [0x5f72],ax
00f2c2  1E                 push ds
00f2c3  B8605F             mov ax,0x5f60
00f2c6  50                 push ax
00f2c7  9A4B002606         call 0x626:0x4b
00f2cc  83C404             add sp,byte +0x4
00f2cf  EB25               jmp short 0xf2f6
00f2d1  9AF701100F         call 0xf10:0x1f7
00f2d6  B80100             mov ax,0x1
00f2d9  50                 push ax
00f2da  B80200             mov ax,0x2
00f2dd  50                 push ax
00f2de  9A43045216         call 0x1652:0x443
00f2e3  83C404             add sp,byte +0x4
00f2e6  B80500             mov ax,0x5
00f2e9  50                 push ax
00f2ea  B86400             mov ax,0x64
00f2ed  50                 push ax
00f2ee  9A14055216         call 0x1652:0x514
00f2f3  83C404             add sp,byte +0x4
00f2f6  CB                 retf
00f2f7  1E                 push ds
00f2f8  B8605F             mov ax,0x5f60
00f2fb  50                 push ax
00f2fc  9A32022606         call 0x626:0x232
00f301  83C404             add sp,byte +0x4
00f304  8B1E8E11           mov bx,[0x118e]
00f308  D1E3               shl bx,1
00f30a  FFB77A5F           push word [bx+0x5f7a]
00f30e  9A8500330F         call 0xf33:0x85
00f313  44                 inc sp
00f314  44                 inc sp
00f315  FF068E11           inc word [0x118e]
00f319  833E8E1104         cmp word [0x118e],byte +0x4
00f31e  7E06               jng 0xf326
00f320  C7068E110000       mov word [0x118e],0x0
00f326  9A0000D210         call 0x10d2:0x0
00f32b  C606980800         mov byte [0x898],0x0
