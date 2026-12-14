026330  5D                 pop bp
026331  CB                 retf
026332  55                 push bp
026333  8BEC               mov bp,sp
026335  56                 push si
026336  57                 push di
026337  FF7606             push word [bp+0x6]
02633a  FF7608             push word [bp+0x8]
02633d  FF760A             push word [bp+0xa]
026340  FF760C             push word [bp+0xc]
026343  9A87017026         call 0x2670:0x187
026348  0BC0               or ax,ax
02634a  7504               jnz 0x26350
02634c  33C0               xor ax,ax
02634e  EB35               jmp short 0x6385
026350  8B7E0A             mov di,[bp+0xa]
026353  2B7E06             sub di,[bp+0x6]
026356  47                 inc di
026357  8B7608             mov si,[bp+0x8]
02635a  EB1F               jmp short 0x637b
02635c  FF7610             push word [bp+0x10]
02635f  FF760E             push word [bp+0xe]
026362  FF7606             push word [bp+0x6]
026365  56                 push si
026366  9A07002427         call 0x2724:0x7
02636b  52                 push dx
02636c  50                 push ax
02636d  57                 push di
02636e  9A4A017026         call 0x2670:0x14a
026373  8BC7               mov ax,di
026375  D1E0               shl ax,1
026377  01460E             add [bp+0xe],ax
02637a  46                 inc si
02637b  3B760C             cmp si,[bp+0xc]
02637e  7EDC               jng 0x2635c
026380  B80100             mov ax,0x1
026383  EB00               jmp short 0x6385
026385  5F                 pop di
026386  5E                 pop si
026387  5D                 pop bp
026388  CB                 retf
026389  55                 push bp
02638a  8BEC               mov bp,sp
02638c  56                 push si
02638d  57                 push di
02638e  8B7E0A             mov di,[bp+0xa]
026391  2B7E06             sub di,[bp+0x6]
026394  47                 inc di
026395  8B7608             mov si,[bp+0x8]
026398  EB1F               jmp short 0x63b9
02639a  FF7606             push word [bp+0x6]
02639d  56                 push si
02639e  9A07002427         call 0x2724:0x7
0263a3  52                 push dx
0263a4  50                 push ax
0263a5  FF7610             push word [bp+0x10]
0263a8  FF760E             push word [bp+0xe]
0263ab  57                 push di
0263ac  9A4A017026         call 0x2670:0x14a
0263b1  8BC7               mov ax,di
0263b3  D1E0               shl ax,1
0263b5  01460E             add [bp+0xe],ax
0263b8  46                 inc si
0263b9  3B760C             cmp si,[bp+0xc]
0263bc  7EDC               jng 0x2639a
0263be  B8                 db 0xb8
0263bf  01                 db 0x01
