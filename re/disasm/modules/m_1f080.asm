01f080  E55D               in ax,0x5d
01f082  CA0600             retf 0x6
01f085  00FE               add dh,bh
01f087  46                 inc si
01f088  EC                 in al,dx
01f089  52                 push dx
01f08a  50                 push ax
01f08b  53                 push bx
01f08c  8A7EEC             mov bh,[bp-0x14]
01f08f  8ADF               mov bl,bh
01f091  80E301             and bl,0x1
01f094  B0F9               mov al,0xf9
01f096  8AE3               mov ah,bl
01f098  BAC403             mov dx,0x3c4
01f09b  EF                 out dx,ax
01f09c  8ADF               mov bl,bh
01f09e  80E302             and bl,0x2
01f0a1  D0E3               shl bl,1
01f0a3  D0E3               shl bl,1
01f0a5  D0E3               shl bl,1
01f0a7  D0E3               shl bl,1
01f0a9  BACC03             mov dx,0x3cc
01f0ac  EC                 in al,dx
01f0ad  24DF               and al,0xdf
01f0af  0AD8               or bl,al
01f0b1  8AC3               mov al,bl
01f0b3  BAC203             mov dx,0x3c2
01f0b6  EE                 out dx,al
01f0b7  B0F6               mov al,0xf6
01f0b9  BAC403             mov dx,0x3c4
01f0bc  EE                 out dx,al
01f0bd  42                 inc dx
01f0be  EC                 in al,dx
01f0bf  8ADF               mov bl,bh
01f0c1  D0EB               shr bl,1
01f0c3  D0EB               shr bl,1
01f0c5  80C307             add bl,0x7
01f0c8  F6D3               not bl
01f0ca  80E305             and bl,0x5
01f0cd  24F0               and al,0xf0
01f0cf  0AC3               or al,bl
01f0d1  EE                 out dx,al
01f0d2  5B                 pop bx
01f0d3  58                 pop ax
01f0d4  5A                 pop dx
01f0d5  CB                 retf
01f0d6  268B4518           mov ax,[es:di+0x18]
01f0da  8946F0             mov [bp-0x10],ax
01f0dd  8B46F0             mov ax,[bp-0x10]
01f0e0  8B5E06             mov bx,[bp+0x6]
01f0e3  F7E3               mul bx
01f0e5  8B5E08             mov bx,[bp+0x8]
01f0e8  03C3               add ax,bx
01f0ea  83D200             adc dx,byte +0x0
01f0ed  8856EC             mov [bp-0x14],dl
01f0f0  8BD0               mov dx,ax
01f0f2  8B46DC             mov ax,[bp-0x24]
01f0f5  8BD8               mov bx,ax
01f0f7  B103               mov cl,0x3
01f0f9  D3E8               shr ax,cl
01f0fb  8946F2             mov [bp-0xe],ax
01f0fe  D3E0               shl ax,cl
01f100  3BC3               cmp ax,bx
01f102  7403               jz 0x1f107
01f104  FF46F2             inc word [bp-0xe]
01f107  8B4452             mov ax,[si+0x52]
01f10a  8946F4             mov [bp-0xc],ax
01f10d  268B451E           mov ax,[es:di+0x1e]
01f111  8EC0               mov es,ax
01f113  8BFA               mov di,dx
01f115  B006               mov al,0x6
01f117  B4EA               mov ah,0xea
01f119  BAC403             mov dx,0x3c4
01f11c  EF                 out dx,ax
01f11d  50                 push ax
01f11e  53                 push bx
01f11f  8A7EEC             mov bh,[bp-0x14]
01f122  8ADF               mov bl,bh
01f124  80E301             and bl,0x1
01f127  B0F9               mov al,0xf9
01f129  8AE3               mov ah,bl
01f12b  BAC403             mov dx,0x3c4
01f12e  EF                 out dx,ax
01f12f  8ADF               mov bl,bh
01f131  80E302             and bl,0x2
01f134  D0E3               shl bl,1
01f136  D0E3               shl bl,1
01f138  D0E3               shl bl,1
01f13a  D0E3               shl bl,1
01f13c  BACC03             mov dx,0x3cc
01f13f  EC                 in al,dx
01f140  24DF               and al,0xdf
01f142  0AD8               or bl,al
01f144  8AC3               mov al,bl
01f146  BAC203             mov dx,0x3c2
01f149  EE                 out dx,al
01f14a  B0F6               mov al,0xf6
01f14c  BAC403             mov dx,0x3c4
01f14f  EE                 out dx,al
01f150  42                 inc dx
01f151  EC                 in al,dx
01f152  8ADF               mov bl,bh
01f154  D0EB               shr bl,1
01f156  D0EB               shr bl,1
01f158  80C307             add bl,0x7
01f15b  F6D3               not bl
01f15d  80E305             and bl,0x5
01f160  24F0               and al,0xf0
01f162  0AC3               or al,bl
01f164  EE                 out dx,al
01f165  5B                 pop bx
01f166  58                 pop ax
01f167  8B5EF0             mov bx,[bp-0x10]
01f16a  2B5EDC             sub bx,[bp-0x24]
01f16d  8B5450             mov dx,[si+0x50]
01f170  2B56F2             sub dx,[bp-0xe]
01f173  8B444E             mov ax,[si+0x4e]
01f176  8ED8               mov ds,ax
01f178  8B76DE             mov si,[bp-0x22]
01f17b  FC                 cld
01f17c  8B46D6             mov ax,[bp-0x2a]
01f17f  3D0000             cmp ax,0x0
01f182  7410               jz 0x1f194
01f184  3D0300             cmp ax,0x3
01f187  7456               jz 0x1f1df
01f189  3D0100             cmp ax,0x1
01f18c  7503               jnz 0x1f191
01f18e  E99900             jmp 0x1f22a
01f191  E9E000             jmp 0x1f274
01f194  8B4EDC             mov cx,[bp-0x24]
01f197  51                 push cx
01f198  83F908             cmp cx,byte +0x8
01f19b  7603               jna 0x1f1a0
01f19d  B90800             mov cx,0x8
01f1a0  AC                 lodsb
01f1a1  8AE0               mov ah,al
01f1a3  8A46D4             mov al,[bp-0x2c]
01f1a6  D0E4               shl ah,1
01f1a8  720A               jc 0x1f1b4
01f1aa  F746D02000         test word [bp-0x30],0x20
01f1af  7506               jnz 0x1f1b7
01f1b1  8A46D2             mov al,[bp-0x2e]
01f1b4  268805             mov [es:di],al
01f1b7  47                 inc di
01f1b8  7505               jnz 0x1f1bf
01f1ba  9A0600081F         call 0x1f08:0x6
01f1bf  E2E2               loop 0xf1a3
01f1c1  59                 pop cx
01f1c2  83F908             cmp cx,byte +0x8
01f1c5  7605               jna 0x1f1cc
01f1c7  83E908             sub cx,byte +0x8
01f1ca  EBCB               jmp short 0xf197
01f1cc  03F2               add si,dx
01f1ce  03FB               add di,bx
01f1d0  7305               jnc 0x1f1d7
01f1d2  9A0600081F         call 0x1f08:0x6
01f1d7  FF4EF4             dec word [bp-0xc]
01f1da  75B8               jnz 0x1f194
01f1dc  E9DD00             jmp 0x1f2bc
01f1df  8B4EDC             mov cx,[bp-0x24]
01f1e2  51                 push cx
01f1e3  83F908             cmp cx,byte +0x8
01f1e6  7603               jna 0x1f1eb
01f1e8  B90800             mov cx,0x8
01f1eb  AC                 lodsb
01f1ec  8AE0               mov ah,al
01f1ee  8A46D4             mov al,[bp-0x2c]
01f1f1  D0E4               shl ah,1
01f1f3  720A               jc 0x1f1ff
01f1f5  F746D02000         test word [bp-0x30],0x20
01f1fa  7506               jnz 0x1f202
01f1fc  8A46D2             mov al,[bp-0x2e]
01f1ff  263005             xor [es:di],al
01f202  47                 inc di
01f203  7505               jnz 0x1f20a
01f205  9A0600081F         call 0x1f08:0x6
01f20a  E2E2               loop 0xf1ee
01f20c  59                 pop cx
01f20d  83F908             cmp cx,byte +0x8
01f210  7605               jna 0x1f217
01f212  83E908             sub cx,byte +0x8
01f215  EBCB               jmp short 0xf1e2
01f217  03F2               add si,dx
01f219  03FB               add di,bx
01f21b  7305               jnc 0x1f222
01f21d  9A0600081F         call 0x1f08:0x6
01f222  FF4EF4             dec word [bp-0xc]
01f225  75B8               jnz 0x1f1df
01f227  E99200             jmp 0x1f2bc
01f22a  8B4EDC             mov cx,[bp-0x24]
01f22d  51                 push cx
01f22e  83F908             cmp cx,byte +0x8
01f231  7603               jna 0x1f236
01f233  B90800             mov cx,0x8
01f236  AC                 lodsb
01f237  8AE0               mov ah,al
01f239  8A46D4             mov al,[bp-0x2c]
01f23c  D0E4               shl ah,1
01f23e  720A               jc 0x1f24a
01f240  F746D02000         test word [bp-0x30],0x20
01f245  7506               jnz 0x1f24d
01f247  8A46D2             mov al,[bp-0x2e]
01f24a  262005             and [es:di],al
01f24d  47                 inc di
01f24e  7505               jnz 0x1f255
01f250  9A0600081F         call 0x1f08:0x6
01f255  E2E2               loop 0xf239
01f257  59                 pop cx
01f258  83F908             cmp cx,byte +0x8
01f25b  7605               jna 0x1f262
01f25d  83E908             sub cx,byte +0x8
01f260  EBCB               jmp short 0xf22d
01f262  03F2               add si,dx
01f264  03FB               add di,bx
01f266  7305               jnc 0x1f26d
01f268  9A0600081F         call 0x1f08:0x6
01f26d  FF4EF4             dec word [bp-0xc]
01f270  75B8               jnz 0x1f22a
01f272  EB48               jmp short 0xf2bc
01f274  8B4EDC             mov cx,[bp-0x24]
01f277  51                 push cx
01f278  83F908             cmp cx,byte +0x8
01f27b  7603               jna 0x1f280
01f27d  B90800             mov cx,0x8
01f280  AC                 lodsb
01f281  8AE0               mov ah,al
01f283  8A46D4             mov al,[bp-0x2c]
01f286  D0E4               shl ah,1
01f288  720A               jc 0x1f294
01f28a  F746D02000         test word [bp-0x30],0x20
01f28f  7506               jnz 0x1f297
01f291  8A46D2             mov al,[bp-0x2e]
01f294  260805             or [es:di],al
01f297  47                 inc di
01f298  7305               jnc 0x1f29f
01f29a  9A0600081F         call 0x1f08:0x6
01f29f  E2E2               loop 0xf283
01f2a1  59                 pop cx
01f2a2  83F908             cmp cx,byte +0x8
01f2a5  7605               jna 0x1f2ac
01f2a7  83E908             sub cx,byte +0x8
01f2aa  EBCB               jmp short 0xf277
01f2ac  03F2               add si,dx
01f2ae  03FB               add di,bx
01f2b0  7305               jnc 0x1f2b7
01f2b2  9A0600081F         call 0x1f08:0x6
01f2b7  FF4EF4             dec word [bp-0xc]
01f2ba  75B8               jnz 0x1f274
01f2bc  F746D00500         test word [bp-0x30],0x5
01f2c1  7503               jnz 0x1f2c6
01f2c3  E9B100             jmp 0x1f377
01f2c6  8B46D8             mov ax,[bp-0x28]
01f2c9  50                 push ax
01f2ca  9A9A01651C         call 0x1c65:0x19a
01f2cf  8BF3               mov si,bx
01f2d1  8BC2               mov ax,dx
01f2d3  8ED8               mov ds,ax
01f2d5  F746D00400         test word [bp-0x30],0x4
01f2da  7475               jz 0x1f351
01f2dc  8B46F0             mov ax,[bp-0x10]
01f2df  8B5E06             mov bx,[bp+0x6]
01f2e2  035ECE             add bx,[bp-0x32]
01f2e5  F7E3               mul bx
01f2e7  8B5E08             mov bx,[bp+0x8]
01f2ea  03C3               add ax,bx
01f2ec  83D200             adc dx,byte +0x0
01f2ef  8856EC             mov [bp-0x14],dl
01f2f2  8BF8               mov di,ax
01f2f4  50                 push ax
01f2f5  53                 push bx
01f2f6  8A7EEC             mov bh,[bp-0x14]
01f2f9  8ADF               mov bl,bh
01f2fb  80E301             and bl,0x1
01f2fe  B0F9               mov al,0xf9
01f300  8AE3               mov ah,bl
01f302  BAC403             mov dx,0x3c4
01f305  EF                 out dx,ax
01f306  8ADF               mov bl,bh
01f308  80E302             and bl,0x2
01f30b  D0E3               shl bl,1
01f30d  D0E3               shl bl,1
01f30f  D0E3               shl bl,1
01f311  D0E3               shl bl,1
01f313  BACC03             mov dx,0x3cc
01f316  EC                 in al,dx
01f317  24DF               and al,0xdf
01f319  0AD8               or bl,al
01f31b  8AC3               mov al,bl
01f31d  BAC203             mov dx,0x3c2
01f320  EE                 out dx,al
01f321  B0F6               mov al,0xf6
01f323  BAC403             mov dx,0x3c4
01f326  EE                 out dx,al
01f327  42                 inc dx
01f328  EC                 in al,dx
01f329  8ADF               mov bl,bh
01f32b  D0EB               shr bl,1
01f32d  D0EB               shr bl,1
01f32f  80C307             add bl,0x7
01f332  F6D3               not bl
01f334  80E305             and bl,0x5
01f337  24F0               and al,0xf0
01f339  0AC3               or al,bl
01f33b  EE                 out dx,al
01f33c  5B                 pop bx
01f33d  58                 pop ax
01f33e  8B4EDC             mov cx,[bp-0x24]
01f341  8A46D4             mov al,[bp-0x2c]
01f344  268805             mov [es:di],al
01f347  47                 inc di
01f348  7305               jnc 0x1f34f
01f34a  9A0600081F         call 0x1f08:0x6
01f34f  E2F3               loop 0xf344
01f351  F746D00100         test word [bp-0x30],0x1
01f356  741F               jz 0x1f377
01f358  C7440E2000         mov word [si+0xe],0x20
01f35d  8B460A             mov ax,[bp+0xa]
01f360  50                 push ax
01f361  8B4608             mov ax,[bp+0x8]
01f364  40                 inc ax
01f365  50                 push ax
01f366  8B4606             mov ax,[bp+0x6]
01f369  50                 push ax
01f36a  9A0600821F         call 0x1f82:0x6
01f36f  8B46D0             mov ax,[bp-0x30]
01f372  89440E             mov [si+0xe],ax
01f375  EB51               jmp short 0xf3c8
01f377  50                 push ax
01f378  53                 push bx
01f379  B700               mov bh,0x0
01f37b  8ADF               mov bl,bh
01f37d  80E301             and bl,0x1
01f380  B0F9               mov al,0xf9
01f382  8AE3               mov ah,bl
01f384  BAC403             mov dx,0x3c4
01f387  EF                 out dx,ax
01f388  8ADF               mov bl,bh
01f38a  80E302             and bl,0x2
01f38d  D0E3               shl bl,1
01f38f  D0E3               shl bl,1
01f391  D0E3               shl bl,1
01f393  D0E3               shl bl,1
01f395  BACC03             mov dx,0x3cc
01f398  EC                 in al,dx
01f399  24DF               and al,0xdf
01f39b  0AD8               or bl,al
01f39d  8AC3               mov al,bl
01f39f  BAC203             mov dx,0x3c2
01f3a2  EE                 out dx,al
01f3a3  B0F6               mov al,0xf6
01f3a5  BAC403             mov dx,0x3c4
01f3a8  EE                 out dx,al
01f3a9  42                 inc dx
01f3aa  EC                 in al,dx
01f3ab  8ADF               mov bl,bh
01f3ad  D0EB               shr bl,1
01f3af  D0EB               shr bl,1
01f3b1  80C307             add bl,0x7
01f3b4  F6D3               not bl
01f3b6  80E305             and bl,0x5
01f3b9  24F0               and al,0xf0
01f3bb  0AC3               or al,bl
01f3bd  EE                 out dx,al
01f3be  5B                 pop bx
01f3bf  58                 pop ax
01f3c0  B006               mov al,0x6
01f3c2  B4AE               mov ah,0xae
01f3c4  BAC403             mov dx,0x3c4
01f3c7  EF                 out dx,ax
01f3c8  C746FE0000         mov word [bp-0x2],0x0
01f3cd  8B46FE             mov ax,[bp-0x2]
