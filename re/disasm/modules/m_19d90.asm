019d90  0000               add [bx+si],al
019d92  8B46FE             mov ax,[bp-0x2]
019d95  5F                 pop di
019d96  5E                 pop si
019d97  07                 pop es
019d98  1F                 pop ds
019d99  8BE5               mov sp,bp
019d9b  5D                 pop bp
019d9c  CB                 retf
019d9d  00558B             add [di-0x75],dl
019da0  EC                 in al,dx
019da1  83EC02             sub sp,byte +0x2
019da4  1E                 push ds
019da5  06                 push es
019da6  56                 push si
019da7  57                 push di
019da8  B83427             mov ax,0x2734
019dab  8ED8               mov ds,ax
019dad  BEDA36             mov si,0x36da
019db0  C60445             mov byte [si],0x45
019db3  46                 inc si
019db4  C6044D             mov byte [si],0x4d
019db7  46                 inc si
019db8  C6044D             mov byte [si],0x4d
019dbb  46                 inc si
019dbc  C60458             mov byte [si],0x58
019dbf  46                 inc si
019dc0  C60458             mov byte [si],0x58
019dc3  46                 inc si
019dc4  C60458             mov byte [si],0x58
019dc7  46                 inc si
019dc8  C60458             mov byte [si],0x58
019dcb  46                 inc si
019dcc  C60430             mov byte [si],0x30
019dcf  46                 inc si
019dd0  BEDA36             mov si,0x36da
019dd3  B067               mov al,0x67
019dd5  B435               mov ah,0x35
019dd7  CD21               int 0x21
019dd9  BF0A00             mov di,0xa
019ddc  FC                 cld
019ddd  B90800             mov cx,0x8
019de0  F3A6               repe cmpsb
019de2  7407               jz 0x19deb
019de4  C746FEEBFF         mov word [bp-0x2],0xffeb
019de9  EB05               jmp short 0x9df0
019deb  C746FE0000         mov word [bp-0x2],0x0
019df0  8B46FE             mov ax,[bp-0x2]
019df3  5F                 pop di
019df4  5E                 pop si
019df5  07                 pop es
019df6  1F                 pop ds
019df7  8BE5               mov sp,bp
019df9  5D                 pop bp
019dfa  CB                 retf
019dfb  55                 push bp
019dfc  8BEC               mov bp,sp
019dfe  83EC02             sub sp,byte +0x2
019e01  1E                 push ds
019e02  06                 push es
019e03  56                 push si
019e04  57                 push di
019e05  B83427             mov ax,0x2734
019e08  8ED8               mov ds,ax
019e0a  8B460A             mov ax,[bp+0xa]
019e0d  50                 push ax
019e0e  9A9F01C916         call 0x16c9:0x19f
019e13  3D0000             cmp ax,0x0
019e16  730A               jnc 0x19e22
019e18  C746FE19FC         mov word [bp-0x2],0xfc19
019e1d  BAFFFF             mov dx,0xffff
019e20  EB2F               jmp short 0x9e51
019e22  8BF8               mov di,ax
019e24  8BC2               mov ax,dx
019e26  8EC0               mov es,ax
019e28  33C0               xor ax,ax
019e2a  268A4517           mov al,[es:di+0x17]
019e2e  268A5D1C           mov bl,[es:di+0x1c]
019e32  F6E3               mul bl
019e34  8BD8               mov bx,ax
019e36  8B4608             mov ax,[bp+0x8]
019e39  D1E8               shr ax,1
019e3b  D1E8               shr ax,1
019e3d  D1E8               shr ax,1
019e3f  40                 inc ax
019e40  40                 inc ax
019e41  F7E3               mul bx
019e43  8B5E06             mov bx,[bp+0x6]
019e46  F7E3               mul bx
019e48  058000             add ax,0x80
019e4b  83D200             adc dx,byte +0x0
019e4e  8946FE             mov [bp-0x2],ax
019e51  8B46FE             mov ax,[bp-0x2]
019e54  5F                 pop di
019e55  5E                 pop si
019e56  07                 pop es
019e57  1F                 pop ds
019e58  8BE5               mov sp,bp
019e5a  5D                 pop bp
019e5b  CA0600             retf 0x6
019e5e  55                 push bp
019e5f  8BEC               mov bp,sp
019e61  83EC02             sub sp,byte +0x2
019e64  1E                 push ds
019e65  06                 push es
019e66  56                 push si
019e67  57                 push di
019e68  B83427             mov ax,0x2734
019e6b  8ED8               mov ds,ax
019e6d  8B5E06             mov bx,[bp+0x6]
019e70  83FB00             cmp bx,byte +0x0
019e73  740F               jz 0x19e84
019e75  83FB01             cmp bx,byte +0x1
019e78  7423               jz 0x19e9d
019e7a  C746FEE8FF         mov word [bp-0x2],0xffe8
019e7f  BAFFFF             mov dx,0xffff
019e82  EB28               jmp short 0x9eac
019e84  B442               mov ah,0x42
019e86  CD67               int 0x67
019e88  0AE4               or ah,ah
019e8a  740A               jz 0x19e96
019e8c  C746FEEAFF         mov word [bp-0x2],0xffea
019e91  BAFFFF             mov dx,0xffff
019e94  EB16               jmp short 0x9eac
019e96  B80040             mov ax,0x4000
019e99  F7E3               mul bx
019e9b  EB0C               jmp short 0x9ea9
019e9d  BBFFFF             mov bx,0xffff
019ea0  B448               mov ah,0x48
019ea2  CD21               int 0x21
019ea4  B81000             mov ax,0x10
019ea7  F7E3               mul bx
019ea9  8946FE             mov [bp-0x2],ax
019eac  8B46FE             mov ax,[bp-0x2]
019eaf  5F                 pop di
019eb0  5E                 pop si
019eb1  07                 pop es
019eb2  1F                 pop ds
019eb3  8BE5               mov sp,bp
019eb5  5D                 pop bp
019eb6  CA0200             retf 0x2
019eb9  55                 push bp
019eba  8BEC               mov bp,sp
019ebc  83EC04             sub sp,byte +0x4
019ebf  1E                 push ds
019ec0  06                 push es
019ec1  56                 push si
019ec2  57                 push di
019ec3  B83427             mov ax,0x2734
019ec6  8ED8               mov ds,ax
019ec8  8B460A             mov ax,[bp+0xa]
019ecb  50                 push ax
019ecc  8B4608             mov ax,[bp+0x8]
019ecf  50                 push ax
019ed0  8B4606             mov ax,[bp+0x6]
019ed3  50                 push ax
019ed4  9A6B00D919         call 0x19d9:0x6b
019ed9  8B5E10             mov bx,[bp+0x10]
019edc  83FB00             cmp bx,byte +0x0
019edf  740D               jz 0x19eee
019ee1  83FB01             cmp bx,byte +0x1
019ee4  7455               jz 0x19f3b
019ee6  C746FEE8FF         mov word [bp-0x2],0xffe8
019eeb  E98600             jmp 0x19f74
019eee  BB0040             mov bx,0x4000
019ef1  F7F3               div bx
019ef3  0BD2               or dx,dx
019ef5  7401               jz 0x19ef8
019ef7  40                 inc ax
019ef8  8946FC             mov [bp-0x4],ax
019efb  B442               mov ah,0x42
019efd  CD67               int 0x67
019eff  0AE4               or ah,ah
019f01  7407               jz 0x19f0a
019f03  C746FEEAFF         mov word [bp-0x2],0xffea
019f08  EB6A               jmp short 0x9f74
019f0a  395EFC             cmp [bp-0x4],bx
019f0d  7607               jna 0x19f16
019f0f  C746FEE9FF         mov word [bp-0x2],0xffe9
019f14  EB5E               jmp short 0x9f74
019f16  8B5EFC             mov bx,[bp-0x4]
019f19  B443               mov ah,0x43
019f1b  CD67               int 0x67
019f1d  0AE4               or ah,ah
019f1f  7407               jz 0x19f28
019f21  C746FEEAFF         mov word [bp-0x2],0xffea
019f26  EB4C               jmp short 0x9f74
019f28  8B460E             mov ax,[bp+0xe]
019f2b  8EC0               mov es,ax
019f2d  8B7E0C             mov di,[bp+0xc]
019f30  268915             mov [es:di],dx
019f33  26C745020000       mov word [es:di+0x2],0x0
019f39  EB34               jmp short 0x9f6f
019f3b  83FA10             cmp dx,byte +0x10
019f3e  7207               jc 0x19f47
019f40  C746FEE6FF         mov word [bp-0x2],0xffe6
019f45  EB2D               jmp short 0x9f74
019f47  BB1000             mov bx,0x10
019f4a  F7F3               div bx
019f4c  40                 inc ax
019f4d  8BD8               mov bx,ax
019f4f  B448               mov ah,0x48
019f51  CD21               int 0x21
019f53  7307               jnc 0x19f5c
019f55  C746FEE6FF         mov word [bp-0x2],0xffe6
019f5a  EB18               jmp short 0x9f74
019f5c  8BD0               mov dx,ax
019f5e  8B460E             mov ax,[bp+0xe]
019f61  8EC0               mov es,ax
019f63  8B7E0C             mov di,[bp+0xc]
019f66  26C7050000         mov word [es:di],0x0
019f6b  26895502           mov [es:di+0x2],dx
019f6f  C746FE0000         mov word [bp-0x2],0x0
019f74  8B46FE             mov ax,[bp-0x2]
019f77  5F                 pop di
019f78  5E                 pop si
019f79  07                 pop es
019f7a  1F                 pop ds
019f7b  8BE5               mov sp,bp
019f7d  5D                 pop bp
019f7e  CA0C00             retf 0xc
019f81  55                 push bp
019f82  8BEC               mov bp,sp
019f84  83EC02             sub sp,byte +0x2
019f87  1E                 push ds
019f88  06                 push es
019f89  56                 push si
019f8a  57                 push di
019f8b  B83427             mov ax,0x2734
019f8e  8ED8               mov ds,ax
019f90  8B4608             mov ax,[bp+0x8]
019f93  3D0000             cmp ax,0x0
019f96  7402               jz 0x19f9a
019f98  EB12               jmp short 0x9fac
019f9a  8B5606             mov dx,[bp+0x6]
019f9d  B445               mov ah,0x45
019f9f  CD67               int 0x67
019fa1  0AE4               or ah,ah
019fa3  7419               jz 0x19fbe
019fa5  C746FEEAFF         mov word [bp-0x2],0xffea
019faa  EB17               jmp short 0x9fc3
019fac  8B4608             mov ax,[bp+0x8]
019faf  8EC0               mov es,ax
019fb1  B449               mov ah,0x49
019fb3  CD21               int 0x21
019fb5  7307               jnc 0x19fbe
019fb7  C746FEE7FF         mov word [bp-0x2],0xffe7
019fbc  EB05               jmp short 0x9fc3
019fbe  C746FE0000         mov word [bp-0x2],0x0
019fc3  8B46FE             mov ax,[bp-0x2]
019fc6  5F                 pop di
019fc7  5E                 pop si
019fc8  07                 pop es
019fc9  1F                 pop ds
019fca  8BE5               mov sp,bp
019fcc  5D                 pop bp
019fcd  CA0400             retf 0x4
