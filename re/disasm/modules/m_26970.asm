026970  FC                 cld
026971  E661               out 0x61,al
026973  CB                 retf
026974  55                 push bp
026975  8BEC               mov bp,sp
026977  56                 push si
026978  8B760A             mov si,[bp+0xa]
02697b  56                 push si
02697c  FF760E             push word [bp+0xe]
02697f  FF760C             push word [bp+0xc]
026982  C45E06             les bx,[bp+0x6]
026985  26FF7702           push word [es:bx+0x2]
026989  26FF37             push word [es:bx]
02698c  9A02000125         call 0x2501:0x2
026991  83C40A             add sp,byte +0xa
026994  C45E06             les bx,[bp+0x6]
026997  260137             add [es:bx],si
02699a  26C41F             les bx,[es:bx]
02699d  26C60700           mov byte [es:bx],0x0
0269a1  8BC6               mov ax,si
0269a3  EB00               jmp short 0x69a5
0269a5  5E                 pop si
0269a6  5D                 pop bp
0269a7  CA0A00             retf 0xa
0269aa  55                 push bp
0269ab  8BEC               mov bp,sp
0269ad  C45E06             les bx,[bp+0x6]
0269b0  26C60700           mov byte [es:bx],0x0
0269b4  0E                 push cs
0269b5  B80400             mov ax,0x4
0269b8  50                 push ax
0269b9  16                 push ss
0269ba  8D4606             lea ax,[bp+0x6]
0269bd  50                 push ax
0269be  FF760C             push word [bp+0xc]
0269c1  FF760A             push word [bp+0xa]
0269c4  16                 push ss
0269c5  8D460E             lea ax,[bp+0xe]
0269c8  50                 push ax
0269c9  9A2F004725         call 0x2547:0x2f
0269ce  EB00               jmp short 0x69d0
0269d0  5D                 pop bp
0269d1  CB                 retf
0269d2  55                 push bp
0269d3  8BEC               mov bp,sp
0269d5  C45E06             les bx,[bp+0x6]
0269d8  26C60700           mov byte [es:bx],0x0
0269dc  0E                 push cs
0269dd  B80400             mov ax,0x4
0269e0  50                 push ax
0269e1  16                 push ss
0269e2  8D4606             lea ax,[bp+0x6]
0269e5  50                 push ax
0269e6  FF760C             push word [bp+0xc]
0269e9  FF760A             push word [bp+0xa]
0269ec  FF7610             push word [bp+0x10]
0269ef  FF                 db 0xff
