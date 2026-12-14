026ad0  2BC3               sub ax,bx
026ad2  8EDA               mov ds,dx
026ad4  EB00               jmp short 0x6ad6
026ad6  5F                 pop di
026ad7  5E                 pop si
026ad8  5D                 pop bp
026ad9  CB                 retf
026ada  55                 push bp
026adb  8BEC               mov bp,sp
026add  56                 push si
026ade  FC                 cld
026adf  1E                 push ds
026ae0  C57606             lds si,[bp+0x6]
026ae3  8BD6               mov dx,si
026ae5  EB0B               jmp short 0x6af2
026ae7  2C41               sub al,0x41
026ae9  3C19               cmp al,0x19
026aeb  7705               ja 0x26af2
026aed  0461               add al,0x61
026aef  88                 db 0x88
