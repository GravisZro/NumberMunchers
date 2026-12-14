01bce0  1F                 pop ds
01bce1  8BE5               mov sp,bp
01bce3  5D                 pop bp
01bce4  CA0C00             retf 0xc
01bce7  00558B             add [di-0x75],dl
01bcea  EC                 in al,dx
01bceb  83EC26             sub sp,byte +0x26
01bcee  1E                 push ds
01bcef  06                 push es
01bcf0  56                 push si
01bcf1  57                 push di
01bcf2  B83427             mov ax,0x2734
01bcf5  8ED8               mov ds,ax
01bcf7  803EE63601         cmp byte [0x36e6],0x1
01bcfc  7405               jz 0x1bd03
01bcfe  9AEF00CE1B         call 0x1bce:0xef
01bd03  A12C2E             mov ax,[0x2e2c]
01bd06  8946FC             mov [bp-0x4],ax
01bd09  8B4612             mov ax,[bp+0x12]
01bd0c  3D0000             cmp ax,0x0
01bd0f  7402               jz 0x1bd13
01bd11  EB60               jmp short 0xbd73
01bd13  8B5610             mov dx,[bp+0x10]
01bd16  8956E4             mov [bp-0x1c],dx
01bd19  B44C               mov ah,0x4c
01bd1b  CD67               int 0x67
01bd1d  0AE4               or ah,ah
01bd1f  7408               jz 0x1bd29
01bd21  C746FEEAFF         mov word [bp-0x2],0xffea
01bd26  E99900             jmp 0x1bdc2
01bd29  895EE2             mov [bp-0x1e],bx
01bd2c  33C0               xor ax,ax
01bd2e  8946E0             mov [bp-0x20],ax
01bd31  8B4EE2             mov cx,[bp-0x1e]
01bd34  B8FFFF             mov ax,0xffff
01bd37  83F904             cmp cx,byte +0x4
01bd3a  7603               jna 0x1bd3f
01bd3c  B90400             mov cx,0x4
01bd3f  8B56E4             mov dx,[bp-0x1c]
01bd42  8B5EE0             mov bx,[bp-0x20]
01bd45  FF46E0             inc word [bp-0x20]
01bd48  40                 inc ax
01bd49  50                 push ax
01bd4a  B444               mov ah,0x44
01bd4c  CD67               int 0x67
01bd4e  0AE4               or ah,ah
01bd50  58                 pop ax
01bd51  E1EC               loope 0xbd3f
01bd53  7407               jz 0x1bd5c
01bd55  C746FEEAFF         mov word [bp-0x2],0xffea
01bd5a  EB66               jmp short 0xbdc2
01bd5c  B441               mov ah,0x41
01bd5e  CD67               int 0x67
01bd60  0AE4               or ah,ah
01bd62  7407               jz 0x1bd6b
01bd64  C746FEEAFF         mov word [bp-0x2],0xffea
01bd69  EB57               jmp short 0xbdc2
01bd6b  8BC3               mov ax,bx
01bd6d  8EC0               mov es,ax
01bd6f  33FF               xor di,di
01bd71  EB08               jmp short 0xbd7b
01bd73  8B4612             mov ax,[bp+0x12]
01bd76  8EC0               mov es,ax
01bd78  8B7E10             mov di,[bp+0x10]
01bd7b  9ADE00C916         call 0x16c9:0xde
01bd80  3D0000             cmp ax,0x0
01bd83  7D05               jnl 0x1bd8a
01bd85  8946FE             mov [bp-0x2],ax
01bd88  EB38               jmp short 0xbdc2
01bd8a  50                 push ax
01bd8b  9A9F01C916         call 0x16c9:0x19f
01bd90  3D0000             cmp ax,0x0
01bd93  7307               jnc 0x1bd9c
01bd95  C746FE19FC         mov word [bp-0x2],0xfc19
01bd9a  EB26               jmp short 0xbdc2
01bd9c  8BF0               mov si,ax
01bd9e  8BC2               mov ax,dx
01bda0  8ED8               mov ds,ax
01bda2  837EFC01           cmp word [bp-0x4],byte +0x1
01bda6  7517               jnz 0x1bdbf
01bda8  803C09             cmp byte [si],0x9
01bdab  7412               jz 0x1bdbf
01bdad  55                 push bp
01bdae  B40F               mov ah,0xf
01bdb0  CD10               int 0x10
01bdb2  5D                 pop bp
01bdb3  3A4416             cmp al,[si+0x16]
01bdb6  7407               jz 0x1bdbf
01bdb8  C746FEF9FF         mov word [bp-0x2],0xfff9
01bdbd  EB03               jmp short 0xbdc2
01bdbf  FF6C34             jmp far [si+0x34]
01bdc2  8B46FE             mov ax,[bp-0x2]
01bdc5  5F                 pop di
01bdc6  5E                 pop si
01bdc7  07                 pop es
01bdc8  1F                 pop ds
01bdc9  8BE5               mov sp,bp
01bdcb  5D                 pop bp
01bdcc  CA0E00             retf 0xe
01bdcf  B80000             mov ax,0x0
01bdd2  50                 push ax
01bdd3  9A9F01C916         call 0x16c9:0x19f
01bdd8  8BD8               mov bx,ax
01bdda  C747344A03         mov word [bx+0x34],0x34a
01bddf  C74736CE1B         mov word [bx+0x36],0x1bce
01bde4  B80100             mov ax,0x1
01bde7  50                 push ax
01bde8  9A9F01C916         call 0x16c9:0x19f
01bded  8BD8               mov bx,ax
01bdef  C747344A03         mov word [bx+0x34],0x34a
01bdf4  C74736CE1B         mov word [bx+0x36],0x1bce
01bdf9  B80200             mov ax,0x2
01bdfc  50                 push ax
01bdfd  9A9F01C916         call 0x16c9:0x19f
01be02  8BD8               mov bx,ax
01be04  C747342204         mov word [bx+0x34],0x422
01be09  C74736CE1B         mov word [bx+0x36],0x1bce
01be0e  B80300             mov ax,0x3
01be11  50                 push ax
01be12  9A9F01C916         call 0x16c9:0x19f
01be17  8BD8               mov bx,ax
01be19  C747342204         mov word [bx+0x34],0x422
01be1e  C74736CE1B         mov word [bx+0x36],0x1bce
01be23  B80400             mov ax,0x4
01be26  50                 push ax
01be27  9A9F01C916         call 0x16c9:0x19f
01be2c  8BD8               mov bx,ax
01be2e  C747342204         mov word [bx+0x34],0x422
01be33  C74736CE1B         mov word [bx+0x36],0x1bce
01be38  B80500             mov ax,0x5
01be3b  50                 push ax
01be3c  9A9F01C916         call 0x16c9:0x19f
01be41  8BD8               mov bx,ax
01be43  C747342204         mov word [bx+0x34],0x422
01be48  C74736CE1B         mov word [bx+0x36],0x1bce
01be4d  B80600             mov ax,0x6
01be50  50                 push ax
01be51  9A9F01C916         call 0x16c9:0x19f
01be56  8BD8               mov bx,ax
01be58  C747342204         mov word [bx+0x34],0x422
01be5d  C74736CE1B         mov word [bx+0x36],0x1bce
01be62  B80700             mov ax,0x7
01be65  50                 push ax
01be66  9A9F01C916         call 0x16c9:0x19f
01be6b  8BD8               mov bx,ax
01be6d  C747342204         mov word [bx+0x34],0x422
01be72  C74736CE1B         mov word [bx+0x36],0x1bce
01be77  B80800             mov ax,0x8
01be7a  50                 push ax
01be7b  9A9F01C916         call 0x16c9:0x19f
01be80  8BD8               mov bx,ax
01be82  C747343005         mov word [bx+0x34],0x530
01be87  C74736CE1B         mov word [bx+0x36],0x1bce
01be8c  B80900             mov ax,0x9
01be8f  50                 push ax
01be90  9A9F01C916         call 0x16c9:0x19f
01be95  8BD8               mov bx,ax
01be97  C747348C05         mov word [bx+0x34],0x58c
01be9c  C74736CE1B         mov word [bx+0x36],0x1bce
01bea1  B80A00             mov ax,0xa
01bea4  50                 push ax
01bea5  9A9F01C916         call 0x16c9:0x19f
01beaa  8BD8               mov bx,ax
01beac  C747342204         mov word [bx+0x34],0x422
01beb1  C74736CE1B         mov word [bx+0x36],0x1bce
01beb6  B80B00             mov ax,0xb
01beb9  50                 push ax
01beba  9A9F01C916         call 0x16c9:0x19f
01bebf  8BD8               mov bx,ax
01bec1  C747340607         mov word [bx+0x34],0x706
01bec6  C74736CE1B         mov word [bx+0x36],0x1bce
01becb  B80C00             mov ax,0xc
01bece  50                 push ax
01becf  9A9F01C916         call 0x16c9:0x19f
01bed4  8BD8               mov bx,ax
01bed6  C747340607         mov word [bx+0x34],0x706
01bedb  C74736CE1B         mov word [bx+0x36],0x1bce
01bee0  B80D00             mov ax,0xd
01bee3  50                 push ax
01bee4  9A9F01C916         call 0x16c9:0x19f
01bee9  8BD8               mov bx,ax
01beeb  C747340607         mov word [bx+0x34],0x706
01bef0  C74736CE1B         mov word [bx+0x36],0x1bce
01bef5  B80E00             mov ax,0xe
01bef8  50                 push ax
01bef9  9A9F01C916         call 0x16c9:0x19f
01befe  8BD8               mov bx,ax
01bf00  C747342204         mov word [bx+0x34],0x422
01bf05  C74736CE1B         mov word [bx+0x36],0x1bce
01bf0a  B80F00             mov ax,0xf
01bf0d  50                 push ax
01bf0e  9A9F01C916         call 0x16c9:0x19f
01bf13  8BD8               mov bx,ax
01bf15  C747342204         mov word [bx+0x34],0x422
01bf1a  C74736CE1B         mov word [bx+0x36],0x1bce
01bf1f  B81000             mov ax,0x10
01bf22  50                 push ax
01bf23  9A9F01C916         call 0x16c9:0x19f
01bf28  8BD8               mov bx,ax
01bf2a  C747345A06         mov word [bx+0x34],0x65a
01bf2f  C74736CE1B         mov word [bx+0x36],0x1bce
01bf34  B81100             mov ax,0x11
01bf37  50                 push ax
01bf38  9A9F01C916         call 0x16c9:0x19f
01bf3d  8BD8               mov bx,ax
01bf3f  C747345A06         mov word [bx+0x34],0x65a
01bf44  C74736CE1B         mov word [bx+0x36],0x1bce
01bf49  B81200             mov ax,0x12
01bf4c  50                 push ax
01bf4d  9A9F01C916         call 0x16c9:0x19f
01bf52  8BD8               mov bx,ax
01bf54  C747342204         mov word [bx+0x34],0x422
01bf59  C74736CE1B         mov word [bx+0x36],0x1bce
01bf5e  B81300             mov ax,0x13
01bf61  50                 push ax
01bf62  9A9F01C916         call 0x16c9:0x19f
01bf67  8BD8               mov bx,ax
01bf69  C74734BB07         mov word [bx+0x34],0x7bb
01bf6e  C74736CE1B         mov word [bx+0x36],0x1bce
01bf73  B81400             mov ax,0x14
01bf76  50                 push ax
01bf77  9A9F01C916         call 0x16c9:0x19f
01bf7c  8BD8               mov bx,ax
01bf7e  C74734BB07         mov word [bx+0x34],0x7bb
01bf83  C74736CE1B         mov word [bx+0x36],0x1bce
01bf88  B81500             mov ax,0x15
01bf8b  50                 push ax
01bf8c  9A9F01C916         call 0x16c9:0x19f
01bf91  8BD8               mov bx,ax
01bf93  C74734BB07         mov word [bx+0x34],0x7bb
01bf98  C74736CE1B         mov word [bx+0x36],0x1bce
01bf9d  C606E63601         mov byte [0x36e6],0x1
01bfa2  CB                 retf
01bfa3  26C6050A           mov byte [es:di],0xa
01bfa7  26C6450105         mov byte [es:di+0x1],0x5
01bfac  26C6450201         mov byte [es:di+0x2],0x1
01bfb1  8A4417             mov al,[si+0x17]
01bfb4  26884503           mov [es:di+0x3],al
01bfb8  8B460E             mov ax,[bp+0xe]
01bfbb  26894504           mov [es:di+0x4],ax
01bfbf  8B460C             mov ax,[bp+0xc]
01bfc2  26894506           mov [es:di+0x6],ax
01bfc6  8B460A             mov ax,[bp+0xa]
01bfc9  26894508           mov [es:di+0x8],ax
01bfcd  8B4608             mov ax,[bp+0x8]
01bfd0  2689450A           mov [es:di+0xa],ax
01bfd4  8B4418             mov ax,[si+0x18]
01bfd7  2689450C           mov [es:di+0xc],ax
01bfdb  8B441A             mov ax,[si+0x1a]
01bfde  2689450E           mov [es:di+0xe],ax
01bfe2  33C0               xor ax,ax
01bfe4  26884540           mov [es:di+0x40],al
01bfe8  8A441C             mov al,[si+0x1c]
01bfeb  26884541           mov [es:di+0x41],al
01bfef  8B460A             mov ax,[bp+0xa]
01bff2  2B460E             sub ax,[bp+0xe]
01bff5  40                 inc ax
01bff6  8A5C17             mov bl,[si+0x17]
01bff9  32FF               xor bh,bh
01bffb  F7E3               mul bx
01bffd  BB0800             mov bx,0x8
01c000  F7F3               div bx
01c002  83FA00             cmp dx,byte +0x0
01c005  7401               jz 0x1c008
01c007  40                 inc ax
01c008  A90100             test ax,0x1
01c00b  7401               jz 0x1c00e
01c00d  40                 inc ax
01c00e  26894542           mov [es:di+0x42],ax
01c012  8946F4             mov [bp-0xc],ax
01c015  26C745440100       mov word [es:di+0x44],0x1
01c01b  268A4541           mov al,[es:di+0x41]
01c01f  8846EE             mov [bp-0x12],al
01c022  268B4542           mov ax,[es:di+0x42]
01c026  8946F0             mov [bp-0x10],ax
01c029  CB                 retf
01c02a  9AC302CE1B         call 0x1bce:0x2c3
01c02f  C746F25000         mov word [bp-0xe],0x50
01c034  8B560E             mov dx,[bp+0xe]
01c037  B104               mov cl,0x4
01c039  262A4D03           sub cl,[es:di+0x3]
01c03d  D3EA               shr dx,cl
01c03f  8B460C             mov ax,[bp+0xc]
01c042  D1E8               shr ax,1
01c044  B104               mov cl,0x4
01c046  D3E0               shl ax,cl
01c048  03D0               add dx,ax
01c04a  D1E0               shl ax,1
01c04c  D1E0               shl ax,1
01c04e  03D0               add dx,ax
01c050  BB0020             mov bx,0x2000
01c053  8B460C             mov ax,[bp+0xc]
01c056  A90100             test ax,0x1
01c059  7405               jz 0x1c060
01c05b  03D3               add dx,bx
01c05d  BB50E0             mov bx,0xe050
01c060  895EFC             mov [bp-0x4],bx
01c063  52                 push dx
01c064  268B4508           mov ax,[es:di+0x8]
01c068  262B4504           sub ax,[es:di+0x4]
01c06c  40                 inc ax
01c06d  268A5D03           mov bl,[es:di+0x3]
01c071  32FF               xor bh,bh
01c073  F7E3               mul bx
01c075  B308               mov bl,0x8
01c077  F6F3               div bl
01c079  8ACC               mov cl,ah
01c07b  80F107             xor cl,0x7
01c07e  FEC1               inc cl
01c080  80E107             and cl,0x7
01c083  B5FF               mov ch,0xff
01c085  D2E5               shl ch,cl
01c087  80FC00             cmp ah,0x0
01c08a  7402               jz 0x1c08e
01c08c  FEC0               inc al
01c08e  32C9               xor cl,cl
01c090  2401               and al,0x1
01c092  7504               jnz 0x1c098
01c094  B1FF               mov cl,0xff
01c096  86E9               xchg ch,cl
01c098  86E9               xchg ch,cl
01c09a  894EDA             mov [bp-0x26],cx
01c09d  8B4608             mov ax,[bp+0x8]
01c0a0  2B460C             sub ax,[bp+0xc]
01c0a3  40                 inc ax
01c0a4  8946F6             mov [bp-0xa],ax
01c0a7  8B460E             mov ax,[bp+0xe]
01c0aa  26807D0301         cmp byte [es:di+0x3],0x1
01c0af  7402               jz 0x1c0b3
01c0b1  D1E0               shl ax,1
01c0b3  32E4               xor ah,ah
01c0b5  2407               and al,0x7
01c0b7  8946F8             mov [bp-0x8],ax
01c0ba  8B441E             mov ax,[si+0x1e]
01c0bd  8ED8               mov ds,ax
01c0bf  5E                 pop si
01c0c0  268B5542           mov dx,[es:di+0x42]
01c0c4  8956F4             mov [bp-0xc],dx
01c0c7  81C78000           add di,0x80
01c0cb  8B4EF8             mov cx,[bp-0x8]
01c0ce  FC                 cld
01c0cf  8B5EF4             mov bx,[bp-0xc]
01c0d2  56                 push si
01c0d3  AD                 lodsw
01c0d4  4E                 dec si
01c0d5  D3C0               rol ax,cl
01c0d7  AA                 stosb
01c0d8  4B                 dec bx
01c0d9  75F8               jnz 0x1c0d3
01c0db  8B5EDA             mov bx,[bp-0x26]
01c0de  26215DFE           and [es:di-0x2],bx
01c0e2  5E                 pop si
01c0e3  0376FC             add si,[bp-0x4]
01c0e6  8176FC50C0         xor word [bp-0x4],0xc050
01c0eb  FF4EF6             dec word [bp-0xa]
01c0ee  75DF               jnz 0x1c0cf
01c0f0  C746FE0000         mov word [bp-0x2],0x0
01c0f5  8B46FE             mov ax,[bp-0x2]
01c0f8  5F                 pop di
01c0f9  5E                 pop si
01c0fa  07                 pop es
01c0fb  1F                 pop ds
01c0fc  8BE5               mov sp,bp
01c0fe  5D                 pop bp
01c0ff  CA0E00             retf 0xe
01c102  9AC302CE1B         call 0x1bce:0x2c3
01c107  8B4418             mov ax,[si+0x18]
01c10a  B103               mov cl,0x3
01c10c  D3E8               shr ax,cl
01c10e  8946F2             mov [bp-0xe],ax
01c111  B005               mov al,0x5
01c113  BACE03             mov dx,0x3ce
01c116  EE                 out dx,al
01c117  42                 inc dx
01c118  B000               mov al,0x0
01c11a  EE                 out dx,al
01c11b  C646EC00           mov byte [bp-0x14],0x0
01c11f  B004               mov al,0x4
01c121  BACE03             mov dx,0x3ce
01c124  EE                 out dx,al
01c125  42                 inc dx
01c126  8A46EC             mov al,[bp-0x14]
01c129  EE                 out dx,al
01c12a  C646EA01           mov byte [bp-0x16],0x1
01c12e  B008               mov al,0x8
01c130  BACE03             mov dx,0x3ce
01c133  EE                 out dx,al
01c134  42                 inc dx
01c135  B0FF               mov al,0xff
01c137  EE                 out dx,al
01c138  807EEE01           cmp byte [bp-0x12],0x1
01c13c  7404               jz 0x1c142
01c13e  C646EA04           mov byte [bp-0x16],0x4
01c142  8B4420             mov ax,[si+0x20]
01c145  8B5E06             mov bx,[bp+0x6]
01c148  F7E3               mul bx
01c14a  8BD0               mov dx,ax
01c14c  8B460E             mov ax,[bp+0xe]
01c14f  B103               mov cl,0x3
01c151  D3E8               shr ax,cl
01c153  03D0               add dx,ax
01c155  8B460C             mov ax,[bp+0xc]
01c158  837EF250           cmp word [bp-0xe],byte +0x50
01c15c  7414               jz 0x1c172
01c15e  837EF264           cmp word [bp-0xe],byte +0x64
01c162  741C               jz 0x1c180
01c164  B103               mov cl,0x3
01c166  D3E0               shl ax,cl
01c168  03D0               add dx,ax
01c16a  D1E0               shl ax,1
01c16c  D1E0               shl ax,1
01c16e  03D0               add dx,ax
01c170  EB20               jmp short 0xc192
01c172  B104               mov cl,0x4
01c174  D3E0               shl ax,cl
01c176  03D0               add dx,ax
01c178  D1E0               shl ax,1
01c17a  D1E0               shl ax,1
01c17c  03D0               add dx,ax
01c17e  EB12               jmp short 0xc192
01c180  D1E0               shl ax,1
01c182  D1E0               shl ax,1
01c184  03D0               add dx,ax
01c186  D1E0               shl ax,1
01c188  D1E0               shl ax,1
01c18a  D1E0               shl ax,1
01c18c  03D0               add dx,ax
01c18e  D1E0               shl ax,1
01c190  03D0               add dx,ax
01c192  268B450A           mov ax,[es:di+0xa]
01c196  262B4506           sub ax,[es:di+0x6]
01c19a  40                 inc ax
01c19b  8946F6             mov [bp-0xa],ax
01c19e  8B460E             mov ax,[bp+0xe]
01c1a1  32E4               xor ah,ah
01c1a3  2407               and al,0x7
01c1a5  8946F8             mov [bp-0x8],ax
01c1a8  8B441E             mov ax,[si+0x1e]
01c1ab  8ED8               mov ds,ax
01c1ad  8BF2               mov si,dx
01c1af  B005               mov al,0x5
01c1b1  BACE03             mov dx,0x3ce
01c1b4  EE                 out dx,al
01c1b5  42                 inc dx
01c1b6  B000               mov al,0x0
01c1b8  EE                 out dx,al
01c1b9  81C78000           add di,0x80
01c1bd  8B4EF8             mov cx,[bp-0x8]
01c1c0  FC                 cld
01c1c1  8B5EF4             mov bx,[bp-0xc]
01c1c4  56                 push si
01c1c5  AD                 lodsw
01c1c6  4E                 dec si
01c1c7  D3C0               rol ax,cl
01c1c9  AA                 stosb
01c1ca  4B                 dec bx
01c1cb  75F8               jnz 0x1c1c5
01c1cd  5E                 pop si
01c1ce  8A56EA             mov dl,[bp-0x16]
01c1d1  FE46EC             inc byte [bp-0x14]
01c1d4  3856EC             cmp [bp-0x14],dl
01c1d7  750E               jnz 0x1c1e7
01c1d9  C646EC00           mov byte [bp-0x14],0x0
01c1dd  0376F2             add si,[bp-0xe]
01c1e0  FF4EF6             dec word [bp-0xa]
01c1e3  7502               jnz 0x1c1e7
01c1e5  EB0D               jmp short 0xc1f4
01c1e7  B004               mov al,0x4
01c1e9  BACE03             mov dx,0x3ce
01c1ec  EE                 out dx,al
01c1ed  42                 inc dx
01c1ee  8A46EC             mov al,[bp-0x14]
01c1f1  EE                 out dx,al
01c1f2  EBCD               jmp short 0xc1c1
01c1f4  B008               mov al,0x8
01c1f6  BACE03             mov dx,0x3ce
01c1f9  EE                 out dx,al
01c1fa  42                 inc dx
01c1fb  B0FF               mov al,0xff
01c1fd  EE                 out dx,al
01c1fe  C746FE0000         mov word [bp-0x2],0x0
01c203  8B46FE             mov ax,[bp-0x2]
01c206  5F                 pop di
01c207  5E                 pop si
01c208  07                 pop es
01c209  1F                 pop ds
01c20a  8BE5               mov sp,bp
01c20c  5D                 pop bp
01c20d  CA0E00             retf 0xe
01c210  9AC302CE1B         call 0x1bce:0x2c3
01c215  8B4418             mov ax,[si+0x18]
01c218  8946F2             mov [bp-0xe],ax
01c21b  8B460C             mov ax,[bp+0xc]
01c21e  86E0               xchg ah,al
01c220  8BD0               mov dx,ax
01c222  D1E8               shr ax,1
01c224  D1E8               shr ax,1
01c226  03D0               add dx,ax
01c228  8B460E             mov ax,[bp+0xe]
01c22b  03D0               add dx,ax
01c22d  268B450A           mov ax,[es:di+0xa]
01c231  262B4506           sub ax,[es:di+0x6]
01c235  40                 inc ax
01c236  8946F6             mov [bp-0xa],ax
01c239  8B441E             mov ax,[si+0x1e]
01c23c  8ED8               mov ds,ax
01c23e  8BF2               mov si,dx
01c240  8B5EF2             mov bx,[bp-0xe]
01c243  2B5EF4             sub bx,[bp-0xc]
01c246  D16EF4             shr word [bp-0xc],1
01c249  81C78000           add di,0x80
01c24d  FC                 cld
01c24e  8B4EF4             mov cx,[bp-0xc]
01c251  F3A5               rep movsw
01c253  03F3               add si,bx
01c255  FF4EF6             dec word [bp-0xa]
01c258  75F4               jnz 0x1c24e
01c25a  C746FE0000         mov word [bp-0x2],0x0
01c25f  8B46FE             mov ax,[bp-0x2]
01c262  5F                 pop di
01c263  5E                 pop si
01c264  07                 pop es
01c265  1F                 pop ds
01c266  8BE5               mov sp,bp
01c268  5D                 pop bp
01c269  CA0E00             retf 0xe
01c26c  9AC302CE1B         call 0x1bce:0x2c3
01c271  C746F25A00         mov word [bp-0xe],0x5a
01c276  8B460C             mov ax,[bp+0xc]
01c279  32E4               xor ah,ah
01c27b  2403               and al,0x3
01c27d  C646FA04           mov byte [bp-0x6],0x4
01c281  2846FA             sub [bp-0x6],al
01c284  8B4420             mov ax,[si+0x20]
01c287  8B5E06             mov bx,[bp+0x6]
01c28a  F7E3               mul bx
01c28c  8BC8               mov cx,ax
01c28e  8B460C             mov ax,[bp+0xc]
01c291  8B5E0E             mov bx,[bp+0xe]
01c294  D1E8               shr ax,1
01c296  D1DB               rcr bx,1
01c298  D1E8               shr ax,1
01c29a  D1DB               rcr bx,1
01c29c  D1EB               shr bx,1
01c29e  B45A               mov ah,0x5a
01c2a0  F6E4               mul ah
01c2a2  03D8               add bx,ax
01c2a4  03CB               add cx,bx
01c2a6  8BD1               mov dx,cx
01c2a8  268B4508           mov ax,[es:di+0x8]
01c2ac  262B4504           sub ax,[es:di+0x4]
01c2b0  40                 inc ax
01c2b1  B308               mov bl,0x8
01c2b3  F6F3               div bl
01c2b5  8ACC               mov cl,ah
01c2b7  80F107             xor cl,0x7
01c2ba  FEC1               inc cl
01c2bc  80E107             and cl,0x7
01c2bf  B5FF               mov ch,0xff
01c2c1  D2E5               shl ch,cl
01c2c3  80FC00             cmp ah,0x0
01c2c6  7402               jz 0x1c2ca
01c2c8  FEC0               inc al
01c2ca  32C9               xor cl,cl
01c2cc  2401               and al,0x1
01c2ce  7504               jnz 0x1c2d4
01c2d0  B1FF               mov cl,0xff
01c2d2  86E9               xchg ch,cl
01c2d4  86E9               xchg ch,cl
01c2d6  894EDA             mov [bp-0x26],cx
01c2d9  268B450A           mov ax,[es:di+0xa]
01c2dd  262B4506           sub ax,[es:di+0x6]
01c2e1  40                 inc ax
01c2e2  8946F6             mov [bp-0xa],ax
01c2e5  8B460E             mov ax,[bp+0xe]
01c2e8  32E4               xor ah,ah
01c2ea  2407               and al,0x7
01c2ec  8946F8             mov [bp-0x8],ax
01c2ef  8B441E             mov ax,[si+0x1e]
01c2f2  8ED8               mov ds,ax
01c2f4  8BF2               mov si,dx
01c2f6  81C78000           add di,0x80
01c2fa  8B4EF8             mov cx,[bp-0x8]
01c2fd  FC                 cld
01c2fe  8B5EF4             mov bx,[bp-0xc]
01c301  56                 push si
01c302  AD                 lodsw
01c303  4E                 dec si
01c304  D3C0               rol ax,cl
01c306  AA                 stosb
01c307  4B                 dec bx
01c308  75F8               jnz 0x1c302
01c30a  8B5EDA             mov bx,[bp-0x26]
01c30d  26215DFE           and [es:di-0x2],bx
01c311  5E                 pop si
01c312  81C60020           add si,0x2000
01c316  FE4EFA             dec byte [bp-0x6]
01c319  7508               jnz 0x1c323
01c31b  81EEA67F           sub si,0x7fa6
01c31f  C646FA04           mov byte [bp-0x6],0x4
01c323  FF4EF6             dec word [bp-0xa]
01c326  75D6               jnz 0x1c2fe
01c328  C746FE0000         mov word [bp-0x2],0x0
01c32d  8B46FE             mov ax,[bp-0x2]
01c330  5F                 pop di
01c331  5E                 pop si
01c332  07                 pop es
01c333  1F                 pop ds
01c334  8BE5               mov sp,bp
01c336  5D                 pop bp
01c337  CA0E00             retf 0xe
01c33a  9AC302CE1B         call 0x1bce:0x2c3
01c33f  8B4418             mov ax,[si+0x18]
01c342  8946F2             mov [bp-0xe],ax
01c345  8B460C             mov ax,[bp+0xc]
01c348  8BD8               mov bx,ax
01c34a  B105               mov cl,0x5
01c34c  D3EB               shr bx,cl
01c34e  885EE6             mov [bp-0x1a],bl
01c351  D3E3               shl bx,cl
01c353  2BC3               sub ax,bx
01c355  86E0               xchg ah,al
01c357  D1E0               shl ax,1
01c359  8BD0               mov dx,ax
01c35b  D1E8               shr ax,1
01c35d  D1E8               shr ax,1
01c35f  03D0               add dx,ax
01c361  8B460E             mov ax,[bp+0xe]
01c364  03D0               add dx,ax
01c366  268B450A           mov ax,[es:di+0xa]
01c36a  262B4506           sub ax,[es:di+0x6]
01c36e  40                 inc ax
01c36f  8946F6             mov [bp-0xa],ax
01c372  8B441E             mov ax,[si+0x1e]
01c375  8ED8               mov ds,ax
01c377  8BF2               mov si,dx
01c379  B00F               mov al,0xf
01c37b  BACE03             mov dx,0x3ce
01c37e  EE                 out dx,al
01c37f  42                 inc dx
01c380  B005               mov al,0x5
01c382  EE                 out dx,al
01c383  8A46E6             mov al,[bp-0x1a]
01c386  8AE0               mov ah,al
01c388  D0E0               shl al,1
01c38a  D0E0               shl al,1
01c38c  02C4               add al,ah
01c38e  8846E6             mov [bp-0x1a],al
01c391  B009               mov al,0x9
01c393  BACE03             mov dx,0x3ce
01c396  EE                 out dx,al
01c397  42                 inc dx
01c398  8A46E6             mov al,[bp-0x1a]
01c39b  EE                 out dx,al
01c39c  8B5EF2             mov bx,[bp-0xe]
01c39f  2B5EF4             sub bx,[bp-0xc]
01c3a2  D16EF4             shr word [bp-0xc],1
01c3a5  81C78000           add di,0x80
01c3a9  FC                 cld
01c3aa  8B4EF4             mov cx,[bp-0xc]
01c3ad  F3A5               rep movsw
01c3af  03F3               add si,bx
01c3b1  81FE0050           cmp si,0x5000
01c3b5  7218               jc 0x1c3cf
01c3b7  53                 push bx
01c3b8  8A7EE6             mov bh,[bp-0x1a]
01c3bb  80C705             add bh,0x5
01c3be  887EE6             mov [bp-0x1a],bh
01c3c1  B009               mov al,0x9
01c3c3  BACE03             mov dx,0x3ce
01c3c6  EE                 out dx,al
01c3c7  42                 inc dx
01c3c8  8AC7               mov al,bh
01c3ca  EE                 out dx,al
01c3cb  5B                 pop bx
01c3cc  8B760E             mov si,[bp+0xe]
01c3cf  FF4EF6             dec word [bp-0xa]
01c3d2  75D6               jnz 0x1c3aa
01c3d4  C746FE0000         mov word [bp-0x2],0x0
01c3d9  8B46FE             mov ax,[bp-0x2]
01c3dc  5F                 pop di
01c3dd  5E                 pop si
01c3de  07                 pop es
01c3df  1F                 pop ds
01c3e0  8BE5               mov sp,bp
01c3e2  5D                 pop bp
01c3e3  CA0E00             retf 0xe
01c3e6  9AC302CE1B         call 0x1bce:0x2c3
01c3eb  8B4418             mov ax,[si+0x18]
01c3ee  8946F2             mov [bp-0xe],ax
01c3f1  8B46F2             mov ax,[bp-0xe]
01c3f4  8B5E0C             mov bx,[bp+0xc]
01c3f7  F7E3               mul bx
01c3f9  8B5E0E             mov bx,[bp+0xe]
01c3fc  03C3               add ax,bx
01c3fe  83D200             adc dx,byte +0x0
01c401  8856E6             mov [bp-0x1a],dl
01c404  8BD0               mov dx,ax
01c406  268B450A           mov ax,[es:di+0xa]
01c40a  262B4506           sub ax,[es:di+0x6]
01c40e  40                 inc ax
01c40f  8946F6             mov [bp-0xa],ax
01c412  8B441E             mov ax,[si+0x1e]
01c415  8ED8               mov ds,ax
01c417  8BF2               mov si,dx
01c419  50                 push ax
01c41a  8A46E6             mov al,[bp-0x1a]
01c41d  8AE0               mov ah,al
01c41f  D0E4               shl ah,1
01c421  D0E4               shl ah,1
01c423  D0E4               shl ah,1
01c425  0AC4               or al,ah
01c427  0C40               or al,0x40
01c429  BACD03             mov dx,0x3cd
01c42c  EE                 out dx,al
01c42d  58                 pop ax
01c42e  8B5EF2             mov bx,[bp-0xe]
01c431  2B5EF4             sub bx,[bp-0xc]
01c434  81C78000           add di,0x80
01c438  FC                 cld
01c439  8B4EF4             mov cx,[bp-0xc]
01c43c  81FE00FC           cmp si,0xfc00
01c440  7222               jc 0x1c464
01c442  A4                 movsb
01c443  83FE00             cmp si,byte +0x0
01c446  7518               jnz 0x1c460
01c448  FE46E6             inc byte [bp-0x1a]
01c44b  50                 push ax
01c44c  8A46E6             mov al,[bp-0x1a]
01c44f  8AE0               mov ah,al
01c451  D0E4               shl ah,1
01c453  D0E4               shl ah,1
01c455  D0E4               shl ah,1
01c457  0AC4               or al,ah
01c459  0C40               or al,0x40
01c45b  BACD03             mov dx,0x3cd
01c45e  EE                 out dx,al
01c45f  58                 pop ax
01c460  E2E0               loop 0xc442
01c462  EB04               jmp short 0xc468
01c464  D1E9               shr cx,1
01c466  F3A5               rep movsw
01c468  03F3               add si,bx
01c46a  7318               jnc 0x1c484
01c46c  FE46E6             inc byte [bp-0x1a]
01c46f  50                 push ax
01c470  8A46E6             mov al,[bp-0x1a]
01c473  8AE0               mov ah,al
01c475  D0E4               shl ah,1
01c477  D0E4               shl ah,1
01c479  D0E4               shl ah,1
01c47b  0AC4               or al,ah
01c47d  0C40               or al,0x40
01c47f  BACD03             mov dx,0x3cd
01c482  EE                 out dx,al
01c483  58                 pop ax
01c484  FF4EF6             dec word [bp-0xa]
01c487  75B0               jnz 0x1c439
01c489  C746FE0000         mov word [bp-0x2],0x0
01c48e  8B46FE             mov ax,[bp-0x2]
01c491  5F                 pop di
01c492  5E                 pop si
01c493  07                 pop es
01c494  1F                 pop ds
01c495  8BE5               mov sp,bp
01c497  5D                 pop bp
01c498  CA0E00             retf 0xe
01c49b  9AC302CE1B         call 0x1bce:0x2c3
01c4a0  8B4418             mov ax,[si+0x18]
01c4a3  8946F2             mov [bp-0xe],ax
01c4a6  8B46F2             mov ax,[bp-0xe]
01c4a9  8B5E0C             mov bx,[bp+0xc]
01c4ac  F7E3               mul bx
01c4ae  8B5E0E             mov bx,[bp+0xe]
01c4b1  03C3               add ax,bx
01c4b3  83D200             adc dx,byte +0x0
01c4b6  8856E6             mov [bp-0x1a],dl
01c4b9  8BD0               mov dx,ax
01c4bb  268B450A           mov ax,[es:di+0xa]
01c4bf  262B4506           sub ax,[es:di+0x6]
01c4c3  40                 inc ax
01c4c4  8946F6             mov [bp-0xa],ax
01c4c7  8B441E             mov ax,[si+0x1e]
01c4ca  8ED8               mov ds,ax
01c4cc  8BF2               mov si,dx
01c4ce  B006               mov al,0x6
01c4d0  BAC403             mov dx,0x3c4
01c4d3  EE                 out dx,al
01c4d4  42                 inc dx
01c4d5  B0EA               mov al,0xea
01c4d7  EE                 out dx,al
01c4d8  50                 push ax
01c4d9  53                 push bx
01c4da  8A7EE6             mov bh,[bp-0x1a]
01c4dd  8ADF               mov bl,bh
01c4df  80E301             and bl,0x1
01c4e2  B0F9               mov al,0xf9
01c4e4  BAC403             mov dx,0x3c4
01c4e7  EE                 out dx,al
01c4e8  42                 inc dx
01c4e9  8AC3               mov al,bl
01c4eb  EE                 out dx,al
01c4ec  8ADF               mov bl,bh
01c4ee  80E302             and bl,0x2
01c4f1  D0E3               shl bl,1
01c4f3  D0E3               shl bl,1
01c4f5  D0E3               shl bl,1
01c4f7  D0E3               shl bl,1
01c4f9  BACC03             mov dx,0x3cc
01c4fc  EC                 in al,dx
01c4fd  24DF               and al,0xdf
01c4ff  0AD8               or bl,al
01c501  8AC3               mov al,bl
01c503  BAC203             mov dx,0x3c2
01c506  EE                 out dx,al
01c507  B0F6               mov al,0xf6
01c509  BAC403             mov dx,0x3c4
01c50c  EE                 out dx,al
01c50d  42                 inc dx
01c50e  EC                 in al,dx
01c50f  8ADF               mov bl,bh
01c511  D0EB               shr bl,1
01c513  D0EB               shr bl,1
01c515  80C307             add bl,0x7
01c518  F6D3               not bl
01c51a  80E305             and bl,0x5
01c51d  24F0               and al,0xf0
01c51f  0AC3               or al,bl
01c521  EE                 out dx,al
01c522  5B                 pop bx
01c523  58                 pop ax
01c524  8B5EF2             mov bx,[bp-0xe]
01c527  2B5EF4             sub bx,[bp-0xc]
01c52a  81C78000           add di,0x80
01c52e  FC                 cld
01c52f  8B4EF4             mov cx,[bp-0xc]
01c532  81FE00FC           cmp si,0xfc00
01c536  7259               jc 0x1c591
01c538  A4                 movsb
01c539  83FE00             cmp si,byte +0x0
01c53c  754F               jnz 0x1c58d
01c53e  FE46E6             inc byte [bp-0x1a]
01c541  50                 push ax
01c542  53                 push bx
01c543  8A7EE6             mov bh,[bp-0x1a]
01c546  8ADF               mov bl,bh
01c548  80E301             and bl,0x1
01c54b  B0F9               mov al,0xf9
01c54d  BAC403             mov dx,0x3c4
01c550  EE                 out dx,al
01c551  42                 inc dx
01c552  8AC3               mov al,bl
01c554  EE                 out dx,al
01c555  8ADF               mov bl,bh
01c557  80E302             and bl,0x2
01c55a  D0E3               shl bl,1
01c55c  D0E3               shl bl,1
01c55e  D0E3               shl bl,1
01c560  D0E3               shl bl,1
01c562  BACC03             mov dx,0x3cc
01c565  EC                 in al,dx
01c566  24DF               and al,0xdf
01c568  0AD8               or bl,al
01c56a  8AC3               mov al,bl
01c56c  BAC203             mov dx,0x3c2
01c56f  EE                 out dx,al
01c570  B0F6               mov al,0xf6
01c572  BAC403             mov dx,0x3c4
01c575  EE                 out dx,al
01c576  42                 inc dx
01c577  EC                 in al,dx
01c578  8ADF               mov bl,bh
01c57a  D0EB               shr bl,1
01c57c  D0EB               shr bl,1
01c57e  80C307             add bl,0x7
01c581  F6D3               not bl
01c583  80E305             and bl,0x5
01c586  24F0               and al,0xf0
01c588  0AC3               or al,bl
01c58a  EE                 out dx,al
01c58b  5B                 pop bx
01c58c  58                 pop ax
01c58d  E2A9               loop 0xc538
01c58f  EB04               jmp short 0xc595
01c591  D1E9               shr cx,1
01c593  F3A5               rep movsw
01c595  03F3               add si,bx
01c597  734F               jnc 0x1c5e8
01c599  FE46E6             inc byte [bp-0x1a]
01c59c  50                 push ax
01c59d  53                 push bx
01c59e  8A7EE6             mov bh,[bp-0x1a]
01c5a1  8ADF               mov bl,bh
01c5a3  80E301             and bl,0x1
01c5a6  B0F9               mov al,0xf9
01c5a8  BAC403             mov dx,0x3c4
01c5ab  EE                 out dx,al
01c5ac  42                 inc dx
01c5ad  8AC3               mov al,bl
01c5af  EE                 out dx,al
01c5b0  8ADF               mov bl,bh
01c5b2  80E302             and bl,0x2
01c5b5  D0E3               shl bl,1
01c5b7  D0E3               shl bl,1
01c5b9  D0E3               shl bl,1
01c5bb  D0E3               shl bl,1
01c5bd  BACC03             mov dx,0x3cc
01c5c0  EC                 in al,dx
01c5c1  24DF               and al,0xdf
01c5c3  0AD8               or bl,al
01c5c5  8AC3               mov al,bl
01c5c7  BAC203             mov dx,0x3c2
01c5ca  EE                 out dx,al
01c5cb  B0F6               mov al,0xf6
01c5cd  BAC403             mov dx,0x3c4
01c5d0  EE                 out dx,al
01c5d1  42                 inc dx
01c5d2  EC                 in al,dx
01c5d3  8ADF               mov bl,bh
01c5d5  D0EB               shr bl,1
01c5d7  D0EB               shr bl,1
01c5d9  80C307             add bl,0x7
01c5dc  F6D3               not bl
01c5de  80E305             and bl,0x5
01c5e1  24F0               and al,0xf0
01c5e3  0AC3               or al,bl
01c5e5  EE                 out dx,al
01c5e6  5B                 pop bx
01c5e7  58                 pop ax
01c5e8  FF4EF6             dec word [bp-0xa]
01c5eb  7403               jz 0x1c5f0
01c5ed  E93FFF             jmp 0x1c52f
01c5f0  50                 push ax
01c5f1  53                 push bx
01c5f2  B700               mov bh,0x0
01c5f4  8ADF               mov bl,bh
01c5f6  80E301             and bl,0x1
01c5f9  B0F9               mov al,0xf9
01c5fb  BAC403             mov dx,0x3c4
01c5fe  EE                 out dx,al
01c5ff  42                 inc dx
01c600  8AC3               mov al,bl
01c602  EE                 out dx,al
01c603  8ADF               mov bl,bh
01c605  80E302             and bl,0x2
01c608  D0E3               shl bl,1
01c60a  D0E3               shl bl,1
01c60c  D0E3               shl bl,1
01c60e  D0E3               shl bl,1
01c610  BACC03             mov dx,0x3cc
01c613  EC                 in al,dx
01c614  24DF               and al,0xdf
01c616  0AD8               or bl,al
01c618  8AC3               mov al,bl
01c61a  BAC203             mov dx,0x3c2
01c61d  EE                 out dx,al
01c61e  B0F6               mov al,0xf6
01c620  BAC403             mov dx,0x3c4
01c623  EE                 out dx,al
01c624  42                 inc dx
01c625  EC                 in al,dx
01c626  8ADF               mov bl,bh
01c628  D0EB               shr bl,1
01c62a  D0EB               shr bl,1
01c62c  80C307             add bl,0x7
01c62f  F6D3               not bl
01c631  80E305             and bl,0x5
01c634  24F0               and al,0xf0
01c636  0AC3               or al,bl
01c638  EE                 out dx,al
01c639  5B                 pop bx
01c63a  58                 pop ax
01c63b  B006               mov al,0x6
01c63d  BAC403             mov dx,0x3c4
01c640  EE                 out dx,al
01c641  42                 inc dx
01c642  B0AE               mov al,0xae
01c644  EE                 out dx,al
01c645  C746FE0000         mov word [bp-0x2],0x0
01c64a  8B46FE             mov ax,[bp-0x2]
01c64d  5F                 pop di
01c64e  5E                 pop si
01c64f  07                 pop es
