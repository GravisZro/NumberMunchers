019fd0  55                 push bp
019fd1  8BEC               mov bp,sp
019fd3  83EC14             sub sp,byte +0x14
019fd6  1E                 push ds
019fd7  06                 push es
019fd8  56                 push si
019fd9  57                 push di
019fda  B83427             mov ax,0x2734
019fdd  8ED8               mov ds,ax
019fdf  8B460E             mov ax,[bp+0xe]
019fe2  8ED8               mov ds,ax
019fe4  8B760C             mov si,[bp+0xc]
019fe7  8976FC             mov [bp-0x4],si
019fea  8B5E0A             mov bx,[bp+0xa]
019fed  035EFC             add bx,[bp-0x4]
019ff0  4B                 dec bx
019ff1  895EFA             mov [bp-0x6],bx
019ff4  8A04               mov al,[si]
019ff6  3C0A               cmp al,0xa
019ff8  7408               jz 0x1a002
019ffa  C746FEFBFF         mov word [bp-0x2],0xfffb
019fff  E92E01             jmp 0x1a130
01a002  8A5C41             mov bl,[si+0x41]
01a005  32FF               xor bh,bh
01a007  895EF8             mov [bp-0x8],bx
01a00a  8B4442             mov ax,[si+0x42]
01a00d  33D2               xor dx,dx
01a00f  F7E3               mul bx
01a011  8946F6             mov [bp-0xa],ax
01a014  8B440A             mov ax,[si+0xa]
01a017  2B4406             sub ax,[si+0x6]
01a01a  40                 inc ax
01a01b  8946F4             mov [bp-0xc],ax
01a01e  8B4608             mov ax,[bp+0x8]
01a021  3D0000             cmp ax,0x0
01a024  7402               jz 0x1a028
01a026  EB62               jmp short 0xa08a
01a028  8B5606             mov dx,[bp+0x6]
01a02b  8956F2             mov [bp-0xe],dx
01a02e  B44C               mov ah,0x4c
01a030  CD67               int 0x67
01a032  0AE4               or ah,ah
01a034  7408               jz 0x1a03e
01a036  C746FEEAFF         mov word [bp-0x2],0xffea
01a03b  E9F200             jmp 0x1a130
01a03e  895EF0             mov [bp-0x10],bx
01a041  33C0               xor ax,ax
01a043  8946EE             mov [bp-0x12],ax
01a046  8B4EF0             mov cx,[bp-0x10]
01a049  B8FFFF             mov ax,0xffff
01a04c  83F904             cmp cx,byte +0x4
01a04f  7603               jna 0x1a054
01a051  B90400             mov cx,0x4
01a054  8B56F2             mov dx,[bp-0xe]
01a057  8B5EEE             mov bx,[bp-0x12]
01a05a  FF46EE             inc word [bp-0x12]
01a05d  40                 inc ax
01a05e  50                 push ax
01a05f  B444               mov ah,0x44
01a061  CD67               int 0x67
01a063  0AE4               or ah,ah
01a065  58                 pop ax
01a066  E1EC               loope 0xa054
01a068  7408               jz 0x1a072
01a06a  C746FEEAFF         mov word [bp-0x2],0xffea
01a06f  E9BE00             jmp 0x1a130
01a072  B441               mov ah,0x41
01a074  CD67               int 0x67
01a076  0AE4               or ah,ah
01a078  7408               jz 0x1a082
01a07a  C746FEEAFF         mov word [bp-0x2],0xffea
01a07f  E9AE00             jmp 0x1a130
01a082  8BC3               mov ax,bx
01a084  8EC0               mov es,ax
01a086  33FF               xor di,di
01a088  EB08               jmp short 0xa092
01a08a  8B4608             mov ax,[bp+0x8]
01a08d  8EC0               mov es,ax
01a08f  8B7E06             mov di,[bp+0x6]
01a092  B9FFFF             mov cx,0xffff
01a095  807C0308           cmp byte [si+0x3],0x8
01a099  7436               jz 0x1a0d1
01a09b  807C4104           cmp byte [si+0x41],0x4
01a09f  7430               jz 0x1a0d1
01a0a1  8B4408             mov ax,[si+0x8]
01a0a4  2B4404             sub ax,[si+0x4]
01a0a7  40                 inc ax
01a0a8  8A5C03             mov bl,[si+0x3]
01a0ab  32FF               xor bh,bh
01a0ad  F7E3               mul bx
01a0af  BB0800             mov bx,0x8
01a0b2  F7F3               div bx
01a0b4  8ACA               mov cl,dl
01a0b6  80F107             xor cl,0x7
01a0b9  FEC1               inc cl
01a0bb  80E107             and cl,0x7
01a0be  D2E5               shl ch,cl
01a0c0  80FA00             cmp dl,0x0
01a0c3  7402               jz 0x1a0c7
01a0c5  FEC0               inc al
01a0c7  32C9               xor cl,cl
01a0c9  2401               and al,0x1
01a0cb  7504               jnz 0x1a0d1
01a0cd  B1FF               mov cl,0xff
01a0cf  86E9               xchg ch,cl
01a0d1  86E9               xchg ch,cl
01a0d3  894EEC             mov [bp-0x14],cx
01a0d6  FC                 cld
01a0d7  B98000             mov cx,0x80
01a0da  F3A4               rep movsb
01a0dc  8B5EF6             mov bx,[bp-0xa]
01a0df  B90100             mov cx,0x1
01a0e2  AC                 lodsb
01a0e3  8AE0               mov ah,al
01a0e5  80E4C0             and ah,0xc0
01a0e8  80FCC0             cmp ah,0xc0
01a0eb  7506               jnz 0x1a0f3
01a0ed  8AC8               mov cl,al
01a0ef  80E9C0             sub cl,0xc0
01a0f2  AC                 lodsb
01a0f3  268805             mov [es:di],al
01a0f6  4B                 dec bx
01a0f7  7513               jnz 0x1a10c
01a0f9  8B5EEC             mov bx,[bp-0x14]
01a0fc  26215DFF           and [es:di-0x1],bx
01a100  8B5EF6             mov bx,[bp-0xa]
01a103  FF4EF4             dec word [bp-0xc]
01a106  837EF400           cmp word [bp-0xc],byte +0x0
01a10a  741F               jz 0x1a12b
01a10c  47                 inc di
01a10d  7509               jnz 0x1a118
01a10f  9A6D01FD19         call 0x19fd:0x16d
01a114  7302               jnc 0x1a118
01a116  EB18               jmp short 0xa130
01a118  E2D9               loop 0xa0f3
01a11a  3B76FA             cmp si,[bp-0x6]
01a11d  720A               jc 0x1a129
01a11f  56                 push si
01a120  9AD3009318         call 0x1893:0xd3
01a125  7209               jc 0x1a130
01a127  8BF0               mov si,ax
01a129  EBB4               jmp short 0xa0df
01a12b  C746FE0000         mov word [bp-0x2],0x0
01a130  8B46FE             mov ax,[bp-0x2]
01a133  5F                 pop di
01a134  5E                 pop si
01a135  07                 pop es
01a136  1F                 pop ds
01a137  8BE5               mov sp,bp
01a139  5D                 pop bp
01a13a  CA0A00             retf 0xa
01a13d  837E0800           cmp word [bp+0x8],byte +0x0
01a141  740C               jz 0x1a14f
01a143  50                 push ax
01a144  8CC0               mov ax,es
01a146  050010             add ax,0x1000
01a149  8EC0               mov es,ax
01a14b  58                 pop ax
01a14c  F8                 clc
01a14d  EB42               jmp short 0xa191
01a14f  50                 push ax
01a150  53                 push bx
01a151  51                 push cx
01a152  8B4EF0             mov cx,[bp-0x10]
01a155  2B4EEE             sub cx,[bp-0x12]
01a158  83F900             cmp cx,byte +0x0
01a15b  7707               ja 0x1a164
01a15d  C746FEFEFF         mov word [bp-0x2],0xfffe
01a162  EB24               jmp short 0xa188
01a164  B8FFFF             mov ax,0xffff
01a167  83F904             cmp cx,byte +0x4
01a16a  7603               jna 0x1a16f
01a16c  B90400             mov cx,0x4
01a16f  8B56F2             mov dx,[bp-0xe]
01a172  8B5EEE             mov bx,[bp-0x12]
01a175  FF46EE             inc word [bp-0x12]
01a178  40                 inc ax
01a179  50                 push ax
01a17a  B444               mov ah,0x44
01a17c  CD67               int 0x67
01a17e  0AE4               or ah,ah
01a180  58                 pop ax
01a181  E1EC               loope 0xa16f
01a183  7503               jnz 0x1a188
01a185  F8                 clc
01a186  EB06               jmp short 0xa18e
01a188  C746FEEAFF         mov word [bp-0x2],0xffea
01a18d  F9                 stc
01a18e  59                 pop cx
01a18f  5B                 pop bx
