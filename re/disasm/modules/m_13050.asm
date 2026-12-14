013050  C646934E           mov byte [bp-0x6d],0x4e
013054  8A4693             mov al,[bp-0x6d]
013057  EB00               jmp short 0x3059
013059  8BE5               mov sp,bp
01305b  5D                 pop bp
01305c  CB                 retf
01305d  55                 push bp
01305e  8BEC               mov bp,sp
013060  83EC40             sub sp,byte +0x40
013063  C646C100           mov byte [bp-0x3f],0x0
013067  16                 push ss
013068  8D46C8             lea ax,[bp-0x38]
01306b  50                 push ax
01306c  1E                 push ds
01306d  B80418             mov ax,0x1804
013070  50                 push ax
013071  B91F00             mov cx,0x1f
013074  9A40260000         call 0x0:0x2640
013079  16                 push ss
01307a  8D46E8             lea ax,[bp-0x18]
01307d  50                 push ax
01307e  1E                 push ds
01307f  B82418             mov ax,0x1824
013082  50                 push ax
013083  B91800             mov cx,0x18
013086  9A40260000         call 0x0:0x2640
01308b  1E                 push ds
01308c  B8F818             mov ax,0x18f8
01308f  50                 push ax
013090  9AE30A7E0A         call 0xa7e:0xae3
013095  83C404             add sp,byte +0x4
013098  1E                 push ds
013099  B80B19             mov ax,0x190b
01309c  50                 push ax
01309d  9A58067E0A         call 0xa7e:0x658
0130a2  83C404             add sp,byte +0x4
0130a5  EB13               jmp short 0x30ba
0130a7  B000               mov al,0x0
0130a9  50                 push ax
0130aa  16                 push ss
0130ab  8D46C8             lea ax,[bp-0x38]
0130ae  50                 push ax
0130af  9A8A077E0A         call 0xa7e:0x78a
0130b4  83C406             add sp,byte +0x6
0130b7  8846C1             mov [bp-0x3f],al
0130ba  0E                 push cs
0130bb  E88601             call 0x13244
0130be  90                 nop
0130bf  0AC0               or al,al
0130c1  7506               jnz 0x130c9
0130c3  807EC11B           cmp byte [bp-0x3f],0x1b
0130c7  75DE               jnz 0x130a7
0130c9  C746C20000         mov word [bp-0x3e],0x0
0130ce  E9D400             jmp 0x131a5
0130d1  B000               mov al,0x0
0130d3  50                 push ax
0130d4  8B5EC2             mov bx,[bp-0x3e]
0130d7  D1E3               shl bx,1
0130d9  D1E3               shl bx,1
0130db  8D46E8             lea ax,[bp-0x18]
0130de  03D8               add bx,ax
0130e0  36FF7702           push word [ss:bx+0x2]
0130e4  36FF37             push word [ss:bx]
0130e7  9A8A077E0A         call 0xa7e:0x78a
0130ec  83C406             add sp,byte +0x6
0130ef  8846C1             mov [bp-0x3f],al
0130f2  8B46C2             mov ax,[bp-0x3e]
0130f5  3D0500             cmp ax,0x5
0130f8  7603               jna 0x130fd
0130fa  E9A500             jmp 0x131a2
0130fd  8BD8               mov bx,ax
0130ff  D1E3               shl bx,1
013101  2EFFA7B600         jmp [cs:bx+0xb6]
013106  C200E0             ret 0xe000
013109  00FB               add bl,bh
01310b  0012               add [bp+si],dl
01310d  012E0146           add [0x4601],bp
013111  0133               add [bp+di],si
013113  C0500EE8           rcl byte [bx+si+0xe],byte 0xe8
013117  D900               fld dword [bx+si]
013119  90                 nop
01311a  44                 inc sp
01311b  44                 inc sp
01311c  8946C4             mov [bp-0x3c],ax
01311f  B80100             mov ax,0x1
013122  50                 push ax
013123  0E                 push cs
013124  E8CB00             call 0x131f2
013127  90                 nop
013128  44                 inc sp
013129  44                 inc sp
01312a  8946C6             mov [bp-0x3a],ax
01312d  EB73               jmp short 0x31a2
01312f  90                 nop
013130  33C0               xor ax,ax
013132  50                 push ax
013133  0E                 push cs
013134  E8BB00             call 0x131f2
013137  90                 nop
013138  44                 inc sp
013139  44                 inc sp
01313a  8B56C4             mov dx,[bp-0x3c]
01313d  2BD0               sub dx,ax
01313f  D1EA               shr dx,1
013141  8B46C4             mov ax,[bp-0x3c]
013144  2BC2               sub ax,dx
013146  A3E661             mov [0x61e6],ax
013149  EB57               jmp short 0x31a2
01314b  33C0               xor ax,ax
01314d  50                 push ax
01314e  0E                 push cs
01314f  E8A000             call 0x131f2
013152  90                 nop
013153  44                 inc sp
013154  44                 inc sp
013155  2B46C4             sub ax,[bp-0x3c]
013158  D1E8               shr ax,1
01315a  0346C4             add ax,[bp-0x3c]
01315d  A3E861             mov [0x61e8],ax
013160  EB40               jmp short 0x31a2
013162  B80100             mov ax,0x1
013165  50                 push ax
013166  0E                 push cs
013167  E88800             call 0x131f2
01316a  90                 nop
01316b  44                 inc sp
01316c  44                 inc sp
01316d  8B56C6             mov dx,[bp-0x3a]
013170  2BD0               sub dx,ax
013172  D1EA               shr dx,1
013174  8B46C6             mov ax,[bp-0x3a]
013177  2BC2               sub ax,dx
013179  A3E261             mov [0x61e2],ax
01317c  EB24               jmp short 0x31a2
01317e  B80100             mov ax,0x1
013181  50                 push ax
013182  0E                 push cs
013183  E86C00             call 0x131f2
013186  90                 nop
013187  44                 inc sp
013188  44                 inc sp
013189  2B46C6             sub ax,[bp-0x3a]
01318c  D1E8               shr ax,1
01318e  0346C6             add ax,[bp-0x3a]
013191  A3E461             mov [0x61e4],ax
013194  EB0C               jmp short 0x31a2
013196  800EAA5A02         or byte [0x5aaa],0x2
01319b  C606FE1701         mov byte [0x17fe],0x1
0131a0  EB00               jmp short 0x31a2
0131a2  FF46C2             inc word [bp-0x3e]
0131a5  837EC206           cmp word [bp-0x3e],byte +0x6
0131a9  7D09               jnl 0x131b4
0131ab  807EC11B           cmp byte [bp-0x3f],0x1b
0131af  7403               jz 0x131b4
0131b1  E91DFF             jmp 0x130d1
0131b4  807EC11B           cmp byte [bp-0x3f],0x1b
0131b8  740D               jz 0x131c7
0131ba  1E                 push ds
0131bb  B86C58             mov ax,0x586c
0131be  50                 push ax
0131bf  9A5406A20E         call 0xea2:0x654
0131c4  83C404             add sp,byte +0x4
0131c7  8BE5               mov sp,bp
0131c9  5D                 pop bp
0131ca  CB                 retf
0131cb  55                 push bp
0131cc  8BEC               mov bp,sp
0131ce  8A4E06             mov cl,[bp+0x6]
0131d1  80C104             add cl,0x4
0131d4  B80100             mov ax,0x1
0131d7  D3E0               shl ax,cl
0131d9  BA0102             mov dx,0x201
0131dc  50                 push ax
0131dd  EC                 in al,dx
0131de  B400               mov ah,0x0
0131e0  5A                 pop dx
0131e1  85C2               test dx,ax
0131e3  7406               jz 0x131eb
0131e5  33C0               xor ax,ax
0131e7  EB07               jmp short 0x31f0
0131e9  EB05               jmp short 0x31f0
0131eb  B80100             mov ax,0x1
0131ee  EB00               jmp short 0x31f0
0131f0  5D                 pop bp
0131f1  CB                 retf
0131f2  55                 push bp
0131f3  8BEC               mov bp,sp
0131f5  83EC06             sub sp,byte +0x6
0131f8  B80100             mov ax,0x1
0131fb  8A4E06             mov cl,[bp+0x6]
0131fe  D3E0               shl ax,cl
013200  8946FA             mov [bp-0x6],ax
013203  FA                 cli
013204  53                 push bx
013205  52                 push dx
013206  8B5EFA             mov bx,[bp-0x6]
013209  BA0102             mov dx,0x201
01320c  8AC3               mov al,bl
01320e  EE                 out dx,al
01320f  EB00               jmp short 0x3211
013211  B9FF04             mov cx,0x4ff
013214  EC                 in al,dx
013215  84C3               test bl,al
013217  E0FB               loopne 0x3214
013219  33C0               xor ax,ax
01321b  894EFC             mov [bp-0x4],cx
01321e  E305               jcxz 0x13225
013220  B8FF04             mov ax,0x4ff
013223  2BC1               sub ax,cx
013225  8946FE             mov [bp-0x2],ax
013228  FB                 sti
013229  BB0F00             mov bx,0xf
01322c  8AC3               mov al,bl
01322e  EE                 out dx,al
01322f  EB00               jmp short 0x3231
013231  B9FF04             mov cx,0x4ff
013234  EC                 in al,dx
013235  84C3               test bl,al
013237  E0FB               loopne 0x3234
013239  5A                 pop dx
01323a  5B                 pop bx
01323b  8B46FE             mov ax,[bp-0x2]
01323e  EB00               jmp short 0x3240
013240  8BE5               mov sp,bp
013242  5D                 pop bp
013243  CB                 retf
013244  55                 push bp
013245  8BEC               mov bp,sp
013247  83EC16             sub sp,byte +0x16
01324a  C646FF01           mov byte [bp-0x1],0x1
01324e  C746EA0000         mov word [bp-0x16],0x0
013253  C746FC0000         mov word [bp-0x4],0x0
013258  C746F40000         mov word [bp-0xc],0x0
01325d  EB5C               jmp short 0x32bb
01325f  33C0               xor ax,ax
013261  50                 push ax
013262  0E                 push cs
013263  E88CFF             call 0x131f2
013266  44                 inc sp
013267  44                 inc sp
013268  8B5EEA             mov bx,[bp-0x16]
01326b  D1E3               shl bx,1
01326d  8D56F6             lea dx,[bp-0xa]
013270  03DA               add bx,dx
013272  368907             mov [ss:bx],ax
013275  0BC0               or ax,ax
013277  7508               jnz 0x13281
013279  C646FF00           mov byte [bp-0x1],0x0
01327d  EB42               jmp short 0x32c1
01327f  EB37               jmp short 0x32b8
013281  8B5EEA             mov bx,[bp-0x16]
013284  D1E3               shl bx,1
013286  8D46F6             lea ax,[bp-0xa]
013289  03D8               add bx,ax
01328b  368B07             mov ax,[ss:bx]
01328e  0146FC             add [bp-0x4],ax
013291  B80100             mov ax,0x1
013294  50                 push ax
013295  0E                 push cs
013296  E859FF             call 0x131f2
013299  44                 inc sp
01329a  44                 inc sp
01329b  8B5EEA             mov bx,[bp-0x16]
01329e  D1E3               shl bx,1
0132a0  8D56EE             lea dx,[bp-0x12]
0132a3  03DA               add bx,dx
0132a5  368907             mov [ss:bx],ax
0132a8  8B5EEA             mov bx,[bp-0x16]
0132ab  D1E3               shl bx,1
0132ad  8D46EE             lea ax,[bp-0x12]
0132b0  03D8               add bx,ax
0132b2  368B07             mov ax,[ss:bx]
0132b5  0146F4             add [bp-0xc],ax
0132b8  FF46EA             inc word [bp-0x16]
0132bb  837EEA03           cmp word [bp-0x16],byte +0x3
0132bf  7C9E               jl 0x1325f
0132c1  807EFF00           cmp byte [bp-0x1],0x0
0132c5  743C               jz 0x13303
0132c7  8B46F4             mov ax,[bp-0xc]
0132ca  BB0400             mov bx,0x4
0132cd  99                 cwd
0132ce  F7FB               idiv bx
0132d0  8946EC             mov [bp-0x14],ax
0132d3  8B46F4             mov ax,[bp-0xc]
0132d6  2B46EC             sub ax,[bp-0x14]
0132d9  A3E261             mov [0x61e2],ax
0132dc  8B46F4             mov ax,[bp-0xc]
0132df  0346EC             add ax,[bp-0x14]
0132e2  A3E461             mov [0x61e4],ax
0132e5  8B46FC             mov ax,[bp-0x4]
0132e8  BB0400             mov bx,0x4
0132eb  99                 cwd
0132ec  F7FB               idiv bx
0132ee  8946EC             mov [bp-0x14],ax
0132f1  8B46FC             mov ax,[bp-0x4]
0132f4  0346EC             add ax,[bp-0x14]
0132f7  A3E861             mov [0x61e8],ax
0132fa  8B46FC             mov ax,[bp-0x4]
0132fd  2B46EC             sub ax,[bp-0x14]
013300  A3E661             mov [0x61e6],ax
013303  8A46FF             mov al,[bp-0x1]
013306  EB00               jmp short 0x3308
013308  8BE5               mov sp,bp
01330a  5D                 pop bp
01330b  CB                 retf
01330c  55                 push bp
01330d  8BEC               mov bp,sp
01330f  83EC06             sub sp,byte +0x6
013312  C746FA0000         mov word [bp-0x6],0x0
013317  C746FC0000         mov word [bp-0x4],0x0
01331c  C746FE0000         mov word [bp-0x2],0x0
013321  33C0               xor ax,ax
013323  50                 push ax
013324  0E                 push cs
013325  E8A3FE             call 0x131cb
013328  44                 inc sp
013329  44                 inc sp
01332a  0BC0               or ax,ax
01332c  7405               jz 0x13333
01332e  C746FA2000         mov word [bp-0x6],0x20
013333  B80100             mov ax,0x1
013336  50                 push ax
013337  0E                 push cs
013338  E890FE             call 0x131cb
01333b  44                 inc sp
01333c  44                 inc sp
01333d  0BC0               or ax,ax
01333f  7404               jz 0x13345
013341  834EFA10           or word [bp-0x6],byte +0x10
013345  33C0               xor ax,ax
013347  50                 push ax
013348  0E                 push cs
013349  E8A6FE             call 0x131f2
01334c  44                 inc sp
01334d  44                 inc sp
01334e  8946FE             mov [bp-0x2],ax
013351  B80100             mov ax,0x1
013354  50                 push ax
013355  0E                 push cs
013356  E899FE             call 0x131f2
013359  44                 inc sp
01335a  44                 inc sp
01335b  8946FC             mov [bp-0x4],ax
01335e  8B46FC             mov ax,[bp-0x4]
013361  3B06E261           cmp ax,[0x61e2]
013365  7304               jnc 0x1336b
013367  834EFA01           or word [bp-0x6],byte +0x1
01336b  8B46FC             mov ax,[bp-0x4]
01336e  3B06E461           cmp ax,[0x61e4]
013372  7604               jna 0x13378
013374  834EFA04           or word [bp-0x6],byte +0x4
013378  8B46FE             mov ax,[bp-0x2]
01337b  3B06E661           cmp ax,[0x61e6]
01337f  7304               jnc 0x13385
013381  834EFA08           or word [bp-0x6],byte +0x8
013385  8B46FE             mov ax,[bp-0x2]
013388  3B06E861           cmp ax,[0x61e8]
01338c  7604               jna 0x13392
01338e  834EFA02           or word [bp-0x6],byte +0x2
013392  8B4606             mov ax,[bp+0x6]
013395  0B4608             or ax,[bp+0x8]
013398  7507               jnz 0x133a1
01339a  8A46FA             mov al,[bp-0x6]
01339d  EB0D               jmp short 0x33ac
01339f  EB0B               jmp short 0x33ac
0133a1  C45E06             les bx,[bp+0x6]
0133a4  035EFA             add bx,[bp-0x6]
0133a7  268A07             mov al,[es:bx]
0133aa  EB00               jmp short 0x33ac
0133ac  8BE5               mov sp,bp
0133ae  5D                 pop bp
0133af  CB                 retf
0133b0  55                 push bp
0133b1  8BEC               mov bp,sp
0133b3  83EC02             sub sp,byte +0x2
0133b6  C646FE00           mov byte [bp-0x2],0x0
0133ba  A0AA5A             mov al,[0x5aaa]
0133bd  B400               mov ah,0x0
0133bf  250300             and ax,0x3
0133c2  3D0300             cmp ax,0x3
0133c5  7405               jz 0x133cc
0133c7  B000               mov al,0x0
0133c9  E9A401             jmp 0x13570
0133cc  33C0               xor ax,ax
0133ce  50                 push ax
0133cf  0E                 push cs
0133d0  E8F8FD             call 0x131cb
0133d3  44                 inc sp
0133d4  44                 inc sp
0133d5  0BC0               or ax,ax
0133d7  7438               jz 0x13411
0133d9  803E3C1800         cmp byte [0x183c],0x0
0133de  742A               jz 0x1340a
0133e0  C6063E1801         mov byte [0x183e],0x1
0133e5  C6063C1800         mov byte [0x183c],0x0
0133ea  F606AA5A04         test byte [0x5aaa],0x4
0133ef  7408               jz 0x133f9
0133f1  A06C05             mov al,[0x56c]
0133f4  E97901             jmp 0x13570
0133f7  EB0F               jmp short 0x3408
0133f9  1E                 push ds
0133fa  B84C05             mov ax,0x54c
0133fd  50                 push ax
0133fe  0E                 push cs
0133ff  E80AFF             call 0x1330c
013402  83C404             add sp,byte +0x4
013405  E96801             jmp 0x13570
013408  EB05               jmp short 0x340f
01340a  B000               mov al,0x0
01340c  E96101             jmp 0x13570
01340f  EB16               jmp short 0x3427
013411  803E3E1800         cmp byte [0x183e],0x0
013416  740F               jz 0x13427
013418  C6063C1801         mov byte [0x183c],0x1
01341d  C6063E1800         mov byte [0x183e],0x0
013422  B000               mov al,0x0
013424  E94901             jmp 0x13570
013427  B80100             mov ax,0x1
01342a  50                 push ax
01342b  0E                 push cs
01342c  E89CFD             call 0x131cb
01342f  44                 inc sp
013430  44                 inc sp
013431  0BC0               or ax,ax
013433  7438               jz 0x1346d
013435  803E401800         cmp byte [0x1840],0x0
01343a  742A               jz 0x13466
01343c  C606421801         mov byte [0x1842],0x1
013441  C606401800         mov byte [0x1840],0x0
013446  F606AA5A08         test byte [0x5aaa],0x8
01344b  7408               jz 0x13455
01344d  A05C05             mov al,[0x55c]
013450  E91D01             jmp 0x13570
013453  EB0F               jmp short 0x3464
013455  1E                 push ds
013456  B84C05             mov ax,0x54c
013459  50                 push ax
01345a  0E                 push cs
01345b  E8AEFE             call 0x1330c
01345e  83C404             add sp,byte +0x4
013461  E90C01             jmp 0x13570
013464  EB05               jmp short 0x346b
013466  B000               mov al,0x0
013468  E90501             jmp 0x13570
01346b  EB16               jmp short 0x3483
01346d  803E421800         cmp byte [0x1842],0x0
013472  740F               jz 0x13483
013474  C606401801         mov byte [0x1840],0x1
013479  C606421800         mov byte [0x1842],0x0
01347e  B000               mov al,0x0
013480  E9ED00             jmp 0x13570
013483  F606AA5A0C         test byte [0x5aaa],0xc
013488  7405               jz 0x1348f
01348a  B000               mov al,0x0
01348c  E9E100             jmp 0x13570
01348f  803EFE1700         cmp byte [0x17fe],0x0
013494  7503               jnz 0x13499
013496  E9D200             jmp 0x1356b
013499  8B16E061           mov dx,[0x61e0]
01349d  A1DE61             mov ax,[0x61de]
0134a0  52                 push dx
0134a1  50                 push ax
0134a2  A1FC17             mov ax,[0x17fc]
0134a5  99                 cwd
0134a6  5B                 pop bx
0134a7  59                 pop cx
0134a8  2BD8               sub bx,ax
0134aa  1BCA               sbb cx,dx
0134ac  3B0EDC61           cmp cx,[0x61dc]
0134b0  721B               jc 0x134cd
0134b2  7706               ja 0x134ba
0134b4  3B1EDA61           cmp bx,[0x61da]
0134b8  7613               jna 0x134cd
0134ba  A1FC17             mov ax,[0x17fc]
0134bd  99                 cwd
0134be  0306DA61           add ax,[0x61da]
0134c2  1316DC61           adc dx,[0x61dc]
0134c6  8916E061           mov [0x61e0],dx
0134ca  A3DE61             mov [0x61de],ax
0134cd  8B16DC61           mov dx,[0x61dc]
0134d1  A1DA61             mov ax,[0x61da]
0134d4  3B16E061           cmp dx,[0x61e0]
0134d8  7245               jc 0x1351f
0134da  7506               jnz 0x134e2
0134dc  3B06DE61           cmp ax,[0x61de]
0134e0  723D               jc 0x1351f
0134e2  9A7C080000         call 0x0:0x87c
0134e7  8916DC61           mov [0x61dc],dx
0134eb  A3DA61             mov [0x61da],ax
0134ee  52                 push dx
0134ef  50                 push ax
0134f0  A1FC17             mov ax,[0x17fc]
0134f3  99                 cwd
0134f4  5B                 pop bx
0134f5  59                 pop cx
0134f6  03D8               add bx,ax
0134f8  13CA               adc cx,dx
0134fa  890EE061           mov [0x61e0],cx
0134fe  891EDE61           mov [0x61de],bx
013502  803E001800         cmp byte [0x1800],0x0
013507  7509               jnz 0x13512
013509  8A46FE             mov al,[bp-0x2]
01350c  3A060218           cmp al,[0x1802]
013510  7406               jz 0x13518
013512  A00218             mov al,[0x1802]
013515  8846FE             mov [bp-0x2],al
013518  C606021800         mov byte [0x1802],0x0
01351d  EB4C               jmp short 0x356b
01351f  9A7C080000         call 0x0:0x87c
013524  8916DC61           mov [0x61dc],dx
013528  A3DA61             mov [0x61da],ax
01352b  52                 push dx
01352c  50                 push ax
01352d  A1FC17             mov ax,[0x17fc]
013530  BB0200             mov bx,0x2
013533  99                 cwd
013534  F7FB               idiv bx
013536  99                 cwd
013537  5B                 pop bx
013538  59                 pop cx
013539  3BCA               cmp cx,dx
01353b  722E               jc 0x1356b
01353d  7704               ja 0x13543
01353f  3BD8               cmp bx,ax
013541  7628               jna 0x1356b
013543  1E                 push ds
013544  B84C05             mov ax,0x54c
013547  50                 push ax
013548  0E                 push cs
013549  E8C0FD             call 0x1330c
01354c  83C404             add sp,byte +0x4
01354f  8846FF             mov [bp-0x1],al
013552  803E021800         cmp byte [0x1802],0x0
013557  7409               jz 0x13562
013559  8A46FF             mov al,[bp-0x1]
01355c  3A06D861           cmp al,[0x61d8]
013560  7409               jz 0x1356b
013562  8A46FF             mov al,[bp-0x1]
013565  A20218             mov [0x1802],al
013568  A2D861             mov [0x61d8],al
01356b  8A46FE             mov al,[bp-0x2]
01356e  EB00               jmp short 0x3570
