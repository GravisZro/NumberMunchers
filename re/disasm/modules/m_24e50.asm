024e50  02EB               add ch,bl
024e52  09509A             or [bx+si-0x66],dx
024e55  0400               add al,0x0
024e57  3B24               cmp sp,[si]
024e59  99                 cwd
024e5a  EB00               jmp short 0x4e5c
024e5c  5D                 pop bp
024e5d  CB                 retf
024e5e  55                 push bp
024e5f  8BEC               mov bp,sp
024e61  83EC22             sub sp,byte +0x22
024e64  56                 push si
024e65  57                 push di
024e66  06                 push es
024e67  C47E0C             les di,[bp+0xc]
024e6a  8B5E0A             mov bx,[bp+0xa]
024e6d  83FB24             cmp bx,byte +0x24
024e70  775C               ja 0x24ece
024e72  80FB02             cmp bl,0x2
024e75  7257               jc 0x24ece
024e77  8B4610             mov ax,[bp+0x10]
024e7a  8B4E12             mov cx,[bp+0x12]
024e7d  0BC9               or cx,cx
024e7f  7D12               jnl 0x24e93
024e81  807E0800           cmp byte [bp+0x8],0x0
024e85  740C               jz 0x24e93
024e87  26C6052D           mov byte [es:di],0x2d
024e8b  47                 inc di
024e8c  F7D9               neg cx
024e8e  F7D8               neg ax
024e90  83D900             sbb cx,byte +0x0
024e93  8D76DE             lea si,[bp-0x22]
024e96  E310               jcxz 0x24ea8
024e98  91                 xchg ax,cx
024e99  2BD2               sub dx,dx
024e9b  F7F3               div bx
024e9d  91                 xchg ax,cx
024e9e  F7F3               div bx
024ea0  368814             mov [ss:si],dl
024ea3  46                 inc si
024ea4  E30A               jcxz 0x24eb0
024ea6  EBF0               jmp short 0x4e98
024ea8  2BD2               sub dx,dx
024eaa  F7F3               div bx
024eac  368814             mov [ss:si],dl
024eaf  46                 inc si
024eb0  0BC0               or ax,ax
024eb2  75F4               jnz 0x24ea8
024eb4  8D4EDE             lea cx,[bp-0x22]
024eb7  F7D9               neg cx
024eb9  03CE               add cx,si
024ebb  FC                 cld
024ebc  4E                 dec si
024ebd  368A04             mov al,[ss:si]
024ec0  2C0A               sub al,0xa
024ec2  7304               jnc 0x24ec8
024ec4  043A               add al,0x3a
024ec6  EB03               jmp short 0x4ecb
024ec8  024606             add al,[bp+0x6]
024ecb  AA                 stosb
024ecc  E2EE               loop 0x4ebc
024ece  B000               mov al,0x0
024ed0  AA                 stosb
024ed1  07                 pop es
024ed2  8B560E             mov dx,[bp+0xe]
024ed5  8B460C             mov ax,[bp+0xc]
024ed8  EB00               jmp short 0x4eda
024eda  5F                 pop di
024edb  5E                 pop si
024edc  8BE5               mov sp,bp
024ede  5D                 pop bp
024edf  CA0E00             retf 0xe
024ee2  55                 push bp
024ee3  8BEC               mov bp,sp
024ee5  837E0C0A           cmp word [bp+0xc],byte +0xa
024ee9  7506               jnz 0x24ef1
024eeb  8B4606             mov ax,[bp+0x6]
024eee  99                 cwd
024eef  EB05               jmp short 0x4ef6
024ef1  8B4606             mov ax,[bp+0x6]
024ef4  33D2               xor dx,dx
024ef6  52                 push dx
024ef7  50                 push ax
024ef8  FF760A             push word [bp+0xa]
024efb  FF7608             push word [bp+0x8]
024efe  FF760C             push word [bp+0xc]
024f01  B001               mov al,0x1
024f03  50                 push ax
024f04  B061               mov al,0x61
024f06  50                 push ax
024f07  0E                 push cs
024f08  E853FF             call 0x24e5e
024f0b  EB00               jmp short 0x4f0d
024f0d  5D                 pop bp
024f0e  CB                 retf
024f0f  55                 push bp
024f10  8BEC               mov bp,sp
024f12  FF7608             push word [bp+0x8]
024f15  FF7606             push word [bp+0x6]
024f18  FF760C             push word [bp+0xc]
024f1b  FF760A             push word [bp+0xa]
024f1e  FF760E             push word [bp+0xe]
024f21  B000               mov al,0x0
024f23  50                 push ax
024f24  B061               mov al,0x61
024f26  50                 push ax
024f27  0E                 push cs
024f28  E833FF             call 0x24e5e
024f2b  EB00               jmp short 0x4f2d
024f2d  5D                 pop bp
024f2e  CB                 retf
024f2f  55                 push bp
024f30  8BEC               mov bp,sp
024f32  FF7608             push word [bp+0x8]
024f35  FF7606             push word [bp+0x6]
024f38  FF760C             push word [bp+0xc]
024f3b  FF760A             push word [bp+0xa]
024f3e  FF760E             push word [bp+0xe]
024f41  837E0E0A           cmp word [bp+0xe],byte +0xa
024f45  7505               jnz 0x24f4c
024f47  B80100             mov ax,0x1
024f4a  EB02               jmp short 0x4f4e
024f4c  33C0               xor ax,ax
024f4e  50                 push ax
024f4f  B0                 db 0xb0
