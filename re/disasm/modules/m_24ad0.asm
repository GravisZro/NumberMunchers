024ad0  3B24               cmp sp,[si]
024ad2  EB00               jmp short 0x4ad4
024ad4  5E                 pop si
024ad5  5D                 pop bp
024ad6  CB                 retf
024ad7  55                 push bp
024ad8  8BEC               mov bp,sp
024ada  1E                 push ds
024adb  B444               mov ah,0x44
024add  8A4608             mov al,[bp+0x8]
024ae0  8B5E06             mov bx,[bp+0x6]
024ae3  8B4E0E             mov cx,[bp+0xe]
024ae6  C5560A             lds dx,[bp+0xa]
024ae9  CD21               int 0x21
024aeb  1F                 pop ds
024aec  720C               jc 0x24afa
024aee  837E0800           cmp word [bp+0x8],byte +0x0
024af2  7504               jnz 0x24af8
024af4  8BC2               mov ax,dx
024af6  EB0A               jmp short 0x4b02
024af8  EB08               jmp short 0x4b02
024afa  50                 push ax
024afb  9A04003B24         call 0x243b:0x4
