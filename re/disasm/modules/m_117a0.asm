0117a0  14FE               adc al,0xfe
0117a2  CB                 retf
0117a3  55                 push bp
0117a4  8BEC               mov bp,sp
0117a6  83EC02             sub sp,byte +0x2
0117a9  9A06035F0B         call 0xb5f:0x306
0117ae  8846FF             mov [bp-0x1],al
0117b1  8B4606             mov ax,[bp+0x6]
0117b4  3D0300             cmp ax,0x3
0117b7  7603               jna 0x117bc
0117b9  E99100             jmp 0x1184d
0117bc  8BD8               mov bx,ax
0117be  D1E3               shl bx,1
0117c0  2EFFA72500         jmp [cs:bx+0x25]
0117c5  2D0053             sub ax,0x5300
0117c8  006D00             add [di+0x0],ch
0117cb  93                 xchg ax,bx
0117cc  00803EBE           add [bx+si-0x41c2],al
0117d0  61                 popa
0117d1  007403             add [si+0x3],dh
0117d4  FF4E0A             dec word [bp+0xa]
0117d7  B80600             mov ax,0x6
0117da  50                 push ax
0117db  B83B01             mov ax,0x13b
0117de  50                 push ax
0117df  B8E100             mov ax,0xe1
0117e2  50                 push ax
0117e3  FF760A             push word [bp+0xa]
0117e6  FF7608             push word [bp+0x8]
0117e9  9A3C390000         call 0x0:0x393c
0117ee  83C40A             add sp,byte +0xa
0117f1  EB67               jmp short 0x185a
0117f3  FF760A             push word [bp+0xa]
0117f6  8B4608             mov ax,[bp+0x8]
0117f9  050600             add ax,0x6
0117fc  50                 push ax
0117fd  FF760A             push word [bp+0xa]
011800  FF7608             push word [bp+0x8]
011803  9A34420000         call 0x0:0x4234
011808  83C408             add sp,byte +0x8
01180b  EB4D               jmp short 0x185a
01180d  803EBE6100         cmp byte [0x61be],0x0
011812  7403               jz 0x11817
011814  FF4E0A             dec word [bp+0xa]
011817  B80C00             mov ax,0xc
01181a  50                 push ax
01181b  B83B01             mov ax,0x13b
01181e  50                 push ax
01181f  B8E600             mov ax,0xe6
011822  50                 push ax
011823  FF760A             push word [bp+0xa]
011826  FF7608             push word [bp+0x8]
011829  9A3C390000         call 0x0:0x393c
01182e  83C40A             add sp,byte +0xa
011831  EB27               jmp short 0x185a
011833  FF760A             push word [bp+0xa]
011836  8B4608             mov ax,[bp+0x8]
011839  050E00             add ax,0xe
01183c  50                 push ax
01183d  FF760A             push word [bp+0xa]
011840  FF7608             push word [bp+0x8]
011843  9A34420000         call 0x0:0x4234
011848  83C408             add sp,byte +0x8
01184b  EB0D               jmp short 0x185a
01184d  1E                 push ds
01184e  B82014             mov ax,0x1420
011851  50                 push ax
011852  9A06001825         call 0x2518:0x6
011857  83C404             add sp,byte +0x4
01185a  807EFF00           cmp byte [bp-0x1],0x0
01185e  7405               jz 0x11865
011860  9A85065F0B         call 0xb5f:0x685
011865  8BE5               mov sp,bp
011867  5D                 pop bp
011868  CB                 retf
011869  A0BE61             mov al,[0x61be]
01186c  B400               mov ah,0x0
01186e  8BD8               mov bx,ax
011870  8A878204           mov al,[bx+0x482]
011874  98                 cbw
011875  50                 push ax
011876  9AC1430000         call 0x0:0x43c1
01187b  44                 inc sp
01187c  44                 inc sp
01187d  B80800             mov ax,0x8
011880  50                 push ax
011881  9AA000791D         call 0x1d79:0xa0
011886  B84300             mov ax,0x43
011889  50                 push ax
01188a  B80500             mov ax,0x5
01188d  50                 push ax
01188e  9A85360000         call 0x0:0x3685
011893  83C404             add sp,byte +0x4
011896  1E                 push ds
011897  B83C14             mov ax,0x143c
01189a  50                 push ax
01189b  9ADF008B13         call 0x138b:0xdf
0118a0  83C404             add sp,byte +0x4
0118a3  B86C00             mov ax,0x6c
0118a6  50                 push ax
0118a7  B80500             mov ax,0x5
0118aa  50                 push ax
0118ab  9A85360000         call 0x0:0x3685
0118b0  83C404             add sp,byte +0x4
0118b3  1E                 push ds
0118b4  B84214             mov ax,0x1442
0118b7  50                 push ax
0118b8  9ADF008B13         call 0x138b:0xdf
0118bd  83C404             add sp,byte +0x4
0118c0  B80400             mov ax,0x4
0118c3  50                 push ax
0118c4  9AA000791D         call 0x1d79:0xa0
0118c9  B88800             mov ax,0x88
0118cc  50                 push ax
0118cd  B80F00             mov ax,0xf
0118d0  50                 push ax
0118d1  B83E00             mov ax,0x3e
0118d4  50                 push ax
0118d5  33C0               xor ax,ax
0118d7  50                 push ax
0118d8  9ABE007E0A         call 0xa7e:0xbe
0118dd  83C408             add sp,byte +0x8
0118e0  CB                 retf
0118e1  FF36AC5A           push word [0x5aac]
0118e5  9A0800FF1C         call 0x1cff:0x8
0118ea  33C0               xor ax,ax
0118ec  50                 push ax
0118ed  9AE300791D         call 0x1d79:0xe3
0118f2  803EFE5900         cmp byte [0x59fe],0x0
0118f7  7406               jz 0x118ff
0118f9  0E                 push cs
0118fa  E86CFF             call 0x11869
0118fd  EB04               jmp short 0x1903
0118ff  0E                 push cs
011900  E82500             call 0x11928
011903  33C0               xor ax,ax
011905  50                 push ax
011906  B80500             mov ax,0x5
011909  50                 push ax
01190a  9A43045216         call 0x1652:0x443
01190f  83C404             add sp,byte +0x4
011912  A0BE61             mov al,[0x61be]
011915  B400               mov ah,0x0
011917  8BD8               mov bx,ax
011919  8A878204           mov al,[bx+0x482]
01191d  98                 cbw
01191e  50                 push ax
01191f  33C0               xor ax,ax
011921  50                 push ax
011922  9A0C00791D         call 0x1d79:0xc
011927  CB                 retf
011928  33C0               xor ax,ax
01192a  50                 push ax
01192b  B80100             mov ax,0x1
01192e  50                 push ax
01192f  9A70380000         call 0x0:0x3870
011934  83C404             add sp,byte +0x4
011937  B88E00             mov ax,0x8e
01193a  50                 push ax
01193b  B80F00             mov ax,0xf
01193e  50                 push ax
01193f  B83E00             mov ax,0x3e
011942  50                 push ax
011943  33C0               xor ax,ax
011945  50                 push ax
011946  9A4B007E0A         call 0xa7e:0x4b
01194b  83C408             add sp,byte +0x8
01194e  CB                 retf
01194f  55                 push bp
011950  8BEC               mov bp,sp
011952  81EC2401           sub sp,0x124
011956  16                 push ss
011957  8D86DCFE           lea ax,[bp-0x124]
01195b  50                 push ax
01195c  1E                 push ds
01195d  B80414             mov ax,0x1404
011960  50                 push ax
011961  B91C00             mov cx,0x1c
011964  9A40260000         call 0x0:0x2640
011969  833E8C6002         cmp word [0x608c],byte +0x2
01196e  7503               jnz 0x11973
011970  E90F01             jmp 0x11a82
011973  A18C60             mov ax,[0x608c]
011976  3D0400             cmp ax,0x4
011979  7743               ja 0x119be
01197b  8BD8               mov bx,ax
01197d  D1E3               shl bx,1
01197f  2EFFA7E401         jmp [cs:bx+0x1e4]
011984  EE                 out dx,al
011985  01FA               add dx,di
011987  011E0206           add [0x602],bx
01198b  0212               add dl,[bp+si]
01198d  02A19E60           add ah,[bx+di+0x609e]
011991  99                 cwd
011992  8956FE             mov [bp-0x2],dx
011995  8946FC             mov [bp-0x4],ax
011998  EB24               jmp short 0x19be
01199a  A18E60             mov ax,[0x608e]
01199d  99                 cwd
01199e  8956FE             mov [bp-0x2],dx
0119a1  8946FC             mov [bp-0x4],ax
0119a4  EB18               jmp short 0x19be
0119a6  A1CE60             mov ax,[0x60ce]
0119a9  99                 cwd
0119aa  8956FE             mov [bp-0x2],dx
0119ad  8946FC             mov [bp-0x4],ax
0119b0  EB0C               jmp short 0x19be
0119b2  A1A461             mov ax,[0x61a4]
0119b5  99                 cwd
0119b6  8956FE             mov [bp-0x2],dx
0119b9  8946FC             mov [bp-0x4],ax
0119bc  EB00               jmp short 0x19be
0119be  16                 push ss
0119bf  8D86FCFE           lea ax,[bp-0x104]
0119c3  50                 push ax
0119c4  FF76FE             push word [bp-0x2]
0119c7  FF76FC             push word [bp-0x4]
0119ca  9AA2067E0A         call 0xa7e:0x6a2
0119cf  83C408             add sp,byte +0x8
0119d2  8B1EA85A           mov bx,[0x5aa8]
0119d6  D1E3               shl bx,1
0119d8  D1E3               shl bx,1
0119da  8D86DCFE           lea ax,[bp-0x124]
0119de  03D8               add bx,ax
0119e0  36FF7702           push word [ss:bx+0x2]
0119e4  36FF37             push word [ss:bx]
0119e7  9A240C7E0A         call 0xa7e:0xc24
0119ec  83C404             add sp,byte +0x4
0119ef  50                 push ax
0119f0  1E                 push ds
0119f1  B89714             mov ax,0x1497
0119f4  50                 push ax
0119f5  9A240C7E0A         call 0xa7e:0xc24
0119fa  83C404             add sp,byte +0x4
0119fd  5A                 pop dx
0119fe  03D0               add dx,ax
011a00  52                 push dx
011a01  16                 push ss
011a02  8D86FCFE           lea ax,[bp-0x104]
011a06  50                 push ax
011a07  9A240C7E0A         call 0xa7e:0xc24
011a0c  83C404             add sp,byte +0x4
011a0f  5A                 pop dx
011a10  03D0               add dx,ax
011a12  52                 push dx
011a13  9A0C005610         call 0x1056:0xc
011a18  44                 inc sp
011a19  44                 inc sp
011a1a  8986F8FE           mov [bp-0x108],ax
011a1e  C786FAFE0600       mov word [bp-0x106],0x6
011a24  A0BE61             mov al,[0x61be]
011a27  B400               mov ah,0x0
011a29  8BD8               mov bx,ax
011a2b  8A878204           mov al,[bx+0x482]
011a2f  98                 cbw
011a30  50                 push ax
011a31  9AC1430000         call 0x0:0x43c1
011a36  44                 inc sp
011a37  44                 inc sp
011a38  FFB6FAFE           push word [bp-0x106]
011a3c  FFB6F8FE           push word [bp-0x108]
011a40  9A85360000         call 0x0:0x3685
011a45  83C404             add sp,byte +0x4
011a48  8B1EA85A           mov bx,[0x5aa8]
011a4c  D1E3               shl bx,1
011a4e  D1E3               shl bx,1
011a50  8D86DCFE           lea ax,[bp-0x124]
011a54  03D8               add bx,ax
011a56  36FF7702           push word [ss:bx+0x2]
011a5a  36FF37             push word [ss:bx]
011a5d  9ADF008B13         call 0x138b:0xdf
011a62  83C404             add sp,byte +0x4
011a65  1E                 push ds
011a66  B89914             mov ax,0x1499
011a69  50                 push ax
011a6a  9ADF008B13         call 0x138b:0xdf
011a6f  83C404             add sp,byte +0x4
011a72  16                 push ss
011a73  8D86FCFE           lea ax,[bp-0x104]
011a77  50                 push ax
011a78  9ADF008B13         call 0x138b:0xdf
011a7d  83C404             add sp,byte +0x4
011a80  EB70               jmp short 0x1af2
011a82  8B1EA85A           mov bx,[0x5aa8]
011a86  D1E3               shl bx,1
011a88  D1E3               shl bx,1
011a8a  8D86DCFE           lea ax,[bp-0x124]
011a8e  03D8               add bx,ax
011a90  36FF7702           push word [ss:bx+0x2]
011a94  36FF37             push word [ss:bx]
011a97  9A240C7E0A         call 0xa7e:0xc24
011a9c  83C404             add sp,byte +0x4
011a9f  50                 push ax
011aa0  9A0C005610         call 0x1056:0xc
011aa5  44                 inc sp
011aa6  44                 inc sp
011aa7  8986F8FE           mov [bp-0x108],ax
011aab  C786FAFE0600       mov word [bp-0x106],0x6
011ab1  A0BE61             mov al,[0x61be]
011ab4  B400               mov ah,0x0
011ab6  8BD8               mov bx,ax
011ab8  8A878204           mov al,[bx+0x482]
011abc  98                 cbw
011abd  50                 push ax
011abe  9AC1430000         call 0x0:0x43c1
011ac3  44                 inc sp
011ac4  44                 inc sp
011ac5  FFB6FAFE           push word [bp-0x106]
011ac9  FFB6F8FE           push word [bp-0x108]
011acd  9A85360000         call 0x0:0x3685
011ad2  83C404             add sp,byte +0x4
011ad5  8B1EA85A           mov bx,[0x5aa8]
011ad9  D1E3               shl bx,1
011adb  D1E3               shl bx,1
011add  8D86DCFE           lea ax,[bp-0x124]
011ae1  03D8               add bx,ax
011ae3  36FF7702           push word [ss:bx+0x2]
011ae7  36FF37             push word [ss:bx]
011aea  9ADF008B13         call 0x138b:0xdf
011aef  83C404             add sp,byte +0x4
011af2  8BE5               mov sp,bp
011af4  5D                 pop bp
011af5  CB                 retf
011af6  55                 push bp
011af7  8BEC               mov bp,sp
011af9  83EC0C             sub sp,byte +0xc
011afc  16                 push ss
011afd  8D46F4             lea ax,[bp-0xc]
011b00  50                 push ax
011b01  FF366658           push word [0x5866]
011b05  FF366458           push word [0x5864]
011b09  9AA2067E0A         call 0xa7e:0x6a2
011b0e  83C408             add sp,byte +0x8
011b11  16                 push ss
011b12  8D46F4             lea ax,[bp-0xc]
011b15  50                 push ax
011b16  9ADF008B13         call 0x138b:0xdf
011b1b  83C404             add sp,byte +0x4
011b1e  33C0               xor ax,ax
011b20  50                 push ax
011b21  B80400             mov ax,0x4
011b24  50                 push ax
011b25  9A43045216         call 0x1652:0x443
011b2a  83C404             add sp,byte +0x4
011b2d  8BE5               mov sp,bp
011b2f  5D                 pop bp
011b30  CB                 retf
011b31  55                 push bp
011b32  8BEC               mov bp,sp
011b34  83EC02             sub sp,byte +0x2
011b37  803E6C5900         cmp byte [0x596c],0x0
011b3c  7403               jz 0x11b41
011b3e  E97F00             jmp 0x11bc0
011b41  FF36AC5A           push word [0x5aac]
011b45  9A0800FF1C         call 0x1cff:0x8
011b4a  33C0               xor ax,ax
011b4c  50                 push ax
011b4d  9AE300791D         call 0x1d79:0xe3
011b52  B8BB00             mov ax,0xbb
011b55  50                 push ax
011b56  33C0               xor ax,ax
011b58  50                 push ax
011b59  9A85360000         call 0x0:0x3685
011b5e  83C404             add sp,byte +0x4
011b61  1E                 push ds
011b62  B89B14             mov ax,0x149b
011b65  50                 push ax
011b66  9ADF008B13         call 0x138b:0xdf
011b6b  83C404             add sp,byte +0x4
011b6e  B8BB00             mov ax,0xbb
011b71  50                 push ax
011b72  1E                 push ds
011b73  B8A314             mov ax,0x14a3
011b76  50                 push ax
011b77  9A240C7E0A         call 0xa7e:0xc24
011b7c  83C404             add sp,byte +0x4
011b7f  50                 push ax
011b80  9A85360000         call 0x0:0x3685
011b85  83C404             add sp,byte +0x4
011b88  B8C400             mov ax,0xc4
011b8b  50                 push ax
011b8c  B87200             mov ax,0x72
011b8f  50                 push ax
011b90  B8B800             mov ax,0xb8
011b93  50                 push ax
011b94  B83200             mov ax,0x32
011b97  50                 push ax
011b98  9ABE007E0A         call 0xa7e:0xbe
011b9d  83C408             add sp,byte +0x8
011ba0  B8BB00             mov ax,0xbb
011ba3  50                 push ax
011ba4  1E                 push ds
011ba5  B8AB14             mov ax,0x14ab
011ba8  50                 push ax
011ba9  9A240C7E0A         call 0xa7e:0xc24
011bae  83C404             add sp,byte +0x4
011bb1  50                 push ax
011bb2  9A85360000         call 0x0:0x3685
011bb7  83C404             add sp,byte +0x4
011bba  0E                 push cs
011bbb  E838FF             call 0x11af6
011bbe  EB4A               jmp short 0x1c0a
011bc0  FF36AC5A           push word [0x5aac]
011bc4  9A0800FF1C         call 0x1cff:0x8
011bc9  33C0               xor ax,ax
011bcb  50                 push ax
011bcc  9AE300791D         call 0x1d79:0xe3
011bd1  1E                 push ds
011bd2  B8B314             mov ax,0x14b3
011bd5  50                 push ax
011bd6  9A240C7E0A         call 0xa7e:0xc24
011bdb  83C404             add sp,byte +0x4
011bde  50                 push ax
011bdf  B84001             mov ax,0x140
011be2  5A                 pop dx
011be3  2BC2               sub ax,dx
011be5  BB0200             mov bx,0x2
011be8  99                 cwd
011be9  F7FB               idiv bx
011beb  8946FE             mov [bp-0x2],ax
011bee  B8BB00             mov ax,0xbb
011bf1  50                 push ax
011bf2  FF76FE             push word [bp-0x2]
011bf5  9A85360000         call 0x0:0x3685
011bfa  83C404             add sp,byte +0x4
011bfd  1E                 push ds
011bfe  B8D014             mov ax,0x14d0
011c01  50                 push ax
011c02  9ADF008B13         call 0x138b:0xdf
011c07  83C404             add sp,byte +0x4
011c0a  8BE5               mov sp,bp
011c0c  5D                 pop bp
011c0d  CB                 retf
011c0e  55                 push bp
011c0f  8BEC               mov bp,sp
011c11  83EC08             sub sp,byte +0x8
011c14  803E6C5900         cmp byte [0x596c],0x0
011c19  7577               jnz 0x11c92
011c1b  FF36AC5A           push word [0x5aac]
011c1f  9A0800FF1C         call 0x1cff:0x8
011c24  33C0               xor ax,ax
011c26  50                 push ax
011c27  9AE300791D         call 0x1d79:0xe3
011c2c  1E                 push ds
011c2d  B8ED14             mov ax,0x14ed
011c30  50                 push ax
011c31  9A240C7E0A         call 0xa7e:0xc24
011c36  83C404             add sp,byte +0x4
011c39  8946FA             mov [bp-0x6],ax
011c3c  C746F8BB00         mov word [bp-0x8],0xbb
011c41  1E                 push ds
011c42  B8F514             mov ax,0x14f5
011c45  50                 push ax
011c46  9AB93E0000         call 0x0:0x3eb9
011c4b  83C404             add sp,byte +0x4
011c4e  0346F8             add ax,[bp-0x8]
011c51  8946FC             mov [bp-0x4],ax
011c54  1E                 push ds
011c55  B8FD14             mov ax,0x14fd
011c58  50                 push ax
011c59  9A240C7E0A         call 0xa7e:0xc24
011c5e  83C404             add sp,byte +0x4
011c61  0346FA             add ax,[bp-0x6]
011c64  8946FE             mov [bp-0x2],ax
011c67  16                 push ss
011c68  8D46F8             lea ax,[bp-0x8]
011c6b  50                 push ax
011c6c  9A0900CF10         call 0x10cf:0x9
011c71  83C404             add sp,byte +0x4
011c74  B8BB00             mov ax,0xbb
011c77  50                 push ax
011c78  1E                 push ds
011c79  B80515             mov ax,0x1505
011c7c  50                 push ax
011c7d  9A240C7E0A         call 0xa7e:0xc24
011c82  83C404             add sp,byte +0x4
011c85  50                 push ax
011c86  9A85360000         call 0x0:0x3685
011c8b  83C404             add sp,byte +0x4
011c8e  0E                 push cs
011c8f  E864FE             call 0x11af6
011c92  8BE5               mov sp,bp
011c94  5D                 pop bp
011c95  CB                 retf
011c96  55                 push bp
011c97  8BEC               mov bp,sp
011c99  83EC08             sub sp,byte +0x8
011c9c  803E6C5900         cmp byte [0x596c],0x0
011ca1  756F               jnz 0x11d12
011ca3  C746FA9400         mov word [bp-0x6],0x94
011ca8  C746F80000         mov word [bp-0x8],0x0
011cad  EB5A               jmp short 0x1d09
011caf  837EF803           cmp word [bp-0x8],byte +0x3
011cb3  7D51               jnl 0x11d06
011cb5  C41EC061           les bx,[0x61c0]
011cb9  8C46FE             mov [bp-0x2],es
011cbc  895EFC             mov [bp-0x4],bx
011cbf  A19C59             mov ax,[0x599c]
011cc2  050F00             add ax,0xf
011cc5  BA0C00             mov dx,0xc
011cc8  F7E2               mul dx
011cca  0146FC             add [bp-0x4],ax
011ccd  33C0               xor ax,ax
011ccf  50                 push ax
011cd0  B8C700             mov ax,0xc7
011cd3  50                 push ax
011cd4  8B46FA             mov ax,[bp-0x6]
011cd7  052000             add ax,0x20
011cda  50                 push ax
011cdb  B8B300             mov ax,0xb3
011cde  50                 push ax
011cdf  FF76FA             push word [bp-0x6]
011ce2  C45EFC             les bx,[bp-0x4]
011ce5  26FF7704           push word [es:bx+0x4]
011ce9  C45EFC             les bx,[bp-0x4]
011cec  26FF7706           push word [es:bx+0x6]
011cf0  C45EFC             les bx,[bp-0x4]
011cf3  26FF7702           push word [es:bx+0x2]
011cf7  26FF37             push word [es:bx]
011cfa  9A81038B13         call 0x138b:0x381
011cff  83C412             add sp,byte +0x12
011d02  8346FA2C           add word [bp-0x6],byte +0x2c
011d06  FF46F8             inc word [bp-0x8]
011d09  8B46F8             mov ax,[bp-0x8]
011d0c  3B069859           cmp ax,[0x5998]
011d10  7C9D               jl 0x11caf
011d12  8BE5               mov sp,bp
011d14  5D                 pop bp
011d15  CB                 retf
011d16  55                 push bp
011d17  8BEC               mov bp,sp
011d19  83EC08             sub sp,byte +0x8
011d1c  803E6C5900         cmp byte [0x596c],0x0
011d21  7534               jnz 0x11d57
011d23  33C0               xor ax,ax
011d25  50                 push ax
011d26  B80600             mov ax,0x6
011d29  50                 push ax
011d2a  9A43045216         call 0x1652:0x443
011d2f  83C404             add sp,byte +0x4
011d32  C746FA9400         mov word [bp-0x6],0x94
011d37  C746FE1801         mov word [bp-0x2],0x118
011d3c  C746F8B300         mov word [bp-0x8],0xb3
011d41  C746FCC700         mov word [bp-0x4],0xc7
011d46  16                 push ss
011d47  8D46F8             lea ax,[bp-0x8]
011d4a  50                 push ax
011d4b  9A0900CF10         call 0x10cf:0x9
011d50  83C404             add sp,byte +0x4
011d53  0E                 push cs
011d54  E83FFF             call 0x11c96
011d57  8BE5               mov sp,bp
011d59  5D                 pop bp
011d5a  CB                 retf
011d5b  55                 push bp
011d5c  8BEC               mov bp,sp
011d5e  83EC0C             sub sp,byte +0xc
011d61  A0BE61             mov al,[0x61be]
011d64  B400               mov ah,0x0
011d66  8BD8               mov bx,ax
011d68  8A878204           mov al,[bx+0x482]
011d6c  98                 cbw
011d6d  50                 push ax
011d6e  9AC1430000         call 0x0:0x43c1
011d73  44                 inc sp
011d74  44                 inc sp
011d75  FF36AC5A           push word [0x5aac]
011d79  9A0800FF1C         call 0x1cff:0x8
011d7e  803E6C5900         cmp byte [0x596c],0x0
011d83  7550               jnz 0x11dd5
011d85  B80600             mov ax,0x6
011d88  50                 push ax
011d89  33C0               xor ax,ax
011d8b  50                 push ax
011d8c  9A85360000         call 0x0:0x3685
011d91  83C404             add sp,byte +0x4
011d94  1E                 push ds
011d95  B80D15             mov ax,0x150d
011d98  50                 push ax
011d99  9ADF008B13         call 0x138b:0xdf
011d9e  83C404             add sp,byte +0x4
011da1  16                 push ss
011da2  8D46F4             lea ax,[bp-0xc]
011da5  50                 push ax
011da6  FF366858           push word [0x5868]
011daa  9A82067E0A         call 0xa7e:0x682
011daf  83C406             add sp,byte +0x6
011db2  33C0               xor ax,ax
011db4  50                 push ax
011db5  9A56400000         call 0x0:0x4056
011dba  44                 inc sp
011dbb  44                 inc sp
011dbc  16                 push ss
011dbd  8D46F4             lea ax,[bp-0xc]
011dc0  50                 push ax
011dc1  9ADF008B13         call 0x138b:0xdf
011dc6  83C404             add sp,byte +0x4
011dc9  33C0               xor ax,ax
011dcb  50                 push ax
011dcc  9A56400000         call 0x0:0x4056
011dd1  44                 inc sp
011dd2  44                 inc sp
011dd3  EB1D               jmp short 0x1df2
011dd5  B80600             mov ax,0x6
011dd8  50                 push ax
011dd9  B81E00             mov ax,0x1e
011ddc  50                 push ax
011ddd  9A85360000         call 0x0:0x3685
011de2  83C404             add sp,byte +0x4
011de5  1E                 push ds
011de6  B81515             mov ax,0x1515
011de9  50                 push ax
011dea  9ADF008B13         call 0x138b:0xdf
011def  83C404             add sp,byte +0x4
011df2  8BE5               mov sp,bp
011df4  5D                 pop bp
011df5  CB                 retf
011df6  FF36AC5A           push word [0x5aac]
011dfa  9A0800FF1C         call 0x1cff:0x8
011dff  B83E00             mov ax,0x3e
011e02  50                 push ax
011e03  33C0               xor ax,ax
011e05  50                 push ax
011e06  9A85360000         call 0x0:0x3685
011e0b  83C404             add sp,byte +0x4
011e0e  A0BE61             mov al,[0x61be]
011e11  B400               mov ah,0x0
011e13  8BD8               mov bx,ax
011e15  8A878204           mov al,[bx+0x482]
011e19  98                 cbw
011e1a  50                 push ax
011e1b  9AC1430000         call 0x0:0x43c1
011e20  44                 inc sp
011e21  44                 inc sp
011e22  B88800             mov ax,0x88
011e25  50                 push ax
011e26  B80F00             mov ax,0xf
011e29  50                 push ax
011e2a  B83E00             mov ax,0x3e
011e2d  50                 push ax
011e2e  33C0               xor ax,ax
011e30  50                 push ax
011e31  9ABE007E0A         call 0xa7e:0xbe
011e36  83C408             add sp,byte +0x8
011e39  B80800             mov ax,0x8
011e3c  50                 push ax
011e3d  9AA000791D         call 0x1d79:0xa0
011e42  B84300             mov ax,0x43
011e45  50                 push ax
011e46  B80500             mov ax,0x5
011e49  50                 push ax
011e4a  9A85360000         call 0x0:0x3685
011e4f  83C404             add sp,byte +0x4
011e52  1E                 push ds
011e53  B81A15             mov ax,0x151a
011e56  50                 push ax
011e57  9ADF008B13         call 0x138b:0xdf
011e5c  83C404             add sp,byte +0x4
011e5f  B80100             mov ax,0x1
011e62  50                 push ax
011e63  9AA000791D         call 0x1d79:0xa0
011e68  CB                 retf
011e69  33C0               xor ax,ax
011e6b  50                 push ax
011e6c  B80100             mov ax,0x1
011e6f  50                 push ax
011e70  9A70380000         call 0x0:0x3870
011e75  83C404             add sp,byte +0x4
011e78  B88E00             mov ax,0x8e
011e7b  50                 push ax
011e7c  B80F00             mov ax,0xf
011e7f  50                 push ax
011e80  B83E00             mov ax,0x3e
011e83  50                 push ax
011e84  33C0               xor ax,ax
011e86  50                 push ax
011e87  9A4B007E0A         call 0xa7e:0x4b
011e8c  83C408             add sp,byte +0x8
011e8f  CB                 retf
