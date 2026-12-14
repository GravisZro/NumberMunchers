018570  8BE5               mov sp,bp
018572  5D                 pop bp
018573  CA0C00             retf 0xc
018576  55                 push bp
018577  8BEC               mov bp,sp
018579  81EC8600           sub sp,0x86
01857d  1E                 push ds
01857e  06                 push es
01857f  56                 push si
018580  57                 push di
018581  B83427             mov ax,0x2734
018584  8ED8               mov ds,ax
018586  1E                 push ds
018587  FC                 cld
018588  8B4612             mov ax,[bp+0x12]
01858b  8ED8               mov ds,ax
01858d  8CD0               mov ax,ss
01858f  8EC0               mov es,ax
018591  8B7610             mov si,[bp+0x10]
018594  8BFD               mov di,bp
018596  81EF8600           sub di,0x86
01859a  8C4612             mov [bp+0x12],es
01859d  897E10             mov [bp+0x10],di
0185a0  A4                 movsb
0185a1  807CFF00           cmp byte [si-0x1],0x0
0185a5  75F9               jnz 0x185a0
0185a7  1F                 pop ds
0185a8  1E                 push ds
0185a9  8B5610             mov dx,[bp+0x10]
0185ac  8B4612             mov ax,[bp+0x12]
0185af  8ED8               mov ds,ax
0185b1  B000               mov al,0x0
0185b3  B43D               mov ah,0x3d
0185b5  CD21               int 0x21
0185b7  1F                 pop ds
0185b8  8946FC             mov [bp-0x4],ax
0185bb  7308               jnc 0x185c5
0185bd  C746FEFFFF         mov word [bp-0x2],0xffff
0185c2  E9AC00             jmp 0x18671
0185c5  1E                 push ds
0185c6  FC                 cld
0185c7  8B460E             mov ax,[bp+0xe]
0185ca  8ED8               mov ds,ax
0185cc  8CD0               mov ax,ss
0185ce  8EC0               mov es,ax
0185d0  8B760C             mov si,[bp+0xc]
0185d3  8BFD               mov di,bp
0185d5  81EF8600           sub di,0x86
0185d9  8C460E             mov [bp+0xe],es
0185dc  897E0C             mov [bp+0xc],di
0185df  A4                 movsb
0185e0  807CFF00           cmp byte [si-0x1],0x0
0185e4  75F9               jnz 0x185df
0185e6  1F                 pop ds
0185e7  8B46FC             mov ax,[bp-0x4]
0185ea  50                 push ax
0185eb  8B460E             mov ax,[bp+0xe]
0185ee  50                 push ax
0185ef  8B460C             mov ax,[bp+0xc]
0185f2  50                 push ax
0185f3  8B460A             mov ax,[bp+0xa]
0185f6  50                 push ax
0185f7  8B4608             mov ax,[bp+0x8]
0185fa  50                 push ax
0185fb  9A0E015718         call 0x1857:0x10e
018600  3D0000             cmp ax,0x0
018603  7405               jz 0x1860a
018605  8946FE             mov [bp-0x2],ax
018608  EB60               jmp short 0x866a
01860a  B83427             mov ax,0x2734
01860d  8ED8               mov ds,ax
01860f  8B460A             mov ax,[bp+0xa]
018612  8EC0               mov es,ax
018614  8B7E08             mov di,[bp+0x8]
018617  268B4510           mov ax,[es:di+0x10]
01861b  0BC0               or ax,ax
01861d  750C               jnz 0x1862b
01861f  268B450E           mov ax,[es:di+0xe]
018623  8946FA             mov [bp-0x6],ax
018626  3B4606             cmp ax,[bp+0x6]
018629  7607               jna 0x18632
01862b  C746FEFEFF         mov word [bp-0x2],0xfffe
018630  EB38               jmp short 0x866a
018632  8B460A             mov ax,[bp+0xa]
018635  8EC0               mov es,ax
018637  8B7E08             mov di,[bp+0x8]
01863a  1E                 push ds
01863b  8B5EFC             mov bx,[bp-0x4]
01863e  8B4EFA             mov cx,[bp-0x6]
018641  8BD7               mov dx,di
018643  8CC0               mov ax,es
018645  8ED8               mov ds,ax
018647  B43F               mov ah,0x3f
018649  CD21               int 0x21
01864b  1F                 pop ds
01864c  3B46FA             cmp ax,[bp-0x6]
01864f  7407               jz 0x18658
018651  C746FEFDFF         mov word [bp-0x2],0xfffd
018656  EB12               jmp short 0x866a
018658  268A1D             mov bl,[es:di]
01865b  80FB0A             cmp bl,0xa
01865e  7407               jz 0x18667
018660  C746FEFBFF         mov word [bp-0x2],0xfffb
018665  EB03               jmp short 0x866a
018667  8946FE             mov [bp-0x2],ax
01866a  8B5EFC             mov bx,[bp-0x4]
01866d  B43E               mov ah,0x3e
01866f  CD21               int 0x21
018671  8B46FE             mov ax,[bp-0x2]
018674  5F                 pop di
018675  5E                 pop si
018676  07                 pop es
018677  1F                 pop ds
018678  8BE5               mov sp,bp
01867a  5D                 pop bp
01867b  CA0E00             retf 0xe
01867e  55                 push bp
01867f  8BEC               mov bp,sp
018681  81EC8200           sub sp,0x82
018685  1E                 push ds
018686  06                 push es
018687  56                 push si
018688  57                 push di
018689  B83427             mov ax,0x2734
01868c  8ED8               mov ds,ax
01868e  8B460C             mov ax,[bp+0xc]
018691  8ED8               mov ds,ax
018693  8B760A             mov si,[bp+0xa]
018696  8CD0               mov ax,ss
018698  8EC0               mov es,ax
01869a  8BFD               mov di,bp
01869c  81EF8200           sub di,0x82
0186a0  8CD0               mov ax,ss
0186a2  89460C             mov [bp+0xc],ax
0186a5  897E0A             mov [bp+0xa],di
0186a8  BB0000             mov bx,0x0
0186ab  8A04               mov al,[si]
0186ad  3C7A               cmp al,0x7a
0186af  7706               ja 0x186b7
0186b1  3C61               cmp al,0x61
0186b3  7202               jc 0x186b7
0186b5  24DF               and al,0xdf
0186b7  3C00               cmp al,0x0
0186b9  7416               jz 0x186d1
0186bb  3C2E               cmp al,0x2e
0186bd  750B               jnz 0x186ca
0186bf  83FB08             cmp bx,byte +0x8
0186c2  7406               jz 0x186ca
0186c4  26C60120           mov byte [es:bx+di],0x20
0186c8  EB04               jmp short 0x86ce
0186ca  268801             mov [es:bx+di],al
0186cd  46                 inc si
0186ce  43                 inc bx
0186cf  EBDA               jmp short 0x86ab
0186d1  B83427             mov ax,0x2734
0186d4  8ED8               mov ds,ax
0186d6  8B4608             mov ax,[bp+0x8]
0186d9  8EC0               mov es,ax
0186db  8B7E06             mov di,[bp+0x6]
0186de  1E                 push ds
0186df  8B5E0E             mov bx,[bp+0xe]
0186e2  B97A00             mov cx,0x7a
0186e5  8BD7               mov dx,di
0186e7  8CC0               mov ax,es
0186e9  8ED8               mov ds,ax
0186eb  B43F               mov ah,0x3f
0186ed  CD21               int 0x21
0186ef  1F                 pop ds
0186f0  3D7A00             cmp ax,0x7a
0186f3  7407               jz 0x186fc
0186f5  C746FEF4FF         mov word [bp-0x2],0xfff4
0186fa  EB65               jmp short 0x8761
0186fc  26803D70           cmp byte [es:di],0x70
018700  7407               jz 0x18709
018702  C746FEF4FF         mov word [bp-0x2],0xfff4
018707  EB58               jmp short 0x8761
018709  1E                 push ds
01870a  8B5E0E             mov bx,[bp+0xe]
01870d  B95400             mov cx,0x54
018710  8BD7               mov dx,di
018712  8CC0               mov ax,es
018714  8ED8               mov ds,ax
018716  B43F               mov ah,0x3f
018718  CD21               int 0x21
01871a  1F                 pop ds
01871b  3D5400             cmp ax,0x54
01871e  7407               jz 0x18727
018720  C746FEF2FF         mov word [bp-0x2],0xfff2
018725  EB3A               jmp short 0x8761
018727  26803D01           cmp byte [es:di],0x1
01872b  7407               jz 0x18734
01872d  C746FEF3FF         mov word [bp-0x2],0xfff3
018732  EB2D               jmp short 0x8761
018734  8B460C             mov ax,[bp+0xc]
018737  8ED8               mov ds,ax
018739  8B760A             mov si,[bp+0xa]
01873c  57                 push di
01873d  83C701             add di,byte +0x1
018740  FC                 cld
018741  B90C00             mov cx,0xc
018744  F3A6               repe cmpsb
018746  5F                 pop di
018747  E313               jcxz 0x1875c
018749  8B5E0E             mov bx,[bp+0xe]
01874c  268B4D10           mov cx,[es:di+0x10]
018750  268B550E           mov dx,[es:di+0xe]
018754  B001               mov al,0x1
018756  B442               mov ah,0x42
018758  CD21               int 0x21
01875a  EBAD               jmp short 0x8709
01875c  C746FE0000         mov word [bp-0x2],0x0
018761  8B46FE             mov ax,[bp-0x2]
018764  5F                 pop di
018765  5E                 pop si
018766  07                 pop es
018767  1F                 pop ds
018768  8BE5               mov sp,bp
01876a  5D                 pop bp
01876b  CA0A00             retf 0xa
01876e  55                 push bp
01876f  8BEC               mov bp,sp
018771  81EC8400           sub sp,0x84
018775  1E                 push ds
018776  06                 push es
018777  56                 push si
018778  57                 push di
018779  B83427             mov ax,0x2734
01877c  8ED8               mov ds,ax
01877e  1E                 push ds
01877f  FC                 cld
018780  8B4612             mov ax,[bp+0x12]
018783  8ED8               mov ds,ax
018785  8CD0               mov ax,ss
018787  8EC0               mov es,ax
018789  8B7610             mov si,[bp+0x10]
01878c  8BFD               mov di,bp
01878e  81EF8400           sub di,0x84
018792  8C4612             mov [bp+0x12],es
018795  897E10             mov [bp+0x10],di
018798  A4                 movsb
018799  807CFF00           cmp byte [si-0x1],0x0
01879d  75F9               jnz 0x18798
01879f  1F                 pop ds
0187a0  1E                 push ds
0187a1  8B5610             mov dx,[bp+0x10]
0187a4  8B4612             mov ax,[bp+0x12]
0187a7  8ED8               mov ds,ax
0187a9  B000               mov al,0x0
0187ab  B43D               mov ah,0x3d
0187ad  CD21               int 0x21
0187af  1F                 pop ds
0187b0  8946FC             mov [bp-0x4],ax
0187b3  7308               jnc 0x187bd
0187b5  C746FEFFFF         mov word [bp-0x2],0xffff
0187ba  E97001             jmp 0x1892d
0187bd  1E                 push ds
0187be  FC                 cld
0187bf  8B460E             mov ax,[bp+0xe]
0187c2  8ED8               mov ds,ax
0187c4  8CD0               mov ax,ss
0187c6  8EC0               mov es,ax
0187c8  8B760C             mov si,[bp+0xc]
0187cb  8BFD               mov di,bp
0187cd  81EF8400           sub di,0x84
0187d1  8C460E             mov [bp+0xe],es
0187d4  897E0C             mov [bp+0xc],di
0187d7  A4                 movsb
0187d8  807CFF00           cmp byte [si-0x1],0x0
0187dc  75F9               jnz 0x187d7
0187de  1F                 pop ds
0187df  B83427             mov ax,0x2734
0187e2  8EC0               mov es,ax
0187e4  BFD43B             mov di,0x3bd4
0187e7  8CD0               mov ax,ss
0187e9  8ED8               mov ds,ax
0187eb  8BF5               mov si,bp
0187ed  81EE8400           sub si,0x84
0187f1  8CC0               mov ax,es
0187f3  89460E             mov [bp+0xe],ax
0187f6  897E0C             mov [bp+0xc],di
0187f9  837E0601           cmp word [bp+0x6],byte +0x1
0187fd  7502               jnz 0x18801
0187ff  EB5B               jmp short 0x885c
018801  56                 push si
018802  8A04               mov al,[si]
018804  3C00               cmp al,0x0
018806  740F               jz 0x18817
018808  3C7A               cmp al,0x7a
01880a  7706               ja 0x18812
01880c  3C61               cmp al,0x61
01880e  7202               jc 0x18812
018810  24DF               and al,0xdf
018812  8804               mov [si],al
018814  46                 inc si
018815  EBEB               jmp short 0x8802
018817  5E                 pop si
018818  BB0000             mov bx,0x0
01881b  B90800             mov cx,0x8
01881e  8A04               mov al,[si]
018820  3C00               cmp al,0x0
018822  740E               jz 0x18832
018824  3C2E               cmp al,0x2e
018826  740A               jz 0x18832
018828  3C2A               cmp al,0x2a
01882a  750C               jnz 0x18838
01882c  26C6013F           mov byte [es:bx+di],0x3f
018830  EB0A               jmp short 0x883c
018832  26C60120           mov byte [es:bx+di],0x20
018836  EB04               jmp short 0x883c
018838  268801             mov [es:bx+di],al
01883b  46                 inc si
01883c  43                 inc bx
01883d  E2DF               loop 0x881e
01883f  83FB0C             cmp bx,byte +0xc
018842  7318               jnc 0x1885c
018844  26C6012E           mov byte [es:bx+di],0x2e
018848  43                 inc bx
018849  803C00             cmp byte [si],0x0
01884c  7409               jz 0x18857
01884e  803C2E             cmp byte [si],0x2e
018851  7403               jz 0x18856
018853  46                 inc si
018854  EBF3               jmp short 0x8849
018856  46                 inc si
018857  B90300             mov cx,0x3
01885a  EBC2               jmp short 0x881e
01885c  B83427             mov ax,0x2734
01885f  8ED8               mov ds,ax
018861  B83427             mov ax,0x2734
018864  8EC0               mov es,ax
018866  BF2E2E             mov di,0x2e2e
018869  1E                 push ds
01886a  8B5EFC             mov bx,[bp-0x4]
01886d  B97A00             mov cx,0x7a
018870  8BD7               mov dx,di
018872  8CC0               mov ax,es
018874  8ED8               mov ds,ax
018876  B43F               mov ah,0x3f
018878  CD21               int 0x21
01887a  1F                 pop ds
01887b  3D7A00             cmp ax,0x7a
01887e  7408               jz 0x18888
018880  C746FEF4FF         mov word [bp-0x2],0xfff4
018885  E99E00             jmp 0x18926
018888  26803D70           cmp byte [es:di],0x70
01888c  7408               jz 0x18896
01888e  C746FEF4FF         mov word [bp-0x2],0xfff4
018893  E99000             jmp 0x18926
018896  837E0601           cmp word [bp+0x6],byte +0x1
01889a  7511               jnz 0x188ad
01889c  8B5EFC             mov bx,[bp-0x4]
01889f  8B0ED03B           mov cx,[0x3bd0]
0188a3  8B16D23B           mov dx,[0x3bd2]
0188a7  B000               mov al,0x0
0188a9  B442               mov ah,0x42
0188ab  CD21               int 0x21
0188ad  8B460A             mov ax,[bp+0xa]
0188b0  8EC0               mov es,ax
0188b2  8B7E08             mov di,[bp+0x8]
0188b5  1E                 push ds
0188b6  8B5EFC             mov bx,[bp-0x4]
0188b9  B95400             mov cx,0x54
0188bc  8BD7               mov dx,di
0188be  8CC0               mov ax,es
0188c0  8ED8               mov ds,ax
0188c2  B43F               mov ah,0x3f
0188c4  CD21               int 0x21
0188c6  1F                 pop ds
0188c7  3D5400             cmp ax,0x54
0188ca  7407               jz 0x188d3
0188cc  C746FEF2FF         mov word [bp-0x2],0xfff2
0188d1  EB53               jmp short 0x8926
0188d3  26803D01           cmp byte [es:di],0x1
0188d7  7407               jz 0x188e0
0188d9  C746FEF3FF         mov word [bp-0x2],0xfff3
0188de  EB46               jmp short 0x8926
0188e0  8B460E             mov ax,[bp+0xe]
0188e3  8ED8               mov ds,ax
0188e5  8B760C             mov si,[bp+0xc]
0188e8  57                 push di
0188e9  83C701             add di,byte +0x1
0188ec  B90C00             mov cx,0xc
0188ef  BB0000             mov bx,0x0
0188f2  8A00               mov al,[bx+si]
0188f4  268A21             mov ah,[es:bx+di]
0188f7  43                 inc bx
0188f8  3C3F               cmp al,0x3f
0188fa  7502               jnz 0x188fe
0188fc  8AC4               mov al,ah
0188fe  3AC4               cmp al,ah
018900  E1F0               loope 0x88f2
018902  5F                 pop di
018903  51                 push cx
018904  8B5EFC             mov bx,[bp-0x4]
018907  268B4D10           mov cx,[es:di+0x10]
01890b  268B550E           mov dx,[es:di+0xe]
01890f  B001               mov al,0x1
018911  B442               mov ah,0x42
018913  CD21               int 0x21
018915  59                 pop cx
018916  E302               jcxz 0x1891a
018918  EB93               jmp short 0x88ad
01891a  8916D03B           mov [0x3bd0],dx
01891e  A3D23B             mov [0x3bd2],ax
018921  C746FE0000         mov word [bp-0x2],0x0
018926  8B5EFC             mov bx,[bp-0x4]
018929  B43E               mov ah,0x3e
01892b  CD21               int 0x21
01892d  8B46FE             mov ax,[bp-0x2]
