026520  00F0               add al,dh
026522  25EB00             and ax,0xeb
026525  5D                 pop bp
026526  CB                 retf
026527  55                 push bp
026528  8BEC               mov bp,sp
02652a  8B4606             mov ax,[bp+0x6]
02652d  33D2               xor dx,dx
02652f  89167850           mov [0x5078],dx
026533  A37650             mov [0x5076],ax
026536  5D                 pop bp
026537  CB                 retf
026538  8B167850           mov dx,[0x5078]
02653c  A17650             mov ax,[0x5076]
02653f  B95A01             mov cx,0x15a
026542  BB354E             mov bx,0x4e35
026545  9A08240000         call 0x0:0x2408
02654a  050100             add ax,0x1
02654d  83D200             adc dx,byte +0x0
026550  89167850           mov [0x5078],dx
026554  A37650             mov [0x5076],ax
026557  A17850             mov ax,[0x5078]
02655a  25FF7F             and ax,0x7fff
02655d  EB00               jmp short 0x655f
02655f  CB                 retf
