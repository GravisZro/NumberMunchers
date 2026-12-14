023ac0  7505               jnz 0x23ac7
023ac2  B80100             mov ax,0x1
023ac5  EB02               jmp short 0x3ac9
023ac7  33C0               xor ax,ax
023ac9  5D                 pop bp
023aca  CB                 retf
023acb  55                 push bp
023acc  8BEC               mov bp,sp
023ace  56                 push si
023acf  8B4606             mov ax,[bp+0x6]
023ad2  3DBCEC             cmp ax,0xecbc
023ad5  7D06               jnl 0x23add
023ad7  CD35               int 0x35
023ad9  EE                 out dx,al
023ada  E9B300             jmp 0x23b90
023add  3D4413             cmp ax,0x1344
023ae0  7E08               jng 0x23aea
023ae2  CD35               int 0x35
023ae4  06                 push es
023ae5  F4                 hlt
023ae6  4B                 dec bx
023ae7  E9A600             jmp 0x23b90
023aea  0BC0               or ax,ax
023aec  7506               jnz 0x23af4
023aee  CD35               int 0x35
023af0  E8E99C             call 0x2d7dc
023af3  000B               add [bp+di],cl
023af5  C07D02F7           sar byte [di+0x2],byte 0xf7
023af9  D8BE0700           fdivr dword [bp+0x7]
023afd  23F0               and si,ax
023aff  D1E6               shl si,1
023b01  D1E6               shl si,1
023b03  CD35               int 0x35
023b05  84784B             test [bx+si+0x4b],bh
023b08  D1E8               shr ax,1
023b0a  D1E8               shr ax,1
023b0c  D1E8               shr ax,1
023b0e  D1E8               shr ax,1
023b10  7305               jnc 0x23b17
023b12  CD34               int 0x34
023b14  0E                 push cs
023b15  98                 cbw
023b16  4B                 dec bx
023b17  7503               jnz 0x23b1c
023b19  EB6A               jmp short 0x3b85
023b1b  90                 nop
023b1c  D1E8               shr ax,1
023b1e  7305               jnc 0x23b25
023b20  CD38               int 0x38
023b22  0E                 push cs
023b23  9C                 pushf
023b24  4B                 dec bx
023b25  D1E8               shr ax,1
023b27  7308               jnc 0x23b31
023b29  CD37               int 0x37
023b2b  2EA4               cs movsb
023b2d  4B                 dec bx
023b2e  CD3A               int 0x3a
023b30  C9                 leave
023b31  D1E8               shr ax,1
023b33  7308               jnc 0x23b3d
023b35  CD37               int 0x37
023b37  2EAE               cs scasb
023b39  4B                 dec bx
023b3a  CD3A               int 0x3a
023b3c  C9                 leave
023b3d  D1E8               shr ax,1
023b3f  7308               jnc 0x23b49
023b41  CD37               int 0x37
023b43  2EB84BCD           cs mov ax,0xcd4b
023b47  3AC9               cmp cl,cl
023b49  D1E8               shr ax,1
023b4b  7308               jnc 0x23b55
023b4d  CD37               int 0x37
023b4f  2EC24BCD           cs ret 0xcd4b
023b53  3AC9               cmp cl,cl
023b55  D1E8               shr ax,1
023b57  7308               jnc 0x23b61
023b59  CD37               int 0x37
023b5b  2ECC               cs int3
023b5d  4B                 dec bx
023b5e  CD3A               int 0x3a
023b60  C9                 leave
023b61  D1E8               shr ax,1
023b63  7308               jnc 0x23b6d
023b65  CD37               int 0x37
023b67  2ED6               cs salc
023b69  4B                 dec bx
023b6a  CD3A               int 0x3a
023b6c  C9                 leave
023b6d  D1E8               shr ax,1
023b6f  7308               jnc 0x23b79
023b71  CD37               int 0x37
023b73  2EE04B             cs loopne 0x3bc1
023b76  CD3A               int 0x3a
023b78  C9                 leave
023b79  D1E8               shr ax,1
023b7b  7308               jnc 0x23b85
023b7d  CD37               int 0x37
023b7f  2EEA4BCD3AC9       cs jmp 0xc93a:0xcd4b
023b85  F6460780           test byte [bp+0x7],0x80
023b89  7405               jz 0x23b90
023b8b  CD34               int 0x34
023b8d  3E784B             ds js 0x3bdb
023b90  5E                 pop si
023b91  5D                 pop bp
023b92  CB                 retf
023b93  B05F               mov al,0x5f
023b95  22C2               and al,dl
023b97  3C47               cmp al,0x47
023b99  750E               jnz 0x23ba9
023b9b  26807FFF30         cmp byte [es:bx-0x1],0x30
023ba0  7507               jnz 0x23ba9
023ba2  4B                 dec bx
023ba3  3BD9               cmp bx,cx
023ba5  77F4               ja 0x23b9b
023ba7  EB08               jmp short 0x3bb1
023ba9  26807FFF2E         cmp byte [es:bx-0x1],0x2e
023bae  7501               jnz 0x23bb1
023bb0  4B                 dec bx
023bb1  C3                 ret
023bb2  55                 push bp
023bb3  8BEC               mov bp,sp
023bb5  83EC30             sub sp,byte +0x30
023bb8  56                 push si
023bb9  57                 push di
023bba  06                 push es
023bbb  8B4610             mov ax,[bp+0x10]
023bbe  3D2800             cmp ax,0x28
023bc1  7606               jna 0x23bc9
023bc3  B82800             mov ax,0x28
023bc6  894610             mov [bp+0x10],ax
023bc9  8946FE             mov [bp-0x2],ax
023bcc  8A560A             mov dl,[bp+0xa]
023bcf  80E2DF             and dl,0xdf
023bd2  80FA46             cmp dl,0x46
023bd5  750B               jnz 0x23be2
023bd7  F7D8               neg ax
023bd9  7E10               jng 0x23beb
023bdb  2BC0               sub ax,ax
023bdd  894610             mov [bp+0x10],ax
023be0  EB09               jmp short 0x3beb
023be2  0BC0               or ax,ax
023be4  7F05               jg 0x23beb
023be6  B80100             mov ax,0x1
023be9  EB09               jmp short 0x3bf4
023beb  80FA46             cmp dl,0x46
023bee  7404               jz 0x23bf4
023bf0  40                 inc ax
023bf1  FF4610             inc word [bp+0x10]
023bf4  FF7614             push word [bp+0x14]
023bf7  FF7612             push word [bp+0x12]
023bfa  3D0000             cmp ax,0x0
023bfd  7E03               jng 0x23c02
023bff  8B46FE             mov ax,[bp-0x2]
023c02  50                 push ax
023c03  16                 push ss
023c04  8D5EFC             lea bx,[bp-0x4]
023c07  53                 push bx
023c08  16                 push ss
023c09  8D76D0             lea si,[bp-0x30]
023c0c  56                 push si
023c0d  8B4606             mov ax,[bp+0x6]
023c10  50                 push ax
023c11  9A0E001124         call 0x2411:0xe
023c16  93                 xchg ax,bx
023c17  C47E0C             les di,[bp+0xc]
023c1a  FC                 cld
023c1b  81FBFF7F           cmp bx,0x7fff
023c1f  7408               jz 0x23c29
023c21  81FBFE7F           cmp bx,0x7ffe
023c25  7415               jz 0x23c3c
023c27  EB25               jmp short 0x3c4e
023c29  B82B49             mov ax,0x492b
023c2c  837EFC00           cmp word [bp-0x4],byte +0x0
023c30  7402               jz 0x23c34
023c32  40                 inc ax
023c33  40                 inc ax
023c34  AB                 stosw
023c35  B84E46             mov ax,0x464e
023c38  AB                 stosw
023c39  E9FA00             jmp 0x23d36
023c3c  B82B4E             mov ax,0x4e2b
023c3f  837EFC00           cmp word [bp-0x4],byte +0x0
023c43  7402               jz 0x23c47
023c45  40                 inc ax
023c46  40                 inc ax
023c47  AB                 stosw
023c48  B041               mov al,0x41
023c4a  AB                 stosw
023c4b  E9E800             jmp 0x23d36
023c4e  807EFC00           cmp byte [bp-0x4],0x0
023c52  7403               jz 0x23c57
023c54  B02D               mov al,0x2d
023c56  AA                 stosb
023c57  8A560A             mov dl,[bp+0xa]
023c5a  80E25F             and dl,0x5f
023c5d  80FA46             cmp dl,0x46
023c60  740F               jz 0x23c71
023c62  80FA45             cmp dl,0x45
023c65  746D               jz 0x23cd4
023c67  83FBFD             cmp bx,byte -0x3
023c6a  7C68               jl 0x23cd4
023c6c  3B5E10             cmp bx,[bp+0x10]
023c6f  7F63               jg 0x23cd4
023c71  83FB28             cmp bx,byte +0x28
023c74  7F5E               jg 0x23cd4
023c76  0BDB               or bx,bx
023c78  7F0F               jg 0x23c89
023c7a  B8302E             mov ax,0x2e30
023c7d  AB                 stosw
023c7e  B90100             mov cx,0x1
023c81  7409               jz 0x23c8c
023c83  B030               mov al,0x30
023c85  AA                 stosb
023c86  43                 inc bx
023c87  75FC               jnz 0x23c85
023c89  B90000             mov cx,0x0
023c8c  36AC               ss lodsb
023c8e  0AC0               or al,al
023c90  740A               jz 0x23c9c
023c92  AA                 stosb
023c93  4B                 dec bx
023c94  75F6               jnz 0x23c8c
023c96  B02E               mov al,0x2e
023c98  AA                 stosb
023c99  41                 inc cx
023c9a  EBF0               jmp short 0x3c8c
023c9c  8B4610             mov ax,[bp+0x10]
023c9f  034EFE             add cx,[bp-0x2]
023ca2  3BC1               cmp ax,cx
023ca4  760D               jna 0x23cb3
023ca6  2BC1               sub ax,cx
023ca8  8BC8               mov cx,ax
023caa  03D8               add bx,ax
023cac  B030               mov al,0x30
023cae  F3AA               rep stosb
023cb0  4B                 dec bx
023cb1  7416               jz 0x23cc9
023cb3  4B                 dec bx
023cb4  7413               jz 0x23cc9
023cb6  807E0800           cmp byte [bp+0x8],0x0
023cba  750D               jnz 0x23cc9
023cbc  8A560A             mov dl,[bp+0xa]
023cbf  8B4E0C             mov cx,[bp+0xc]
023cc2  87DF               xchg bx,di
023cc4  E8CCFE             call 0x23b93
023cc7  87FB               xchg di,bx
023cc9  3B7E0C             cmp di,[bp+0xc]
023ccc  7503               jnz 0x23cd1
023cce  B030               mov al,0x30
023cd0  AA                 stosb
023cd1  EB63               jmp short 0x3d36
023cd3  90                 nop
023cd4  36AD               ss lodsw
023cd6  AA                 stosb
023cd7  B02E               mov al,0x2e
023cd9  0AE4               or ah,ah
023cdb  741D               jz 0x23cfa
023cdd  AA                 stosb
023cde  8AC4               mov al,ah
023ce0  AA                 stosb
023ce1  36AC               ss lodsb
023ce3  0AC0               or al,al
023ce5  75F9               jnz 0x23ce0
023ce7  807E0800           cmp byte [bp+0x8],0x0
023ceb  750D               jnz 0x23cfa
023ced  8A560A             mov dl,[bp+0xa]
023cf0  8B4E0C             mov cx,[bp+0xc]
023cf3  87DF               xchg bx,di
023cf5  E89BFE             call 0x23b93
023cf8  87FB               xchg di,bx
023cfa  B020               mov al,0x20
023cfc  22460A             and al,[bp+0xa]
023cff  0C45               or al,0x45
023d01  AA                 stosb
023d02  B82B2D             mov ax,0x2d2b
023d05  4B                 dec bx
023d06  7D04               jnl 0x23d0c
023d08  86C4               xchg al,ah
023d0a  F7DB               neg bx
023d0c  AA                 stosb
023d0d  93                 xchg ax,bx
023d0e  B93030             mov cx,0x3030
023d11  3D6300             cmp ax,0x63
023d14  7619               jna 0x23d2f
023d16  3DE703             cmp ax,0x3e7
023d19  760A               jna 0x23d25
023d1b  99                 cwd
023d1c  BBE803             mov bx,0x3e8
023d1f  F7F3               div bx
023d21  02C1               add al,cl
023d23  AA                 stosb
023d24  92                 xchg ax,dx
023d25  B364               mov bl,0x64
023d27  F6F3               div bl
023d29  02C1               add al,cl
023d2b  AA                 stosb
023d2c  86C4               xchg al,ah
023d2e  98                 cbw
023d2f  B30A               mov bl,0xa
023d31  F6F3               div bl
023d33  03C1               add ax,cx
023d35  AB                 stosw
023d36  32C0               xor al,al
023d38  AA                 stosb
023d39  07                 pop es
023d3a  5F                 pop di
023d3b  5E                 pop si
023d3c  8BE5               mov sp,bp
023d3e  5D                 pop bp
023d3f  CA1000             retf 0x10
023d42  CB                 retf
023d43  55                 push bp
023d44  8BEC               mov bp,sp
023d46  83EC18             sub sp,byte +0x18
023d49  56                 push si
023d4a  57                 push di
023d4b  C646ED00           mov byte [bp-0x13],0x0
023d4f  C646EE01           mov byte [bp-0x12],0x1
023d53  C646EF00           mov byte [bp-0x11],0x0
023d57  C646F000           mov byte [bp-0x10],0x0
023d5b  C646F100           mov byte [bp-0xf],0x0
023d5f  C746F20000         mov word [bp-0xe],0x0
023d64  C746F40100         mov word [bp-0xc],0x1
023d69  CD37               int 0x37
023d6b  2E084CCD           or [cs:si-0x33],cl
023d6f  37                 aaa
023d70  7EF6               jng 0x23d68
023d72  CD3D               int 0x3d
023d74  06                 push es
023d75  BE0080             mov si,0x8000
023d78  BFFEFF             mov di,0xfffe
023d7b  FF46F2             inc word [bp-0xe]
023d7e  FF7610             push word [bp+0x10]
023d81  FF760E             push word [bp+0xe]
023d84  FF5E06             call far [bp+0x6]
023d87  59                 pop cx
023d88  59                 pop cx
023d89  0BC0               or ax,ax
023d8b  7D03               jnl 0x23d90
023d8d  E98100             jmp 0x23e11
023d90  98                 cbw
023d91  93                 xchg ax,bx
023d92  F6C380             test bl,0x80
023d95  7507               jnz 0x23d9e
023d97  F687F34C01         test byte [bx+0x4cf3],0x1
023d9c  75DD               jnz 0x23d7b
023d9e  93                 xchg ax,bx
023d9f  FF4E12             dec word [bp+0x12]
023da2  7C68               jl 0x23e0c
023da4  3C2B               cmp al,0x2b
023da6  7407               jz 0x23daf
023da8  3C2D               cmp al,0x2d
023daa  7535               jnz 0x23de1
023dac  FE46ED             inc byte [bp-0x13]
023daf  FE46EF             inc byte [bp-0x11]
023db2  FF4E12             dec word [bp+0x12]
023db5  7C55               jl 0x23e0c
023db7  FF46F2             inc word [bp-0xe]
023dba  FF7610             push word [bp+0x10]
023dbd  FF760E             push word [bp+0xe]
023dc0  FF5E06             call far [bp+0x6]
023dc3  59                 pop cx
023dc4  59                 pop cx
023dc5  807EEE01           cmp byte [bp-0x12],0x1
023dc9  7516               jnz 0x23de1
023dcb  807EEF00           cmp byte [bp-0x11],0x0
023dcf  7410               jz 0x23de1
023dd1  3C49               cmp al,0x49
023dd3  7406               jz 0x23ddb
023dd5  3C4E               cmp al,0x4e
023dd7  7405               jz 0x23dde
023dd9  EB06               jmp short 0x3de1
023ddb  E9E201             jmp 0x23fc0
023dde  E92102             jmp 0x24002
023de1  C646EE00           mov byte [bp-0x12],0x0
023de5  3C2E               cmp al,0x2e
023de7  7432               jz 0x23e1b
023de9  3C39               cmp al,0x39
023deb  772B               ja 0x23e18
023ded  3C30               cmp al,0x30
023def  7227               jc 0x23e18
023df1  2C30               sub al,0x30
023df3  98                 cbw
023df4  47                 inc di
023df5  7F34               jg 0x23e2b
023df7  8846F6             mov [bp-0xa],al
023dfa  BF0100             mov di,0x1
023dfd  0AC0               or al,al
023dff  75B1               jnz 0x23db2
023e01  F7DF               neg di
023e03  81FE0080           cmp si,0x8000
023e07  74A9               jz 0x23db2
023e09  4E                 dec si
023e0a  EBA6               jmp short 0x3db2
023e0c  B065               mov al,0x65
023e0e  E99000             jmp 0x23ea1
023e11  C746F4FFFF         mov word [bp-0xc],0xffff
023e16  EB6D               jmp short 0x3e85
023e18  E98600             jmp 0x23ea1
023e1b  81FE0080           cmp si,0x8000
023e1f  75ED               jnz 0x23e0e
023e21  2BF6               sub si,si
023e23  0BFF               or di,di
023e25  7E8B               jng 0x23db2
023e27  8BF7               mov si,di
023e29  EB87               jmp short 0x3db2
023e2b  83FF05             cmp di,byte +0x5
023e2e  7714               ja 0x23e44
023e30  93                 xchg ax,bx
023e31  B80A00             mov ax,0xa
023e34  F766F6             mul word [bp-0xa]
023e37  03C3               add ax,bx
023e39  12D6               adc dl,dh
023e3b  8946F6             mov [bp-0xa],ax
023e3e  8956F8             mov [bp-0x8],dx
023e41  E96EFF             jmp 0x23db2
023e44  83FF12             cmp di,byte +0x12
023e47  7734               ja 0x23e7d
023e49  93                 xchg ax,bx
023e4a  B80A00             mov ax,0xa
023e4d  F766FC             mul word [bp-0x4]
023e50  8946FC             mov [bp-0x4],ax
023e53  B80A00             mov ax,0xa
023e56  F766FA             mul word [bp-0x6]
023e59  8946FA             mov [bp-0x6],ax
023e5c  52                 push dx
023e5d  B80A00             mov ax,0xa
023e60  F766F8             mul word [bp-0x8]
023e63  8946F8             mov [bp-0x8],ax
023e66  52                 push dx
023e67  B80A00             mov ax,0xa
023e6a  F766F6             mul word [bp-0xa]
023e6d  03C3               add ax,bx
023e6f  8946F6             mov [bp-0xa],ax
023e72  1156F8             adc [bp-0x8],dx
023e75  5A                 pop dx
023e76  1156FA             adc [bp-0x6],dx
023e79  5A                 pop dx
023e7a  1156FC             adc [bp-0x4],dx
023e7d  E932FF             jmp 0x23db2
023e80  C746F40000         mov word [bp-0xc],0x0
023e85  837E1200           cmp word [bp+0x12],byte +0x0
023e89  7C10               jl 0x23e9b
023e8b  FF7610             push word [bp+0x10]
023e8e  FF760E             push word [bp+0xe]
023e91  50                 push ax
023e92  FF5E0A             call far [bp+0xa]
023e95  83C406             add sp,byte +0x6
023e98  FF4EF2             dec word [bp-0xe]
023e9b  CD35               int 0x35
023e9d  EE                 out dx,al
023e9e  E90001             jmp 0x23fa1
023ea1  83FFFE             cmp di,byte -0x2
023ea4  74DA               jz 0x23e80
023ea6  81FE0080           cmp si,0x8000
023eaa  7502               jnz 0x23eae
023eac  8BF7               mov si,di
023eae  897EEA             mov [bp-0x16],di
023eb1  8976E8             mov [bp-0x18],si
023eb4  2BFF               sub di,di
023eb6  3C45               cmp al,0x45
023eb8  7404               jz 0x23ebe
023eba  3C65               cmp al,0x65
023ebc  7552               jnz 0x23f10
023ebe  FF4E12             dec word [bp+0x12]
023ec1  7C5D               jl 0x23f20
023ec3  FF46F2             inc word [bp-0xe]
023ec6  FF7610             push word [bp+0x10]
023ec9  FF760E             push word [bp+0xe]
023ecc  FF5E06             call far [bp+0x6]
023ecf  59                 pop cx
023ed0  59                 pop cx
023ed1  3C2B               cmp al,0x2b
023ed3  7407               jz 0x23edc
023ed5  3C2D               cmp al,0x2d
023ed7  7516               jnz 0x23eef
023ed9  FE46F0             inc byte [bp-0x10]
023edc  FF4E12             dec word [bp+0x12]
023edf  7C3F               jl 0x23f20
023ee1  FF46F2             inc word [bp-0xe]
023ee4  FF7610             push word [bp+0x10]
023ee7  FF760E             push word [bp+0xe]
023eea  FF5E06             call far [bp+0x6]
023eed  59                 pop cx
023eee  59                 pop cx
023eef  3C39               cmp al,0x39
023ef1  771D               ja 0x23f10
023ef3  2C30               sub al,0x30
023ef5  7217               jc 0x23f0e
023ef7  98                 cbw
023ef8  97                 xchg ax,di
023ef9  BA0A00             mov dx,0xa
023efc  F7E2               mul dx
023efe  03F8               add di,ax
023f00  81FF4413           cmp di,0x1344
023f04  7ED6               jng 0x23edc
023f06  33FF               xor di,di
023f08  C646F101           mov byte [bp-0xf],0x1
023f0c  EBCE               jmp short 0x3edc
023f0e  0430               add al,0x30
023f10  FF7610             push word [bp+0x10]
023f13  FF760E             push word [bp+0xe]
023f16  50                 push ax
023f17  FF5E0A             call far [bp+0xa]
023f1a  83C406             add sp,byte +0x6
023f1d  FF4EF2             dec word [bp-0xe]
023f20  F646F0FF           test byte [bp-0x10],0xff
023f24  7405               jz 0x23f2b
023f26  F7DF               neg di
023f28  F65EF1             neg byte [bp-0xf]
023f2b  8B5EEA             mov bx,[bp-0x16]
023f2e  0BDB               or bx,bx
023f30  7D06               jnl 0x23f38
023f32  CD35               int 0x35
023f34  EE                 out dx,al
023f35  EB6A               jmp short 0x3fa1
023f37  90                 nop
023f38  8B4EE8             mov cx,[bp-0x18]
023f3b  8BC1               mov ax,cx
023f3d  03C7               add ax,di
023f3f  807EF101           cmp byte [bp-0xf],0x1
023f43  740B               jz 0x23f50
023f45  807EF1FF           cmp byte [bp-0xf],0xff
023f49  7525               jnz 0x23f70
023f4b  CD35               int 0x35
023f4d  EE                 out dx,al
023f4e  EB18               jmp short 0x3f68
023f50  B8FFFF             mov ax,0xffff
023f53  8946F6             mov [bp-0xa],ax
023f56  8946F8             mov [bp-0x8],ax
023f59  8946FA             mov [bp-0x6],ax
023f5c  8946FC             mov [bp-0x4],ax
023f5f  C746FEFE7F         mov word [bp-0x2],0x7ffe
023f64  CD37               int 0x37
023f66  6E                 outsb
023f67  F6C746             test bh,0x46
023f6a  F4                 hlt
023f6b  0200               add al,[bx+si]
023f6d  EB32               jmp short 0x3fa1
023f6f  90                 nop
023f70  8BC3               mov ax,bx
023f72  83FB12             cmp bx,byte +0x12
023f75  7603               jna 0x23f7a
023f77  BB1200             mov bx,0x12
023f7a  03C1               add ax,cx
023f7c  2BCB               sub cx,bx
023f7e  03F9               add di,cx
023f80  CD3B               int 0x3b
023f82  6E                 outsb
023f83  F6                 db 0xf6
023f84  8BC7               mov ax,di
023f86  0BC0               or ax,ax
023f88  7417               jz 0x23fa1
023f8a  7D02               jnl 0x23f8e
023f8c  F7D8               neg ax
023f8e  50                 push ax
023f8f  9A0B00AC23         call 0x23ac:0xb
023f94  58                 pop ax
023f95  0BFF               or di,di
023f97  7D05               jnl 0x23f9e
023f99  CD3A               int 0x3a
023f9b  F9                 stc
023f9c  EB03               jmp short 0x3fa1
023f9e  CD3A               int 0x3a
023fa0  C9                 leave
023fa1  807EED00           cmp byte [bp-0x13],0x0
023fa5  7403               jz 0x23faa
023fa7  CD35               int 0x35
023fa9  E0C4               loopne 0x3f6f
023fab  7E14               jng 0x23fc1
023fad  8B5EF2             mov bx,[bp-0xe]
023fb0  26011D             add [es:di],bx
023fb3  C47E18             les di,[bp+0x18]
023fb6  8B5EF4             mov bx,[bp-0xc]
023fb9  26891D             mov [es:di],bx
023fbc  07                 pop es
023fbd  E98D00             jmp 0x2404d
023fc0  FF46F2             inc word [bp-0xe]
023fc3  FF7610             push word [bp+0x10]
023fc6  FF760E             push word [bp+0xe]
023fc9  FF5E06             call far [bp+0x6]
023fcc  59                 pop cx
023fcd  59                 pop cx
023fce  FF4E12             dec word [bp+0x12]
023fd1  7C72               jl 0x24045
023fd3  3C4E               cmp al,0x4e
023fd5  756E               jnz 0x24045
023fd7  FF46F2             inc word [bp-0xe]
023fda  FF7610             push word [bp+0x10]
023fdd  FF760E             push word [bp+0xe]
023fe0  FF5E06             call far [bp+0x6]
023fe3  59                 pop cx
023fe4  59                 pop cx
023fe5  FF4E12             dec word [bp+0x12]
023fe8  7C5B               jl 0x24045
023fea  3C46               cmp al,0x46
023fec  7557               jnz 0x24045
023fee  807EED00           cmp byte [bp-0x13],0x0
023ff2  7407               jz 0x23ffb
023ff4  CD35               int 0x35
023ff6  06                 push es
023ff7  FC                 cld
023ff8  4B                 dec bx
023ff9  EB05               jmp short 0x4000
023ffb  CD35               int 0x35
023ffd  06                 push es
023ffe  F8                 clc
023fff  4B                 dec bx
024000  EBA8               jmp short 0x3faa
024002  FF46F2             inc word [bp-0xe]
024005  FF7610             push word [bp+0x10]
024008  FF760E             push word [bp+0xe]
02400b  FF5E06             call far [bp+0x6]
02400e  59                 pop cx
02400f  59                 pop cx
024010  FF4E12             dec word [bp+0x12]
024013  7C30               jl 0x24045
024015  3C41               cmp al,0x41
024017  752C               jnz 0x24045
024019  FF46F2             inc word [bp-0xe]
02401c  FF7610             push word [bp+0x10]
02401f  FF760E             push word [bp+0xe]
024022  FF5E06             call far [bp+0x6]
024025  59                 pop cx
024026  59                 pop cx
024027  FF4E12             dec word [bp+0x12]
02402a  7C19               jl 0x24045
02402c  3C4E               cmp al,0x4e
02402e  7515               jnz 0x24045
024030  807EED00           cmp byte [bp-0x13],0x0
024034  7407               jz 0x2403d
024036  CD35               int 0x35
024038  06                 push es
024039  044C               add al,0x4c
02403b  EB05               jmp short 0x4042
02403d  CD35               int 0x35
02403f  06                 push es
024040  004CE9             add [si-0x17],cl
024043  65FFC7             gs inc di
024046  46                 inc si
024047  F4                 hlt
024048  0000               add [bx+si],al
02404a  E933FE             jmp 0x23e80
02404d  5F                 pop di
02404e  5E                 pop si
02404f  8BE5               mov sp,bp
024051  5D                 pop bp
024052  CB                 retf
024053  CD39               int 0x39
024055  D8CB               fmul st3
024057  55                 push bp
024058  8BEC               mov bp,sp
02405a  83EC0A             sub sp,byte +0xa
02405d  CD37               int 0x37
02405f  7EF6               jng 0x24057
024061  F7460A0400         test word [bp+0xa],0x4
024066  7431               jz 0x24099
024068  B80100             mov ax,0x1
02406b  50                 push ax
02406c  CD37               int 0x37
02406e  6E                 outsb
02406f  F683EC0ACD         test byte [bp+di+0xaec],0xcd
024074  37                 aaa
024075  7EEA               jng 0x24061
024077  CD3D               int 0x3d
024079  FF36564B           push word [0x4b56]
02407d  FF36544B           push word [0x4b54]
024081  FF36524B           push word [0x4b52]
024085  FF36504B           push word [0x4b50]
024089  9A0400A023         call 0x23a0:0x4
02408e  C45E06             les bx,[bp+0x6]
024091  CD3C               int 0x3c
024093  DD1F               fstp qword [bx]
024095  CD3D               int 0x3d
024097  EB3D               jmp short 0x40d6
024099  F7460A0800         test word [bp+0xa],0x8
02409e  740F               jz 0x240af
0240a0  CD37               int 0x37
0240a2  6E                 outsb
0240a3  F6C45E             test ah,0x5e
0240a6  06                 push es
0240a7  CD3C               int 0x3c
0240a9  DB3F               fstp tword [bx]
0240ab  CD3D               int 0x3d
0240ad  EB27               jmp short 0x40d6
0240af  33C0               xor ax,ax
0240b1  50                 push ax
0240b2  CD37               int 0x37
0240b4  6E                 outsb
0240b5  F683EC0ACD         test byte [bp+di+0xaec],0xcd
0240ba  37                 aaa
0240bb  7EEA               jng 0x240a7
0240bd  CD3D               int 0x3d
0240bf  B8F07F             mov ax,0x7ff0
0240c2  50                 push ax
0240c3  33C0               xor ax,ax
0240c5  50                 push ax
0240c6  50                 push ax
0240c7  50                 push ax
0240c8  9A0400A023         call 0x23a0:0x4
0240cd  C45E06             les bx,[bp+0x6]
