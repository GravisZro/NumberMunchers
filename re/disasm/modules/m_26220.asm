026220  00EB               add bl,ch
026222  D907               fld dword [bx]
026224  5A                 pop dx
026225  59                 pop cx
026226  5B                 pop bx
026227  C3                 ret
026228  B80033             mov ax,0x3300
02622b  CD21               int 0x21
02622d  8AC2               mov al,dl
02622f  B400               mov ah,0x0
026231  EB00               jmp short 0x6233
026233  CB                 retf
026234  55                 push bp
026235  8BEC               mov bp,sp
026237  B80133             mov ax,0x3301
02623a  8A5606             mov dl,[bp+0x6]
02623d  CD21               int 0x21
02623f  8A                 db 0x8a
