0260d0  E55D               in ax,0x5d
0260d2  CB                 retf
0260d3  55                 push bp
0260d4  8BEC               mov bp,sp
0260d6  FF7606             push word [bp+0x6]
0260d9  9A02004524         call 0x2445:0x2
0260de  59                 pop cx
0260df  EB                 db 0xeb
