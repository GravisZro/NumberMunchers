0268e0  02268C54           add ah,[0x548c]
0268e4  0426               add al,0x26
0268e6  8C5C06             mov [si+0x6],ds
0268e9  8EC0               mov es,ax
0268eb  5E                 pop si
0268ec  5D                 pop bp
0268ed  CB                 retf
0268ee  55                 push bp
0268ef  8BEC               mov bp,sp
0268f1  56                 push si
0268f2  B42B               mov ah,0x2b
0268f4  C47606             les si,[bp+0x6]
0268f7  268B0C             mov cx,[es:si]
0268fa  268B5402           mov dx,[es:si+0x2]
0268fe  CD21               int 0x21
026900  5E                 pop si
026901  5D                 pop bp
026902  CB                 retf
026903  55                 push bp
026904  8BEC               mov bp,sp
026906  56                 push si
026907  B42D               mov ah,0x2d
026909  C47606             les si,[bp+0x6]
02690c  268B0C             mov cx,[es:si]
02690f  26                 es
