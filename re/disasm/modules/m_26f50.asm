026f50  0A268847           or ah,[0x4788]
026f54  025DCB             add bl,[di-0x35]
026f57  55                 push bp
026f58  8BEC               mov bp,sp
026f5a  837E06FF           cmp word [bp+0x6],byte -0x1
026f5e  7505               jnz 0x26f65
026f60  B8FFFF             mov ax,0xffff
026f63  EB21               jmp short 0x6f86
026f65  8A4606             mov al,[bp+0x6]
026f68  B400               mov ah,0x0
026f6a  8BD8               mov bx,ax
026f6c  F687F34C08         test byte [bx+0x4cf3],0x8
026f71  740C               jz 0x26f7f
026f73  8A4606             mov al,[bp+0x6]
026f76  B400               mov ah,0x0
026f78  05E0FF             add ax,0xffe0
026f7b  EB09               jmp short 0x6f86
026f7d  EB07               jmp short 0x6f86
026f7f  8A                 db 0x8a
