017980  008B46FE           add [bp+di-0x1ba],cl
017984  5F                 pop di
017985  5E                 pop si
017986  07                 pop es
017987  1F                 pop ds
017988  8BE5               mov sp,bp
01798a  5D                 pop bp
01798b  CA0200             retf 0x2
01798e  55                 push bp
01798f  8BEC               mov bp,sp
017991  83EC1E             sub sp,byte +0x1e
017994  1E                 push ds
017995  06                 push es
017996  56                 push si
017997  57                 push di
017998  B83427             mov ax,0x2734
01799b  8ED8               mov ds,ax
01799d  803EE23601         cmp byte [0x36e2],0x1
0179a2  7405               jz 0x179a9
0179a4  9AA8009817         call 0x1798:0xa8
0179a9  A12C2E             mov ax,[0x2e2c]
0179ac  8946FC             mov [bp-0x4],ax
0179af  8B4610             mov ax,[bp+0x10]
0179b2  8ED8               mov ds,ax
0179b4  8B760E             mov si,[bp+0xe]
0179b7  8976F8             mov [bp-0x8],si
0179ba  8B5E0C             mov bx,[bp+0xc]
0179bd  035EF8             add bx,[bp-0x8]
0179c0  4B                 dec bx
0179c1  895EF6             mov [bp-0xa],bx
0179c4  8A04               mov al,[si]
0179c6  3C0A               cmp al,0xa
0179c8  7407               jz 0x179d1
0179ca  C746FEFBFF         mov word [bp-0x2],0xfffb
0179cf  EB4A               jmp short 0x7a1b
0179d1  9ADE00C916         call 0x16c9:0xde
0179d6  3D0000             cmp ax,0x0
0179d9  7D05               jnl 0x179e0
0179db  8946FE             mov [bp-0x2],ax
0179de  EB3B               jmp short 0x7a1b
0179e0  50                 push ax
0179e1  9A9F01C916         call 0x16c9:0x19f
0179e6  3D0000             cmp ax,0x0
0179e9  7307               jnc 0x179f2
0179eb  C746FE19FC         mov word [bp-0x2],0xfc19
0179f0  EB29               jmp short 0x7a1b
0179f2  8BF8               mov di,ax
0179f4  8BC2               mov ax,dx
0179f6  8EC0               mov es,ax
0179f8  837EFC01           cmp word [bp-0x4],byte +0x1
0179fc  7519               jnz 0x17a17
0179fe  26803D09           cmp byte [es:di],0x9
017a02  7413               jz 0x17a17
017a04  55                 push bp
017a05  B40F               mov ah,0xf
017a07  CD10               int 0x10
017a09  5D                 pop bp
017a0a  263A4516           cmp al,[es:di+0x16]
017a0e  7407               jz 0x17a17
017a10  C746FEF9FF         mov word [bp-0x2],0xfff9
017a15  EB04               jmp short 0x7a1b
017a17  26FF6D24           jmp far [es:di+0x24]
017a1b  8B46FE             mov ax,[bp-0x2]
017a1e  5F                 pop di
017a1f  5E                 pop si
017a20  07                 pop es
017a21  1F                 pop ds
017a22  8BE5               mov sp,bp
017a24  5D                 pop bp
017a25  CA0C00             retf 0xc
017a28  B80000             mov ax,0x0
017a2b  50                 push ax
017a2c  9A9F01C916         call 0x16c9:0x19f
017a31  8BD8               mov bx,ax
017a33  C747247C02         mov word [bx+0x24],0x27c
017a38  C747269817         mov word [bx+0x26],0x1798
017a3d  B80100             mov ax,0x1
017a40  50                 push ax
017a41  9A9F01C916         call 0x16c9:0x19f
017a46  8BD8               mov bx,ax
017a48  C747247C02         mov word [bx+0x24],0x27c
017a4d  C747269817         mov word [bx+0x26],0x1798
017a52  B80200             mov ax,0x2
017a55  50                 push ax
017a56  9A9F01C916         call 0x16c9:0x19f
017a5b  8BD8               mov bx,ax
017a5d  C74724B803         mov word [bx+0x24],0x3b8
017a62  C747269817         mov word [bx+0x26],0x1798
017a67  B80300             mov ax,0x3
017a6a  50                 push ax
017a6b  9A9F01C916         call 0x16c9:0x19f
017a70  8BD8               mov bx,ax
017a72  C74724B803         mov word [bx+0x24],0x3b8
017a77  C747269817         mov word [bx+0x26],0x1798
017a7c  B80400             mov ax,0x4
017a7f  50                 push ax
017a80  9A9F01C916         call 0x16c9:0x19f
017a85  8BD8               mov bx,ax
017a87  C74724B803         mov word [bx+0x24],0x3b8
017a8c  C747269817         mov word [bx+0x26],0x1798
017a91  B80500             mov ax,0x5
017a94  50                 push ax
017a95  9A9F01C916         call 0x16c9:0x19f
017a9a  8BD8               mov bx,ax
017a9c  C74724B803         mov word [bx+0x24],0x3b8
017aa1  C747269817         mov word [bx+0x26],0x1798
017aa6  B80600             mov ax,0x6
017aa9  50                 push ax
017aaa  9A9F01C916         call 0x16c9:0x19f
017aaf  8BD8               mov bx,ax
017ab1  C74724B803         mov word [bx+0x24],0x3b8
017ab6  C747269817         mov word [bx+0x26],0x1798
017abb  B80700             mov ax,0x7
017abe  50                 push ax
017abf  9A9F01C916         call 0x16c9:0x19f
017ac4  8BD8               mov bx,ax
017ac6  C74724B803         mov word [bx+0x24],0x3b8
017acb  C747269817         mov word [bx+0x26],0x1798
017ad0  B80800             mov ax,0x8
017ad3  50                 push ax
017ad4  9A9F01C916         call 0x16c9:0x19f
017ad9  8BD8               mov bx,ax
017adb  C747249705         mov word [bx+0x24],0x597
017ae0  C747269817         mov word [bx+0x26],0x1798
017ae5  B80900             mov ax,0x9
017ae8  50                 push ax
017ae9  9A9F01C916         call 0x16c9:0x19f
017aee  8BD8               mov bx,ax
017af0  C747245B06         mov word [bx+0x24],0x65b
017af5  C747269817         mov word [bx+0x26],0x1798
017afa  B80A00             mov ax,0xa
017afd  50                 push ax
017afe  9A9F01C916         call 0x16c9:0x19f
017b03  8BD8               mov bx,ax
017b05  C74724B803         mov word [bx+0x24],0x3b8
017b0a  C747269817         mov word [bx+0x26],0x1798
017b0f  B80B00             mov ax,0xb
017b12  50                 push ax
017b13  9A9F01C916         call 0x16c9:0x19f
017b18  8BD8               mov bx,ax
017b1a  C74724B208         mov word [bx+0x24],0x8b2
017b1f  C747269817         mov word [bx+0x26],0x1798
017b24  B80C00             mov ax,0xc
017b27  50                 push ax
017b28  9A9F01C916         call 0x16c9:0x19f
017b2d  8BD8               mov bx,ax
017b2f  C74724B208         mov word [bx+0x24],0x8b2
017b34  C747269817         mov word [bx+0x26],0x1798
017b39  B80D00             mov ax,0xd
017b3c  50                 push ax
017b3d  9A9F01C916         call 0x16c9:0x19f
017b42  8BD8               mov bx,ax
017b44  C74724B208         mov word [bx+0x24],0x8b2
017b49  C747269817         mov word [bx+0x26],0x1798
017b4e  B80E00             mov ax,0xe
017b51  50                 push ax
017b52  9A9F01C916         call 0x16c9:0x19f
017b57  8BD8               mov bx,ax
017b59  C74724B803         mov word [bx+0x24],0x3b8
017b5e  C747269817         mov word [bx+0x26],0x1798
017b63  B80F00             mov ax,0xf
017b66  50                 push ax
017b67  9A9F01C916         call 0x16c9:0x19f
017b6c  8BD8               mov bx,ax
017b6e  C74724B803         mov word [bx+0x24],0x3b8
017b73  C747269817         mov word [bx+0x26],0x1798
017b78  B81000             mov ax,0x10
017b7b  50                 push ax
017b7c  9A9F01C916         call 0x16c9:0x19f
017b81  8BD8               mov bx,ax
017b83  C747248807         mov word [bx+0x24],0x788
017b88  C747269817         mov word [bx+0x26],0x1798
017b8d  B81100             mov ax,0x11
017b90  50                 push ax
017b91  9A9F01C916         call 0x16c9:0x19f
017b96  8BD8               mov bx,ax
017b98  C747248807         mov word [bx+0x24],0x788
017b9d  C747269817         mov word [bx+0x26],0x1798
017ba2  B81200             mov ax,0x12
017ba5  50                 push ax
017ba6  9A9F01C916         call 0x16c9:0x19f
017bab  8BD8               mov bx,ax
017bad  C74724B803         mov word [bx+0x24],0x3b8
017bb2  C747269817         mov word [bx+0x26],0x1798
017bb7  B81300             mov ax,0x13
017bba  50                 push ax
017bbb  9A9F01C916         call 0x16c9:0x19f
017bc0  8BD8               mov bx,ax
017bc2  C74724D609         mov word [bx+0x24],0x9d6
017bc7  C747269817         mov word [bx+0x26],0x1798
017bcc  B81400             mov ax,0x14
017bcf  50                 push ax
017bd0  9A9F01C916         call 0x16c9:0x19f
017bd5  8BD8               mov bx,ax
017bd7  C74724D609         mov word [bx+0x24],0x9d6
017bdc  C747269817         mov word [bx+0x26],0x1798
017be1  B81500             mov ax,0x15
017be4  50                 push ax
017be5  9A9F01C916         call 0x16c9:0x19f
017bea  8BD8               mov bx,ax
017bec  C74724D609         mov word [bx+0x24],0x9d6
017bf1  C747269817         mov word [bx+0x26],0x1798
017bf6  C606E23601         mov byte [0x36e2],0x1
017bfb  CB                 retf
017bfc  8B4408             mov ax,[si+0x8]
017bff  2B4404             sub ax,[si+0x4]
017c02  40                 inc ax
017c03  8B5E0A             mov bx,[bp+0xa]
017c06  03D8               add bx,ax
017c08  263B5D18           cmp bx,[es:di+0x18]
017c0c  7608               jna 0x17c16
017c0e  268B4518           mov ax,[es:di+0x18]
017c12  2B460A             sub ax,[bp+0xa]
017c15  40                 inc ax
017c16  8A5C03             mov bl,[si+0x3]
017c19  32FF               xor bh,bh
017c1b  F7E3               mul bx
017c1d  B308               mov bl,0x8
017c1f  F6F3               div bl
017c21  8ACC               mov cl,ah
017c23  32E4               xor ah,ah
017c25  8946F0             mov [bp-0x10],ax
017c28  FF4EF0             dec word [bp-0x10]
017c2b  C746F20000         mov word [bp-0xe],0x0
017c30  80F900             cmp cl,0x0
017c33  7411               jz 0x17c46
017c35  C746F20100         mov word [bp-0xe],0x1
017c3a  B080               mov al,0x80
017c3c  FEC9               dec cl
017c3e  D2F8               sar al,cl
017c40  8846F4             mov [bp-0xc],al
017c43  FF46F0             inc word [bp-0x10]
017c46  8B560A             mov dx,[bp+0xa]
017c49  B104               mov cl,0x4
017c4b  262A4D17           sub cl,[es:di+0x17]
017c4f  D3EA               shr dx,cl
017c51  8B4608             mov ax,[bp+0x8]
017c54  D1E8               shr ax,1
017c56  B104               mov cl,0x4
017c58  D3E0               shl ax,cl
017c5a  03D0               add dx,ax
017c5c  D1E0               shl ax,1
017c5e  D1E0               shl ax,1
017c60  03D0               add dx,ax
017c62  8B4608             mov ax,[bp+0x8]
017c65  250100             and ax,0x1
017c68  8946FA             mov [bp-0x6],ax
017c6b  3D0100             cmp ax,0x1
017c6e  7504               jnz 0x17c74
017c70  81C20020           add dx,0x2000
017c74  8B440A             mov ax,[si+0xa]
017c77  2B4406             sub ax,[si+0x6]
017c7a  40                 inc ax
017c7b  8B5E08             mov bx,[bp+0x8]
017c7e  03D8               add bx,ax
017c80  263B5D1A           cmp bx,[es:di+0x1a]
017c84  7607               jna 0x17c8d
017c86  268B451A           mov ax,[es:di+0x1a]
017c8a  2B4608             sub ax,[bp+0x8]
017c8d  8AF8               mov bh,al
017c8f  B300               mov bl,0x0
017c91  268B451E           mov ax,[es:di+0x1e]
017c95  8EC0               mov es,ax
017c97  8BFA               mov di,dx
017c99  8B5442             mov dx,[si+0x42]
017c9c  8B46FA             mov ax,[bp-0x6]
017c9f  8AF0               mov dh,al
017ca1  B80020             mov ax,0x2000
017ca4  2B4442             sub ax,[si+0x42]
017ca7  8946FC             mov [bp-0x4],ax
017caa  81C68000           add si,0x80
017cae  FC                 cld
017caf  32ED               xor ch,ch
017cb1  B101               mov cl,0x1
017cb3  AC                 lodsb
017cb4  8AE0               mov ah,al
017cb6  80E4C0             and ah,0xc0
017cb9  80FCC0             cmp ah,0xc0
017cbc  7506               jnz 0x17cc4
017cbe  8AC8               mov cl,al
017cc0  80E9C0             sub cl,0xc0
017cc3  AC                 lodsb
017cc4  3A5EF0             cmp bl,[bp-0x10]
017cc7  721D               jc 0x17ce6
017cc9  771E               ja 0x17ce9
017ccb  837EF201           cmp word [bp-0xe],byte +0x1
017ccf  7515               jnz 0x17ce6
017cd1  50                 push ax
017cd2  268A25             mov ah,[es:di]
017cd5  0A66F4             or ah,[bp-0xc]
017cd8  2A66F4             sub ah,[bp-0xc]
017cdb  2246F4             and al,[bp-0xc]
017cde  0AC4               or al,ah
017ce0  268805             mov [es:di],al
017ce3  58                 pop ax
017ce4  EB03               jmp short 0x7ce9
017ce6  268805             mov [es:di],al
017ce9  47                 inc di
017cea  FEC3               inc bl
017cec  3ADA               cmp bl,dl
017cee  751C               jnz 0x17d0c
017cf0  FECF               dec bh
017cf2  32DB               xor bl,bl
017cf4  80FF00             cmp bh,0x0
017cf7  742D               jz 0x17d26
017cf9  80F601             xor dh,0x1
017cfc  80FE01             cmp dh,0x1
017cff  7505               jnz 0x17d06
017d01  037EFC             add di,[bp-0x4]
017d04  EB06               jmp short 0x7d0c
017d06  81EFB01F           sub di,0x1fb0
017d0a  2BFA               sub di,dx
017d0c  E2B6               loop 0x7cc4
017d0e  3B76F6             cmp si,[bp-0xa]
017d11  7611               jna 0x17d24
017d13  56                 push si
017d14  9AD3009318         call 0x1893:0xd3
017d19  8BF0               mov si,ax
017d1b  7307               jnc 0x17d24
017d1d  C746FEFDFF         mov word [bp-0x2],0xfffd
017d22  EB07               jmp short 0x7d2b
017d24  EB89               jmp short 0x7caf
017d26  C746FE0000         mov word [bp-0x2],0x0
017d2b  8B46FE             mov ax,[bp-0x2]
017d2e  5F                 pop di
017d2f  5E                 pop si
017d30  07                 pop es
017d31  1F                 pop ds
017d32  8BE5               mov sp,bp
017d34  5D                 pop bp
017d35  CA0C00             retf 0xc
017d38  268B4518           mov ax,[es:di+0x18]
017d3c  B103               mov cl,0x3
017d3e  D3E8               shr ax,cl
017d40  8946EA             mov [bp-0x16],ax
017d43  C746F20000         mov word [bp-0xe],0x0
017d48  8B4408             mov ax,[si+0x8]
017d4b  2B4404             sub ax,[si+0x4]
017d4e  40                 inc ax
017d4f  8B5E0A             mov bx,[bp+0xa]
017d52  03D8               add bx,ax
017d54  263B5D18           cmp bx,[es:di+0x18]
017d58  760F               jna 0x17d69
017d5a  268B4518           mov ax,[es:di+0x18]
017d5e  2B460A             sub ax,[bp+0xa]
017d61  40                 inc ax
017d62  A807               test al,0x7
017d64  7403               jz 0x17d69
017d66  40                 inc ax
017d67  24F8               and al,0xf8
017d69  8A5C03             mov bl,[si+0x3]
017d6c  32FF               xor bh,bh
017d6e  F7E3               mul bx
017d70  B308               mov bl,0x8
017d72  F6F3               div bl
017d74  8ACC               mov cl,ah
017d76  32E4               xor ah,ah
017d78  8946F0             mov [bp-0x10],ax
017d7b  FF4EF0             dec word [bp-0x10]
017d7e  80F900             cmp cl,0x0
017d81  7411               jz 0x17d94
017d83  C746F20100         mov word [bp-0xe],0x1
017d88  B080               mov al,0x80
017d8a  FEC9               dec cl
017d8c  D2F8               sar al,cl
017d8e  8846F4             mov [bp-0xc],al
017d91  FF46F0             inc word [bp-0x10]
017d94  B005               mov al,0x5
017d96  BACE03             mov dx,0x3ce
017d99  EE                 out dx,al
017d9a  42                 inc dx
017d9b  B000               mov al,0x0
017d9d  EE                 out dx,al
017d9e  B008               mov al,0x8
017da0  BACE03             mov dx,0x3ce
017da3  EE                 out dx,al
017da4  42                 inc dx
017da5  B0FF               mov al,0xff
017da7  EE                 out dx,al
017da8  C646E801           mov byte [bp-0x18],0x1
017dac  B002               mov al,0x2
017dae  BAC403             mov dx,0x3c4
017db1  EE                 out dx,al
017db2  42                 inc dx
017db3  8A46E8             mov al,[bp-0x18]
017db6  EE                 out dx,al
017db7  C746E40100         mov word [bp-0x1c],0x1
017dbc  C746E60800         mov word [bp-0x1a],0x8
017dc1  807C4103           cmp byte [si+0x41],0x3
017dc5  7505               jnz 0x17dcc
017dc7  C746E60400         mov word [bp-0x1a],0x4
017dcc  807C4101           cmp byte [si+0x41],0x1
017dd0  7514               jnz 0x17de6
017dd2  C746E40F00         mov word [bp-0x1c],0xf
017dd7  C746E60100         mov word [bp-0x1a],0x1
017ddc  B002               mov al,0x2
017dde  BAC403             mov dx,0x3c4
017de1  EE                 out dx,al
017de2  42                 inc dx
017de3  B00F               mov al,0xf
017de5  EE                 out dx,al
017de6  268B4520           mov ax,[es:di+0x20]
017dea  8B5E06             mov bx,[bp+0x6]
017ded  F7E3               mul bx
017def  8BD0               mov dx,ax
017df1  8B460A             mov ax,[bp+0xa]
017df4  B103               mov cl,0x3
017df6  D3E8               shr ax,cl
017df8  03D0               add dx,ax
017dfa  8B4608             mov ax,[bp+0x8]
017dfd  837EEA50           cmp word [bp-0x16],byte +0x50
017e01  7414               jz 0x17e17
017e03  837EEA64           cmp word [bp-0x16],byte +0x64
017e07  741C               jz 0x17e25
017e09  B103               mov cl,0x3
017e0b  D3E0               shl ax,cl
017e0d  03D0               add dx,ax
017e0f  D1E0               shl ax,1
017e11  D1E0               shl ax,1
017e13  03D0               add dx,ax
017e15  EB20               jmp short 0x7e37
017e17  B104               mov cl,0x4
017e19  D3E0               shl ax,cl
017e1b  03D0               add dx,ax
017e1d  D1E0               shl ax,1
017e1f  D1E0               shl ax,1
017e21  03D0               add dx,ax
017e23  EB12               jmp short 0x7e37
017e25  D1E0               shl ax,1
017e27  D1E0               shl ax,1
017e29  03D0               add dx,ax
017e2b  D1E0               shl ax,1
017e2d  D1E0               shl ax,1
017e2f  D1E0               shl ax,1
017e31  03D0               add dx,ax
017e33  D1E0               shl ax,1
017e35  03D0               add dx,ax
017e37  8B440A             mov ax,[si+0xa]
017e3a  2B4406             sub ax,[si+0x6]
017e3d  40                 inc ax
017e3e  8946EE             mov [bp-0x12],ax
017e41  8B5E08             mov bx,[bp+0x8]
017e44  03D8               add bx,ax
017e46  263B5D1A           cmp bx,[es:di+0x1a]
017e4a  760B               jna 0x17e57
017e4c  268B451A           mov ax,[es:di+0x1a]
017e50  2B4608             sub ax,[bp+0x8]
017e53  40                 inc ax
017e54  8946EE             mov [bp-0x12],ax
017e57  BB0000             mov bx,0x0
017e5a  268B451E           mov ax,[es:di+0x1e]
017e5e  8EC0               mov es,ax
017e60  8BFA               mov di,dx
017e62  8B4442             mov ax,[si+0x42]
017e65  8946EC             mov [bp-0x14],ax
017e68  81C68000           add si,0x80
017e6c  FC                 cld
017e6d  B90100             mov cx,0x1
017e70  AC                 lodsb
017e71  8AE0               mov ah,al
017e73  80E4C0             and ah,0xc0
017e76  80FCC0             cmp ah,0xc0
017e79  7506               jnz 0x17e81
017e7b  8AC8               mov cl,al
017e7d  80E9C0             sub cl,0xc0
017e80  AC                 lodsb
017e81  3B5EF0             cmp bx,[bp-0x10]
017e84  7229               jc 0x17eaf
017e86  772A               ja 0x17eb2
017e88  837EF201           cmp word [bp-0xe],byte +0x1
017e8c  7521               jnz 0x17eaf
017e8e  50                 push ax
017e8f  B008               mov al,0x8
017e91  BACE03             mov dx,0x3ce
017e94  EE                 out dx,al
017e95  42                 inc dx
017e96  8A46F4             mov al,[bp-0xc]
017e99  EE                 out dx,al
017e9a  268A01             mov al,[es:bx+di]
017e9d  58                 pop ax
017e9e  268801             mov [es:bx+di],al
017ea1  50                 push ax
017ea2  B008               mov al,0x8
017ea4  BACE03             mov dx,0x3ce
017ea7  EE                 out dx,al
017ea8  42                 inc dx
017ea9  B0FF               mov al,0xff
017eab  EE                 out dx,al
017eac  58                 pop ax
017ead  EB03               jmp short 0x7eb2
017eaf  268801             mov [es:bx+di],al
017eb2  43                 inc bx
017eb3  3B5EEC             cmp bx,[bp-0x14]
017eb6  7528               jnz 0x17ee0
017eb8  33DB               xor bx,bx
017eba  8B56E6             mov dx,[bp-0x1a]
017ebd  D066E8             shl byte [bp-0x18],1
017ec0  3856E8             cmp [bp-0x18],dl
017ec3  760E               jna 0x17ed3
017ec5  8B56E4             mov dx,[bp-0x1c]
017ec8  8856E8             mov [bp-0x18],dl
017ecb  037EEA             add di,[bp-0x16]
017ece  FF4EEE             dec word [bp-0x12]
017ed1  7428               jz 0x17efb
017ed3  50                 push ax
017ed4  B002               mov al,0x2
017ed6  BAC403             mov dx,0x3c4
017ed9  EE                 out dx,al
017eda  42                 inc dx
017edb  8A46E8             mov al,[bp-0x18]
017ede  EE                 out dx,al
017edf  58                 pop ax
017ee0  E29F               loop 0x7e81
017ee2  3B76F6             cmp si,[bp-0xa]
017ee5  7611               jna 0x17ef8
017ee7  56                 push si
017ee8  9AD3009318         call 0x1893:0xd3
017eed  8BF0               mov si,ax
017eef  7307               jnc 0x17ef8
017ef1  C746FEFDFF         mov word [bp-0x2],0xfffd
017ef6  EB12               jmp short 0x7f0a
017ef8  E972FF             jmp 0x17e6d
017efb  B002               mov al,0x2
017efd  BAC403             mov dx,0x3c4
017f00  EE                 out dx,al
017f01  42                 inc dx
017f02  B0FF               mov al,0xff
017f04  EE                 out dx,al
017f05  C746FE0000         mov word [bp-0x2],0x0
017f0a  8B46FE             mov ax,[bp-0x2]
017f0d  5F                 pop di
017f0e  5E                 pop si
017f0f  07                 pop es
017f10  1F                 pop ds
017f11  8BE5               mov sp,bp
017f13  5D                 pop bp
017f14  CA0C00             retf 0xc
017f17  268B4518           mov ax,[es:di+0x18]
017f1b  8946EA             mov [bp-0x16],ax
017f1e  8B4408             mov ax,[si+0x8]
017f21  2B4404             sub ax,[si+0x4]
017f24  40                 inc ax
017f25  8B5E0A             mov bx,[bp+0xa]
017f28  03D8               add bx,ax
017f2a  263B5D18           cmp bx,[es:di+0x18]
017f2e  7607               jna 0x17f37
017f30  268B4518           mov ax,[es:di+0x18]
017f34  2B460A             sub ax,[bp+0xa]
017f37  48                 dec ax
017f38  8946F0             mov [bp-0x10],ax
017f3b  8B4608             mov ax,[bp+0x8]
017f3e  86E0               xchg ah,al
017f40  8BD0               mov dx,ax
017f42  D1E8               shr ax,1
017f44  D1E8               shr ax,1
017f46  03D0               add dx,ax
017f48  8B460A             mov ax,[bp+0xa]
017f4b  03D0               add dx,ax
017f4d  8B440A             mov ax,[si+0xa]
017f50  2B4406             sub ax,[si+0x6]
017f53  40                 inc ax
017f54  8946EE             mov [bp-0x12],ax
017f57  8B5E08             mov bx,[bp+0x8]
017f5a  03D8               add bx,ax
017f5c  263B5D1A           cmp bx,[es:di+0x1a]
017f60  760B               jna 0x17f6d
017f62  268B451A           mov ax,[es:di+0x1a]
017f66  2B4608             sub ax,[bp+0x8]
017f69  40                 inc ax
017f6a  8946EE             mov [bp-0x12],ax
017f6d  BB0000             mov bx,0x0
017f70  268B451E           mov ax,[es:di+0x1e]
017f74  8EC0               mov es,ax
017f76  8BFA               mov di,dx
017f78  8B4442             mov ax,[si+0x42]
017f7b  8946EC             mov [bp-0x14],ax
017f7e  81C68000           add si,0x80
017f82  FC                 cld
017f83  B90100             mov cx,0x1
017f86  AC                 lodsb
017f87  8AE0               mov ah,al
017f89  80E4C0             and ah,0xc0
017f8c  80FCC0             cmp ah,0xc0
017f8f  7506               jnz 0x17f97
017f91  8AC8               mov cl,al
017f93  80E9C0             sub cl,0xc0
017f96  AC                 lodsb
017f97  3B5EF0             cmp bx,[bp-0x10]
017f9a  7703               ja 0x17f9f
017f9c  268801             mov [es:bx+di],al
017f9f  43                 inc bx
017fa0  3B5EEC             cmp bx,[bp-0x14]
017fa3  750A               jnz 0x17faf
017fa5  33DB               xor bx,bx
017fa7  037EEA             add di,[bp-0x16]
017faa  FF4EEE             dec word [bp-0x12]
017fad  741A               jz 0x17fc9
017faf  E2E6               loop 0x7f97
017fb1  3B76F6             cmp si,[bp-0xa]
017fb4  7611               jna 0x17fc7
017fb6  56                 push si
017fb7  9AD3009318         call 0x1893:0xd3
017fbc  8BF0               mov si,ax
017fbe  7307               jnc 0x17fc7
017fc0  C746FEFDFF         mov word [bp-0x2],0xfffd
017fc5  EB07               jmp short 0x7fce
017fc7  EBBA               jmp short 0x7f83
017fc9  C746FE0000         mov word [bp-0x2],0x0
017fce  8B46FE             mov ax,[bp-0x2]
017fd1  5F                 pop di
017fd2  5E                 pop si
017fd3  07                 pop es
017fd4  1F                 pop ds
017fd5  8BE5               mov sp,bp
017fd7  5D                 pop bp
017fd8  CA0C00             retf 0xc
017fdb  8B4408             mov ax,[si+0x8]
017fde  2B4404             sub ax,[si+0x4]
017fe1  40                 inc ax
017fe2  8B5E0A             mov bx,[bp+0xa]
017fe5  03D8               add bx,ax
017fe7  263B5D18           cmp bx,[es:di+0x18]
017feb  7608               jna 0x17ff5
017fed  268B4518           mov ax,[es:di+0x18]
017ff1  2B460A             sub ax,[bp+0xa]
017ff4  40                 inc ax
017ff5  B308               mov bl,0x8
017ff7  F6F3               div bl
017ff9  8ACC               mov cl,ah
017ffb  32E4               xor ah,ah
017ffd  8946F0             mov [bp-0x10],ax
018000  FF4EF0             dec word [bp-0x10]
018003  C746F20000         mov word [bp-0xe],0x0
018008  80F900             cmp cl,0x0
01800b  7411               jz 0x1801e
01800d  C746F20100         mov word [bp-0xe],0x1
018012  B080               mov al,0x80
018014  FEC9               dec cl
018016  D2F8               sar al,cl
018018  8846F4             mov [bp-0xc],al
01801b  FF46F0             inc word [bp-0x10]
01801e  8B4608             mov ax,[bp+0x8]
018021  32E4               xor ah,ah
018023  2403               and al,0x3
018025  8946FA             mov [bp-0x6],ax
018028  268B4520           mov ax,[es:di+0x20]
01802c  8B5E06             mov bx,[bp+0x6]
01802f  F7E3               mul bx
018031  8BC8               mov cx,ax
018033  8B4608             mov ax,[bp+0x8]
018036  8B5E0A             mov bx,[bp+0xa]
018039  D1E8               shr ax,1
01803b  D1DB               rcr bx,1
01803d  D1E8               shr ax,1
01803f  D1DB               rcr bx,1
018041  D1EB               shr bx,1
018043  B45A               mov ah,0x5a
018045  F6E4               mul ah
018047  03D8               add bx,ax
018049  03CB               add cx,bx
01804b  8B440A             mov ax,[si+0xa]
01804e  2B4406             sub ax,[si+0x6]
018051  40                 inc ax
018052  8946EE             mov [bp-0x12],ax
018055  8B5E08             mov bx,[bp+0x8]
018058  03D8               add bx,ax
01805a  263B5D1A           cmp bx,[es:di+0x1a]
01805e  760B               jna 0x1806b
018060  268B451A           mov ax,[es:di+0x1a]
018064  2B4608             sub ax,[bp+0x8]
018067  40                 inc ax
018068  8946EE             mov [bp-0x12],ax
01806b  BB0000             mov bx,0x0
01806e  8B56FA             mov dx,[bp-0x6]
018071  268B451E           mov ax,[es:di+0x1e]
018075  8EC0               mov es,ax
018077  8BF9               mov di,cx
018079  8B4442             mov ax,[si+0x42]
01807c  8946EC             mov [bp-0x14],ax
01807f  81C68000           add si,0x80
018083  FC                 cld
018084  B90100             mov cx,0x1
018087  AC                 lodsb
018088  8AE0               mov ah,al
01808a  80E4C0             and ah,0xc0
01808d  80FCC0             cmp ah,0xc0
018090  7506               jnz 0x18098
018092  8AC8               mov cl,al
018094  80E9C0             sub cl,0xc0
018097  AC                 lodsb
018098  3A5EF0             cmp bl,[bp-0x10]
01809b  721D               jc 0x180ba
01809d  771E               ja 0x180bd
01809f  837EF201           cmp word [bp-0xe],byte +0x1
0180a3  7515               jnz 0x180ba
0180a5  50                 push ax
0180a6  268A21             mov ah,[es:bx+di]
0180a9  0A66F4             or ah,[bp-0xc]
0180ac  2A66F4             sub ah,[bp-0xc]
0180af  2246F4             and al,[bp-0xc]
0180b2  0AC4               or al,ah
0180b4  268801             mov [es:bx+di],al
0180b7  58                 pop ax
0180b8  EB03               jmp short 0x80bd
0180ba  268801             mov [es:bx+di],al
0180bd  43                 inc bx
0180be  3B5EEC             cmp bx,[bp-0x14]
0180c1  7519               jnz 0x180dc
0180c3  33DB               xor bx,bx
0180c5  FF4EEE             dec word [bp-0x12]
0180c8  742C               jz 0x180f6
0180ca  42                 inc dx
0180cb  83FA04             cmp dx,byte +0x4
0180ce  7208               jc 0x180d8
0180d0  81EFA65F           sub di,0x5fa6
0180d4  33D2               xor dx,dx
0180d6  EB04               jmp short 0x80dc
0180d8  81C70020           add di,0x2000
0180dc  E2BA               loop 0x8098
0180de  3B76F6             cmp si,[bp-0xa]
0180e1  7611               jna 0x180f4
0180e3  56                 push si
0180e4  9AD3009318         call 0x1893:0xd3
0180e9  8BF0               mov si,ax
0180eb  7307               jnc 0x180f4
0180ed  C746FEFDFF         mov word [bp-0x2],0xfffd
0180f2  EB07               jmp short 0x80fb
0180f4  EB8E               jmp short 0x8084
0180f6  C746FE0000         mov word [bp-0x2],0x0
0180fb  8B46FE             mov ax,[bp-0x2]
0180fe  5F                 pop di
0180ff  5E                 pop si
018100  07                 pop es
018101  1F                 pop ds
018102  8BE5               mov sp,bp
018104  5D                 pop bp
018105  CA0C00             retf 0xc
018108  268B4518           mov ax,[es:di+0x18]
01810c  8946EA             mov [bp-0x16],ax
01810f  8B4408             mov ax,[si+0x8]
018112  2B4404             sub ax,[si+0x4]
018115  40                 inc ax
018116  8B5E0A             mov bx,[bp+0xa]
018119  03D8               add bx,ax
01811b  263B5D18           cmp bx,[es:di+0x18]
01811f  7607               jna 0x18128
018121  268B4518           mov ax,[es:di+0x18]
018125  2B460A             sub ax,[bp+0xa]
018128  48                 dec ax
018129  8946F0             mov [bp-0x10],ax
01812c  8B4608             mov ax,[bp+0x8]
01812f  8BD8               mov bx,ax
018131  B105               mov cl,0x5
018133  D3EB               shr bx,cl
018135  885EE2             mov [bp-0x1e],bl
018138  D3E3               shl bx,cl
01813a  2BC3               sub ax,bx
01813c  86E0               xchg ah,al
01813e  D1E0               shl ax,1
018140  8BD0               mov dx,ax
018142  D1E8               shr ax,1
018144  D1E8               shr ax,1
018146  03D0               add dx,ax
018148  8B460A             mov ax,[bp+0xa]
01814b  03D0               add dx,ax
01814d  8B440A             mov ax,[si+0xa]
018150  2B4406             sub ax,[si+0x6]
018153  40                 inc ax
018154  8946EE             mov [bp-0x12],ax
018157  8B5E08             mov bx,[bp+0x8]
01815a  03D8               add bx,ax
01815c  263B5D1A           cmp bx,[es:di+0x1a]
018160  760B               jna 0x1816d
018162  268B451A           mov ax,[es:di+0x1a]
018166  2B4608             sub ax,[bp+0x8]
018169  40                 inc ax
01816a  8946EE             mov [bp-0x12],ax
01816d  BB0000             mov bx,0x0
018170  268B451E           mov ax,[es:di+0x1e]
018174  8EC0               mov es,ax
018176  8BFA               mov di,dx
018178  8B4442             mov ax,[si+0x42]
01817b  8946EC             mov [bp-0x14],ax
01817e  81C68000           add si,0x80
018182  FC                 cld
018183  B00F               mov al,0xf
018185  BACE03             mov dx,0x3ce
018188  EE                 out dx,al
018189  42                 inc dx
01818a  B005               mov al,0x5
01818c  EE                 out dx,al
01818d  8A46E2             mov al,[bp-0x1e]
018190  8AE0               mov ah,al
018192  D0E0               shl al,1
018194  D0E0               shl al,1
018196  02C4               add al,ah
018198  8846E2             mov [bp-0x1e],al
01819b  B009               mov al,0x9
01819d  BACE03             mov dx,0x3ce
0181a0  EE                 out dx,al
0181a1  42                 inc dx
0181a2  8A46E2             mov al,[bp-0x1e]
0181a5  EE                 out dx,al
0181a6  B90100             mov cx,0x1
0181a9  AC                 lodsb
0181aa  8AE0               mov ah,al
0181ac  80E4C0             and ah,0xc0
0181af  80FCC0             cmp ah,0xc0
0181b2  7506               jnz 0x181ba
0181b4  8AC8               mov cl,al
0181b6  80E9C0             sub cl,0xc0
0181b9  AC                 lodsb
0181ba  3B5EF0             cmp bx,[bp-0x10]
0181bd  7703               ja 0x181c2
0181bf  268801             mov [es:bx+di],al
0181c2  43                 inc bx
0181c3  3B5EEC             cmp bx,[bp-0x14]
0181c6  752A               jnz 0x181f2
0181c8  33DB               xor bx,bx
0181ca  037EEA             add di,[bp-0x16]
0181cd  FF4EEE             dec word [bp-0x12]
0181d0  743A               jz 0x1820c
0181d2  81FF0050           cmp di,0x5000
0181d6  721A               jc 0x181f2
0181d8  50                 push ax
0181d9  53                 push bx
0181da  8A7EE2             mov bh,[bp-0x1e]
0181dd  80C705             add bh,0x5
0181e0  887EE2             mov [bp-0x1e],bh
0181e3  B009               mov al,0x9
0181e5  BACE03             mov dx,0x3ce
0181e8  EE                 out dx,al
0181e9  42                 inc dx
0181ea  8AC7               mov al,bh
0181ec  EE                 out dx,al
0181ed  5B                 pop bx
0181ee  58                 pop ax
0181ef  8B7E0A             mov di,[bp+0xa]
0181f2  E2C6               loop 0x81ba
0181f4  3B76F6             cmp si,[bp-0xa]
0181f7  7611               jna 0x1820a
0181f9  56                 push si
0181fa  9AD3009318         call 0x1893:0xd3
0181ff  8BF0               mov si,ax
018201  7307               jnc 0x1820a
018203  C746FEFDFF         mov word [bp-0x2],0xfffd
018208  EB07               jmp short 0x8211
01820a  EB9A               jmp short 0x81a6
01820c  C746FE0000         mov word [bp-0x2],0x0
018211  B009               mov al,0x9
018213  BACE03             mov dx,0x3ce
018216  EE                 out dx,al
018217  42                 inc dx
018218  B000               mov al,0x0
01821a  EE                 out dx,al
01821b  B00F               mov al,0xf
01821d  BACE03             mov dx,0x3ce
018220  EE                 out dx,al
018221  42                 inc dx
018222  B000               mov al,0x0
018224  EE                 out dx,al
018225  8B46FE             mov ax,[bp-0x2]
018228  5F                 pop di
018229  5E                 pop si
01822a  07                 pop es
01822b  1F                 pop ds
01822c  8BE5               mov sp,bp
01822e  5D                 pop bp
01822f  CA0C00             retf 0xc
018232  8B4408             mov ax,[si+0x8]
018235  2B4404             sub ax,[si+0x4]
018238  40                 inc ax
018239  8B5E0A             mov bx,[bp+0xa]
01823c  03D8               add bx,ax
01823e  263B5D18           cmp bx,[es:di+0x18]
018242  7607               jna 0x1824b
018244  268B4518           mov ax,[es:di+0x18]
018248  2B460A             sub ax,[bp+0xa]
01824b  48                 dec ax
01824c  8946F0             mov [bp-0x10],ax
01824f  268B4518           mov ax,[es:di+0x18]
018253  8946EA             mov [bp-0x16],ax
018256  8B5E08             mov bx,[bp+0x8]
018259  F7E3               mul bx
01825b  8B5E0A             mov bx,[bp+0xa]
01825e  03C3               add ax,bx
018260  83D200             adc dx,byte +0x0
018263  8856E2             mov [bp-0x1e],dl
018266  8BD0               mov dx,ax
018268  8B440A             mov ax,[si+0xa]
01826b  2B4406             sub ax,[si+0x6]
01826e  40                 inc ax
01826f  8946EE             mov [bp-0x12],ax
018272  8B5E08             mov bx,[bp+0x8]
018275  03D8               add bx,ax
018277  263B5D1A           cmp bx,[es:di+0x1a]
01827b  760B               jna 0x18288
01827d  268B451A           mov ax,[es:di+0x1a]
018281  2B4608             sub ax,[bp+0x8]
018284  40                 inc ax
018285  8946EE             mov [bp-0x12],ax
018288  268B451E           mov ax,[es:di+0x1e]
01828c  8EC0               mov es,ax
01828e  8BFA               mov di,dx
018290  50                 push ax
018291  8A46E2             mov al,[bp-0x1e]
018294  8AE0               mov ah,al
018296  D0E4               shl ah,1
018298  D0E4               shl ah,1
01829a  D0E4               shl ah,1
01829c  0AC4               or al,ah
01829e  0C40               or al,0x40
0182a0  BACD03             mov dx,0x3cd
0182a3  EE                 out dx,al
0182a4  58                 pop ax
0182a5  8B4442             mov ax,[si+0x42]
0182a8  8946EC             mov [bp-0x14],ax
0182ab  2946EA             sub [bp-0x16],ax
0182ae  33DB               xor bx,bx
0182b0  81C68000           add si,0x80
0182b4  FC                 cld
0182b5  B90100             mov cx,0x1
0182b8  AC                 lodsb
0182b9  8AE0               mov ah,al
0182bb  80E4C0             and ah,0xc0
0182be  80FCC0             cmp ah,0xc0
0182c1  7506               jnz 0x182c9
0182c3  8AC8               mov cl,al
0182c5  80E9C0             sub cl,0xc0
0182c8  AC                 lodsb
0182c9  3B5EF0             cmp bx,[bp-0x10]
0182cc  7703               ja 0x182d1
0182ce  268805             mov [es:di],al
0182d1  47                 inc di
0182d2  7518               jnz 0x182ec
0182d4  FE46E2             inc byte [bp-0x1e]
0182d7  50                 push ax
0182d8  8A46E2             mov al,[bp-0x1e]
0182db  8AE0               mov ah,al
0182dd  D0E4               shl ah,1
0182df  D0E4               shl ah,1
0182e1  D0E4               shl ah,1
0182e3  0AC4               or al,ah
0182e5  0C40               or al,0x40
0182e7  BACD03             mov dx,0x3cd
0182ea  EE                 out dx,al
0182eb  58                 pop ax
0182ec  43                 inc bx
0182ed  3B5EEC             cmp bx,[bp-0x14]
0182f0  7524               jnz 0x18316
0182f2  33DB               xor bx,bx
0182f4  037EEA             add di,[bp-0x16]
0182f7  7318               jnc 0x18311
0182f9  FE46E2             inc byte [bp-0x1e]
0182fc  50                 push ax
0182fd  8A46E2             mov al,[bp-0x1e]
018300  8AE0               mov ah,al
018302  D0E4               shl ah,1
018304  D0E4               shl ah,1
018306  D0E4               shl ah,1
018308  0AC4               or al,ah
01830a  0C40               or al,0x40
01830c  BACD03             mov dx,0x3cd
01830f  EE                 out dx,al
018310  58                 pop ax
018311  FF4EEE             dec word [bp-0x12]
018314  741A               jz 0x18330
018316  E2B1               loop 0x82c9
018318  3B76F6             cmp si,[bp-0xa]
01831b  7611               jna 0x1832e
01831d  56                 push si
01831e  9AD3009318         call 0x1893:0xd3
018323  8BF0               mov si,ax
018325  7307               jnc 0x1832e
018327  C746FEFDFF         mov word [bp-0x2],0xfffd
01832c  EB1B               jmp short 0x8349
01832e  EB85               jmp short 0x82b5
018330  50                 push ax
018331  B000               mov al,0x0
018333  8AE0               mov ah,al
018335  D0E4               shl ah,1
018337  D0E4               shl ah,1
018339  D0E4               shl ah,1
01833b  0AC4               or al,ah
01833d  0C40               or al,0x40
01833f  BACD03             mov dx,0x3cd
018342  EE                 out dx,al
018343  58                 pop ax
018344  C746FE0000         mov word [bp-0x2],0x0
018349  8B46FE             mov ax,[bp-0x2]
01834c  5F                 pop di
01834d  5E                 pop si
01834e  07                 pop es
01834f  1F                 pop ds
018350  8BE5               mov sp,bp
018352  5D                 pop bp
018353  CA0C00             retf 0xc
018356  268B4518           mov ax,[es:di+0x18]
01835a  8946EA             mov [bp-0x16],ax
01835d  8B4408             mov ax,[si+0x8]
018360  2B4404             sub ax,[si+0x4]
018363  40                 inc ax
018364  8B5E0A             mov bx,[bp+0xa]
018367  03D8               add bx,ax
018369  263B5D18           cmp bx,[es:di+0x18]
01836d  7607               jna 0x18376
01836f  268B4518           mov ax,[es:di+0x18]
018373  2B460A             sub ax,[bp+0xa]
018376  48                 dec ax
018377  8946F0             mov [bp-0x10],ax
01837a  268B4518           mov ax,[es:di+0x18]
01837e  8946EA             mov [bp-0x16],ax
018381  8B5E08             mov bx,[bp+0x8]
018384  F7E3               mul bx
018386  8B5E0A             mov bx,[bp+0xa]
018389  03C3               add ax,bx
01838b  83D200             adc dx,byte +0x0
01838e  8856E2             mov [bp-0x1e],dl
018391  8BD0               mov dx,ax
018393  8B440A             mov ax,[si+0xa]
018396  2B4406             sub ax,[si+0x6]
018399  40                 inc ax
01839a  8946EE             mov [bp-0x12],ax
01839d  8B5E08             mov bx,[bp+0x8]
0183a0  03D8               add bx,ax
0183a2  263B5D1A           cmp bx,[es:di+0x1a]
0183a6  760B               jna 0x183b3
0183a8  268B451A           mov ax,[es:di+0x1a]
0183ac  2B4608             sub ax,[bp+0x8]
0183af  40                 inc ax
0183b0  8946EE             mov [bp-0x12],ax
0183b3  268B451E           mov ax,[es:di+0x1e]
0183b7  8EC0               mov es,ax
0183b9  8BFA               mov di,dx
0183bb  B006               mov al,0x6
0183bd  BAC403             mov dx,0x3c4
0183c0  EE                 out dx,al
0183c1  42                 inc dx
0183c2  B0EA               mov al,0xea
0183c4  EE                 out dx,al
0183c5  50                 push ax
0183c6  53                 push bx
0183c7  8A7EE2             mov bh,[bp-0x1e]
0183ca  8ADF               mov bl,bh
0183cc  80E301             and bl,0x1
0183cf  B0F9               mov al,0xf9
0183d1  BAC403             mov dx,0x3c4
0183d4  EE                 out dx,al
0183d5  42                 inc dx
0183d6  8AC3               mov al,bl
0183d8  EE                 out dx,al
0183d9  8ADF               mov bl,bh
0183db  80E302             and bl,0x2
0183de  D0E3               shl bl,1
0183e0  D0E3               shl bl,1
0183e2  D0E3               shl bl,1
0183e4  D0E3               shl bl,1
0183e6  BACC03             mov dx,0x3cc
0183e9  EC                 in al,dx
0183ea  24DF               and al,0xdf
0183ec  0AD8               or bl,al
0183ee  8AC3               mov al,bl
0183f0  BAC203             mov dx,0x3c2
0183f3  EE                 out dx,al
0183f4  B0F6               mov al,0xf6
0183f6  BAC403             mov dx,0x3c4
0183f9  EE                 out dx,al
0183fa  42                 inc dx
0183fb  EC                 in al,dx
0183fc  8ADF               mov bl,bh
0183fe  D0EB               shr bl,1
018400  D0EB               shr bl,1
018402  80C307             add bl,0x7
018405  F6D3               not bl
018407  80E305             and bl,0x5
01840a  24F0               and al,0xf0
01840c  0AC3               or al,bl
01840e  EE                 out dx,al
01840f  5B                 pop bx
018410  58                 pop ax
018411  8B4442             mov ax,[si+0x42]
018414  8946EC             mov [bp-0x14],ax
018417  2946EA             sub [bp-0x16],ax
01841a  33DB               xor bx,bx
01841c  81C68000           add si,0x80
018420  FC                 cld
018421  B90100             mov cx,0x1
018424  AC                 lodsb
018425  8AE0               mov ah,al
018427  80E4C0             and ah,0xc0
01842a  80FCC0             cmp ah,0xc0
01842d  7506               jnz 0x18435
01842f  8AC8               mov cl,al
018431  80E9C0             sub cl,0xc0
018434  AC                 lodsb
018435  3B5EF0             cmp bx,[bp-0x10]
018438  7703               ja 0x1843d
01843a  268805             mov [es:di],al
01843d  47                 inc di
01843e  754F               jnz 0x1848f
018440  FE46E2             inc byte [bp-0x1e]
018443  50                 push ax
018444  53                 push bx
018445  8A7EE2             mov bh,[bp-0x1e]
018448  8ADF               mov bl,bh
01844a  80E301             and bl,0x1
01844d  B0F9               mov al,0xf9
01844f  BAC403             mov dx,0x3c4
018452  EE                 out dx,al
018453  42                 inc dx
018454  8AC3               mov al,bl
018456  EE                 out dx,al
018457  8ADF               mov bl,bh
018459  80E302             and bl,0x2
01845c  D0E3               shl bl,1
01845e  D0E3               shl bl,1
018460  D0E3               shl bl,1
018462  D0E3               shl bl,1
018464  BACC03             mov dx,0x3cc
018467  EC                 in al,dx
018468  24DF               and al,0xdf
01846a  0AD8               or bl,al
01846c  8AC3               mov al,bl
01846e  BAC203             mov dx,0x3c2
018471  EE                 out dx,al
018472  B0F6               mov al,0xf6
018474  BAC403             mov dx,0x3c4
018477  EE                 out dx,al
018478  42                 inc dx
018479  EC                 in al,dx
01847a  8ADF               mov bl,bh
01847c  D0EB               shr bl,1
01847e  D0EB               shr bl,1
018480  80C307             add bl,0x7
018483  F6D3               not bl
018485  80E305             and bl,0x5
018488  24F0               and al,0xf0
01848a  0AC3               or al,bl
01848c  EE                 out dx,al
01848d  5B                 pop bx
01848e  58                 pop ax
01848f  43                 inc bx
018490  3B5EEC             cmp bx,[bp-0x14]
018493  755B               jnz 0x184f0
018495  33DB               xor bx,bx
018497  037EEA             add di,[bp-0x16]
01849a  734F               jnc 0x184eb
01849c  FE46E2             inc byte [bp-0x1e]
01849f  50                 push ax
0184a0  53                 push bx
0184a1  8A7EE2             mov bh,[bp-0x1e]
0184a4  8ADF               mov bl,bh
0184a6  80E301             and bl,0x1
0184a9  B0F9               mov al,0xf9
0184ab  BAC403             mov dx,0x3c4
0184ae  EE                 out dx,al
0184af  42                 inc dx
0184b0  8AC3               mov al,bl
0184b2  EE                 out dx,al
0184b3  8ADF               mov bl,bh
0184b5  80E302             and bl,0x2
0184b8  D0E3               shl bl,1
0184ba  D0E3               shl bl,1
0184bc  D0E3               shl bl,1
0184be  D0E3               shl bl,1
0184c0  BACC03             mov dx,0x3cc
0184c3  EC                 in al,dx
0184c4  24DF               and al,0xdf
0184c6  0AD8               or bl,al
0184c8  8AC3               mov al,bl
0184ca  BAC203             mov dx,0x3c2
0184cd  EE                 out dx,al
0184ce  B0F6               mov al,0xf6
0184d0  BAC403             mov dx,0x3c4
0184d3  EE                 out dx,al
0184d4  42                 inc dx
0184d5  EC                 in al,dx
0184d6  8ADF               mov bl,bh
0184d8  D0EB               shr bl,1
0184da  D0EB               shr bl,1
0184dc  80C307             add bl,0x7
0184df  F6D3               not bl
0184e1  80E305             and bl,0x5
0184e4  24F0               and al,0xf0
0184e6  0AC3               or al,bl
0184e8  EE                 out dx,al
0184e9  5B                 pop bx
0184ea  58                 pop ax
0184eb  FF4EEE             dec word [bp-0x12]
0184ee  741F               jz 0x1850f
0184f0  49                 dec cx
0184f1  7403               jz 0x184f6
0184f3  E93FFF             jmp 0x18435
0184f6  3B76F6             cmp si,[bp-0xa]
0184f9  7611               jna 0x1850c
0184fb  56                 push si
0184fc  9AD3009318         call 0x1893:0xd3
018501  8BF0               mov si,ax
018503  7307               jnc 0x1850c
018505  C746FEFDFF         mov word [bp-0x2],0xfffd
01850a  EB5D               jmp short 0x8569
01850c  E912FF             jmp 0x18421
01850f  50                 push ax
018510  53                 push bx
018511  B700               mov bh,0x0
018513  8ADF               mov bl,bh
018515  80E301             and bl,0x1
018518  B0F9               mov al,0xf9
01851a  BAC403             mov dx,0x3c4
01851d  EE                 out dx,al
01851e  42                 inc dx
01851f  8AC3               mov al,bl
018521  EE                 out dx,al
018522  8ADF               mov bl,bh
018524  80E302             and bl,0x2
018527  D0E3               shl bl,1
018529  D0E3               shl bl,1
01852b  D0E3               shl bl,1
01852d  D0E3               shl bl,1
01852f  BACC03             mov dx,0x3cc
018532  EC                 in al,dx
018533  24DF               and al,0xdf
018535  0AD8               or bl,al
018537  8AC3               mov al,bl
018539  BAC203             mov dx,0x3c2
01853c  EE                 out dx,al
01853d  B0F6               mov al,0xf6
01853f  BAC403             mov dx,0x3c4
018542  EE                 out dx,al
018543  42                 inc dx
018544  EC                 in al,dx
018545  8ADF               mov bl,bh
018547  D0EB               shr bl,1
018549  D0EB               shr bl,1
01854b  80C307             add bl,0x7
01854e  F6D3               not bl
018550  80E305             and bl,0x5
018553  24F0               and al,0xf0
018555  0AC3               or al,bl
018557  EE                 out dx,al
018558  5B                 pop bx
018559  58                 pop ax
01855a  B006               mov al,0x6
01855c  BAC403             mov dx,0x3c4
01855f  EE                 out dx,al
018560  42                 inc dx
018561  B0AE               mov al,0xae
018563  EE                 out dx,al
018564  C746FE0000         mov word [bp-0x2],0x0
018569  8B46FE             mov ax,[bp-0x2]
01856c  5F                 pop di
01856d  5E                 pop si
01856e  07                 pop es
01856f  1F                 pop ds
