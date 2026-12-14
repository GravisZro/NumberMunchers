01f3d0  5F                 pop di
01f3d1  5E                 pop si
01f3d2  07                 pop es
01f3d3  1F                 pop ds
01f3d4  8BE5               mov sp,bp
01f3d6  5D                 pop bp
01f3d7  CA0600             retf 0x6
01f3da  55                 push bp
01f3db  8BEC               mov bp,sp
01f3dd  83EC02             sub sp,byte +0x2
01f3e0  1E                 push ds
01f3e1  06                 push es
01f3e2  56                 push si
01f3e3  57                 push di
01f3e4  B83427             mov ax,0x2734
01f3e7  8ED8               mov ds,ax
01f3e9  8B4608             mov ax,[bp+0x8]
01f3ec  A36140             mov [0x4061],ax
01f3ef  8B5E06             mov bx,[bp+0x6]
01f3f2  891E6340           mov [0x4063],bx
01f3f6  C70665400100       mov word [0x4065],0x1
01f3fc  3D0100             cmp ax,0x1
01f3ff  750B               jnz 0x1f40c
01f401  83FB01             cmp bx,byte +0x1
01f404  7506               jnz 0x1f40c
01f406  C70665400000       mov word [0x4065],0x0
01f40c  C746FE0000         mov word [bp-0x2],0x0
01f411  8B46FE             mov ax,[bp-0x2]
01f414  5F                 pop di
01f415  5E                 pop si
01f416  07                 pop es
01f417  1F                 pop ds
01f418  8BE5               mov sp,bp
01f41a  5D                 pop bp
01f41b  CA0400             retf 0x4
01f41e  55                 push bp
01f41f  8BEC               mov bp,sp
01f421  81EC9200           sub sp,0x92
01f425  1E                 push ds
01f426  06                 push es
01f427  56                 push si
01f428  57                 push di
01f429  B83427             mov ax,0x2734
01f42c  8ED8               mov ds,ax
01f42e  1E                 push ds
01f42f  FC                 cld
01f430  8B460C             mov ax,[bp+0xc]
01f433  8ED8               mov ds,ax
01f435  8CD0               mov ax,ss
01f437  8EC0               mov es,ax
01f439  8B760A             mov si,[bp+0xa]
01f43c  8BFD               mov di,bp
01f43e  81EF9200           sub di,0x92
01f442  8C460C             mov [bp+0xc],es
01f445  897E0A             mov [bp+0xa],di
01f448  A4                 movsb
01f449  807CFF00           cmp byte [si-0x1],0x0
01f44d  75F9               jnz 0x1f448
01f44f  1F                 pop ds
01f450  9A5400FF1C         call 0x1cff:0x54
01f455  3D0000             cmp ax,0x0
01f458  7306               jnc 0x1f460
01f45a  8946FE             mov [bp-0x2],ax
01f45d  E9AC01             jmp 0x1f60c
01f460  50                 push ax
01f461  9A9A01651C         call 0x1c65:0x19a
01f466  8BFB               mov di,bx
01f468  8BC2               mov ax,dx
01f46a  8EC0               mov es,ax
01f46c  268B4506           mov ax,[es:di+0x6]
01f470  8946F0             mov [bp-0x10],ax
01f473  268B450C           mov ax,[es:di+0xc]
01f477  8946EE             mov [bp-0x12],ax
01f47a  268B4514           mov ax,[es:di+0x14]
01f47e  8946F8             mov [bp-0x8],ax
01f481  268B4516           mov ax,[es:di+0x16]
01f485  8946F6             mov [bp-0xa],ax
01f488  26F7450E1000       test word [es:di+0xe],0x10
01f48e  7505               jnz 0x1f495
01f490  C746F80000         mov word [bp-0x8],0x0
01f495  833E654001         cmp word [0x4065],byte +0x1
01f49a  7512               jnz 0x1f4ae
01f49c  A16140             mov ax,[0x4061]
01f49f  F76608             mul word [bp+0x8]
01f4a2  894608             mov [bp+0x8],ax
01f4a5  A16340             mov ax,[0x4063]
01f4a8  F76606             mul word [bp+0x6]
01f4ab  894606             mov [bp+0x6],ax
01f4ae  268B4504           mov ax,[es:di+0x4]
01f4b2  50                 push ax
01f4b3  268B4502           mov ax,[es:di+0x2]
01f4b7  50                 push ax
01f4b8  9ABD02231D         call 0x1d23:0x2bd
01f4bd  8956FC             mov [bp-0x4],dx
01f4c0  895EFA             mov [bp-0x6],bx
01f4c3  3D0000             cmp ax,0x0
01f4c6  7406               jz 0x1f4ce
01f4c8  8946FE             mov [bp-0x2],ax
01f4cb  E93E01             jmp 0x1f60c
01f4ce  8B46FC             mov ax,[bp-0x4]
01f4d1  8ED8               mov ds,ax
01f4d3  8B76FA             mov si,[bp-0x6]
01f4d6  56                 push si
01f4d7  8B7444             mov si,[si+0x44]
01f4da  B83427             mov ax,0x2734
01f4dd  8EC0               mov es,ax
01f4df  BF523C             mov di,0x3c52
01f4e2  B90002             mov cx,0x200
01f4e5  F3A4               rep movsb
01f4e7  5E                 pop si
01f4e8  8B460C             mov ax,[bp+0xc]
01f4eb  8EC0               mov es,ax
01f4ed  8B7E0A             mov di,[bp+0xa]
01f4f0  FC                 cld
01f4f1  B000               mov al,0x0
01f4f3  B98000             mov cx,0x80
01f4f6  F2AE               repne scasb
01f4f8  2B7E0A             sub di,[bp+0xa]
01f4fb  4F                 dec di
01f4fc  83FF00             cmp di,byte +0x0
01f4ff  7708               ja 0x1f509
01f501  C746FE0000         mov word [bp-0x2],0x0
01f506  E90301             jmp 0x1f60c
01f509  897EF4             mov [bp-0xc],di
01f50c  C746F20000         mov word [bp-0xe],0x0
01f511  8B460C             mov ax,[bp+0xc]
01f514  8EC0               mov es,ax
01f516  8B7E0A             mov di,[bp+0xa]
01f519  8B4EF4             mov cx,[bp-0xc]
01f51c  268A05             mov al,[es:di]
01f51f  32E4               xor ah,ah
01f521  3B4424             cmp ax,[si+0x24]
01f524  7230               jc 0x1f556
01f526  3B4426             cmp ax,[si+0x26]
01f529  772B               ja 0x1f556
01f52b  8B46F8             mov ax,[bp-0x8]
01f52e  3D0000             cmp ax,0x0
01f531  7520               jnz 0x1f553
01f533  268A1D             mov bl,[es:di]
01f536  32FF               xor bh,bh
01f538  2B5C24             sub bx,[si+0x24]
01f53b  D1E3               shl bx,1
01f53d  81C3523C           add bx,0x3c52
01f541  06                 push es
01f542  B83427             mov ax,0x2734
01f545  8EC0               mov es,ax
01f547  268B07             mov ax,[es:bx]
01f54a  07                 pop es
01f54b  83F901             cmp cx,byte +0x1
01f54e  7403               jz 0x1f553
01f550  0346F6             add ax,[bp-0xa]
01f553  0146F2             add [bp-0xe],ax
01f556  47                 inc di
01f557  E2C3               loop 0xf51c
01f559  8B5EF0             mov bx,[bp-0x10]
01f55c  81FB0801           cmp bx,0x108
01f560  7445               jz 0x1f5a7
01f562  80FF02             cmp bh,0x2
01f565  750A               jnz 0x1f571
01f567  8B46F2             mov ax,[bp-0xe]
01f56a  D1E8               shr ax,1
01f56c  294608             sub [bp+0x8],ax
01f56f  EB0D               jmp short 0xf57e
01f571  80FF04             cmp bh,0x4
01f574  7508               jnz 0x1f57e
01f576  8B46F2             mov ax,[bp-0xe]
01f579  294608             sub [bp+0x8],ax
01f57c  EB00               jmp short 0xf57e
01f57e  80FB01             cmp bl,0x1
01f581  7508               jnz 0x1f58b
01f583  8B4452             mov ax,[si+0x52]
01f586  294606             sub [bp+0x6],ax
01f589  EB1C               jmp short 0xf5a7
01f58b  80FB02             cmp bl,0x2
01f58e  7508               jnz 0x1f598
01f590  8B442A             mov ax,[si+0x2a]
01f593  294606             sub [bp+0x6],ax
01f596  EB0F               jmp short 0xf5a7
01f598  80FB04             cmp bl,0x4
01f59b  750A               jnz 0x1f5a7
01f59d  8B4452             mov ax,[si+0x52]
01f5a0  D1E8               shr ax,1
01f5a2  294606             sub [bp+0x6],ax
01f5a5  EB00               jmp short 0xf5a7
01f5a7  8B460C             mov ax,[bp+0xc]
01f5aa  8EC0               mov es,ax
01f5ac  8B7E0A             mov di,[bp+0xa]
01f5af  268A05             mov al,[es:di]
01f5b2  32E4               xor ah,ah
01f5b4  3B4424             cmp ax,[si+0x24]
01f5b7  7248               jc 0x1f601
01f5b9  3B4426             cmp ax,[si+0x26]
01f5bc  7743               ja 0x1f601
01f5be  50                 push ax
01f5bf  8B4608             mov ax,[bp+0x8]
01f5c2  50                 push ax
01f5c3  8B4606             mov ax,[bp+0x6]
01f5c6  50                 push ax
01f5c7  9A0600821F         call 0x1f82:0x6
01f5cc  F746EE0800         test word [bp-0x12],0x8
01f5d1  7408               jz 0x1f5db
01f5d3  8B4452             mov ax,[si+0x52]
01f5d6  014606             add [bp+0x6],ax
01f5d9  EB26               jmp short 0xf601
01f5db  8B46F8             mov ax,[bp-0x8]
01f5de  3D0000             cmp ax,0x0
01f5e1  751B               jnz 0x1f5fe
01f5e3  268A1D             mov bl,[es:di]
01f5e6  32FF               xor bh,bh
01f5e8  2B5C24             sub bx,[si+0x24]
01f5eb  D1E3               shl bx,1
01f5ed  81C3523C           add bx,0x3c52
01f5f1  06                 push es
01f5f2  B83427             mov ax,0x2734
01f5f5  8EC0               mov es,ax
01f5f7  268B07             mov ax,[es:bx]
01f5fa  07                 pop es
01f5fb  0346F6             add ax,[bp-0xa]
01f5fe  014608             add [bp+0x8],ax
01f601  47                 inc di
01f602  FF4EF4             dec word [bp-0xc]
01f605  75A8               jnz 0x1f5af
01f607  C746FE0000         mov word [bp-0x2],0x0
01f60c  8B46FE             mov ax,[bp-0x2]
01f60f  5F                 pop di
