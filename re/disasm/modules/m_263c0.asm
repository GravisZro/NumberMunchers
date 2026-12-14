0263c0  00EB               add bl,ch
0263c2  005F5E             add [bx+0x5e],bl
0263c5  5D                 pop bp
0263c6  CB                 retf
0263c7  55                 push bp
0263c8  8BEC               mov bp,sp
0263ca  83EC08             sub sp,byte +0x8
0263cd  16                 push ss
0263ce  8D46F8             lea ax,[bp-0x8]
0263d1  50                 push ax
0263d2  9A01008D26         call 0x268d:0x1
0263d7  59                 pop cx
0263d8  59                 pop cx
0263d9  16                 push ss
0263da  8D46F8             lea ax,[bp-0x8]
0263dd  50                 push ax
0263de  FF760C             push word [bp+0xc]
0263e1  FF760A             push word [bp+0xa]
0263e4  FF7608             push word [bp+0x8]
0263e7  FF7606             push word [bp+0x6]
0263ea  9A38003C26         call 0x263c:0x38
0263ef  83C40C             add sp,byte +0xc
0263f2  EB00               jmp short 0x63f4
0263f4  8BE5               mov sp,bp
0263f6  5D                 pop bp
0263f7  CB                 retf
0263f8  55                 push bp
0263f9  8BEC               mov bp,sp
0263fb  56                 push si
0263fc  57                 push di
0263fd  1E                 push ds
0263fe  C5760E             lds si,[bp+0xe]
026401  FF34               push word [si]
026403  FF7406             push word [si+0x6]
026406  C57606             lds si,[bp+0x6]
026409  8B04               mov ax,[si]
02640b  8B5C02             mov bx,[si+0x2]
02640e  8B4C04             mov cx,[si+0x4]
026411  8B5406             mov dx,[si+0x6]
026414  8B7C0A             mov di,[si+0xa]
026417  8B7408             mov si,[si+0x8]
02641a  1F                 pop ds
02641b  07                 pop es
02641c  55                 push bp
02641d  CD21               int 0x21
02641f  5D                 pop bp
026420  9C                 pushf
026421  9C                 pushf
026422  56                 push si
026423  1E                 push ds
026424  06                 push es
026425  C5760E             lds si,[bp+0xe]
026428  8F04               pop word [si]
02642a  8F4406             pop word [si+0x6]
02642d  C5760A             lds si,[bp+0xa]
026430  8F4408             pop word [si+0x8]
026433  8F440E             pop word [si+0xe]
026436  8F440C             pop word [si+0xc]
026439  83640C01           and word [si+0xc],byte +0x1
02643d  897C0A             mov [si+0xa],di
026440  895406             mov [si+0x6],dx
026443  894C04             mov [si+0x4],cx
026446  895C02             mov [si+0x2],bx
026449  8904               mov [si],ax
02644b  1F                 pop ds
02644c  7408               jz 0x26456
02644e  50                 push ax
02644f  50                 push ax
