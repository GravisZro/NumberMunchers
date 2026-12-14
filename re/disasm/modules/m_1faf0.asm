01faf0  00C7               add bh,al
01faf2  47                 inc di
01faf3  26081F             or [es:bx],bl
01faf6  C606604001         mov byte [0x4060],0x1
01fafb  CB                 retf
01fafc  55                 push bp
01fafd  8BEC               mov bp,sp
01faff  83EC02             sub sp,byte +0x2
01fb02  1E                 push ds
01fb03  06                 push es
01fb04  56                 push si
01fb05  57                 push di
01fb06  B83427             mov ax,0x2734
01fb09  8ED8               mov ds,ax
01fb0b  8B4606             mov ax,[bp+0x6]
01fb0e  3D0000             cmp ax,0x0
01fb11  7205               jc 0x1fb18
01fb13  3D0900             cmp ax,0x9
01fb16  7607               jna 0x1fb1f
01fb18  C746FE18FC         mov word [bp-0x2],0xfc18
01fb1d  EB17               jmp short 0xfb36
01fb1f  A33849             mov [0x4938],ax
01fb22  3D0900             cmp ax,0x9
01fb25  750A               jnz 0x1fb31
01fb27  B400               mov ah,0x0
01fb29  CD1A               int 0x1a
01fb2b  52                 push dx
01fb2c  9A0200E720         call 0x20e7:0x2
01fb31  C746FE0000         mov word [bp-0x2],0x0
01fb36  8B46FE             mov ax,[bp-0x2]
01fb39  5F                 pop di
01fb3a  5E                 pop si
01fb3b  07                 pop es
01fb3c  1F                 pop ds
01fb3d  8BE5               mov sp,bp
01fb3f  5D                 pop bp
01fb40  CA0200             retf 0x2
01fb43  55                 push bp
01fb44  8BEC               mov bp,sp
01fb46  83EC02             sub sp,byte +0x2
01fb49  1E                 push ds
01fb4a  06                 push es
01fb4b  56                 push si
01fb4c  57                 push di
01fb4d  B83427             mov ax,0x2734
01fb50  8ED8               mov ds,ax
01fb52  A13849             mov ax,[0x4938]
01fb55  8946FE             mov [bp-0x2],ax
01fb58  3D0000             cmp ax,0x0
01fb5b  7C05               jl 0x1fb62
01fb5d  3D0900             cmp ax,0x9
01fb60  7E05               jng 0x1fb67
01fb62  C746FE18FC         mov word [bp-0x2],0xfc18
01fb67  8B46FE             mov ax,[bp-0x2]
01fb6a  5F                 pop di
01fb6b  5E                 pop si
01fb6c  07                 pop es
01fb6d  1F                 pop ds
01fb6e  8BE5               mov sp,bp
01fb70  5D                 pop bp
01fb71  CB                 retf
01fb72  55                 push bp
01fb73  8BEC               mov bp,sp
01fb75  83EC02             sub sp,byte +0x2
01fb78  1E                 push ds
01fb79  06                 push es
01fb7a  56                 push si
01fb7b  57                 push di
01fb7c  B83427             mov ax,0x2734
01fb7f  8ED8               mov ds,ax
01fb81  8B4606             mov ax,[bp+0x6]
01fb84  3D0100             cmp ax,0x1
01fb87  7205               jc 0x1fb8e
01fb89  3D4000             cmp ax,0x40
01fb8c  7607               jna 0x1fb95
01fb8e  C746FE17FC         mov word [bp-0x2],0xfc17
01fb93  EB08               jmp short 0xfb9d
01fb95  A33A49             mov [0x493a],ax
01fb98  C746FE0000         mov word [bp-0x2],0x0
01fb9d  8B46FE             mov ax,[bp-0x2]
01fba0  5F                 pop di
01fba1  5E                 pop si
01fba2  07                 pop es
01fba3  1F                 pop ds
01fba4  8BE5               mov sp,bp
01fba6  5D                 pop bp
01fba7  CA0200             retf 0x2
01fbaa  55                 push bp
01fbab  8BEC               mov bp,sp
01fbad  83EC02             sub sp,byte +0x2
01fbb0  1E                 push ds
01fbb1  06                 push es
01fbb2  56                 push si
01fbb3  57                 push di
01fbb4  B83427             mov ax,0x2734
01fbb7  8ED8               mov ds,ax
01fbb9  A13A49             mov ax,[0x493a]
01fbbc  8946FE             mov [bp-0x2],ax
01fbbf  8B46FE             mov ax,[bp-0x2]
01fbc2  5F                 pop di
01fbc3  5E                 pop si
01fbc4  07                 pop es
01fbc5  1F                 pop ds
01fbc6  8BE5               mov sp,bp
01fbc8  5D                 pop bp
01fbc9  CB                 retf
01fbca  55                 push bp
01fbcb  8BEC               mov bp,sp
01fbcd  83EC02             sub sp,byte +0x2
01fbd0  1E                 push ds
01fbd1  06                 push es
01fbd2  56                 push si
01fbd3  57                 push di
01fbd4  B83427             mov ax,0x2734
01fbd7  8ED8               mov ds,ax
01fbd9  8B4606             mov ax,[bp+0x6]
01fbdc  3D0000             cmp ax,0x0
01fbdf  7205               jc 0x1fbe6
01fbe1  3DF401             cmp ax,0x1f4
01fbe4  7607               jna 0x1fbed
01fbe6  C746FE16FC         mov word [bp-0x2],0xfc16
01fbeb  EB08               jmp short 0xfbf5
01fbed  A33C49             mov [0x493c],ax
01fbf0  C746FE0000         mov word [bp-0x2],0x0
01fbf5  8B46FE             mov ax,[bp-0x2]
01fbf8  5F                 pop di
01fbf9  5E                 pop si
01fbfa  07                 pop es
01fbfb  1F                 pop ds
01fbfc  8BE5               mov sp,bp
01fbfe  5D                 pop bp
01fbff  CA0200             retf 0x2
01fc02  55                 push bp
01fc03  8BEC               mov bp,sp
01fc05  83EC02             sub sp,byte +0x2
01fc08  1E                 push ds
01fc09  06                 push es
01fc0a  56                 push si
01fc0b  57                 push di
01fc0c  B83427             mov ax,0x2734
01fc0f  8ED8               mov ds,ax
01fc11  A13C49             mov ax,[0x493c]
01fc14  8946FE             mov [bp-0x2],ax
01fc17  8B46FE             mov ax,[bp-0x2]
01fc1a  5F                 pop di
01fc1b  5E                 pop si
01fc1c  07                 pop es
01fc1d  1F                 pop ds
01fc1e  8BE5               mov sp,bp
01fc20  5D                 pop bp
01fc21  CB                 retf
01fc22  55                 push bp
01fc23  8BEC               mov bp,sp
01fc25  83EC02             sub sp,byte +0x2
01fc28  1E                 push ds
01fc29  06                 push es
01fc2a  56                 push si
01fc2b  57                 push di
01fc2c  B83427             mov ax,0x2734
01fc2f  8ED8               mov ds,ax
01fc31  8B4608             mov ax,[bp+0x8]
01fc34  8EC0               mov es,ax
01fc36  8B7E06             mov di,[bp+0x6]
01fc39  B83427             mov ax,0x2734
01fc3c  8ED8               mov ds,ax
01fc3e  BECB48             mov si,0x48cb
01fc41  B90400             mov cx,0x4
01fc44  FC                 cld
01fc45  F3A4               rep movsb
01fc47  26C60500           mov byte [es:di],0x0
01fc4b  C746FE0000         mov word [bp-0x2],0x0
01fc50  8B46FE             mov ax,[bp-0x2]
01fc53  5F                 pop di
01fc54  5E                 pop si
01fc55  07                 pop es
01fc56  1F                 pop ds
01fc57  8BE5               mov sp,bp
01fc59  5D                 pop bp
01fc5a  CA0400             retf 0x4
01fc5d  55                 push bp
01fc5e  8BEC               mov bp,sp
01fc60  83EC02             sub sp,byte +0x2
01fc63  1E                 push ds
01fc64  06                 push es
01fc65  56                 push si
01fc66  57                 push di
01fc67  B83427             mov ax,0x2734
01fc6a  8ED8               mov ds,ax
01fc6c  8B4606             mov ax,[bp+0x6]
01fc6f  3D0000             cmp ax,0x0
01fc72  7205               jc 0x1fc79
01fc74  3D0900             cmp ax,0x9
01fc77  7607               jna 0x1fc80
01fc79  C746FE18FC         mov word [bp-0x2],0xfc18
01fc7e  EB19               jmp short 0xfc99
01fc80  BF3E49             mov di,0x493e
01fc83  B81A00             mov ax,0x1a
01fc86  8B4E06             mov cx,[bp+0x6]
01fc89  F7E1               mul cx
01fc8b  03F8               add di,ax
01fc8d  B83427             mov ax,0x2734
01fc90  8EC0               mov es,ax
01fc92  8BC7               mov ax,di
01fc94  8CC2               mov dx,es
01fc96  8946FE             mov [bp-0x2],ax
01fc99  8B46FE             mov ax,[bp-0x2]
01fc9c  5F                 pop di
01fc9d  5E                 pop si
01fc9e  07                 pop es
01fc9f  1F                 pop ds
01fca0  8BE5               mov sp,bp
01fca2  5D                 pop bp
01fca3  CA0200             retf 0x2
01fca6  55                 push bp
01fca7  8BEC               mov bp,sp
01fca9  83EC02             sub sp,byte +0x2
01fcac  1E                 push ds
01fcad  06                 push es
01fcae  56                 push si
01fcaf  57                 push di
01fcb0  B83427             mov ax,0x2734
01fcb3  8ED8               mov ds,ax
01fcb5  C746FE0000         mov word [bp-0x2],0x0
01fcba  C70638490000       mov word [0x4938],0x0
01fcc0  C7063C490000       mov word [0x493c],0x0
01fcc6  C7063A490800       mov word [0x493a],0x8
01fccc  C7063049F401       mov word [0x4930],0x1f4
01fcd2  C6062F4900         mov byte [0x492f],0x0
01fcd7  C70632490000       mov word [0x4932],0x0
01fcdd  8B46FE             mov ax,[bp-0x2]
