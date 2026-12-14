025030  46                 inc si
025031  06                 push es
025032  EB00               jmp short 0x5034
025034  5F                 pop di
025035  5E                 pop si
025036  5D                 pop bp
025037  CB                 retf
025038  55                 push bp
025039  8BEC               mov bp,sp
02503b  56                 push si
02503c  57                 push di
02503d  C47E06             les di,[bp+0x6]
025040  8B4E0A             mov cx,[bp+0xa]
025043  8A460C             mov al,[bp+0xc]
025046  8AE0               mov ah,al
025048  FC                 cld
025049  F7C70100           test di,0x1
02504d  7404               jz 0x25053
02504f  E309               jcxz 0x2505a
025051  AA                 stosb
025052  49                 dec cx
025053  D1E9               shr cx,1
025055  F3AB               rep stosw
025057  7301               jnc 0x2505a
025059  AA                 stosb
02505a  5F                 pop di
02505b  5E                 pop si
02505c  5D                 pop bp
02505d  CB                 retf
02505e  55                 push bp
02505f  8BEC               mov bp,sp
025061  FF760A             push word [bp+0xa]
025064  FF760C             push word [bp+0xc]
025067  FF7608             push word [bp+0x8]
02506a  FF7606             push word [bp+0x6]
02506d  0E                 push cs
02506e  E8                 db 0xe8
02506f  C7                 db 0xc7
