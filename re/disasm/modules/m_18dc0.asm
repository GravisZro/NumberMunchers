018dc0  8B46FE             mov ax,[bp-0x2]
018dc3  5F                 pop di
018dc4  5E                 pop si
018dc5  07                 pop es
018dc6  1F                 pop ds
018dc7  8BE5               mov sp,bp
018dc9  5D                 pop bp
018dca  CA0400             retf 0x4
018dcd  00558B             add [di-0x75],dl
018dd0  EC                 in al,dx
018dd1  81EC8400           sub sp,0x84
018dd5  1E                 push ds
018dd6  06                 push es
018dd7  56                 push si
018dd8  57                 push di
018dd9  B83427             mov ax,0x2734
018ddc  8ED8               mov ds,ax
018dde  1E                 push ds
018ddf  FC                 cld
018de0  8B4608             mov ax,[bp+0x8]
018de3  8ED8               mov ds,ax
018de5  8CD0               mov ax,ss
018de7  8EC0               mov es,ax
018de9  8B7606             mov si,[bp+0x6]
018dec  8BFD               mov di,bp
018dee  81EF8400           sub di,0x84
018df2  8C4608             mov [bp+0x8],es
018df5  897E06             mov [bp+0x6],di
018df8  A4                 movsb
018df9  807CFF00           cmp byte [si-0x1],0x0
018dfd  75F9               jnz 0x18df8
018dff  1F                 pop ds
018e00  1E                 push ds
018e01  8B5606             mov dx,[bp+0x6]
018e04  8B4608             mov ax,[bp+0x8]
018e07  8ED8               mov ds,ax
018e09  B000               mov al,0x0
018e0b  B43D               mov ah,0x3d
018e0d  CD21               int 0x21
018e0f  1F                 pop ds
018e10  8946FC             mov [bp-0x4],ax
018e13  7307               jnc 0x18e1c
018e15  C746FEFFFF         mov word [bp-0x2],0xffff
018e1a  EB3A               jmp short 0x8e56
018e1c  BE2E2E             mov si,0x2e2e
018e1f  1E                 push ds
018e20  8B5EFC             mov bx,[bp-0x4]
018e23  B98000             mov cx,0x80
018e26  8BD6               mov dx,si
018e28  8CD8               mov ax,ds
018e2a  8ED8               mov ds,ax
018e2c  B43F               mov ah,0x3f
018e2e  CD21               int 0x21
018e30  1F                 pop ds
018e31  3D8000             cmp ax,0x80
018e34  7407               jz 0x18e3d
018e36  C746FEFBFF         mov word [bp-0x2],0xfffb
018e3b  EB12               jmp short 0x8e4f
018e3d  8A04               mov al,[si]
018e3f  3C0A               cmp al,0xa
018e41  7407               jz 0x18e4a
018e43  C746FEFBFF         mov word [bp-0x2],0xfffb
018e48  EB05               jmp short 0x8e4f
018e4a  C746FE0000         mov word [bp-0x2],0x0
018e4f  8B5EFC             mov bx,[bp-0x4]
018e52  B43E               mov ah,0x3e
018e54  CD21               int 0x21
018e56  8B46FE             mov ax,[bp-0x2]
018e59  5F                 pop di
018e5a  5E                 pop si
018e5b  07                 pop es
018e5c  1F                 pop ds
018e5d  8BE5               mov sp,bp
018e5f  5D                 pop bp
018e60  CA0400             retf 0x4
018e63  55                 push bp
018e64  8BEC               mov bp,sp
018e66  83EC02             sub sp,byte +0x2
018e69  1E                 push ds
018e6a  06                 push es
018e6b  56                 push si
018e6c  57                 push di
018e6d  B83427             mov ax,0x2734
018e70  8ED8               mov ds,ax
018e72  8B460C             mov ax,[bp+0xc]
018e75  50                 push ax
018e76  8B460A             mov ax,[bp+0xa]
018e79  50                 push ax
018e7a  9A0E00DC18         call 0x18dc:0xe
018e7f  3D0000             cmp ax,0x0
018e82  7405               jz 0x18e89
018e84  8946FE             mov [bp-0x2],ax
018e87  EB19               jmp short 0x8ea2
018e89  8CD8               mov ax,ds
018e8b  8ED8               mov ds,ax
018e8d  BE2E2E             mov si,0x2e2e
018e90  8B4608             mov ax,[bp+0x8]
018e93  8EC0               mov es,ax
018e95  8B7E06             mov di,[bp+0x6]
018e98  B98000             mov cx,0x80
018e9b  F3A4               rep movsb
018e9d  C746FE0000         mov word [bp-0x2],0x0
018ea2  8B46FE             mov ax,[bp-0x2]
018ea5  5F                 pop di
018ea6  5E                 pop si
018ea7  07                 pop es
018ea8  1F                 pop ds
018ea9  8BE5               mov sp,bp
018eab  5D                 pop bp
018eac  CA0800             retf 0x8
018eaf  55                 push bp
018eb0  8BEC               mov bp,sp
018eb2  81EC8400           sub sp,0x84
018eb6  1E                 push ds
018eb7  06                 push es
018eb8  56                 push si
018eb9  57                 push di
018eba  B83427             mov ax,0x2734
018ebd  8ED8               mov ds,ax
018ebf  8B4608             mov ax,[bp+0x8]
018ec2  50                 push ax
018ec3  8B4606             mov ax,[bp+0x6]
018ec6  50                 push ax
018ec7  9A0000A818         call 0x18a8:0x0
018ecc  3D0000             cmp ax,0x0
018ecf  7407               jz 0x18ed8
018ed1  C746FEFBFF         mov word [bp-0x2],0xfffb
018ed6  EB67               jmp short 0x8f3f
018ed8  1E                 push ds
018ed9  FC                 cld
018eda  8B460C             mov ax,[bp+0xc]
018edd  8ED8               mov ds,ax
018edf  8CD0               mov ax,ss
018ee1  8EC0               mov es,ax
018ee3  8B760A             mov si,[bp+0xa]
018ee6  8BFD               mov di,bp
018ee8  81EF8400           sub di,0x84
018eec  8C460C             mov [bp+0xc],es
018eef  897E0A             mov [bp+0xa],di
018ef2  A4                 movsb
018ef3  807CFF00           cmp byte [si-0x1],0x0
018ef7  75F9               jnz 0x18ef2
018ef9  1F                 pop ds
018efa  1E                 push ds
018efb  8B560A             mov dx,[bp+0xa]
018efe  8B460C             mov ax,[bp+0xc]
018f01  8ED8               mov ds,ax
018f03  B001               mov al,0x1
018f05  B43D               mov ah,0x3d
018f07  CD21               int 0x21
018f09  1F                 pop ds
018f0a  8946FC             mov [bp-0x4],ax
018f0d  7307               jnc 0x18f16
018f0f  C746FEFFFF         mov word [bp-0x2],0xffff
018f14  EB29               jmp short 0x8f3f
018f16  1E                 push ds
018f17  8B5EFC             mov bx,[bp-0x4]
018f1a  B98000             mov cx,0x80
018f1d  8B5606             mov dx,[bp+0x6]
018f20  8B4608             mov ax,[bp+0x8]
018f23  8ED8               mov ds,ax
018f25  B440               mov ah,0x40
018f27  CD21               int 0x21
018f29  1F                 pop ds
018f2a  7307               jnc 0x18f33
018f2c  C746FEFCFF         mov word [bp-0x2],0xfffc
018f31  EB05               jmp short 0x8f38
018f33  C746FE0000         mov word [bp-0x2],0x0
018f38  8B5EFC             mov bx,[bp-0x4]
018f3b  B43E               mov ah,0x3e
018f3d  CD21               int 0x21
018f3f  8B46FE             mov ax,[bp-0x2]
018f42  5F                 pop di
018f43  5E                 pop si
018f44  07                 pop es
018f45  1F                 pop ds
018f46  8BE5               mov sp,bp
018f48  5D                 pop bp
018f49  CA0800             retf 0x8
018f4c  55                 push bp
018f4d  8BEC               mov bp,sp
018f4f  83EC02             sub sp,byte +0x2
018f52  1E                 push ds
018f53  06                 push es
018f54  56                 push si
018f55  57                 push di
018f56  B83427             mov ax,0x2734
018f59  8ED8               mov ds,ax
018f5b  8B4608             mov ax,[bp+0x8]
018f5e  50                 push ax
018f5f  8B4606             mov ax,[bp+0x6]
018f62  50                 push ax
018f63  9A0E00DC18         call 0x18dc:0xe
018f68  3D0000             cmp ax,0x0
018f6b  7407               jz 0x18f74
018f6d  C746FEFBFF         mov word [bp-0x2],0xfffb
018f72  EB14               jmp short 0x8f88
018f74  B83427             mov ax,0x2734
018f77  8ED8               mov ds,ax
018f79  8CD8               mov ax,ds
018f7b  50                 push ax
018f7c  B82E2E             mov ax,0x2e2e
018f7f  50                 push ax
018f80  9AD400A818         call 0x18a8:0xd4
018f85  8946FE             mov [bp-0x2],ax
018f88  8B46FE             mov ax,[bp-0x2]
018f8b  5F                 pop di
018f8c  5E                 pop si
018f8d  07                 pop es
018f8e  1F                 pop ds
018f8f  8B                 db 0x8b
