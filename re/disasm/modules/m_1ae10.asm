01ae10  5E                 pop si
01ae11  07                 pop es
01ae12  1F                 pop ds
01ae13  8BE5               mov sp,bp
01ae15  5D                 pop bp
01ae16  CA1200             retf 0x12
01ae19  00558B             add [di-0x75],dl
01ae1c  EC                 in al,dx
01ae1d  83EC26             sub sp,byte +0x26
01ae20  1E                 push ds
01ae21  06                 push es
01ae22  56                 push si
01ae23  57                 push di
01ae24  B83427             mov ax,0x2734
01ae27  8ED8               mov ds,ax
01ae29  803EE53601         cmp byte [0x36e5],0x1
01ae2e  7405               jz 0x1ae35
01ae30  9A0E01E11A         call 0x1ae1:0x10e
01ae35  A12C2E             mov ax,[0x2e2c]
01ae38  8946FC             mov [bp-0x4],ax
01ae3b  8B4610             mov ax,[bp+0x10]
01ae3e  3D0000             cmp ax,0x0
01ae41  7402               jz 0x1ae45
01ae43  EB61               jmp short 0xaea6
01ae45  8B560E             mov dx,[bp+0xe]
01ae48  8956E4             mov [bp-0x1c],dx
01ae4b  B44C               mov ah,0x4c
01ae4d  CD67               int 0x67
01ae4f  0AE4               or ah,ah
01ae51  7408               jz 0x1ae5b
01ae53  C746FEEAFF         mov word [bp-0x2],0xffea
01ae58  E9B600             jmp 0x1af11
01ae5b  895EE2             mov [bp-0x1e],bx
01ae5e  33C0               xor ax,ax
01ae60  8946E0             mov [bp-0x20],ax
01ae63  8B4EE2             mov cx,[bp-0x1e]
01ae66  B8FFFF             mov ax,0xffff
01ae69  83F904             cmp cx,byte +0x4
01ae6c  7603               jna 0x1ae71
01ae6e  B90400             mov cx,0x4
01ae71  8B56E4             mov dx,[bp-0x1c]
01ae74  8B5EE0             mov bx,[bp-0x20]
01ae77  FF46E0             inc word [bp-0x20]
01ae7a  40                 inc ax
01ae7b  50                 push ax
01ae7c  B444               mov ah,0x44
01ae7e  CD67               int 0x67
01ae80  0AE4               or ah,ah
01ae82  58                 pop ax
01ae83  E1EC               loope 0xae71
01ae85  7408               jz 0x1ae8f
01ae87  C746FEEAFF         mov word [bp-0x2],0xffea
01ae8c  E98200             jmp 0x1af11
01ae8f  B441               mov ah,0x41
01ae91  CD67               int 0x67
01ae93  0AE4               or ah,ah
01ae95  7407               jz 0x1ae9e
01ae97  C746FEEAFF         mov word [bp-0x2],0xffea
01ae9c  EB73               jmp short 0xaf11
01ae9e  8BC3               mov ax,bx
01aea0  8ED8               mov ds,ax
01aea2  33F6               xor si,si
01aea4  EB08               jmp short 0xaeae
01aea6  8B4610             mov ax,[bp+0x10]
01aea9  8ED8               mov ds,ax
01aeab  8B760E             mov si,[bp+0xe]
01aeae  8A04               mov al,[si]
01aeb0  3C0A               cmp al,0xa
01aeb2  7407               jz 0x1aebb
01aeb4  C746FEFBFF         mov word [bp-0x2],0xfffb
01aeb9  EB56               jmp short 0xaf11
01aebb  9ADE00C916         call 0x16c9:0xde
01aec0  3D0000             cmp ax,0x0
01aec3  7D05               jnl 0x1aeca
01aec5  8946FE             mov [bp-0x2],ax
01aec8  EB47               jmp short 0xaf11
01aeca  50                 push ax
01aecb  9A9F01C916         call 0x16c9:0x19f
01aed0  3D0000             cmp ax,0x0
01aed3  7307               jnc 0x1aedc
01aed5  C746FE19FC         mov word [bp-0x2],0xfc19
01aeda  EB35               jmp short 0xaf11
01aedc  8BF8               mov di,ax
01aede  8BC2               mov ax,dx
01aee0  8EC0               mov es,ax
01aee2  837EFC01           cmp word [bp-0x4],byte +0x1
01aee6  7519               jnz 0x1af01
01aee8  26803D09           cmp byte [es:di],0x9
01aeec  7413               jz 0x1af01
01aeee  55                 push bp
01aeef  B40F               mov ah,0xf
01aef1  CD10               int 0x10
01aef3  5D                 pop bp
01aef4  263A4516           cmp al,[es:di+0x16]
01aef8  7407               jz 0x1af01
01aefa  C746FEF9FF         mov word [bp-0x2],0xfff9
01aeff  EB10               jmp short 0xaf11
01af01  8A4441             mov al,[si+0x41]
01af04  8846EE             mov [bp-0x12],al
01af07  8B4442             mov ax,[si+0x42]
01af0a  8946F0             mov [bp-0x10],ax
01af0d  26FF6D30           jmp far [es:di+0x30]
01af11  8B46FE             mov ax,[bp-0x2]
01af14  5F                 pop di
01af15  5E                 pop si
01af16  07                 pop es
01af17  1F                 pop ds
01af18  8BE5               mov sp,bp
01af1a  5D                 pop bp
01af1b  CA0C00             retf 0xc
01af1e  B80000             mov ax,0x0
01af21  50                 push ax
01af22  9A9F01C916         call 0x16c9:0x19f
01af27  8BD8               mov bx,ax
01af29  C74730E202         mov word [bx+0x30],0x2e2
01af2e  C74732E11A         mov word [bx+0x32],0x1ae1
01af33  B80100             mov ax,0x1
01af36  50                 push ax
01af37  9A9F01C916         call 0x16c9:0x19f
01af3c  8BD8               mov bx,ax
01af3e  C74730E202         mov word [bx+0x30],0x2e2
01af43  C74732E11A         mov word [bx+0x32],0x1ae1
01af48  B80200             mov ax,0x2
01af4b  50                 push ax
01af4c  9A9F01C916         call 0x16c9:0x19f
01af51  8BD8               mov bx,ax
01af53  C747309B04         mov word [bx+0x30],0x49b
01af58  C74732E11A         mov word [bx+0x32],0x1ae1
01af5d  B80300             mov ax,0x3
01af60  50                 push ax
01af61  9A9F01C916         call 0x16c9:0x19f
01af66  8BD8               mov bx,ax
01af68  C747309B04         mov word [bx+0x30],0x49b
01af6d  C74732E11A         mov word [bx+0x32],0x1ae1
01af72  B80400             mov ax,0x4
01af75  50                 push ax
01af76  9A9F01C916         call 0x16c9:0x19f
01af7b  8BD8               mov bx,ax
01af7d  C747309B04         mov word [bx+0x30],0x49b
01af82  C74732E11A         mov word [bx+0x32],0x1ae1
01af87  B80500             mov ax,0x5
01af8a  50                 push ax
01af8b  9A9F01C916         call 0x16c9:0x19f
01af90  8BD8               mov bx,ax
01af92  C747309B04         mov word [bx+0x30],0x49b
01af97  C74732E11A         mov word [bx+0x32],0x1ae1
01af9c  B80600             mov ax,0x6
01af9f  50                 push ax
01afa0  9A9F01C916         call 0x16c9:0x19f
01afa5  8BD8               mov bx,ax
01afa7  C747309B04         mov word [bx+0x30],0x49b
01afac  C74732E11A         mov word [bx+0x32],0x1ae1
01afb1  B80700             mov ax,0x7
01afb4  50                 push ax
01afb5  9A9F01C916         call 0x16c9:0x19f
01afba  8BD8               mov bx,ax
01afbc  C747309B04         mov word [bx+0x30],0x49b
01afc1  C74732E11A         mov word [bx+0x32],0x1ae1
01afc6  B80800             mov ax,0x8
01afc9  50                 push ax
01afca  9A9F01C916         call 0x16c9:0x19f
01afcf  8BD8               mov bx,ax
01afd1  C747300107         mov word [bx+0x30],0x701
01afd6  C74732E11A         mov word [bx+0x32],0x1ae1
01afdb  B80900             mov ax,0x9
01afde  50                 push ax
01afdf  9A9F01C916         call 0x16c9:0x19f
01afe4  8BD8               mov bx,ax
01afe6  C74730CE07         mov word [bx+0x30],0x7ce
01afeb  C74732E11A         mov word [bx+0x32],0x1ae1
01aff0  B80A00             mov ax,0xa
01aff3  50                 push ax
01aff4  9A9F01C916         call 0x16c9:0x19f
01aff9  8BD8               mov bx,ax
01affb  C747309B04         mov word [bx+0x30],0x49b
01b000  C74732E11A         mov word [bx+0x32],0x1ae1
01b005  B80B00             mov ax,0xb
01b008  50                 push ax
01b009  9A9F01C916         call 0x16c9:0x19f
01b00e  8BD8               mov bx,ax
01b010  C74730F30A         mov word [bx+0x30],0xaf3
01b015  C74732E11A         mov word [bx+0x32],0x1ae1
01b01a  B80C00             mov ax,0xc
01b01d  50                 push ax
01b01e  9A9F01C916         call 0x16c9:0x19f
01b023  8BD8               mov bx,ax
01b025  C74730F30A         mov word [bx+0x30],0xaf3
01b02a  C74732E11A         mov word [bx+0x32],0x1ae1
01b02f  B80D00             mov ax,0xd
01b032  50                 push ax
01b033  9A9F01C916         call 0x16c9:0x19f
01b038  8BD8               mov bx,ax
01b03a  C74730F30A         mov word [bx+0x30],0xaf3
01b03f  C74732E11A         mov word [bx+0x32],0x1ae1
01b044  B80E00             mov ax,0xe
01b047  50                 push ax
01b048  9A9F01C916         call 0x16c9:0x19f
01b04d  8BD8               mov bx,ax
01b04f  C747309B04         mov word [bx+0x30],0x49b
01b054  C74732E11A         mov word [bx+0x32],0x1ae1
01b059  B80F00             mov ax,0xf
01b05c  50                 push ax
01b05d  9A9F01C916         call 0x16c9:0x19f
01b062  8BD8               mov bx,ax
01b064  C747309B04         mov word [bx+0x30],0x49b
01b069  C74732E11A         mov word [bx+0x32],0x1ae1
01b06e  B81000             mov ax,0x10
01b071  50                 push ax
01b072  9A9F01C916         call 0x16c9:0x19f
01b077  8BD8               mov bx,ax
01b079  C74730C009         mov word [bx+0x30],0x9c0
01b07e  C74732E11A         mov word [bx+0x32],0x1ae1
01b083  B81100             mov ax,0x11
01b086  50                 push ax
01b087  9A9F01C916         call 0x16c9:0x19f
01b08c  8BD8               mov bx,ax
01b08e  C74730C009         mov word [bx+0x30],0x9c0
01b093  C74732E11A         mov word [bx+0x32],0x1ae1
01b098  B81200             mov ax,0x12
01b09b  50                 push ax
01b09c  9A9F01C916         call 0x16c9:0x19f
01b0a1  8BD8               mov bx,ax
01b0a3  C747309B04         mov word [bx+0x30],0x49b
01b0a8  C74732E11A         mov word [bx+0x32],0x1ae1
01b0ad  B81300             mov ax,0x13
01b0b0  50                 push ax
01b0b1  9A9F01C916         call 0x16c9:0x19f
01b0b6  8BD8               mov bx,ax
01b0b8  C74730240D         mov word [bx+0x30],0xd24
01b0bd  C74732E11A         mov word [bx+0x32],0x1ae1
01b0c2  B81400             mov ax,0x14
01b0c5  50                 push ax
01b0c6  9A9F01C916         call 0x16c9:0x19f
01b0cb  8BD8               mov bx,ax
01b0cd  C74730240D         mov word [bx+0x30],0xd24
01b0d2  C74732E11A         mov word [bx+0x32],0x1ae1
01b0d7  B81500             mov ax,0x15
01b0da  50                 push ax
01b0db  9A9F01C916         call 0x16c9:0x19f
01b0e0  8BD8               mov bx,ax
01b0e2  C74730240D         mov word [bx+0x30],0xd24
01b0e7  C74732E11A         mov word [bx+0x32],0x1ae1
01b0ec  C606E53601         mov byte [0x36e5],0x1
01b0f1  CB                 retf
01b0f2  C746F25000         mov word [bp-0xe],0x50
01b0f7  8B560A             mov dx,[bp+0xa]
01b0fa  B104               mov cl,0x4
01b0fc  2A4C03             sub cl,[si+0x3]
01b0ff  D3EA               shr dx,cl
01b101  8B4608             mov ax,[bp+0x8]
01b104  D1E8               shr ax,1
01b106  B104               mov cl,0x4
01b108  D3E0               shl ax,cl
01b10a  03D0               add dx,ax
01b10c  D1E0               shl ax,1
01b10e  D1E0               shl ax,1
01b110  03D0               add dx,ax
01b112  BB0020             mov bx,0x2000
01b115  8B4608             mov ax,[bp+0x8]
01b118  A90100             test ax,0x1
01b11b  7405               jz 0x1b122
01b11d  03D3               add dx,bx
01b11f  BB50E0             mov bx,0xe050
01b122  895EFC             mov [bp-0x4],bx
01b125  52                 push dx
01b126  8B4408             mov ax,[si+0x8]
01b129  2B4404             sub ax,[si+0x4]
01b12c  40                 inc ax
01b12d  50                 push ax
01b12e  8A5C03             mov bl,[si+0x3]
01b131  32FF               xor bh,bh
01b133  F7E3               mul bx
01b135  B308               mov bl,0x8
01b137  F6F3               div bl
01b139  8ACC               mov cl,ah
01b13b  80F107             xor cl,0x7
01b13e  FEC1               inc cl
01b140  80E107             and cl,0x7
01b143  B5FF               mov ch,0xff
01b145  D2E5               shl ch,cl
01b147  32C9               xor cl,cl
01b149  894EF8             mov [bp-0x8],cx
01b14c  58                 pop ax
01b14d  B104               mov cl,0x4
01b14f  2A4C03             sub cl,[si+0x3]
01b152  8BD8               mov bx,ax
01b154  D3E8               shr ax,cl
01b156  8946F4             mov [bp-0xc],ax
01b159  D3E0               shl ax,cl
01b15b  3BC3               cmp ax,bx
01b15d  7403               jz 0x1b162
01b15f  FF46F4             inc word [bp-0xc]
01b162  8B440A             mov ax,[si+0xa]
01b165  2B4406             sub ax,[si+0x6]
01b168  40                 inc ax
01b169  8946F6             mov [bp-0xa],ax
01b16c  8B460A             mov ax,[bp+0xa]
01b16f  807C0301           cmp byte [si+0x3],0x1
01b173  7402               jz 0x1b177
01b175  D1E0               shl ax,1
01b177  32E4               xor ah,ah
01b179  2407               and al,0x7
01b17b  0946F8             or [bp-0x8],ax
01b17e  268B451E           mov ax,[es:di+0x1e]
01b182  8EC0               mov es,ax
01b184  5F                 pop di
01b185  8B5442             mov dx,[si+0x42]
01b188  2B56F4             sub dx,[bp-0xc]
01b18b  8956DE             mov [bp-0x22],dx
01b18e  81C68000           add si,0x80
01b192  8B4EF8             mov cx,[bp-0x8]
01b195  FC                 cld
01b196  8B460C             mov ax,[bp+0xc]
01b199  3D0000             cmp ax,0x0
01b19c  7410               jz 0x1b1ae
01b19e  3D0300             cmp ax,0x3
01b1a1  7478               jz 0x1b21b
01b1a3  3D0100             cmp ax,0x1
01b1a6  7503               jnz 0x1b1ab
01b1a8  E99500             jmp 0x1b240
01b1ab  E9C800             jmp 0x1b276
01b1ae  81F900FF           cmp cx,0xff00
01b1b2  7522               jnz 0x1b1d6
01b1b4  8B4EF4             mov cx,[bp-0xc]
01b1b7  57                 push di
01b1b8  51                 push cx
01b1b9  D1E9               shr cx,1
01b1bb  F3A5               rep movsw
01b1bd  D1D1               rcl cx,1
01b1bf  F3A4               rep movsb
01b1c1  59                 pop cx
01b1c2  5F                 pop di
01b1c3  037EFC             add di,[bp-0x4]
01b1c6  8176FC50C0         xor word [bp-0x4],0xc050
01b1cb  0376DE             add si,[bp-0x22]
01b1ce  FF4EF6             dec word [bp-0xa]
01b1d1  75E4               jnz 0x1b1b7
01b1d3  E9C300             jmp 0x1b299
01b1d6  F6D5               not ch
01b1d8  BA00FF             mov dx,0xff00
01b1db  D3CA               ror dx,cl
01b1dd  8B5EF4             mov bx,[bp-0xc]
01b1e0  4B                 dec bx
01b1e1  57                 push di
01b1e2  85DB               test bx,bx
01b1e4  7411               jz 0x1b1f7
01b1e6  53                 push bx
01b1e7  262115             and [es:di],dx
01b1ea  AC                 lodsb
01b1eb  32E4               xor ah,ah
01b1ed  D3C8               ror ax,cl
01b1ef  260905             or [es:di],ax
01b1f2  47                 inc di
01b1f3  4B                 dec bx
01b1f4  75F1               jnz 0x1b1e7
01b1f6  5B                 pop bx
01b1f7  8AC5               mov al,ch
01b1f9  B4FF               mov ah,0xff
01b1fb  D3C8               ror ax,cl
01b1fd  262105             and [es:di],ax
01b200  AC                 lodsb
01b201  32E4               xor ah,ah
01b203  D3C8               ror ax,cl
01b205  260905             or [es:di],ax
01b208  0376DE             add si,[bp-0x22]
01b20b  5F                 pop di
01b20c  037EFC             add di,[bp-0x4]
01b20f  8176FC50C0         xor word [bp-0x4],0xc050
01b214  FF4EF6             dec word [bp-0xa]
01b217  75C8               jnz 0x1b1e1
01b219  EB7E               jmp short 0xb299
01b21b  8B5EF4             mov bx,[bp-0xc]
01b21e  57                 push di
01b21f  53                 push bx
01b220  AC                 lodsb
01b221  32E4               xor ah,ah
01b223  D3C8               ror ax,cl
01b225  263105             xor [es:di],ax
01b228  47                 inc di
01b229  4B                 dec bx
01b22a  75F4               jnz 0x1b220
01b22c  5B                 pop bx
01b22d  5F                 pop di
01b22e  0376DE             add si,[bp-0x22]
01b231  037EFC             add di,[bp-0x4]
01b234  8176FC50C0         xor word [bp-0x4],0xc050
01b239  FF4EF6             dec word [bp-0xa]
01b23c  75E0               jnz 0x1b21e
01b23e  EB59               jmp short 0xb299
01b240  F6D5               not ch
01b242  8B5EF4             mov bx,[bp-0xc]
01b245  4B                 dec bx
01b246  57                 push di
01b247  85DB               test bx,bx
01b249  740E               jz 0x1b259
01b24b  53                 push bx
01b24c  AC                 lodsb
01b24d  B4FF               mov ah,0xff
01b24f  D3C8               ror ax,cl
01b251  262105             and [es:di],ax
01b254  47                 inc di
01b255  4B                 dec bx
01b256  75F4               jnz 0x1b24c
01b258  5B                 pop bx
01b259  AC                 lodsb
01b25a  0AC5               or al,ch
01b25c  B4FF               mov ah,0xff
01b25e  D3C8               ror ax,cl
01b260  262105             and [es:di],ax
01b263  0376DE             add si,[bp-0x22]
01b266  5F                 pop di
01b267  037EFC             add di,[bp-0x4]
01b26a  8176FC50C0         xor word [bp-0x4],0xc050
01b26f  FF4EF6             dec word [bp-0xa]
01b272  75D2               jnz 0x1b246
01b274  EB23               jmp short 0xb299
01b276  8B5EF4             mov bx,[bp-0xc]
01b279  57                 push di
01b27a  53                 push bx
01b27b  AC                 lodsb
01b27c  32E4               xor ah,ah
01b27e  D3C8               ror ax,cl
01b280  260905             or [es:di],ax
01b283  47                 inc di
01b284  4B                 dec bx
01b285  75F4               jnz 0x1b27b
01b287  0376DE             add si,[bp-0x22]
01b28a  5B                 pop bx
01b28b  5F                 pop di
01b28c  037EFC             add di,[bp-0x4]
01b28f  8176FC50C0         xor word [bp-0x4],0xc050
01b294  FF4EF6             dec word [bp-0xa]
01b297  75E0               jnz 0x1b279
01b299  C746FE0000         mov word [bp-0x2],0x0
01b29e  8B46FE             mov ax,[bp-0x2]
01b2a1  5F                 pop di
01b2a2  5E                 pop si
01b2a3  07                 pop es
01b2a4  1F                 pop ds
01b2a5  8BE5               mov sp,bp
01b2a7  5D                 pop bp
01b2a8  CA0C00             retf 0xc
01b2ab  268B4518           mov ax,[es:di+0x18]
01b2af  B103               mov cl,0x3
01b2b1  D3E8               shr ax,cl
01b2b3  8946F2             mov [bp-0xe],ax
01b2b6  B005               mov al,0x5
01b2b8  BACE03             mov dx,0x3ce
01b2bb  EE                 out dx,al
01b2bc  42                 inc dx
01b2bd  B000               mov al,0x0
01b2bf  EE                 out dx,al
01b2c0  C746EA0100         mov word [bp-0x16],0x1
01b2c5  C746E80F00         mov word [bp-0x18],0xf
01b2ca  C646EC0F           mov byte [bp-0x14],0xf
01b2ce  B002               mov al,0x2
01b2d0  BAC403             mov dx,0x3c4
01b2d3  EE                 out dx,al
01b2d4  42                 inc dx
01b2d5  8A46EC             mov al,[bp-0x14]
01b2d8  EE                 out dx,al
01b2d9  B008               mov al,0x8
01b2db  BACE03             mov dx,0x3ce
01b2de  EE                 out dx,al
01b2df  42                 inc dx
01b2e0  B0FF               mov al,0xff
01b2e2  EE                 out dx,al
01b2e3  807EEE01           cmp byte [bp-0x12],0x1
01b2e7  7424               jz 0x1b30d
01b2e9  C746E80100         mov word [bp-0x18],0x1
01b2ee  C646EC01           mov byte [bp-0x14],0x1
01b2f2  B002               mov al,0x2
01b2f4  BAC403             mov dx,0x3c4
01b2f7  EE                 out dx,al
01b2f8  42                 inc dx
01b2f9  8A46EC             mov al,[bp-0x14]
01b2fc  EE                 out dx,al
01b2fd  C746EA0800         mov word [bp-0x16],0x8
01b302  807EEE03           cmp byte [bp-0x12],0x3
01b306  7505               jnz 0x1b30d
01b308  C746EA0400         mov word [bp-0x16],0x4
01b30d  268B4520           mov ax,[es:di+0x20]
01b311  8B5E06             mov bx,[bp+0x6]
01b314  F7E3               mul bx
01b316  8BD0               mov dx,ax
01b318  8B460A             mov ax,[bp+0xa]
01b31b  B103               mov cl,0x3
01b31d  D3E8               shr ax,cl
01b31f  03D0               add dx,ax
01b321  8B4608             mov ax,[bp+0x8]
01b324  837EF250           cmp word [bp-0xe],byte +0x50
01b328  7414               jz 0x1b33e
01b32a  837EF264           cmp word [bp-0xe],byte +0x64
01b32e  741C               jz 0x1b34c
01b330  B103               mov cl,0x3
01b332  D3E0               shl ax,cl
01b334  03D0               add dx,ax
01b336  D1E0               shl ax,1
01b338  D1E0               shl ax,1
01b33a  03D0               add dx,ax
01b33c  EB20               jmp short 0xb35e
01b33e  B104               mov cl,0x4
01b340  D3E0               shl ax,cl
01b342  03D0               add dx,ax
01b344  D1E0               shl ax,1
01b346  D1E0               shl ax,1
01b348  03D0               add dx,ax
01b34a  EB12               jmp short 0xb35e
01b34c  D1E0               shl ax,1
01b34e  D1E0               shl ax,1
01b350  03D0               add dx,ax
01b352  D1E0               shl ax,1
01b354  D1E0               shl ax,1
01b356  D1E0               shl ax,1
01b358  03D0               add dx,ax
01b35a  D1E0               shl ax,1
01b35c  03D0               add dx,ax
01b35e  8B4408             mov ax,[si+0x8]
01b361  2B4404             sub ax,[si+0x4]
01b364  B107               mov cl,0x7
01b366  22C8               and cl,al
01b368  80F107             xor cl,0x7
01b36b  B5FF               mov ch,0xff
01b36d  D2E5               shl ch,cl
01b36f  32C9               xor cl,cl
01b371  894EF8             mov [bp-0x8],cx
01b374  40                 inc ax
01b375  8BD8               mov bx,ax
01b377  B103               mov cl,0x3
01b379  D3E8               shr ax,cl
01b37b  8946F4             mov [bp-0xc],ax
01b37e  D3E0               shl ax,cl
01b380  3BC3               cmp ax,bx
01b382  7403               jz 0x1b387
01b384  FF46F4             inc word [bp-0xc]
01b387  8B440A             mov ax,[si+0xa]
01b38a  2B4406             sub ax,[si+0x6]
01b38d  40                 inc ax
01b38e  8946F6             mov [bp-0xa],ax
01b391  8B460A             mov ax,[bp+0xa]
01b394  32E4               xor ah,ah
01b396  3407               xor al,0x7
01b398  FEC0               inc al
01b39a  2407               and al,0x7
01b39c  0946F8             or [bp-0x8],ax
01b39f  268B451E           mov ax,[es:di+0x1e]
01b3a3  8EC0               mov es,ax
01b3a5  8BFA               mov di,dx
01b3a7  8B5442             mov dx,[si+0x42]
01b3aa  2B56F4             sub dx,[bp-0xc]
01b3ad  8956DE             mov [bp-0x22],dx
01b3b0  8B5E0C             mov bx,[bp+0xc]
01b3b3  B103               mov cl,0x3
01b3b5  D3E3               shl bx,cl
01b3b7  B003               mov al,0x3
01b3b9  BACE03             mov dx,0x3ce
01b3bc  EE                 out dx,al
01b3bd  42                 inc dx
01b3be  8AC3               mov al,bl
01b3c0  EE                 out dx,al
01b3c1  B005               mov al,0x5
01b3c3  BACE03             mov dx,0x3ce
01b3c6  EE                 out dx,al
01b3c7  42                 inc dx
01b3c8  B008               mov al,0x8
01b3ca  EE                 out dx,al
01b3cb  B007               mov al,0x7
01b3cd  BACE03             mov dx,0x3ce
01b3d0  EE                 out dx,al
01b3d1  42                 inc dx
01b3d2  B000               mov al,0x0
01b3d4  EE                 out dx,al
01b3d5  81C68000           add si,0x80
01b3d9  8B4EF8             mov cx,[bp-0x8]
01b3dc  FC                 cld
01b3dd  81F900FF           cmp cx,0xff00
01b3e1  7402               jz 0x1b3e5
01b3e3  EB40               jmp short 0xb425
01b3e5  8B4EF4             mov cx,[bp-0xc]
01b3e8  57                 push di
01b3e9  51                 push cx
01b3ea  AC                 lodsb
01b3eb  262005             and [es:di],al
01b3ee  47                 inc di
01b3ef  E2F9               loop 0xb3ea
01b3f1  59                 pop cx
01b3f2  5F                 pop di
01b3f3  0376DE             add si,[bp-0x22]
01b3f6  807EEE01           cmp byte [bp-0x12],0x1
01b3fa  7411               jz 0x1b40d
01b3fc  8B56EA             mov dx,[bp-0x16]
01b3ff  D066EC             shl byte [bp-0x14],1
01b402  3856EC             cmp [bp-0x14],dl
01b405  7611               jna 0x1b418
01b407  8B56E8             mov dx,[bp-0x18]
01b40a  8856EC             mov [bp-0x14],dl
01b40d  037EF2             add di,[bp-0xe]
01b410  FF4EF6             dec word [bp-0xa]
01b413  7503               jnz 0x1b418
01b415  E9B500             jmp 0x1b4cd
01b418  B002               mov al,0x2
01b41a  BAC403             mov dx,0x3c4
01b41d  EE                 out dx,al
01b41e  42                 inc dx
01b41f  8A46EC             mov al,[bp-0x14]
01b422  EE                 out dx,al
01b423  EBC3               jmp short 0xb3e8
01b425  BBFF00             mov bx,0xff
01b428  8AC5               mov al,ch
01b42a  98                 cbw
01b42b  837EF401           cmp word [bp-0xc],byte +0x1
01b42f  7506               jnz 0x1b437
01b431  8ADD               mov bl,ch
01b433  8AE5               mov ah,ch
01b435  32C0               xor al,al
01b437  D3E0               shl ax,cl
01b439  D3E3               shl bx,cl
01b43b  8866DC             mov [bp-0x24],ah
01b43e  8846DA             mov [bp-0x26],al
01b441  887EF8             mov [bp-0x8],bh
01b444  8B5EF4             mov bx,[bp-0xc]
01b447  57                 push di
01b448  56                 push si
01b449  53                 push bx
01b44a  B008               mov al,0x8
01b44c  BACE03             mov dx,0x3ce
01b44f  EE                 out dx,al
01b450  42                 inc dx
01b451  8A46F8             mov al,[bp-0x8]
01b454  EE                 out dx,al
01b455  AD                 lodsw
01b456  4E                 dec si
01b457  84C9               test cl,cl
01b459  7505               jnz 0x1b460
01b45b  4B                 dec bx
01b45c  7509               jnz 0x1b467
01b45e  EB21               jmp short 0xb481
01b460  D3C0               rol ax,cl
01b462  262025             and [es:di],ah
01b465  47                 inc di
01b466  4B                 dec bx
01b467  50                 push ax
01b468  B008               mov al,0x8
01b46a  BACE03             mov dx,0x3ce
01b46d  EE                 out dx,al
01b46e  42                 inc dx
01b46f  B0FF               mov al,0xff
01b471  EE                 out dx,al
01b472  58                 pop ax
01b473  4B                 dec bx
01b474  7E0B               jng 0x1b481
01b476  262005             and [es:di],al
01b479  47                 inc di
01b47a  AD                 lodsw
01b47b  4E                 dec si
01b47c  D3C0               rol ax,cl
01b47e  4B                 dec bx
01b47f  75F5               jnz 0x1b476
01b481  8BD8               mov bx,ax
01b483  B008               mov al,0x8
01b485  BACE03             mov dx,0x3ce
01b488  EE                 out dx,al
01b489  42                 inc dx
01b48a  8A46DC             mov al,[bp-0x24]
01b48d  EE                 out dx,al
01b48e  26201D             and [es:di],bl
01b491  B008               mov al,0x8
01b493  BACE03             mov dx,0x3ce
01b496  EE                 out dx,al
01b497  42                 inc dx
01b498  8A46DA             mov al,[bp-0x26]
01b49b  EE                 out dx,al
01b49c  26207D01           and [es:di+0x1],bh
01b4a0  5B                 pop bx
01b4a1  5E                 pop si
01b4a2  5F                 pop di
01b4a3  0376F0             add si,[bp-0x10]
01b4a6  8B56EA             mov dx,[bp-0x16]
01b4a9  D066EC             shl byte [bp-0x14],1
01b4ac  3856EC             cmp [bp-0x14],dl
01b4af  760E               jna 0x1b4bf
01b4b1  8B56E8             mov dx,[bp-0x18]
01b4b4  8856EC             mov [bp-0x14],dl
01b4b7  037EF2             add di,[bp-0xe]
01b4ba  FF4EF6             dec word [bp-0xa]
01b4bd  740E               jz 0x1b4cd
01b4bf  B002               mov al,0x2
01b4c1  BAC403             mov dx,0x3c4
01b4c4  EE                 out dx,al
01b4c5  42                 inc dx
01b4c6  8A46EC             mov al,[bp-0x14]
01b4c9  EE                 out dx,al
01b4ca  E97AFF             jmp 0x1b447
01b4cd  B002               mov al,0x2
01b4cf  BAC403             mov dx,0x3c4
01b4d2  EE                 out dx,al
01b4d3  42                 inc dx
01b4d4  B00F               mov al,0xf
01b4d6  EE                 out dx,al
01b4d7  B008               mov al,0x8
01b4d9  BACE03             mov dx,0x3ce
01b4dc  EE                 out dx,al
01b4dd  42                 inc dx
01b4de  B0FF               mov al,0xff
01b4e0  EE                 out dx,al
01b4e1  B003               mov al,0x3
01b4e3  BACE03             mov dx,0x3ce
01b4e6  EE                 out dx,al
01b4e7  42                 inc dx
01b4e8  B000               mov al,0x0
01b4ea  EE                 out dx,al
01b4eb  B005               mov al,0x5
01b4ed  BACE03             mov dx,0x3ce
01b4f0  EE                 out dx,al
01b4f1  42                 inc dx
01b4f2  B000               mov al,0x0
01b4f4  EE                 out dx,al
01b4f5  B007               mov al,0x7
01b4f7  BACE03             mov dx,0x3ce
01b4fa  EE                 out dx,al
01b4fb  42                 inc dx
01b4fc  B00F               mov al,0xf
01b4fe  EE                 out dx,al
01b4ff  C746FE0000         mov word [bp-0x2],0x0
01b504  8B46FE             mov ax,[bp-0x2]
01b507  5F                 pop di
01b508  5E                 pop si
01b509  07                 pop es
01b50a  1F                 pop ds
01b50b  8BE5               mov sp,bp
01b50d  5D                 pop bp
01b50e  CA0C00             retf 0xc
01b511  268B4518           mov ax,[es:di+0x18]
01b515  8946F2             mov [bp-0xe],ax
01b518  8B4408             mov ax,[si+0x8]
01b51b  2B4404             sub ax,[si+0x4]
01b51e  40                 inc ax
01b51f  8B5E0A             mov bx,[bp+0xa]
01b522  03D8               add bx,ax
01b524  8B4608             mov ax,[bp+0x8]
01b527  86E0               xchg ah,al
01b529  8BD0               mov dx,ax
01b52b  D1E8               shr ax,1
01b52d  D1E8               shr ax,1
01b52f  03D0               add dx,ax
01b531  8B460A             mov ax,[bp+0xa]
01b534  03D0               add dx,ax
01b536  8B4408             mov ax,[si+0x8]
01b539  2B4404             sub ax,[si+0x4]
01b53c  40                 inc ax
01b53d  8946F4             mov [bp-0xc],ax
01b540  8B440A             mov ax,[si+0xa]
01b543  2B4406             sub ax,[si+0x6]
01b546  40                 inc ax
01b547  8946F6             mov [bp-0xa],ax
01b54a  268B451E           mov ax,[es:di+0x1e]
01b54e  8EC0               mov es,ax
01b550  8BFA               mov di,dx
01b552  8B5442             mov dx,[si+0x42]
01b555  2B56F4             sub dx,[bp-0xc]
01b558  8B5EF2             mov bx,[bp-0xe]
01b55b  2B5EF4             sub bx,[bp-0xc]
01b55e  81C68000           add si,0x80
01b562  FC                 cld
01b563  8B460C             mov ax,[bp+0xc]
01b566  3D0000             cmp ax,0x0
01b569  740C               jz 0x1b577
01b56b  3D0300             cmp ax,0x3
01b56e  741D               jz 0x1b58d
01b570  3D0100             cmp ax,0x1
01b573  742D               jz 0x1b5a2
01b575  EB40               jmp short 0xb5b7
01b577  8B4EF4             mov cx,[bp-0xc]
01b57a  D1E9               shr cx,1
01b57c  F3A5               rep movsw
01b57e  D1D1               rcl cx,1
01b580  F3A4               rep movsb
01b582  03F2               add si,dx
01b584  03FB               add di,bx
01b586  FF4EF6             dec word [bp-0xa]
01b589  7441               jz 0x1b5cc
01b58b  EBEA               jmp short 0xb577
01b58d  8B4EF4             mov cx,[bp-0xc]
01b590  AC                 lodsb
01b591  263005             xor [es:di],al
01b594  47                 inc di
01b595  E2F9               loop 0xb590
01b597  03F2               add si,dx
01b599  03FB               add di,bx
01b59b  FF4EF6             dec word [bp-0xa]
01b59e  742C               jz 0x1b5cc
01b5a0  EBEB               jmp short 0xb58d
01b5a2  8B4EF4             mov cx,[bp-0xc]
01b5a5  AC                 lodsb
01b5a6  262005             and [es:di],al
01b5a9  47                 inc di
01b5aa  E2F9               loop 0xb5a5
01b5ac  03F2               add si,dx
01b5ae  03FB               add di,bx
01b5b0  FF4EF6             dec word [bp-0xa]
01b5b3  7417               jz 0x1b5cc
01b5b5  EBEB               jmp short 0xb5a2
01b5b7  8B4EF4             mov cx,[bp-0xc]
01b5ba  AC                 lodsb
01b5bb  260805             or [es:di],al
01b5be  47                 inc di
01b5bf  E2F9               loop 0xb5ba
01b5c1  03F2               add si,dx
01b5c3  03FB               add di,bx
01b5c5  FF4EF6             dec word [bp-0xa]
01b5c8  7402               jz 0x1b5cc
01b5ca  EBEB               jmp short 0xb5b7
01b5cc  C746FE0000         mov word [bp-0x2],0x0
01b5d1  8B46FE             mov ax,[bp-0x2]
01b5d4  5F                 pop di
01b5d5  5E                 pop si
01b5d6  07                 pop es
01b5d7  1F                 pop ds
01b5d8  8BE5               mov sp,bp
01b5da  5D                 pop bp
01b5db  CA0C00             retf 0xc
01b5de  C746F25A00         mov word [bp-0xe],0x5a
01b5e3  8B4608             mov ax,[bp+0x8]
01b5e6  32E4               xor ah,ah
01b5e8  2403               and al,0x3
01b5ea  C646FA04           mov byte [bp-0x6],0x4
01b5ee  2846FA             sub [bp-0x6],al
01b5f1  268B4520           mov ax,[es:di+0x20]
01b5f5  8B5E06             mov bx,[bp+0x6]
01b5f8  F7E3               mul bx
01b5fa  8BC8               mov cx,ax
01b5fc  8B4608             mov ax,[bp+0x8]
01b5ff  8B5E0A             mov bx,[bp+0xa]
01b602  D1E8               shr ax,1
01b604  D1DB               rcr bx,1
01b606  D1E8               shr ax,1
01b608  D1DB               rcr bx,1
01b60a  D1EB               shr bx,1
01b60c  B45A               mov ah,0x5a
01b60e  F6E4               mul ah
01b610  03D8               add bx,ax
01b612  03CB               add cx,bx
01b614  8BD1               mov dx,cx
01b616  8B4408             mov ax,[si+0x8]
01b619  2B4404             sub ax,[si+0x4]
01b61c  40                 inc ax
01b61d  8AC8               mov cl,al
01b61f  80F107             xor cl,0x7
01b622  FEC1               inc cl
01b624  80E107             and cl,0x7
01b627  B5FF               mov ch,0xff
01b629  D2E5               shl ch,cl
01b62b  32C9               xor cl,cl
01b62d  894EF8             mov [bp-0x8],cx
01b630  8BD8               mov bx,ax
01b632  B103               mov cl,0x3
01b634  D3E8               shr ax,cl
01b636  8946F4             mov [bp-0xc],ax
01b639  D3E0               shl ax,cl
01b63b  3BC3               cmp ax,bx
01b63d  7403               jz 0x1b642
01b63f  FF46F4             inc word [bp-0xc]
01b642  8B440A             mov ax,[si+0xa]
01b645  2B4406             sub ax,[si+0x6]
01b648  40                 inc ax
01b649  8946F6             mov [bp-0xa],ax
01b64c  8B460A             mov ax,[bp+0xa]
01b64f  32E4               xor ah,ah
01b651  2407               and al,0x7
01b653  0946F8             or [bp-0x8],ax
01b656  268B451E           mov ax,[es:di+0x1e]
01b65a  8EC0               mov es,ax
01b65c  8BFA               mov di,dx
01b65e  8B5442             mov dx,[si+0x42]
01b661  2B56F4             sub dx,[bp-0xc]
01b664  8956DE             mov [bp-0x22],dx
01b667  81C68000           add si,0x80
01b66b  8B4EF8             mov cx,[bp-0x8]
01b66e  FC                 cld
01b66f  8B460C             mov ax,[bp+0xc]
01b672  3D0000             cmp ax,0x0
01b675  7413               jz 0x1b68a
01b677  3D0300             cmp ax,0x3
01b67a  7503               jnz 0x1b67f
01b67c  E98B00             jmp 0x1b70a
01b67f  3D0100             cmp ax,0x1
01b682  7503               jnz 0x1b687
01b684  E9B100             jmp 0x1b738
01b687  E9ED00             jmp 0x1b777
01b68a  81F900FF           cmp cx,0xff00
01b68e  752B               jnz 0x1b6bb
01b690  8B4EF4             mov cx,[bp-0xc]
01b693  57                 push di
01b694  51                 push cx
01b695  D1E9               shr cx,1
01b697  F3A5               rep movsw
01b699  D1D1               rcl cx,1
01b69b  F3A4               rep movsb
01b69d  59                 pop cx
01b69e  5F                 pop di
01b69f  0376DE             add si,[bp-0x22]
01b6a2  81C70020           add di,0x2000
01b6a6  FE4EFA             dec byte [bp-0x6]
01b6a9  7508               jnz 0x1b6b3
01b6ab  81EFA67F           sub di,0x7fa6
01b6af  C646FA04           mov byte [bp-0x6],0x4
01b6b3  FF4EF6             dec word [bp-0xa]
01b6b6  75DB               jnz 0x1b693
01b6b8  E9E800             jmp 0x1b7a3
01b6bb  F6D5               not ch
01b6bd  BA00FF             mov dx,0xff00
01b6c0  D3CA               ror dx,cl
01b6c2  8B5EF4             mov bx,[bp-0xc]
01b6c5  4B                 dec bx
01b6c6  57                 push di
01b6c7  85DB               test bx,bx
01b6c9  7411               jz 0x1b6dc
01b6cb  53                 push bx
01b6cc  262115             and [es:di],dx
01b6cf  AC                 lodsb
01b6d0  32E4               xor ah,ah
01b6d2  D3C8               ror ax,cl
01b6d4  260905             or [es:di],ax
01b6d7  47                 inc di
01b6d8  4B                 dec bx
01b6d9  75F1               jnz 0x1b6cc
01b6db  5B                 pop bx
01b6dc  8AC5               mov al,ch
01b6de  B4FF               mov ah,0xff
01b6e0  D3C8               ror ax,cl
01b6e2  262105             and [es:di],ax
01b6e5  AC                 lodsb
01b6e6  32E4               xor ah,ah
01b6e8  D3C8               ror ax,cl
01b6ea  260905             or [es:di],ax
01b6ed  0376DE             add si,[bp-0x22]
01b6f0  5F                 pop di
01b6f1  81C70020           add di,0x2000
01b6f5  FE4EFA             dec byte [bp-0x6]
01b6f8  7508               jnz 0x1b702
01b6fa  81EFA67F           sub di,0x7fa6
01b6fe  C646FA04           mov byte [bp-0x6],0x4
01b702  FF4EF6             dec word [bp-0xa]
01b705  75BF               jnz 0x1b6c6
01b707  E99900             jmp 0x1b7a3
01b70a  8B5EF4             mov bx,[bp-0xc]
01b70d  57                 push di
01b70e  53                 push bx
01b70f  AC                 lodsb
01b710  32E4               xor ah,ah
01b712  D3C8               ror ax,cl
01b714  263105             xor [es:di],ax
01b717  47                 inc di
01b718  4B                 dec bx
01b719  75F4               jnz 0x1b70f
01b71b  5B                 pop bx
01b71c  5F                 pop di
01b71d  0376DE             add si,[bp-0x22]
01b720  81C70020           add di,0x2000
01b724  FE4EFA             dec byte [bp-0x6]
01b727  7508               jnz 0x1b731
01b729  81EFA67F           sub di,0x7fa6
01b72d  C646FA04           mov byte [bp-0x6],0x4
01b731  FF4EF6             dec word [bp-0xa]
01b734  75D7               jnz 0x1b70d
01b736  EB6B               jmp short 0xb7a3
01b738  F6D5               not ch
01b73a  8B5EF4             mov bx,[bp-0xc]
01b73d  4B                 dec bx
01b73e  57                 push di
01b73f  85DB               test bx,bx
01b741  740E               jz 0x1b751
01b743  53                 push bx
01b744  AC                 lodsb
01b745  B4FF               mov ah,0xff
01b747  D3C8               ror ax,cl
01b749  262105             and [es:di],ax
01b74c  47                 inc di
01b74d  4B                 dec bx
01b74e  75F4               jnz 0x1b744
01b750  5B                 pop bx
01b751  AC                 lodsb
01b752  0AC5               or al,ch
01b754  B4FF               mov ah,0xff
01b756  D3C8               ror ax,cl
01b758  262105             and [es:di],ax
01b75b  0376DE             add si,[bp-0x22]
01b75e  5F                 pop di
01b75f  81C70020           add di,0x2000
01b763  FE4EFA             dec byte [bp-0x6]
01b766  7508               jnz 0x1b770
01b768  81EFA67F           sub di,0x7fa6
01b76c  C646FA04           mov byte [bp-0x6],0x4
01b770  FF4EF6             dec word [bp-0xa]
01b773  75C9               jnz 0x1b73e
01b775  EB2C               jmp short 0xb7a3
01b777  8B5EF4             mov bx,[bp-0xc]
01b77a  57                 push di
01b77b  53                 push bx
01b77c  AC                 lodsb
01b77d  32E4               xor ah,ah
01b77f  D3C8               ror ax,cl
01b781  260905             or [es:di],ax
01b784  47                 inc di
01b785  4B                 dec bx
01b786  75F4               jnz 0x1b77c
01b788  0376DE             add si,[bp-0x22]
01b78b  5B                 pop bx
01b78c  5F                 pop di
01b78d  81C70020           add di,0x2000
01b791  FE4EFA             dec byte [bp-0x6]
01b794  7508               jnz 0x1b79e
01b796  81EFA67F           sub di,0x7fa6
01b79a  C646FA04           mov byte [bp-0x6],0x4
01b79e  FF4EF6             dec word [bp-0xa]
01b7a1  75D7               jnz 0x1b77a
01b7a3  C746FE0000         mov word [bp-0x2],0x0
01b7a8  8B46FE             mov ax,[bp-0x2]
01b7ab  5F                 pop di
01b7ac  5E                 pop si
01b7ad  07                 pop es
01b7ae  1F                 pop ds
01b7af  8BE5               mov sp,bp
01b7b1  5D                 pop bp
01b7b2  CA0C00             retf 0xc
01b7b5  53                 push bx
01b7b6  52                 push dx
01b7b7  8A7EE6             mov bh,[bp-0x1a]
01b7ba  80C705             add bh,0x5
01b7bd  887EE6             mov [bp-0x1a],bh
01b7c0  B009               mov al,0x9
01b7c2  BACE03             mov dx,0x3ce
01b7c5  EE                 out dx,al
01b7c6  42                 inc dx
01b7c7  8AC7               mov al,bh
01b7c9  EE                 out dx,al
01b7ca  5A                 pop dx
01b7cb  5B                 pop bx
01b7cc  8B7E0A             mov di,[bp+0xa]
01b7cf  CB                 retf
01b7d0  268B4518           mov ax,[es:di+0x18]
01b7d4  8946F2             mov [bp-0xe],ax
01b7d7  8B4608             mov ax,[bp+0x8]
01b7da  8BD8               mov bx,ax
01b7dc  B105               mov cl,0x5
01b7de  D3EB               shr bx,cl
01b7e0  885EE6             mov [bp-0x1a],bl
01b7e3  D3E3               shl bx,cl
01b7e5  2BC3               sub ax,bx
01b7e7  86E0               xchg ah,al
01b7e9  D1E0               shl ax,1
01b7eb  8BD0               mov dx,ax
01b7ed  D1E8               shr ax,1
01b7ef  D1E8               shr ax,1
01b7f1  03D0               add dx,ax
01b7f3  8B460A             mov ax,[bp+0xa]
01b7f6  03D0               add dx,ax
01b7f8  8B4408             mov ax,[si+0x8]
01b7fb  2B4404             sub ax,[si+0x4]
01b7fe  40                 inc ax
01b7ff  8946F4             mov [bp-0xc],ax
01b802  8B440A             mov ax,[si+0xa]
01b805  2B4406             sub ax,[si+0x6]
01b808  40                 inc ax
01b809  8946F6             mov [bp-0xa],ax
01b80c  268B451E           mov ax,[es:di+0x1e]
01b810  8EC0               mov es,ax
01b812  8BFA               mov di,dx
01b814  B00F               mov al,0xf
01b816  BACE03             mov dx,0x3ce
01b819  EE                 out dx,al
01b81a  42                 inc dx
01b81b  B005               mov al,0x5
01b81d  EE                 out dx,al
01b81e  8A46E6             mov al,[bp-0x1a]
01b821  8AE0               mov ah,al
01b823  D0E0               shl al,1
01b825  D0E0               shl al,1
01b827  02C4               add al,ah
01b829  8846E6             mov [bp-0x1a],al
01b82c  B009               mov al,0x9
01b82e  BACE03             mov dx,0x3ce
01b831  EE                 out dx,al
01b832  42                 inc dx
01b833  8A46E6             mov al,[bp-0x1a]
01b836  EE                 out dx,al
01b837  8B5EF2             mov bx,[bp-0xe]
01b83a  2B5EF4             sub bx,[bp-0xc]
01b83d  8B5442             mov dx,[si+0x42]
01b840  2B56F4             sub dx,[bp-0xc]
01b843  81C68000           add si,0x80
01b847  FC                 cld
01b848  8B460C             mov ax,[bp+0xc]
01b84b  3D0000             cmp ax,0x0
01b84e  740C               jz 0x1b85c
01b850  3D0300             cmp ax,0x3
01b853  7428               jz 0x1b87d
01b855  3D0100             cmp ax,0x1
01b858  7443               jz 0x1b89d
01b85a  EB61               jmp short 0xb8bd
01b85c  8B4EF4             mov cx,[bp-0xc]
01b85f  D1E9               shr cx,1
01b861  F3A5               rep movsw
01b863  D1D1               rcl cx,1
01b865  F3A4               rep movsb
01b867  03F2               add si,dx
01b869  03FB               add di,bx
01b86b  81FF0050           cmp di,0x5000
01b86f  7205               jc 0x1b876
01b871  9AA509E11A         call 0x1ae1:0x9a5
01b876  FF4EF6             dec word [bp-0xa]
01b879  7462               jz 0x1b8dd
01b87b  EBDF               jmp short 0xb85c
01b87d  8B4EF4             mov cx,[bp-0xc]
01b880  AC                 lodsb
01b881  263005             xor [es:di],al
01b884  47                 inc di
01b885  E2F9               loop 0xb880
01b887  03F2               add si,dx
01b889  03FB               add di,bx
01b88b  81FF0050           cmp di,0x5000
01b88f  7205               jc 0x1b896
01b891  9AA509E11A         call 0x1ae1:0x9a5
01b896  FF4EF6             dec word [bp-0xa]
01b899  7442               jz 0x1b8dd
01b89b  EBE0               jmp short 0xb87d
01b89d  8B4EF4             mov cx,[bp-0xc]
01b8a0  AC                 lodsb
01b8a1  262005             and [es:di],al
01b8a4  47                 inc di
01b8a5  E2F9               loop 0xb8a0
01b8a7  03F2               add si,dx
01b8a9  03FB               add di,bx
01b8ab  81FF0050           cmp di,0x5000
01b8af  7205               jc 0x1b8b6
01b8b1  9AA509E11A         call 0x1ae1:0x9a5
01b8b6  FF4EF6             dec word [bp-0xa]
01b8b9  7422               jz 0x1b8dd
01b8bb  EBE0               jmp short 0xb89d
01b8bd  8B4EF4             mov cx,[bp-0xc]
01b8c0  AC                 lodsb
01b8c1  260805             or [es:di],al
01b8c4  47                 inc di
01b8c5  E2F9               loop 0xb8c0
01b8c7  03F2               add si,dx
01b8c9  03FB               add di,bx
01b8cb  81FF0050           cmp di,0x5000
01b8cf  7205               jc 0x1b8d6
01b8d1  9AA509E11A         call 0x1ae1:0x9a5
01b8d6  FF4EF6             dec word [bp-0xa]
01b8d9  7402               jz 0x1b8dd
01b8db  EBE0               jmp short 0xb8bd
01b8dd  C746FE0000         mov word [bp-0x2],0x0
01b8e2  B009               mov al,0x9
01b8e4  BACE03             mov dx,0x3ce
01b8e7  EE                 out dx,al
01b8e8  42                 inc dx
01b8e9  B000               mov al,0x0
01b8eb  EE                 out dx,al
01b8ec  B00F               mov al,0xf
01b8ee  BACE03             mov dx,0x3ce
01b8f1  EE                 out dx,al
01b8f2  42                 inc dx
01b8f3  B000               mov al,0x0
01b8f5  EE                 out dx,al
01b8f6  8B46FE             mov ax,[bp-0x2]
01b8f9  5F                 pop di
01b8fa  5E                 pop si
01b8fb  07                 pop es
01b8fc  1F                 pop ds
01b8fd  8BE5               mov sp,bp
01b8ff  5D                 pop bp
01b900  CA0C00             retf 0xc
01b903  268B4518           mov ax,[es:di+0x18]
01b907  8946F2             mov [bp-0xe],ax
01b90a  8B46F2             mov ax,[bp-0xe]
01b90d  8B5E08             mov bx,[bp+0x8]
01b910  F7E3               mul bx
01b912  8B5E0A             mov bx,[bp+0xa]
01b915  03C3               add ax,bx
01b917  83D200             adc dx,byte +0x0
01b91a  8856E6             mov [bp-0x1a],dl
01b91d  8BD0               mov dx,ax
01b91f  8B4408             mov ax,[si+0x8]
01b922  2B4404             sub ax,[si+0x4]
01b925  40                 inc ax
01b926  8946F4             mov [bp-0xc],ax
01b929  8B440A             mov ax,[si+0xa]
01b92c  2B4406             sub ax,[si+0x6]
01b92f  40                 inc ax
01b930  8946F6             mov [bp-0xa],ax
01b933  268B451E           mov ax,[es:di+0x1e]
01b937  8EC0               mov es,ax
01b939  8BFA               mov di,dx
01b93b  50                 push ax
01b93c  8A46E6             mov al,[bp-0x1a]
01b93f  8AE0               mov ah,al
01b941  D0E4               shl ah,1
01b943  D0E4               shl ah,1
01b945  D0E4               shl ah,1
01b947  0AC4               or al,ah
01b949  0C40               or al,0x40
01b94b  BACD03             mov dx,0x3cd
01b94e  EE                 out dx,al
01b94f  58                 pop ax
01b950  8B5EF2             mov bx,[bp-0xe]
01b953  2B5EF4             sub bx,[bp-0xc]
01b956  8B5442             mov dx,[si+0x42]
01b959  2B56F4             sub dx,[bp-0xc]
01b95c  81C68000           add si,0x80
01b960  FC                 cld
01b961  8B460C             mov ax,[bp+0xc]
01b964  3D0000             cmp ax,0x0
01b967  7410               jz 0x1b979
01b969  3D0300             cmp ax,0x3
01b96c  7468               jz 0x1b9d6
01b96e  3D0100             cmp ax,0x1
01b971  7503               jnz 0x1b976
01b973  E9AE00             jmp 0x1ba24
01b976  E9F800             jmp 0x1ba71
01b979  8B4EF4             mov cx,[bp-0xc]
01b97c  81FF00FC           cmp di,0xfc00
01b980  7224               jc 0x1b9a6
01b982  A4                 movsb
01b983  83FF00             cmp di,byte +0x0
01b986  751A               jnz 0x1b9a2
01b988  FE46E6             inc byte [bp-0x1a]
01b98b  52                 push dx
01b98c  50                 push ax
01b98d  8A46E6             mov al,[bp-0x1a]
01b990  8AE0               mov ah,al
01b992  D0E4               shl ah,1
01b994  D0E4               shl ah,1
01b996  D0E4               shl ah,1
01b998  0AC4               or al,ah
01b99a  0C40               or al,0x40
01b99c  BACD03             mov dx,0x3cd
01b99f  EE                 out dx,al
01b9a0  58                 pop ax
01b9a1  5A                 pop dx
01b9a2  E2DE               loop 0xb982
01b9a4  EB08               jmp short 0xb9ae
01b9a6  D1E9               shr cx,1
01b9a8  F3A5               rep movsw
01b9aa  D1D1               rcl cx,1
01b9ac  F3A4               rep movsb
01b9ae  03F2               add si,dx
01b9b0  03FB               add di,bx
01b9b2  731A               jnc 0x1b9ce
01b9b4  FE46E6             inc byte [bp-0x1a]
01b9b7  52                 push dx
01b9b8  50                 push ax
01b9b9  8A46E6             mov al,[bp-0x1a]
01b9bc  8AE0               mov ah,al
01b9be  D0E4               shl ah,1
01b9c0  D0E4               shl ah,1
01b9c2  D0E4               shl ah,1
01b9c4  0AC4               or al,ah
01b9c6  0C40               or al,0x40
01b9c8  BACD03             mov dx,0x3cd
01b9cb  EE                 out dx,al
01b9cc  58                 pop ax
01b9cd  5A                 pop dx
01b9ce  FF4EF6             dec word [bp-0xa]
01b9d1  75A6               jnz 0x1b979
01b9d3  E9E600             jmp 0x1babc
01b9d6  8B4EF4             mov cx,[bp-0xc]
01b9d9  AC                 lodsb
01b9da  263005             xor [es:di],al
01b9dd  47                 inc di
01b9de  751A               jnz 0x1b9fa
01b9e0  FE46E6             inc byte [bp-0x1a]
01b9e3  52                 push dx
01b9e4  50                 push ax
01b9e5  8A46E6             mov al,[bp-0x1a]
01b9e8  8AE0               mov ah,al
01b9ea  D0E4               shl ah,1
01b9ec  D0E4               shl ah,1
01b9ee  D0E4               shl ah,1
01b9f0  0AC4               or al,ah
01b9f2  0C40               or al,0x40
01b9f4  BACD03             mov dx,0x3cd
01b9f7  EE                 out dx,al
01b9f8  58                 pop ax
01b9f9  5A                 pop dx
01b9fa  E2DD               loop 0xb9d9
01b9fc  03F2               add si,dx
01b9fe  03FB               add di,bx
01ba00  731A               jnc 0x1ba1c
01ba02  FE46E6             inc byte [bp-0x1a]
01ba05  52                 push dx
01ba06  50                 push ax
01ba07  8A46E6             mov al,[bp-0x1a]
01ba0a  8AE0               mov ah,al
01ba0c  D0E4               shl ah,1
01ba0e  D0E4               shl ah,1
01ba10  D0E4               shl ah,1
01ba12  0AC4               or al,ah
01ba14  0C40               or al,0x40
01ba16  BACD03             mov dx,0x3cd
01ba19  EE                 out dx,al
01ba1a  58                 pop ax
01ba1b  5A                 pop dx
01ba1c  FF4EF6             dec word [bp-0xa]
01ba1f  75B5               jnz 0x1b9d6
01ba21  E99800             jmp 0x1babc
01ba24  8B4EF4             mov cx,[bp-0xc]
01ba27  AC                 lodsb
01ba28  262005             and [es:di],al
01ba2b  47                 inc di
01ba2c  751A               jnz 0x1ba48
01ba2e  FE46E6             inc byte [bp-0x1a]
01ba31  52                 push dx
01ba32  50                 push ax
01ba33  8A46E6             mov al,[bp-0x1a]
01ba36  8AE0               mov ah,al
01ba38  D0E4               shl ah,1
01ba3a  D0E4               shl ah,1
01ba3c  D0E4               shl ah,1
01ba3e  0AC4               or al,ah
01ba40  0C40               or al,0x40
01ba42  BACD03             mov dx,0x3cd
01ba45  EE                 out dx,al
01ba46  58                 pop ax
01ba47  5A                 pop dx
01ba48  E2DD               loop 0xba27
01ba4a  03F2               add si,dx
01ba4c  03FB               add di,bx
01ba4e  731A               jnc 0x1ba6a
01ba50  FE46E6             inc byte [bp-0x1a]
01ba53  52                 push dx
01ba54  50                 push ax
01ba55  8A46E6             mov al,[bp-0x1a]
01ba58  8AE0               mov ah,al
01ba5a  D0E4               shl ah,1
01ba5c  D0E4               shl ah,1
01ba5e  D0E4               shl ah,1
01ba60  0AC4               or al,ah
01ba62  0C40               or al,0x40
01ba64  BACD03             mov dx,0x3cd
01ba67  EE                 out dx,al
01ba68  58                 pop ax
01ba69  5A                 pop dx
01ba6a  FF4EF6             dec word [bp-0xa]
01ba6d  75B5               jnz 0x1ba24
01ba6f  EB4B               jmp short 0xbabc
01ba71  8B4EF4             mov cx,[bp-0xc]
01ba74  AC                 lodsb
01ba75  260805             or [es:di],al
01ba78  47                 inc di
01ba79  751A               jnz 0x1ba95
01ba7b  FE46E6             inc byte [bp-0x1a]
01ba7e  52                 push dx
01ba7f  50                 push ax
01ba80  8A46E6             mov al,[bp-0x1a]
01ba83  8AE0               mov ah,al
01ba85  D0E4               shl ah,1
01ba87  D0E4               shl ah,1
01ba89  D0E4               shl ah,1
01ba8b  0AC4               or al,ah
01ba8d  0C40               or al,0x40
01ba8f  BACD03             mov dx,0x3cd
01ba92  EE                 out dx,al
01ba93  58                 pop ax
01ba94  5A                 pop dx
01ba95  E2DD               loop 0xba74
01ba97  03F2               add si,dx
01ba99  03FB               add di,bx
01ba9b  731A               jnc 0x1bab7
01ba9d  FE46E6             inc byte [bp-0x1a]
01baa0  52                 push dx
01baa1  50                 push ax
01baa2  8A46E6             mov al,[bp-0x1a]
01baa5  8AE0               mov ah,al
01baa7  D0E4               shl ah,1
01baa9  D0E4               shl ah,1
01baab  D0E4               shl ah,1
01baad  0AC4               or al,ah
01baaf  0C40               or al,0x40
01bab1  BACD03             mov dx,0x3cd
01bab4  EE                 out dx,al
01bab5  58                 pop ax
01bab6  5A                 pop dx
01bab7  FF4EF6             dec word [bp-0xa]
01baba  75B5               jnz 0x1ba71
01babc  50                 push ax
01babd  B000               mov al,0x0
01babf  8AE0               mov ah,al
01bac1  D0E4               shl ah,1
01bac3  D0E4               shl ah,1
01bac5  D0E4               shl ah,1
01bac7  0AC4               or al,ah
01bac9  0C40               or al,0x40
01bacb  BACD03             mov dx,0x3cd
01bace  EE                 out dx,al
01bacf  58                 pop ax
01bad0  C746FE0000         mov word [bp-0x2],0x0
01bad5  8B46FE             mov ax,[bp-0x2]
01bad8  5F                 pop di
01bad9  5E                 pop si
01bada  07                 pop es
01badb  1F                 pop ds
01badc  8BE5               mov sp,bp
01bade  5D                 pop bp
01badf  CA0C00             retf 0xc
01bae2  FE46E6             inc byte [bp-0x1a]
01bae5  52                 push dx
01bae6  50                 push ax
01bae7  53                 push bx
01bae8  8A7EE6             mov bh,[bp-0x1a]
01baeb  8ADF               mov bl,bh
01baed  80E301             and bl,0x1
01baf0  B0F9               mov al,0xf9
01baf2  BAC403             mov dx,0x3c4
01baf5  EE                 out dx,al
01baf6  42                 inc dx
01baf7  8AC3               mov al,bl
01baf9  EE                 out dx,al
01bafa  8ADF               mov bl,bh
01bafc  80E302             and bl,0x2
01baff  D0E3               shl bl,1
01bb01  D0E3               shl bl,1
01bb03  D0E3               shl bl,1
01bb05  D0E3               shl bl,1
01bb07  BACC03             mov dx,0x3cc
01bb0a  EC                 in al,dx
01bb0b  24DF               and al,0xdf
01bb0d  0AD8               or bl,al
01bb0f  8AC3               mov al,bl
01bb11  BAC203             mov dx,0x3c2
01bb14  EE                 out dx,al
01bb15  B0F6               mov al,0xf6
01bb17  BAC403             mov dx,0x3c4
01bb1a  EE                 out dx,al
01bb1b  42                 inc dx
01bb1c  EC                 in al,dx
01bb1d  8ADF               mov bl,bh
01bb1f  D0EB               shr bl,1
01bb21  D0EB               shr bl,1
01bb23  80C307             add bl,0x7
01bb26  F6D3               not bl
01bb28  80E305             and bl,0x5
01bb2b  24F0               and al,0xf0
01bb2d  0AC3               or al,bl
01bb2f  EE                 out dx,al
01bb30  5B                 pop bx
01bb31  58                 pop ax
01bb32  5A                 pop dx
01bb33  CB                 retf
01bb34  268B4518           mov ax,[es:di+0x18]
01bb38  8946F2             mov [bp-0xe],ax
01bb3b  8B46F2             mov ax,[bp-0xe]
01bb3e  8B5E08             mov bx,[bp+0x8]
01bb41  F7E3               mul bx
01bb43  8B5E0A             mov bx,[bp+0xa]
01bb46  03C3               add ax,bx
01bb48  83D200             adc dx,byte +0x0
01bb4b  8856E6             mov [bp-0x1a],dl
01bb4e  8BD0               mov dx,ax
01bb50  8B4408             mov ax,[si+0x8]
01bb53  2B4404             sub ax,[si+0x4]
01bb56  40                 inc ax
01bb57  8946F4             mov [bp-0xc],ax
01bb5a  8B440A             mov ax,[si+0xa]
01bb5d  2B4406             sub ax,[si+0x6]
01bb60  40                 inc ax
01bb61  8946F6             mov [bp-0xa],ax
01bb64  268B451E           mov ax,[es:di+0x1e]
01bb68  8EC0               mov es,ax
01bb6a  8BFA               mov di,dx
01bb6c  B006               mov al,0x6
01bb6e  BAC403             mov dx,0x3c4
01bb71  EE                 out dx,al
01bb72  42                 inc dx
01bb73  B0EA               mov al,0xea
01bb75  EE                 out dx,al
01bb76  50                 push ax
01bb77  53                 push bx
01bb78  8A7EE6             mov bh,[bp-0x1a]
01bb7b  8ADF               mov bl,bh
01bb7d  80E301             and bl,0x1
01bb80  B0F9               mov al,0xf9
01bb82  BAC403             mov dx,0x3c4
01bb85  EE                 out dx,al
01bb86  42                 inc dx
01bb87  8AC3               mov al,bl
01bb89  EE                 out dx,al
01bb8a  8ADF               mov bl,bh
01bb8c  80E302             and bl,0x2
01bb8f  D0E3               shl bl,1
01bb91  D0E3               shl bl,1
01bb93  D0E3               shl bl,1
01bb95  D0E3               shl bl,1
01bb97  BACC03             mov dx,0x3cc
01bb9a  EC                 in al,dx
01bb9b  24DF               and al,0xdf
01bb9d  0AD8               or bl,al
01bb9f  8AC3               mov al,bl
01bba1  BAC203             mov dx,0x3c2
01bba4  EE                 out dx,al
01bba5  B0F6               mov al,0xf6
01bba7  BAC403             mov dx,0x3c4
01bbaa  EE                 out dx,al
01bbab  42                 inc dx
01bbac  EC                 in al,dx
01bbad  8ADF               mov bl,bh
01bbaf  D0EB               shr bl,1
01bbb1  D0EB               shr bl,1
01bbb3  80C307             add bl,0x7
01bbb6  F6D3               not bl
01bbb8  80E305             and bl,0x5
01bbbb  24F0               and al,0xf0
01bbbd  0AC3               or al,bl
01bbbf  EE                 out dx,al
01bbc0  5B                 pop bx
01bbc1  58                 pop ax
01bbc2  8B5EF2             mov bx,[bp-0xe]
01bbc5  2B5EF4             sub bx,[bp-0xc]
01bbc8  8B5442             mov dx,[si+0x42]
01bbcb  2B56F4             sub dx,[bp-0xc]
01bbce  81C68000           add si,0x80
01bbd2  FC                 cld
01bbd3  8B460C             mov ax,[bp+0xc]
01bbd6  3D0000             cmp ax,0x0
01bbd9  740C               jz 0x1bbe7
01bbdb  3D0300             cmp ax,0x3
01bbde  7439               jz 0x1bc19
01bbe0  3D0100             cmp ax,0x1
01bbe3  7457               jz 0x1bc3c
01bbe5  EB78               jmp short 0xbc5f
01bbe7  8B4EF4             mov cx,[bp-0xc]
01bbea  81FF00FC           cmp di,0xfc00
01bbee  720F               jc 0x1bbff
01bbf0  A4                 movsb
01bbf1  83FF00             cmp di,byte +0x0
01bbf4  7505               jnz 0x1bbfb
01bbf6  9AD20CE11A         call 0x1ae1:0xcd2
01bbfb  E2F3               loop 0xbbf0
01bbfd  EB08               jmp short 0xbc07
01bbff  D1E9               shr cx,1
01bc01  F3A5               rep movsw
01bc03  D1D1               rcl cx,1
01bc05  F3A4               rep movsb
01bc07  03F2               add si,dx
01bc09  03FB               add di,bx
01bc0b  7305               jnc 0x1bc12
01bc0d  9AD20CE11A         call 0x1ae1:0xcd2
01bc12  FF4EF6             dec word [bp-0xa]
01bc15  75D0               jnz 0x1bbe7
01bc17  EB67               jmp short 0xbc80
01bc19  8B4EF4             mov cx,[bp-0xc]
01bc1c  AC                 lodsb
01bc1d  263005             xor [es:di],al
01bc20  47                 inc di
01bc21  7505               jnz 0x1bc28
01bc23  9AD20CE11A         call 0x1ae1:0xcd2
01bc28  E2F2               loop 0xbc1c
01bc2a  03F2               add si,dx
01bc2c  03FB               add di,bx
01bc2e  7305               jnc 0x1bc35
01bc30  9AD20CE11A         call 0x1ae1:0xcd2
01bc35  FF4EF6             dec word [bp-0xa]
01bc38  75DF               jnz 0x1bc19
01bc3a  EB44               jmp short 0xbc80
01bc3c  8B4EF4             mov cx,[bp-0xc]
01bc3f  AC                 lodsb
01bc40  262005             and [es:di],al
01bc43  47                 inc di
01bc44  7505               jnz 0x1bc4b
01bc46  9AD20CE11A         call 0x1ae1:0xcd2
01bc4b  E2F2               loop 0xbc3f
01bc4d  03F2               add si,dx
01bc4f  03FB               add di,bx
01bc51  7305               jnc 0x1bc58
01bc53  9AD20CE11A         call 0x1ae1:0xcd2
01bc58  FF4EF6             dec word [bp-0xa]
01bc5b  74DF               jz 0x1bc3c
01bc5d  EB21               jmp short 0xbc80
01bc5f  8B4EF4             mov cx,[bp-0xc]
01bc62  AC                 lodsb
01bc63  260805             or [es:di],al
01bc66  47                 inc di
01bc67  7505               jnz 0x1bc6e
01bc69  9AD20CE11A         call 0x1ae1:0xcd2
01bc6e  E2F2               loop 0xbc62
01bc70  03F2               add si,dx
01bc72  03FB               add di,bx
01bc74  7305               jnc 0x1bc7b
01bc76  9AD20CE11A         call 0x1ae1:0xcd2
01bc7b  FF4EF6             dec word [bp-0xa]
01bc7e  74DF               jz 0x1bc5f
01bc80  50                 push ax
01bc81  53                 push bx
01bc82  B700               mov bh,0x0
01bc84  8ADF               mov bl,bh
01bc86  80E301             and bl,0x1
01bc89  B0F9               mov al,0xf9
01bc8b  BAC403             mov dx,0x3c4
01bc8e  EE                 out dx,al
01bc8f  42                 inc dx
01bc90  8AC3               mov al,bl
01bc92  EE                 out dx,al
01bc93  8ADF               mov bl,bh
01bc95  80E302             and bl,0x2
01bc98  D0E3               shl bl,1
01bc9a  D0E3               shl bl,1
01bc9c  D0E3               shl bl,1
01bc9e  D0E3               shl bl,1
01bca0  BACC03             mov dx,0x3cc
01bca3  EC                 in al,dx
01bca4  24DF               and al,0xdf
01bca6  0AD8               or bl,al
01bca8  8AC3               mov al,bl
01bcaa  BAC203             mov dx,0x3c2
01bcad  EE                 out dx,al
01bcae  B0F6               mov al,0xf6
01bcb0  BAC403             mov dx,0x3c4
01bcb3  EE                 out dx,al
01bcb4  42                 inc dx
01bcb5  EC                 in al,dx
01bcb6  8ADF               mov bl,bh
01bcb8  D0EB               shr bl,1
01bcba  D0EB               shr bl,1
01bcbc  80C307             add bl,0x7
01bcbf  F6D3               not bl
01bcc1  80E305             and bl,0x5
01bcc4  24F0               and al,0xf0
01bcc6  0AC3               or al,bl
01bcc8  EE                 out dx,al
01bcc9  5B                 pop bx
01bcca  58                 pop ax
01bccb  B006               mov al,0x6
01bccd  BAC403             mov dx,0x3c4
01bcd0  EE                 out dx,al
01bcd1  42                 inc dx
01bcd2  B0AE               mov al,0xae
01bcd4  EE                 out dx,al
01bcd5  C746FE0000         mov word [bp-0x2],0x0
01bcda  8B46FE             mov ax,[bp-0x2]
01bcdd  5F                 pop di
01bcde  5E                 pop si
01bcdf  07                 pop es
