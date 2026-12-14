018f90  E55D               in ax,0x5d
018f92  CA0400             retf 0x4
018f95  00558B             add [di-0x75],dl
018f98  EC                 in al,dx
018f99  83EC02             sub sp,byte +0x2
018f9c  1E                 push ds
018f9d  06                 push es
018f9e  56                 push si
018f9f  57                 push di
018fa0  B83427             mov ax,0x2734
018fa3  8ED8               mov ds,ax
018fa5  8B460E             mov ax,[bp+0xe]
018fa8  50                 push ax
018fa9  9A9F01C916         call 0x16c9:0x19f
018fae  3D0000             cmp ax,0x0
018fb1  7308               jnc 0x18fbb
018fb3  C746FE19FC         mov word [bp-0x2],0xfc19
018fb8  E9B300             jmp 0x1906e
018fbb  8BF8               mov di,ax
018fbd  8BC2               mov ax,dx
018fbf  8EC0               mov es,ax
018fc1  268B5D22           mov bx,[es:di+0x22]
018fc5  8B460C             mov ax,[bp+0xc]
018fc8  8ED8               mov ds,ax
018fca  8B760A             mov si,[bp+0xa]
018fcd  8B4608             mov ax,[bp+0x8]
018fd0  8EC0               mov es,ax
018fd2  8B7E06             mov di,[bp+0x6]
018fd5  83FB01             cmp bx,byte +0x1
018fd8  741B               jz 0x18ff5
018fda  83FB02             cmp bx,byte +0x2
018fdd  7431               jz 0x19010
018fdf  83FB03             cmp bx,byte +0x3
018fe2  743C               jz 0x19020
018fe4  83FB04             cmp bx,byte +0x4
018fe7  7468               jz 0x19051
018fe9  83FB05             cmp bx,byte +0x5
018fec  747B               jz 0x19069
018fee  C746FEF7FF         mov word [bp-0x2],0xfff7
018ff3  EB79               jmp short 0x906e
018ff5  8A04               mov al,[si]
018ff7  B104               mov cl,0x4
018ff9  D2E8               shr al,cl
018ffb  268805             mov [es:di],al
018ffe  47                 inc di
018fff  8A4403             mov al,[si+0x3]
019002  B105               mov cl,0x5
019004  D2E8               shr al,cl
019006  268805             mov [es:di],al
019009  C746FE0000         mov word [bp-0x2],0x0
01900e  EB5E               jmp short 0x906e
019010  8A04               mov al,[si]
019012  B104               mov cl,0x4
019014  D2E8               shr al,cl
019016  268805             mov [es:di],al
019019  C746FE0000         mov word [bp-0x2],0x0
01901e  EB4E               jmp short 0x906e
019020  B91000             mov cx,0x10
019023  8A04               mov al,[si]
019025  2448               and al,0x48
019027  8AE0               mov ah,al
019029  46                 inc si
01902a  8A04               mov al,[si]
01902c  2448               and al,0x48
01902e  D0E8               shr al,1
019030  0AE0               or ah,al
019032  46                 inc si
019033  8A04               mov al,[si]
019035  2448               and al,0x48
019037  D0E8               shr al,1
019039  D0E8               shr al,1
01903b  0AE0               or ah,al
01903d  46                 inc si
01903e  D0EC               shr ah,1
019040  268825             mov [es:di],ah
019043  47                 inc di
019044  E2DD               loop 0x9023
019046  26C60500           mov byte [es:di],0x0
01904a  C746FE0000         mov word [bp-0x2],0x0
01904f  EB1D               jmp short 0x906e
019051  B93000             mov cx,0x30
019054  8A04               mov al,[si]
019056  D0E8               shr al,1
019058  D0E8               shr al,1
01905a  268805             mov [es:di],al
01905d  46                 inc si
01905e  47                 inc di
01905f  49                 dec cx
019060  75F2               jnz 0x19054
019062  C746FE0000         mov word [bp-0x2],0x0
019067  EB05               jmp short 0x906e
019069  B90003             mov cx,0x300
01906c  EBE6               jmp short 0x9054
01906e  8B46FE             mov ax,[bp-0x2]
019071  5F                 pop di
019072  5E                 pop si
019073  07                 pop es
019074  1F                 pop ds
019075  8BE5               mov sp,bp
019077  5D                 pop bp
019078  CA0A00             retf 0xa
01907b  55                 push bp
01907c  8BEC               mov bp,sp
01907e  83EC02             sub sp,byte +0x2
019081  1E                 push ds
019082  06                 push es
019083  56                 push si
019084  57                 push di
019085  B83427             mov ax,0x2734
019088  8ED8               mov ds,ax
01908a  8B460E             mov ax,[bp+0xe]
01908d  50                 push ax
01908e  9A9F01C916         call 0x16c9:0x19f
019093  3D0000             cmp ax,0x0
019096  7308               jnc 0x190a0
019098  C746FE19FC         mov word [bp-0x2],0xfc19
01909d  E9E600             jmp 0x19186
0190a0  8BF8               mov di,ax
0190a2  8BC2               mov ax,dx
0190a4  8EC0               mov es,ax
0190a6  268B5D22           mov bx,[es:di+0x22]
0190aa  8B460C             mov ax,[bp+0xc]
0190ad  8EC0               mov es,ax
0190af  8B7E0A             mov di,[bp+0xa]
0190b2  8B4608             mov ax,[bp+0x8]
0190b5  8ED8               mov ds,ax
0190b7  8B7606             mov si,[bp+0x6]
0190ba  83FB01             cmp bx,byte +0x1
0190bd  7422               jz 0x190e1
0190bf  83FB02             cmp bx,byte +0x2
0190c2  744C               jz 0x19110
0190c4  83FB03             cmp bx,byte +0x3
0190c7  7461               jz 0x1912a
0190c9  83FB04             cmp bx,byte +0x4
0190cc  7503               jnz 0x190d1
0190ce  E99800             jmp 0x19169
0190d1  83FB05             cmp bx,byte +0x5
0190d4  7503               jnz 0x190d9
0190d6  E9A800             jmp 0x19181
0190d9  C746FEF7FF         mov word [bp-0x2],0xfff7
0190de  E9A500             jmp 0x19186
0190e1  8A04               mov al,[si]
0190e3  B104               mov cl,0x4
0190e5  D2E0               shl al,cl
0190e7  268805             mov [es:di],al
0190ea  26C6450100         mov byte [es:di+0x1],0x0
0190ef  26C6450200         mov byte [es:di+0x2],0x0
0190f4  8A4401             mov al,[si+0x1]
0190f7  B105               mov cl,0x5
0190f9  D2E0               shl al,cl
0190fb  26884503           mov [es:di+0x3],al
0190ff  26C6450400         mov byte [es:di+0x4],0x0
019104  26C6450500         mov byte [es:di+0x5],0x0
019109  C746FE0000         mov word [bp-0x2],0x0
01910e  EB76               jmp short 0x9186
019110  8A04               mov al,[si]
019112  B104               mov cl,0x4
019114  D2E0               shl al,cl
019116  268805             mov [es:di],al
019119  26C6450100         mov byte [es:di+0x1],0x0
01911e  26C6450200         mov byte [es:di+0x2],0x0
019123  C746FE0000         mov word [bp-0x2],0x0
019128  EB5C               jmp short 0x9186
01912a  B91000             mov cx,0x10
01912d  8A24               mov ah,[si]
01912f  51                 push cx
019130  B90300             mov cx,0x3
019133  D0E4               shl ah,1
019135  8AC4               mov al,ah
019137  2448               and al,0x48
019139  3C00               cmp al,0x0
01913b  7506               jnz 0x19143
01913d  26C60500           mov byte [es:di],0x0
019141  EB18               jmp short 0x915b
019143  3C40               cmp al,0x40
019145  7506               jnz 0x1914d
019147  26C60555           mov byte [es:di],0x55
01914b  EB0E               jmp short 0x915b
01914d  3C08               cmp al,0x8
01914f  7506               jnz 0x19157
019151  26C605AA           mov byte [es:di],0xaa
019155  EB04               jmp short 0x915b
019157  26C605FF           mov byte [es:di],0xff
01915b  47                 inc di
01915c  E2D5               loop 0x9133
01915e  59                 pop cx
01915f  46                 inc si
019160  E2CB               loop 0x912d
019162  C746FE0000         mov word [bp-0x2],0x0
019167  EB1D               jmp short 0x9186
019169  B93000             mov cx,0x30
01916c  8A04               mov al,[si]
01916e  D0E0               shl al,1
019170  D0E0               shl al,1
019172  268805             mov [es:di],al
019175  46                 inc si
019176  47                 inc di
019177  49                 dec cx
019178  75F2               jnz 0x1916c
01917a  C746FE0000         mov word [bp-0x2],0x0
01917f  EB05               jmp short 0x9186
019181  B90003             mov cx,0x300
019184  EBE6               jmp short 0x916c
019186  8B46FE             mov ax,[bp-0x2]
019189  5F                 pop di
01918a  5E                 pop si
01918b  07                 pop es
01918c  1F                 pop ds
01918d  8BE5               mov sp,bp
01918f  5D                 pop bp
019190  CA0A00             retf 0xa
019193  55                 push bp
019194  8BEC               mov bp,sp
019196  83EC02             sub sp,byte +0x2
019199  1E                 push ds
01919a  06                 push es
01919b  56                 push si
01919c  57                 push di
01919d  B83427             mov ax,0x2734
0191a0  8ED8               mov ds,ax
0191a2  9ADE00C916         call 0x16c9:0xde
0191a7  3D0000             cmp ax,0x0
0191aa  7D06               jnl 0x191b2
0191ac  8946FE             mov [bp-0x2],ax
0191af  E90801             jmp 0x192ba
0191b2  50                 push ax
0191b3  9A9F01C916         call 0x16c9:0x19f
0191b8  3D0000             cmp ax,0x0
0191bb  7308               jnc 0x191c5
0191bd  C746FE19FC         mov word [bp-0x2],0xfc19
0191c2  E9F500             jmp 0x192ba
0191c5  8BF8               mov di,ax
0191c7  8BC2               mov ax,dx
0191c9  8EC0               mov es,ax
0191cb  268B5D22           mov bx,[es:di+0x22]
0191cf  8B4608             mov ax,[bp+0x8]
0191d2  8ED8               mov ds,ax
0191d4  8B7606             mov si,[bp+0x6]
0191d7  83FB01             cmp bx,byte +0x1
0191da  741F               jz 0x191fb
0191dc  83FB02             cmp bx,byte +0x2
0191df  741A               jz 0x191fb
0191e1  83FB03             cmp bx,byte +0x3
0191e4  746C               jz 0x19252
0191e6  83FB04             cmp bx,byte +0x4
0191e9  747C               jz 0x19267
0191eb  83FB05             cmp bx,byte +0x5
0191ee  7503               jnz 0x191f3
0191f0  E9AE00             jmp 0x192a1
0191f3  C746FEF7FF         mov word [bp-0x2],0xfff7
0191f8  E9BF00             jmp 0x192ba
0191fb  8A34               mov dh,[si]
0191fd  8A4401             mov al,[si+0x1]
019200  3C04               cmp al,0x4
019202  7C02               jl 0x19206
019204  2C04               sub al,0x4
019206  3C00               cmp al,0x0
019208  7504               jnz 0x1920e
01920a  B200               mov dl,0x0
01920c  EB18               jmp short 0x9226
01920e  3C01               cmp al,0x1
019210  7507               jnz 0x19219
019212  B200               mov dl,0x0
019214  80CE10             or dh,0x10
019217  EB0D               jmp short 0x9226
019219  3C02               cmp al,0x2
01921b  7504               jnz 0x19221
01921d  B201               mov dl,0x1
01921f  EB05               jmp short 0x9226
019221  B201               mov dl,0x1
019223  80CE10             or dh,0x10
019226  B701               mov bh,0x1
019228  8ADA               mov bl,dl
01922a  55                 push bp
01922b  B40B               mov ah,0xb
01922d  CD10               int 0x10
01922f  5D                 pop bp
019230  B700               mov bh,0x0
019232  8ADE               mov bl,dh
019234  55                 push bp
019235  B40B               mov ah,0xb
019237  CD10               int 0x10
019239  5D                 pop bp
01923a  C746FE0000         mov word [bp-0x2],0x0
01923f  EB79               jmp short 0x92ba
019241  8A1C               mov bl,[si]
019243  B700               mov bh,0x0
019245  55                 push bp
019246  B40B               mov ah,0xb
019248  CD10               int 0x10
01924a  5D                 pop bp
01924b  C746FE0000         mov word [bp-0x2],0x0
019250  EB68               jmp short 0x92ba
019252  8CD8               mov ax,ds
019254  8EC0               mov es,ax
019256  8BD6               mov dx,si
019258  B002               mov al,0x2
01925a  55                 push bp
01925b  B410               mov ah,0x10
01925d  CD10               int 0x10
01925f  5D                 pop bp
019260  C746FE0000         mov word [bp-0x2],0x0
019265  EB53               jmp short 0x92ba
019267  BB0F00             mov bx,0xf
01926a  8CD8               mov ax,ds
01926c  8EC0               mov es,ax
01926e  8BFE               mov di,si
019270  83C71E             add di,byte +0x1e
019273  268A31             mov dh,[es:bx+di]
019276  268A6901           mov ch,[es:bx+di+0x1]
01927a  268A4902           mov cl,[es:bx+di+0x2]
01927e  53                 push bx
01927f  B007               mov al,0x7
019281  55                 push bp
019282  B410               mov ah,0x10
019284  CD10               int 0x10
019286  5D                 pop bp
019287  8ADF               mov bl,bh
019289  32FF               xor bh,bh
01928b  B010               mov al,0x10
01928d  55                 push bp
01928e  B410               mov ah,0x10
019290  CD10               int 0x10
019292  5D                 pop bp
019293  5B                 pop bx
019294  83EF02             sub di,byte +0x2
019297  4B                 dec bx
019298  79D9               jns 0x19273
01929a  C746FE0000         mov word [bp-0x2],0x0
01929f  EB19               jmp short 0x92ba
0192a1  8CD8               mov ax,ds
0192a3  8EC0               mov es,ax
0192a5  8BD6               mov dx,si
0192a7  B90001             mov cx,0x100
0192aa  BB0000             mov bx,0x0
0192ad  B012               mov al,0x12
0192af  55                 push bp
0192b0  B410               mov ah,0x10
0192b2  CD10               int 0x10
0192b4  5D                 pop bp
0192b5  C746FE0000         mov word [bp-0x2],0x0
0192ba  8B46FE             mov ax,[bp-0x2]
0192bd  5F                 pop di
0192be  5E                 pop si
0192bf  07                 pop es
0192c0  1F                 pop ds
0192c1  8BE5               mov sp,bp
0192c3  5D                 pop bp
0192c4  CA0400             retf 0x4
0192c7  55                 push bp
0192c8  8BEC               mov bp,sp
0192ca  83EC04             sub sp,byte +0x4
0192cd  1E                 push ds
0192ce  06                 push es
0192cf  56                 push si
0192d0  57                 push di
0192d1  B83427             mov ax,0x2734
0192d4  8ED8               mov ds,ax
0192d6  9ADE00C916         call 0x16c9:0xde
0192db  3D0000             cmp ax,0x0
0192de  7D06               jnl 0x192e6
0192e0  8946FE             mov [bp-0x2],ax
0192e3  E9FE00             jmp 0x193e4
0192e6  50                 push ax
0192e7  9A9F01C916         call 0x16c9:0x19f
0192ec  3D0000             cmp ax,0x0
0192ef  7308               jnc 0x192f9
0192f1  C746FE19FC         mov word [bp-0x2],0xfc19
0192f6  E9EB00             jmp 0x193e4
0192f9  8BF8               mov di,ax
0192fb  8BC2               mov ax,dx
0192fd  8EC0               mov es,ax
0192ff  268B5D22           mov bx,[es:di+0x22]
019303  8B4608             mov ax,[bp+0x8]
019306  8EC0               mov es,ax
019308  8B7E06             mov di,[bp+0x6]
01930b  B84000             mov ax,0x40
01930e  8ED8               mov ds,ax
019310  BE6600             mov si,0x66
019313  83FB01             cmp bx,byte +0x1
019316  741F               jz 0x19337
019318  83FB02             cmp bx,byte +0x2
01931b  741A               jz 0x19337
01931d  83FB03             cmp bx,byte +0x3
019320  7441               jz 0x19363
019322  83FB04             cmp bx,byte +0x4
019325  745D               jz 0x19384
019327  83FB05             cmp bx,byte +0x5
01932a  7503               jnz 0x1932f
01932c  E9A000             jmp 0x193cf
01932f  C746FEF7FF         mov word [bp-0x2],0xfff7
019334  E9AD00             jmp 0x193e4
019337  8A1C               mov bl,[si]
019339  8AFB               mov bh,bl
01933b  80E30F             and bl,0xf
01933e  26881D             mov [es:di],bl
019341  8ADF               mov bl,bh
019343  80E320             and bl,0x20
019346  B104               mov cl,0x4
019348  D2EB               shr bl,cl
01934a  8AD3               mov dl,bl
01934c  8ADF               mov bl,bh
01934e  80E310             and bl,0x10
019351  B104               mov cl,0x4
019353  D2EB               shr bl,cl
019355  02DA               add bl,dl
019357  26885D01           mov [es:di+0x1],bl
01935b  C746FE0000         mov word [bp-0x2],0x0
019360  E98100             jmp 0x193e4
019363  B80000             mov ax,0x0
019366  B90800             mov cx,0x8
019369  268905             mov [es:di],ax
01936c  40                 inc ax
01936d  47                 inc di
01936e  E2F9               loop 0x9369
019370  B83800             mov ax,0x38
019373  B90800             mov cx,0x8
019376  268905             mov [es:di],ax
019379  40                 inc ax
01937a  47                 inc di
01937b  E2F9               loop 0x9376
01937d  C746FE0000         mov word [bp-0x2],0x0
019382  EB60               jmp short 0x93e4
019384  B01A               mov al,0x1a
019386  55                 push bp
019387  B410               mov ah,0x10
019389  CD10               int 0x10
01938b  5D                 pop bp
01938c  B104               mov cl,0x4
01938e  80FB01             cmp bl,0x1
019391  7402               jz 0x19395
019393  B106               mov cl,0x6
019395  8ADF               mov bl,bh
019397  32FF               xor bh,bh
019399  D3EB               shr bx,cl
01939b  895EFC             mov [bp-0x4],bx
01939e  BB0000             mov bx,0x0
0193a1  53                 push bx
0193a2  B007               mov al,0x7
0193a4  55                 push bp
0193a5  B410               mov ah,0x10
0193a7  CD10               int 0x10
0193a9  5D                 pop bp
0193aa  8ADF               mov bl,bh
0193ac  32FF               xor bh,bh
0193ae  0B5EFC             or bx,[bp-0x4]
0193b1  8BD7               mov dx,di
0193b3  B90100             mov cx,0x1
0193b6  B017               mov al,0x17
0193b8  55                 push bp
0193b9  B410               mov ah,0x10
0193bb  CD10               int 0x10
0193bd  5D                 pop bp
0193be  83C703             add di,byte +0x3
0193c1  5B                 pop bx
0193c2  43                 inc bx
0193c3  83FB10             cmp bx,byte +0x10
0193c6  72D9               jc 0x193a1
0193c8  C746FE0000         mov word [bp-0x2],0x0
0193cd  EB15               jmp short 0x93e4
0193cf  8BD7               mov dx,di
0193d1  B90001             mov cx,0x100
0193d4  BB0000             mov bx,0x0
0193d7  B017               mov al,0x17
0193d9  55                 push bp
0193da  B410               mov ah,0x10
0193dc  CD10               int 0x10
0193de  5D                 pop bp
0193df  C746FE0000         mov word [bp-0x2],0x0
0193e4  8B46FE             mov ax,[bp-0x2]
0193e7  5F                 pop di
0193e8  5E                 pop si
0193e9  07                 pop es
0193ea  1F                 pop ds
0193eb  8BE5               mov sp,bp
0193ed  5D                 pop bp
0193ee  CA0400             retf 0x4
0193f1  55                 push bp
0193f2  8BEC               mov bp,sp
0193f4  83EC02             sub sp,byte +0x2
0193f7  1E                 push ds
0193f8  06                 push es
0193f9  56                 push si
0193fa  57                 push di
0193fb  B83427             mov ax,0x2734
0193fe  8ED8               mov ds,ax
019400  8B4610             mov ax,[bp+0x10]
019403  50                 push ax
019404  9A9F01C916         call 0x16c9:0x19f
019409  3D0000             cmp ax,0x0
01940c  7307               jnc 0x19415
01940e  C746FE19FC         mov word [bp-0x2],0xfc19
019413  EB74               jmp short 0x9489
019415  8BF8               mov di,ax
019417  8BC2               mov ax,dx
019419  8EC0               mov es,ax
01941b  268B5D22           mov bx,[es:di+0x22]
01941f  83FB05             cmp bx,byte +0x5
019422  7544               jnz 0x19468
019424  8B460E             mov ax,[bp+0xe]
019427  8ED8               mov ds,ax
019429  8B760C             mov si,[bp+0xc]
01942c  807C0105           cmp byte [si+0x1],0x5
019430  7407               jz 0x19439
019432  C746FEF6FF         mov word [bp-0x2],0xfff6
019437  EB50               jmp short 0x9489
019439  8B5E0A             mov bx,[bp+0xa]
01943c  81EB0003           sub bx,0x300
019440  8A40FF             mov al,[bx+si-0x1]
019443  3C0A               cmp al,0xa
019445  740B               jz 0x19452
019447  3C0C               cmp al,0xc
019449  741D               jz 0x19468
01944b  C746FEF7FF         mov word [bp-0x2],0xfff7
019450  EB37               jmp short 0x9489
019452  8B4608             mov ax,[bp+0x8]
019455  8EC0               mov es,ax
019457  8B7E06             mov di,[bp+0x6]
01945a  03F3               add si,bx
01945c  B90003             mov cx,0x300
01945f  F3A4               rep movsb
019461  C746FE0000         mov word [bp-0x2],0x0
019466  EB21               jmp short 0x9489
019468  8B4610             mov ax,[bp+0x10]
01946b  50                 push ax
01946c  8B460E             mov ax,[bp+0xe]
01946f  50                 push ax
019470  8B460C             mov ax,[bp+0xc]
019473  051000             add ax,0x10
019476  50                 push ax
019477  8B4608             mov ax,[bp+0x8]
01947a  50                 push ax
01947b  8B4606             mov ax,[bp+0x6]
01947e  50                 push ax
01947f  9A0600F918         call 0x18f9:0x6
019484  C746FE0000         mov word [bp-0x2],0x0
019489  8B46FE             mov ax,[bp-0x2]
01948c  5F                 pop di
01948d  5E                 pop si
01948e  07                 pop es
01948f  1F                 pop ds
019490  8BE5               mov sp,bp
019492  5D                 pop bp
019493  CA0C00             retf 0xc
019496  55                 push bp
019497  8BEC               mov bp,sp
019499  83EC02             sub sp,byte +0x2
01949c  1E                 push ds
01949d  06                 push es
01949e  56                 push si
01949f  57                 push di
0194a0  B83427             mov ax,0x2734
0194a3  8ED8               mov ds,ax
0194a5  8B4610             mov ax,[bp+0x10]
0194a8  50                 push ax
0194a9  9A9F01C916         call 0x16c9:0x19f
0194ae  3D0000             cmp ax,0x0
0194b1  7307               jnc 0x194ba
0194b3  C746FE19FC         mov word [bp-0x2],0xfc19
0194b8  EB65               jmp short 0x951f
0194ba  8BF8               mov di,ax
0194bc  8BC2               mov ax,dx
0194be  8EC0               mov es,ax
0194c0  268B5D22           mov bx,[es:di+0x22]
0194c4  83FB05             cmp bx,byte +0x5
0194c7  7535               jnz 0x194fe
0194c9  8B460E             mov ax,[bp+0xe]
0194cc  8EC0               mov es,ax
0194ce  8B7E0C             mov di,[bp+0xc]
0194d1  26807D0105         cmp byte [es:di+0x1],0x5
0194d6  7407               jz 0x194df
0194d8  C746FEF6FF         mov word [bp-0x2],0xfff6
0194dd  EB40               jmp short 0x951f
0194df  8B5E0A             mov bx,[bp+0xa]
0194e2  81EB0003           sub bx,0x300
0194e6  268A41FF           mov al,[es:bx+di-0x1]
0194ea  3C0A               cmp al,0xa
0194ec  740B               jz 0x194f9
0194ee  3C0C               cmp al,0xc
0194f0  740C               jz 0x194fe
0194f2  C746FEF7FF         mov word [bp-0x2],0xfff7
0194f7  EB26               jmp short 0x951f
0194f9  26C641FF0C         mov byte [es:bx+di-0x1],0xc
0194fe  8B4610             mov ax,[bp+0x10]
019501  50                 push ax
019502  8B460E             mov ax,[bp+0xe]
019505  50                 push ax
019506  8B460C             mov ax,[bp+0xc]
019509  051000             add ax,0x10
01950c  50                 push ax
01950d  8B4608             mov ax,[bp+0x8]
019510  50                 push ax
019511  8B4606             mov ax,[bp+0x6]
019514  50                 push ax
019515  9AEB00F918         call 0x18f9:0xeb
01951a  C746FE0000         mov word [bp-0x2],0x0
01951f  8B46FE             mov ax,[bp-0x2]
019522  5F                 pop di
019523  5E                 pop si
019524  07                 pop es
019525  1F                 pop ds
019526  8BE5               mov sp,bp
019528  5D                 pop bp
019529  CA0C00             retf 0xc
01952c  55                 push bp
01952d  8BEC               mov bp,sp
01952f  81EC8600           sub sp,0x86
019533  1E                 push ds
019534  06                 push es
019535  56                 push si
019536  57                 push di
019537  B83427             mov ax,0x2734
01953a  8ED8               mov ds,ax
01953c  1E                 push ds
01953d  FC                 cld
01953e  8B460C             mov ax,[bp+0xc]
019541  8ED8               mov ds,ax
019543  8CD0               mov ax,ss
019545  8EC0               mov es,ax
019547  8B760A             mov si,[bp+0xa]
01954a  8BFD               mov di,bp
01954c  81EF8600           sub di,0x86
019550  8C460C             mov [bp+0xc],es
019553  897E0A             mov [bp+0xa],di
019556  A4                 movsb
019557  807CFF00           cmp byte [si-0x1],0x0
01955b  75F9               jnz 0x19556
01955d  1F                 pop ds
01955e  1E                 push ds
01955f  8B560A             mov dx,[bp+0xa]
019562  8B460C             mov ax,[bp+0xc]
019565  8ED8               mov ds,ax
019567  B000               mov al,0x0
019569  B43D               mov ah,0x3d
01956b  CD21               int 0x21
01956d  1F                 pop ds
01956e  8946FC             mov [bp-0x4],ax
019571  7308               jnc 0x1957b
019573  C746FEFFFF         mov word [bp-0x2],0xffff
019578  E93D01             jmp 0x196b8
01957b  8B460E             mov ax,[bp+0xe]
01957e  50                 push ax
01957f  9A9F01C916         call 0x16c9:0x19f
019584  3D0000             cmp ax,0x0
019587  7308               jnc 0x19591
019589  C746FE19FC         mov word [bp-0x2],0xfc19
01958e  E92701             jmp 0x196b8
019591  8BF8               mov di,ax
019593  8BC2               mov ax,dx
019595  8EC0               mov es,ax
019597  268B5D22           mov bx,[es:di+0x22]
01959b  83FB05             cmp bx,byte +0x5
01959e  7403               jz 0x195a3
0195a0  E9BF00             jmp 0x19662
0195a3  B83427             mov ax,0x2734
0195a6  8ED8               mov ds,ax
0195a8  BEC42E             mov si,0x2ec4
0195ab  8B4608             mov ax,[bp+0x8]
0195ae  8EC0               mov es,ax
0195b0  8B7E06             mov di,[bp+0x6]
0195b3  1E                 push ds
0195b4  8B5EFC             mov bx,[bp-0x4]
0195b7  B90A00             mov cx,0xa
0195ba  8BD6               mov dx,si
0195bc  8CD8               mov ax,ds
0195be  8ED8               mov ds,ax
0195c0  B43F               mov ah,0x3f
0195c2  CD21               int 0x21
0195c4  1F                 pop ds
0195c5  807C0105           cmp byte [si+0x1],0x5
0195c9  7408               jz 0x195d3
0195cb  C746FEF6FF         mov word [bp-0x2],0xfff6
0195d0  E9DE00             jmp 0x196b1
0195d3  8B5EFC             mov bx,[bp-0x4]
0195d6  2BC9               sub cx,cx
0195d8  2BD2               sub dx,dx
0195da  B002               mov al,0x2
0195dc  B442               mov ah,0x42
0195de  CD21               int 0x21
0195e0  52                 push dx
0195e1  50                 push ax
0195e2  B000               mov al,0x0
0195e4  B442               mov ah,0x42
0195e6  CD21               int 0x21
0195e8  58                 pop ax
0195e9  5A                 pop dx
0195ea  8B5EFC             mov bx,[bp-0x4]
0195ed  8BCA               mov cx,dx
0195ef  8BD0               mov dx,ax
0195f1  B000               mov al,0x0
0195f3  B442               mov ah,0x42
0195f5  CD21               int 0x21
0195f7  8B5EFC             mov bx,[bp-0x4]
0195fa  B9FFFF             mov cx,0xffff
0195fd  BAFFFC             mov dx,0xfcff
019600  B001               mov al,0x1
019602  B442               mov ah,0x42
019604  CD21               int 0x21
019606  1E                 push ds
019607  8B5EFC             mov bx,[bp-0x4]
01960a  B90100             mov cx,0x1
01960d  8BD6               mov dx,si
01960f  8CD8               mov ax,ds
019611  8ED8               mov ds,ax
019613  B43F               mov ah,0x3f
019615  CD21               int 0x21
019617  1F                 pop ds
019618  8A1C               mov bl,[si]
01961a  895EFA             mov [bp-0x6],bx
01961d  80FB0A             cmp bl,0xa
019620  740D               jz 0x1962f
019622  80FB0C             cmp bl,0xc
019625  7408               jz 0x1962f
019627  C746FEF7FF         mov word [bp-0x2],0xfff7
01962c  E98200             jmp 0x196b1
01962f  1E                 push ds
019630  8B5EFC             mov bx,[bp-0x4]
019633  B90003             mov cx,0x300
019636  8BD7               mov dx,di
019638  8CC0               mov ax,es
01963a  8ED8               mov ds,ax
01963c  B43F               mov ah,0x3f
01963e  CD21               int 0x21
019640  1F                 pop ds
019641  3D0003             cmp ax,0x300
019644  7407               jz 0x1964d
019646  C746FEFDFF         mov word [bp-0x2],0xfffd
01964b  EB64               jmp short 0x96b1
01964d  8CC0               mov ax,es
01964f  8ED8               mov ds,ax
019651  8BF7               mov si,di
019653  8B5EFA             mov bx,[bp-0x6]
019656  80FB0C             cmp bl,0xc
019659  7444               jz 0x1969f
01965b  C746FE0000         mov word [bp-0x2],0x0
019660  EB4F               jmp short 0x96b1
019662  B83427             mov ax,0x2734
019665  8ED8               mov ds,ax
019667  BEC42E             mov si,0x2ec4
01966a  8B4608             mov ax,[bp+0x8]
01966d  8EC0               mov es,ax
01966f  8B7E06             mov di,[bp+0x6]
019672  8B5EFC             mov bx,[bp-0x4]
019675  B90000             mov cx,0x0
019678  BA1000             mov dx,0x10
01967b  B000               mov al,0x0
01967d  B442               mov ah,0x42
01967f  CD21               int 0x21
019681  1E                 push ds
019682  8B5EFC             mov bx,[bp-0x4]
019685  B93000             mov cx,0x30
019688  8BD6               mov dx,si
01968a  8CD8               mov ax,ds
01968c  8ED8               mov ds,ax
01968e  B43F               mov ah,0x3f
019690  CD21               int 0x21
019692  1F                 pop ds
019693  3D3000             cmp ax,0x30
019696  7407               jz 0x1969f
019698  C746FEFDFF         mov word [bp-0x2],0xfffd
01969d  EB12               jmp short 0x96b1
01969f  8B460E             mov ax,[bp+0xe]
0196a2  50                 push ax
0196a3  1E                 push ds
0196a4  56                 push si
0196a5  06                 push es
0196a6  57                 push di
0196a7  9A0600F918         call 0x18f9:0x6
0196ac  C746FE0000         mov word [bp-0x2],0x0
0196b1  8B5EFC             mov bx,[bp-0x4]
0196b4  B43E               mov ah,0x3e
0196b6  CD21               int 0x21
0196b8  8B46FE             mov ax,[bp-0x2]
0196bb  5F                 pop di
0196bc  5E                 pop si
0196bd  07                 pop es
0196be  1F                 pop ds
0196bf  8BE5               mov sp,bp
0196c1  5D                 pop bp
0196c2  CA0A00             retf 0xa
0196c5  55                 push bp
0196c6  8BEC               mov bp,sp
0196c8  81EC8600           sub sp,0x86
0196cc  1E                 push ds
0196cd  06                 push es
0196ce  56                 push si
0196cf  57                 push di
0196d0  B83427             mov ax,0x2734
0196d3  8ED8               mov ds,ax
0196d5  1E                 push ds
0196d6  FC                 cld
0196d7  8B460C             mov ax,[bp+0xc]
0196da  8ED8               mov ds,ax
0196dc  8CD0               mov ax,ss
0196de  8EC0               mov es,ax
0196e0  8B760A             mov si,[bp+0xa]
0196e3  8BFD               mov di,bp
0196e5  81EF8600           sub di,0x86
0196e9  8C460C             mov [bp+0xc],es
0196ec  897E0A             mov [bp+0xa],di
0196ef  A4                 movsb
0196f0  807CFF00           cmp byte [si-0x1],0x0
0196f4  75F9               jnz 0x196ef
0196f6  1F                 pop ds
0196f7  1E                 push ds
0196f8  8B560A             mov dx,[bp+0xa]
0196fb  8B460C             mov ax,[bp+0xc]
0196fe  8ED8               mov ds,ax
019700  B002               mov al,0x2
019702  B43D               mov ah,0x3d
019704  CD21               int 0x21
019706  1F                 pop ds
019707  8946FC             mov [bp-0x4],ax
01970a  7308               jnc 0x19714
01970c  C746FEFFFF         mov word [bp-0x2],0xffff
019711  E98201             jmp 0x19896
019714  8B460E             mov ax,[bp+0xe]
019717  50                 push ax
019718  9A9F01C916         call 0x16c9:0x19f
01971d  3D0000             cmp ax,0x0
019720  7307               jnc 0x19729
019722  C746FE19FC         mov word [bp-0x2],0xfc19
019727  EB8F               jmp short 0x96b8
019729  8BF8               mov di,ax
01972b  8BC2               mov ax,dx
01972d  8EC0               mov es,ax
01972f  268B5D22           mov bx,[es:di+0x22]
019733  83FB05             cmp bx,byte +0x5
019736  7417               jz 0x1974f
019738  8B5EFC             mov bx,[bp-0x4]
01973b  B90000             mov cx,0x0
01973e  BA1000             mov dx,0x10
019741  B000               mov al,0x0
019743  B442               mov ah,0x42
019745  CD21               int 0x21
019747  C746FA3000         mov word [bp-0x6],0x30
01974c  E90E01             jmp 0x1985d
01974f  C746FA0003         mov word [bp-0x6],0x300
019754  B83427             mov ax,0x2734
019757  8EC0               mov es,ax
019759  BFC42E             mov di,0x2ec4
01975c  8B4608             mov ax,[bp+0x8]
01975f  8ED8               mov ds,ax
019761  8B7606             mov si,[bp+0x6]
019764  1E                 push ds
019765  8B5EFC             mov bx,[bp-0x4]
019768  B90A00             mov cx,0xa
01976b  8BD7               mov dx,di
01976d  8CC0               mov ax,es
01976f  8ED8               mov ds,ax
019771  B43F               mov ah,0x3f
019773  CD21               int 0x21
019775  1F                 pop ds
019776  26807D0105         cmp byte [es:di+0x1],0x5
01977b  7462               jz 0x197df
01977d  26C6450105         mov byte [es:di+0x1],0x5
019782  8B5EFC             mov bx,[bp-0x4]
019785  B90000             mov cx,0x0
019788  BA0000             mov dx,0x0
01978b  B000               mov al,0x0
01978d  B442               mov ah,0x42
01978f  CD21               int 0x21
019791  1E                 push ds
019792  8B5EFC             mov bx,[bp-0x4]
019795  B90A00             mov cx,0xa
019798  8BD7               mov dx,di
01979a  8CC0               mov ax,es
01979c  8ED8               mov ds,ax
01979e  B440               mov ah,0x40
0197a0  CD21               int 0x21
0197a2  1F                 pop ds
0197a3  8B5EFC             mov bx,[bp-0x4]
0197a6  2BC9               sub cx,cx
0197a8  2BD2               sub dx,dx
0197aa  B002               mov al,0x2
0197ac  B442               mov ah,0x42
0197ae  CD21               int 0x21
0197b0  52                 push dx
0197b1  50                 push ax
0197b2  B000               mov al,0x0
0197b4  B442               mov ah,0x42
0197b6  CD21               int 0x21
0197b8  58                 pop ax
0197b9  5A                 pop dx
0197ba  8B5EFC             mov bx,[bp-0x4]
0197bd  8BCA               mov cx,dx
0197bf  8BD0               mov dx,ax
0197c1  B000               mov al,0x0
0197c3  B442               mov ah,0x42
0197c5  CD21               int 0x21
0197c7  26C6050C           mov byte [es:di],0xc
0197cb  1E                 push ds
0197cc  8B5EFC             mov bx,[bp-0x4]
0197cf  B90100             mov cx,0x1
0197d2  8BD7               mov dx,di
0197d4  8CC0               mov ax,es
0197d6  8ED8               mov ds,ax
0197d8  B440               mov ah,0x40
0197da  CD21               int 0x21
0197dc  1F                 pop ds
0197dd  EB7E               jmp short 0x985d
0197df  8B5EFC             mov bx,[bp-0x4]
0197e2  2BC9               sub cx,cx
0197e4  2BD2               sub dx,dx
0197e6  B002               mov al,0x2
0197e8  B442               mov ah,0x42
0197ea  CD21               int 0x21
0197ec  52                 push dx
0197ed  50                 push ax
0197ee  B000               mov al,0x0
0197f0  B442               mov ah,0x42
0197f2  CD21               int 0x21
0197f4  58                 pop ax
0197f5  5A                 pop dx
0197f6  8B5EFC             mov bx,[bp-0x4]
0197f9  8BCA               mov cx,dx
0197fb  8BD0               mov dx,ax
0197fd  B000               mov al,0x0
0197ff  B442               mov ah,0x42
019801  CD21               int 0x21
019803  8B5EFC             mov bx,[bp-0x4]
019806  B9FFFF             mov cx,0xffff
019809  BAFFFC             mov dx,0xfcff
01980c  B001               mov al,0x1
01980e  B442               mov ah,0x42
019810  CD21               int 0x21
019812  1E                 push ds
019813  8B5EFC             mov bx,[bp-0x4]
019816  B90100             mov cx,0x1
019819  8BD7               mov dx,di
01981b  8CC0               mov ax,es
01981d  8ED8               mov ds,ax
01981f  B43F               mov ah,0x3f
019821  CD21               int 0x21
019823  1F                 pop ds
019824  268A1D             mov bl,[es:di]
019827  80FB0A             cmp bl,0xa
01982a  740C               jz 0x19838
01982c  80FB0C             cmp bl,0xc
01982f  742C               jz 0x1985d
019831  C746FEF7FF         mov word [bp-0x2],0xfff7
019836  EB57               jmp short 0x988f
019838  26C6050C           mov byte [es:di],0xc
01983c  8B5EFC             mov bx,[bp-0x4]
01983f  B9FFFF             mov cx,0xffff
019842  BAFFFF             mov dx,0xffff
019845  B001               mov al,0x1
019847  B442               mov ah,0x42
019849  CD21               int 0x21
01984b  1E                 push ds
01984c  8B5EFC             mov bx,[bp-0x4]
01984f  B90100             mov cx,0x1
019852  8BD7               mov dx,di
019854  8CC0               mov ax,es
019856  8ED8               mov ds,ax
019858  B440               mov ah,0x40
01985a  CD21               int 0x21
01985c  1F                 pop ds
01985d  8B460E             mov ax,[bp+0xe]
019860  50                 push ax
019861  B83427             mov ax,0x2734
019864  8EC0               mov es,ax
019866  06                 push es
019867  BFC42E             mov di,0x2ec4
01986a  57                 push di
01986b  8B4608             mov ax,[bp+0x8]
01986e  50                 push ax
01986f  8B4606             mov ax,[bp+0x6]
019872  50                 push ax
019873  9AEB00F918         call 0x18f9:0xeb
019878  1E                 push ds
019879  8B5EFC             mov bx,[bp-0x4]
01987c  8B4EFA             mov cx,[bp-0x6]
01987f  8BD7               mov dx,di
019881  8CC0               mov ax,es
019883  8ED8               mov ds,ax
019885  B440               mov ah,0x40
019887  CD21               int 0x21
019889  1F                 pop ds
01988a  C746FE0000         mov word [bp-0x2],0x0
01988f  8B5EFC             mov bx,[bp-0x4]
019892  B43E               mov ah,0x3e
019894  CD21               int 0x21
019896  8B46FE             mov ax,[bp-0x2]
019899  5F                 pop di
01989a  5E                 pop si
01989b  07                 pop es
01989c  1F                 pop ds
01989d  8BE5               mov sp,bp
01989f  5D                 pop bp
0198a0  CA0A00             retf 0xa
0198a3  55                 push bp
0198a4  8BEC               mov bp,sp
0198a6  81EC8A00           sub sp,0x8a
0198aa  1E                 push ds
0198ab  06                 push es
0198ac  56                 push si
0198ad  57                 push di
0198ae  B83427             mov ax,0x2734
0198b1  8ED8               mov ds,ax
0198b3  1E                 push ds
0198b4  FC                 cld
0198b5  8B4610             mov ax,[bp+0x10]
0198b8  8ED8               mov ds,ax
0198ba  8CD0               mov ax,ss
0198bc  8EC0               mov es,ax
0198be  8B760E             mov si,[bp+0xe]
0198c1  8BFD               mov di,bp
0198c3  81EF8A00           sub di,0x8a
0198c7  8C4610             mov [bp+0x10],es
0198ca  897E0E             mov [bp+0xe],di
0198cd  A4                 movsb
0198ce  807CFF00           cmp byte [si-0x1],0x0
0198d2  75F9               jnz 0x198cd
0198d4  1F                 pop ds
0198d5  1E                 push ds
0198d6  8B560E             mov dx,[bp+0xe]
0198d9  8B4610             mov ax,[bp+0x10]
0198dc  8ED8               mov ds,ax
0198de  B000               mov al,0x0
0198e0  B43D               mov ah,0x3d
0198e2  CD21               int 0x21
0198e4  1F                 pop ds
0198e5  8946FC             mov [bp-0x4],ax
0198e8  7308               jnc 0x198f2
0198ea  C746FEFFFF         mov word [bp-0x2],0xffff
0198ef  E98601             jmp 0x19a78
0198f2  1E                 push ds
0198f3  FC                 cld
0198f4  8B460C             mov ax,[bp+0xc]
0198f7  8ED8               mov ds,ax
0198f9  8CD0               mov ax,ss
0198fb  8EC0               mov es,ax
0198fd  8B760A             mov si,[bp+0xa]
019900  8BFD               mov di,bp
019902  81EF8A00           sub di,0x8a
019906  8C460C             mov [bp+0xc],es
019909  897E0A             mov [bp+0xa],di
01990c  A4                 movsb
01990d  807CFF00           cmp byte [si-0x1],0x0
019911  75F9               jnz 0x1990c
019913  1F                 pop ds
019914  8B46FC             mov ax,[bp-0x4]
019917  50                 push ax
019918  8B460C             mov ax,[bp+0xc]
01991b  50                 push ax
01991c  8B460A             mov ax,[bp+0xa]
01991f  50                 push ax
019920  8CD8               mov ax,ds
019922  50                 push ax
019923  B82E2E             mov ax,0x2e2e
019926  50                 push ax
019927  9A0E015718         call 0x1857:0x10e
01992c  3D0000             cmp ax,0x0
01992f  7406               jz 0x19937
019931  8946FE             mov [bp-0x2],ax
019934  E93A01             jmp 0x19a71
019937  B83427             mov ax,0x2734
01993a  8ED8               mov ds,ax
01993c  BE2E2E             mov si,0x2e2e
01993f  8B4410             mov ax,[si+0x10]
019942  8946F8             mov [bp-0x8],ax
019945  8B440E             mov ax,[si+0xe]
019948  8946F6             mov [bp-0xa],ax
01994b  8B4612             mov ax,[bp+0x12]
01994e  50                 push ax
01994f  9A9F01C916         call 0x16c9:0x19f
019954  3D0000             cmp ax,0x0
019957  7308               jnc 0x19961
019959  C746FE19FC         mov word [bp-0x2],0xfc19
01995e  E91701             jmp 0x19a78
019961  8BF8               mov di,ax
019963  8BC2               mov ax,dx
019965  8EC0               mov es,ax
019967  268B5D22           mov bx,[es:di+0x22]
01996b  83FB05             cmp bx,byte +0x5
01996e  7403               jz 0x19973
019970  E9AF00             jmp 0x19a22
019973  1E                 push ds
019974  8B5EFC             mov bx,[bp-0x4]
019977  B98000             mov cx,0x80
01997a  8BD6               mov dx,si
01997c  8CD8               mov ax,ds
01997e  8ED8               mov ds,ax
019980  B43F               mov ah,0x3f
019982  CD21               int 0x21
019984  1F                 pop ds
019985  3D8000             cmp ax,0x80
019988  7408               jz 0x19992
01998a  C746FEFDFF         mov word [bp-0x2],0xfffd
01998f  E9DF00             jmp 0x19a71
019992  807C0105           cmp byte [si+0x1],0x5
019996  7408               jz 0x199a0
019998  C746FEF6FF         mov word [bp-0x2],0xfff6
01999d  E9D100             jmp 0x19a71
0199a0  8B5EFC             mov bx,[bp-0x4]
0199a3  8B4EF8             mov cx,[bp-0x8]
0199a6  8B56F6             mov dx,[bp-0xa]
0199a9  B001               mov al,0x1
0199ab  B442               mov ah,0x42
0199ad  CD21               int 0x21
0199af  8B5EFC             mov bx,[bp-0x4]
0199b2  B9FFFF             mov cx,0xffff
0199b5  BA7FFC             mov dx,0xfc7f
0199b8  B001               mov al,0x1
0199ba  B442               mov ah,0x42
0199bc  CD21               int 0x21
0199be  1E                 push ds
0199bf  8B5EFC             mov bx,[bp-0x4]
0199c2  B90100             mov cx,0x1
0199c5  8BD6               mov dx,si
0199c7  8CD8               mov ax,ds
0199c9  8ED8               mov ds,ax
0199cb  B43F               mov ah,0x3f
0199cd  CD21               int 0x21
0199cf  1F                 pop ds
0199d0  8A1C               mov bl,[si]
0199d2  895EFA             mov [bp-0x6],bx
0199d5  80FB0A             cmp bl,0xa
0199d8  740D               jz 0x199e7
0199da  80FB0C             cmp bl,0xc
0199dd  7408               jz 0x199e7
0199df  C746FEF7FF         mov word [bp-0x2],0xfff7
0199e4  E98A00             jmp 0x19a71
0199e7  8B4608             mov ax,[bp+0x8]
0199ea  8EC0               mov es,ax
0199ec  8B7E06             mov di,[bp+0x6]
0199ef  1E                 push ds
0199f0  8B5EFC             mov bx,[bp-0x4]
0199f3  B90003             mov cx,0x300
0199f6  8BD7               mov dx,di
0199f8  8CC0               mov ax,es
0199fa  8ED8               mov ds,ax
0199fc  B43F               mov ah,0x3f
0199fe  CD21               int 0x21
019a00  1F                 pop ds
019a01  3D0003             cmp ax,0x300
019a04  7407               jz 0x19a0d
019a06  C746FEFDFF         mov word [bp-0x2],0xfffd
019a0b  EB64               jmp short 0x9a71
019a0d  8CC0               mov ax,es
019a0f  8ED8               mov ds,ax
019a11  8BF7               mov si,di
019a13  8B5EFA             mov bx,[bp-0x6]
019a16  80FB0C             cmp bl,0xc
019a19  7444               jz 0x19a5f
019a1b  C746FE0000         mov word [bp-0x2],0x0
019a20  EB4F               jmp short 0x9a71
019a22  B83427             mov ax,0x2734
019a25  8ED8               mov ds,ax
019a27  BEC42E             mov si,0x2ec4
019a2a  8B4608             mov ax,[bp+0x8]
019a2d  8EC0               mov es,ax
019a2f  8B7E06             mov di,[bp+0x6]
019a32  8B5EFC             mov bx,[bp-0x4]
019a35  B90000             mov cx,0x0
019a38  BA1000             mov dx,0x10
019a3b  B001               mov al,0x1
019a3d  B442               mov ah,0x42
019a3f  CD21               int 0x21
019a41  1E                 push ds
019a42  8B5EFC             mov bx,[bp-0x4]
019a45  B93000             mov cx,0x30
019a48  8BD6               mov dx,si
019a4a  8CD8               mov ax,ds
019a4c  8ED8               mov ds,ax
019a4e  B43F               mov ah,0x3f
019a50  CD21               int 0x21
019a52  1F                 pop ds
019a53  3D3000             cmp ax,0x30
019a56  7407               jz 0x19a5f
019a58  C746FEFDFF         mov word [bp-0x2],0xfffd
019a5d  EB12               jmp short 0x9a71
019a5f  8B4612             mov ax,[bp+0x12]
019a62  50                 push ax
019a63  1E                 push ds
019a64  56                 push si
019a65  06                 push es
019a66  57                 push di
019a67  9A0600F918         call 0x18f9:0x6
019a6c  C746FE0000         mov word [bp-0x2],0x0
019a71  8B5EFC             mov bx,[bp-0x4]
019a74  B43E               mov ah,0x3e
019a76  CD21               int 0x21
019a78  8B46FE             mov ax,[bp-0x2]
019a7b  5F                 pop di
019a7c  5E                 pop si
019a7d  07                 pop es
019a7e  1F                 pop ds
019a7f  8B                 db 0x8b
