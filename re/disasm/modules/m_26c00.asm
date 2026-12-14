026c00  55                 push bp
026c01  8BEC               mov bp,sp
026c03  83EC06             sub sp,byte +0x6
026c06  56                 push si
026c07  57                 push di
026c08  9A0800F826         call 0x26f8:0x8
026c0d  8B16AA50           mov dx,[0x50aa]
026c11  A1A850             mov ax,[0x50a8]
026c14  0500A6             add ax,0xa600
026c17  81D2CE12           adc dx,0x12ce
026c1b  8956FC             mov [bp-0x4],dx
026c1e  8946FA             mov [bp-0x6],ax
026c21  C45E06             les bx,[bp+0x6]
026c24  268B37             mov si,[es:bx]
026c27  81C644F8           add si,0xf844
026c2b  8BC6               mov ax,si
026c2d  D1F8               sar ax,1
026c2f  D1F8               sar ax,1
026c31  99                 cwd
026c32  B98607             mov cx,0x786
026c35  BB801F             mov bx,0x1f80
026c38  9A08240000         call 0x0:0x2408
026c3d  0146FA             add [bp-0x6],ax
026c40  1156FC             adc [bp-0x4],dx
026c43  8BC6               mov ax,si
026c45  250300             and ax,0x3
026c48  99                 cwd
026c49  B9E101             mov cx,0x1e1
026c4c  BB8033             mov bx,0x3380
026c4f  9A08240000         call 0x0:0x2408
026c54  0146FA             add [bp-0x6],ax
026c57  1156FC             adc [bp-0x4],dx
026c5a  F7C60300           test si,0x3
026c5e  7409               jz 0x26c69
026c60  8146FA8051         add word [bp-0x6],0x5180
026c65  8356FC01           adc word [bp-0x4],byte +0x1
026c69  33FF               xor di,di
026c6b  C45E06             les bx,[bp+0x6]
026c6e  268A4703           mov al,[es:bx+0x3]
026c72  98                 cbw
026c73  8BF0               mov si,ax
026c75  4E                 dec si
026c76  EB08               jmp short 0x6c80
026c78  4E                 dec si
026c79  8A847A50           mov al,[si+0x507a]
026c7d  98                 cbw
026c7e  03F8               add di,ax
026c80  0BF6               or si,si
026c82  7FF4               jg 0x26c78
026c84  C45E06             les bx,[bp+0x6]
026c87  268A4702           mov al,[es:bx+0x2]
026c8b  98                 cbw
026c8c  48                 dec ax
026c8d  03F8               add di,ax
026c8f  C45E06             les bx,[bp+0x6]
026c92  26807F0302         cmp byte [es:bx+0x3],0x2
026c97  7E0B               jng 0x26ca4
026c99  C45E06             les bx,[bp+0x6]
026c9c  26F7070300         test word [es:bx],0x3
026ca1  7501               jnz 0x26ca4
026ca3  47                 inc di
026ca4  8BC7               mov ax,di
026ca6  BA1800             mov dx,0x18
026ca9  F7E2               mul dx
026cab  C45E0A             les bx,[bp+0xa]
026cae  268A5701           mov dl,[es:bx+0x1]
026cb2  B600               mov dh,0x0
026cb4  03C2               add ax,dx
026cb6  8946FE             mov [bp-0x2],ax
026cb9  833EAC5000         cmp word [0x50ac],byte +0x0
026cbe  7424               jz 0x26ce4
026cc0  C45E0A             les bx,[bp+0xa]
026cc3  268A4701           mov al,[es:bx+0x1]
026cc7  B400               mov ah,0x0
026cc9  50                 push ax
026cca  57                 push di
026ccb  33C0               xor ax,ax
026ccd  50                 push ax
026cce  C45E06             les bx,[bp+0x6]
026cd1  268B07             mov ax,[es:bx]
026cd4  054EF8             add ax,0xf84e
026cd7  50                 push ax
026cd8  9AED01F826         call 0x26f8:0x1ed
026cdd  0BC0               or ax,ax
026cdf  7403               jz 0x26ce4
026ce1  FF4EFE             dec word [bp-0x2]
026ce4  8B46FE             mov ax,[bp-0x2]
026ce7  99                 cwd
026ce8  33C9               xor cx,cx
026cea  BB100E             mov bx,0xe10
026ced  9A08240000         call 0x0:0x2408
026cf2  0146FA             add [bp-0x6],ax
026cf5  1156FC             adc [bp-0x4],dx
026cf8  C45E0A             les bx,[bp+0xa]
026cfb  268A07             mov al,[es:bx]
026cfe  B400               mov ah,0x0
026d00  99                 cwd
026d01  33C9               xor cx,cx
026d03  BB3C00             mov bx,0x3c
026d06  9A08240000         call 0x0:0x2408
026d0b  C45E0A             les bx,[bp+0xa]
026d0e  268A5F03           mov bl,[es:bx+0x3]
026d12  B700               mov bh,0x0
026d14  52                 push dx
026d15  50                 push ax
026d16  8BC3               mov ax,bx
026d18  99                 cwd
026d19  5B                 pop bx
026d1a  59                 pop cx
026d1b  03D8               add bx,ax
026d1d  13CA               adc cx,dx
026d1f  015EFA             add [bp-0x6],bx
026d22  114EFC             adc [bp-0x4],cx
026d25  8B56FC             mov dx,[bp-0x4]
026d28  8B46FA             mov ax,[bp-0x6]
026d2b  EB00               jmp short 0x6d2d
026d2d  5F                 pop di
026d2e  5E                 pop si
026d2f  8BE5               mov sp,bp
026d31  5D                 pop bp
026d32  CB                 retf
026d33  55                 push bp
026d34  8BEC               mov bp,sp
026d36  9A0800F826         call 0x26f8:0x8
026d3b  8B16AA50           mov dx,[0x50aa]
026d3f  A1A850             mov ax,[0x50a8]
026d42  0500A6             add ax,0xa600
026d45  81D2CE12           adc dx,0x12ce
026d49  294606             sub [bp+0x6],ax
026d4c  195608             sbb [bp+0x8],dx
026d4f  C45E0E             les bx,[bp+0xe]
026d52  26C6470200         mov byte [es:bx+0x2],0x0
026d57  33D2               xor dx,dx
026d59  B83C00             mov ax,0x3c
026d5c  52                 push dx
026d5d  50                 push ax
026d5e  FF7608             push word [bp+0x8]
026d61  FF7606             push word [bp+0x6]
026d64  9A81250000         call 0x0:0x2581
026d69  C45E0E             les bx,[bp+0xe]
026d6c  26884703           mov [es:bx+0x3],al
026d70  33D2               xor dx,dx
026d72  B83C00             mov ax,0x3c
026d75  52                 push dx
026d76  50                 push ax
026d77  FF7608             push word [bp+0x8]
026d7a  FF7606             push word [bp+0x6]
026d7d  9A78250000         call 0x0:0x2578
026d82  895608             mov [bp+0x8],dx
026d85  894606             mov [bp+0x6],ax
026d88  33D2               xor dx,dx
026d8a  B83C00             mov ax,0x3c
026d8d  52                 push dx
026d8e  50                 push ax
026d8f  FF7608             push word [bp+0x8]
026d92  FF7606             push word [bp+0x6]
026d95  9A81250000         call 0x0:0x2581
026d9a  C45E0E             les bx,[bp+0xe]
026d9d  268807             mov [es:bx],al
026da0  33D2               xor dx,dx
026da2  B83C00             mov ax,0x3c
026da5  52                 push dx
026da6  50                 push ax
026da7  FF7608             push word [bp+0x8]
026daa  FF7606             push word [bp+0x6]
026dad  9A78250000         call 0x0:0x2578
026db2  895608             mov [bp+0x8],dx
026db5  894606             mov [bp+0x6],ax
026db8  33D2               xor dx,dx
026dba  B8F888             mov ax,0x88f8
026dbd  52                 push dx
026dbe  50                 push ax
026dbf  FF7608             push word [bp+0x8]
026dc2  FF7606             push word [bp+0x6]
026dc5  9A78250000         call 0x0:0x2578
026dca  D1E0               shl ax,1
026dcc  D1E0               shl ax,1
026dce  05BC07             add ax,0x7bc
026dd1  C45E0A             les bx,[bp+0xa]
026dd4  268907             mov [es:bx],ax
026dd7  33D2               xor dx,dx
026dd9  B8F888             mov ax,0x88f8
026ddc  52                 push dx
026ddd  50                 push ax
026dde  FF7608             push word [bp+0x8]
026de1  FF7606             push word [bp+0x6]
026de4  9A81250000         call 0x0:0x2581
026de9  895608             mov [bp+0x8],dx
026dec  894606             mov [bp+0x6],ax
026def  837E0800           cmp word [bp+0x8],byte +0x0
026df3  7C48               jl 0x26e3d
026df5  7F07               jg 0x26dfe
026df7  817E065022         cmp word [bp+0x6],0x2250
026dfc  763F               jna 0x26e3d
026dfe  816E065022         sub word [bp+0x6],0x2250
026e03  835E0800           sbb word [bp+0x8],byte +0x0
026e07  C45E0A             les bx,[bp+0xa]
026e0a  26FF07             inc word [es:bx]
026e0d  33D2               xor dx,dx
026e0f  B83822             mov ax,0x2238
026e12  52                 push dx
026e13  50                 push ax
026e14  FF7608             push word [bp+0x8]
026e17  FF7606             push word [bp+0x6]
026e1a  9A78250000         call 0x0:0x2578
026e1f  C45E0A             les bx,[bp+0xa]
026e22  260107             add [es:bx],ax
026e25  33D2               xor dx,dx
026e27  B83822             mov ax,0x2238
026e2a  52                 push dx
026e2b  50                 push ax
026e2c  FF7608             push word [bp+0x8]
026e2f  FF7606             push word [bp+0x6]
026e32  9A81250000         call 0x0:0x2581
026e37  895608             mov [bp+0x8],dx
026e3a  894606             mov [bp+0x6],ax
026e3d  833EAC5000         cmp word [0x50ac],byte +0x0
026e42  7444               jz 0x26e88
026e44  33D2               xor dx,dx
026e46  B81800             mov ax,0x18
026e49  52                 push dx
026e4a  50                 push ax
026e4b  FF7608             push word [bp+0x8]
026e4e  FF7606             push word [bp+0x6]
026e51  9A81250000         call 0x0:0x2581
026e56  50                 push ax
026e57  33D2               xor dx,dx
026e59  B81800             mov ax,0x18
026e5c  52                 push dx
026e5d  50                 push ax
026e5e  FF7608             push word [bp+0x8]
026e61  FF7606             push word [bp+0x6]
026e64  9A78250000         call 0x0:0x2578
026e69  50                 push ax
026e6a  33C0               xor ax,ax
026e6c  50                 push ax
026e6d  C45E0A             les bx,[bp+0xa]
026e70  268B07             mov ax,[es:bx]
026e73  054EF8             add ax,0xf84e
026e76  50                 push ax
026e77  9AED01F826         call 0x26f8:0x1ed
026e7c  0BC0               or ax,ax
026e7e  7408               jz 0x26e88
026e80  83460601           add word [bp+0x6],byte +0x1
026e84  83560800           adc word [bp+0x8],byte +0x0
026e88  33D2               xor dx,dx
026e8a  B81800             mov ax,0x18
026e8d  52                 push dx
026e8e  50                 push ax
026e8f  FF7608             push word [bp+0x8]
026e92  FF7606             push word [bp+0x6]
026e95  9A81250000         call 0x0:0x2581
026e9a  C45E0E             les bx,[bp+0xe]
026e9d  26884701           mov [es:bx+0x1],al
026ea1  33D2               xor dx,dx
026ea3  B81800             mov ax,0x18
026ea6  52                 push dx
026ea7  50                 push ax
026ea8  FF7608             push word [bp+0x8]
026eab  FF7606             push word [bp+0x6]
026eae  9A78250000         call 0x0:0x2578
026eb3  895608             mov [bp+0x8],dx
026eb6  894606             mov [bp+0x6],ax
026eb9  83460601           add word [bp+0x6],byte +0x1
026ebd  83560800           adc word [bp+0x8],byte +0x0
026ec1  C45E0A             les bx,[bp+0xa]
026ec4  26F7070300         test word [es:bx],0x3
026ec9  7536               jnz 0x26f01
026ecb  837E0800           cmp word [bp+0x8],byte +0x0
026ecf  7C12               jl 0x26ee3
026ed1  7F06               jg 0x26ed9
026ed3  837E063C           cmp word [bp+0x6],byte +0x3c
026ed7  760A               jna 0x26ee3
026ed9  836E0601           sub word [bp+0x6],byte +0x1
026edd  835E0800           sbb word [bp+0x8],byte +0x0
026ee1  EB1E               jmp short 0x6f01
026ee3  837E0800           cmp word [bp+0x8],byte +0x0
026ee7  7518               jnz 0x26f01
026ee9  837E063C           cmp word [bp+0x6],byte +0x3c
026eed  7512               jnz 0x26f01
026eef  C45E0A             les bx,[bp+0xa]
026ef2  26C6470302         mov byte [es:bx+0x3],0x2
026ef7  C45E0A             les bx,[bp+0xa]
026efa  26C647021D         mov byte [es:bx+0x2],0x1d
026eff  EB54               jmp short 0x6f55
026f01  C45E0A             les bx,[bp+0xa]
026f04  26C6470300         mov byte [es:bx+0x3],0x0
026f09  EB1D               jmp short 0x6f28
026f0b  C45E0A             les bx,[bp+0xa]
026f0e  268A4703           mov al,[es:bx+0x3]
026f12  98                 cbw
026f13  8BD8               mov bx,ax
026f15  8A877A50           mov al,[bx+0x507a]
026f19  98                 cbw
026f1a  99                 cwd
026f1b  294606             sub [bp+0x6],ax
026f1e  195608             sbb [bp+0x8],dx
026f21  C45E0A             les bx,[bp+0xa]
026f24  26FE4703           inc byte [es:bx+0x3]
026f28  C45E0A             les bx,[bp+0xa]
026f2b  268A4703           mov al,[es:bx+0x3]
026f2f  98                 cbw
026f30  8BD8               mov bx,ax
026f32  8A877A50           mov al,[bx+0x507a]
026f36  98                 cbw
026f37  99                 cwd
026f38  3B5608             cmp dx,[bp+0x8]
026f3b  7CCE               jl 0x26f0b
026f3d  7505               jnz 0x26f44
026f3f  3B4606             cmp ax,[bp+0x6]
026f42  72C7               jc 0x26f0b
026f44  C45E0A             les bx,[bp+0xa]
026f47  26FE4703           inc byte [es:bx+0x3]
026f4b  8A4606             mov al,[bp+0x6]
026f4e  C4                 db 0xc4
026f4f  5E                 pop si
