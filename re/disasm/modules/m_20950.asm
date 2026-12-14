020950  8B46FE             mov ax,[bp-0x2]
020953  5F                 pop di
020954  5E                 pop si
020955  07                 pop es
020956  1F                 pop ds
020957  8BE5               mov sp,bp
020959  5D                 pop bp
02095a  CA0A00             retf 0xa
02095d  008B46F6           add [bp+di-0x9ba],cl
020961  33D2               xor dx,dx
020963  8B5EF0             mov bx,[bp-0x10]
020966  F7F3               div bx
020968  83FA00             cmp dx,byte +0x0
02096b  7501               jnz 0x2096e
02096d  48                 dec ax
02096e  8946D6             mov [bp-0x2a],ax
020971  8B46F8             mov ax,[bp-0x8]
020974  33D2               xor dx,dx
020976  F7F3               div bx
020978  83FA00             cmp dx,byte +0x0
02097b  7501               jnz 0x2097e
02097d  48                 dec ax
02097e  8946D8             mov [bp-0x28],ax
020981  8B46F0             mov ax,[bp-0x10]
020984  2946F8             sub [bp-0x8],ax
020987  2946F6             sub [bp-0xa],ax
02098a  CB                 retf
02098b  51                 push cx
02098c  8B460E             mov ax,[bp+0xe]
02098f  50                 push ax
020990  8B460C             mov ax,[bp+0xc]
020993  50                 push ax
020994  8BC6               mov ax,si
020996  8B5EF0             mov bx,[bp-0x10]
020999  F7E3               mul bx
02099b  3B46F8             cmp ax,[bp-0x8]
02099e  7203               jc 0x209a3
0209a0  8B46F8             mov ax,[bp-0x8]
0209a3  8BC8               mov cx,ax
0209a5  50                 push ax
0209a6  8BC7               mov ax,di
0209a8  F7E3               mul bx
0209aa  3B46F6             cmp ax,[bp-0xa]
0209ad  7203               jc 0x209b2
0209af  8B46F6             mov ax,[bp-0xa]
0209b2  8BD0               mov dx,ax
0209b4  50                 push ax
0209b5  034E0A             add cx,[bp+0xa]
0209b8  51                 push cx
0209b9  035608             add dx,[bp+0x8]
0209bc  52                 push dx
0209bd  034EF0             add cx,[bp-0x10]
0209c0  49                 dec cx
0209c1  51                 push cx
0209c2  0356F0             add dx,[bp-0x10]
0209c5  4A                 dec dx
0209c6  52                 push dx
0209c7  8B46EE             mov ax,[bp-0x12]
0209ca  50                 push ax
0209cb  9A0400251A         call 0x1a25:0x4
0209d0  59                 pop cx
0209d1  CB                 retf
0209d2  8B46F6             mov ax,[bp-0xa]
0209d5  0346F8             add ax,[bp-0x8]
0209d8  8B5EF0             mov bx,[bp-0x10]
0209db  33D2               xor dx,dx
0209dd  F7F3               div bx
0209df  8946E4             mov [bp-0x1c],ax
0209e2  9A0E009520         call 0x2095:0xe
0209e7  8B4606             mov ax,[bp+0x6]
0209ea  3D0600             cmp ax,0x6
0209ed  7503               jnz 0x209f2
0209ef  E9A700             jmp 0x20a99
0209f2  3D0900             cmp ax,0x9
0209f5  7503               jnz 0x209fa
0209f7  E9EB00             jmp 0x20ae5
0209fa  3D0500             cmp ax,0x5
0209fd  7502               jnz 0x20a01
0209ff  EB4D               jmp short 0xa4e
020a01  BE0000             mov si,0x0
020a04  BF0000             mov di,0x0
020a07  8976DC             mov [bp-0x24],si
020a0a  8B4EE4             mov cx,[bp-0x1c]
020a0d  9A3B009520         call 0x2095:0x3b
020a12  83FE00             cmp si,byte +0x0
020a15  7409               jz 0x20a20
020a17  3B7ED6             cmp di,[bp-0x2a]
020a1a  7404               jz 0x20a20
020a1c  4E                 dec si
020a1d  47                 inc di
020a1e  EBED               jmp short 0xa0d
020a20  8B46F4             mov ax,[bp-0xc]
020a23  50                 push ax
020a24  9A9200D520         call 0x20d5:0x92
020a29  7303               jnc 0x20a2e
020a2b  E90201             jmp 0x20b30
020a2e  8B76DC             mov si,[bp-0x24]
020a31  46                 inc si
020a32  8976DC             mov [bp-0x24],si
020a35  33FF               xor di,di
020a37  3B76D8             cmp si,[bp-0x28]
020a3a  7E08               jng 0x20a44
020a3c  8BFE               mov di,si
020a3e  2B7ED8             sub di,[bp-0x28]
020a41  8B76D8             mov si,[bp-0x28]
020a44  E2C7               loop 0xa0d
020a46  C746FE0000         mov word [bp-0x2],0x0
020a4b  E9E500             jmp 0x20b33
020a4e  8B76D8             mov si,[bp-0x28]
020a51  8B7ED6             mov di,[bp-0x2a]
020a54  8976DC             mov [bp-0x24],si
020a57  8B4EE4             mov cx,[bp-0x1c]
020a5a  9A3B009520         call 0x2095:0x3b
020a5f  3B76D8             cmp si,[bp-0x28]
020a62  7409               jz 0x20a6d
020a64  83FF00             cmp di,byte +0x0
020a67  7404               jz 0x20a6d
020a69  46                 inc si
020a6a  4F                 dec di
020a6b  EBED               jmp short 0xa5a
020a6d  8B46F4             mov ax,[bp-0xc]
020a70  50                 push ax
020a71  9A9200D520         call 0x20d5:0x92
020a76  7303               jnc 0x20a7b
020a78  E9B500             jmp 0x20b30
020a7b  8B76DC             mov si,[bp-0x24]
020a7e  4E                 dec si
020a7f  8976DC             mov [bp-0x24],si
020a82  8B7ED6             mov di,[bp-0x2a]
020a85  83FE00             cmp si,byte +0x0
020a88  7D05               jnl 0x20a8f
020a8a  03FE               add di,si
020a8c  BE0000             mov si,0x0
020a8f  E2C9               loop 0xa5a
020a91  C746FE0000         mov word [bp-0x2],0x0
020a96  E99A00             jmp 0x20b33
020a99  BE0000             mov si,0x0
020a9c  8B7ED6             mov di,[bp-0x2a]
020a9f  8976DC             mov [bp-0x24],si
020aa2  8B4EE4             mov cx,[bp-0x1c]
020aa5  9A3B009520         call 0x2095:0x3b
020aaa  83FE00             cmp si,byte +0x0
020aad  7409               jz 0x20ab8
020aaf  83FF00             cmp di,byte +0x0
020ab2  7404               jz 0x20ab8
020ab4  4E                 dec si
020ab5  4F                 dec di
020ab6  EBED               jmp short 0xaa5
020ab8  8B46F4             mov ax,[bp-0xc]
020abb  50                 push ax
020abc  9A9200D520         call 0x20d5:0x92
020ac1  7302               jnc 0x20ac5
020ac3  EB6B               jmp short 0xb30
020ac5  8B76DC             mov si,[bp-0x24]
020ac8  46                 inc si
020ac9  8976DC             mov [bp-0x24],si
020acc  8B7ED6             mov di,[bp-0x2a]
020acf  3B76D8             cmp si,[bp-0x28]
020ad2  7E08               jng 0x20adc
020ad4  2B76D8             sub si,[bp-0x28]
020ad7  2BFE               sub di,si
020ad9  8B76D8             mov si,[bp-0x28]
020adc  E2C7               loop 0xaa5
020ade  C746FE0000         mov word [bp-0x2],0x0
020ae3  EB4E               jmp short 0xb33
020ae5  8B76D8             mov si,[bp-0x28]
020ae8  BF0000             mov di,0x0
020aeb  8976DC             mov [bp-0x24],si
020aee  8B4EE4             mov cx,[bp-0x1c]
020af1  9A3B009520         call 0x2095:0x3b
020af6  3B76D8             cmp si,[bp-0x28]
020af9  7409               jz 0x20b04
020afb  3B7ED6             cmp di,[bp-0x2a]
020afe  7404               jz 0x20b04
020b00  46                 inc si
020b01  47                 inc di
020b02  EBED               jmp short 0xaf1
020b04  8B46F4             mov ax,[bp-0xc]
020b07  50                 push ax
020b08  9A9200D520         call 0x20d5:0x92
020b0d  7302               jnc 0x20b11
020b0f  EB1F               jmp short 0xb30
020b11  8B76DC             mov si,[bp-0x24]
020b14  4E                 dec si
020b15  8976DC             mov [bp-0x24],si
020b18  BF0000             mov di,0x0
020b1b  83FE00             cmp si,byte +0x0
020b1e  7D07               jnl 0x20b27
020b20  F7DE               neg si
020b22  03FE               add di,si
020b24  BE0000             mov si,0x0
020b27  E2C8               loop 0xaf1
020b29  C746FE0000         mov word [bp-0x2],0x0
020b2e  EB03               jmp short 0xb33
020b30  8946FE             mov [bp-0x2],ax
020b33  8B46FE             mov ax,[bp-0x2]
020b36  5F                 pop di
020b37  5E                 pop si
020b38  07                 pop es
020b39  1F                 pop ds
020b3a  8BE5               mov sp,bp
020b3c  5D                 pop bp
020b3d  CA0A00             retf 0xa
020b40  9A0E009520         call 0x2095:0xe
020b45  8B46D8             mov ax,[bp-0x28]
020b48  D1E8               shr ax,1
020b4a  8946E6             mov [bp-0x1a],ax
020b4d  8B5ED6             mov bx,[bp-0x2a]
020b50  D1EB               shr bx,1
020b52  895EE8             mov [bp-0x18],bx
020b55  3BC3               cmp ax,bx
020b57  7E02               jng 0x20b5b
020b59  8BC3               mov ax,bx
020b5b  40                 inc ax
020b5c  8946E4             mov [bp-0x1c],ax
020b5f  8B4606             mov ax,[bp+0x6]
020b62  3D0200             cmp ax,0x2
020b65  7503               jnz 0x20b6a
020b67  E99F00             jmp 0x20c09
020b6a  8B76E4             mov si,[bp-0x1c]
020b6d  4E                 dec si
020b6e  8976DC             mov [bp-0x24],si
020b71  8BFE               mov di,si
020b73  897EDA             mov [bp-0x26],di
020b76  8B46D8             mov ax,[bp-0x28]
020b79  2B46E4             sub ax,[bp-0x1c]
020b7c  40                 inc ax
020b7d  8946D8             mov [bp-0x28],ax
020b80  8B46D6             mov ax,[bp-0x2a]
020b83  2B46E4             sub ax,[bp-0x1c]
020b86  40                 inc ax
020b87  8946D6             mov [bp-0x2a],ax
020b8a  8B4EE4             mov cx,[bp-0x1c]
020b8d  3B76D8             cmp si,[bp-0x28]
020b90  7414               jz 0x20ba6
020b92  46                 inc si
020b93  9A3B009520         call 0x2095:0x3b
020b98  8B46F4             mov ax,[bp-0xc]
020b9b  50                 push ax
020b9c  9A9200D520         call 0x20d5:0x92
020ba1  73EA               jnc 0x20b8d
020ba3  E9E900             jmp 0x20c8f
020ba6  3B7ED6             cmp di,[bp-0x2a]
020ba9  7414               jz 0x20bbf
020bab  47                 inc di
020bac  9A3B009520         call 0x2095:0x3b
020bb1  8B46F4             mov ax,[bp-0xc]
020bb4  50                 push ax
020bb5  9A9200D520         call 0x20d5:0x92
020bba  73EA               jnc 0x20ba6
020bbc  E9D000             jmp 0x20c8f
020bbf  3B76DC             cmp si,[bp-0x24]
020bc2  7414               jz 0x20bd8
020bc4  4E                 dec si
020bc5  9A3B009520         call 0x2095:0x3b
020bca  8B46F4             mov ax,[bp-0xc]
020bcd  50                 push ax
020bce  9A9200D520         call 0x20d5:0x92
020bd3  73EA               jnc 0x20bbf
020bd5  E9B700             jmp 0x20c8f
020bd8  9A3B009520         call 0x2095:0x3b
020bdd  3B7EDA             cmp di,[bp-0x26]
020be0  740F               jz 0x20bf1
020be2  4F                 dec di
020be3  8B46F4             mov ax,[bp-0xc]
020be6  50                 push ax
020be7  9A9200D520         call 0x20d5:0x92
020bec  73EA               jnc 0x20bd8
020bee  E99E00             jmp 0x20c8f
020bf1  4E                 dec si
020bf2  8976DC             mov [bp-0x24],si
020bf5  4F                 dec di
020bf6  897EDA             mov [bp-0x26],di
020bf9  FF46D8             inc word [bp-0x28]
020bfc  FF46D6             inc word [bp-0x2a]
020bff  E28C               loop 0xb8d
020c01  C746FE0000         mov word [bp-0x2],0x0
020c06  E98900             jmp 0x20c92
020c09  BE0000             mov si,0x0
020c0c  8976DC             mov [bp-0x24],si
020c0f  BF0000             mov di,0x0
020c12  897EDA             mov [bp-0x26],di
020c15  8B4EE4             mov cx,[bp-0x1c]
020c18  9A3B009520         call 0x2095:0x3b
020c1d  3B76D8             cmp si,[bp-0x28]
020c20  740E               jz 0x20c30
020c22  46                 inc si
020c23  8B46F4             mov ax,[bp-0xc]
020c26  50                 push ax
020c27  9A9200D520         call 0x20d5:0x92
020c2c  73EA               jnc 0x20c18
020c2e  EB5F               jmp short 0xc8f
020c30  3B7ED6             cmp di,[bp-0x2a]
020c33  7413               jz 0x20c48
020c35  47                 inc di
020c36  9A3B009520         call 0x2095:0x3b
020c3b  8B46F4             mov ax,[bp-0xc]
020c3e  50                 push ax
020c3f  9A9200D520         call 0x20d5:0x92
020c44  73EA               jnc 0x20c30
020c46  EB47               jmp short 0xc8f
020c48  3B76DC             cmp si,[bp-0x24]
020c4b  7413               jz 0x20c60
020c4d  4E                 dec si
020c4e  9A3B009520         call 0x2095:0x3b
020c53  8B46F4             mov ax,[bp-0xc]
020c56  50                 push ax
020c57  9A9200D520         call 0x20d5:0x92
020c5c  73EA               jnc 0x20c48
020c5e  EB2F               jmp short 0xc8f
020c60  3B7EDA             cmp di,[bp-0x26]
020c63  7413               jz 0x20c78
020c65  4F                 dec di
020c66  9A3B009520         call 0x2095:0x3b
020c6b  8B46F4             mov ax,[bp-0xc]
020c6e  50                 push ax
020c6f  9A9200D520         call 0x20d5:0x92
020c74  73EA               jnc 0x20c60
020c76  EB17               jmp short 0xc8f
020c78  46                 inc si
020c79  8976DC             mov [bp-0x24],si
020c7c  47                 inc di
020c7d  897EDA             mov [bp-0x26],di
020c80  FF4ED8             dec word [bp-0x28]
020c83  FF4ED6             dec word [bp-0x2a]
020c86  E290               loop 0xc18
020c88  C746FE0000         mov word [bp-0x2],0x0
020c8d  EB03               jmp short 0xc92
020c8f  8946FE             mov [bp-0x2],ax
020c92  8B46FE             mov ax,[bp-0x2]
020c95  5F                 pop di
020c96  5E                 pop si
020c97  07                 pop es
020c98  1F                 pop ds
020c99  8BE5               mov sp,bp
020c9b  5D                 pop bp
020c9c  CA0A00             retf 0xa
020c9f  008B76F8           add [bp+di-0x78a],cl
020ca3  8B7EF6             mov di,[bp-0xa]
020ca6  9A0E009520         call 0x2095:0xe
020cab  8B46D8             mov ax,[bp-0x28]
020cae  40                 inc ax
020caf  8B5ED6             mov bx,[bp-0x2a]
020cb2  43                 inc bx
020cb3  F7E3               mul bx
020cb5  3B06CE36           cmp ax,[0x36ce]
020cb9  720B               jc 0x20cc6
020cbb  8976F8             mov [bp-0x8],si
020cbe  897EF6             mov [bp-0xa],di
020cc1  D166F0             shl word [bp-0x10],1
020cc4  EBE0               jmp short 0xca6
020cc6  8946E4             mov [bp-0x1c],ax
020cc9  B83427             mov ax,0x2734
020ccc  8EC0               mov es,ax
020cce  BFC42E             mov di,0x2ec4
020cd1  833ED036FF         cmp word [0x36d0],byte -0x1
020cd6  7409               jz 0x20ce1
020cd8  A1D036             mov ax,[0x36d0]
020cdb  8EC0               mov es,ax
020cdd  8B3ED236           mov di,[0x36d2]
020ce1  57                 push di
020ce2  8B4EE4             mov cx,[bp-0x1c]
020ce5  D1E9               shr cx,1
020ce7  41                 inc cx
020ce8  33C0               xor ax,ax
020cea  F3AB               rep stosw
020cec  5F                 pop di
020ced  8B4EE4             mov cx,[bp-0x1c]
020cf0  8B46E4             mov ax,[bp-0x1c]
020cf3  50                 push ax
020cf4  9A2F00E720         call 0x20e7:0x2f
020cf9  33DB               xor bx,bx
020cfb  3D0000             cmp ax,0x0
020cfe  7501               jnz 0x20d01
020d00  40                 inc ax
020d01  26803900           cmp byte [es:bx+di],0x0
020d05  7402               jz 0x20d09
020d07  EB03               jmp short 0xd0c
020d09  48                 dec ax
020d0a  7403               jz 0x20d0f
020d0c  43                 inc bx
020d0d  EBF2               jmp short 0xd01
020d0f  26C60101           mov byte [es:bx+di],0x1
020d13  8BC3               mov ax,bx
020d15  33D2               xor dx,dx
020d17  8B5ED8             mov bx,[bp-0x28]
020d1a  43                 inc bx
020d1b  F7F3               div bx
020d1d  57                 push di
020d1e  8BF8               mov di,ax
020d20  4A                 dec dx
020d21  83FA00             cmp dx,byte +0x0
020d24  7D03               jnl 0x20d29
020d26  8B56D8             mov dx,[bp-0x28]
020d29  8BF2               mov si,dx
020d2b  9A3B009520         call 0x2095:0x3b
020d30  5F                 pop di
020d31  8B46F4             mov ax,[bp-0xc]
020d34  50                 push ax
020d35  9A9200D520         call 0x20d5:0x92
020d3a  7302               jnc 0x20d3e
020d3c  EB0C               jmp short 0xd4a
020d3e  FF4EE4             dec word [bp-0x1c]
020d41  E2AD               loop 0xcf0
020d43  C746FE0000         mov word [bp-0x2],0x0
020d48  EB03               jmp short 0xd4d
020d4a  8946FE             mov [bp-0x2],ax
020d4d  8B46FE             mov ax,[bp-0x2]
