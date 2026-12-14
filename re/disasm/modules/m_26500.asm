026500  C7                 db 0xc7
026501  75C9               jnz 0x364cc
026503  B80100             mov ax,0x1
026506  EB00               jmp short 0x6508
026508  5F                 pop di
026509  5E                 pop si
02650a  8BE5               mov sp,bp
02650c  5D                 pop bp
02650d  CB                 retf
02650e  55                 push bp
02650f  8BEC               mov bp,sp
026511  16                 push ss
026512  8D4606             lea ax,[bp+0x6]
026515  50                 push ax
026516  B80100             mov ax,0x1
026519  50                 push ax
02651a  33C0               xor ax,ax
02651c  50                 push ax
02651d  50                 push ax
02651e  9A                 db 0x9a
02651f  01                 db 0x01
