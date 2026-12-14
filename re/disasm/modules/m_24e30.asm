024e30  CB                 retf
024e31  55                 push bp
024e32  8BEC               mov bp,sp
024e34  8B5E06             mov bx,[bp+0x6]
024e37  D1E3               shl bx,1
024e39  81A7844FFFFD       and word [bx+0x4f84],0xfdff
024e3f  B442               mov ah,0x42
024e41  8A460C             mov al,[bp+0xc]
024e44  8B5E06             mov bx,[bp+0x6]
024e47  8B4E0A             mov cx,[bp+0xa]
024e4a  8B5608             mov dx,[bp+0x8]
024e4d  CD21               int 0x21
024e4f  72                 db 0x72
