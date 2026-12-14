023a00  1E                 push ds
023a01  0000               add [bx+si],al
023a03  CB                 retf
023a04  55                 push bp
023a05  8BEC               mov bp,sp
023a07  83EC04             sub sp,byte +0x4
023a0a  33C9               xor cx,cx
023a0c  B8FE43             mov ax,0x43fe
023a0f  BBCD3B             mov bx,0x3bcd
023a12  837E1800           cmp word [bp+0x18],byte +0x0
023a16  7506               jnz 0x23a1e
023a18  B87E40             mov ax,0x407e
023a1b  BB6A3F             mov bx,0x3f6a
023a1e  8B5616             mov dx,[bp+0x16]
023a21  D1E2               shl dx,1
023a23  D1D1               rcl cx,1
023a25  D1EA               shr dx,1
023a27  81FAFF7F           cmp dx,0x7fff
023a2b  7468               jz 0x23a95
023a2d  3BD0               cmp dx,ax
023a2f  7409               jz 0x23a3a
023a31  7E3C               jng 0x23a6f
023a33  CD39               int 0x39
023a35  46                 inc si
023a36  06                 push es
023a37  EB4D               jmp short 0x3a86
023a39  90                 nop
023a3a  CD35               int 0x35
023a3c  7EFC               jng 0x23a3a
023a3e  B8000C             mov ax,0xc00
023a41  CD3D               int 0x3d
023a43  0B46FC             or ax,[bp-0x4]
023a46  8946FE             mov [bp-0x2],ax
023a49  CD35               int 0x35
023a4b  6E                 outsb
023a4c  FECD               dec ch
023a4e  37                 aaa
023a4f  6E                 outsb
023a50  0E                 push cs
023a51  837E1800           cmp word [bp+0x18],byte +0x0
023a55  750A               jnz 0x23a61
023a57  CD35               int 0x35
023a59  5E                 pop si
023a5a  06                 push es
023a5b  CD35               int 0x35
023a5d  46                 inc si
023a5e  06                 push es
023a5f  EB08               jmp short 0x3a69
023a61  CD39               int 0x39
023a63  5E                 pop si
023a64  06                 push es
023a65  CD39               int 0x39
023a67  46                 inc si
023a68  06                 push es
023a69  CD35               int 0x35
023a6b  6E                 outsb
023a6c  FC                 cld
023a6d  EB2A               jmp short 0x3a99
023a6f  8BC2               mov ax,dx
023a71  0B4614             or ax,[bp+0x14]
023a74  0B4612             or ax,[bp+0x12]
023a77  0B4610             or ax,[bp+0x10]
023a7a  0B460E             or ax,[bp+0xe]
023a7d  7416               jz 0x23a95
023a7f  3BD3               cmp dx,bx
023a81  7D12               jnl 0x23a95
023a83  CD35               int 0x35
023a85  EE                 out dx,al
023a86  0BC9               or cx,cx
023a88  7403               jz 0x23a8d
023a8a  CD35               int 0x35
023a8c  E0C7               loopne 0x3a55
023a8e  06                 push es
023a8f  7F                 db 0x7f
