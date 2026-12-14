0115b0  CC                 int3
0115b1  FB                 sti
0115b2  8BE5               mov sp,bp
0115b4  5D                 pop bp
0115b5  CB                 retf
0115b6  55                 push bp
0115b7  8BEC               mov bp,sp
0115b9  83EC04             sub sp,byte +0x4
0115bc  9A06035F0B         call 0xb5f:0x306
0115c1  8846FF             mov [bp-0x1],al
0115c4  803EBE6100         cmp byte [0x61be],0x0
0115c9  7417               jz 0x115e2
0115cb  B81E00             mov ax,0x1e
0115ce  50                 push ax
0115cf  33C0               xor ax,ax
0115d1  50                 push ax
0115d2  33C0               xor ax,ax
0115d4  50                 push ax
0115d5  33C0               xor ax,ax
0115d7  50                 push ax
0115d8  9A91440000         call 0x0:0x4491
0115dd  83C408             add sp,byte +0x8
0115e0  EB0B               jmp short 0x15ed
0115e2  B80100             mov ax,0x1
0115e5  50                 push ax
0115e6  9AF1390000         call 0x0:0x39f1
0115eb  44                 inc sp
0115ec  44                 inc sp
0115ed  C746FC0100         mov word [bp-0x4],0x1
0115f2  EB0D               jmp short 0x1601
0115f4  FF76FC             push word [bp-0x4]
0115f7  9A5500E911         call 0x11e9:0x55
0115fc  44                 inc sp
0115fd  44                 inc sp
0115fe  FF46FC             inc word [bp-0x4]
011601  837EFC06           cmp word [bp-0x4],byte +0x6
011605  7CED               jl 0x115f4
011607  33C0               xor ax,ax
011609  50                 push ax
01160a  9A0000E911         call 0x11e9:0x0
01160f  44                 inc sp
011610  44                 inc sp
011611  C746FC0000         mov word [bp-0x4],0x0
011616  EB56               jmp short 0x166e
011618  8B5EFC             mov bx,[bp-0x4]
01161b  D1E3               shl bx,1
01161d  83BFF85900         cmp word [bx+0x59f8],byte +0x0
011622  7447               jz 0x1166b
011624  9A08009E25         call 0x259e:0x8
011629  0BD2               or dx,dx
01162b  772E               ja 0x1165b
01162d  7205               jc 0x11634
01162f  3DF8A7             cmp ax,0xa7f8
011632  7327               jnc 0x1165b
011634  A1F859             mov ax,[0x59f8]
011637  8B5EFC             mov bx,[bp-0x4]
01163a  D1E3               shl bx,1
01163c  8987F859           mov [bx+0x59f8],ax
011640  A1F859             mov ax,[0x59f8]
011643  50                 push ax
011644  8B46FC             mov ax,[bp-0x4]
011647  40                 inc ax
011648  BA1600             mov dx,0x16
01164b  F7E2               mul dx
01164d  8BD8               mov bx,ax
01164f  81C3A059           add bx,0x59a0
011653  8CD8               mov ax,ds
011655  8EC0               mov es,ax
011657  58                 pop ax
011658  268907             mov [es:bx],ax
01165b  8B5EFC             mov bx,[bp-0x4]
01165e  D1E3               shl bx,1
011660  FFB7F859           push word [bx+0x59f8]
011664  9A0000E911         call 0x11e9:0x0
011669  44                 inc sp
01166a  44                 inc sp
01166b  FF46FC             inc word [bp-0x4]
01166e  8B46FC             mov ax,[bp-0x4]
011671  3B069E59           cmp ax,[0x599e]
011675  7CA1               jl 0x11618
011677  B80200             mov ax,0x2
01167a  50                 push ax
01167b  33C0               xor ax,ax
01167d  50                 push ax
01167e  33C0               xor ax,ax
011680  50                 push ax
011681  9ABC370000         call 0x0:0x37bc
011686  83C406             add sp,byte +0x6
011689  A0BE61             mov al,[0x61be]
01168c  B400               mov ah,0x0
01168e  8BD8               mov bx,ax
011690  8A878204           mov al,[bx+0x482]
011694  98                 cbw
011695  50                 push ax
011696  9AC1430000         call 0x0:0x43c1
01169b  44                 inc sp
01169c  44                 inc sp
01169d  B80200             mov ax,0x2
0116a0  50                 push ax
0116a1  B85C00             mov ax,0x5c
0116a4  50                 push ax
0116a5  9A85360000         call 0x0:0x3685
0116aa  83C404             add sp,byte +0x4
0116ad  B80200             mov ax,0x2
0116b0  50                 push ax
0116b1  B8EA00             mov ax,0xea
0116b4  50                 push ax
0116b5  9A44370000         call 0x0:0x3744
0116ba  83C404             add sp,byte +0x4
0116bd  B81000             mov ax,0x10
0116c0  50                 push ax
0116c1  B85C00             mov ax,0x5c
0116c4  50                 push ax
0116c5  9A85360000         call 0x0:0x3685
0116ca  83C404             add sp,byte +0x4
0116cd  B81000             mov ax,0x10
0116d0  50                 push ax
0116d1  B8EA00             mov ax,0xea
0116d4  50                 push ax
0116d5  9A44370000         call 0x0:0x3744
0116da  83C404             add sp,byte +0x4
0116dd  B80200             mov ax,0x2
0116e0  50                 push ax
0116e1  33C0               xor ax,ax
0116e3  50                 push ax
0116e4  33C0               xor ax,ax
0116e6  50                 push ax
0116e7  9ABC370000         call 0x0:0x37bc
0116ec  83C406             add sp,byte +0x6
0116ef  A0BE61             mov al,[0x61be]
0116f2  B400               mov ah,0x0
0116f4  8BD8               mov bx,ax
0116f6  8A877E04           mov al,[bx+0x47e]
0116fa  98                 cbw
0116fb  50                 push ax
0116fc  9AC1430000         call 0x0:0x43c1
011701  44                 inc sp
011702  44                 inc sp
011703  B8B200             mov ax,0xb2
011706  50                 push ax
011707  B83601             mov ax,0x136
01170a  50                 push ax
01170b  B81800             mov ax,0x18
01170e  50                 push ax
01170f  B81200             mov ax,0x12
011712  50                 push ax
011713  9ABE007E0A         call 0xa7e:0xbe
011718  83C408             add sp,byte +0x8
01171b  9A0F050811         call 0x1108:0x50f
011720  9A41017A11         call 0x117a:0x141
011725  9AAF017A11         call 0x117a:0x1af
01172a  9A91037A11         call 0x117a:0x391
01172f  9AF6047A11         call 0x117a:0x4f6
011734  9ABB057A11         call 0x117a:0x5bb
011739  807EFF00           cmp byte [bp-0x1],0x0
01173d  7405               jz 0x11744
01173f  9A85065F0B         call 0xb5f:0x685
011744  B80100             mov ax,0x1
011747  50                 push ax
011748  33C0               xor ax,ax
01174a  50                 push ax
01174b  33C0               xor ax,ax
01174d  50                 push ax
01174e  9ABC370000         call 0x0:0x37bc
011753  83C406             add sp,byte +0x6
011756  8BE5               mov sp,bp
011758  5D                 pop bp
011759  CB                 retf
01175a  9A0F00FB10         call 0x10fb:0xf
01175f  B80200             mov ax,0x2
011762  50                 push ax
011763  9A2200FB10         call 0x10fb:0x22
011768  44                 inc sp
011769  44                 inc sp
01176a  803EBE6100         cmp byte [0x61be],0x0
01176f  750D               jnz 0x1177e
011771  B80100             mov ax,0x1
011774  50                 push ax
011775  9AF1390000         call 0x0:0x39f1
01177a  44                 inc sp
01177b  44                 inc sp
01177c  EB15               jmp short 0x1793
01177e  B81E00             mov ax,0x1e
011781  50                 push ax
011782  33C0               xor ax,ax
011784  50                 push ax
011785  33C0               xor ax,ax
011787  50                 push ax
011788  33C0               xor ax,ax
01178a  50                 push ax
01178b  9A91440000         call 0x0:0x4491
011790  83C408             add sp,byte +0x8
011793  B80100             mov ax,0x1
011796  50                 push ax
011797  9A2200FB10         call 0x10fb:0x22
01179c  44                 inc sp
01179d  44                 inc sp
01179e  0E                 push cs
01179f  E8                 db 0xe8
