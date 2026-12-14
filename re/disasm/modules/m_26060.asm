026060  005DCB             add [di-0x35],bl
026063  803E745000         cmp byte [0x5074],0x0
026068  740A               jz 0x26074
02606a  C606745000         mov byte [0x5074],0x0
02606f  A07550             mov al,[0x5075]
026072  EB05               jmp short 0x6079
026074  B80007             mov ax,0x700
026077  CD21               int 0x21
026079  B400               mov ah,0x0
02607b  EB00               jmp short 0x607d
02607d  CB                 retf
02607e  56                 push si
02607f  803E745000         cmp byte [0x5074],0x0
026084  7408               jz 0x2608e
026086  0E                 push cs
026087  E8D9FF             call 0x26063
02608a  8BF0               mov si,ax
02608c  EB0F               jmp short 0x609d
02608e  0E                 push cs
02608f  E8D1FF             call 0x26063
026092  8BF0               mov si,ax
026094  8BC6               mov ax,si
026096  50                 push ax
026097  9A0E005026         call 0x2650:0xe
02609c  59                 pop cx
02609d  8BC6               mov ax,si
02609f  EB00               jmp short 0x60a1
0260a1  5E                 pop si
0260a2  CB                 retf
0260a3  55                 push bp
0260a4  8BEC               mov bp,sp
0260a6  803E745000         cmp byte [0x5074],0x0
0260ab  7405               jz 0x260b2
0260ad  B8FFFF             mov ax,0xffff
0260b0  EB0D               jmp short 0x60bf
0260b2  C606745001         mov byte [0x5074],0x1
0260b7  8B4606             mov ax,[bp+0x6]
0260ba  A27550             mov [0x5075],al
0260bd  EB00               jmp short 0x60bf
0260bf  5D                 pop bp
