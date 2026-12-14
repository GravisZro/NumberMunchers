024c40  55                 push bp
024c41  8BEC               mov bp,sp
024c43  81EC8E00           sub sp,0x8e
024c47  56                 push si
024c48  57                 push di
024c49  8B460C             mov ax,[bp+0xc]
024c4c  40                 inc ax
024c4d  3D0200             cmp ax,0x2
024c50  7305               jnc 0x24c57
024c52  33C0               xor ax,ax
024c54  E94901             jmp 0x24da0
024c57  8B5E06             mov bx,[bp+0x6]
024c5a  D1E3               shl bx,1
024c5c  F787844F0080       test word [bx+0x4f84],0x8000
024c62  7417               jz 0x24c7b
024c64  FF760C             push word [bp+0xc]
024c67  FF760A             push word [bp+0xa]
024c6a  FF7608             push word [bp+0x8]
024c6d  FF7606             push word [bp+0x6]
024c70  9A0600DA24         call 0x24da:0x6
024c75  83C408             add sp,byte +0x8
024c78  E92501             jmp 0x24da0
024c7b  8B5E06             mov bx,[bp+0x6]
024c7e  D1E3               shl bx,1
024c80  81A7844FFFFD       and word [bx+0x4f84],0xfdff
024c86  C45E08             les bx,[bp+0x8]
024c89  8C867CFF           mov [bp-0x84],es
024c8d  899E7AFF           mov [bp-0x86],bx
024c91  8B460C             mov ax,[bp+0xc]
024c94  898676FF           mov [bp-0x8a],ax
024c98  8CD3               mov bx,ss
024c9a  8EC3               mov es,bx
024c9c  8D9E7EFF           lea bx,[bp-0x82]
024ca0  8C8674FF           mov [bp-0x8c],es
024ca4  899E72FF           mov [bp-0x8e],bx
024ca8  E9A100             jmp 0x24d4c
024cab  FF8E76FF           dec word [bp-0x8a]
024caf  C49E7AFF           les bx,[bp-0x86]
024cb3  FF867AFF           inc word [bp-0x86]
024cb7  268A07             mov al,[es:bx]
024cba  888679FF           mov [bp-0x87],al
024cbe  3C0A               cmp al,0xa
024cc0  750C               jnz 0x24cce
024cc2  C49E72FF           les bx,[bp-0x8e]
024cc6  26C6070D           mov byte [es:bx],0xd
024cca  FF8672FF           inc word [bp-0x8e]
024cce  8A8679FF           mov al,[bp-0x87]
024cd2  C49E72FF           les bx,[bp-0x8e]
024cd6  268807             mov [es:bx],al
024cd9  FF8672FF           inc word [bp-0x8e]
024cdd  8B8672FF           mov ax,[bp-0x8e]
024ce1  8CD1               mov cx,ss
024ce3  8D9E7EFF           lea bx,[bp-0x82]
024ce7  33D2               xor dx,dx
024ce9  2BC3               sub ax,bx
024ceb  83DA00             sbb dx,byte +0x0
024cee  0BD2               or dx,dx
024cf0  7C5A               jl 0x24d4c
024cf2  7505               jnz 0x24cf9
024cf4  3D8000             cmp ax,0x80
024cf7  7253               jc 0x24d4c
024cf9  8B8672FF           mov ax,[bp-0x8e]
024cfd  8CD1               mov cx,ss
024cff  8D9E7EFF           lea bx,[bp-0x82]
024d03  33D2               xor dx,dx
024d05  2BC3               sub ax,bx
024d07  83DA00             sbb dx,byte +0x0
024d0a  8BF0               mov si,ax
024d0c  56                 push si
024d0d  16                 push ss
024d0e  8D867EFF           lea ax,[bp-0x82]
024d12  50                 push ax
024d13  FF7606             push word [bp+0x6]
024d16  9A0600DA24         call 0x24da:0x6
024d1b  83C408             add sp,byte +0x8
024d1e  8BF8               mov di,ax
024d20  8BC7               mov ax,di
024d22  3BC6               cmp ax,si
024d24  7416               jz 0x24d3c
024d26  0BFF               or di,di
024d28  7305               jnc 0x24d2f
024d2a  B8FFFF             mov ax,0xffff
024d2d  EB0B               jmp short 0x4d3a
024d2f  8B460C             mov ax,[bp+0xc]
024d32  2B8676FF           sub ax,[bp-0x8a]
024d36  03C7               add ax,di
024d38  2BC6               sub ax,si
024d3a  EB64               jmp short 0x4da0
024d3c  8CD3               mov bx,ss
024d3e  8EC3               mov es,bx
024d40  8D9E7EFF           lea bx,[bp-0x82]
024d44  8C8674FF           mov [bp-0x8c],es
024d48  899E72FF           mov [bp-0x8e],bx
024d4c  83BE76FF00         cmp word [bp-0x8a],byte +0x0
024d51  7403               jz 0x24d56
024d53  E955FF             jmp 0x24cab
024d56  8B8672FF           mov ax,[bp-0x8e]
024d5a  8CD1               mov cx,ss
024d5c  8D9E7EFF           lea bx,[bp-0x82]
024d60  33D2               xor dx,dx
024d62  2BC3               sub ax,bx
024d64  83DA00             sbb dx,byte +0x0
024d67  8BF0               mov si,ax
024d69  8BC6               mov ax,si
024d6b  0BC0               or ax,ax
024d6d  762C               jna 0x24d9b
024d6f  56                 push si
024d70  16                 push ss
024d71  8D867EFF           lea ax,[bp-0x82]
024d75  50                 push ax
024d76  FF7606             push word [bp+0x6]
024d79  9A0600DA24         call 0x24da:0x6
024d7e  83C408             add sp,byte +0x8
024d81  8BF8               mov di,ax
024d83  8BC7               mov ax,di
024d85  3BC6               cmp ax,si
024d87  7412               jz 0x24d9b
024d89  0BFF               or di,di
024d8b  7305               jnc 0x24d92
024d8d  B8FFFF             mov ax,0xffff
024d90  EB07               jmp short 0x4d99
024d92  8B460C             mov ax,[bp+0xc]
024d95  03C7               add ax,di
024d97  2BC6               sub ax,si
024d99  EB05               jmp short 0x4da0
024d9b  8B460C             mov ax,[bp+0xc]
024d9e  EB00               jmp short 0x4da0
