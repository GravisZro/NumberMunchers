0262e0  5F                 pop di
0262e1  5E                 pop si
0262e2  8BE5               mov sp,bp
0262e4  5D                 pop bp
0262e5  CB                 retf
0262e6  55                 push bp
0262e7  8BEC               mov bp,sp
0262e9  56                 push si
0262ea  57                 push di
0262eb  B80057             mov ax,0x5700
0262ee  8B5E06             mov bx,[bp+0x6]
0262f1  CD21               int 0x21
0262f3  720E               jc 0x26303
0262f5  C47E08             les di,[bp+0x8]
0262f8  26890D             mov [es:di],cx
0262fb  26895502           mov [es:di+0x2],dx
0262ff  33                 db 0x33
