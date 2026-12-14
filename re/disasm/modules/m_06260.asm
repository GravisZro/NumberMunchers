006260  55                 push bp
006261  8BEC               mov bp,sp
006263  C45E06             les bx,[bp+0x6]
006266  26C747040000       mov word [es:bx+0x4],0x0
00626c  26C747020000       mov word [es:bx+0x2],0x0
006272  C45E06             les bx,[bp+0x6]
006275  26C747080000       mov word [es:bx+0x8],0x0
00627b  26C747060000       mov word [es:bx+0x6],0x0
006281  8B560C             mov dx,[bp+0xc]
006284  8B460A             mov ax,[bp+0xa]
006287  C45E06             les bx,[bp+0x6]
00628a  2689570C           mov [es:bx+0xc],dx
00628e  2689470A           mov [es:bx+0xa],ax
006292  C45E06             les bx,[bp+0x6]
006295  26C74710D210       mov word [es:bx+0x10],0x10d2
00629b  26C7470E0B00       mov word [es:bx+0xe],0xb
0062a1  C45E06             les bx,[bp+0x6]
0062a4  26C7070000         mov word [es:bx],0x0
0062a9  5D                 pop bp
0062aa  CB                 retf
0062ab  55                 push bp
0062ac  8BEC               mov bp,sp
0062ae  83EC18             sub sp,byte +0x18
0062b1  C45E06             les bx,[bp+0x6]
0062b4  26C45F02           les bx,[es:bx+0x2]
0062b8  8C46EA             mov [bp-0x16],es
0062bb  895EE8             mov [bp-0x18],bx
0062be  EB29               jmp short 0x62e9
0062c0  C45EE8             les bx,[bp-0x18]
0062c3  26C7070000         mov word [es:bx],0x0
0062c8  FF76EA             push word [bp-0x16]
0062cb  FF76E8             push word [bp-0x18]
0062ce  FF7608             push word [bp+0x8]
0062d1  FF7606             push word [bp+0x6]
0062d4  0E                 push cs
0062d5  E82F06             call 0x6907
0062d8  83C408             add sp,byte +0x8
0062db  C45EE8             les bx,[bp-0x18]
0062de  26C49F9C00         les bx,[es:bx+0x9c]
0062e3  8C46EA             mov [bp-0x16],es
0062e6  895EE8             mov [bp-0x18],bx
0062e9  8B46E8             mov ax,[bp-0x18]
0062ec  0B46EA             or ax,[bp-0x16]
0062ef  75CF               jnz 0x62c0
0062f1  C45E06             les bx,[bp+0x6]
0062f4  26C45F02           les bx,[es:bx+0x2]
0062f8  8C46EA             mov [bp-0x16],es
0062fb  895EE8             mov [bp-0x18],bx
0062fe  E91501             jmp 0x6416
006301  C45EE8             les bx,[bp-0x18]
006304  26833F00           cmp word [es:bx],byte +0x0
006308  7503               jnz 0x630d
00630a  E9FB00             jmp 0x6408
00630d  C45EE8             les bx,[bp-0x18]
006310  26837F3200         cmp word [es:bx+0x32],byte +0x0
006315  7503               jnz 0x631a
006317  E9C600             jmp 0x63e0
00631a  C45EE8             les bx,[bp-0x18]
00631d  26837F0200         cmp word [es:bx+0x2],byte +0x0
006322  7503               jnz 0x6327
006324  E99200             jmp 0x63b9
006327  8B56EA             mov dx,[bp-0x16]
00632a  8B46E8             mov ax,[bp-0x18]
00632d  050800             add ax,0x8
006330  52                 push dx
006331  50                 push ax
006332  8B56EA             mov dx,[bp-0x16]
006335  8B46E8             mov ax,[bp-0x18]
006338  053800             add ax,0x38
00633b  52                 push dx
00633c  50                 push ax
00633d  9A930E2606         call 0x626:0xe93
006342  83C408             add sp,byte +0x8
006345  0AC0               or al,al
006347  7449               jz 0x6392
006349  16                 push ss
00634a  8D46F8             lea ax,[bp-0x8]
00634d  50                 push ax
00634e  16                 push ss
00634f  8D46F0             lea ax,[bp-0x10]
006352  50                 push ax
006353  8B56EA             mov dx,[bp-0x16]
006356  8B46E8             mov ax,[bp-0x18]
006359  050800             add ax,0x8
00635c  52                 push dx
00635d  50                 push ax
00635e  8B56EA             mov dx,[bp-0x16]
006361  8B46E8             mov ax,[bp-0x18]
006364  053800             add ax,0x38
006367  52                 push dx
006368  50                 push ax
006369  0E                 push cs
00636a  E8E80E             call 0x7255
00636d  83C410             add sp,byte +0x10
006370  B001               mov al,0x1
006372  50                 push ax
006373  16                 push ss
006374  8D46F8             lea ax,[bp-0x8]
006377  50                 push ax
006378  16                 push ss
006379  8D46F0             lea ax,[bp-0x10]
00637c  50                 push ax
00637d  FF76EA             push word [bp-0x16]
006380  FF76E8             push word [bp-0x18]
006383  FF7608             push word [bp+0x8]
006386  FF7606             push word [bp+0x6]
006389  0E                 push cs
00638a  E8DF0A             call 0x6e6c
00638d  83C412             add sp,byte +0x12
006390  EB25               jmp short 0x63b7
006392  B001               mov al,0x1
006394  50                 push ax
006395  33C0               xor ax,ax
006397  50                 push ax
006398  50                 push ax
006399  8B56EA             mov dx,[bp-0x16]
00639c  8B46E8             mov ax,[bp-0x18]
00639f  053800             add ax,0x38
0063a2  52                 push dx
0063a3  50                 push ax
0063a4  FF76EA             push word [bp-0x16]
0063a7  FF76E8             push word [bp-0x18]
0063aa  FF7608             push word [bp+0x8]
0063ad  FF7606             push word [bp+0x6]
0063b0  0E                 push cs
0063b1  E8B80A             call 0x6e6c
0063b4  83C412             add sp,byte +0x12
0063b7  EB25               jmp short 0x63de
0063b9  B000               mov al,0x0
0063bb  50                 push ax
0063bc  33C0               xor ax,ax
0063be  50                 push ax
0063bf  50                 push ax
0063c0  8B56EA             mov dx,[bp-0x16]
0063c3  8B46E8             mov ax,[bp-0x18]
0063c6  053800             add ax,0x38
0063c9  52                 push dx
0063ca  50                 push ax
0063cb  FF76EA             push word [bp-0x16]
0063ce  FF76E8             push word [bp-0x18]
0063d1  FF7608             push word [bp+0x8]
0063d4  FF7606             push word [bp+0x6]
0063d7  0E                 push cs
0063d8  E8910A             call 0x6e6c
0063db  83C412             add sp,byte +0x12
0063de  EB28               jmp short 0x6408
0063e0  C45EE8             les bx,[bp-0x18]
0063e3  26837F0200         cmp word [es:bx+0x2],byte +0x0
0063e8  741E               jz 0x6408
0063ea  B001               mov al,0x1
0063ec  50                 push ax
0063ed  33C0               xor ax,ax
0063ef  50                 push ax
0063f0  50                 push ax
0063f1  33C0               xor ax,ax
0063f3  50                 push ax
0063f4  50                 push ax
0063f5  FF76EA             push word [bp-0x16]
0063f8  FF76E8             push word [bp-0x18]
0063fb  FF7608             push word [bp+0x8]
0063fe  FF7606             push word [bp+0x6]
006401  0E                 push cs
006402  E8670A             call 0x6e6c
006405  83C412             add sp,byte +0x12
006408  C45EE8             les bx,[bp-0x18]
00640b  26C49F9C00         les bx,[es:bx+0x9c]
006410  8C46EA             mov [bp-0x16],es
006413  895EE8             mov [bp-0x18],bx
006416  8B46E8             mov ax,[bp-0x18]
006419  0B46EA             or ax,[bp-0x16]
00641c  7403               jz 0x6421
00641e  E9E0FE             jmp 0x6301
006421  C45E06             les bx,[bp+0x6]
006424  26C45F02           les bx,[es:bx+0x2]
006428  8C46EA             mov [bp-0x16],es
00642b  895EE8             mov [bp-0x18],bx
00642e  EB56               jmp short 0x6486
006430  C45EE8             les bx,[bp-0x18]
006433  26C49F9C00         les bx,[es:bx+0x9c]
006438  8C46EE             mov [bp-0x12],es
00643b  895EEC             mov [bp-0x14],bx
00643e  C45EE8             les bx,[bp-0x18]
006441  268B879800         mov ax,[es:bx+0x98]
006446  260B879A00         or ax,[es:bx+0x9a]
00644b  7411               jz 0x645e
00644d  FF76EA             push word [bp-0x16]
006450  FF76E8             push word [bp-0x18]
006453  C45EE8             les bx,[bp-0x18]
006456  26FF9F9800         call far [es:bx+0x98]
00645b  83C404             add sp,byte +0x4
00645e  C45EE8             les bx,[bp-0x18]
006461  2683BF960000       cmp word [es:bx+0x96],byte +0x0
006467  7414               jz 0x647d
006469  FF76EA             push word [bp-0x16]
00646c  FF76E8             push word [bp-0x18]
00646f  FF7608             push word [bp+0x8]
006472  FF7606             push word [bp+0x6]
006475  9A1A042606         call 0x626:0x41a
00647a  83C408             add sp,byte +0x8
00647d  C45EEC             les bx,[bp-0x14]
006480  8C46EA             mov [bp-0x16],es
006483  895EE8             mov [bp-0x18],bx
006486  8B46E8             mov ax,[bp-0x18]
006489  0B46EA             or ax,[bp-0x16]
00648c  75A2               jnz 0x6430
00648e  8BE5               mov sp,bp
006490  5D                 pop bp
006491  CB                 retf
006492  55                 push bp
006493  8BEC               mov bp,sp
006495  83EC04             sub sp,byte +0x4
006498  EB14               jmp short 0x64ae
00649a  FF76FE             push word [bp-0x2]
00649d  FF76FC             push word [bp-0x4]
0064a0  FF7608             push word [bp+0x8]
0064a3  FF7606             push word [bp+0x6]
0064a6  9A1A042606         call 0x626:0x41a
0064ab  83C408             add sp,byte +0x8
0064ae  C45E06             les bx,[bp+0x6]
0064b1  268B5704           mov dx,[es:bx+0x4]
0064b5  268B4702           mov ax,[es:bx+0x2]
0064b9  8956FE             mov [bp-0x2],dx
0064bc  8946FC             mov [bp-0x4],ax
0064bf  0BD0               or dx,ax
0064c1  75D7               jnz 0x649a
0064c3  8BE5               mov sp,bp
0064c5  5D                 pop bp
0064c6  CB                 retf
0064c7  55                 push bp
0064c8  8BEC               mov bp,sp
0064ca  83EC04             sub sp,byte +0x4
0064cd  33D2               xor dx,dx
0064cf  B8A400             mov ax,0xa4
0064d2  52                 push dx
0064d3  50                 push ax
0064d4  33D2               xor dx,dx
0064d6  B80100             mov ax,0x1
0064d9  52                 push dx
0064da  50                 push ax
0064db  9A00009F25         call 0x259f:0x0
0064e0  83C408             add sp,byte +0x8
0064e3  8956FE             mov [bp-0x2],dx
0064e6  8946FC             mov [bp-0x4],ax
0064e9  8B46FC             mov ax,[bp-0x4]
0064ec  0B46FE             or ax,[bp-0x2]
0064ef  7412               jz 0x6503
0064f1  C45EFC             les bx,[bp-0x4]
0064f4  26C747660100       mov word [es:bx+0x66],0x1
0064fa  C45EFC             les bx,[bp-0x4]
0064fd  26C747680100       mov word [es:bx+0x68],0x1
006503  8B56FE             mov dx,[bp-0x2]
006506  8B46FC             mov ax,[bp-0x4]
006509  EB00               jmp short 0x650b
00650b  8BE5               mov sp,bp
00650d  5D                 pop bp
00650e  CB                 retf
00650f  55                 push bp
006510  8BEC               mov bp,sp
006512  83EC08             sub sp,byte +0x8
006515  0E                 push cs
006516  E8AEFF             call 0x64c7
006519  8956FE             mov [bp-0x2],dx
00651c  8946FC             mov [bp-0x4],ax
00651f  8B46FC             mov ax,[bp-0x4]
006522  0B46FE             or ax,[bp-0x2]
006525  745F               jz 0x6586
006527  C45E06             les bx,[bp+0x6]
00652a  26C45F06           les bx,[es:bx+0x6]
00652e  8C46FA             mov [bp-0x6],es
006531  895EF8             mov [bp-0x8],bx
006534  8B56FE             mov dx,[bp-0x2]
006537  8B46FC             mov ax,[bp-0x4]
00653a  C45E06             les bx,[bp+0x6]
00653d  26895708           mov [es:bx+0x8],dx
006541  26894706           mov [es:bx+0x6],ax
006545  8B46F8             mov ax,[bp-0x8]
006548  0B46FA             or ax,[bp-0x6]
00654b  7428               jz 0x6575
00654d  8B56FA             mov dx,[bp-0x6]
006550  8B46F8             mov ax,[bp-0x8]
006553  C45EFC             les bx,[bp-0x4]
006556  268997A200         mov [es:bx+0xa2],dx
00655b  268987A000         mov [es:bx+0xa0],ax
006560  8B56FE             mov dx,[bp-0x2]
006563  8B46FC             mov ax,[bp-0x4]
006566  C45EF8             les bx,[bp-0x8]
006569  2689979E00         mov [es:bx+0x9e],dx
00656e  2689879C00         mov [es:bx+0x9c],ax
006573  EB11               jmp short 0x6586
006575  8B56FE             mov dx,[bp-0x2]
006578  8B46FC             mov ax,[bp-0x4]
00657b  C45E06             les bx,[bp+0x6]
00657e  26895704           mov [es:bx+0x4],dx
006582  26894702           mov [es:bx+0x2],ax
006586  8B56FE             mov dx,[bp-0x2]
006589  8B46FC             mov ax,[bp-0x4]
00658c  EB00               jmp short 0x658e
00658e  8BE5               mov sp,bp
006590  5D                 pop bp
006591  CB                 retf
006592  55                 push bp
006593  8BEC               mov bp,sp
006595  8B460A             mov ax,[bp+0xa]
006598  0B460C             or ax,[bp+0xc]
00659b  7503               jnz 0x65a0
00659d  E9D800             jmp 0x6678
0065a0  C45E06             les bx,[bp+0x6]
0065a3  268B5704           mov dx,[es:bx+0x4]
0065a7  268B4702           mov ax,[es:bx+0x2]
0065ab  3B560C             cmp dx,[bp+0xc]
0065ae  751D               jnz 0x65cd
0065b0  3B460A             cmp ax,[bp+0xa]
0065b3  7518               jnz 0x65cd
0065b5  C45E0A             les bx,[bp+0xa]
0065b8  268B979E00         mov dx,[es:bx+0x9e]
0065bd  268B879C00         mov ax,[es:bx+0x9c]
0065c2  C45E06             les bx,[bp+0x6]
0065c5  26895704           mov [es:bx+0x4],dx
0065c9  26894702           mov [es:bx+0x2],ax
0065cd  C45E06             les bx,[bp+0x6]
0065d0  268B5708           mov dx,[es:bx+0x8]
0065d4  268B4706           mov ax,[es:bx+0x6]
0065d8  3B560C             cmp dx,[bp+0xc]
0065db  751D               jnz 0x65fa
0065dd  3B460A             cmp ax,[bp+0xa]
0065e0  7518               jnz 0x65fa
0065e2  C45E0A             les bx,[bp+0xa]
0065e5  268B97A200         mov dx,[es:bx+0xa2]
0065ea  268B87A000         mov ax,[es:bx+0xa0]
0065ef  C45E06             les bx,[bp+0x6]
0065f2  26895708           mov [es:bx+0x8],dx
0065f6  26894706           mov [es:bx+0x6],ax
0065fa  C45E0A             les bx,[bp+0xa]
0065fd  268B87A000         mov ax,[es:bx+0xa0]
006602  260B87A200         or ax,[es:bx+0xa2]
006607  741F               jz 0x6628
006609  C45E0A             les bx,[bp+0xa]
00660c  268B979E00         mov dx,[es:bx+0x9e]
006611  268B879C00         mov ax,[es:bx+0x9c]
006616  C45E0A             les bx,[bp+0xa]
006619  26C49FA000         les bx,[es:bx+0xa0]
00661e  2689979E00         mov [es:bx+0x9e],dx
006623  2689879C00         mov [es:bx+0x9c],ax
006628  C45E0A             les bx,[bp+0xa]
00662b  268B879C00         mov ax,[es:bx+0x9c]
006630  260B879E00         or ax,[es:bx+0x9e]
006635  741F               jz 0x6656
006637  C45E0A             les bx,[bp+0xa]
00663a  268B97A200         mov dx,[es:bx+0xa2]
00663f  268B87A000         mov ax,[es:bx+0xa0]
006644  C45E0A             les bx,[bp+0xa]
006647  26C49F9C00         les bx,[es:bx+0x9c]
00664c  268997A200         mov [es:bx+0xa2],dx
006651  268987A000         mov [es:bx+0xa0],ax
006656  C45E0A             les bx,[bp+0xa]
006659  26C787A2000000     mov word [es:bx+0xa2],0x0
006660  26C787A0000000     mov word [es:bx+0xa0],0x0
006667  C45E0A             les bx,[bp+0xa]
00666a  26C7879E000000     mov word [es:bx+0x9e],0x0
006671  26C7879C000000     mov word [es:bx+0x9c],0x0
006678  5D                 pop bp
006679  CB                 retf
00667a  55                 push bp
00667b  8BEC               mov bp,sp
00667d  8B460A             mov ax,[bp+0xa]
006680  0B460C             or ax,[bp+0xc]
006683  741F               jz 0x66a4
006685  FF760C             push word [bp+0xc]
006688  FF760A             push word [bp+0xa]
00668b  FF7608             push word [bp+0x8]
00668e  FF7606             push word [bp+0x6]
006691  0E                 push cs
006692  E8FDFE             call 0x6592
006695  8BE5               mov sp,bp
006697  FF760C             push word [bp+0xc]
00669a  FF760A             push word [bp+0xa]
00669d  9ADB02AC25         call 0x25ac:0x2db
0066a2  8BE5               mov sp,bp
0066a4  5D                 pop bp
0066a5  CB                 retf
0066a6  55                 push bp
0066a7  8BEC               mov bp,sp
0066a9  C45E06             les bx,[bp+0x6]
0066ac  268B4762           mov ax,[es:bx+0x62]
0066b0  3B460A             cmp ax,[bp+0xa]
0066b3  7E14               jng 0x66c9
0066b5  C45E06             les bx,[bp+0x6]
0066b8  268B4766           mov ax,[es:bx+0x66]
0066bc  C45E06             les bx,[bp+0x6]
0066bf  262B4762           sub ax,[es:bx+0x62]
0066c3  40                 inc ax
0066c4  01460A             add [bp+0xa],ax
0066c7  EB1E               jmp short 0x66e7
0066c9  C45E06             les bx,[bp+0x6]
0066cc  268B4766           mov ax,[es:bx+0x66]
0066d0  3B460A             cmp ax,[bp+0xa]
0066d3  7D12               jnl 0x66e7
0066d5  C45E06             les bx,[bp+0x6]
0066d8  268B4766           mov ax,[es:bx+0x66]
0066dc  C45E06             les bx,[bp+0x6]
0066df  262B4762           sub ax,[es:bx+0x62]
0066e3  40                 inc ax
0066e4  29460A             sub [bp+0xa],ax
0066e7  8B460A             mov ax,[bp+0xa]
0066ea  C45E06             les bx,[bp+0x6]
0066ed  26894764           mov [es:bx+0x64],ax
0066f1  C45E06             les bx,[bp+0x6]
0066f4  268B476C           mov ax,[es:bx+0x6c]
0066f8  260B476E           or ax,[es:bx+0x6e]
0066fc  7423               jz 0x6721
0066fe  C45E06             les bx,[bp+0x6]
006701  83C318             add bx,byte +0x18
006704  06                 push es
006705  53                 push bx
006706  C45E06             les bx,[bp+0x6]
006709  26C45F6C           les bx,[es:bx+0x6c]
00670d  8B460A             mov ax,[bp+0xa]
006710  BA0C00             mov dx,0xc
006713  F7E2               mul dx
006715  03D8               add bx,ax
006717  06                 push es
006718  53                 push bx
006719  B90C00             mov cx,0xc
00671c  9A40260000         call 0x0:0x2640
006721  C45E06             les bx,[bp+0x6]
006724  268B4770           mov ax,[es:bx+0x70]
006728  260B4772           or ax,[es:bx+0x72]
00672c  7423               jz 0x6751
00672e  C45E06             les bx,[bp+0x6]
006731  83C324             add bx,byte +0x24
006734  06                 push es
006735  53                 push bx
006736  C45E06             les bx,[bp+0x6]
006739  26C45F70           les bx,[es:bx+0x70]
00673d  8B460A             mov ax,[bp+0xa]
006740  BA0C00             mov dx,0xc
006743  F7E2               mul dx
006745  03D8               add bx,ax
006747  06                 push es
006748  53                 push bx
006749  B90C00             mov cx,0xc
00674c  9A40260000         call 0x0:0x2640
006751  C45E06             les bx,[bp+0x6]
006754  83C310             add bx,byte +0x10
006757  06                 push es
006758  53                 push bx
006759  C45E06             les bx,[bp+0x6]
00675c  83C31C             add bx,byte +0x1c
00675f  06                 push es
006760  53                 push bx
006761  B90800             mov cx,0x8
006764  9A40260000         call 0x0:0x2640
006769  C45E06             les bx,[bp+0x6]
00676c  268B4706           mov ax,[es:bx+0x6]
006770  C45E06             les bx,[bp+0x6]
006773  2689470A           mov [es:bx+0xa],ax
006777  C45E06             les bx,[bp+0x6]
00677a  268B4706           mov ax,[es:bx+0x6]
00677e  C45E06             les bx,[bp+0x6]
006781  26034716           add ax,[es:bx+0x16]
006785  C45E06             les bx,[bp+0x6]
006788  262B4712           sub ax,[es:bx+0x12]
00678c  C45E06             les bx,[bp+0x6]
00678f  2689470E           mov [es:bx+0xe],ax
006793  C45E06             les bx,[bp+0x6]
006796  268B4704           mov ax,[es:bx+0x4]
00679a  C45E06             les bx,[bp+0x6]
00679d  26894708           mov [es:bx+0x8],ax
0067a1  C45E06             les bx,[bp+0x6]
0067a4  268B4704           mov ax,[es:bx+0x4]
0067a8  C45E06             les bx,[bp+0x6]
0067ab  26034714           add ax,[es:bx+0x14]
0067af  C45E06             les bx,[bp+0x6]
0067b2  262B4710           sub ax,[es:bx+0x10]
0067b6  C45E06             les bx,[bp+0x6]
0067b9  2689470C           mov [es:bx+0xc],ax
0067bd  C45E06             les bx,[bp+0x6]
0067c0  26C7070100         mov word [es:bx],0x1
0067c5  5D                 pop bp
0067c6  CB                 retf
0067c7  55                 push bp
0067c8  8BEC               mov bp,sp
0067ca  83EC04             sub sp,byte +0x4
0067cd  FF7608             push word [bp+0x8]
0067d0  FF7606             push word [bp+0x6]
0067d3  0E                 push cs
0067d4  E838FD             call 0x650f
0067d7  83C404             add sp,byte +0x4
0067da  8956FE             mov [bp-0x2],dx
0067dd  8946FC             mov [bp-0x4],ax
0067e0  8B46FC             mov ax,[bp-0x4]
0067e3  0B46FE             or ax,[bp-0x2]
0067e6  7503               jnz 0x67eb
0067e8  E9A600             jmp 0x6891
0067eb  8B4610             mov ax,[bp+0x10]
0067ee  0B4612             or ax,[bp+0x12]
0067f1  7415               jz 0x6808
0067f3  C45EFC             les bx,[bp-0x4]
0067f6  83C318             add bx,byte +0x18
0067f9  06                 push es
0067fa  53                 push bx
0067fb  C45E10             les bx,[bp+0x10]
0067fe  06                 push es
0067ff  53                 push bx
006800  B90C00             mov cx,0xc
006803  9A40260000         call 0x0:0x2640
006808  8B4614             mov ax,[bp+0x14]
00680b  0B4616             or ax,[bp+0x16]
00680e  7415               jz 0x6825
006810  C45EFC             les bx,[bp-0x4]
006813  83C324             add bx,byte +0x24
006816  06                 push es
006817  53                 push bx
006818  C45E14             les bx,[bp+0x14]
00681b  06                 push es
00681c  53                 push bx
00681d  B90C00             mov cx,0xc
006820  9A40260000         call 0x0:0x2640
006825  FF76FE             push word [bp-0x2]
006828  FF76FC             push word [bp-0x4]
00682b  9A3D062606         call 0x626:0x63d
006830  83C404             add sp,byte +0x4
006833  8B461A             mov ax,[bp+0x1a]
006836  C45EFC             les bx,[bp-0x4]
006839  26894730           mov [es:bx+0x30],ax
00683d  8B4618             mov ax,[bp+0x18]
006840  48                 dec ax
006841  C45EFC             les bx,[bp-0x4]
006844  26894766           mov [es:bx+0x66],ax
006848  8B5612             mov dx,[bp+0x12]
00684b  8B4610             mov ax,[bp+0x10]
00684e  C45EFC             les bx,[bp-0x4]
006851  2689576E           mov [es:bx+0x6e],dx
006855  2689476C           mov [es:bx+0x6c],ax
006859  8B5616             mov dx,[bp+0x16]
00685c  8B4614             mov ax,[bp+0x14]
00685f  C45EFC             les bx,[bp-0x4]
006862  26895772           mov [es:bx+0x72],dx
006866  26894770           mov [es:bx+0x70],ax
00686a  8B460E             mov ax,[bp+0xe]
00686d  D1E0               shl ax,1
00686f  D1E0               shl ax,1
006871  C45E0A             les bx,[bp+0xa]
006874  03D8               add bx,ax
006876  268B4702           mov ax,[es:bx+0x2]
00687a  8B4E0C             mov cx,[bp+0xc]
00687d  8B5E0A             mov bx,[bp+0xa]
006880  03D8               add bx,ax
006882  51                 push cx
006883  53                 push bx
006884  C45EFC             les bx,[bp-0x4]
006887  58                 pop ax
006888  5A                 pop dx
006889  26895776           mov [es:bx+0x76],dx
00688d  26894774           mov [es:bx+0x74],ax
006891  8B56FE             mov dx,[bp-0x2]
006894  8B46FC             mov ax,[bp-0x4]
006897  EB00               jmp short 0x6899
006899  8BE5               mov sp,bp
00689b  5D                 pop bp
00689c  CB                 retf
00689d  55                 push bp
00689e  8BEC               mov bp,sp
0068a0  8B4606             mov ax,[bp+0x6]
0068a3  0B4608             or ax,[bp+0x8]
0068a6  745D               jz 0x6905
0068a8  C45E06             les bx,[bp+0x6]
0068ab  268B4718           mov ax,[es:bx+0x18]
0068af  260B471A           or ax,[es:bx+0x1a]
0068b3  7450               jz 0x6905
0068b5  C45E06             les bx,[bp+0x6]
0068b8  83C308             add bx,byte +0x8
0068bb  06                 push es
0068bc  53                 push bx
0068bd  C45E06             les bx,[bp+0x6]
0068c0  83C310             add bx,byte +0x10
0068c3  06                 push es
0068c4  53                 push bx
0068c5  B90800             mov cx,0x8
0068c8  9A40260000         call 0x0:0x2640
0068cd  C45E06             les bx,[bp+0x6]
0068d0  268B4706           mov ax,[es:bx+0x6]
0068d4  C45E06             les bx,[bp+0x6]
0068d7  2601470A           add [es:bx+0xa],ax
0068db  C45E06             les bx,[bp+0x6]
0068de  268B4706           mov ax,[es:bx+0x6]
0068e2  C45E06             les bx,[bp+0x6]
0068e5  2601470E           add [es:bx+0xe],ax
0068e9  C45E06             les bx,[bp+0x6]
0068ec  268B4704           mov ax,[es:bx+0x4]
0068f0  C45E06             les bx,[bp+0x6]
0068f3  26014708           add [es:bx+0x8],ax
0068f7  C45E06             les bx,[bp+0x6]
0068fa  268B4704           mov ax,[es:bx+0x4]
0068fe  C45E06             les bx,[bp+0x6]
006901  2601470C           add [es:bx+0xc],ax
006905  5D                 pop bp
006906  CB                 retf
006907  55                 push bp
006908  8BEC               mov bp,sp
00690a  83EC12             sub sp,byte +0x12
00690d  C646FE01           mov byte [bp-0x2],0x1
006911  C646FF01           mov byte [bp-0x1],0x1
006915  C45E0A             les bx,[bp+0xa]
006918  83C332             add bx,byte +0x32
00691b  06                 push es
00691c  53                 push bx
00691d  C45E0A             les bx,[bp+0xa]
006920  43                 inc bx
006921  43                 inc bx
006922  06                 push es
006923  53                 push bx
006924  B93000             mov cx,0x30
006927  9A40260000         call 0x0:0x2640
00692c  C45E0A             les bx,[bp+0xa]
00692f  268B477C           mov ax,[es:bx+0x7c]
006933  C45E0A             les bx,[bp+0xa]
006936  263B477E           cmp ax,[es:bx+0x7e]
00693a  740B               jz 0x6947
00693c  C45E0A             les bx,[bp+0xa]
00693f  26FF477C           inc word [es:bx+0x7c]
006943  C646FF00           mov byte [bp-0x1],0x0
006947  E9F004             jmp 0x6e3a
00694a  C45E0A             les bx,[bp+0xa]
00694d  26C45F74           les bx,[es:bx+0x74]
006951  06                 push es
006952  53                 push bx
006953  C45E0A             les bx,[bp+0xa]
006956  58                 pop ax
006957  5A                 pop dx
006958  26034778           add ax,[es:bx+0x78]
00695c  8956FC             mov [bp-0x4],dx
00695f  8946FA             mov [bp-0x6],ax
006962  C646FE01           mov byte [bp-0x2],0x1
006966  C45EFA             les bx,[bp-0x6]
006969  268A4701           mov al,[es:bx+0x1]
00696d  B400               mov ah,0x0
00696f  3D0800             cmp ax,0x8
006972  7503               jnz 0x6977
006974  E98403             jmp 0x6cfb
006977  7F21               jg 0x699a
006979  3D0700             cmp ax,0x7
00697c  7603               jna 0x6981
00697e  E99804             jmp 0x6e19
006981  8BD8               mov bx,ax
006983  D1E3               shl bx,1
006985  2EFFA72A07         jmp [cs:bx+0x72a]
00698a  7B07               jpo 0x6993
00698c  7E07               jng 0x6995
00698e  B807B8             mov ax,0xb807
006991  07                 pop es
006992  A5                 movsw
006993  09BC09D5           or [si-0x2af7],di
006997  09EE               or si,bp
006999  093D               or [di],di
00699b  0D0075             or ax,0x7500
00699e  03E9               add bp,cx
0069a0  E103               loope 0x69a5
0069a2  7F1C               jg 0x69c0
0069a4  2D0900             sub ax,0x9
0069a7  3D0300             cmp ax,0x3
0069aa  7603               jna 0x69af
0069ac  E96A04             jmp 0x6e19
0069af  8BD8               mov bx,ax
0069b1  D1E3               shl bx,1
0069b3  2EFFA75807         jmp [cs:bx+0x758]
0069b8  AF                 scasw
0069b9  0AC3               or al,bl
0069bb  0AD3               or dl,bl
0069bd  0A0A               or cl,[bp+si]
0069bf  0B3D               or di,[di]
0069c1  0E                 push cs
0069c2  007503             add [di+0x3],dh
0069c5  E9DB03             jmp 0x6da3
0069c8  3DFE00             cmp ax,0xfe
0069cb  7503               jnz 0x69d0
0069cd  E9EF03             jmp 0x6dbf
0069d0  3DFF00             cmp ax,0xff
0069d3  7503               jnz 0x69d8
0069d5  E93104             jmp 0x6e09
0069d8  E93E04             jmp 0x6e19
0069db  E93D04             jmp 0x6e1b
0069de  807EFF00           cmp byte [bp-0x1],0x0
0069e2  742D               jz 0x6a11
0069e4  C45E0A             les bx,[bp+0xa]
0069e7  26C7477C0100       mov word [es:bx+0x7c],0x1
0069ed  C45EFA             les bx,[bp-0x6]
0069f0  268B4702           mov ax,[es:bx+0x2]
0069f4  C45E0A             les bx,[bp+0xa]
0069f7  2689477E           mov [es:bx+0x7e],ax
0069fb  C45E0A             les bx,[bp+0xa]
0069fe  26837F7E00         cmp word [es:bx+0x7e],byte +0x0
006a03  750C               jnz 0x6a11
006a05  C45E0A             les bx,[bp+0xa]
006a08  26C7477C0000       mov word [es:bx+0x7c],0x0
006a0e  E90A04             jmp 0x6e1b
006a11  C646FE00           mov byte [bp-0x2],0x0
006a15  E90304             jmp 0x6e1b
006a18  C646FE00           mov byte [bp-0x2],0x0
006a1c  807EFF00           cmp byte [bp-0x1],0x0
006a20  7503               jnz 0x6a25
006a22  E92B01             jmp 0x6b50
006a25  C45EFA             les bx,[bp-0x6]
006a28  8C46F8             mov [bp-0x8],es
006a2b  895EF6             mov [bp-0xa],bx
006a2e  C45EF6             les bx,[bp-0xa]
006a31  268B4702           mov ax,[es:bx+0x2]
006a35  C45E0A             les bx,[bp+0xa]
006a38  2689477E           mov [es:bx+0x7e],ax
006a3c  C45EF6             les bx,[bp-0xa]
006a3f  268B4704           mov ax,[es:bx+0x4]
006a43  99                 cwd
006a44  8956F0             mov [bp-0x10],dx
006a47  8946EE             mov [bp-0x12],ax
006a4a  C45EF6             les bx,[bp-0xa]
006a4d  268B4706           mov ax,[es:bx+0x6]
006a51  99                 cwd
006a52  8956F4             mov [bp-0xc],dx
006a55  8946F2             mov [bp-0xe],ax
006a58  C45E0A             les bx,[bp+0xa]
006a5b  268B4706           mov ax,[es:bx+0x6]
006a5f  99                 cwd
006a60  8BD0               mov dx,ax
006a62  33C0               xor ax,ax
006a64  C45E0A             les bx,[bp+0xa]
006a67  2689978200         mov [es:bx+0x82],dx
006a6c  2689878000         mov [es:bx+0x80],ax
006a71  C45E0A             les bx,[bp+0xa]
006a74  268B4704           mov ax,[es:bx+0x4]
006a78  99                 cwd
006a79  8BD0               mov dx,ax
006a7b  33C0               xor ax,ax
006a7d  C45E0A             les bx,[bp+0xa]
006a80  2689978600         mov [es:bx+0x86],dx
006a85  2689878400         mov [es:bx+0x84],ax
006a8a  C45EF6             les bx,[bp-0xa]
006a8d  26807F0103         cmp byte [es:bx+0x1],0x3
006a92  751C               jnz 0x6ab0
006a94  C45E0A             les bx,[bp+0xa]
006a97  268B4706           mov ax,[es:bx+0x6]
006a9b  99                 cwd
006a9c  2946EE             sub [bp-0x12],ax
006a9f  1956F0             sbb [bp-0x10],dx
006aa2  C45E0A             les bx,[bp+0xa]
006aa5  268B4704           mov ax,[es:bx+0x4]
006aa9  99                 cwd
006aaa  2946F2             sub [bp-0xe],ax
006aad  1956F4             sbb [bp-0xc],dx
006ab0  C45E0A             les bx,[bp+0xa]
006ab3  26837F7E00         cmp word [es:bx+0x7e],byte +0x0
006ab8  745B               jz 0x6b15
006aba  C45E0A             les bx,[bp+0xa]
006abd  268B477E           mov ax,[es:bx+0x7e]
006ac1  99                 cwd
006ac2  52                 push dx
006ac3  50                 push ax
006ac4  8B56F0             mov dx,[bp-0x10]
006ac7  8B46EE             mov ax,[bp-0x12]
006aca  8BD0               mov dx,ax
006acc  33C0               xor ax,ax
006ace  52                 push dx
006acf  50                 push ax
006ad0  9A78250000         call 0x0:0x2578
006ad5  C45E0A             les bx,[bp+0xa]
006ad8  2689978A00         mov [es:bx+0x8a],dx
006add  2689878800         mov [es:bx+0x88],ax
006ae2  C45E0A             les bx,[bp+0xa]
006ae5  268B477E           mov ax,[es:bx+0x7e]
006ae9  99                 cwd
006aea  52                 push dx
006aeb  50                 push ax
006aec  8B56F4             mov dx,[bp-0xc]
006aef  8B46F2             mov ax,[bp-0xe]
006af2  8BD0               mov dx,ax
006af4  33C0               xor ax,ax
006af6  52                 push dx
006af7  50                 push ax
006af8  9A78250000         call 0x0:0x2578
006afd  C45E0A             les bx,[bp+0xa]
006b00  2689978E00         mov [es:bx+0x8e],dx
006b05  2689878C00         mov [es:bx+0x8c],ax
006b0a  C45E0A             les bx,[bp+0xa]
006b0d  26C7477C0100       mov word [es:bx+0x7c],0x1
006b13  EB3B               jmp short 0x6b50
006b15  8B56F0             mov dx,[bp-0x10]
006b18  8B46EE             mov ax,[bp-0x12]
006b1b  8BD0               mov dx,ax
006b1d  33C0               xor ax,ax
006b1f  C45E0A             les bx,[bp+0xa]
006b22  2689978A00         mov [es:bx+0x8a],dx
006b27  2689878800         mov [es:bx+0x88],ax
006b2c  8B56F4             mov dx,[bp-0xc]
006b2f  8B46F2             mov ax,[bp-0xe]
006b32  8BD0               mov dx,ax
006b34  33C0               xor ax,ax
006b36  C45E0A             les bx,[bp+0xa]
006b39  2689978E00         mov [es:bx+0x8e],dx
006b3e  2689878C00         mov [es:bx+0x8c],ax
006b43  C45E0A             les bx,[bp+0xa]
006b46  26C7477C0000       mov word [es:bx+0x7c],0x0
006b4c  C646FE01           mov byte [bp-0x2],0x1
006b50  C45E0A             les bx,[bp+0xa]
006b53  268B978A00         mov dx,[es:bx+0x8a]
006b58  268B878800         mov ax,[es:bx+0x88]
006b5d  C45E0A             les bx,[bp+0xa]
006b60  2601878000         add [es:bx+0x80],ax
006b65  2611978200         adc [es:bx+0x82],dx
006b6a  C45E0A             les bx,[bp+0xa]
006b6d  268B978200         mov dx,[es:bx+0x82]
006b72  268B878000         mov ax,[es:bx+0x80]
006b77  050080             add ax,0x8000
006b7a  83D200             adc dx,byte +0x0
006b7d  C45E0A             les bx,[bp+0xa]
006b80  262B5706           sub dx,[es:bx+0x6]
006b84  8956F8             mov [bp-0x8],dx
006b87  8B46F8             mov ax,[bp-0x8]
006b8a  C45E0A             les bx,[bp+0xa]
006b8d  26014706           add [es:bx+0x6],ax
006b91  8B46F8             mov ax,[bp-0x8]
006b94  C45E0A             les bx,[bp+0xa]
006b97  2601470A           add [es:bx+0xa],ax
006b9b  8B46F8             mov ax,[bp-0x8]
006b9e  C45E0A             les bx,[bp+0xa]
006ba1  2601470E           add [es:bx+0xe],ax
006ba5  C45E0A             les bx,[bp+0xa]
006ba8  268B978E00         mov dx,[es:bx+0x8e]
006bad  268B878C00         mov ax,[es:bx+0x8c]
006bb2  C45E0A             les bx,[bp+0xa]
006bb5  2601878400         add [es:bx+0x84],ax
006bba  2611978600         adc [es:bx+0x86],dx
006bbf  C45E0A             les bx,[bp+0xa]
006bc2  268B978600         mov dx,[es:bx+0x86]
006bc7  268B878400         mov ax,[es:bx+0x84]
006bcc  050080             add ax,0x8000
006bcf  83D200             adc dx,byte +0x0
006bd2  C45E0A             les bx,[bp+0xa]
006bd5  262B5704           sub dx,[es:bx+0x4]
006bd9  8956F8             mov [bp-0x8],dx
006bdc  8B46F8             mov ax,[bp-0x8]
006bdf  C45E0A             les bx,[bp+0xa]
006be2  26014704           add [es:bx+0x4],ax
006be6  8B46F8             mov ax,[bp-0x8]
006be9  C45E0A             les bx,[bp+0xa]
006bec  26014708           add [es:bx+0x8],ax
006bf0  8B46F8             mov ax,[bp-0x8]
006bf3  C45E0A             les bx,[bp+0xa]
006bf6  2601470C           add [es:bx+0xc],ax
006bfa  C45E0A             les bx,[bp+0xa]
006bfd  26C7070100         mov word [es:bx],0x1
006c02  E91602             jmp 0x6e1b
006c05  C45EFA             les bx,[bp-0x6]
006c08  26FF7702           push word [es:bx+0x2]
006c0c  FF760C             push word [bp+0xc]
006c0f  FF760A             push word [bp+0xa]
006c12  0E                 push cs
006c13  E890FA             call 0x66a6
006c16  83C406             add sp,byte +0x6
006c19  E9FF01             jmp 0x6e1b
006c1c  C45E0A             les bx,[bp+0xa]
006c1f  268B4764           mov ax,[es:bx+0x64]
006c23  40                 inc ax
006c24  50                 push ax
006c25  FF760C             push word [bp+0xc]
006c28  FF760A             push word [bp+0xa]
006c2b  0E                 push cs
006c2c  E877FA             call 0x66a6
006c2f  83C406             add sp,byte +0x6
006c32  E9E601             jmp 0x6e1b
006c35  C45E0A             les bx,[bp+0xa]
006c38  268B4764           mov ax,[es:bx+0x64]
006c3c  48                 dec ax
006c3d  50                 push ax
006c3e  FF760C             push word [bp+0xc]
006c41  FF760A             push word [bp+0xa]
006c44  0E                 push cs
006c45  E85EFA             call 0x66a6
006c48  83C406             add sp,byte +0x6
006c4b  E9CD01             jmp 0x6e1b
006c4e  C45EFA             les bx,[bp-0x6]
006c51  8C46F8             mov [bp-0x8],es
006c54  895EF6             mov [bp-0xa],bx
006c57  C45E0A             les bx,[bp+0xa]
006c5a  2683BF940000       cmp word [es:bx+0x94],byte +0x0
006c60  754B               jnz 0x6cad
006c62  C45EF6             les bx,[bp-0xa]
006c65  268B4702           mov ax,[es:bx+0x2]
006c69  C45E0A             les bx,[bp+0xa]
006c6c  2689879400         mov [es:bx+0x94],ax
006c71  C45E0A             les bx,[bp+0xa]
006c74  268B577A           mov dx,[es:bx+0x7a]
006c78  268B4778           mov ax,[es:bx+0x78]
006c7c  C45EF6             les bx,[bp-0xa]
006c7f  268B5F06           mov bx,[es:bx+0x6]
006c83  33C9               xor cx,cx
006c85  2BC3               sub ax,bx
006c87  1BD1               sbb dx,cx
006c89  C45EF6             les bx,[bp-0xa]
006c8c  268A1F             mov bl,[es:bx]
006c8f  B700               mov bh,0x0
006c91  52                 push dx
006c92  50                 push ax
006c93  8BC3               mov ax,bx
006c95  99                 cwd
006c96  5B                 pop bx
006c97  59                 pop cx
006c98  2BD8               sub bx,ax
006c9a  1BCA               sbb cx,dx
006c9c  51                 push cx
006c9d  53                 push bx
006c9e  C45E0A             les bx,[bp+0xa]
006ca1  58                 pop ax
006ca2  5A                 pop dx
006ca3  2689577A           mov [es:bx+0x7a],dx
006ca7  26894778           mov [es:bx+0x78],ax
006cab  EB4B               jmp short 0x6cf8
006cad  C45E0A             les bx,[bp+0xa]
006cb0  26FF8F9400         dec word [es:bx+0x94]
006cb5  268B879400         mov ax,[es:bx+0x94]
006cba  0BC0               or ax,ax
006cbc  743A               jz 0x6cf8
006cbe  C45E0A             les bx,[bp+0xa]
006cc1  268B577A           mov dx,[es:bx+0x7a]
006cc5  268B4778           mov ax,[es:bx+0x78]
006cc9  C45EF6             les bx,[bp-0xa]
006ccc  268B5F06           mov bx,[es:bx+0x6]
006cd0  33C9               xor cx,cx
006cd2  2BC3               sub ax,bx
006cd4  1BD1               sbb dx,cx
006cd6  C45EF6             les bx,[bp-0xa]
006cd9  268A1F             mov bl,[es:bx]
006cdc  B700               mov bh,0x0
006cde  52                 push dx
006cdf  50                 push ax
006ce0  8BC3               mov ax,bx
006ce2  99                 cwd
006ce3  5B                 pop bx
006ce4  59                 pop cx
006ce5  2BD8               sub bx,ax
006ce7  1BCA               sbb cx,dx
006ce9  51                 push cx
006cea  53                 push bx
006ceb  C45E0A             les bx,[bp+0xa]
006cee  58                 pop ax
006cef  5A                 pop dx
006cf0  2689577A           mov [es:bx+0x7a],dx
006cf4  26894778           mov [es:bx+0x78],ax
006cf8  E92001             jmp 0x6e1b
006cfb  C45E0A             les bx,[bp+0xa]
006cfe  26C747020000       mov word [es:bx+0x2],0x0
006d04  C45E0A             les bx,[bp+0xa]
006d07  26C7070100         mov word [es:bx],0x1
006d0c  E90C01             jmp 0x6e1b
006d0f  C45E0A             les bx,[bp+0xa]
006d12  26C747020100       mov word [es:bx+0x2],0x1
006d18  C45E0A             les bx,[bp+0xa]
006d1b  26C7070100         mov word [es:bx],0x1
006d20  E9F800             jmp 0x6e1b
006d23  C45EFA             les bx,[bp-0x6]
006d26  268B4702           mov ax,[es:bx+0x2]
006d2a  C45E06             les bx,[bp+0x6]
006d2d  268907             mov [es:bx],ax
006d30  E9E800             jmp 0x6e1b
006d33  807EFF00           cmp byte [bp-0x1],0x0
006d37  7412               jz 0x6d4b
006d39  C45E0A             les bx,[bp+0xa]
006d3c  26C7477C0100       mov word [es:bx+0x7c],0x1
006d42  C45E0A             les bx,[bp+0xa]
006d45  26C7477E0100       mov word [es:bx+0x7e],0x1
006d4b  C45EFA             les bx,[bp-0x6]
006d4e  268B4702           mov ax,[es:bx+0x2]
006d52  C45E06             les bx,[bp+0x6]
006d55  263B07             cmp ax,[es:bx]
006d58  740D               jz 0x6d67
006d5a  C45E0A             les bx,[bp+0xa]
006d5d  26C7477C0000       mov word [es:bx+0x7c],0x0
006d63  C646FE00           mov byte [bp-0x2],0x0
006d67  E9B100             jmp 0x6e1b
006d6a  C45EFA             les bx,[bp-0x6]
006d6d  268B4702           mov ax,[es:bx+0x2]
006d71  C45E0A             les bx,[bp+0xa]
006d74  26894730           mov [es:bx+0x30],ax
006d78  C45E0A             les bx,[bp+0xa]
006d7b  26C7070100         mov word [es:bx],0x1
006d80  E99800             jmp 0x6e1b
006d83  C45E06             les bx,[bp+0x6]
006d86  268B470E           mov ax,[es:bx+0xe]
006d8a  260B4710           or ax,[es:bx+0x10]
006d8e  7410               jz 0x6da0
006d90  C45EFA             les bx,[bp-0x6]
006d93  26FF7702           push word [es:bx+0x2]
006d97  C45E06             les bx,[bp+0x6]
006d9a  26FF5F0E           call far [es:bx+0xe]
006d9e  44                 inc sp
006d9f  44                 inc sp
006da0  E97800             jmp 0x6e1b
006da3  C45E0A             les bx,[bp+0xa]
006da6  26C747020000       mov word [es:bx+0x2],0x0
006dac  C45E0A             les bx,[bp+0xa]
006daf  26C747320000       mov word [es:bx+0x32],0x0
006db5  C45E0A             les bx,[bp+0xa]
006db8  26C7070100         mov word [es:bx],0x1
006dbd  EB5C               jmp short 0x6e1b
006dbf  C45E0A             les bx,[bp+0xa]
006dc2  268B879000         mov ax,[es:bx+0x90]
006dc7  260B879200         or ax,[es:bx+0x92]
006dcc  7439               jz 0x6e07
006dce  8A46FF             mov al,[bp-0x1]
006dd1  B400               mov ah,0x0
006dd3  50                 push ax
006dd4  FF760C             push word [bp+0xc]
006dd7  FF760A             push word [bp+0xa]
006dda  C45EFA             les bx,[bp-0x6]
006ddd  26FF7702           push word [es:bx+0x2]
006de1  C45E0A             les bx,[bp+0xa]
006de4  26FF9F9000         call far [es:bx+0x90]
006de9  83C408             add sp,byte +0x8
006dec  8846FE             mov [bp-0x2],al
006def  C45E0A             les bx,[bp+0xa]
006df2  26C45F74           les bx,[es:bx+0x74]
006df6  06                 push es
006df7  53                 push bx
006df8  C45E0A             les bx,[bp+0xa]
006dfb  58                 pop ax
006dfc  5A                 pop dx
006dfd  26034778           add ax,[es:bx+0x78]
006e01  8956FC             mov [bp-0x4],dx
006e04  8946FA             mov [bp-0x6],ax
006e07  EB12               jmp short 0x6e1b
006e09  C45E0A             les bx,[bp+0xa]
006e0c  26C78796000100     mov word [es:bx+0x96],0x1
006e13  C646FE00           mov byte [bp-0x2],0x0
006e17  EB02               jmp short 0x6e1b
006e19  EB00               jmp short 0x6e1b
006e1b  807EFE00           cmp byte [bp-0x2],0x0
006e1f  7419               jz 0x6e3a
006e21  C45EFA             les bx,[bp-0x6]
006e24  268A07             mov al,[es:bx]
006e27  32E4               xor ah,ah
006e29  33D2               xor dx,dx
006e2b  C45E0A             les bx,[bp+0xa]
006e2e  26014778           add [es:bx+0x78],ax
006e32  2611577A           adc [es:bx+0x7a],dx
006e36  C646FF01           mov byte [bp-0x1],0x1
006e3a  807EFE00           cmp byte [bp-0x2],0x0
006e3e  7403               jz 0x6e43
006e40  E907FB             jmp 0x694a
006e43  C45E0A             les bx,[bp+0xa]
006e46  268B477C           mov ax,[es:bx+0x7c]
006e4a  C45E0A             les bx,[bp+0xa]
006e4d  263B477E           cmp ax,[es:bx+0x7e]
006e51  7515               jnz 0x6e68
006e53  C45EFA             les bx,[bp-0x6]
006e56  268A07             mov al,[es:bx]
006e59  32E4               xor ah,ah
006e5b  33D2               xor dx,dx
006e5d  C45E0A             les bx,[bp+0xa]
006e60  26014778           add [es:bx+0x78],ax
006e64  2611577A           adc [es:bx+0x7a],dx
006e68  8BE5               mov sp,bp
006e6a  5D                 pop bp
006e6b  CB                 retf
006e6c  55                 push bp
006e6d  8BEC               mov bp,sp
006e6f  83EC18             sub sp,byte +0x18
006e72  8B460A             mov ax,[bp+0xa]
006e75  0B460C             or ax,[bp+0xc]
006e78  7503               jnz 0x6e7d
006e7a  E97202             jmp 0x70ef
006e7d  C45E06             les bx,[bp+0x6]
006e80  268B470A           mov ax,[es:bx+0xa]
006e84  260B470C           or ax,[es:bx+0xc]
006e88  7409               jz 0x6e93
006e8a  C45E06             les bx,[bp+0x6]
006e8d  26FF5F0A           call far [es:bx+0xa]
006e91  EB6A               jmp short 0x6efd
006e93  8B460E             mov ax,[bp+0xe]
006e96  0B4610             or ax,[bp+0x10]
006e99  742D               jz 0x6ec8
006e9b  16                 push ss
006e9c  8D46FE             lea ax,[bp-0x2]
006e9f  50                 push ax
006ea0  16                 push ss
006ea1  8D46FC             lea ax,[bp-0x4]
006ea4  50                 push ax
006ea5  16                 push ss
006ea6  8D46F4             lea ax,[bp-0xc]
006ea9  50                 push ax
006eaa  FF7610             push word [bp+0x10]
006ead  FF760E             push word [bp+0xe]
006eb0  0E                 push cs
006eb1  E88A02             call 0x713e
006eb4  83C410             add sp,byte +0x10
006eb7  0AC0               or al,al
006eb9  740D               jz 0x6ec8
006ebb  16                 push ss
006ebc  8D46F4             lea ax,[bp-0xc]
006ebf  50                 push ax
006ec0  9A0900CF10         call 0x10cf:0x9
006ec5  83C404             add sp,byte +0x4
006ec8  8B4612             mov ax,[bp+0x12]
006ecb  0B4614             or ax,[bp+0x14]
006ece  742D               jz 0x6efd
006ed0  16                 push ss
006ed1  8D46FE             lea ax,[bp-0x2]
006ed4  50                 push ax
006ed5  16                 push ss
006ed6  8D46FC             lea ax,[bp-0x4]
006ed9  50                 push ax
006eda  16                 push ss
006edb  8D46F4             lea ax,[bp-0xc]
006ede  50                 push ax
006edf  FF7614             push word [bp+0x14]
006ee2  FF7612             push word [bp+0x12]
006ee5  0E                 push cs
006ee6  E85502             call 0x713e
006ee9  83C410             add sp,byte +0x10
006eec  0AC0               or al,al
006eee  740D               jz 0x6efd
006ef0  16                 push ss
006ef1  8D46F4             lea ax,[bp-0xc]
006ef4  50                 push ax
006ef5  9A0900CF10         call 0x10cf:0x9
006efa  83C404             add sp,byte +0x4
006efd  C45E06             les bx,[bp+0x6]
006f00  26C45F06           les bx,[es:bx+0x6]
006f04  8C46EA             mov [bp-0x16],es
006f07  895EE8             mov [bp-0x18],bx
006f0a  E99700             jmp 0x6fa4
006f0d  C45EE8             les bx,[bp-0x18]
006f10  26837F3200         cmp word [es:bx+0x32],byte +0x0
006f15  7503               jnz 0x6f1a
006f17  E97C00             jmp 0x6f96
006f1a  8B56EA             mov dx,[bp-0x16]
006f1d  8B46E8             mov ax,[bp-0x18]
006f20  053800             add ax,0x38
006f23  52                 push dx
006f24  50                 push ax
006f25  8B560C             mov dx,[bp+0xc]
006f28  8B460A             mov ax,[bp+0xa]
006f2b  053800             add ax,0x38
006f2e  52                 push dx
006f2f  50                 push ax
006f30  9A930E2606         call 0x626:0xe93
006f35  83C408             add sp,byte +0x8
006f38  0AC0               or al,al
006f3a  745A               jz 0x6f96
006f3c  16                 push ss
006f3d  8D46FE             lea ax,[bp-0x2]
006f40  50                 push ax
006f41  16                 push ss
006f42  8D46FC             lea ax,[bp-0x4]
006f45  50                 push ax
006f46  16                 push ss
006f47  8D46EC             lea ax,[bp-0x14]
006f4a  50                 push ax
006f4b  8B56EA             mov dx,[bp-0x16]
006f4e  8B46E8             mov ax,[bp-0x18]
006f51  053800             add ax,0x38
006f54  52                 push dx
006f55  50                 push ax
006f56  0E                 push cs
006f57  E8E401             call 0x713e
006f5a  83C410             add sp,byte +0x10
006f5d  0AC0               or al,al
006f5f  7435               jz 0x6f96
006f61  C45EE8             les bx,[bp-0x18]
006f64  26FF774A           push word [es:bx+0x4a]
006f68  26FF7748           push word [es:bx+0x48]
006f6c  C45EE8             les bx,[bp-0x18]
006f6f  268B4742           mov ax,[es:bx+0x42]
006f73  0346FC             add ax,[bp-0x4]
006f76  50                 push ax
006f77  C45EE8             les bx,[bp-0x18]
006f7a  268B4740           mov ax,[es:bx+0x40]
006f7e  0346FE             add ax,[bp-0x2]
006f81  50                 push ax
006f82  FF76EE             push word [bp-0x12]
006f85  FF76EC             push word [bp-0x14]
006f88  FF76F2             push word [bp-0xe]
006f8b  FF76F0             push word [bp-0x10]
006f8e  33C0               xor ax,ax
006f90  50                 push ax
006f91  9A0400251A         call 0x1a25:0x4
006f96  C45EE8             les bx,[bp-0x18]
006f99  26C49FA000         les bx,[es:bx+0xa0]
006f9e  8C46EA             mov [bp-0x16],es
006fa1  895EE8             mov [bp-0x18],bx
006fa4  8B56EA             mov dx,[bp-0x16]
006fa7  8B46E8             mov ax,[bp-0x18]
006faa  3B560C             cmp dx,[bp+0xc]
006fad  7403               jz 0x6fb2
006faf  E95BFF             jmp 0x6f0d
006fb2  3B460A             cmp ax,[bp+0xa]
006fb5  7403               jz 0x6fba
006fb7  E953FF             jmp 0x6f0d
006fba  807E1600           cmp byte [bp+0x16],0x0
006fbe  745A               jz 0x701a
006fc0  16                 push ss
006fc1  8D46FE             lea ax,[bp-0x2]
006fc4  50                 push ax
006fc5  16                 push ss
006fc6  8D46FC             lea ax,[bp-0x4]
006fc9  50                 push ax
006fca  16                 push ss
006fcb  8D46EC             lea ax,[bp-0x14]
006fce  50                 push ax
006fcf  8B56EA             mov dx,[bp-0x16]
006fd2  8B46E8             mov ax,[bp-0x18]
006fd5  050800             add ax,0x8
006fd8  52                 push dx
006fd9  50                 push ax
006fda  0E                 push cs
006fdb  E86001             call 0x713e
006fde  83C410             add sp,byte +0x10
006fe1  0AC0               or al,al
006fe3  7435               jz 0x701a
006fe5  C45EE8             les bx,[bp-0x18]
006fe8  26FF771A           push word [es:bx+0x1a]
006fec  26FF7718           push word [es:bx+0x18]
006ff0  C45EE8             les bx,[bp-0x18]
006ff3  268B4712           mov ax,[es:bx+0x12]
006ff7  0346FC             add ax,[bp-0x4]
006ffa  50                 push ax
006ffb  C45EE8             les bx,[bp-0x18]
006ffe  268B4710           mov ax,[es:bx+0x10]
007002  0346FE             add ax,[bp-0x2]
007005  50                 push ax
007006  FF76EE             push word [bp-0x12]
007009  FF76EC             push word [bp-0x14]
00700c  FF76F2             push word [bp-0xe]
00700f  FF76F0             push word [bp-0x10]
007012  33C0               xor ax,ax
007014  50                 push ax
007015  9A0400251A         call 0x1a25:0x4
00701a  C45EE8             les bx,[bp-0x18]
00701d  26C49FA000         les bx,[es:bx+0xa0]
007022  8C46EA             mov [bp-0x16],es
007025  895EE8             mov [bp-0x18],bx
007028  E9B900             jmp 0x70e4
00702b  C45EE8             les bx,[bp-0x18]
00702e  26837F0200         cmp word [es:bx+0x2],byte +0x0
007033  7503               jnz 0x7038
007035  E99E00             jmp 0x70d6
007038  8B56EA             mov dx,[bp-0x16]
00703b  8B46E8             mov ax,[bp-0x18]
00703e  050800             add ax,0x8
007041  52                 push dx
007042  50                 push ax
007043  8B560C             mov dx,[bp+0xc]
007046  8B460A             mov ax,[bp+0xa]
007049  053800             add ax,0x38
00704c  52                 push dx
00704d  50                 push ax
00704e  9A930E2606         call 0x626:0xe93
007053  83C408             add sp,byte +0x8
007056  50                 push ax
007057  8B56EA             mov dx,[bp-0x16]
00705a  8B46E8             mov ax,[bp-0x18]
00705d  050800             add ax,0x8
007060  52                 push dx
007061  50                 push ax
007062  8B560C             mov dx,[bp+0xc]
007065  8B460A             mov ax,[bp+0xa]
007068  050800             add ax,0x8
00706b  52                 push dx
00706c  50                 push ax
00706d  9A930E2606         call 0x626:0xe93
007072  83C408             add sp,byte +0x8
007075  5A                 pop dx
007076  0AD0               or dl,al
007078  0AD2               or dl,dl
00707a  745A               jz 0x70d6
00707c  16                 push ss
00707d  8D46FE             lea ax,[bp-0x2]
007080  50                 push ax
007081  16                 push ss
007082  8D46FC             lea ax,[bp-0x4]
007085  50                 push ax
007086  16                 push ss
007087  8D46EC             lea ax,[bp-0x14]
00708a  50                 push ax
00708b  8B56EA             mov dx,[bp-0x16]
00708e  8B46E8             mov ax,[bp-0x18]
007091  050800             add ax,0x8
007094  52                 push dx
007095  50                 push ax
007096  0E                 push cs
007097  E8A400             call 0x713e
00709a  83C410             add sp,byte +0x10
00709d  0AC0               or al,al
00709f  7435               jz 0x70d6
0070a1  C45EE8             les bx,[bp-0x18]
0070a4  26FF771A           push word [es:bx+0x1a]
0070a8  26FF7718           push word [es:bx+0x18]
0070ac  C45EE8             les bx,[bp-0x18]
0070af  268B4712           mov ax,[es:bx+0x12]
0070b3  0346FC             add ax,[bp-0x4]
0070b6  50                 push ax
0070b7  C45EE8             les bx,[bp-0x18]
0070ba  268B4710           mov ax,[es:bx+0x10]
0070be  0346FE             add ax,[bp-0x2]
0070c1  50                 push ax
0070c2  FF76EE             push word [bp-0x12]
0070c5  FF76EC             push word [bp-0x14]
0070c8  FF76F2             push word [bp-0xe]
0070cb  FF76F0             push word [bp-0x10]
0070ce  33C0               xor ax,ax
0070d0  50                 push ax
0070d1  9A0400251A         call 0x1a25:0x4
0070d6  C45EE8             les bx,[bp-0x18]
0070d9  26C49FA000         les bx,[es:bx+0xa0]
0070de  8C46EA             mov [bp-0x16],es
0070e1  895EE8             mov [bp-0x18],bx
0070e4  8B46E8             mov ax,[bp-0x18]
0070e7  0B46EA             or ax,[bp-0x16]
0070ea  7403               jz 0x70ef
0070ec  E93CFF             jmp 0x702b
0070ef  8BE5               mov sp,bp
0070f1  5D                 pop bp
0070f2  CB                 retf
0070f3  55                 push bp
0070f4  8BEC               mov bp,sp
0070f6  C45E06             les bx,[bp+0x6]
0070f9  268B4702           mov ax,[es:bx+0x2]
0070fd  C45E0A             les bx,[bp+0xa]
007100  263B4706           cmp ax,[es:bx+0x6]
007104  7F32               jg 0x7138
007106  C45E0A             les bx,[bp+0xa]
007109  268B4702           mov ax,[es:bx+0x2]
00710d  C45E06             les bx,[bp+0x6]
007110  263B4706           cmp ax,[es:bx+0x6]
007114  7F22               jg 0x7138
007116  C45E0A             les bx,[bp+0xa]
007119  268B4704           mov ax,[es:bx+0x4]
00711d  C45E06             les bx,[bp+0x6]
007120  263B07             cmp ax,[es:bx]
007123  7C13               jl 0x7138
007125  C45E06             les bx,[bp+0x6]
007128  268B4704           mov ax,[es:bx+0x4]
00712c  C45E0A             les bx,[bp+0xa]
00712f  263B07             cmp ax,[es:bx]
007132  7C04               jl 0x7138
007134  B001               mov al,0x1
007136  EB04               jmp short 0x713c
007138  B000               mov al,0x0
00713a  EB00               jmp short 0x713c
00713c  5D                 pop bp
00713d  CB                 retf
00713e  55                 push bp
00713f  8BEC               mov bp,sp
007141  C45E0A             les bx,[bp+0xa]
007144  06                 push es
007145  53                 push bx
007146  C45E06             les bx,[bp+0x6]
007149  06                 push es
00714a  53                 push bx
00714b  B90800             mov cx,0x8
00714e  9A40260000         call 0x0:0x2640
007153  33C0               xor ax,ax
007155  C45E12             les bx,[bp+0x12]
007158  268907             mov [es:bx],ax
00715b  C45E0E             les bx,[bp+0xe]
00715e  268907             mov [es:bx],ax
007161  C45E0A             les bx,[bp+0xa]
007164  26833F00           cmp word [es:bx],byte +0x0
007168  7D1A               jnl 0x7184
00716a  C45E0A             les bx,[bp+0xa]
00716d  268B07             mov ax,[es:bx]
007170  33D2               xor dx,dx
007172  2BD0               sub dx,ax
007174  C45E12             les bx,[bp+0x12]
007177  268917             mov [es:bx],dx
00717a  C45E0A             les bx,[bp+0xa]
00717d  26C7070000         mov word [es:bx],0x0
007182  EB12               jmp short 0x7196
007184  C45E0A             les bx,[bp+0xa]
007187  26813FC700         cmp word [es:bx],0xc7
00718c  7E08               jng 0x7196
00718e  C45E0A             les bx,[bp+0xa]
007191  26C707C700         mov word [es:bx],0xc7
007196  C45E0A             les bx,[bp+0xa]
007199  26837F0400         cmp word [es:bx+0x4],byte +0x0
00719e  7D0B               jnl 0x71ab
0071a0  C45E0A             les bx,[bp+0xa]
0071a3  26C747040000       mov word [es:bx+0x4],0x0
0071a9  EB14               jmp short 0x71bf
0071ab  C45E0A             les bx,[bp+0xa]
0071ae  26817F04C700       cmp word [es:bx+0x4],0xc7
0071b4  7E09               jng 0x71bf
0071b6  C45E0A             les bx,[bp+0xa]
0071b9  26C74704C700       mov word [es:bx+0x4],0xc7
0071bf  C45E0A             les bx,[bp+0xa]
0071c2  26837F0200         cmp word [es:bx+0x2],byte +0x0
0071c7  7D1C               jnl 0x71e5
0071c9  C45E0A             les bx,[bp+0xa]
0071cc  268B4702           mov ax,[es:bx+0x2]
0071d0  33D2               xor dx,dx
0071d2  2BD0               sub dx,ax
0071d4  C45E0E             les bx,[bp+0xe]
0071d7  268917             mov [es:bx],dx
0071da  C45E0A             les bx,[bp+0xa]
0071dd  26C747020000       mov word [es:bx+0x2],0x0
0071e3  EB14               jmp short 0x71f9
0071e5  C45E0A             les bx,[bp+0xa]
0071e8  26817F023F01       cmp word [es:bx+0x2],0x13f
0071ee  7E09               jng 0x71f9
0071f0  C45E0A             les bx,[bp+0xa]
0071f3  26C747023F01       mov word [es:bx+0x2],0x13f
0071f9  C45E0A             les bx,[bp+0xa]
0071fc  26837F0600         cmp word [es:bx+0x6],byte +0x0
007201  7D0B               jnl 0x720e
007203  C45E0A             les bx,[bp+0xa]
007206  26C747060000       mov word [es:bx+0x6],0x0
00720c  EB14               jmp short 0x7222
00720e  C45E0A             les bx,[bp+0xa]
007211  26817F063F01       cmp word [es:bx+0x6],0x13f
007217  7E09               jng 0x7222
007219  C45E0A             les bx,[bp+0xa]
00721c  26C747063F01       mov word [es:bx+0x6],0x13f
007222  C45E0A             les bx,[bp+0xa]
007225  26833F00           cmp word [es:bx],byte +0x0
007229  750A               jnz 0x7235
00722b  C45E0A             les bx,[bp+0xa]
00722e  26837F0400         cmp word [es:bx+0x4],byte +0x0
007233  7414               jz 0x7249
007235  C45E0A             les bx,[bp+0xa]
007238  26837F0600         cmp word [es:bx+0x6],byte +0x0
00723d  7510               jnz 0x724f
00723f  C45E0A             les bx,[bp+0xa]
007242  26837F0200         cmp word [es:bx+0x2],byte +0x0
007247  7506               jnz 0x724f
007249  B000               mov al,0x0
00724b  EB06               jmp short 0x7253
00724d  EB04               jmp short 0x7253
00724f  B001               mov al,0x1
007251  EB00               jmp short 0x7253
007253  5D                 pop bp
007254  CB                 retf
007255  55                 push bp
007256  8BEC               mov bp,sp
007258  C45E0E             les bx,[bp+0xe]
00725b  06                 push es
00725c  53                 push bx
00725d  C45E12             les bx,[bp+0x12]
007260  06                 push es
007261  53                 push bx
007262  06                 push es
007263  53                 push bx
007264  C45E06             les bx,[bp+0x6]
007267  06                 push es
007268  53                 push bx
007269  B90800             mov cx,0x8
00726c  9A40260000         call 0x0:0x2640
007271  5B                 pop bx
007272  07                 pop es
007273  06                 push es
007274  53                 push bx
007275  B90800             mov cx,0x8
007278  9A40260000         call 0x0:0x2640
00727d  C45E06             les bx,[bp+0x6]
007280  268B07             mov ax,[es:bx]
007283  C45E0A             les bx,[bp+0xa]
007286  263B07             cmp ax,[es:bx]
007289  7C58               jl 0x72e3
00728b  C45E06             les bx,[bp+0x6]
00728e  268B4704           mov ax,[es:bx+0x4]
007292  C45E0A             les bx,[bp+0xa]
007295  263B4704           cmp ax,[es:bx+0x4]
007299  7F48               jg 0x72e3
00729b  C45E06             les bx,[bp+0x6]
00729e  268B4702           mov ax,[es:bx+0x2]
0072a2  C45E0A             les bx,[bp+0xa]
0072a5  263B4702           cmp ax,[es:bx+0x2]
0072a9  7C38               jl 0x72e3
0072ab  C45E06             les bx,[bp+0x6]
0072ae  268B4706           mov ax,[es:bx+0x6]
0072b2  C45E0A             les bx,[bp+0xa]
0072b5  263B4706           cmp ax,[es:bx+0x6]
0072b9  7F28               jg 0x72e3
0072bb  C45E0E             les bx,[bp+0xe]
0072be  06                 push es
0072bf  53                 push bx
0072c0  C45E12             les bx,[bp+0x12]
0072c3  06                 push es
0072c4  53                 push bx
0072c5  06                 push es
0072c6  53                 push bx
0072c7  BB9400             mov bx,0x94
0072ca  1E                 push ds
0072cb  53                 push bx
0072cc  B90800             mov cx,0x8
0072cf  9A40260000         call 0x0:0x2640
0072d4  5B                 pop bx
0072d5  07                 pop es
0072d6  06                 push es
0072d7  53                 push bx
0072d8  B90800             mov cx,0x8
0072db  9A40260000         call 0x0:0x2640
0072e0  E9A801             jmp 0x748b
0072e3  C45E0A             les bx,[bp+0xa]
0072e6  268B07             mov ax,[es:bx]
0072e9  C45E06             les bx,[bp+0x6]
0072ec  263B07             cmp ax,[es:bx]
0072ef  7E45               jng 0x7336
0072f1  C45E0A             les bx,[bp+0xa]
0072f4  268B4704           mov ax,[es:bx+0x4]
0072f8  C45E06             les bx,[bp+0x6]
0072fb  263B4704           cmp ax,[es:bx+0x4]
0072ff  7D35               jnl 0x7336
007301  C45E0A             les bx,[bp+0xa]
007304  268B4702           mov ax,[es:bx+0x2]
007308  C45E06             les bx,[bp+0x6]
00730b  263B4702           cmp ax,[es:bx+0x2]
00730f  7E25               jng 0x7336
007311  C45E0A             les bx,[bp+0xa]
007314  268B4706           mov ax,[es:bx+0x6]
007318  C45E06             les bx,[bp+0x6]
00731b  263B4706           cmp ax,[es:bx+0x6]
00731f  7D15               jnl 0x7336
007321  C45E12             les bx,[bp+0x12]
007324  06                 push es
007325  53                 push bx
007326  BB9400             mov bx,0x94
007329  1E                 push ds
00732a  53                 push bx
00732b  B90800             mov cx,0x8
00732e  9A40260000         call 0x0:0x2640
007333  E95501             jmp 0x748b
007336  C45E06             les bx,[bp+0x6]
007339  268B07             mov ax,[es:bx]
00733c  C45E0A             les bx,[bp+0xa]
00733f  263B07             cmp ax,[es:bx]
007342  7567               jnz 0x73ab
007344  C45E12             les bx,[bp+0x12]
007347  06                 push es
007348  53                 push bx
007349  BB9400             mov bx,0x94
00734c  1E                 push ds
00734d  53                 push bx
00734e  B90800             mov cx,0x8
007351  9A40260000         call 0x0:0x2640
007356  C45E06             les bx,[bp+0x6]
007359  268B4702           mov ax,[es:bx+0x2]
00735d  C45E0A             les bx,[bp+0xa]
007360  263B4702           cmp ax,[es:bx+0x2]
007364  7E10               jng 0x7376
007366  C45E0A             les bx,[bp+0xa]
007369  268B4706           mov ax,[es:bx+0x6]
00736d  C45E0E             les bx,[bp+0xe]
007370  26894702           mov [es:bx+0x2],ax
007374  EB32               jmp short 0x73a8
007376  C45E06             les bx,[bp+0x6]
007379  268B4702           mov ax,[es:bx+0x2]
00737d  C45E0A             les bx,[bp+0xa]
007380  263B4702           cmp ax,[es:bx+0x2]
007384  7D10               jnl 0x7396
007386  C45E0A             les bx,[bp+0xa]
007389  268B4702           mov ax,[es:bx+0x2]
00738d  C45E0E             les bx,[bp+0xe]
007390  26894706           mov [es:bx+0x6],ax
007394  EB12               jmp short 0x73a8
007396  C45E0E             les bx,[bp+0xe]
007399  06                 push es
00739a  53                 push bx
00739b  BB9400             mov bx,0x94
00739e  1E                 push ds
00739f  53                 push bx
0073a0  B90800             mov cx,0x8
0073a3  9A40260000         call 0x0:0x2640
0073a8  E9E000             jmp 0x748b
0073ab  C45E06             les bx,[bp+0x6]
0073ae  268B4702           mov ax,[es:bx+0x2]
0073b2  C45E0A             les bx,[bp+0xa]
0073b5  263B4702           cmp ax,[es:bx+0x2]
0073b9  754D               jnz 0x7408
0073bb  C45E12             les bx,[bp+0x12]
0073be  06                 push es
0073bf  53                 push bx
0073c0  BB9400             mov bx,0x94
0073c3  1E                 push ds
0073c4  53                 push bx
0073c5  B90800             mov cx,0x8
0073c8  9A40260000         call 0x0:0x2640
0073cd  C45E06             les bx,[bp+0x6]
0073d0  268B07             mov ax,[es:bx]
0073d3  C45E0A             les bx,[bp+0xa]
0073d6  263B07             cmp ax,[es:bx]
0073d9  7E0F               jng 0x73ea
0073db  C45E0A             les bx,[bp+0xa]
0073de  268B4704           mov ax,[es:bx+0x4]
0073e2  C45E0E             les bx,[bp+0xe]
0073e5  268907             mov [es:bx],ax
0073e8  EB1B               jmp short 0x7405
0073ea  C45E06             les bx,[bp+0x6]
0073ed  268B07             mov ax,[es:bx]
0073f0  C45E0A             les bx,[bp+0xa]
0073f3  263B07             cmp ax,[es:bx]
0073f6  7D0D               jnl 0x7405
0073f8  C45E0A             les bx,[bp+0xa]
0073fb  268B07             mov ax,[es:bx]
0073fe  C45E0E             les bx,[bp+0xe]
007401  26894704           mov [es:bx+0x4],ax
007405  E98300             jmp 0x748b
007408  C45E06             les bx,[bp+0x6]
00740b  268B07             mov ax,[es:bx]
00740e  C45E0A             les bx,[bp+0xa]
007411  263B07             cmp ax,[es:bx]
007414  7E16               jng 0x742c
007416  C45E0A             les bx,[bp+0xa]
007419  268B4704           mov ax,[es:bx+0x4]
00741d  C45E12             les bx,[bp+0x12]
007420  26894704           mov [es:bx+0x4],ax
007424  C45E0E             les bx,[bp+0xe]
007427  268907             mov [es:bx],ax
00742a  EB21               jmp short 0x744d
00742c  C45E06             les bx,[bp+0x6]
00742f  268B07             mov ax,[es:bx]
007432  C45E0A             les bx,[bp+0xa]
007435  263B07             cmp ax,[es:bx]
007438  7D13               jnl 0x744d
00743a  C45E0A             les bx,[bp+0xa]
00743d  268B07             mov ax,[es:bx]
007440  C45E12             les bx,[bp+0x12]
007443  268907             mov [es:bx],ax
007446  C45E0E             les bx,[bp+0xe]
007449  26894704           mov [es:bx+0x4],ax
00744d  C45E06             les bx,[bp+0x6]
007450  268B4702           mov ax,[es:bx+0x2]
007454  C45E0A             les bx,[bp+0xa]
007457  263B4702           cmp ax,[es:bx+0x2]
00745b  7E10               jng 0x746d
00745d  C45E0A             les bx,[bp+0xa]
007460  268B4706           mov ax,[es:bx+0x6]
007464  C45E12             les bx,[bp+0x12]
007467  26894702           mov [es:bx+0x2],ax
00746b  EB1E               jmp short 0x748b
00746d  C45E06             les bx,[bp+0x6]
007470  268B4702           mov ax,[es:bx+0x2]
007474  C45E0A             les bx,[bp+0xa]
007477  263B4702           cmp ax,[es:bx+0x2]
00747b  7D0E               jnl 0x748b
00747d  C45E0A             les bx,[bp+0xa]
