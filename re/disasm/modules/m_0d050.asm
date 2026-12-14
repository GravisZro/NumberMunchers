00d050  6B008B             imul ax,[bx+si],byte -0x75
00d053  1383C404           adc ax,[bp+di+0x4c4]
00d057  8BE5               mov sp,bp
00d059  5D                 pop bp
00d05a  CB                 retf
00d05b  55                 push bp
00d05c  8BEC               mov bp,sp
00d05e  83EC12             sub sp,byte +0x12
00d061  16                 push ss
00d062  8D46EE             lea ax,[bp-0x12]
00d065  50                 push ax
00d066  B8FFFF             mov ax,0xffff
00d069  50                 push ax
00d06a  9A9B025F0B         call 0xb5f:0x29b
00d06f  83C406             add sp,byte +0x6
00d072  0AC0               or al,al
00d074  7503               jnz 0xd079
00d076  E98A02             jmp 0xd303
00d079  B86400             mov ax,0x64
00d07c  50                 push ax
00d07d  9ABD035216         call 0x1652:0x3bd
00d082  44                 inc sp
00d083  44                 inc sp
00d084  8946FE             mov [bp-0x2],ax
00d087  A3EA2B             mov [0x2bea],ax
00d08a  837EEE02           cmp word [bp-0x12],byte +0x2
00d08e  751B               jnz 0xd0ab
00d090  FF76FE             push word [bp-0x2]
00d093  9ADF045216         call 0x1652:0x4df
00d098  44                 inc sp
00d099  44                 inc sp
00d09a  FF76F8             push word [bp-0x8]
00d09d  FF76F6             push word [bp-0xa]
00d0a0  9A66025713         call 0x1357:0x266
00d0a5  83C404             add sp,byte +0x4
00d0a8  E95802             jmp 0xd303
00d0ab  837EEE03           cmp word [bp-0x12],byte +0x3
00d0af  7406               jz 0xd0b7
00d0b1  837EEE0C           cmp word [bp-0x12],byte +0xc
00d0b5  7511               jnz 0xd0c8
00d0b7  FF76F0             push word [bp-0x10]
00d0ba  9ABB035F0B         call 0xb5f:0x3bb
00d0bf  44                 inc sp
00d0c0  44                 inc sp
00d0c1  B400               mov ah,0x0
00d0c3  8946FC             mov [bp-0x4],ax
00d0c6  EB03               jmp short 0xd0cb
00d0c8  E93802             jmp 0xd303
00d0cb  8B46FC             mov ax,[bp-0x4]
00d0ce  3D4D00             cmp ax,0x4d
00d0d1  7503               jnz 0xd0d6
00d0d3  E9BC00             jmp 0xd192
00d0d6  7F56               jg 0xd12e
00d0d8  2D2B00             sub ax,0x2b
00d0db  3D2000             cmp ax,0x20
00d0de  7603               jna 0xd0e3
00d0e0  E98701             jmp 0xd26a
00d0e3  8BD8               mov bx,ax
00d0e5  D1E3               shl bx,1
00d0e7  2EFFA79C00         jmp [cs:bx+0x9c]
00d0ec  6A01               push byte +0x1
00d0ee  1A02               sbb al,[bp+si]
00d0f0  4A                 dec dx
00d0f1  011A               add [bp+si],bx
00d0f3  021A               add bl,[bp+si]
00d0f5  021A               add bl,[bp+si]
00d0f7  021A               add bl,[bp+si]
00d0f9  024201             add al,[bp+si+0x1]
00d0fc  1A02               sbb al,[bp+si]
00d0fe  3201               xor al,[bx+di]
00d100  1A02               sbb al,[bp+si]
00d102  3A01               cmp al,[bx+di]
00d104  1A02               sbb al,[bp+si]
00d106  2A01               sub al,[bx+di]
00d108  1A02               sbb al,[bp+si]
00d10a  1A02               sbb al,[bp+si]
00d10c  1A02               sbb al,[bp+si]
00d10e  1A02               sbb al,[bp+si]
00d110  6A01               push byte +0x1
00d112  1A02               sbb al,[bp+si]
00d114  1A02               sbb al,[bp+si]
00d116  1A02               sbb al,[bp+si]
00d118  2A01               sub al,[bx+di]
00d11a  1A02               sbb al,[bp+si]
00d11c  1A02               sbb al,[bp+si]
00d11e  1A02               sbb al,[bp+si]
00d120  1A02               sbb al,[bp+si]
00d122  1A02               sbb al,[bp+si]
00d124  1A02               sbb al,[bp+si]
00d126  1A02               sbb al,[bp+si]
00d128  2A01               sub al,[bx+di]
00d12a  3201               xor al,[bx+di]
00d12c  3A01               cmp al,[bx+di]
00d12e  3D6B00             cmp ax,0x6b
00d131  7457               jz 0xd18a
00d133  7F21               jg 0xd156
00d135  3D6100             cmp ax,0x61
00d138  7440               jz 0xd17a
00d13a  7F0D               jg 0xd149
00d13c  3D5A00             cmp ax,0x5a
00d13f  7451               jz 0xd192
00d141  3D5F00             cmp ax,0x5f
00d144  7454               jz 0xd19a
00d146  E92101             jmp 0xd26a
00d149  3D6900             cmp ax,0x69
00d14c  742C               jz 0xd17a
00d14e  3D6A00             cmp ax,0x6a
00d151  742F               jz 0xd182
00d153  E91401             jmp 0xd26a
00d156  3D9900             cmp ax,0x99
00d159  7503               jnz 0xd15e
00d15b  E9B600             jmp 0xd214
00d15e  7F0D               jg 0xd16d
00d160  3D6D00             cmp ax,0x6d
00d163  742D               jz 0xd192
00d165  3D7A00             cmp ax,0x7a
00d168  7428               jz 0xd192
00d16a  E9FD00             jmp 0xd26a
00d16d  3D9F00             cmp ax,0x9f
00d170  7468               jz 0xd1da
00d172  3DB200             cmp ax,0xb2
00d175  7471               jz 0xd1e8
00d177  E9F000             jmp 0xd26a
00d17a  C746FCC800         mov word [bp-0x4],0xc8
00d17f  E9E800             jmp 0xd26a
00d182  C746FCCB00         mov word [bp-0x4],0xcb
00d187  E9E000             jmp 0xd26a
00d18a  C746FCCD00         mov word [bp-0x4],0xcd
00d18f  E9D800             jmp 0xd26a
00d192  C746FCD000         mov word [bp-0x4],0xd0
00d197  E9D000             jmp 0xd26a
00d19a  803EAA5A00         cmp byte [0x5aaa],0x0
00d19f  7416               jz 0xd1b7
00d1a1  833EFC170A         cmp word [0x17fc],byte +0xa
00d1a6  7D0F               jnl 0xd1b7
00d1a8  FF06FC17           inc word [0x17fc]
00d1ac  FF36FC17           push word [0x17fc]
00d1b0  9AB702050D         call 0xd05:0x2b7
00d1b5  44                 inc sp
00d1b6  44                 inc sp
00d1b7  E9B000             jmp 0xd26a
00d1ba  803EAA5A00         cmp byte [0x5aaa],0x0
00d1bf  7416               jz 0xd1d7
00d1c1  833EFC1701         cmp word [0x17fc],byte +0x1
00d1c6  7E0F               jng 0xd1d7
00d1c8  FF0EFC17           dec word [0x17fc]
00d1cc  FF36FC17           push word [0x17fc]
00d1d0  9AB702050D         call 0xd05:0x2b7
00d1d5  44                 inc sp
00d1d6  44                 inc sp
00d1d7  E99000             jmp 0xd26a
00d1da  B8E803             mov ax,0x3e8
00d1dd  50                 push ax
00d1de  9A0B00D210         call 0x10d2:0xb
00d1e3  44                 inc sp
00d1e4  44                 inc sp
00d1e5  E91B01             jmp 0xd303
00d1e8  B8E903             mov ax,0x3e9
00d1eb  50                 push ax
00d1ec  9A0B00D210         call 0x10d2:0xb
00d1f1  44                 inc sp
00d1f2  44                 inc sp
00d1f3  A08813             mov al,[0x1388]
00d1f6  50                 push ax
00d1f7  9A86080000         call 0x0:0x886
00d1fc  5A                 pop dx
00d1fd  84C2               test dl,al
00d1ff  7411               jz 0xd212
00d201  837EFE02           cmp word [bp-0x2],byte +0x2
00d205  750B               jnz 0xd212
00d207  B89000             mov ax,0x90
00d20a  50                 push ax
00d20b  9A0B00D210         call 0x10d2:0xb
00d210  44                 inc sp
00d211  44                 inc sp
00d212  EB56               jmp short 0xd26a
00d214  803EBA6100         cmp byte [0x61ba],0x0
00d219  744D               jz 0xd268
00d21b  9A86080000         call 0x0:0x886
00d220  0AC0               or al,al
00d222  7418               jz 0xd23c
00d224  B003               mov al,0x3
00d226  50                 push ax
00d227  9A24080000         call 0x0:0x824
00d22c  44                 inc sp
00d22d  44                 inc sp
00d22e  803E881300         cmp byte [0x1388],0x0
00d233  7405               jz 0xd23a
00d235  9A0000D210         call 0x10d2:0x0
00d23a  EB2C               jmp short 0xd268
00d23c  B004               mov al,0x4
00d23e  50                 push ax
00d23f  9A24080000         call 0x0:0x824
00d244  44                 inc sp
00d245  44                 inc sp
00d246  803E881300         cmp byte [0x1388],0x0
00d24b  741B               jz 0xd268
00d24d  B86400             mov ax,0x64
00d250  50                 push ax
00d251  9ABD035216         call 0x1652:0x3bd
00d256  44                 inc sp
00d257  44                 inc sp
00d258  3D0200             cmp ax,0x2
00d25b  750B               jnz 0xd268
00d25d  B89000             mov ax,0x90
00d260  50                 push ax
00d261  9A0B00D210         call 0x10d2:0xb
00d266  44                 inc sp
00d267  44                 inc sp
00d268  EB00               jmp short 0xd26a
00d26a  837EFE01           cmp word [bp-0x2],byte +0x1
00d26e  740C               jz 0xd27c
00d270  837EFE02           cmp word [bp-0x2],byte +0x2
00d274  7406               jz 0xd27c
00d276  837EFE03           cmp word [bp-0x2],byte +0x3
00d27a  7512               jnz 0xd28e
00d27c  9A0000D210         call 0x10d2:0x0
00d281  9ABE021812         call 0x1218:0x2be
00d286  9ACC091812         call 0x1218:0x9cc
00d28b  E97500             jmp 0xd303
00d28e  8B46FC             mov ax,[bp-0x4]
00d291  3D0D00             cmp ax,0xd
00d294  740C               jz 0xd2a2
00d296  3D1B00             cmp ax,0x1b
00d299  7436               jz 0xd2d1
00d29b  3DFE00             cmp ax,0xfe
00d29e  7402               jz 0xd2a2
00d2a0  EB50               jmp short 0xd2f2
00d2a2  9ADB025216         call 0x1652:0x2db
00d2a7  837EFE04           cmp word [bp-0x2],byte +0x4
00d2ab  7406               jz 0xd2b3
00d2ad  837EFE05           cmp word [bp-0x2],byte +0x5
00d2b1  7505               jnz 0xd2b8
00d2b3  9AF81DE707         call 0x7e7:0x1df8
00d2b8  837EFE06           cmp word [bp-0x2],byte +0x6
00d2bc  7511               jnz 0xd2cf
00d2be  33C0               xor ax,ax
00d2c0  50                 push ax
00d2c1  8B46FC             mov ax,[bp-0x4]
00d2c4  99                 cwd
00d2c5  52                 push dx
00d2c6  50                 push ax
00d2c7  9A18015713         call 0x1357:0x118
00d2cc  83C406             add sp,byte +0x6
00d2cf  EB32               jmp short 0xd303
00d2d1  837EFE04           cmp word [bp-0x2],byte +0x4
00d2d5  7406               jz 0xd2dd
00d2d7  837EFE05           cmp word [bp-0x2],byte +0x5
00d2db  7513               jnz 0xd2f0
00d2dd  9A0000D210         call 0x10d2:0x0
00d2e2  9A03005B0C         call 0xc5b:0x3
00d2e7  0BC0               or ax,ax
00d2e9  7405               jz 0xd2f0
00d2eb  9A420AE707         call 0x7e7:0xa42
00d2f0  EB11               jmp short 0xd303
00d2f2  33C0               xor ax,ax
00d2f4  50                 push ax
00d2f5  8B46FC             mov ax,[bp-0x4]
00d2f8  99                 cwd
00d2f9  52                 push dx
00d2fa  50                 push ax
00d2fb  9A18015713         call 0x1357:0x118
00d300  83C406             add sp,byte +0x6
00d303  8BE5               mov sp,bp
00d305  5D                 pop bp
00d306  CB                 retf
00d307  55                 push bp
00d308  8BEC               mov bp,sp
00d30a  8B4606             mov ax,[bp+0x6]
00d30d  BA3200             mov dx,0x32
00d310  F7E2               mul dx
00d312  BAE803             mov dx,0x3e8
00d315  2BD0               sub dx,ax
00d317  52                 push dx
00d318  9A01009426         call 0x2694:0x1
00d31d  8BE5               mov sp,bp
00d31f  B83200             mov ax,0x32
00d322  50                 push ax
00d323  9A02001726         call 0x2617:0x2
00d328  8BE5               mov sp,bp
00d32a  9A2D009426         call 0x2694:0x2d
00d32f  8B                 db 0x8b
