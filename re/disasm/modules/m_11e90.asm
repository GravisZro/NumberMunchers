011e90  55                 push bp
011e91  8BEC               mov bp,sp
011e93  83EC02             sub sp,byte +0x2
011e96  8B5E06             mov bx,[bp+0x6]
011e99  D1E3               shl bx,1
011e9b  83BF241500         cmp word [bx+0x1524],byte +0x0
011ea0  753F               jnz 0x11ee1
011ea2  803EBE6100         cmp byte [0x61be],0x0
011ea7  740B               jz 0x11eb4
011ea9  8B4606             mov ax,[bp+0x6]
011eac  05EE03             add ax,0x3ee
011eaf  8946FE             mov [bp-0x2],ax
011eb2  EB09               jmp short 0x1ebd
011eb4  8B4606             mov ax,[bp+0x6]
011eb7  05E803             add ax,0x3e8
011eba  8946FE             mov [bp-0x2],ax
011ebd  FF76FE             push word [bp-0x2]
011ec0  9AAD05D215         call 0x15d2:0x5ad
011ec5  44                 inc sp
011ec6  44                 inc sp
011ec7  8B5E06             mov bx,[bp+0x6]
011eca  D1E3               shl bx,1
011ecc  D1E3               shl bx,1
011ece  8997C261           mov [bx+0x61c2],dx
011ed2  8987C061           mov [bx+0x61c0],ax
011ed6  8B5E06             mov bx,[bp+0x6]
011ed9  D1E3               shl bx,1
011edb  C78724150100       mov word [bx+0x1524],0x1
011ee1  8BE5               mov sp,bp
011ee3  5D                 pop bp
011ee4  CB                 retf
011ee5  55                 push bp
011ee6  8BEC               mov bp,sp
011ee8  8B5E06             mov bx,[bp+0x6]
011eeb  D1E3               shl bx,1
011eed  83BF241500         cmp word [bx+0x1524],byte +0x0
011ef2  7430               jz 0x11f24
011ef4  803EBE6100         cmp byte [0x61be],0x0
011ef9  7410               jz 0x11f0b
011efb  8B4606             mov ax,[bp+0x6]
011efe  05EE03             add ax,0x3ee
011f01  50                 push ax
011f02  9AD606D215         call 0x15d2:0x6d6
011f07  8BE5               mov sp,bp
011f09  EB0E               jmp short 0x1f19
011f0b  8B4606             mov ax,[bp+0x6]
011f0e  05E803             add ax,0x3e8
011f11  50                 push ax
011f12  9AD606D215         call 0x15d2:0x6d6
011f17  8BE5               mov sp,bp
011f19  8B5E06             mov bx,[bp+0x6]
011f1c  D1E3               shl bx,1
011f1e  C78724150000       mov word [bx+0x1524],0x0
011f24  5D                 pop bp
011f25  CB                 retf
011f26  55                 push bp
011f27  8BEC               mov bp,sp
011f29  83EC16             sub sp,byte +0x16
011f2c  C646FB00           mov byte [bp-0x5],0x0
011f30  8B4606             mov ax,[bp+0x6]
011f33  BA1600             mov dx,0x16
011f36  F7E2               mul dx
011f38  8BD8               mov bx,ax
011f3a  81C3A059           add bx,0x59a0
011f3e  8CD8               mov ax,ds
011f40  8EC0               mov es,ax
011f42  8C46EC             mov [bp-0x14],es
011f45  895EEA             mov [bp-0x16],bx
011f48  C45EEA             les bx,[bp-0x16]
011f4b  268B1F             mov bx,[es:bx]
011f4e  D1E3               shl bx,1
011f50  D1E3               shl bx,1
011f52  C49FC061           les bx,[bx+0x61c0]
011f56  8C46FE             mov [bp-0x2],es
011f59  895EFC             mov [bp-0x4],bx
011f5c  C45EEA             les bx,[bp-0x16]
011f5f  268B4708           mov ax,[es:bx+0x8]
011f63  BA0C00             mov dx,0xc
011f66  F7E2               mul dx
011f68  0146FC             add [bp-0x4],ax
011f6b  C45EFC             les bx,[bp-0x4]
011f6e  268B4706           mov ax,[es:bx+0x6]
011f72  8946EE             mov [bp-0x12],ax
011f75  C45EFC             les bx,[bp-0x4]
011f78  268B4704           mov ax,[es:bx+0x4]
011f7c  8946F0             mov [bp-0x10],ax
011f7f  C45EEA             les bx,[bp-0x16]
011f82  268B470E           mov ax,[es:bx+0xe]
011f86  050400             add ax,0x4
011f89  8946F2             mov [bp-0xe],ax
011f8c  C45EEA             les bx,[bp-0x16]
011f8f  268B470C           mov ax,[es:bx+0xc]
011f93  40                 inc ax
011f94  8946F4             mov [bp-0xc],ax
011f97  C45EEA             les bx,[bp-0x16]
011f9a  268B470E           mov ax,[es:bx+0xe]
011f9e  052C00             add ax,0x2c
011fa1  8946F6             mov [bp-0xa],ax
011fa4  C45EEA             les bx,[bp-0x16]
011fa7  268B470C           mov ax,[es:bx+0xc]
011fab  051D00             add ax,0x1d
011fae  8946F8             mov [bp-0x8],ax
011fb1  C45EEA             les bx,[bp-0x16]
011fb4  268B470C           mov ax,[es:bx+0xc]
011fb8  C45EEA             les bx,[bp-0x16]
011fbb  263B4710           cmp ax,[es:bx+0x10]
011fbf  7514               jnz 0x11fd5
011fc1  C45EEA             les bx,[bp-0x16]
011fc4  268B470E           mov ax,[es:bx+0xe]
011fc8  C45EEA             les bx,[bp-0x16]
011fcb  263B4712           cmp ax,[es:bx+0x12]
011fcf  7504               jnz 0x11fd5
011fd1  C646FB01           mov byte [bp-0x5],0x1
011fd5  807EFB00           cmp byte [bp-0x5],0x0
011fd9  7403               jz 0x11fde
011fdb  E96F00             jmp 0x1204d
011fde  C45EEA             les bx,[bp-0x16]
011fe1  268B4702           mov ax,[es:bx+0x2]
011fe5  3D0300             cmp ax,0x3
011fe8  7763               ja 0x1204d
011fea  8BD8               mov bx,ax
011fec  D1E3               shl bx,1
011fee  2EFFA76301         jmp [cs:bx+0x163]
011ff3  6B017D             imul ax,[bx+di],byte +0x7d
011ff6  019401AB           add [si-0x54ff],dx
011ffa  01817EF4           add [bx+di-0xb82],ax
011ffe  B000               mov al,0x0
012000  7E03               jng 0x12005
012002  E9C900             jmp 0x120ce
012005  A1B65A             mov ax,[0x5ab6]
012008  2946F4             sub [bp-0xc],ax
01200b  EB40               jmp short 0x204d
01200d  837EF600           cmp word [bp-0xa],byte +0x0
012011  7D03               jnl 0x12016
012013  E9B800             jmp 0x120ce
012016  A1B45A             mov ax,[0x5ab4]
012019  2946EE             sub [bp-0x12],ax
01201c  A1B45A             mov ax,[0x5ab4]
01201f  0146F6             add [bp-0xa],ax
012022  EB29               jmp short 0x204d
012024  837EF400           cmp word [bp-0xc],byte +0x0
012028  7D03               jnl 0x1202d
01202a  E9A100             jmp 0x120ce
01202d  A1B65A             mov ax,[0x5ab6]
012030  2946F0             sub [bp-0x10],ax
012033  A1B65A             mov ax,[0x5ab6]
012036  0146F8             add [bp-0x8],ax
012039  EB12               jmp short 0x204d
01203b  817EF23401         cmp word [bp-0xe],0x134
012040  7E03               jng 0x12045
012042  E98900             jmp 0x120ce
012045  A1B45A             mov ax,[0x5ab4]
012048  2946F2             sub [bp-0xe],ax
01204b  EB00               jmp short 0x204d
01204d  837EF214           cmp word [bp-0xe],byte +0x14
012051  7F11               jg 0x12064
012053  B81400             mov ax,0x14
012056  2B46F2             sub ax,[bp-0xe]
012059  40                 inc ax
01205a  0146EE             add [bp-0x12],ax
01205d  C746F21500         mov word [bp-0xe],0x15
012062  EB31               jmp short 0x2095
012064  837EF41A           cmp word [bp-0xc],byte +0x1a
012068  7D11               jnl 0x1207b
01206a  B81A00             mov ax,0x1a
01206d  2B46F4             sub ax,[bp-0xc]
012070  40                 inc ax
012071  0146F0             add [bp-0x10],ax
012074  C746F41B00         mov word [bp-0xc],0x1b
012079  EB1A               jmp short 0x2095
01207b  817EF63401         cmp word [bp-0xa],0x134
012080  7E07               jng 0x12089
012082  C746F63501         mov word [bp-0xa],0x135
012087  EB0C               jmp short 0x2095
012089  817EF8B000         cmp word [bp-0x8],0xb0
01208e  7E05               jng 0x12095
012090  C746F8B100         mov word [bp-0x8],0xb1
012095  8B46F2             mov ax,[bp-0xe]
012098  3B46F6             cmp ax,[bp-0xa]
01209b  7D08               jnl 0x120a5
01209d  8B46F4             mov ax,[bp-0xc]
0120a0  3B46F8             cmp ax,[bp-0x8]
0120a3  7C02               jl 0x120a7
0120a5  EB27               jmp short 0x20ce
0120a7  33C0               xor ax,ax
0120a9  50                 push ax
0120aa  FF76F8             push word [bp-0x8]
0120ad  FF76F6             push word [bp-0xa]
0120b0  FF76F4             push word [bp-0xc]
0120b3  FF76F2             push word [bp-0xe]
0120b6  FF76F0             push word [bp-0x10]
0120b9  FF76EE             push word [bp-0x12]
0120bc  C45EFC             les bx,[bp-0x4]
0120bf  26FF7702           push word [es:bx+0x2]
0120c3  26FF37             push word [es:bx]
0120c6  9A81038B13         call 0x138b:0x381
0120cb  83C412             add sp,byte +0x12
0120ce  8BE5               mov sp,bp
0120d0  5D                 pop bp
0120d1  CB                 retf
0120d2  55                 push bp
0120d3  8BEC               mov bp,sp
0120d5  FF7606             push word [bp+0x6]
0120d8  0E                 push cs
0120d9  E8B4FD             call 0x11e90
0120dc  8BE5               mov sp,bp
0120de  8B4606             mov ax,[bp+0x6]
0120e1  BA1600             mov dx,0x16
0120e4  F7E2               mul dx
0120e6  8BD8               mov bx,ax
0120e8  81C3A059           add bx,0x59a0
0120ec  8CD8               mov ax,ds
0120ee  8EC0               mov es,ax
0120f0  26C747080F00       mov word [es:bx+0x8],0xf
0120f6  8B4606             mov ax,[bp+0x6]
0120f9  50                 push ax
0120fa  8B4606             mov ax,[bp+0x6]
0120fd  BA1600             mov dx,0x16
012100  F7E2               mul dx
012102  8BD8               mov bx,ax
012104  81C3A059           add bx,0x59a0
012108  8CD8               mov ax,ds
01210a  8EC0               mov es,ax
01210c  58                 pop ax
01210d  268907             mov [es:bx],ax
012110  8B460A             mov ax,[bp+0xa]
012113  50                 push ax
012114  8B4606             mov ax,[bp+0x6]
012117  BA1600             mov dx,0x16
01211a  F7E2               mul dx
01211c  8BD8               mov bx,ax
01211e  81C3A059           add bx,0x59a0
012122  8CD8               mov ax,ds
012124  8EC0               mov es,ax
012126  58                 pop ax
012127  26894712           mov [es:bx+0x12],ax
01212b  50                 push ax
01212c  8B4606             mov ax,[bp+0x6]
01212f  BA1600             mov dx,0x16
012132  F7E2               mul dx
012134  8BD8               mov bx,ax
012136  81C3A059           add bx,0x59a0
01213a  8CD8               mov ax,ds
01213c  8EC0               mov es,ax
01213e  58                 pop ax
01213f  2689470E           mov [es:bx+0xe],ax
012143  8B4608             mov ax,[bp+0x8]
012146  50                 push ax
012147  8B4606             mov ax,[bp+0x6]
01214a  BA1600             mov dx,0x16
01214d  F7E2               mul dx
01214f  8BD8               mov bx,ax
012151  81C3A059           add bx,0x59a0
012155  8CD8               mov ax,ds
012157  8EC0               mov es,ax
012159  58                 pop ax
01215a  26894710           mov [es:bx+0x10],ax
01215e  50                 push ax
01215f  8B4606             mov ax,[bp+0x6]
012162  BA1600             mov dx,0x16
012165  F7E2               mul dx
012167  8BD8               mov bx,ax
012169  81C3A059           add bx,0x59a0
01216d  8CD8               mov ax,ds
01216f  8EC0               mov es,ax
012171  58                 pop ax
012172  2689470C           mov [es:bx+0xc],ax
012176  FF7606             push word [bp+0x6]
012179  0E                 push cs
01217a  E8A9FD             call 0x11f26
01217d  8BE5               mov sp,bp
01217f  FF                 db 0xff
