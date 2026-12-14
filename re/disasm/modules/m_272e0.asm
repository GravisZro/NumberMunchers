0272e0  005F5E             add [bx+0x5e],bl
0272e3  8BE5               mov sp,bp
0272e5  5D                 pop bp
0272e6  CA0A00             retf 0xa
0272e9  B403               mov ah,0x3
0272eb  B700               mov bh,0x0
0272ed  9A8C240000         call 0x0:0x248c
0272f2  8BC2               mov ax,dx
0272f4  EB00               jmp short 0x72f6
0272f6  CB                 retf
0272f7  0E                 push cs
0272f8  E8EEFF             call 0x272e9
0272fb  B400               mov ah,0x0
0272fd  8A165C50           mov dl,[0x505c]
027301  B600               mov dh,0x0
027303  2BC2               sub ax,dx
027305  40                 inc ax
027306  EB00               jmp short 0x7308
027308  CB                 retf
027309  0E                 push cs
02730a  E8DCFF             call 0x272e9
02730d  B108               mov cl,0x8
02730f  D3E8               shr ax,cl
027311  B400               mov ah,0x0
027313  8A165D50           mov dl,[0x505d]
027317  B600               mov dh,0x0
027319  2BC2               sub ax,dx
02731b  40                 inc ax
02731c  EB00               jmp short 0x731e
02731e  CB                 retf
02731f  56                 push si
027320  BE0200             mov si,0x2
027323  EB08               jmp short 0x732d
027325  56                 push si
027326  9A0400B024         call 0x24b0:0x4
02732b  59                 pop cx
02732c  46                 inc si
02732d  83FE14             cmp si,byte +0x14
027330  7CF3               jl 0x27325
027332  5E                 pop si
027333  CB                 retf
027334  0000               add [bx+si],al
027336  0000               add [bx+si],al
027338  0000               add [bx+si],al
02733a  0000               add [bx+si],al
02733c  0000               add [bx+si],al
02733e  0000               add [bx+si],al
