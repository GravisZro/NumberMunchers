0260c0  CB                 retf
0260c1  55                 push bp
0260c2  8BEC               mov bp,sp
0260c4  FF7608             push word [bp+0x8]
0260c7  FF7606             push word [bp+0x6]
0260ca  9A0100AC25         call 0x25ac:0x1
0260cf  8B                 db 0x8b
