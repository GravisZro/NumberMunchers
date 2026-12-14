010d20  33C0               xor ax,ax
010d22  50                 push ax
010d23  9A30090000         call 0x0:0x930
010d28  44                 inc sp
010d29  44                 inc sp
010d2a  CB                 retf
010d2b  55                 push bp
010d2c  8BEC               mov bp,sp
010d2e  817E06E803         cmp word [bp+0x6],0x3e8
010d33  740A               jz 0x10d3f
010d35  817E06E903         cmp word [bp+0x6],0x3e9
010d3a  7403               jz 0x10d3f
010d3c  EB7A               jmp short 0xdb8
010d3e  90                 nop
010d3f  817E06E803         cmp word [bp+0x6],0x3e8
010d44  752D               jnz 0x10d73
010d46  833E6A5800         cmp word [0x586a],byte +0x0
010d4b  7413               jz 0x10d60
010d4d  B80100             mov ax,0x1
010d50  50                 push ax
010d51  9A30090000         call 0x0:0x930
010d56  8BE5               mov sp,bp
010d58  C7066A580000       mov word [0x586a],0x0
010d5e  EB11               jmp short 0xd71
010d60  C7066A580100       mov word [0x586a],0x1
010d66  B80200             mov ax,0x2
010d69  50                 push ax
010d6a  9A30090000         call 0x0:0x930
010d6f  8BE5               mov sp,bp
010d71  EB43               jmp short 0xdb6
010d73  803EBA6100         cmp byte [0x61ba],0x0
010d78  743C               jz 0x10db6
010d7a  833EB86100         cmp word [0x61b8],byte +0x0
010d7f  7424               jz 0x10da5
010d81  0E                 push cs
010d82  E89BFF             call 0x10d20
010d85  8BE5               mov sp,bp
010d87  B83200             mov ax,0x32
010d8a  50                 push ax
010d8b  9A02001726         call 0x2617:0x2
010d90  8BE5               mov sp,bp
010d92  B80100             mov ax,0x1
010d95  50                 push ax
010d96  9A30090000         call 0x0:0x930
010d9b  8BE5               mov sp,bp
010d9d  C706B8610000       mov word [0x61b8],0x0
010da3  EB11               jmp short 0xdb6
010da5  C706B8610100       mov word [0x61b8],0x1
010dab  B80200             mov ax,0x2
010dae  50                 push ax
010daf  9A30090000         call 0x0:0x930
010db4  8BE5               mov sp,bp
010db6  EB4C               jmp short 0xe04
010db8  F746068000         test word [bp+0x6],0x80
010dbd  7429               jz 0x10de8
010dbf  803EBA6100         cmp byte [0x61ba],0x0
010dc4  7420               jz 0x10de6
010dc6  9A86080000         call 0x0:0x886
010dcb  8BE5               mov sp,bp
010dcd  0BC0               or ax,ax
010dcf  7415               jz 0x10de6
010dd1  833EB86100         cmp word [0x61b8],byte +0x0
010dd6  740E               jz 0x10de6
010dd8  8B4606             mov ax,[bp+0x6]
010ddb  257F00             and ax,0x7f
010dde  50                 push ax
010ddf  9A30090000         call 0x0:0x930
010de4  8BE5               mov sp,bp
010de6  EB1C               jmp short 0xe04
010de8  833E6A5800         cmp word [0x586a],byte +0x0
010ded  7415               jz 0x10e04
010def  803E8A1300         cmp byte [0x138a],0x0
010df4  7404               jz 0x10dfa
010df6  83460603           add word [bp+0x6],byte +0x3
010dfa  FF7606             push word [bp+0x6]
010dfd  9A30090000         call 0x0:0x930
010e02  8BE5               mov sp,bp
010e04  5D                 pop bp
010e05  CB                 retf
010e06  EB00               jmp short 0xe08
010e08  CB                 retf
010e09  C706B8610100       mov word [0x61b8],0x1
010e0f  9A8C080000         call 0x0:0x88c
010e14  0E                 push cs
010e15  E84800             call 0x10e60
010e18  90                 nop
010e19  A2B661             mov [0x61b6],al
010e1c  A2BA61             mov [0x61ba],al
010e1f  0AC0               or al,al
010e21  7516               jnz 0x10e39
010e23  B83200             mov ax,0x32
010e26  50                 push ax
010e27  9A02001726         call 0x2617:0x2
010e2c  44                 inc sp
010e2d  44                 inc sp
010e2e  0E                 push cs
010e2f  E82E00             call 0x10e60
010e32  90                 nop
010e33  A2B661             mov [0x61b6],al
010e36  A2BA61             mov [0x61ba],al
010e39  FF36B661           push word [0x61b6]
010e3d  9A24080000         call 0x0:0x824
010e42  44                 inc sp
010e43  44                 inc sp
010e44  B80C00             mov ax,0xc
010e47  50                 push ax
010e48  B80400             mov ax,0x4
010e4b  50                 push ax
010e4c  9AF902D215         call 0x15d2:0x2f9
010e51  83C404             add sp,byte +0x4
010e54  C606881301         mov byte [0x1388],0x1
010e59  C7066A580100       mov word [0x586a],0x1
010e5f  CB                 retf
010e60  55                 push bp
010e61  8BEC               mov bp,sp
010e63  83EC02             sub sp,byte +0x2
010e66  56                 push si
010e67  57                 push di
010e68  B86000             mov ax,0x60
010e6b  50                 push ax
010e6c  B80400             mov ax,0x4
010e6f  50                 push ax
010e70  0E                 push cs
010e71  E89400             call 0x10f08
010e74  90                 nop
010e75  83C404             add sp,byte +0x4
010e78  B88000             mov ax,0x80
010e7b  50                 push ax
010e7c  B80400             mov ax,0x4
010e7f  50                 push ax
010e80  0E                 push cs
010e81  E88400             call 0x10f08
010e84  90                 nop
010e85  83C404             add sp,byte +0x4
010e88  BA8803             mov dx,0x388
010e8b  EC                 in al,dx
010e8c  B400               mov ah,0x0
010e8e  8BF8               mov di,ax
010e90  B8FF00             mov ax,0xff
010e93  50                 push ax
010e94  B80200             mov ax,0x2
010e97  50                 push ax
010e98  0E                 push cs
010e99  E86C00             call 0x10f08
010e9c  90                 nop
010e9d  83C404             add sp,byte +0x4
010ea0  B82100             mov ax,0x21
010ea3  50                 push ax
010ea4  B80400             mov ax,0x4
010ea7  50                 push ax
010ea8  0E                 push cs
010ea9  E85C00             call 0x10f08
010eac  90                 nop
010ead  83C404             add sp,byte +0x4
010eb0  33F6               xor si,si
010eb2  EB05               jmp short 0xeb9
010eb4  BA8803             mov dx,0x388
010eb7  EC                 in al,dx
010eb8  46                 inc si
010eb9  81FEC800           cmp si,0xc8
010ebd  72F5               jc 0x10eb4
010ebf  BA8803             mov dx,0x388
010ec2  EC                 in al,dx
010ec3  B400               mov ah,0x0
010ec5  8946FE             mov [bp-0x2],ax
010ec8  B86000             mov ax,0x60
010ecb  50                 push ax
010ecc  B80400             mov ax,0x4
010ecf  50                 push ax
010ed0  0E                 push cs
010ed1  E83400             call 0x10f08
010ed4  90                 nop
010ed5  83C404             add sp,byte +0x4
010ed8  B88000             mov ax,0x80
010edb  50                 push ax
010edc  B80400             mov ax,0x4
010edf  50                 push ax
010ee0  0E                 push cs
010ee1  E82400             call 0x10f08
010ee4  90                 nop
010ee5  83C404             add sp,byte +0x4
010ee8  F7C7E000           test di,0xe0
010eec  7510               jnz 0x10efe
010eee  8B46FE             mov ax,[bp-0x2]
010ef1  25E000             and ax,0xe0
010ef4  3DC000             cmp ax,0xc0
010ef7  7505               jnz 0x10efe
010ef9  B80100             mov ax,0x1
010efc  EB02               jmp short 0xf00
010efe  33C0               xor ax,ax
010f00  EB00               jmp short 0xf02
010f02  5F                 pop di
010f03  5E                 pop si
010f04  8BE5               mov sp,bp
010f06  5D                 pop bp
010f07  CB                 retf
010f08  55                 push bp
010f09  8BEC               mov bp,sp
010f0b  BA8803             mov dx,0x388
010f0e  8B4606             mov ax,[bp+0x6]
010f11  EE                 out dx,al
010f12  EC                 in al,dx
010f13  EC                 in al,dx
010f14  EC                 in al,dx
010f15  EC                 in al,dx
010f16  EC                 in al,dx
010f17  EC                 in al,dx
010f18  42                 inc dx
010f19  8B4608             mov ax,[bp+0x8]
010f1c  EE                 out dx,al
010f1d  4A                 dec dx
010f1e  EC                 in al,dx
010f1f  EC                 in al,dx
010f20  EC                 in al,dx
010f21  EC                 in al,dx
010f22  EC                 in al,dx
010f23  EC                 in al,dx
010f24  EC                 in al,dx
010f25  EC                 in al,dx
010f26  EC                 in al,dx
010f27  EC                 in al,dx
010f28  EC                 in al,dx
010f29  EC                 in al,dx
010f2a  EC                 in al,dx
010f2b  EC                 in al,dx
010f2c  EC                 in al,dx
010f2d  EC                 in al,dx
010f2e  EC                 in al,dx
010f2f  EC                 in al,dx
010f30  EC                 in al,dx
010f31  EC                 in al,dx
010f32  EC                 in al,dx
010f33  EC                 in al,dx
010f34  EC                 in al,dx
010f35  EC                 in al,dx
010f36  EC                 in al,dx
010f37  EC                 in al,dx
010f38  EC                 in al,dx
010f39  EC                 in al,dx
010f3a  EC                 in al,dx
010f3b  EC                 in al,dx
010f3c  EC                 in al,dx
010f3d  EC                 in al,dx
010f3e  EC                 in al,dx
010f3f  EC                 in al,dx
010f40  EC                 in al,dx
010f41  5D                 pop bp
010f42  CB                 retf
010f43  55                 push bp
010f44  8BEC               mov bp,sp
010f46  83EC0A             sub sp,byte +0xa
010f49  C646FF00           mov byte [bp-0x1],0x0
010f4d  9A7C080000         call 0x0:0x87c
010f52  8956F8             mov [bp-0x8],dx
010f55  8946F6             mov [bp-0xa],ax
010f58  8B5E06             mov bx,[bp+0x6]
010f5b  33C9               xor cx,cx
010f5d  03C3               add ax,bx
010f5f  13D1               adc dx,cx
010f61  8956FC             mov [bp-0x4],dx
010f64  8946FA             mov [bp-0x6],ax
010f67  EB47               jmp short 0xfb0
010f69  8B56FC             mov dx,[bp-0x4]
010f6c  8B46FA             mov ax,[bp-0x6]
010f6f  8B5E06             mov bx,[bp+0x6]
010f72  33C9               xor cx,cx
010f74  2BC3               sub ax,bx
010f76  1BD1               sbb dx,cx
010f78  3B56F8             cmp dx,[bp-0x8]
010f7b  7218               jc 0x10f95
010f7d  7705               ja 0x10f84
010f7f  3B46F6             cmp ax,[bp-0xa]
010f82  7611               jna 0x10f95
010f84  8B4606             mov ax,[bp+0x6]
010f87  33D2               xor dx,dx
010f89  0346F6             add ax,[bp-0xa]
010f8c  1356F8             adc dx,[bp-0x8]
010f8f  8956FC             mov [bp-0x4],dx
010f92  8946FA             mov [bp-0x6],ax
010f95  9A7C080000         call 0x0:0x87c
010f9a  8956F8             mov [bp-0x8],dx
010f9d  8946F6             mov [bp-0xa],ax
010fa0  3B56FC             cmp dx,[bp-0x4]
010fa3  720B               jc 0x10fb0
010fa5  7705               ja 0x10fac
010fa7  3B46FA             cmp ax,[bp-0x6]
010faa  7604               jna 0x10fb0
010fac  C646FF01           mov byte [bp-0x1],0x1
