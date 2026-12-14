00d330  E55D               in ax,0x5d
00d332  CB                 retf
00d333  50                 push ax
00d334  53                 push bx
00d335  51                 push cx
00d336  52                 push dx
00d337  06                 push es
00d338  1E                 push ds
00d339  56                 push si
00d33a  57                 push di
00d33b  55                 push bp
00d33c  BD3427             mov bp,0x2734
00d33f  8EDD               mov ds,bp
00d341  C41E0E0D           les bx,[0xd0e]
00d345  268A07             mov al,[es:bx]
00d348  98                 cbw
00d349  250400             and ax,0x4
00d34c  3D0400             cmp ax,0x4
00d34f  7524               jnz 0xd375
00d351  E460               in al,0x60
00d353  3C2E               cmp al,0x2e
00d355  740C               jz 0xd363
00d357  E460               in al,0x60
00d359  3C46               cmp al,0x46
00d35b  7406               jz 0xd363
00d35d  E460               in al,0x60
00d35f  3C1F               cmp al,0x1f
00d361  7512               jnz 0xd375
00d363  E461               in al,0x61
00d365  8AE0               mov ah,al
00d367  0C80               or al,0x80
00d369  E661               out 0x61,al
00d36b  86E0               xchg ah,al
00d36d  E661               out 0x61,al
00d36f  B020               mov al,0x20
00d371  E620               out 0x20,al
00d373  EB05               jmp short 0xd37a
00d375  9C                 pushf
00d376  FF1EFA5D           call far [0x5dfa]
00d37a  5D                 pop bp
00d37b  5F                 pop di
00d37c  5E                 pop si
00d37d  1F                 pop ds
00d37e  07                 pop es
00d37f  5A                 pop dx
00d380  59                 pop cx
00d381  5B                 pop bx
00d382  58                 pop ax
00d383  CF                 iret
00d384  C706AC4F0080       mov word [0x4fac],0x8000
00d38a  9A08002226         call 0x2622:0x8
00d38f  A3FE5D             mov [0x5dfe],ax
00d392  33C0               xor ax,ax
00d394  50                 push ax
00d395  9A14002226         call 0x2622:0x14
00d39a  44                 inc sp
00d39b  44                 inc sp
00d39c  B80900             mov ax,0x9
00d39f  50                 push ax
00d3a0  9A0F003026         call 0x2630:0xf
00d3a5  44                 inc sp
00d3a6  44                 inc sp
00d3a7  8916FC5D           mov [0x5dfc],dx
00d3ab  A3FA5D             mov [0x5dfa],ax
00d3ae  0E                 push cs
00d3af  B80300             mov ax,0x3
00d3b2  50                 push ax
00d3b3  B80900             mov ax,0x9
00d3b6  50                 push ax
00d3b7  9A21003026         call 0x2630:0x21
00d3bc  83C406             add sp,byte +0x6
00d3bf  CB                 retf
00d3c0  55                 push bp
00d3c1  8BEC               mov bp,sp
00d3c3  83EC0C             sub sp,byte +0xc
00d3c6  8C5EF6             mov [bp-0xa],ds
00d3c9  C746F4120D         mov word [bp-0xc],0xd12
00d3ce  8C5EFA             mov [bp-0x6],ds
00d3d1  C746F8190D         mov word [bp-0x8],0xd19
00d3d6  8C5EFE             mov [bp-0x2],ds
00d3d9  C746FC230D         mov word [bp-0x4],0xd23
00d3de  FF76F6             push word [bp-0xa]
00d3e1  FF76F4             push word [bp-0xc]
00d3e4  33C0               xor ax,ax
00d3e6  50                 push ax
00d3e7  9ACF00D215         call 0x15d2:0xcf
00d3ec  83C406             add sp,byte +0x6
00d3ef  803EBE6100         cmp byte [0x61be],0x0
00d3f4  7414               jz 0xd40a
00d3f6  FF76FA             push word [bp-0x6]
00d3f9  FF76F8             push word [bp-0x8]
00d3fc  B80100             mov ax,0x1
00d3ff  50                 push ax
00d400  9ACF00D215         call 0x15d2:0xcf
00d405  83C406             add sp,byte +0x6
00d408  EB12               jmp short 0xd41c
00d40a  FF76FE             push word [bp-0x2]
00d40d  FF76FC             push word [bp-0x4]
00d410  B80100             mov ax,0x1
00d413  50                 push ax
00d414  9ACF00D215         call 0x15d2:0xcf
00d419  83C406             add sp,byte +0x6
00d41c  833EA40800         cmp word [0x8a4],byte +0x0
00d421  740A               jz 0xd42d
00d423  9AFB05C90B         call 0xbc9:0x5fb
00d428  9A0103C90B         call 0xbc9:0x301
00d42d  8BE5               mov sp,bp
00d42f  5D                 pop bp
