0260e0  005DCB             add [di-0x35],bl
0260e3  55                 push bp
0260e4  8BEC               mov bp,sp
0260e6  56                 push si
0260e7  57                 push di
0260e8  06                 push es
0260e9  55                 push bp
0260ea  C47606             les si,[bp+0x6]
0260ed  FC                 cld
0260ee  2BC0               sub ax,ax
0260f0  99                 cwd
0260f1  B90A00             mov cx,0xa
0260f4  B700               mov bh,0x0
0260f6  BFF34C             mov di,0x4cf3
0260f9  268A1C             mov bl,[es:si]
0260fc  46                 inc si
0260fd  F60101             test byte [bx+di],0x1
026100  75F7               jnz 0x260f9
026102  BD0000             mov bp,0x0
026105  80FB2B             cmp bl,0x2b
026108  7406               jz 0x26110
02610a  80FB2D             cmp bl,0x2d
02610d  7505               jnz 0x26114
02610f  45                 inc bp
026110  268A1C             mov bl,[es:si]
026113  46                 inc si
026114  80FB39             cmp bl,0x39
026117  772F               ja 0x26148
026119  80EB30             sub bl,0x30
02611c  722A               jc 0x26148
02611e  F7E1               mul cx
026120  03C3               add ax,bx
026122  12D6               adc dl,dh
026124  74EA               jz 0x26110
026126  EB12               jmp short 0x613a
026128  8BFA               mov di,dx
02612a  B90A00             mov cx,0xa
02612d  F7E1               mul cx
02612f  97                 xchg ax,di
026130  87D1               xchg dx,cx
026132  F7E2               mul dx
026134  92                 xchg ax,dx
026135  97                 xchg ax,di
026136  03C3               add ax,bx
026138  13D1               adc dx,cx
02613a  268A1C             mov bl,[es:si]
02613d  46                 inc si
02613e  80FB39             cmp bl,0x39
026141  7705               ja 0x26148
026143  80EB30             sub bl,0x30
026146  73E0               jnc 0x26128
026148  4D                 dec bp
026149  7C07               jl 0x26152
02614b  F7DA               neg dx
02614d  F7D8               neg ax
02614f  83DA00             sbb dx,byte +0x0
026152  5D                 pop bp
026153  07                 pop es
026154  EB00               jmp short 0x6156
026156  5F                 pop di
026157  5E                 pop si
026158  5D                 pop bp
026159  CB                 retf
02615a  55                 push bp
02615b  8BEC               mov bp,sp
02615d  FF7608             push word [bp+0x8]
026160  FF7606             push word [bp+0x6]
026163  0E                 push cs
026164  E87CFF             call 0x260e3
026167  8BE5               mov sp,bp
026169  EB00               jmp short 0x616b
02616b  5D                 pop bp
02616c  CB                 retf
02616d  0000               add [bx+si],al
02616f  00                 db 0x00
