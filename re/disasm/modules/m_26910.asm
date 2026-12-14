026910  8B5402             mov dx,[si+0x2]
026913  CD21               int 0x21
026915  5E                 pop si
026916  5D                 pop bp
026917  CB                 retf
026918  55                 push bp
026919  8BEC               mov bp,sp
02691b  56                 push si
02691c  57                 push di
02691d  B80157             mov ax,0x5701
026920  8B5E06             mov bx,[bp+0x6]
026923  C47E08             les di,[bp+0x8]
026926  268B0D             mov cx,[es:di]
026929  268B5502           mov dx,[es:di+0x2]
02692d  CD21               int 0x21
02692f  7204               jc 0x26935
026931  33C0               xor ax,ax
026933  EB08               jmp short 0x693d
026935  50                 push ax
026936  9A04003B24         call 0x243b:0x4
02693b  EB00               jmp short 0x693d
02693d  5F                 pop di
02693e  5E                 pop si
02693f  5D                 pop bp
