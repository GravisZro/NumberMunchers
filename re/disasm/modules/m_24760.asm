024760  5D                 pop bp
024761  CB                 retf
024762  55                 push bp
024763  8BEC               mov bp,sp
024765  56                 push si
024766  57                 push di
024767  8B7606             mov si,[bp+0x6]
02476a  46                 inc si
02476b  2B367B00           sub si,[0x7b]
02476f  8BC6               mov ax,si
024771  053F00             add ax,0x3f
024774  B106               mov cl,0x6
024776  D3E8               shr ax,cl
024778  8BF0               mov si,ax
02477a  3B36F04C           cmp si,[0x4cf0]
02477e  7510               jnz 0x24790
024780  C45E04             les bx,[bp+0x4]
024783  8C068D00           mov [0x8d],es
024787  891E8B00           mov [0x8b],bx
02478b  B80100             mov ax,0x1
02478e  EB5C               jmp short 0x47ec
024790  B106               mov cl,0x6
024792  D3E6               shl si,cl
024794  8B3E9100           mov di,[0x91]
024798  8BC6               mov ax,si
02479a  03067B00           add ax,[0x7b]
02479e  3BC7               cmp ax,di
0247a0  7606               jna 0x247a8
0247a2  8BF7               mov si,di
0247a4  2B367B00           sub si,[0x7b]
0247a8  56                 push si
0247a9  FF367B00           push word [0x7b]
0247ad  9A0A008C24         call 0x248c:0xa
0247b2  59                 pop cx
0247b3  59                 pop cx
0247b4  8BF8               mov di,ax
0247b6  83FFFF             cmp di,byte -0x1
0247b9  751B               jnz 0x247d6
0247bb  8BC6               mov ax,si
0247bd  B106               mov cl,0x6
0247bf  D3E8               shr ax,cl
0247c1  A3F04C             mov [0x4cf0],ax
0247c4  C45E04             les bx,[bp+0x4]
0247c7  8C068D00           mov [0x8d],es
0247cb  891E8B00           mov [0x8b],bx
0247cf  B80100             mov ax,0x1
0247d2  EB18               jmp short 0x47ec
0247d4  EB16               jmp short 0x47ec
0247d6  A17B00             mov ax,[0x7b]
0247d9  03C7               add ax,di
0247db  33D2               xor dx,dx
0247dd  8BD0               mov dx,ax
0247df  33C0               xor ax,ax
0247e1  89169100           mov [0x91],dx
0247e5  A38F00             mov [0x8f],ax
0247e8  33C0               xor ax,ax
0247ea  EB00               jmp short 0x47ec
0247ec  5F                 pop di
0247ed  5E                 pop si
0247ee  5D                 pop bp
0247ef  C20400             ret 0x4
0247f2  55                 push bp
0247f3  8BEC               mov bp,sp
0247f5  8B0E8900           mov cx,[0x89]
0247f9  8B1E8700           mov bx,[0x87]
0247fd  8B5608             mov dx,[bp+0x8]
024800  8B4606             mov ax,[bp+0x6]
024803  9AE7230000         call 0x0:0x23e7
024808  7222               jc 0x2482c
02480a  8B0E9100           mov cx,[0x91]
02480e  8B1E8F00           mov bx,[0x8f]
024812  8B5608             mov dx,[bp+0x8]
024815  8B4606             mov ax,[bp+0x6]
024818  9AE7230000         call 0x0:0x23e7
02481d  770D               ja 0x2482c
02481f  FF7608             push word [bp+0x8]
024822  FF7606             push word [bp+0x6]
024825  E83AFF             call 0x24762
024828  0BC0               or ax,ax
02482a  7507               jnz 0x24833
02482c  B8FFFF             mov ax,0xffff
02482f  EB06               jmp short 0x4837
024831  EB04               jmp short 0x4837
024833  33C0               xor ax,ax
024835  EB00               jmp short 0x4837
024837  5D                 pop bp
024838  CB                 retf
024839  55                 push bp
02483a  8BEC               mov bp,sp
02483c  83EC08             sub sp,byte +0x8
02483f  837E0810           cmp word [bp+0x8],byte +0x10
024843  7C10               jl 0x24855
024845  7F06               jg 0x2484d
024847  837E0600           cmp word [bp+0x6],byte +0x0
02484b  7608               jna 0x24855
02484d  BAFFFF             mov dx,0xffff
024850  B8FFFF             mov ax,0xffff
024853  EB71               jmp short 0x48c6
024855  8B168D00           mov dx,[0x8d]
024859  A18B00             mov ax,[0x8b]
02485c  8B4E08             mov cx,[bp+0x8]
02485f  8B5E06             mov bx,[bp+0x6]
024862  9A8C230000         call 0x0:0x238c
024867  8956FA             mov [bp-0x6],dx
02486a  8946F8             mov [bp-0x8],ax
02486d  8B0E8900           mov cx,[0x89]
024871  8B1E8700           mov bx,[0x87]
024875  8B56FA             mov dx,[bp-0x6]
024878  8B46F8             mov ax,[bp-0x8]
02487b  9AE7230000         call 0x0:0x23e7
024880  7215               jc 0x24897
024882  8B0E9100           mov cx,[0x91]
024886  8B1E8F00           mov bx,[0x8f]
02488a  8B56FA             mov dx,[bp-0x6]
02488d  8B46F8             mov ax,[bp-0x8]
024890  9AE7230000         call 0x0:0x23e7
024895  7608               jna 0x2489f
024897  BAFFFF             mov dx,0xffff
02489a  B8FFFF             mov ax,0xffff
02489d  EB27               jmp short 0x48c6
02489f  C41E8B00           les bx,[0x8b]
0248a3  8C46FE             mov [bp-0x2],es
0248a6  895EFC             mov [bp-0x4],bx
0248a9  FF76FA             push word [bp-0x6]
0248ac  FF76F8             push word [bp-0x8]
0248af  E8B0FE             call 0x24762
0248b2  0BC0               or ax,ax
0248b4  7508               jnz 0x248be
0248b6  BAFFFF             mov dx,0xffff
0248b9  B8FFFF             mov ax,0xffff
0248bc  EB08               jmp short 0x48c6
0248be  8B                 db 0x8b
0248bf  56                 push si
