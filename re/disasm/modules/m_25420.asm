025420  5D                 pop bp
025421  CA0A00             retf 0xa
025424  55                 push bp
025425  8BEC               mov bp,sp
025427  56                 push si
025428  FF7608             push word [bp+0x8]
02542b  FF7606             push word [bp+0x6]
02542e  9A0C00F924         call 0x24f9:0xc
025433  59                 pop cx
025434  59                 pop cx
025435  8BF0               mov si,ax
025437  FF7608             push word [bp+0x8]
02543a  FF7606             push word [bp+0x6]
02543d  56                 push si
02543e  1E                 push ds
02543f  B8084E             mov ax,0x4e08
025442  50                 push ax
025443  9A89011A25         call 0x251a:0x189
025448  3BC6               cmp ax,si
02544a  7405               jz 0x25451
02544c  B8FFFF             mov ax,0xffff
02544f  EB20               jmp short 0x5471
025451  1E                 push ds
025452  B8084E             mov ax,0x4e08
025455  50                 push ax
025456  B80A00             mov ax,0xa
025459  50                 push ax
02545a  9A29001A25         call 0x251a:0x29
02545f  83C406             add sp,byte +0x6
025462  3D0A00             cmp ax,0xa
025465  7405               jz 0x2546c
025467  B8FFFF             mov ax,0xffff
02546a  EB03               jmp short 0x546f
02546c  B80A00             mov ax,0xa
02546f  EB                 db 0xeb
