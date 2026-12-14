0268d0  00558B             add [di-0x75],dl
0268d3  EC                 in al,dx
0268d4  56                 push si
0268d5  8CC0               mov ax,es
0268d7  C47606             les si,[bp+0x6]
0268da  268904             mov [es:si],ax
0268dd  26                 es
0268de  8C                 db 0x8c
0268df  4C                 dec sp
