024b50  50                 push ax
024b51  9A04003B24         call 0x243b:0x4
024b56  EB00               jmp short 0x4b58
024b58  5E                 pop si
024b59  5D                 pop bp
024b5a  CB                 retf
024b5b  55                 push bp
024b5c  8BEC               mov bp,sp
024b5e  83EC04             sub sp,byte +0x4
024b61  56                 push si
024b62  57                 push di
024b63  8B460C             mov ax,[bp+0xc]
024b66  40                 inc ax
024b67  3D0200             cmp ax,0x2
024b6a  720D               jc 0x24b79
024b6c  8B5E06             mov bx,[bp+0x6]
024b6f  D1E3               shl bx,1
024b71  F787844F0002       test word [bx+0x4f84],0x200
024b77  7405               jz 0x24b7e
024b79  33C0               xor ax,ax
024b7b  E99C00             jmp 0x24c1a
024b7e  FF760C             push word [bp+0xc]
024b81  FF760A             push word [bp+0xa]
024b84  FF7608             push word [bp+0x8]
024b87  FF7606             push word [bp+0x6]
024b8a  9A0000C224         call 0x24c2:0x0
024b8f  83C408             add sp,byte +0x8
024b92  8946FC             mov [bp-0x4],ax
024b95  8B46FC             mov ax,[bp-0x4]
024b98  40                 inc ax
024b99  3D0200             cmp ax,0x2
024b9c  720D               jc 0x24bab
024b9e  8B5E06             mov bx,[bp+0x6]
024ba1  D1E3               shl bx,1
024ba3  F787844F0080       test word [bx+0x4f84],0x8000
024ba9  7406               jz 0x24bb1
024bab  8B46FC             mov ax,[bp-0x4]
024bae  EB6A               jmp short 0x4c1a
024bb0  90                 nop
024bb1  8B4EFC             mov cx,[bp-0x4]
024bb4  C47608             les si,[bp+0x8]
024bb7  8BFE               mov di,si
024bb9  8BDE               mov bx,si
024bbb  FC                 cld
024bbc  26AC               es lodsb
024bbe  3C1A               cmp al,0x1a
024bc0  7430               jz 0x24bf2
024bc2  3C0D               cmp al,0xd
024bc4  7405               jz 0x24bcb
024bc6  AA                 stosb
024bc7  E2F3               loop 0x4bbc
024bc9  EB1F               jmp short 0x4bea
024bcb  E2EF               loop 0x4bbc
024bcd  06                 push es
024bce  53                 push bx
024bcf  B80100             mov ax,0x1
024bd2  50                 push ax
024bd3  8D46FF             lea ax,[bp-0x1]
024bd6  16                 push ss
024bd7  50                 push ax
024bd8  FF7606             push word [bp+0x6]
024bdb  9A0000C224         call 0x24c2:0x0
024be0  83C408             add sp,byte +0x8
024be3  5B                 pop bx
024be4  07                 pop es
024be5  FC                 cld
024be6  8A46FF             mov al,[bp-0x1]
024be9  AA                 stosb
024bea  3BFB               cmp di,bx
024bec  7502               jnz 0x24bf0
024bee  EB8E               jmp short 0x4b7e
024bf0  EB22               jmp short 0x4c14
024bf2  53                 push bx
024bf3  B80200             mov ax,0x2
024bf6  50                 push ax
024bf7  F7D9               neg cx
024bf9  1BC0               sbb ax,ax
024bfb  50                 push ax
024bfc  51                 push cx
024bfd  FF7606             push word [bp+0x6]
024c00  9A0100E324         call 0x24e3:0x1
024c05  83C408             add sp,byte +0x8
024c08  8B5E06             mov bx,[bp+0x6]
024c0b  D1E3               shl bx,1
024c0d  818F844F0002       or word [bx+0x4f84],0x200
024c13  5B                 pop bx
024c14  8BC7               mov ax,di
024c16  2BC3               sub ax,bx
024c18  EB00               jmp short 0x4c1a
024c1a  5F                 pop di
024c1b  5E                 pop si
024c1c  8BE5               mov sp,bp
024c1e  5D                 pop bp
024c1f  CB                 retf
