026300  C0EB08             shr bl,byte 0x8
026303  50                 push ax
026304  9A04003B24         call 0x243b:0x4
026309  EB00               jmp short 0x630b
02630b  5F                 pop di
02630c  5E                 pop si
02630d  5D                 pop bp
02630e  CB                 retf
02630f  55                 push bp
026310  8BEC               mov bp,sp
026312  B435               mov ah,0x35
026314  8A4606             mov al,[bp+0x6]
026317  CD21               int 0x21
026319  8BC3               mov ax,bx
02631b  8CC2               mov dx,es
02631d  EB00               jmp short 0x631f
02631f  5D                 pop bp
026320  CB                 retf
026321  55                 push bp
026322  8BEC               mov bp,sp
026324  B425               mov ah,0x25
026326  8A4606             mov al,[bp+0x6]
026329  1E                 push ds
02632a  C55608             lds dx,[bp+0x8]
02632d  CD21               int 0x21
02632f  1F                 pop ds
