024450  5D                 pop bp
024451  CB                 retf
024452  55                 push bp
024453  8BEC               mov bp,sp
024455  8B4606             mov ax,[bp+0x6]
024458  33D2               xor dx,dx
02445a  52                 push dx
02445b  50                 push ax
02445c  9A03024524         call 0x2445:0x203
024461  8BE5               mov sp,bp
024463  EB00               jmp short 0x4465
024465  5D                 pop bp
024466  CB                 retf
024467  55                 push bp
024468  8BEC               mov bp,sp
02446a  83EC04             sub sp,byte +0x4
02446d  C45E06             les bx,[bp+0x6]
024470  268B570E           mov dx,[es:bx+0xe]
024474  268B470C           mov ax,[es:bx+0xc]
024478  8916EE4C           mov [0x4cee],dx
02447c  A3EC4C             mov [0x4cec],ax
02447f  8B4E08             mov cx,[bp+0x8]
024482  8B5E06             mov bx,[bp+0x6]
024485  9AE7230000         call 0x0:0x23e7
02448a  750E               jnz 0x2449a
02448c  C706EE4C0000       mov word [0x4cee],0x0
024492  C706EC4C0000       mov word [0x4cec],0x0
024498  EB31               jmp short 0x44cb
02449a  C45E06             les bx,[bp+0x6]
02449d  26C45F08           les bx,[es:bx+0x8]
0244a1  8C46FE             mov [bp-0x2],es
0244a4  895EFC             mov [bp-0x4],bx
0244a7  8B56FE             mov dx,[bp-0x2]
0244aa  8B46FC             mov ax,[bp-0x4]
0244ad  C41EEC4C           les bx,[0x4cec]
0244b1  2689570A           mov [es:bx+0xa],dx
0244b5  26894708           mov [es:bx+0x8],ax
0244b9  8B16EE4C           mov dx,[0x4cee]
0244bd  A1EC4C             mov ax,[0x4cec]
0244c0  C45EFC             les bx,[bp-0x4]
0244c3  2689570E           mov [es:bx+0xe],dx
0244c7  2689470C           mov [es:bx+0xc],ax
0244cb  8BE5               mov sp,bp
0244cd  5D                 pop bp
0244ce  CB                 retf
0244cf  55                 push bp
0244d0  8BEC               mov bp,sp
0244d2  83EC04             sub sp,byte +0x4
0244d5  8B560C             mov dx,[bp+0xc]
0244d8  8B460A             mov ax,[bp+0xa]
0244db  C45E06             les bx,[bp+0x6]
0244de  262907             sub [es:bx],ax
0244e1  26195702           sbb [es:bx+0x2],dx
0244e5  C45E06             les bx,[bp+0x6]
0244e8  268B4F02           mov cx,[es:bx+0x2]
0244ec  268B1F             mov bx,[es:bx]
0244ef  8B5608             mov dx,[bp+0x8]
0244f2  8B4606             mov ax,[bp+0x6]
0244f5  9A8C230000         call 0x0:0x238c
0244fa  8956FE             mov [bp-0x2],dx
0244fd  8946FC             mov [bp-0x4],ax
024500  8B560C             mov dx,[bp+0xc]
024503  8B460A             mov ax,[bp+0xa]
024506  050100             add ax,0x1
024509  83D200             adc dx,byte +0x0
02450c  C45EFC             les bx,[bp-0x4]
02450f  26895702           mov [es:bx+0x2],dx
024513  268907             mov [es:bx],ax
024516  8B5608             mov dx,[bp+0x8]
024519  8B4606             mov ax,[bp+0x6]
02451c  C45EFC             les bx,[bp-0x4]
02451f  26895706           mov [es:bx+0x6],dx
024523  26894704           mov [es:bx+0x4],ax
024527  8B4E08             mov cx,[bp+0x8]
02452a  8B5E06             mov bx,[bp+0x6]
02452d  8B16EA4C           mov dx,[0x4cea]
024531  A1E84C             mov ax,[0x4ce8]
024534  9AE7230000         call 0x0:0x23e7
024539  750D               jnz 0x24548
02453b  C45EFC             les bx,[bp-0x4]
02453e  8C06EA4C           mov [0x4cea],es
024542  891EE84C           mov [0x4ce8],bx
024546  EB28               jmp short 0x4570
024548  8B56FE             mov dx,[bp-0x2]
02454b  8B46FC             mov ax,[bp-0x4]
02454e  8B4E0C             mov cx,[bp+0xc]
024551  8B5E0A             mov bx,[bp+0xa]
024554  9A8C230000         call 0x0:0x238c
024559  895608             mov [bp+0x8],dx
02455c  894606             mov [bp+0x6],ax
02455f  8B56FE             mov dx,[bp-0x2]
024562  8B46FC             mov ax,[bp-0x4]
024565  C45E06             les bx,[bp+0x6]
024568  26895706           mov [es:bx+0x6],dx
02456c  26894704           mov [es:bx+0x4],ax
024570  8B56FE             mov dx,[bp-0x2]
024573  8B46FC             mov ax,[bp-0x4]
024576  050800             add ax,0x8
024579  EB00               jmp short 0x457b
02457b  8BE5               mov sp,bp
02457d  5D                 pop bp
02457e  CB                 retf
02457f  55                 push bp
024580  8BEC               mov bp,sp
024582  83EC04             sub sp,byte +0x4
024585  FF7608             push word [bp+0x8]
024588  FF7606             push word [bp+0x6]
02458b  9AD9007624         call 0x2476:0xd9
024590  59                 pop cx
024591  59                 pop cx
024592  8956FE             mov [bp-0x2],dx
024595  8946FC             mov [bp-0x4],ax
024598  837EFEFF           cmp word [bp-0x2],byte -0x1
02459c  750C               jnz 0x245aa
02459e  837EFCFF           cmp word [bp-0x4],byte -0x1
0245a2  7506               jnz 0x245aa
0245a4  33D2               xor dx,dx
0245a6  33C0               xor ax,ax
0245a8  EB3F               jmp short 0x45e9
0245aa  8B16EA4C           mov dx,[0x4cea]
0245ae  A1E84C             mov ax,[0x4ce8]
0245b1  C45EFC             les bx,[bp-0x4]
0245b4  26895706           mov [es:bx+0x6],dx
0245b8  26894704           mov [es:bx+0x4],ax
0245bc  8B5608             mov dx,[bp+0x8]
0245bf  8B4606             mov ax,[bp+0x6]
0245c2  050100             add ax,0x1
0245c5  83D200             adc dx,byte +0x0
0245c8  C45EFC             les bx,[bp-0x4]
0245cb  26895702           mov [es:bx+0x2],dx
0245cf  268907             mov [es:bx],ax
0245d2  C45EFC             les bx,[bp-0x4]
0245d5  8C06EA4C           mov [0x4cea],es
0245d9  891EE84C           mov [0x4ce8],bx
0245dd  8B16EA4C           mov dx,[0x4cea]
0245e1  A1E84C             mov ax,[0x4ce8]
0245e4  050800             add ax,0x8
0245e7  EB00               jmp short 0x45e9
0245e9  8BE5               mov sp,bp
0245eb  5D                 pop bp
0245ec  CB                 retf
0245ed  55                 push bp
0245ee  8BEC               mov bp,sp
0245f0  83EC04             sub sp,byte +0x4
0245f3  FF7608             push word [bp+0x8]
0245f6  FF7606             push word [bp+0x6]
0245f9  9AD9007624         call 0x2476:0xd9
0245fe  59                 pop cx
0245ff  59                 pop cx
024600  8956FE             mov [bp-0x2],dx
024603  8946FC             mov [bp-0x4],ax
024606  837EFEFF           cmp word [bp-0x2],byte -0x1
02460a  750C               jnz 0x24618
02460c  837EFCFF           cmp word [bp-0x4],byte -0x1
024610  7506               jnz 0x24618
024612  33D2               xor dx,dx
024614  33C0               xor ax,ax
024616  EB37               jmp short 0x464f
024618  C45EFC             les bx,[bp-0x4]
02461b  8C06E64C           mov [0x4ce6],es
02461f  891EE44C           mov [0x4ce4],bx
024623  C45EFC             les bx,[bp-0x4]
024626  8C06EA4C           mov [0x4cea],es
02462a  891EE84C           mov [0x4ce8],bx
02462e  8B5608             mov dx,[bp+0x8]
024631  8B4606             mov ax,[bp+0x6]
024634  050100             add ax,0x1
024637  83D200             adc dx,byte +0x0
02463a  C45EFC             les bx,[bp-0x4]
02463d  26895702           mov [es:bx+0x2],dx
024641  268907             mov [es:bx],ax
024644  8B56FE             mov dx,[bp-0x2]
024647  8B46FC             mov ax,[bp-0x4]
02464a  050800             add ax,0x8
02464d  EB00               jmp short 0x464f
02464f  8BE5               mov sp,bp
024651  5D                 pop bp
024652  CB                 retf
024653  55                 push bp
024654  8BEC               mov bp,sp
024656  83EC04             sub sp,byte +0x4
024659  8B4606             mov ax,[bp+0x6]
02465c  0B4608             or ax,[bp+0x8]
02465f  7507               jnz 0x24668
024661  33D2               xor dx,dx
024663  33C0               xor ax,ax
024665  E9F600             jmp 0x2475e
024668  8B5608             mov dx,[bp+0x8]
02466b  8B4606             mov ax,[bp+0x6]
02466e  051700             add ax,0x17
024671  83D200             adc dx,byte +0x0
024674  25F0FF             and ax,0xfff0
024677  81E2FFFF           and dx,0xffff
02467b  895608             mov [bp+0x8],dx
02467e  894606             mov [bp+0x6],ax
024681  33C9               xor cx,cx
024683  33DB               xor bx,bx
024685  8B16E64C           mov dx,[0x4ce6]
024689  A1E44C             mov ax,[0x4ce4]
02468c  9AE7230000         call 0x0:0x23e7
024691  750F               jnz 0x246a2
024693  FF7608             push word [bp+0x8]
024696  FF7606             push word [bp+0x6]
024699  0E                 push cs
02469a  E850FF             call 0x245ed
02469d  59                 pop cx
02469e  59                 pop cx
02469f  E9BC00             jmp 0x2475e
0246a2  8B16EE4C           mov dx,[0x4cee]
0246a6  A1EC4C             mov ax,[0x4cec]
0246a9  8956FE             mov [bp-0x2],dx
0246ac  8946FC             mov [bp-0x4],ax
0246af  33C9               xor cx,cx
0246b1  33DB               xor bx,bx
0246b3  9AE7230000         call 0x0:0x23e7
0246b8  7503               jnz 0x246bd
0246ba  E99300             jmp 0x24750
0246bd  C45EFC             les bx,[bp-0x4]
0246c0  268B5702           mov dx,[es:bx+0x2]
0246c4  268B07             mov ax,[es:bx]
0246c7  8B4E08             mov cx,[bp+0x8]
0246ca  8B5E06             mov bx,[bp+0x6]
0246cd  83C330             add bx,byte +0x30
0246d0  83D100             adc cx,byte +0x0
0246d3  3BD1               cmp dx,cx
0246d5  721B               jc 0x246f2
0246d7  7504               jnz 0x246dd
0246d9  3BC3               cmp ax,bx
0246db  7215               jc 0x246f2
0246dd  FF7608             push word [bp+0x8]
0246e0  FF7606             push word [bp+0x6]
0246e3  FF76FE             push word [bp-0x2]
0246e6  FF76FC             push word [bp-0x4]
0246e9  0E                 push cs
0246ea  E8E2FD             call 0x244cf
0246ed  83C408             add sp,byte +0x8
0246f0  EB6C               jmp short 0x475e
0246f2  C45EFC             les bx,[bp-0x4]
0246f5  268B5702           mov dx,[es:bx+0x2]
0246f9  268B07             mov ax,[es:bx]
0246fc  3B5608             cmp dx,[bp+0x8]
0246ff  722A               jc 0x2472b
024701  7505               jnz 0x24708
024703  3B4606             cmp ax,[bp+0x6]
024706  7223               jc 0x2472b
024708  FF76FE             push word [bp-0x2]
02470b  FF76FC             push word [bp-0x4]
02470e  0E                 push cs
02470f  E855FD             call 0x24467
024712  59                 pop cx
024713  59                 pop cx
024714  C45EFC             les bx,[bp-0x4]
024717  26830701           add word [es:bx],byte +0x1
02471b  2683570200         adc word [es:bx+0x2],byte +0x0
024720  8B56FE             mov dx,[bp-0x2]
024723  8B46FC             mov ax,[bp-0x4]
024726  050800             add ax,0x8
024729  EB33               jmp short 0x475e
02472b  C45EFC             les bx,[bp-0x4]
02472e  26C45F0C           les bx,[es:bx+0xc]
024732  8C46FE             mov [bp-0x2],es
024735  895EFC             mov [bp-0x4],bx
024738  8B0EEE4C           mov cx,[0x4cee]
02473c  8B1EEC4C           mov bx,[0x4cec]
024740  8B56FE             mov dx,[bp-0x2]
024743  8B46FC             mov ax,[bp-0x4]
024746  9AE7230000         call 0x0:0x23e7
02474b  7403               jz 0x24750
02474d  E96DFF             jmp 0x246bd
024750  FF7608             push word [bp+0x8]
024753  FF7606             push word [bp+0x6]
024756  0E                 push cs
024757  E825FE             call 0x2457f
02475a  59                 pop cx
02475b  59                 pop cx
02475c  EB00               jmp short 0x475e
02475e  8BE5               mov sp,bp
