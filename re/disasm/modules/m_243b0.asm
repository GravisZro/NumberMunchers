0243b0  8BE5               mov sp,bp
0243b2  5D                 pop bp
0243b3  CB                 retf
0243b4  55                 push bp
0243b5  8BEC               mov bp,sp
0243b7  56                 push si
0243b8  8B7606             mov si,[bp+0x6]
0243bb  0BF6               or si,si
0243bd  7C14               jl 0x243d3
0243bf  83FE58             cmp si,byte +0x58
0243c2  7603               jna 0x243c7
0243c4  BE5700             mov si,0x57
0243c7  89367A4C           mov [0x4c7a],si
0243cb  8A847C4C           mov al,[si+0x4c7c]
0243cf  98                 cbw
0243d0  96                 xchg ax,si
0243d1  EB0D               jmp short 0x43e0
0243d3  F7DE               neg si
0243d5  83FE23             cmp si,byte +0x23
0243d8  77EA               ja 0x243c4
0243da  C7067A4CFFFF       mov word [0x4c7a],0xffff
