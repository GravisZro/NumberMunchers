025090  0391EB08           add dx,[bx+di+0x8eb]
025094  50                 push ax
025095  9A04003B24         call 0x243b:0x4
02509a  EB00               jmp short 0x509c
02509c  5D                 pop bp
02509d  CB                 retf
02509e  55                 push bp
02509f  8BEC               mov bp,sp
0250a1  56                 push si
0250a2  C45E06             les bx,[bp+0x6]
0250a5  268B4712           mov ax,[es:bx+0x12]
0250a9  8B5606             mov dx,[bp+0x6]
0250ac  3BC2               cmp ax,dx
0250ae  7406               jz 0x250b6
0250b0  B8FFFF             mov ax,0xffff
0250b3  E9CD00             jmp 0x25183
0250b6  C45E06             les bx,[bp+0x6]
0250b9  26833F00           cmp word [es:bx],byte +0x0
0250bd  7C65               jl 0x25124
0250bf  C45E06             les bx,[bp+0x6]
0250c2  26F747020800       test word [es:bx+0x2],0x8
0250c8  751C               jnz 0x250e6
0250ca  C45E06             les bx,[bp+0x6]
0250cd  268B570E           mov dx,[es:bx+0xe]
0250d1  268B470C           mov ax,[es:bx+0xc]
0250d5  8B4E08             mov cx,[bp+0x8]
0250d8  8B5E06             mov bx,[bp+0x6]
0250db  83C305             add bx,byte +0x5
0250de  3BD1               cmp dx,cx
0250e0  753E               jnz 0x25120
0250e2  3BC3               cmp ax,bx
0250e4  753A               jnz 0x25120
0250e6  C45E06             les bx,[bp+0x6]
0250e9  26C7070000         mov word [es:bx],0x0
0250ee  C45E06             les bx,[bp+0x6]
0250f1  268B570E           mov dx,[es:bx+0xe]
0250f5  268B470C           mov ax,[es:bx+0xc]
0250f9  8B4E08             mov cx,[bp+0x8]
0250fc  8B5E06             mov bx,[bp+0x6]
0250ff  83C305             add bx,byte +0x5
025102  3BD1               cmp dx,cx
025104  751A               jnz 0x25120
025106  3BC3               cmp ax,bx
025108  7516               jnz 0x25120
02510a  C45E06             les bx,[bp+0x6]
02510d  268B570A           mov dx,[es:bx+0xa]
025111  268B4708           mov ax,[es:bx+0x8]
025115  C45E06             les bx,[bp+0x6]
025118  2689570E           mov [es:bx+0xe],dx
02511c  2689470C           mov [es:bx+0xc],ax
025120  33C0               xor ax,ax
025122  EB5F               jmp short 0x5183
025124  C45E06             les bx,[bp+0x6]
025127  268B7706           mov si,[es:bx+0x6]
02512b  C45E06             les bx,[bp+0x6]
02512e  260337             add si,[es:bx]
025131  46                 inc si
025132  C45E06             les bx,[bp+0x6]
025135  262937             sub [es:bx],si
025138  56                 push si
025139  C45E06             les bx,[bp+0x6]
02513c  268B570A           mov dx,[es:bx+0xa]
025140  268B4708           mov ax,[es:bx+0x8]
025144  C45E06             les bx,[bp+0x6]
025147  2689570E           mov [es:bx+0xe],dx
02514b  2689470C           mov [es:bx+0xc],ax
02514f  52                 push dx
025150  50                 push ax
025151  C45E06             les bx,[bp+0x6]
025154  268A4704           mov al,[es:bx+0x4]
025158  98                 cbw
025159  50                 push ax
02515a  9A0000C424         call 0x24c4:0x0
02515f  83C408             add sp,byte +0x8
025162  3BC6               cmp ax,si
025164  7419               jz 0x2517f
025166  C45E06             les bx,[bp+0x6]
025169  26F747020002       test word [es:bx+0x2],0x200
02516f  750E               jnz 0x2517f
025171  C45E06             les bx,[bp+0x6]
025174  26814F021000       or word [es:bx+0x2],0x10
02517a  B8FFFF             mov ax,0xffff
02517d  EB04               jmp short 0x5183
02517f  33                 db 0x33
