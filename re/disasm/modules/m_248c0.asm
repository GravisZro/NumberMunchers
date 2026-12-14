0248c0  FE8B46FC           dec byte [bp+di-0x3ba]
0248c4  EB00               jmp short 0x48c6
0248c6  8BE5               mov sp,bp
0248c8  5D                 pop bp
0248c9  CB                 retf
0248ca  55                 push bp
0248cb  8BEC               mov bp,sp
0248cd  B44A               mov ah,0x4a
0248cf  8B5E08             mov bx,[bp+0x8]
0248d2  8E4606             mov es,[bp+0x6]
0248d5  CD21               int 0x21
0248d7  7205               jc 0x248de
0248d9  B8FFFF             mov ax,0xffff
0248dc  EB0A               jmp short 0x48e8
0248de  53                 push bx
0248df  50                 push ax
