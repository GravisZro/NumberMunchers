026560  55                 push bp
026561  8BEC               mov bp,sp
026563  8A2E6050           mov ch,[0x5060]
026567  B120               mov cl,0x20
026569  EB0D               jmp short 0x6578
02656b  C45E08             les bx,[bp+0x8]
02656e  26890F             mov [es:bx],cx
026571  83460802           add word [bp+0x8],byte +0x2
026575  FF4606             inc word [bp+0x6]
026578  8B4606             mov ax,[bp+0x6]
02657b  3B4604             cmp ax,[bp+0x4]
02657e  7EEB               jng 0x2656b
026580  5D                 pop bp
026581  C20800             ret 0x8
026584  55                 push bp
026585  8BEC               mov bp,sp
026587  81ECA000           sub sp,0xa0
02658b  803E655000         cmp byte [0x5065],0x0
026590  7403               jz 0x26595
026592  E94A01             jmp 0x266df
026595  833E6B5000         cmp word [0x506b],byte +0x0
02659a  7503               jnz 0x2659f
02659c  E94001             jmp 0x266df
02659f  807E0601           cmp byte [bp+0x6],0x1
0265a3  7403               jz 0x265a8
0265a5  E93701             jmp 0x266df
0265a8  FE460E             inc byte [bp+0xe]
0265ab  FE460C             inc byte [bp+0xc]
0265ae  FE460A             inc byte [bp+0xa]
0265b1  FE4608             inc byte [bp+0x8]
0265b4  807E1006           cmp byte [bp+0x10],0x6
0265b8  7403               jz 0x265bd
0265ba  E99100             jmp 0x2664e
0265bd  8A460C             mov al,[bp+0xc]
0265c0  B400               mov ah,0x0
0265c2  50                 push ax
0265c3  8A460E             mov al,[bp+0xe]
0265c6  B400               mov ah,0x0
0265c8  50                 push ax
0265c9  8A4608             mov al,[bp+0x8]
0265cc  B400               mov ah,0x0
0265ce  50                 push ax
0265cf  8A460A             mov al,[bp+0xa]
0265d2  B400               mov ah,0x0
0265d4  50                 push ax
0265d5  8A460C             mov al,[bp+0xc]
0265d8  B400               mov ah,0x0
0265da  40                 inc ax
0265db  50                 push ax
0265dc  8A460E             mov al,[bp+0xe]
0265df  B400               mov ah,0x0
0265e1  50                 push ax
0265e2  9A02004626         call 0x2646:0x2
0265e7  83C40C             add sp,byte +0xc
0265ea  16                 push ss
0265eb  8D8660FF           lea ax,[bp-0xa0]
0265ef  50                 push ax
0265f0  8A4608             mov al,[bp+0x8]
0265f3  B400               mov ah,0x0
0265f5  50                 push ax
0265f6  8A460E             mov al,[bp+0xe]
0265f9  B400               mov ah,0x0
0265fb  50                 push ax
0265fc  8A4608             mov al,[bp+0x8]
0265ff  B400               mov ah,0x0
026601  50                 push ax
026602  8A460E             mov al,[bp+0xe]
026605  B400               mov ah,0x0
026607  50                 push ax
026608  9A02003326         call 0x2633:0x2
02660d  83C40C             add sp,byte +0xc
026610  16                 push ss
026611  8D8660FF           lea ax,[bp-0xa0]
026615  50                 push ax
026616  8A460E             mov al,[bp+0xe]
026619  B400               mov ah,0x0
02661b  50                 push ax
02661c  8A460A             mov al,[bp+0xa]
02661f  B400               mov ah,0x0
026621  50                 push ax
026622  E83BFF             call 0x26560
026625  16                 push ss
026626  8D8660FF           lea ax,[bp-0xa0]
02662a  50                 push ax
02662b  8A4608             mov al,[bp+0x8]
02662e  B400               mov ah,0x0
026630  50                 push ax
026631  8A460A             mov al,[bp+0xa]
026634  B400               mov ah,0x0
026636  50                 push ax
026637  8A4608             mov al,[bp+0x8]
02663a  B400               mov ah,0x0
02663c  50                 push ax
02663d  8A460E             mov al,[bp+0xe]
026640  B400               mov ah,0x0
026642  50                 push ax
026643  9A59003326         call 0x2633:0x59
026648  83C40C             add sp,byte +0xc
02664b  E98F00             jmp 0x266dd
02664e  8A460C             mov al,[bp+0xc]
026651  B400               mov ah,0x0
026653  40                 inc ax
026654  50                 push ax
026655  8A460E             mov al,[bp+0xe]
026658  B400               mov ah,0x0
02665a  50                 push ax
02665b  8A4608             mov al,[bp+0x8]
02665e  B400               mov ah,0x0
026660  48                 dec ax
026661  50                 push ax
026662  8A460A             mov al,[bp+0xa]
026665  B400               mov ah,0x0
026667  50                 push ax
026668  8A460C             mov al,[bp+0xc]
02666b  B400               mov ah,0x0
02666d  50                 push ax
02666e  8A460E             mov al,[bp+0xe]
026671  B400               mov ah,0x0
026673  50                 push ax
026674  9A02004626         call 0x2646:0x2
026679  83C40C             add sp,byte +0xc
02667c  16                 push ss
02667d  8D8660FF           lea ax,[bp-0xa0]
026681  50                 push ax
026682  8A460C             mov al,[bp+0xc]
026685  B400               mov ah,0x0
026687  50                 push ax
026688  8A460E             mov al,[bp+0xe]
02668b  B400               mov ah,0x0
02668d  50                 push ax
02668e  8A460C             mov al,[bp+0xc]
026691  B400               mov ah,0x0
026693  50                 push ax
026694  8A460E             mov al,[bp+0xe]
026697  B400               mov ah,0x0
026699  50                 push ax
02669a  9A02003326         call 0x2633:0x2
02669f  83C40C             add sp,byte +0xc
0266a2  16                 push ss
0266a3  8D8660FF           lea ax,[bp-0xa0]
0266a7  50                 push ax
0266a8  8A460E             mov al,[bp+0xe]
0266ab  B400               mov ah,0x0
0266ad  50                 push ax
0266ae  8A460A             mov al,[bp+0xa]
0266b1  B400               mov ah,0x0
0266b3  50                 push ax
0266b4  E8A9FE             call 0x26560
0266b7  16                 push ss
0266b8  8D8660FF           lea ax,[bp-0xa0]
0266bc  50                 push ax
0266bd  8A460C             mov al,[bp+0xc]
0266c0  B400               mov ah,0x0
0266c2  50                 push ax
0266c3  8A460A             mov al,[bp+0xa]
0266c6  B400               mov ah,0x0
0266c8  50                 push ax
0266c9  8A460C             mov al,[bp+0xc]
0266cc  B400               mov ah,0x0
0266ce  50                 push ax
0266cf  8A460E             mov al,[bp+0xe]
0266d2  B400               mov ah,0x0
0266d4  50                 push ax
0266d5  9A59003326         call 0x2633:0x59
0266da  83C40C             add sp,byte +0xc
0266dd  EB1B               jmp short 0x66fa
0266df  8A3E6050           mov bh,[0x5060]
0266e3  8A6610             mov ah,[bp+0x10]
0266e6  8A4606             mov al,[bp+0x6]
0266e9  8A6E0C             mov ch,[bp+0xc]
0266ec  8A4E0E             mov cl,[bp+0xe]
0266ef  8A7608             mov dh,[bp+0x8]
0266f2  8A560A             mov dl,[bp+0xa]
0266f5  9A8C240000         call 0x0:0x248c
0266fa  8BE5               mov sp,bp
0266fc  5D                 pop bp
0266fd  CA0C00             retf 0xc
