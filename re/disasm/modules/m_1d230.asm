01d230  5D                 pop bp
01d231  CA0200             retf 0x2
01d234  55                 push bp
01d235  8BEC               mov bp,sp
01d237  83EC02             sub sp,byte +0x2
01d23a  1E                 push ds
01d23b  06                 push es
01d23c  56                 push si
01d23d  57                 push di
01d23e  B83427             mov ax,0x2734
01d241  8ED8               mov ds,ax
01d243  BE5840             mov si,0x4058
01d246  C60445             mov byte [si],0x45
01d249  46                 inc si
01d24a  C6044D             mov byte [si],0x4d
01d24d  46                 inc si
01d24e  C6044D             mov byte [si],0x4d
01d251  46                 inc si
01d252  C60458             mov byte [si],0x58
01d255  46                 inc si
01d256  C60458             mov byte [si],0x58
01d259  46                 inc si
01d25a  C60458             mov byte [si],0x58
01d25d  46                 inc si
01d25e  C60458             mov byte [si],0x58
01d261  46                 inc si
01d262  C60430             mov byte [si],0x30
01d265  46                 inc si
01d266  BE5840             mov si,0x4058
01d269  B067               mov al,0x67
01d26b  B435               mov ah,0x35
01d26d  CD21               int 0x21
01d26f  BF0A00             mov di,0xa
01d272  FC                 cld
01d273  B90800             mov cx,0x8
01d276  F3A6               repe cmpsb
01d278  7407               jz 0x1d281
01d27a  C746FEEBFF         mov word [bp-0x2],0xffeb
01d27f  EB05               jmp short 0xd286
01d281  C746FE0000         mov word [bp-0x2],0x0
01d286  8B46FE             mov ax,[bp-0x2]
01d289  5F                 pop di
01d28a  5E                 pop si
01d28b  07                 pop es
01d28c  1F                 pop ds
01d28d  8BE5               mov sp,bp
01d28f  5D                 pop bp
01d290  CB                 retf
01d291  55                 push bp
01d292  8BEC               mov bp,sp
01d294  81EC8A00           sub sp,0x8a
01d298  1E                 push ds
01d299  06                 push es
01d29a  56                 push si
01d29b  57                 push di
01d29c  B83427             mov ax,0x2734
01d29f  8ED8               mov ds,ax
01d2a1  1E                 push ds
01d2a2  FC                 cld
01d2a3  8B4608             mov ax,[bp+0x8]
01d2a6  8ED8               mov ds,ax
01d2a8  8CD0               mov ax,ss
01d2aa  8EC0               mov es,ax
01d2ac  8B7606             mov si,[bp+0x6]
01d2af  8BFD               mov di,bp
01d2b1  81EF8A00           sub di,0x8a
01d2b5  8C4608             mov [bp+0x8],es
01d2b8  897E06             mov [bp+0x6],di
01d2bb  A4                 movsb
01d2bc  807CFF00           cmp byte [si-0x1],0x0
01d2c0  75F9               jnz 0x1d2bb
01d2c2  1F                 pop ds
01d2c3  1E                 push ds
01d2c4  8B5606             mov dx,[bp+0x6]
01d2c7  8B4608             mov ax,[bp+0x8]
01d2ca  8ED8               mov ds,ax
01d2cc  B000               mov al,0x0
01d2ce  B43D               mov ah,0x3d
01d2d0  CD21               int 0x21
01d2d2  1F                 pop ds
01d2d3  8946FC             mov [bp-0x4],ax
01d2d6  730B               jnc 0x1d2e3
01d2d8  C746FEFFFF         mov word [bp-0x2],0xffff
01d2dd  BAFFFF             mov dx,0xffff
01d2e0  E99600             jmp 0x1d379
01d2e3  BE523C             mov si,0x3c52
01d2e6  1E                 push ds
01d2e7  8B5EFC             mov bx,[bp-0x4]
01d2ea  B95400             mov cx,0x54
01d2ed  8BD6               mov dx,si
01d2ef  8CD8               mov ax,ds
01d2f1  8ED8               mov ds,ax
01d2f3  B43F               mov ah,0x3f
01d2f5  CD21               int 0x21
01d2f7  1F                 pop ds
01d2f8  3D5400             cmp ax,0x54
01d2fb  740A               jz 0x1d307
01d2fd  C746FE30F8         mov word [bp-0x2],0xf830
01d302  BAFFFF             mov dx,0xffff
01d305  EB67               jmp short 0xd36e
01d307  8B4424             mov ax,[si+0x24]
01d30a  8946FA             mov [bp-0x6],ax
01d30d  8B4426             mov ax,[si+0x26]
01d310  8946F8             mov [bp-0x8],ax
01d313  8B4452             mov ax,[si+0x52]
01d316  8946F6             mov [bp-0xa],ax
01d319  8B544A             mov dx,[si+0x4a]
01d31c  8B4448             mov ax,[si+0x48]
01d31f  8B5EFC             mov bx,[bp-0x4]
01d322  8BCA               mov cx,dx
01d324  8BD0               mov dx,ax
01d326  B000               mov al,0x0
01d328  B442               mov ah,0x42
01d32a  CD21               int 0x21
01d32c  1E                 push ds
01d32d  8B5EFC             mov bx,[bp-0x4]
01d330  B90202             mov cx,0x202
01d333  8BD6               mov dx,si
01d335  8CD8               mov ax,ds
01d337  8ED8               mov ds,ax
01d339  B43F               mov ah,0x3f
01d33b  CD21               int 0x21
01d33d  1F                 pop ds
01d33e  8B4EF8             mov cx,[bp-0x8]
01d341  2B4EFA             sub cx,[bp-0x6]
01d344  41                 inc cx
01d345  33D2               xor dx,dx
01d347  8B4402             mov ax,[si+0x2]
01d34a  2B04               sub ax,[si]
01d34c  8BD8               mov bx,ax
01d34e  D1E8               shr ax,1
01d350  D1E8               shr ax,1
01d352  D1E8               shr ax,1
01d354  83E307             and bx,byte +0x7
01d357  7401               jz 0x1d35a
01d359  40                 inc ax
01d35a  03D0               add dx,ax
01d35c  46                 inc si
01d35d  46                 inc si
01d35e  E2E7               loop 0xd347
01d360  8B46F6             mov ax,[bp-0xa]
01d363  F7E2               mul dx
01d365  055604             add ax,0x456
01d368  83D200             adc dx,byte +0x0
01d36b  8946FE             mov [bp-0x2],ax
01d36e  52                 push dx
01d36f  53                 push bx
01d370  8B5EFC             mov bx,[bp-0x4]
01d373  B43E               mov ah,0x3e
01d375  CD21               int 0x21
01d377  5B                 pop bx
01d378  5A                 pop dx
01d379  8B46FE             mov ax,[bp-0x2]
01d37c  5F                 pop di
01d37d  5E                 pop si
01d37e  07                 pop es
01d37f  1F                 pop ds
01d380  8BE5               mov sp,bp
01d382  5D                 pop bp
01d383  CA0400             retf 0x4
01d386  55                 push bp
01d387  8BEC               mov bp,sp
01d389  83EC02             sub sp,byte +0x2
01d38c  1E                 push ds
01d38d  06                 push es
01d38e  56                 push si
01d38f  57                 push di
01d390  B83427             mov ax,0x2734
01d393  8ED8               mov ds,ax
01d395  8B5E06             mov bx,[bp+0x6]
01d398  83FB00             cmp bx,byte +0x0
01d39b  740F               jz 0x1d3ac
01d39d  83FB01             cmp bx,byte +0x1
01d3a0  7423               jz 0x1d3c5
01d3a2  C746FEE8FF         mov word [bp-0x2],0xffe8
01d3a7  BAFFFF             mov dx,0xffff
01d3aa  EB28               jmp short 0xd3d4
01d3ac  B442               mov ah,0x42
01d3ae  CD67               int 0x67
01d3b0  0AE4               or ah,ah
01d3b2  740A               jz 0x1d3be
01d3b4  C746FEEAFF         mov word [bp-0x2],0xffea
01d3b9  BAFFFF             mov dx,0xffff
01d3bc  EB16               jmp short 0xd3d4
01d3be  B80040             mov ax,0x4000
01d3c1  F7E3               mul bx
01d3c3  EB0C               jmp short 0xd3d1
01d3c5  BBFFFF             mov bx,0xffff
01d3c8  B448               mov ah,0x48
01d3ca  CD21               int 0x21
01d3cc  B81000             mov ax,0x10
01d3cf  F7E3               mul bx
01d3d1  8946FE             mov [bp-0x2],ax
01d3d4  8B46FE             mov ax,[bp-0x2]
01d3d7  5F                 pop di
01d3d8  5E                 pop si
01d3d9  07                 pop es
01d3da  1F                 pop ds
01d3db  8BE5               mov sp,bp
01d3dd  5D                 pop bp
01d3de  CA0200             retf 0x2
01d3e1  55                 push bp
01d3e2  8BEC               mov bp,sp
01d3e4  83EC04             sub sp,byte +0x4
01d3e7  1E                 push ds
01d3e8  06                 push es
01d3e9  56                 push si
01d3ea  57                 push di
01d3eb  B83427             mov ax,0x2734
01d3ee  8ED8               mov ds,ax
01d3f0  8B5608             mov dx,[bp+0x8]
01d3f3  8B4606             mov ax,[bp+0x6]
01d3f6  8B5E0E             mov bx,[bp+0xe]
01d3f9  83FB00             cmp bx,byte +0x0
01d3fc  740D               jz 0x1d40b
01d3fe  83FB01             cmp bx,byte +0x1
01d401  7455               jz 0x1d458
01d403  C746FEE8FF         mov word [bp-0x2],0xffe8
01d408  E98600             jmp 0x1d491
01d40b  BB0040             mov bx,0x4000
01d40e  F7F3               div bx
01d410  0BD2               or dx,dx
01d412  7401               jz 0x1d415
01d414  40                 inc ax
01d415  8946FC             mov [bp-0x4],ax
01d418  B442               mov ah,0x42
01d41a  CD67               int 0x67
01d41c  0AE4               or ah,ah
01d41e  7407               jz 0x1d427
01d420  C746FEEAFF         mov word [bp-0x2],0xffea
01d425  EB6A               jmp short 0xd491
01d427  395EFC             cmp [bp-0x4],bx
01d42a  7607               jna 0x1d433
01d42c  C746FEE9FF         mov word [bp-0x2],0xffe9
01d431  EB5E               jmp short 0xd491
01d433  8B5EFC             mov bx,[bp-0x4]
01d436  B443               mov ah,0x43
01d438  CD67               int 0x67
01d43a  0AE4               or ah,ah
01d43c  7407               jz 0x1d445
01d43e  C746FEEAFF         mov word [bp-0x2],0xffea
01d443  EB4C               jmp short 0xd491
01d445  8B460C             mov ax,[bp+0xc]
01d448  8EC0               mov es,ax
01d44a  8B7E0A             mov di,[bp+0xa]
01d44d  268915             mov [es:di],dx
01d450  26C745020000       mov word [es:di+0x2],0x0
01d456  EB34               jmp short 0xd48c
01d458  83FA10             cmp dx,byte +0x10
01d45b  7207               jc 0x1d464
01d45d  C746FEE6FF         mov word [bp-0x2],0xffe6
01d462  EB2D               jmp short 0xd491
01d464  BB1000             mov bx,0x10
01d467  F7F3               div bx
01d469  40                 inc ax
01d46a  8BD8               mov bx,ax
01d46c  B448               mov ah,0x48
01d46e  CD21               int 0x21
01d470  7307               jnc 0x1d479
01d472  C746FEE6FF         mov word [bp-0x2],0xffe6
01d477  EB18               jmp short 0xd491
01d479  8BD0               mov dx,ax
01d47b  8B460C             mov ax,[bp+0xc]
01d47e  8EC0               mov es,ax
01d480  8B7E0A             mov di,[bp+0xa]
01d483  26C7050000         mov word [es:di],0x0
01d488  26895502           mov [es:di+0x2],dx
01d48c  C746FE0000         mov word [bp-0x2],0x0
01d491  8B46FE             mov ax,[bp-0x2]
01d494  5F                 pop di
01d495  5E                 pop si
01d496  07                 pop es
01d497  1F                 pop ds
01d498  8BE5               mov sp,bp
01d49a  5D                 pop bp
01d49b  CA0A00             retf 0xa
01d49e  55                 push bp
01d49f  8BEC               mov bp,sp
01d4a1  83EC02             sub sp,byte +0x2
01d4a4  1E                 push ds
01d4a5  06                 push es
01d4a6  56                 push si
01d4a7  57                 push di
01d4a8  B83427             mov ax,0x2734
01d4ab  8ED8               mov ds,ax
01d4ad  8B4608             mov ax,[bp+0x8]
01d4b0  3D0000             cmp ax,0x0
01d4b3  7402               jz 0x1d4b7
01d4b5  EB12               jmp short 0xd4c9
01d4b7  8B5606             mov dx,[bp+0x6]
01d4ba  B445               mov ah,0x45
01d4bc  CD67               int 0x67
01d4be  0AE4               or ah,ah
01d4c0  7419               jz 0x1d4db
01d4c2  C746FEEAFF         mov word [bp-0x2],0xffea
01d4c7  EB17               jmp short 0xd4e0
01d4c9  8B4608             mov ax,[bp+0x8]
01d4cc  8EC0               mov es,ax
01d4ce  B449               mov ah,0x49
01d4d0  CD21               int 0x21
01d4d2  7307               jnc 0x1d4db
01d4d4  C746FEE7FF         mov word [bp-0x2],0xffe7
01d4d9  EB05               jmp short 0xd4e0
01d4db  C746FE0000         mov word [bp-0x2],0x0
01d4e0  8B46FE             mov ax,[bp-0x2]
01d4e3  5F                 pop di
01d4e4  5E                 pop si
01d4e5  07                 pop es
01d4e6  1F                 pop ds
01d4e7  8BE5               mov sp,bp
01d4e9  5D                 pop bp
01d4ea  CA0400             retf 0x4
01d4ed  55                 push bp
01d4ee  8BEC               mov bp,sp
01d4f0  83EC08             sub sp,byte +0x8
01d4f3  1E                 push ds
01d4f4  06                 push es
01d4f5  56                 push si
01d4f6  57                 push di
01d4f7  B83427             mov ax,0x2734
01d4fa  8ED8               mov ds,ax
01d4fc  8B4608             mov ax,[bp+0x8]
01d4ff  3D0000             cmp ax,0x0
01d502  7402               jz 0x1d506
01d504  EB5D               jmp short 0xd563
01d506  8B5606             mov dx,[bp+0x6]
01d509  8956FC             mov [bp-0x4],dx
01d50c  B44C               mov ah,0x4c
01d50e  CD67               int 0x67
01d510  0AE4               or ah,ah
01d512  7407               jz 0x1d51b
01d514  C746FEEAFF         mov word [bp-0x2],0xffea
01d519  EB53               jmp short 0xd56e
01d51b  895EFA             mov [bp-0x6],bx
01d51e  33C0               xor ax,ax
01d520  8946F8             mov [bp-0x8],ax
01d523  8B4EFA             mov cx,[bp-0x6]
01d526  B8FFFF             mov ax,0xffff
01d529  83F904             cmp cx,byte +0x4
01d52c  7603               jna 0x1d531
01d52e  B90400             mov cx,0x4
01d531  8B56FC             mov dx,[bp-0x4]
01d534  8B5EF8             mov bx,[bp-0x8]
01d537  FF46F8             inc word [bp-0x8]
01d53a  40                 inc ax
01d53b  50                 push ax
01d53c  B444               mov ah,0x44
01d53e  CD67               int 0x67
01d540  0AE4               or ah,ah
01d542  58                 pop ax
01d543  E1EC               loope 0xd531
01d545  7407               jz 0x1d54e
01d547  C746FEEAFF         mov word [bp-0x2],0xffea
01d54c  EB20               jmp short 0xd56e
01d54e  B441               mov ah,0x41
01d550  CD67               int 0x67
01d552  0AE4               or ah,ah
01d554  7407               jz 0x1d55d
01d556  C746FEEAFF         mov word [bp-0x2],0xffea
01d55b  EB11               jmp short 0xd56e
01d55d  8BD3               mov dx,bx
01d55f  33DB               xor bx,bx
01d561  EB06               jmp short 0xd569
01d563  8B5608             mov dx,[bp+0x8]
01d566  8B5E06             mov bx,[bp+0x6]
01d569  C746FE0000         mov word [bp-0x2],0x0
01d56e  8B                 db 0x8b
01d56f  46                 inc si
