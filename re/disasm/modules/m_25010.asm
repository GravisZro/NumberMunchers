025010  5D                 pop bp
025011  CB                 retf
025012  55                 push bp
025013  8BEC               mov bp,sp
025015  56                 push si
025016  57                 push di
025017  8CDA               mov dx,ds
025019  C47E06             les di,[bp+0x6]
02501c  C5760A             lds si,[bp+0xa]
02501f  8B4E0E             mov cx,[bp+0xe]
025022  D1E9               shr cx,1
025024  FC                 cld
025025  F3A5               rep movsw
025027  7301               jnc 0x2502a
025029  A4                 movsb
02502a  8EDA               mov ds,dx
02502c  8B5608             mov dx,[bp+0x8]
02502f  8B                 db 0x8b
