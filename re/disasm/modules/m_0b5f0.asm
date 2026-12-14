00b5f0  0B8BE55D           or cx,[bp+di+0x5de5]
00b5f4  CB                 retf
00b5f5  55                 push bp
00b5f6  8BEC               mov bp,sp
00b5f8  83EC04             sub sp,byte +0x4
00b5fb  16                 push ss
00b5fc  8D46FE             lea ax,[bp-0x2]
00b5ff  50                 push ax
00b600  16                 push ss
00b601  8D46FC             lea ax,[bp-0x4]
00b604  50                 push ax
00b605  0E                 push cs
00b606  E82202             call 0xb82b
00b609  90                 nop
00b60a  83C408             add sp,byte +0x8
00b60d  A1F85A             mov ax,[0x5af8]
00b610  3B46FC             cmp ax,[bp-0x4]
00b613  7508               jnz 0xb61d
00b615  A1FA5A             mov ax,[0x5afa]
00b618  3B46FE             cmp ax,[bp-0x2]
00b61b  7416               jz 0xb633
00b61d  8B46FC             mov ax,[bp-0x4]
00b620  A3F85A             mov [0x5af8],ax
00b623  8B46FE             mov ax,[bp-0x2]
00b626  A3FA5A             mov [0x5afa],ax
00b629  0E                 push cs
00b62a  E84806             call 0xbc75
00b62d  90                 nop
00b62e  C606BC5C00         mov byte [0x5cbc],0x0
00b633  C45E06             les bx,[bp+0x6]
00b636  26C7070000         mov word [es:bx],0x0
00b63b  803E960800         cmp byte [0x896],0x0
00b640  7503               jnz 0xb645
00b642  E9D300             jmp 0xb718
00b645  A1A008             mov ax,[0x8a0]
00b648  3B06A208           cmp ax,[0x8a2]
00b64c  7503               jnz 0xb651
00b64e  E9C700             jmp 0xb718
00b651  0E                 push cs
00b652  E82006             call 0xbc75
00b655  90                 nop
00b656  C606BC5C00         mov byte [0x5cbc],0x0
00b65b  FF06A208           inc word [0x8a2]
00b65f  8326A2081F         and word [0x8a2],byte +0x1f
00b664  A1A208             mov ax,[0x8a2]
00b667  BA0E00             mov dx,0xe
00b66a  F7E2               mul dx
00b66c  8BD8               mov bx,ax
00b66e  81C3FC5A           add bx,0x5afc
00b672  8CD8               mov ax,ds
00b674  8EC0               mov es,ax
00b676  268B07             mov ax,[es:bx]
00b679  C45E06             les bx,[bp+0x6]
00b67c  268907             mov [es:bx],ax
00b67f  A1A208             mov ax,[0x8a2]
00b682  BA0E00             mov dx,0xe
00b685  F7E2               mul dx
00b687  8BD8               mov bx,ax
00b689  81C3FC5A           add bx,0x5afc
00b68d  8CD8               mov ax,ds
00b68f  8EC0               mov es,ax
00b691  268B4702           mov ax,[es:bx+0x2]
00b695  C45E06             les bx,[bp+0x6]
00b698  26894702           mov [es:bx+0x2],ax
00b69c  A1A208             mov ax,[0x8a2]
00b69f  BA0E00             mov dx,0xe
00b6a2  F7E2               mul dx
00b6a4  8BD8               mov bx,ax
00b6a6  81C3FC5A           add bx,0x5afc
00b6aa  8CD8               mov ax,ds
00b6ac  8EC0               mov es,ax
00b6ae  268B5706           mov dx,[es:bx+0x6]
00b6b2  268B4704           mov ax,[es:bx+0x4]
00b6b6  C45E06             les bx,[bp+0x6]
00b6b9  26895706           mov [es:bx+0x6],dx
00b6bd  26894704           mov [es:bx+0x4],ax
00b6c1  A1A208             mov ax,[0x8a2]
00b6c4  BA0E00             mov dx,0xe
00b6c7  F7E2               mul dx
00b6c9  8BD8               mov bx,ax
00b6cb  81C3FC5A           add bx,0x5afc
00b6cf  8CD8               mov ax,ds
00b6d1  8EC0               mov es,ax
00b6d3  268B4708           mov ax,[es:bx+0x8]
00b6d7  C45E06             les bx,[bp+0x6]
00b6da  26894708           mov [es:bx+0x8],ax
00b6de  A1A208             mov ax,[0x8a2]
00b6e1  BA0E00             mov dx,0xe
00b6e4  F7E2               mul dx
00b6e6  8BD8               mov bx,ax
00b6e8  81C3FC5A           add bx,0x5afc
00b6ec  8CD8               mov ax,ds
00b6ee  8EC0               mov es,ax
00b6f0  268B470A           mov ax,[es:bx+0xa]
00b6f4  C45E06             les bx,[bp+0x6]
00b6f7  2689470A           mov [es:bx+0xa],ax
00b6fb  A1A208             mov ax,[0x8a2]
00b6fe  BA0E00             mov dx,0xe
00b701  F7E2               mul dx
00b703  8BD8               mov bx,ax
00b705  81C3FC5A           add bx,0x5afc
00b709  8CD8               mov ax,ds
00b70b  8EC0               mov es,ax
00b70d  268B470C           mov ax,[es:bx+0xc]
00b711  C45E06             les bx,[bp+0x6]
00b714  2689470C           mov [es:bx+0xc],ax
00b718  8BE5               mov sp,bp
00b71a  5D                 pop bp
00b71b  CB                 retf
00b71c  55                 push bp
00b71d  8BEC               mov bp,sp
00b71f  0E                 push cs
00b720  E88002             call 0xb9a3
00b723  90                 nop
00b724  8BE5               mov sp,bp
00b726  0BC0               or ax,ax
00b728  7424               jz 0xb74e
00b72a  C45E06             les bx,[bp+0x6]
00b72d  26C7070300         mov word [es:bx],0x3
00b732  0E                 push cs
00b733  E83502             call 0xb96b
00b736  90                 nop
00b737  8BE5               mov sp,bp
00b739  C45E06             les bx,[bp+0x6]
00b73c  26894702           mov [es:bx+0x2],ax
00b740  0E                 push cs
00b741  E8B201             call 0xb8f6
00b744  90                 nop
00b745  8BE5               mov sp,bp
00b747  C606BC5C01         mov byte [0x5cbc],0x1
00b74c  EB23               jmp short 0xb771
00b74e  803E960800         cmp byte [0x896],0x0
00b753  751C               jnz 0xb771
00b755  9A60030513         call 0x1305:0x360
00b75a  8BE5               mov sp,bp
00b75c  B400               mov ah,0x0
00b75e  C45E06             les bx,[bp+0x6]
00b761  26894702           mov [es:bx+0x2],ax
00b765  0BC0               or ax,ax
00b767  7408               jz 0xb771
00b769  C45E06             les bx,[bp+0x6]
00b76c  26C7070300         mov word [es:bx],0x3
00b771  C45E06             les bx,[bp+0x6]
00b774  26833F00           cmp word [es:bx],byte +0x0
00b778  7420               jz 0xb79a
00b77a  9A7C080000         call 0x0:0x87c
00b77f  8BE5               mov sp,bp
00b781  C45E06             les bx,[bp+0x6]
00b784  26895706           mov [es:bx+0x6],dx
00b788  26894704           mov [es:bx+0x4],ax
00b78c  0E                 push cs
00b78d  E8F901             call 0xb989
00b790  90                 nop
00b791  8BE5               mov sp,bp
00b793  C45E06             les bx,[bp+0x6]
00b796  2689470C           mov [es:bx+0xc],ax
00b79a  5D                 pop bp
00b79b  CB                 retf
00b79c  55                 push bp
00b79d  8BEC               mov bp,sp
00b79f  83EC08             sub sp,byte +0x8
00b7a2  803E960800         cmp byte [0x896],0x0
00b7a7  744B               jz 0xb7f4
00b7a9  16                 push ss
00b7aa  8D46F8             lea ax,[bp-0x8]
00b7ad  50                 push ax
00b7ae  16                 push ss
00b7af  8D46FA             lea ax,[bp-0x6]
00b7b2  50                 push ax
00b7b3  0E                 push cs
00b7b4  E87400             call 0xb82b
00b7b7  90                 nop
00b7b8  83C408             add sp,byte +0x8
00b7bb  8B46FA             mov ax,[bp-0x6]
00b7be  052000             add ax,0x20
00b7c1  8946FC             mov [bp-0x4],ax
00b7c4  8B46F8             mov ax,[bp-0x8]
00b7c7  051400             add ax,0x14
00b7ca  8946FE             mov [bp-0x2],ax
00b7cd  8B46FC             mov ax,[bp-0x4]
00b7d0  3B4606             cmp ax,[bp+0x6]
00b7d3  7C1F               jl 0xb7f4
00b7d5  8B46FA             mov ax,[bp-0x6]
00b7d8  3B460A             cmp ax,[bp+0xa]
00b7db  7F17               jg 0xb7f4
00b7dd  8B46FE             mov ax,[bp-0x2]
00b7e0  3B4608             cmp ax,[bp+0x8]
00b7e3  7C0F               jl 0xb7f4
00b7e5  8B46F8             mov ax,[bp-0x8]
00b7e8  3B460C             cmp ax,[bp+0xc]
00b7eb  7F07               jg 0xb7f4
00b7ed  0E                 push cs
00b7ee  E80501             call 0xb8f6
00b7f1  90                 nop
00b7f2  EB04               jmp short 0xb7f8
00b7f4  B000               mov al,0x0
00b7f6  EB00               jmp short 0xb7f8
00b7f8  8BE5               mov sp,bp
00b7fa  5D                 pop bp
00b7fb  CB                 retf
00b7fc  55                 push bp
00b7fd  8BEC               mov bp,sp
00b7ff  83EC04             sub sp,byte +0x4
00b802  803EF25D00         cmp byte [0x5df2],0x0
00b807  751E               jnz 0xb827
00b809  C746FE5F0B         mov word [bp-0x2],0xb5f
00b80e  C746FCE503         mov word [bp-0x4],0x3e5
00b813  B80C00             mov ax,0xc
00b816  B90000             mov cx,0x0
00b819  8B56FC             mov dx,[bp-0x4]
00b81c  8E46FE             mov es,[bp-0x2]
00b81f  CD33               int 0x33
00b821  C7069C080000       mov word [0x89c],0x0
00b827  8BE5               mov sp,bp
00b829  5D                 pop bp
00b82a  CB                 retf
00b82b  55                 push bp
00b82c  8BEC               mov bp,sp
00b82e  83EC06             sub sp,byte +0x6
00b831  803E960800         cmp byte [0x896],0x0
00b836  7514               jnz 0xb84c
00b838  C45E06             les bx,[bp+0x6]
00b83b  26C7070100         mov word [es:bx],0x1
00b840  C45E0A             les bx,[bp+0xa]
00b843  26C7070100         mov word [es:bx],0x1
00b848  33C0               xor ax,ax
00b84a  EB3B               jmp short 0xb887
00b84c  B80300             mov ax,0x3
00b84f  CD33               int 0x33
00b851  894EFA             mov [bp-0x6],cx
00b854  8956FC             mov [bp-0x4],dx
00b857  895EFE             mov [bp-0x2],bx
00b85a  9AE0360000         call 0x0:0x36e0
00b85f  3D3F01             cmp ax,0x13f
00b862  750C               jnz 0xb870
00b864  8B46FA             mov ax,[bp-0x6]
00b867  BB0200             mov bx,0x2
00b86a  99                 cwd
00b86b  F7FB               idiv bx
00b86d  8946FA             mov [bp-0x6],ax
00b870  8B46FA             mov ax,[bp-0x6]
00b873  C45E06             les bx,[bp+0x6]
00b876  268907             mov [es:bx],ax
00b879  8B46FC             mov ax,[bp-0x4]
00b87c  C45E0A             les bx,[bp+0xa]
00b87f  268907             mov [es:bx],ax
00b882  8B46FE             mov ax,[bp-0x2]
00b885  EB00               jmp short 0xb887
00b887  8BE5               mov sp,bp
00b889  5D                 pop bp
00b88a  CB                 retf
00b88b  55                 push bp
00b88c  8BEC               mov bp,sp
00b88e  C45E08             les bx,[bp+0x8]
00b891  26C7070000         mov word [es:bx],0x0
00b896  F746060100         test word [bp+0x6],0x1
00b89b  740C               jz 0xb8a9
00b89d  FF760A             push word [bp+0xa]
00b8a0  FF7608             push word [bp+0x8]
00b8a3  0E                 push cs
00b8a4  E875FE             call 0xb71c
00b8a7  8BE5               mov sp,bp
00b8a9  803E960800         cmp byte [0x896],0x0
00b8ae  7431               jz 0xb8e1
00b8b0  C45E08             les bx,[bp+0x8]
00b8b3  26833F00           cmp word [es:bx],byte +0x0
00b8b7  7528               jnz 0xb8e1
00b8b9  F746060100         test word [bp+0x6],0x1
00b8be  7515               jnz 0xb8d5
00b8c0  F746060100         test word [bp+0x6],0x1
00b8c5  750E               jnz 0xb8d5
00b8c7  F746060100         test word [bp+0x6],0x1
00b8cc  7507               jnz 0xb8d5
00b8ce  F746060100         test word [bp+0x6],0x1
00b8d3  740C               jz 0xb8e1
00b8d5  FF760A             push word [bp+0xa]
00b8d8  FF7608             push word [bp+0x8]
00b8db  0E                 push cs
00b8dc  E816FD             call 0xb5f5
00b8df  8BE5               mov sp,bp
00b8e1  C45E08             les bx,[bp+0x8]
00b8e4  26833F00           cmp word [es:bx],byte +0x0
00b8e8  7406               jz 0xb8f0
00b8ea  B001               mov al,0x1
00b8ec  EB06               jmp short 0xb8f4
00b8ee  EB04               jmp short 0xb8f4
00b8f0  B000               mov al,0x0
00b8f2  EB00               jmp short 0xb8f4
00b8f4  5D                 pop bp
00b8f5  CB                 retf
00b8f6  803E960800         cmp byte [0x896],0x0
00b8fb  740E               jz 0xb90b
00b8fd  833E9A0800         cmp word [0x89a],byte +0x0
00b902  7507               jnz 0xb90b
00b904  803EBC5C00         cmp byte [0x5cbc],0x0
00b909  7404               jz 0xb90f
00b90b  B000               mov al,0x0
00b90d  EB0F               jmp short 0xb91e
00b90f  B80200             mov ax,0x2
00b912  CD33               int 0x33
00b914  C7069A080100       mov word [0x89a],0x1
00b91a  B001               mov al,0x1
00b91c  EB00               jmp short 0xb91e
00b91e  CB                 retf
00b91f  803EF25D00         cmp byte [0x5df2],0x0
00b924  753B               jnz 0xb961
00b926  0E                 push cs
00b927  E81603             call 0xbc40
00b92a  90                 nop
00b92b  3DFFFF             cmp ax,0xffff
00b92e  7531               jnz 0xb961
00b930  C606960801         mov byte [0x896],0x1
00b935  833E9C0800         cmp word [0x89c],byte +0x0
00b93a  7505               jnz 0xb941
00b93c  0E                 push cs
00b93d  E80603             call 0xbc46
00b940  90                 nop
00b941  C7069C080100       mov word [0x89c],0x1
00b947  33C0               xor ax,ax
00b949  50                 push ax
00b94a  33C0               xor ax,ax
00b94c  50                 push ax
00b94d  0E                 push cs
00b94e  E8CB02             call 0xbc1c
00b951  90                 nop
00b952  83C404             add sp,byte +0x4
00b955  0E                 push cs
00b956  E81C03             call 0xbc75
00b959  90                 nop
00b95a  B80100             mov ax,0x1
00b95d  EB0B               jmp short 0xb96a
00b95f  EB09               jmp short 0xb96a
00b961  C606960800         mov byte [0x896],0x0
00b966  33C0               xor ax,ax
00b968  EB00               jmp short 0xb96a
00b96a  CB                 retf
00b96b  833E9E0800         cmp word [0x89e],byte +0x0
00b970  7405               jz 0xb977
00b972  B410               mov ah,0x10
00b974  EB03               jmp short 0xb979
00b976  90                 nop
00b977  32E4               xor ah,ah
00b979  CD16               int 0x16
00b97b  833E9E0800         cmp word [0x89e],byte +0x0
00b980  7506               jnz 0xb988
00b982  3CE0               cmp al,0xe0
00b984  7502               jnz 0xb988
00b986  32C0               xor al,al
00b988  CB                 retf
00b989  833E9E0800         cmp word [0x89e],byte +0x0
00b98e  7405               jz 0xb995
00b990  B412               mov ah,0x12
00b992  EB03               jmp short 0xb997
00b994  90                 nop
00b995  B402               mov ah,0x2
00b997  CD16               int 0x16
00b999  833E9E0800         cmp word [0x89e],byte +0x0
00b99e  7402               jz 0xb9a2
00b9a0  32E4               xor ah,ah
00b9a2  CB                 retf
00b9a3  9A0C004526         call 0x2645:0xc
00b9a8  EB00               jmp short 0xb9aa
00b9aa  CB                 retf
00b9ab  55                 push bp
00b9ac  8BEC               mov bp,sp
00b9ae  837E0600           cmp word [bp+0x6],byte +0x0
00b9b2  741B               jz 0xb9cf
00b9b4  F74606FF00         test word [bp+0x6],0xff
00b9b9  7409               jz 0xb9c4
00b9bb  8A4606             mov al,[bp+0x6]
00b9be  24FF               and al,0xff
00b9c0  EB11               jmp short 0xb9d3
00b9c2  EB0B               jmp short 0xb9cf
00b9c4  8B4606             mov ax,[bp+0x6]
00b9c7  B108               mov cl,0x8
00b9c9  D3F8               sar ax,cl
00b9cb  0C80               or al,0x80
00b9cd  EB04               jmp short 0xb9d3
00b9cf  B000               mov al,0x0
00b9d1  EB00               jmp short 0xb9d3
00b9d3  5D                 pop bp
00b9d4  CB                 retf
00b9d5  55                 push bp
00b9d6  8BEC               mov bp,sp
00b9d8  83EC12             sub sp,byte +0x12
00b9db  1E                 push ds
00b9dc  8946EE             mov [bp-0x12],ax
00b9df  8956F6             mov [bp-0xa],dx
00b9e2  894EF8             mov [bp-0x8],cx
00b9e5  2EA16906           mov ax,[cs:0x669]
00b9e9  8ED8               mov ds,ax
00b9eb  C746FC0100         mov word [bp-0x4],0x1
00b9f0  E9C901             jmp 0xbbbc
00b9f3  B80100             mov ax,0x1
00b9f6  8A4EFC             mov cl,[bp-0x4]
00b9f9  D3E0               shl ax,cl
00b9fb  8946FE             mov [bp-0x2],ax
00b9fe  8B46FE             mov ax,[bp-0x2]
00ba01  8546EE             test [bp-0x12],ax
00ba04  7503               jnz 0xba09
00ba06  E9B001             jmp 0xbbb9
00ba09  FF06A008           inc word [0x8a0]
00ba0d  8326A0081F         and word [0x8a0],byte +0x1f
00ba12  8B46FE             mov ax,[bp-0x2]
00ba15  3D0800             cmp ax,0x8
00ba18  7503               jnz 0xba1d
00ba1a  EB7F               jmp short 0xba9b
00ba1c  90                 nop
00ba1d  7F0D               jg 0xba2c
00ba1f  3D0200             cmp ax,0x2
00ba22  7413               jz 0xba37
00ba24  3D0400             cmp ax,0x4
00ba27  7440               jz 0xba69
00ba29  E9D100             jmp 0xbafd
00ba2c  3D1000             cmp ax,0x10
00ba2f  7503               jnz 0xba34
00ba31  E99800             jmp 0xbacc
00ba34  E9C600             jmp 0xbafd
00ba37  A1A008             mov ax,[0x8a0]
00ba3a  BA0E00             mov dx,0xe
00ba3d  F7E2               mul dx
00ba3f  8BD8               mov bx,ax
00ba41  81C3FC5A           add bx,0x5afc
00ba45  8CD8               mov ax,ds
00ba47  8EC0               mov es,ax
00ba49  26C7070100         mov word [es:bx],0x1
00ba4e  A1A008             mov ax,[0x8a0]
00ba51  BA0E00             mov dx,0xe
00ba54  F7E2               mul dx
00ba56  8BD8               mov bx,ax
00ba58  81C3FC5A           add bx,0x5afc
00ba5c  8CD8               mov ax,ds
00ba5e  8EC0               mov es,ax
00ba60  26C74702FC00       mov word [es:bx+0x2],0xfc
00ba66  E9C500             jmp 0xbb2e
00ba69  A1A008             mov ax,[0x8a0]
00ba6c  BA0E00             mov dx,0xe
00ba6f  F7E2               mul dx
00ba71  8BD8               mov bx,ax
00ba73  81C3FC5A           add bx,0x5afc
00ba77  8CD8               mov ax,ds
00ba79  8EC0               mov es,ax
00ba7b  26C7070200         mov word [es:bx],0x2
00ba80  A1A008             mov ax,[0x8a0]
00ba83  BA0E00             mov dx,0xe
00ba86  F7E2               mul dx
00ba88  8BD8               mov bx,ax
00ba8a  81C3FC5A           add bx,0x5afc
00ba8e  8CD8               mov ax,ds
00ba90  8EC0               mov es,ax
00ba92  26C74702FB00       mov word [es:bx+0x2],0xfb
00ba98  E99300             jmp 0xbb2e
00ba9b  A1A008             mov ax,[0x8a0]
00ba9e  BA0E00             mov dx,0xe
00baa1  F7E2               mul dx
00baa3  8BD8               mov bx,ax
00baa5  81C3FC5A           add bx,0x5afc
00baa9  8CD8               mov ax,ds
00baab  8EC0               mov es,ax
00baad  26C7070C00         mov word [es:bx],0xc
00bab2  A1A008             mov ax,[0x8a0]
00bab5  BA0E00             mov dx,0xe
00bab8  F7E2               mul dx
00baba  8BD8               mov bx,ax
00babc  81C3FC5A           add bx,0x5afc
00bac0  8CD8               mov ax,ds
00bac2  8EC0               mov es,ax
00bac4  26C74702FE00       mov word [es:bx+0x2],0xfe
00baca  EB62               jmp short 0xbb2e
00bacc  A1A008             mov ax,[0x8a0]
00bacf  BA0E00             mov dx,0xe
00bad2  F7E2               mul dx
00bad4  8BD8               mov bx,ax
00bad6  81C3FC5A           add bx,0x5afc
00bada  8CD8               mov ax,ds
00badc  8EC0               mov es,ax
00bade  26C7070D00         mov word [es:bx],0xd
00bae3  A1A008             mov ax,[0x8a0]
00bae6  BA0E00             mov dx,0xe
00bae9  F7E2               mul dx
00baeb  8BD8               mov bx,ax
00baed  81C3FC5A           add bx,0x5afc
00baf1  8CD8               mov ax,ds
00baf3  8EC0               mov es,ax
00baf5  26C74702FD00       mov word [es:bx+0x2],0xfd
00bafb  EB31               jmp short 0xbb2e
00bafd  A1A008             mov ax,[0x8a0]
00bb00  BA0E00             mov dx,0xe
00bb03  F7E2               mul dx
00bb05  8BD8               mov bx,ax
00bb07  81C3FC5A           add bx,0x5afc
00bb0b  8CD8               mov ax,ds
00bb0d  8EC0               mov es,ax
00bb0f  26C7070000         mov word [es:bx],0x0
00bb14  A1A008             mov ax,[0x8a0]
00bb17  BA0E00             mov dx,0xe
00bb1a  F7E2               mul dx
00bb1c  8BD8               mov bx,ax
00bb1e  81C3FC5A           add bx,0x5afc
00bb22  8CD8               mov ax,ds
00bb24  8EC0               mov es,ax
00bb26  26C747020000       mov word [es:bx+0x2],0x0
00bb2c  EB00               jmp short 0xbb2e
00bb2e  9AE0360000         call 0x0:0x36e0
00bb33  3D3F01             cmp ax,0x13f
00bb36  750C               jnz 0xbb44
00bb38  8B46F8             mov ax,[bp-0x8]
00bb3b  BB0200             mov bx,0x2
00bb3e  99                 cwd
00bb3f  F7FB               idiv bx
00bb41  8946F8             mov [bp-0x8],ax
00bb44  8B46F6             mov ax,[bp-0xa]
00bb47  50                 push ax
00bb48  A1A008             mov ax,[0x8a0]
00bb4b  BA0E00             mov dx,0xe
00bb4e  F7E2               mul dx
00bb50  8BD8               mov bx,ax
00bb52  81C3FC5A           add bx,0x5afc
00bb56  8CD8               mov ax,ds
00bb58  8EC0               mov es,ax
00bb5a  58                 pop ax
00bb5b  26894708           mov [es:bx+0x8],ax
00bb5f  8B46F8             mov ax,[bp-0x8]
00bb62  50                 push ax
00bb63  A1A008             mov ax,[0x8a0]
00bb66  BA0E00             mov dx,0xe
00bb69  F7E2               mul dx
00bb6b  8BD8               mov bx,ax
00bb6d  81C3FC5A           add bx,0x5afc
00bb71  8CD8               mov ax,ds
00bb73  8EC0               mov es,ax
00bb75  58                 pop ax
00bb76  2689470A           mov [es:bx+0xa],ax
00bb7a  9A7C080000         call 0x0:0x87c
00bb7f  52                 push dx
00bb80  50                 push ax
00bb81  A1A008             mov ax,[0x8a0]
00bb84  BA0E00             mov dx,0xe
00bb87  F7E2               mul dx
00bb89  8BD8               mov bx,ax
00bb8b  81C3FC5A           add bx,0x5afc
00bb8f  8CD8               mov ax,ds
00bb91  8EC0               mov es,ax
00bb93  58                 pop ax
00bb94  5A                 pop dx
00bb95  26895706           mov [es:bx+0x6],dx
00bb99  26894704           mov [es:bx+0x4],ax
00bb9d  0E                 push cs
00bb9e  E8E8FD             call 0xb989
00bba1  50                 push ax
00bba2  A1A008             mov ax,[0x8a0]
00bba5  BA0E00             mov dx,0xe
00bba8  F7E2               mul dx
00bbaa  8BD8               mov bx,ax
00bbac  81C3FC5A           add bx,0x5afc
00bbb0  8CD8               mov ax,ds
00bbb2  8EC0               mov es,ax
00bbb4  58                 pop ax
00bbb5  2689470C           mov [es:bx+0xc],ax
00bbb9  FF46FC             inc word [bp-0x4]
00bbbc  A1A008             mov ax,[0x8a0]
00bbbf  40                 inc ax
00bbc0  251F00             and ax,0x1f
00bbc3  3B06A208           cmp ax,[0x8a2]
00bbc7  7409               jz 0xbbd2
00bbc9  837EFC06           cmp word [bp-0x4],byte +0x6
00bbcd  7D03               jnl 0xbbd2
00bbcf  E921FE             jmp 0xb9f3
00bbd2  1F                 pop ds
00bbd3  8BE5               mov sp,bp
00bbd5  5D                 pop bp
00bbd6  CB                 retf
00bbd7  55                 push bp
00bbd8  8BEC               mov bp,sp
00bbda  803E960800         cmp byte [0x896],0x0
00bbdf  742F               jz 0xbc10
00bbe1  C45E06             les bx,[bp+0x6]
00bbe4  268B4702           mov ax,[es:bx+0x2]
00bbe8  3B460A             cmp ax,[bp+0xa]
00bbeb  7F29               jg 0xbc16
00bbed  C45E06             les bx,[bp+0x6]
00bbf0  268B4706           mov ax,[es:bx+0x6]
00bbf4  3B460A             cmp ax,[bp+0xa]
00bbf7  7C1D               jl 0xbc16
00bbf9  C45E06             les bx,[bp+0x6]
00bbfc  268B07             mov ax,[es:bx]
00bbff  3B460C             cmp ax,[bp+0xc]
00bc02  7F12               jg 0xbc16
00bc04  C45E06             les bx,[bp+0x6]
00bc07  268B4704           mov ax,[es:bx+0x4]
00bc0b  3B460C             cmp ax,[bp+0xc]
00bc0e  7C06               jl 0xbc16
00bc10  B001               mov al,0x1
00bc12  EB06               jmp short 0xbc1a
00bc14  EB04               jmp short 0xbc1a
00bc16  B000               mov al,0x0
00bc18  EB00               jmp short 0xbc1a
00bc1a  5D                 pop bp
00bc1b  CB                 retf
00bc1c  55                 push bp
00bc1d  8BEC               mov bp,sp
00bc1f  9AE0360000         call 0x0:0x36e0
00bc24  8BE5               mov sp,bp
00bc26  3D3F01             cmp ax,0x13f
00bc29  7508               jnz 0xbc33
00bc2b  8B4606             mov ax,[bp+0x6]
00bc2e  D1E0               shl ax,1
00bc30  894606             mov [bp+0x6],ax
00bc33  B80400             mov ax,0x4
00bc36  8B4E06             mov cx,[bp+0x6]
00bc39  8B5608             mov dx,[bp+0x8]
00bc3c  CD33               int 0x33
00bc3e  5D                 pop bp
00bc3f  CB                 retf
00bc40  B80000             mov ax,0x0
00bc43  CD33               int 0x33
00bc45  CB                 retf
00bc46  55                 push bp
00bc47  8BEC               mov bp,sp
00bc49  83EC04             sub sp,byte +0x4
00bc4c  C746FE5F0B         mov word [bp-0x2],0xb5f
00bc51  C746FCE503         mov word [bp-0x4],0x3e5
00bc56  EB03               jmp short 0xbc5b
00bc58  90                 nop
00bc59  0000               add [bx+si],al
00bc5b  8CD8               mov ax,ds
00bc5d  BB6906             mov bx,0x669
00bc60  2E8907             mov [cs:bx],ax
00bc63  B80C00             mov ax,0xc
00bc66  B91E00             mov cx,0x1e
00bc69  8B56FC             mov dx,[bp-0x4]
00bc6c  8E46FE             mov es,[bp-0x2]
00bc6f  CD33               int 0x33
00bc71  8BE5               mov sp,bp
00bc73  5D                 pop bp
00bc74  CB                 retf
00bc75  803E960800         cmp byte [0x896],0x0
00bc7a  7415               jz 0xbc91
00bc7c  833E9A0800         cmp word [0x89a],byte +0x0
00bc81  740E               jz 0xbc91
00bc83  803EBC5C00         cmp byte [0x5cbc],0x0
00bc88  7507               jnz 0xbc91
00bc8a  803E980800         cmp byte [0x898],0x0
00bc8f  74                 db 0x74
