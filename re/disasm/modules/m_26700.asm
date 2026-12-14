026700  55                 push bp
026701  8BEC               mov bp,sp
026703  83EC02             sub sp,byte +0x2
026706  56                 push si
026707  8B7604             mov si,[bp+0x4]
02670a  D1EE               shr si,1
02670c  8BC6               mov ax,si
02670e  8A166450           mov dl,[0x5064]
026712  B600               mov dh,0x0
026714  8BDA               mov bx,dx
026716  33D2               xor dx,dx
026718  F7F3               div bx
02671a  8846FE             mov [bp-0x2],al
02671d  8A46FE             mov al,[bp-0x2]
026720  B400               mov ah,0x0
026722  8A166450           mov dl,[0x5064]
026726  B600               mov dh,0x0
026728  F7E2               mul dx
02672a  8BD6               mov dx,si
02672c  2AD0               sub dl,al
02672e  8856FF             mov [bp-0x1],dl
026731  8A66FE             mov ah,[bp-0x2]
026734  8A46FF             mov al,[bp-0x1]
026737  EB00               jmp short 0x6739
026739  5E                 pop si
02673a  8BE5               mov sp,bp
02673c  5D                 pop bp
02673d  C20400             ret 0x4
026740  55                 push bp
026741  8BEC               mov bp,sp
026743  C45E08             les bx,[bp+0x8]
026746  268B17             mov dx,[es:bx]
026749  C45E04             les bx,[bp+0x4]
02674c  263B17             cmp dx,[es:bx]
02674f  740F               jz 0x26760
026751  B700               mov bh,0x0
026753  B402               mov ah,0x2
026755  9A8C240000         call 0x0:0x248c
02675a  C45E04             les bx,[bp+0x4]
02675d  268917             mov [es:bx],dx
026760  FEC2               inc dl
026762  8AC2               mov al,dl
026764  3A066450           cmp al,[0x5064]
026768  7204               jc 0x2676e
02676a  FEC6               inc dh
02676c  B200               mov dl,0x0
02676e  C45E08             les bx,[bp+0x8]
026771  268917             mov [es:bx],dx
026774  5D                 pop bp
026775  C20800             ret 0x8
026778  55                 push bp
026779  8BEC               mov bp,sp
02677b  83EC0A             sub sp,byte +0xa
02677e  56                 push si
02677f  57                 push di
026780  9A09002E27         call 0x272e:0x9
026785  8BF8               mov di,ax
026787  8BC7               mov ax,di
026789  8946FA             mov [bp-0x6],ax
02678c  8B460C             mov ax,[bp+0xc]
02678f  3B066950           cmp ax,[0x5069]
026793  7505               jnz 0x2679a
026795  B80100             mov ax,0x1
026798  EB02               jmp short 0x679c
02679a  33C0               xor ax,ax
02679c  8946FC             mov [bp-0x4],ax
02679f  0BC0               or ax,ax
0267a1  740C               jz 0x267af
0267a3  FF760C             push word [bp+0xc]
0267a6  FF760A             push word [bp+0xa]
0267a9  E854FF             call 0x26700
0267ac  8946F6             mov [bp-0xa],ax
0267af  8B4608             mov ax,[bp+0x8]
0267b2  3B066950           cmp ax,[0x5069]
0267b6  7505               jnz 0x267bd
0267b8  B80100             mov ax,0x1
0267bb  EB02               jmp short 0x67bf
0267bd  33C0               xor ax,ax
0267bf  8946FE             mov [bp-0x2],ax
0267c2  0BC0               or ax,ax
0267c4  740C               jz 0x267d2
0267c6  FF7608             push word [bp+0x8]
0267c9  FF7606             push word [bp+0x6]
0267cc  E831FF             call 0x26700
0267cf  8946F8             mov [bp-0x8],ax
0267d2  EB59               jmp short 0x682d
0267d4  837EFE00           cmp word [bp-0x2],byte +0x0
0267d8  741A               jz 0x267f4
0267da  16                 push ss
0267db  8D46F8             lea ax,[bp-0x8]
0267de  50                 push ax
0267df  16                 push ss
0267e0  8D46FA             lea ax,[bp-0x6]
0267e3  50                 push ax
0267e4  E859FF             call 0x26740
0267e7  B700               mov bh,0x0
0267e9  B408               mov ah,0x8
0267eb  9A8C240000         call 0x0:0x248c
0267f0  8BF0               mov si,ax
0267f2  EB0A               jmp short 0x67fe
0267f4  C45E06             les bx,[bp+0x6]
0267f7  268B37             mov si,[es:bx]
0267fa  83460602           add word [bp+0x6],byte +0x2
0267fe  837EFC00           cmp word [bp-0x4],byte +0x0
026802  741F               jz 0x26823
026804  16                 push ss
026805  8D46F6             lea ax,[bp-0xa]
026808  50                 push ax
026809  16                 push ss
02680a  8D46FA             lea ax,[bp-0x6]
02680d  50                 push ax
02680e  E82FFF             call 0x26740
026811  8BC6               mov ax,si
026813  8ADC               mov bl,ah
026815  B90100             mov cx,0x1
026818  B700               mov bh,0x0
02681a  B409               mov ah,0x9
02681c  9A8C240000         call 0x0:0x248c
026821  EB0A               jmp short 0x682d
026823  C45E0A             les bx,[bp+0xa]
026826  268937             mov [es:bx],si
026829  83460A02           add word [bp+0xa],byte +0x2
02682d  8B4604             mov ax,[bp+0x4]
026830  FF4E04             dec word [bp+0x4]
026833  0BC0               or ax,ax
026835  759D               jnz 0x267d4
026837  8BD7               mov dx,di
026839  B700               mov bh,0x0
02683b  B402               mov ah,0x2
02683d  9A8C240000         call 0x0:0x248c
026842  5F                 pop di
026843  5E                 pop si
026844  8BE5               mov sp,bp
026846  5D                 pop bp
026847  C20A00             ret 0xa
02684a  55                 push bp
02684b  8BEC               mov bp,sp
02684d  803E655000         cmp byte [0x5065],0x0
026852  751D               jnz 0x26871
026854  833E6B5000         cmp word [0x506b],byte +0x0
026859  7416               jz 0x26871
02685b  FF760E             push word [bp+0xe]
02685e  FF760C             push word [bp+0xc]
026861  FF760A             push word [bp+0xa]
026864  FF7608             push word [bp+0x8]
026867  FF7606             push word [bp+0x6]
02686a  9A2C002427         call 0x2724:0x2c
02686f  EB12               jmp short 0x6883
026871  FF760E             push word [bp+0xe]
026874  FF760C             push word [bp+0xc]
026877  FF760A             push word [bp+0xa]
02687a  FF7608             push word [bp+0x8]
02687d  FF7606             push word [bp+0x6]
026880  E8F5FE             call 0x26778
026883  5D                 pop bp
026884  CA0A00             retf 0xa
026887  55                 push bp
026888  8BEC               mov bp,sp
02688a  A06450             mov al,[0x5064]
02688d  B400               mov ah,0x0
02688f  8BC8               mov cx,ax
026891  A06350             mov al,[0x5063]
026894  B400               mov ah,0x0
026896  8BD0               mov dx,ax
026898  8B460C             mov ax,[bp+0xc]
02689b  3BC1               cmp ax,cx
02689d  772A               ja 0x268c9
02689f  8B4608             mov ax,[bp+0x8]
0268a2  3BC1               cmp ax,cx
0268a4  7723               ja 0x268c9
0268a6  8B460C             mov ax,[bp+0xc]
0268a9  3B4608             cmp ax,[bp+0x8]
0268ac  7F1B               jg 0x268c9
0268ae  8B460A             mov ax,[bp+0xa]
0268b1  3BC2               cmp ax,dx
0268b3  7714               ja 0x268c9
0268b5  8B4606             mov ax,[bp+0x6]
0268b8  3BC2               cmp ax,dx
0268ba  770D               ja 0x268c9
0268bc  8B460A             mov ax,[bp+0xa]
0268bf  3B4606             cmp ax,[bp+0x6]
0268c2  7F05               jg 0x268c9
0268c4  B80100             mov ax,0x1
0268c7  EB02               jmp short 0x68cb
0268c9  33C0               xor ax,ax
0268cb  EB00               jmp short 0x68cd
0268cd  5D                 pop bp
0268ce  CA                 db 0xca
0268cf  08                 db 0x08
