026940  CB                 retf
026941  55                 push bp
026942  8BEC               mov bp,sp
026944  8B5E06             mov bx,[bp+0x6]
026947  B8DD34             mov ax,0x34dd
02694a  BA1200             mov dx,0x12
02694d  3BD3               cmp dx,bx
02694f  731A               jnc 0x2696b
026951  F7F3               div bx
026953  8BD8               mov bx,ax
026955  E461               in al,0x61
026957  A803               test al,0x3
026959  7508               jnz 0x26963
02695b  0C03               or al,0x3
02695d  E661               out 0x61,al
02695f  B0B6               mov al,0xb6
026961  E643               out 0x43,al
026963  8AC3               mov al,bl
026965  E642               out 0x42,al
026967  8AC7               mov al,bh
026969  E642               out 0x42,al
02696b  5D                 pop bp
02696c  CB                 retf
02696d  E461               in al,0x61
02696f  24                 db 0x24
