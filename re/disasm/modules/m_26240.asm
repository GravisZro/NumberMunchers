026240  C2B400             ret 0xb4
026243  EB00               jmp short 0x6245
026245  5D                 pop bp
026246  CB                 retf
026247  55                 push bp
026248  8BEC               mov bp,sp
02624a  B42A               mov ah,0x2a
02624c  CD21               int 0x21
02624e  C45E06             les bx,[bp+0x6]
026251  26890F             mov [es:bx],cx
026254  C45E06             les bx,[bp+0x6]
026257  26895702           mov [es:bx+0x2],dx
02625b  5D                 pop bp
02625c  CB                 retf
02625d  55                 push bp
02625e  8BEC               mov bp,sp
026260  B42C               mov ah,0x2c
026262  CD21               int 0x21
026264  C45E06             les bx,[bp+0x6]
026267  26890F             mov [es:bx],cx
02626a  C45E06             les bx,[bp+0x6]
02626d  26                 es
02626e  89                 db 0x89
02626f  57                 push di
