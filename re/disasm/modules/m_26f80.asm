026f80  46                 inc si
026f81  06                 push es
026f82  B400               mov ah,0x0
026f84  EB00               jmp short 0x6f86
026f86  5D                 pop bp
026f87  CB                 retf
026f88  55                 push bp
026f89  8BEC               mov bp,sp
026f8b  83EC04             sub sp,byte +0x4
026f8e  56                 push si
026f8f  1E                 push ds
026f90  B8AE50             mov ax,0x50ae
026f93  50                 push ax
026f94  9A03002726         call 0x2627:0x3
026f99  59                 pop cx
026f9a  59                 pop cx
026f9b  8956FE             mov [bp-0x2],dx
026f9e  8946FC             mov [bp-0x4],ax
026fa1  0BD0               or dx,ax
026fa3  7503               jnz 0x26fa8
026fa5  E98E00             jmp 0x27036
026fa8  FF76FE             push word [bp-0x2]
026fab  FF76FC             push word [bp-0x4]
026fae  9A0C00F924         call 0x24f9:0xc
026fb3  59                 pop cx
026fb4  59                 pop cx
026fb5  3D0400             cmp ax,0x4
026fb8  7303               jnc 0x26fbd
026fba  EB7A               jmp short 0x7036
026fbc  90                 nop
026fbd  C45EFC             les bx,[bp-0x4]
026fc0  268A07             mov al,[es:bx]
026fc3  98                 cbw
026fc4  8BD8               mov bx,ax
026fc6  F687F34C0C         test byte [bx+0x4cf3],0xc
026fcb  7469               jz 0x27036
026fcd  C45EFC             les bx,[bp-0x4]
026fd0  268A4701           mov al,[es:bx+0x1]
026fd4  98                 cbw
026fd5  8BD8               mov bx,ax
026fd7  F687F34C0C         test byte [bx+0x4cf3],0xc
026fdc  7458               jz 0x27036
026fde  C45EFC             les bx,[bp-0x4]
026fe1  268A4702           mov al,[es:bx+0x2]
026fe5  98                 cbw
026fe6  8BD8               mov bx,ax
026fe8  F687F34C0C         test byte [bx+0x4cf3],0xc
026fed  7447               jz 0x27036
026fef  C45EFC             les bx,[bp-0x4]
026ff2  26807F032D         cmp byte [es:bx+0x3],0x2d
026ff7  741B               jz 0x27014
026ff9  C45EFC             les bx,[bp-0x4]
026ffc  26807F032B         cmp byte [es:bx+0x3],0x2b
027001  7411               jz 0x27014
027003  C45EFC             les bx,[bp-0x4]
027006  268A4703           mov al,[es:bx+0x3]
02700a  98                 cbw
02700b  8BD8               mov bx,ax
02700d  F687F34C02         test byte [bx+0x4cf3],0x2
027012  7422               jz 0x27036
027014  C45EFC             les bx,[bp-0x4]
027017  268A4703           mov al,[es:bx+0x3]
02701b  98                 cbw
02701c  8BD8               mov bx,ax
02701e  F687F34C02         test byte [bx+0x4cf3],0x2
027023  7550               jnz 0x27075
027025  C45EFC             les bx,[bp-0x4]
027028  268A4704           mov al,[es:bx+0x4]
02702c  98                 cbw
02702d  8BD8               mov bx,ax
02702f  F687F34C02         test byte [bx+0x4cf3],0x2
027034  753F               jnz 0x27075
027036  C706AC500100       mov word [0x50ac],0x1
02703c  C706AA500000       mov word [0x50aa],0x0
027042  C706A8505046       mov word [0x50a8],0x4650
027048  1E                 push ds
027049  B8B150             mov ax,0x50b1
02704c  50                 push ax
02704d  FF36A250           push word [0x50a2]
027051  FF36A050           push word [0x50a0]
027055  9A0900FE24         call 0x24fe:0x9
02705a  83C408             add sp,byte +0x8
02705d  1E                 push ds
02705e  B8B550             mov ax,0x50b5
027061  50                 push ax
027062  FF36A650           push word [0x50a6]
027066  FF36A450           push word [0x50a4]
02706a  9A0900FE24         call 0x24fe:0x9
02706f  83C408             add sp,byte +0x8
027072  E9F300             jmp 0x27168
027075  B80400             mov ax,0x4
027078  50                 push ax
027079  33C0               xor ax,ax
02707b  50                 push ax
02707c  FF36A650           push word [0x50a6]
027080  FF36A450           push word [0x50a4]
027084  9A2E000325         call 0x2503:0x2e
027089  83C408             add sp,byte +0x8
02708c  B80300             mov ax,0x3
02708f  50                 push ax
027090  FF76FE             push word [bp-0x2]
027093  FF76FC             push word [bp-0x4]
027096  FF36A250           push word [0x50a2]
02709a  FF36A050           push word [0x50a0]
02709e  9A0900B326         call 0x26b3:0x9
0270a3  83C40A             add sp,byte +0xa
0270a6  C41EA050           les bx,[0x50a0]
0270aa  26C6470300         mov byte [es:bx+0x3],0x0
0270af  8B56FE             mov dx,[bp-0x2]
0270b2  8B46FC             mov ax,[bp-0x4]
0270b5  050300             add ax,0x3
0270b8  52                 push dx
0270b9  50                 push ax
0270ba  9A03000E26         call 0x260e:0x3
0270bf  59                 pop cx
0270c0  59                 pop cx
0270c1  33C9               xor cx,cx
0270c3  BB100E             mov bx,0xe10
0270c6  9A08240000         call 0x0:0x2408
0270cb  8916AA50           mov [0x50aa],dx
0270cf  A3A850             mov [0x50a8],ax
0270d2  C706AC500000       mov word [0x50ac],0x0
0270d8  BE0300             mov si,0x3
0270db  EB7F               jmp short 0x715c
0270dd  90                 nop
0270de  C45EFC             les bx,[bp-0x4]
0270e1  268A00             mov al,[es:bx+si]
0270e4  98                 cbw
0270e5  8BD8               mov bx,ax
0270e7  F687F34C0C         test byte [bx+0x4cf3],0xc
0270ec  746D               jz 0x2715b
0270ee  8B56FE             mov dx,[bp-0x2]
0270f1  8B46FC             mov ax,[bp-0x4]
0270f4  03C6               add ax,si
0270f6  52                 push dx
0270f7  50                 push ax
0270f8  9A0C00F924         call 0x24f9:0xc
0270fd  59                 pop cx
0270fe  59                 pop cx
0270ff  3D0300             cmp ax,0x3
027102  7226               jc 0x2712a
027104  C45EFC             les bx,[bp-0x4]
027107  03DE               add bx,si
027109  268A4701           mov al,[es:bx+0x1]
02710d  98                 cbw
02710e  8BD8               mov bx,ax
027110  F687F34C0C         test byte [bx+0x4cf3],0xc
027115  7413               jz 0x2712a
027117  C45EFC             les bx,[bp-0x4]
02711a  03DE               add bx,si
02711c  268A4702           mov al,[es:bx+0x2]
027120  98                 cbw
027121  8BD8               mov bx,ax
027123  F687F34C0C         test byte [bx+0x4cf3],0xc
027128  7502               jnz 0x2712c
02712a  EB3C               jmp short 0x7168
02712c  B80300             mov ax,0x3
02712f  50                 push ax
027130  8B56FE             mov dx,[bp-0x2]
027133  8B46FC             mov ax,[bp-0x4]
027136  03C6               add ax,si
027138  52                 push dx
027139  50                 push ax
02713a  FF36A650           push word [0x50a6]
02713e  FF36A450           push word [0x50a4]
027142  9A0900B326         call 0x26b3:0x9
027147  83C40A             add sp,byte +0xa
02714a  C41EA450           les bx,[0x50a4]
02714e  26C6470300         mov byte [es:bx+0x3],0x0
027153  C706AC500100       mov word [0x50ac],0x1
027159  EB0D               jmp short 0x7168
02715b  46                 inc si
02715c  C45EFC             les bx,[bp-0x4]
02715f  26803800           cmp byte [es:bx+si],0x0
027163  7403               jz 0x27168
027165  E976FF             jmp 0x270de
027168  5E                 pop si
027169  8BE5               mov sp,bp
02716b  5D                 pop bp
02716c  CB                 retf
02716d  55                 push bp
02716e  8BEC               mov bp,sp
027170  56                 push si
027171  57                 push di
027172  8B7608             mov si,[bp+0x8]
027175  0BF6               or si,si
027177  7528               jnz 0x271a1
027179  8B7E0A             mov di,[bp+0xa]
02717c  837E0A3B           cmp word [bp+0xa],byte +0x3b
027180  720C               jc 0x2718e
027182  8B4606             mov ax,[bp+0x6]
027185  054600             add ax,0x46
027188  A90300             test ax,0x3
02718b  7501               jnz 0x2718e
02718d  4F                 dec di
02718e  33F6               xor si,si
027190  EB01               jmp short 0x7193
027192  46                 inc si
027193  8BDE               mov bx,si
027195  D1E3               shl bx,1
027197  8B878650           mov ax,[bx+0x5086]
02719b  3BC7               cmp ax,di
02719d  76F3               jna 0x27192
02719f  EB1F               jmp short 0x71c0
0271a1  83FE03             cmp si,byte +0x3
0271a4  720B               jc 0x271b1
0271a6  8B4606             mov ax,[bp+0x6]
0271a9  054600             add ax,0x46
0271ac  A90300             test ax,0x3
0271af  7403               jz 0x271b4
0271b1  FF4E0A             dec word [bp+0xa]
0271b4  8BDE               mov bx,si
0271b6  4B                 dec bx
0271b7  D1E3               shl bx,1
0271b9  8B878650           mov ax,[bx+0x5086]
0271bd  01460A             add [bp+0xa],ax
0271c0  83FE04             cmp si,byte +0x4
0271c3  7278               jc 0x2723d
0271c5  7407               jz 0x271ce
0271c7  83FE0A             cmp si,byte +0xa
0271ca  7771               ja 0x2723d
0271cc  756A               jnz 0x27238
0271ce  8BDE               mov bx,si
0271d0  D1E3               shl bx,1
0271d2  837E0610           cmp word [bp+0x6],byte +0x10
0271d6  7E0F               jng 0x271e7
0271d8  83FE04             cmp si,byte +0x4
0271db  750A               jnz 0x271e7
0271dd  8B8F8450           mov cx,[bx+0x5084]
0271e1  83C107             add cx,byte +0x7
0271e4  EB05               jmp short 0x71eb
0271e6  90                 nop
0271e7  8B8F8650           mov cx,[bx+0x5086]
0271eb  8B5E06             mov bx,[bp+0x6]
0271ee  81C3B207           add bx,0x7b2
0271f2  F6C303             test bl,0x3
0271f5  7401               jz 0x271f8
0271f7  49                 dec cx
0271f8  8B5E06             mov bx,[bp+0x6]
0271fb  43                 inc bx
0271fc  D1FB               sar bx,1
0271fe  D1FB               sar bx,1
027200  03D9               add bx,cx
027202  B86D01             mov ax,0x16d
027205  F76606             mul word [bp+0x6]
027208  03C3               add ax,bx
02720a  050400             add ax,0x4
02720d  33D2               xor dx,dx
02720f  BB0700             mov bx,0x7
027212  F7F3               div bx
027214  2BCA               sub cx,dx
027216  8B460A             mov ax,[bp+0xa]
027219  83FE04             cmp si,byte +0x4
02721c  750E               jnz 0x2722c
02721e  3BC1               cmp ax,cx
027220  7716               ja 0x27238
027222  7519               jnz 0x2723d
027224  807E0C02           cmp byte [bp+0xc],0x2
027228  7213               jc 0x2723d
02722a  EB0C               jmp short 0x7238
02722c  3BC1               cmp ax,cx
02722e  7208               jc 0x27238
027230  750B               jnz 0x2723d
027232  807E0C01           cmp byte [bp+0xc],0x1
027236  7705               ja 0x2723d
027238  B80100             mov ax,0x1
02723b  EB04               jmp short 0x7241
02723d  33C0               xor ax,ax
02723f  EB                 db 0xeb
