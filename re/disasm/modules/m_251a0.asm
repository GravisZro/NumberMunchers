0251a0  50                 push ax
0251a1  9A2F004725         call 0x2547:0x2f
0251a6  EB00               jmp short 0x51a8
0251a8  5D                 pop bp
0251a9  CB                 retf
0251aa  55                 push bp
0251ab  8BEC               mov bp,sp
0251ad  C45E08             les bx,[bp+0x8]
0251b0  26FF0F             dec word [es:bx]
0251b3  FF760A             push word [bp+0xa]
0251b6  FF7608             push word [bp+0x8]
0251b9  8A4606             mov al,[bp+0x6]
0251bc  98                 cbw
0251bd  50                 push ax
0251be  9A29001A25         call 0x251a:0x29
0251c3  8BE5               mov sp,bp
0251c5  EB00               jmp short 0x51c7
0251c7  5D                 pop bp
0251c8  CB                 retf
0251c9  55                 push bp
0251ca  8BEC               mov bp,sp
0251cc  83EC02             sub sp,byte +0x2
0251cf  8A4606             mov al,[bp+0x6]
0251d2  8846FF             mov [bp-0x1],al
0251d5  C45E08             les bx,[bp+0x8]
0251d8  26FF07             inc word [es:bx]
0251db  7D48               jnl 0x25225
0251dd  8A46FF             mov al,[bp-0x1]
0251e0  C45E08             les bx,[bp+0x8]
0251e3  26FF470C           inc word [es:bx+0xc]
0251e7  26C45F0C           les bx,[es:bx+0xc]
0251eb  4B                 dec bx
0251ec  268807             mov [es:bx],al
0251ef  C45E08             les bx,[bp+0x8]
0251f2  26F747020800       test word [es:bx+0x2],0x8
0251f8  7423               jz 0x2521d
0251fa  807EFF0A           cmp byte [bp-0x1],0xa
0251fe  7406               jz 0x25206
025200  807EFF0D           cmp byte [bp-0x1],0xd
025204  7517               jnz 0x2521d
025206  FF760A             push word [bp+0xa]
025209  FF7608             push word [bp+0x8]
02520c  9A0E000925         call 0x2509:0xe
025211  59                 pop cx
025212  59                 pop cx
025213  0BC0               or ax,ax
025215  7406               jz 0x2521d
025217  B8FFFF             mov ax,0xffff
02521a  E9EF00             jmp 0x2530c
02521d  8A46FF             mov al,[bp-0x1]
025220  B400               mov ah,0x0
025222  E9E700             jmp 0x2530c
025225  C45E08             les bx,[bp+0x8]
025228  26FF0F             dec word [es:bx]
02522b  C45E08             les bx,[bp+0x8]
02522e  26F747029000       test word [es:bx+0x2],0x90
025234  750B               jnz 0x25241
025236  C45E08             les bx,[bp+0x8]
025239  26F747020200       test word [es:bx+0x2],0x2
02523f  750F               jnz 0x25250
025241  C45E08             les bx,[bp+0x8]
025244  26814F021000       or word [es:bx+0x2],0x10
02524a  B8FFFF             mov ax,0xffff
02524d  E9BC00             jmp 0x2530c
025250  C45E08             les bx,[bp+0x8]
025253  26814F020001       or word [es:bx+0x2],0x100
025259  C45E08             les bx,[bp+0x8]
02525c  26837F0600         cmp word [es:bx+0x6],byte +0x0
025261  743A               jz 0x2529d
025263  C45E08             les bx,[bp+0x8]
025266  26833F00           cmp word [es:bx],byte +0x0
02526a  7419               jz 0x25285
02526c  FF760A             push word [bp+0xa]
02526f  FF7608             push word [bp+0x8]
025272  9A0E000925         call 0x2509:0xe
025277  59                 pop cx
025278  59                 pop cx
025279  0BC0               or ax,ax
02527b  7406               jz 0x25283
02527d  B8FFFF             mov ax,0xffff
025280  E98900             jmp 0x2530c
025283  EB12               jmp short 0x5297
025285  C45E08             les bx,[bp+0x8]
025288  268B4706           mov ax,[es:bx+0x6]
02528c  BAFFFF             mov dx,0xffff
02528f  2BD0               sub dx,ax
025291  C45E08             les bx,[bp+0x8]
025294  268917             mov [es:bx],dx
025297  E93BFF             jmp 0x251d5
02529a  E96F00             jmp 0x2530c
02529d  807EFF0A           cmp byte [bp-0x1],0xa
0252a1  752A               jnz 0x252cd
0252a3  C45E08             les bx,[bp+0x8]
0252a6  26F747024000       test word [es:bx+0x2],0x40
0252ac  751F               jnz 0x252cd
0252ae  B80100             mov ax,0x1
0252b1  50                 push ax
0252b2  1E                 push ds
0252b3  B8E24F             mov ax,0x4fe2
0252b6  50                 push ax
0252b7  C45E08             les bx,[bp+0x8]
0252ba  268A4704           mov al,[es:bx+0x4]
0252be  98                 cbw
0252bf  50                 push ax
0252c0  9A0600DA24         call 0x24da:0x6
0252c5  83C408             add sp,byte +0x8
0252c8  3D0100             cmp ax,0x1
0252cb  751F               jnz 0x252ec
0252cd  B80100             mov ax,0x1
0252d0  50                 push ax
0252d1  16                 push ss
0252d2  8D4606             lea ax,[bp+0x6]
0252d5  50                 push ax
0252d6  C45E08             les bx,[bp+0x8]
0252d9  268A4704           mov al,[es:bx+0x4]
0252dd  98                 cbw
0252de  50                 push ax
0252df  9A0600DA24         call 0x24da:0x6
0252e4  83C408             add sp,byte +0x8
0252e7  3D0100             cmp ax,0x1
0252ea  7419               jz 0x25305
0252ec  C45E08             les bx,[bp+0x8]
0252ef  26F747020002       test word [es:bx+0x2],0x200
0252f5  750E               jnz 0x25305
0252f7  C45E08             les bx,[bp+0x8]
0252fa  26814F021000       or word [es:bx+0x2],0x10
025300  B8FFFF             mov ax,0xffff
025303  EB07               jmp short 0x530c
025305  8A46FF             mov al,[bp-0x1]
025308  B400               mov ah,0x0
02530a  EB00               jmp short 0x530c
02530c  8BE5               mov sp,bp
02530e  5D                 pop bp
02530f  CB                 retf
025310  55                 push bp
025311  8BEC               mov bp,sp
025313  56                 push si
025314  8B7606             mov si,[bp+0x6]
025317  1E                 push ds
025318  B8084E             mov ax,0x4e08
02531b  50                 push ax
02531c  56                 push si
02531d  0E                 push cs
02531e  E8A8FE             call 0x251c9
025321  83C406             add sp,byte +0x6
025324  EB00               jmp short 0x5326
025326  5E                 pop si
025327  5D                 pop bp
025328  CB                 retf
025329  55                 push bp
02532a  8BEC               mov bp,sp
02532c  56                 push si
02532d  57                 push di
02532e  8B760A             mov si,[bp+0xa]
025331  8BFE               mov di,si
025333  C45E06             les bx,[bp+0x6]
025336  26F747020800       test word [es:bx+0x2],0x8
02533c  742E               jz 0x2536c
02533e  EB22               jmp short 0x5362
025340  FF7608             push word [bp+0x8]
025343  FF7606             push word [bp+0x6]
025346  C45E0C             les bx,[bp+0xc]
025349  FF460C             inc word [bp+0xc]
02534c  268A07             mov al,[es:bx]
02534f  98                 cbw
025350  50                 push ax
025351  0E                 push cs
025352  E874FE             call 0x251c9
025355  83C406             add sp,byte +0x6
025358  3DFFFF             cmp ax,0xffff
02535b  7505               jnz 0x25362
02535d  33C0               xor ax,ax
02535f  E9BC00             jmp 0x2541e
025362  8BC6               mov ax,si
025364  4E                 dec si
025365  0BC0               or ax,ax
025367  75D7               jnz 0x25340
025369  E9AE00             jmp 0x2541a
02536c  C45E06             les bx,[bp+0x6]
02536f  26F747024000       test word [es:bx+0x2],0x40
025375  7456               jz 0x253cd
025377  C45E06             les bx,[bp+0x6]
02537a  26837F0600         cmp word [es:bx+0x6],byte +0x0
02537f  744C               jz 0x253cd
025381  C45E06             les bx,[bp+0x6]
025384  268B4706           mov ax,[es:bx+0x6]
025388  3BC6               cmp ax,si
02538a  7341               jnc 0x253cd
02538c  C45E06             les bx,[bp+0x6]
02538f  26833F00           cmp word [es:bx],byte +0x0
025393  7416               jz 0x253ab
025395  FF7608             push word [bp+0x8]
025398  FF7606             push word [bp+0x6]
02539b  9A0E000925         call 0x2509:0xe
0253a0  59                 pop cx
0253a1  59                 pop cx
0253a2  0BC0               or ax,ax
0253a4  7405               jz 0x253ab
0253a6  33C0               xor ax,ax
0253a8  E97300             jmp 0x2541e
0253ab  56                 push si
0253ac  FF760E             push word [bp+0xe]
0253af  FF760C             push word [bp+0xc]
0253b2  C45E06             les bx,[bp+0x6]
0253b5  268A4704           mov al,[es:bx+0x4]
0253b9  98                 cbw
0253ba  50                 push ax
0253bb  9A0600DA24         call 0x24da:0x6
0253c0  83C408             add sp,byte +0x8
0253c3  3BC6               cmp ax,si
0253c5  7304               jnc 0x253cb
0253c7  33C0               xor ax,ax
0253c9  EB53               jmp short 0x541e
0253cb  EB4D               jmp short 0x541a
0253cd  EB44               jmp short 0x5413
0253cf  C45E06             les bx,[bp+0x6]
0253d2  26FF07             inc word [es:bx]
0253d5  7D1C               jnl 0x253f3
0253d7  C45E0C             les bx,[bp+0xc]
0253da  FF460C             inc word [bp+0xc]
0253dd  268A07             mov al,[es:bx]
0253e0  C45E06             les bx,[bp+0x6]
0253e3  26FF470C           inc word [es:bx+0xc]
0253e7  26C45F0C           les bx,[es:bx+0xc]
0253eb  4B                 dec bx
0253ec  268807             mov [es:bx],al
0253ef  B400               mov ah,0x0
0253f1  EB17               jmp short 0x540a
0253f3  FF7608             push word [bp+0x8]
0253f6  FF7606             push word [bp+0x6]
0253f9  C45E0C             les bx,[bp+0xc]
0253fc  FF460C             inc word [bp+0xc]
0253ff  268A07             mov al,[es:bx]
025402  50                 push ax
025403  0E                 push cs
025404  E8A3FD             call 0x251aa
025407  83C406             add sp,byte +0x6
02540a  3DFFFF             cmp ax,0xffff
02540d  7504               jnz 0x25413
02540f  33C0               xor ax,ax
025411  EB0B               jmp short 0x541e
025413  8BC6               mov ax,si
025415  4E                 dec si
025416  0BC0               or ax,ax
025418  75B5               jnz 0x253cf
02541a  8BC7               mov ax,di
02541c  EB00               jmp short 0x541e
02541e  5F                 pop di
02541f  5E                 pop si
