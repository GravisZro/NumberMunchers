010cf0  260BC0             es or ax,ax
010cf3  74E6               jz 0x20cdb
010cf5  8BE5               mov sp,bp
010cf7  5D                 pop bp
010cf8  CB                 retf
010cf9  55                 push bp
010cfa  8BEC               mov bp,sp
010cfc  C45E06             les bx,[bp+0x6]
010cff  26FF7704           push word [es:bx+0x4]
010d03  C45E06             les bx,[bp+0x6]
010d06  26FF7706           push word [es:bx+0x6]
010d0a  C45E06             les bx,[bp+0x6]
010d0d  26FF37             push word [es:bx]
010d10  C45E06             les bx,[bp+0x6]
010d13  26FF7702           push word [es:bx+0x2]
010d17  9A4B007E0A         call 0xa7e:0x4b
010d1c  8BE5               mov sp,bp
010d1e  5D                 pop bp
010d1f  CB                 retf
