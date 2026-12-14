00a200  B000               mov al,0x0
00a202  EB00               jmp short 0xa204
00a204  8BE5               mov sp,bp
00a206  5D                 pop bp
00a207  CB                 retf
00a208  55                 push bp
00a209  8BEC               mov bp,sp
00a20b  83EC04             sub sp,byte +0x4
00a20e  FF7608             push word [bp+0x8]
00a211  FF7606             push word [bp+0x6]
00a214  9A7D05200A         call 0xa20:0x57d
00a219  83C404             add sp,byte +0x4
00a21c  8946FC             mov [bp-0x4],ax
00a21f  3DFFFF             cmp ax,0xffff
00a222  7506               jnz 0xa22a
00a224  B8FFFF             mov ax,0xffff
00a227  E99200             jmp 0xa2bc
00a22a  837EFC09           cmp word [bp-0x4],byte +0x9
00a22e  7D3B               jnl 0xa26b
00a230  C746FE0900         mov word [bp-0x2],0x9
00a235  EB2C               jmp short 0xa263
00a237  8B46FE             mov ax,[bp-0x2]
00a23a  BA1E00             mov dx,0x1e
00a23d  F7E2               mul dx
00a23f  8BD8               mov bx,ax
00a241  81C3C45C           add bx,0x5cc4
00a245  1E                 push ds
00a246  53                 push bx
00a247  8B46FE             mov ax,[bp-0x2]
00a24a  48                 dec ax
00a24b  BA1E00             mov dx,0x1e
00a24e  F7E2               mul dx
00a250  8BD8               mov bx,ax
00a252  81C3C45C           add bx,0x5cc4
00a256  1E                 push ds
00a257  53                 push bx
00a258  B91E00             mov cx,0x1e
00a25b  9A40260000         call 0x0:0x2640
00a260  FF4EFE             dec word [bp-0x2]
00a263  8B46FE             mov ax,[bp-0x2]
00a266  3B46FC             cmp ax,[bp-0x4]
00a269  7FCC               jg 0xa237
00a26b  8B5608             mov dx,[bp+0x8]
00a26e  8B4606             mov ax,[bp+0x6]
00a271  52                 push dx
00a272  50                 push ax
00a273  8B46FC             mov ax,[bp-0x4]
00a276  BA1E00             mov dx,0x1e
00a279  F7E2               mul dx
00a27b  8BD8               mov bx,ax
00a27d  81C3C45C           add bx,0x5cc4
00a281  8CD8               mov ax,ds
00a283  8EC0               mov es,ax
00a285  58                 pop ax
00a286  5A                 pop dx
00a287  2689571C           mov [es:bx+0x1c],dx
00a28b  2689471A           mov [es:bx+0x1a],ax
00a28f  FF760C             push word [bp+0xc]
00a292  FF760A             push word [bp+0xa]
00a295  1E                 push ds
00a296  8B46FC             mov ax,[bp-0x4]
00a299  BA1E00             mov dx,0x1e
00a29c  F7E2               mul dx
00a29e  05C45C             add ax,0x5cc4
00a2a1  50                 push ax
00a2a2  9A0900FE24         call 0x24fe:0x9
00a2a7  83C408             add sp,byte +0x8
00a2aa  A1BE5C             mov ax,[0x5cbe]
00a2ad  3B06C05C           cmp ax,[0x5cc0]
00a2b1  7D04               jnl 0xa2b7
00a2b3  FF06BE5C           inc word [0x5cbe]
00a2b7  8B46FC             mov ax,[bp-0x4]
00a2ba  EB00               jmp short 0xa2bc
00a2bc  8BE5               mov sp,bp
00a2be  5D                 pop bp
00a2bf  CB                 retf
00a2c0  1E                 push ds
00a2c1  B8BE5C             mov ax,0x5cbe
00a2c4  50                 push ax
00a2c5  FF36F05D           push word [0x5df0]
00a2c9  9A7704C90B         call 0xbc9:0x477
00a2ce  83C406             add sp,byte +0x6
00a2d1  9A5F02C90B         call 0xbc9:0x25f
00a2d6  CB                 retf
00a2d7  55                 push bp
00a2d8  8BEC               mov bp,sp
00a2da  8B4606             mov ax,[bp+0x6]
00a2dd  A3F05D             mov [0x5df0],ax
00a2e0  1E                 push ds
00a2e1  B8BE5C             mov ax,0x5cbe
00a2e4  50                 push ax
00a2e5  FF7606             push word [bp+0x6]
00a2e8  9AE201C90B         call 0xbc9:0x1e2
00a2ed  8BE5               mov sp,bp
00a2ef  5D                 pop bp
00a2f0  CB                 retf
00a2f1  55                 push bp
00a2f2  8BEC               mov bp,sp
00a2f4  81EC0002           sub sp,0x200
00a2f8  16                 push ss
00a2f9  8D8600FE           lea ax,[bp-0x200]
00a2fd  50                 push ax
00a2fe  1E                 push ds
00a2ff  B80108             mov ax,0x801
00a302  50                 push ax
00a303  B90400             mov cx,0x4
00a306  9A40260000         call 0x0:0x2640
00a30b  C78654FE0100       mov word [bp-0x1ac],0x1
00a311  C68657FE00         mov byte [bp-0x1a9],0x0
00a316  C78658FE0100       mov word [bp-0x1a8],0x1
00a31c  C6865DFE00         mov byte [bp-0x1a3],0x0
00a321  16                 push ss
00a322  8D46F4             lea ax,[bp-0xc]
00a325  50                 push ax
00a326  1E                 push ds
00a327  B80508             mov ax,0x805
00a32a  50                 push ax
00a32b  B90300             mov cx,0x3
00a32e  9A40260000         call 0x0:0x2640
00a333  16                 push ss
00a334  8D46F8             lea ax,[bp-0x8]
00a337  50                 push ax
00a338  1E                 push ds
00a339  B80808             mov ax,0x808
00a33c  50                 push ax
00a33d  B90800             mov cx,0x8
00a340  9A40260000         call 0x0:0x2640
00a345  FF7606             push word [bp+0x6]
00a348  0E                 push cs
00a349  E88BFF             call 0xa2d7
00a34c  44                 inc sp
00a34d  44                 inc sp
00a34e  9A5400FF1C         call 0x1cff:0x54
00a353  8946F2             mov [bp-0xe],ax
00a356  1E                 push ds
00a357  B81008             mov ax,0x810
00a35a  50                 push ax
00a35b  16                 push ss
00a35c  8D8604FE           lea ax,[bp-0x1fc]
00a360  50                 push ax
00a361  9A0900FE24         call 0x24fe:0x9
00a366  83C408             add sp,byte +0x8
00a369  1E                 push ds
00a36a  B82308             mov ax,0x823
00a36d  50                 push ax
00a36e  16                 push ss
00a36f  8D8604FE           lea ax,[bp-0x1fc]
00a373  50                 push ax
00a374  9A0A00F524         call 0x24f5:0xa
00a379  83C408             add sp,byte +0x8
00a37c  8B5E06             mov bx,[bp+0x6]
00a37f  D1E3               shl bx,1
00a381  D1E3               shl bx,1
00a383  FFB7D204           push word [bx+0x4d2]
00a387  FFB7D004           push word [bx+0x4d0]
00a38b  16                 push ss
00a38c  8D8604FE           lea ax,[bp-0x1fc]
00a390  50                 push ax
00a391  9A0A00F524         call 0x24f5:0xa
00a396  83C408             add sp,byte +0x8
00a399  16                 push ss
00a39a  8D8604FE           lea ax,[bp-0x1fc]
00a39e  50                 push ax
00a39f  9AE30A7E0A         call 0xa7e:0xae3
00a3a4  83C404             add sp,byte +0x4
00a3a7  9A1205200A         call 0xa20:0x512
00a3ac  89865AFE           mov [bp-0x1a6],ax
00a3b0  0BC0               or ax,ax
00a3b2  7534               jnz 0xa3e8
00a3b4  C6865DFE01         mov byte [bp-0x1a3],0x1
00a3b9  1E                 push ds
00a3ba  B86C07             mov ax,0x76c
00a3bd  50                 push ax
00a3be  9AEF360000         call 0x0:0x36ef
00a3c3  BB0200             mov bx,0x2
00a3c6  99                 cwd
00a3c7  F7FB               idiv bx
00a3c9  50                 push ax
00a3ca  9A50077E0A         call 0xa7e:0x750
00a3cf  D1E0               shl ax,1
00a3d1  5A                 pop dx
00a3d2  2BD0               sub dx,ax
00a3d4  83C2FB             add dx,byte -0x5
00a3d7  52                 push dx
00a3d8  33C0               xor ax,ax
00a3da  50                 push ax
00a3db  9ADB077E0A         call 0xa7e:0x7db
00a3e0  83C408             add sp,byte +0x8
00a3e3  9A06097E0A         call 0xa7e:0x906
00a3e8  80BE5DFE00         cmp byte [bp-0x1a3],0x0
00a3ed  750D               jnz 0xa3fc
00a3ef  1E                 push ds
00a3f0  B8A207             mov ax,0x7a2
00a3f3  50                 push ax
00a3f4  9A58067E0A         call 0xa7e:0x658
00a3f9  83C404             add sp,byte +0x4
00a3fc  E91C02             jmp 0xa61b
00a3ff  80BE57FE00         cmp byte [bp-0x1a9],0x0
00a404  7418               jz 0xa41e
00a406  C68657FE00         mov byte [bp-0x1a9],0x0
00a40b  1E                 push ds
00a40c  B82508             mov ax,0x825
00a40f  50                 push ax
00a410  FF76F8             push word [bp-0x8]
00a413  33C0               xor ax,ax
00a415  50                 push ax
00a416  9ADB077E0A         call 0xa7e:0x7db
00a41b  83C408             add sp,byte +0x8
00a41e  83BE5AFE00         cmp word [bp-0x1a6],byte +0x0
00a423  7549               jnz 0xa46e
00a425  1E                 push ds
00a426  B83008             mov ax,0x830
00a429  50                 push ax
00a42a  9AEF360000         call 0x0:0x36ef
00a42f  BB0200             mov bx,0x2
00a432  99                 cwd
00a433  F7FB               idiv bx
00a435  50                 push ax
00a436  9A50077E0A         call 0xa7e:0x750
00a43b  5A                 pop dx
00a43c  2BD0               sub dx,ax
00a43e  83C2FB             add dx,byte -0x5
00a441  52                 push dx
00a442  33C0               xor ax,ax
00a444  50                 push ax
00a445  9ADB077E0A         call 0xa7e:0x7db
00a44a  83C408             add sp,byte +0x8
00a44d  1E                 push ds
00a44e  B8CA07             mov ax,0x7ca
00a451  50                 push ax
00a452  9A58067E0A         call 0xa7e:0x658
00a457  83C404             add sp,byte +0x4
00a45a  16                 push ss
00a45b  8D8600FE           lea ax,[bp-0x200]
00a45f  50                 push ax
00a460  9AA90B7E0A         call 0xa7e:0xba9
00a465  83C404             add sp,byte +0x4
00a468  8846F1             mov [bp-0xf],al
00a46b  E93001             jmp 0xa59e
00a46e  8B9E5AFE           mov bx,[bp-0x1a6]
00a472  43                 inc bx
00a473  D1E3               shl bx,1
00a475  D1E3               shl bx,1
00a477  8D868CFE           lea ax,[bp-0x174]
00a47b  03D8               add bx,ax
00a47d  368C5F02           mov [ss:bx+0x2],ds
00a481  36C7076008         mov word [ss:bx],0x860
00a486  8CDB               mov bx,ds
00a488  8EC3               mov es,bx
00a48a  BB6008             mov bx,0x860
00a48d  8C868EFE           mov [bp-0x172],es
00a491  899E8CFE           mov [bp-0x174],bx
00a495  C7865EFE0000       mov word [bp-0x1a2],0x0
00a49b  E9B600             jmp 0xa554
00a49e  16                 push ss
00a49f  8D8664FE           lea ax,[bp-0x19c]
00a4a3  50                 push ax
00a4a4  16                 push ss
00a4a5  8D8660FE           lea ax,[bp-0x1a0]
00a4a9  50                 push ax
00a4aa  FFB65EFE           push word [bp-0x1a2]
00a4ae  9AAF04200A         call 0xa20:0x4af
00a4b3  83C40A             add sp,byte +0xa
00a4b6  8B865EFE           mov ax,[bp-0x1a2]
00a4ba  BA1C00             mov dx,0x1c
00a4bd  F7E2               mul dx
00a4bf  8BD8               mov bx,ax
00a4c1  8D86BCFE           lea ax,[bp-0x144]
00a4c5  03D8               add bx,ax
00a4c7  8CD0               mov ax,ss
00a4c9  8EC0               mov es,ax
00a4cb  26C60720           mov byte [es:bx],0x20
00a4cf  16                 push ss
00a4d0  8D8664FE           lea ax,[bp-0x19c]
00a4d4  50                 push ax
00a4d5  8B865EFE           mov ax,[bp-0x1a2]
00a4d9  BA1C00             mov dx,0x1c
00a4dc  F7E2               mul dx
00a4de  8D96BCFE           lea dx,[bp-0x144]
00a4e2  03C2               add ax,dx
00a4e4  8CD2               mov dx,ss
00a4e6  40                 inc ax
00a4e7  52                 push dx
00a4e8  50                 push ax
00a4e9  9A0900FE24         call 0x24fe:0x9
00a4ee  83C408             add sp,byte +0x8
00a4f1  1E                 push ds
00a4f2  B86108             mov ax,0x861
00a4f5  50                 push ax
00a4f6  16                 push ss
00a4f7  8B865EFE           mov ax,[bp-0x1a2]
00a4fb  BA1C00             mov dx,0x1c
00a4fe  F7E2               mul dx
00a500  8D96BCFE           lea dx,[bp-0x144]
00a504  03C2               add ax,dx
00a506  50                 push ax
00a507  9A0A00F524         call 0x24f5:0xa
00a50c  83C408             add sp,byte +0x8
00a50f  8B865EFE           mov ax,[bp-0x1a2]
00a513  BA1C00             mov dx,0x1c
00a516  F7E2               mul dx
00a518  8BD8               mov bx,ax
00a51a  8D86BCFE           lea ax,[bp-0x144]
00a51e  03D8               add bx,ax
00a520  8CD0               mov ax,ss
00a522  8EC0               mov es,ax
00a524  26C6471B00         mov byte [es:bx+0x1b],0x0
00a529  8B865EFE           mov ax,[bp-0x1a2]
00a52d  BA1C00             mov dx,0x1c
00a530  F7E2               mul dx
00a532  8D96BCFE           lea dx,[bp-0x144]
00a536  03C2               add ax,dx
00a538  8CD2               mov dx,ss
00a53a  8B9E5EFE           mov bx,[bp-0x1a2]
00a53e  43                 inc bx
00a53f  D1E3               shl bx,1
00a541  D1E3               shl bx,1
00a543  8D8E8CFE           lea cx,[bp-0x174]
00a547  03D9               add bx,cx
00a549  36895702           mov [ss:bx+0x2],dx
00a54d  368907             mov [ss:bx],ax
00a550  FF865EFE           inc word [bp-0x1a2]
00a554  8B865EFE           mov ax,[bp-0x1a2]
00a558  3B865AFE           cmp ax,[bp-0x1a6]
00a55c  7D03               jnl 0xa561
00a55e  E93DFF             jmp 0xa49e
00a561  83BE54FE01         cmp word [bp-0x1ac],byte +0x1
00a566  7D06               jnl 0xa56e
00a568  C78654FE0100       mov word [bp-0x1ac],0x1
00a56e  83BE5AFE00         cmp word [bp-0x1a6],byte +0x0
00a573  7429               jz 0xa59e
00a575  FFB654FE           push word [bp-0x1ac]
00a579  16                 push ss
00a57a  8D46F8             lea ax,[bp-0x8]
00a57d  50                 push ax
00a57e  16                 push ss
00a57f  8D46F1             lea ax,[bp-0xf]
00a582  50                 push ax
00a583  B88000             mov ax,0x80
00a586  50                 push ax
00a587  16                 push ss
00a588  8D868CFE           lea ax,[bp-0x174]
00a58c  50                 push ax
00a58d  16                 push ss
00a58e  8D46F4             lea ax,[bp-0xc]
00a591  50                 push ax
00a592  9ADB0B430D         call 0xd43:0xbdb
00a597  83C414             add sp,byte +0x14
00a59a  898654FE           mov [bp-0x1ac],ax
00a59e  8A46F1             mov al,[bp-0xf]
00a5a1  B400               mov ah,0x0
00a5a3  3D2000             cmp ax,0x20
00a5a6  7444               jz 0xa5ec
00a5a8  7F0C               jg 0xa5b6
00a5aa  3D0D00             cmp ax,0xd
00a5ad  7423               jz 0xa5d2
00a5af  3D1B00             cmp ax,0x1b
00a5b2  740E               jz 0xa5c2
00a5b4  EB58               jmp short 0xa60e
00a5b6  3DFB00             cmp ax,0xfb
00a5b9  741E               jz 0xa5d9
00a5bb  3DFD00             cmp ax,0xfd
00a5be  7412               jz 0xa5d2
00a5c0  EB4C               jmp short 0xa60e
00a5c2  FF7606             push word [bp+0x6]
00a5c5  0E                 push cs
00a5c6  E80EFD             call 0xa2d7
00a5c9  44                 inc sp
00a5ca  44                 inc sp
00a5cb  C6865DFE01         mov byte [bp-0x1a3],0x1
00a5d0  EB3C               jmp short 0xa60e
00a5d2  C6865DFE01         mov byte [bp-0x1a3],0x1
00a5d7  EB35               jmp short 0xa60e
00a5d9  83BE54FE00         cmp word [bp-0x1ac],byte +0x0
00a5de  740A               jz 0xa5ea
00a5e0  8B8654FE           mov ax,[bp-0x1ac]
00a5e4  3B8658FE           cmp ax,[bp-0x1a8]
00a5e8  7402               jz 0xa5ec
00a5ea  EB22               jmp short 0xa60e
00a5ec  C68657FE01         mov byte [bp-0x1a9],0x1
00a5f1  83BE5AFE00         cmp word [bp-0x1a6],byte +0x0
00a5f6  7414               jz 0xa60c
00a5f8  FF8E54FE           dec word [bp-0x1ac]
00a5fc  8B8654FE           mov ax,[bp-0x1ac]
00a600  50                 push ax
00a601  9A1805200A         call 0xa20:0x518
00a606  44                 inc sp
00a607  44                 inc sp
00a608  FF8E5AFE           dec word [bp-0x1a6]
00a60c  EB00               jmp short 0xa60e
00a60e  8B8654FE           mov ax,[bp-0x1ac]
00a612  898658FE           mov [bp-0x1a8],ax
00a616  9ADB025216         call 0x1652:0x2db
00a61b  80BE5DFE00         cmp byte [bp-0x1a3],0x0
00a620  7503               jnz 0xa625
00a622  E9DAFD             jmp 0xa3ff
00a625  FF76F2             push word [bp-0xe]
00a628  9A0800FF1C         call 0x1cff:0x8
00a62d  1E                 push ds
00a62e  B86C58             mov ax,0x586c
00a631  50                 push ax
00a632  9A5A00D215         call 0x15d2:0x5a
00a637  83C404             add sp,byte +0x4
00a63a  A3F45D             mov [0x5df4],ax
00a63d  0E                 push cs
00a63e  E87FFC             call 0xa2c0
00a641  8BE5               mov sp,bp
00a643  5D                 pop bp
00a644  CB                 retf
00a645  55                 push bp
00a646  8BEC               mov bp,sp
00a648  83EC02             sub sp,byte +0x2
00a64b  C746FE0000         mov word [bp-0x2],0x0
00a650  EB4B               jmp short 0xa69d
00a652  1E                 push ds
00a653  8B46FE             mov ax,[bp-0x2]
00a656  BA1E00             mov dx,0x1e
00a659  F7E2               mul dx
00a65b  05C45C             add ax,0x5cc4
00a65e  50                 push ax
00a65f  FF7608             push word [bp+0x8]
00a662  FF7606             push word [bp+0x6]
00a665  9A0700FB24         call 0x24fb:0x7
00a66a  83C408             add sp,byte +0x8
00a66d  0BC0               or ax,ax
00a66f  7529               jnz 0xa69a
00a671  8B46FE             mov ax,[bp-0x2]
00a674  BA1E00             mov dx,0x1e
00a677  F7E2               mul dx
00a679  8BD8               mov bx,ax
00a67b  81C3C45C           add bx,0x5cc4
00a67f  8CD8               mov ax,ds
00a681  8EC0               mov es,ax
00a683  268B571C           mov dx,[es:bx+0x1c]
00a687  268B471A           mov ax,[es:bx+0x1a]
00a68b  3B560C             cmp dx,[bp+0xc]
00a68e  750A               jnz 0xa69a
00a690  3B460A             cmp ax,[bp+0xa]
00a693  7505               jnz 0xa69a
00a695  8B46FE             mov ax,[bp-0x2]
00a698  EB11               jmp short 0xa6ab
00a69a  FF46FE             inc word [bp-0x2]
00a69d  8B46FE             mov ax,[bp-0x2]
00a6a0  3B06BE5C           cmp ax,[0x5cbe]
00a6a4  7CAC               jl 0xa652
00a6a6  B8FFFF             mov ax,0xffff
00a6a9  EB00               jmp short 0xa6ab
00a6ab  8BE5               mov sp,bp
00a6ad  5D                 pop bp
00a6ae  CB                 retf
00a6af  55                 push bp
00a6b0  8BEC               mov bp,sp
00a6b2  8B4606             mov ax,[bp+0x6]
00a6b5  3B06BE5C           cmp ax,[0x5cbe]
00a6b9  7D40               jnl 0xa6fb
00a6bb  8B4606             mov ax,[bp+0x6]
00a6be  BA1E00             mov dx,0x1e
00a6c1  F7E2               mul dx
00a6c3  8BD8               mov bx,ax
00a6c5  81C3C45C           add bx,0x5cc4
00a6c9  8CD8               mov ax,ds
00a6cb  8EC0               mov es,ax
00a6cd  268B571C           mov dx,[es:bx+0x1c]
00a6d1  268B471A           mov ax,[es:bx+0x1a]
00a6d5  C45E08             les bx,[bp+0x8]
00a6d8  26895702           mov [es:bx+0x2],dx
00a6dc  268907             mov [es:bx],ax
00a6df  1E                 push ds
00a6e0  8B4606             mov ax,[bp+0x6]
00a6e3  BA1E00             mov dx,0x1e
00a6e6  F7E2               mul dx
00a6e8  05C45C             add ax,0x5cc4
00a6eb  50                 push ax
00a6ec  FF760E             push word [bp+0xe]
00a6ef  FF760C             push word [bp+0xc]
00a6f2  9A0900FE24         call 0x24fe:0x9
00a6f7  8BE5               mov sp,bp
00a6f9  EB15               jmp short 0xa710
00a6fb  C45E08             les bx,[bp+0x8]
00a6fe  26C747020000       mov word [es:bx+0x2],0x0
00a704  26C7070000         mov word [es:bx],0x0
00a709  C45E0C             les bx,[bp+0xc]
00a70c  26C60700           mov byte [es:bx],0x0
00a710  5D                 pop bp
00a711  CB                 retf
00a712  A1BE5C             mov ax,[0x5cbe]
00a715  EB00               jmp short 0xa717
00a717  CB                 retf
00a718  55                 push bp
00a719  8BEC               mov bp,sp
00a71b  83EC02             sub sp,byte +0x2
00a71e  837E0600           cmp word [bp+0x6],byte +0x0
00a722  7C09               jl 0xa72d
00a724  A1BE5C             mov ax,[0x5cbe]
00a727  48                 dec ax
00a728  3B4606             cmp ax,[bp+0x6]
00a72b  7D02               jnl 0xa72f
00a72d  EB4A               jmp short 0xa779
00a72f  A1BE5C             mov ax,[0x5cbe]
00a732  48                 dec ax
00a733  3B4606             cmp ax,[bp+0x6]
00a736  7E3D               jng 0xa775
00a738  8B4606             mov ax,[bp+0x6]
00a73b  8946FE             mov [bp-0x2],ax
00a73e  EB2C               jmp short 0xa76c
00a740  8B46FE             mov ax,[bp-0x2]
00a743  BA1E00             mov dx,0x1e
00a746  F7E2               mul dx
00a748  8BD8               mov bx,ax
00a74a  81C3C45C           add bx,0x5cc4
00a74e  1E                 push ds
00a74f  53                 push bx
00a750  8B46FE             mov ax,[bp-0x2]
00a753  40                 inc ax
00a754  BA1E00             mov dx,0x1e
00a757  F7E2               mul dx
00a759  8BD8               mov bx,ax
00a75b  81C3C45C           add bx,0x5cc4
00a75f  1E                 push ds
00a760  53                 push bx
00a761  B91E00             mov cx,0x1e
00a764  9A40260000         call 0x0:0x2640
00a769  FF46FE             inc word [bp-0x2]
00a76c  8B46FE             mov ax,[bp-0x2]
00a76f  3B06BE5C           cmp ax,[0x5cbe]
00a773  7CCB               jl 0xa740
00a775  FF0EBE5C           dec word [0x5cbe]
00a779  8BE5               mov sp,bp
00a77b  5D                 pop bp
00a77c  CB                 retf
00a77d  55                 push bp
00a77e  8BEC               mov bp,sp
00a780  83EC02             sub sp,byte +0x2
00a783  837E0800           cmp word [bp+0x8],byte +0x0
00a787  7F0D               jg 0xa796
00a789  7C06               jl 0xa791
00a78b  837E0632           cmp word [bp+0x6],byte +0x32
00a78f  7305               jnc 0xa796
00a791  B8FFFF             mov ax,0xffff
00a794  EB51               jmp short 0xa7e7
00a796  C746FE0000         mov word [bp-0x2],0x0
00a79b  EB2E               jmp short 0xa7cb
00a79d  8B46FE             mov ax,[bp-0x2]
00a7a0  BA1E00             mov dx,0x1e
00a7a3  F7E2               mul dx
00a7a5  8BD8               mov bx,ax
00a7a7  81C3C45C           add bx,0x5cc4
00a7ab  8CD8               mov ax,ds
00a7ad  8EC0               mov es,ax
00a7af  268B571C           mov dx,[es:bx+0x1c]
00a7b3  268B471A           mov ax,[es:bx+0x1a]
00a7b7  3B5608             cmp dx,[bp+0x8]
00a7ba  7F0C               jg 0xa7c8
00a7bc  7C05               jl 0xa7c3
00a7be  3B4606             cmp ax,[bp+0x6]
00a7c1  7305               jnc 0xa7c8
00a7c3  8B46FE             mov ax,[bp-0x2]
00a7c6  EB1F               jmp short 0xa7e7
00a7c8  FF46FE             inc word [bp-0x2]
00a7cb  8B46FE             mov ax,[bp-0x2]
00a7ce  3B06BE5C           cmp ax,[0x5cbe]
00a7d2  7CC9               jl 0xa79d
00a7d4  833EBE5C0A         cmp word [0x5cbe],byte +0xa
00a7d9  7D07               jnl 0xa7e2
00a7db  8B46FE             mov ax,[bp-0x2]
00a7de  EB07               jmp short 0xa7e7
