025070  FF8BE58B           dec word [bp+di-0x741b]
025074  56                 push si
025075  088B4606           or [bp+di+0x646],cl
025079  EB00               jmp short 0x507b
02507b  5D                 pop bp
02507c  CB                 retf
02507d  55                 push bp
02507e  8BEC               mov bp,sp
025080  1E                 push ds
025081  B443               mov ah,0x43
025083  8A460A             mov al,[bp+0xa]
025086  8B4E0C             mov cx,[bp+0xc]
025089  C55606             lds dx,[bp+0x6]
02508c  CD21               int 0x21
02508e  1F                 pop ds
02508f  72                 db 0x72
