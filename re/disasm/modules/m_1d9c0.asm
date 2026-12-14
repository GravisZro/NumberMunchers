01d9c0  0200               add al,[bx+si]
01d9c2  55                 push bp
01d9c3  8BEC               mov bp,sp
01d9c5  83EC02             sub sp,byte +0x2
01d9c8  1E                 push ds
01d9c9  06                 push es
01d9ca  56                 push si
01d9cb  57                 push di
01d9cc  B83427             mov ax,0x2734
01d9cf  8ED8               mov ds,ax
01d9d1  9A5400FF1C         call 0x1cff:0x54
01d9d6  3D0000             cmp ax,0x0
01d9d9  7305               jnc 0x1d9e0
01d9db  8946FE             mov [bp-0x2],ax
01d9de  EB2D               jmp short 0xda0d
01d9e0  50                 push ax
01d9e1  9A9A01651C         call 0x1c65:0x19a
01d9e6  8BFB               mov di,bx
01d9e8  8BC2               mov ax,dx
01d9ea  8EC0               mov es,ax
01d9ec  8B460C             mov ax,[bp+0xc]
01d9ef  8ED8               mov ds,ax
01d9f1  8B760A             mov si,[bp+0xa]
01d9f4  268B4508           mov ax,[es:di+0x8]
01d9f8  8904               mov [si],ax
01d9fa  8B4608             mov ax,[bp+0x8]
01d9fd  8ED8               mov ds,ax
01d9ff  8B7606             mov si,[bp+0x6]
01da02  268B450A           mov ax,[es:di+0xa]
01da06  8904               mov [si],ax
01da08  C746FE0000         mov word [bp-0x2],0x0
01da0d  8B46FE             mov ax,[bp-0x2]
01da10  5F                 pop di
01da11  5E                 pop si
01da12  07                 pop es
01da13  1F                 pop ds
01da14  8BE5               mov sp,bp
01da16  5D                 pop bp
01da17  CA0800             retf 0x8
01da1a  55                 push bp
01da1b  8BEC               mov bp,sp
01da1d  83EC02             sub sp,byte +0x2
01da20  1E                 push ds
01da21  06                 push es
01da22  56                 push si
01da23  57                 push di
01da24  B83427             mov ax,0x2734
01da27  8ED8               mov ds,ax
01da29  9A5400FF1C         call 0x1cff:0x54
01da2e  3D0000             cmp ax,0x0
01da31  7305               jnc 0x1da38
01da33  8946FE             mov [bp-0x2],ax
01da36  EB31               jmp short 0xda69
01da38  50                 push ax
01da39  9A9A01651C         call 0x1c65:0x19a
01da3e  8BFB               mov di,bx
01da40  8BC2               mov ax,dx
01da42  8EC0               mov es,ax
01da44  268B5506           mov dx,[es:di+0x6]
01da48  8B460C             mov ax,[bp+0xc]
01da4b  8ED8               mov ds,ax
01da4d  8B760A             mov si,[bp+0xa]
01da50  8BC2               mov ax,dx
01da52  86E0               xchg ah,al
01da54  32E4               xor ah,ah
01da56  8904               mov [si],ax
01da58  8B4608             mov ax,[bp+0x8]
01da5b  8ED8               mov ds,ax
01da5d  8B7606             mov si,[bp+0x6]
01da60  32F6               xor dh,dh
01da62  8914               mov [si],dx
01da64  C746FE0000         mov word [bp-0x2],0x0
01da69  8B46FE             mov ax,[bp-0x2]
01da6c  5F                 pop di
01da6d  5E                 pop si
01da6e  07                 pop es
01da6f  1F                 pop ds
01da70  8BE5               mov sp,bp
01da72  5D                 pop bp
01da73  CA0800             retf 0x8
01da76  55                 push bp
01da77  8BEC               mov bp,sp
01da79  83EC02             sub sp,byte +0x2
01da7c  1E                 push ds
01da7d  06                 push es
01da7e  56                 push si
01da7f  57                 push di
01da80  B83427             mov ax,0x2734
01da83  8ED8               mov ds,ax
01da85  9A5400FF1C         call 0x1cff:0x54
01da8a  3D0000             cmp ax,0x0
01da8d  7305               jnc 0x1da94
01da8f  8946FE             mov [bp-0x2],ax
01da92  EB13               jmp short 0xdaa7
01da94  50                 push ax
01da95  9A9A01651C         call 0x1c65:0x19a
01da9a  8BFB               mov di,bx
01da9c  8BC2               mov ax,dx
01da9e  8EC0               mov es,ax
01daa0  268B450C           mov ax,[es:di+0xc]
01daa4  8946FE             mov [bp-0x2],ax
01daa7  8B46FE             mov ax,[bp-0x2]
01daaa  5F                 pop di
01daab  5E                 pop si
01daac  07                 pop es
01daad  1F                 pop ds
01daae  8BE5               mov sp,bp
01dab0  5D                 pop bp
01dab1  CB                 retf
01dab2  55                 push bp
01dab3  8BEC               mov bp,sp
01dab5  83EC02             sub sp,byte +0x2
01dab8  1E                 push ds
01dab9  06                 push es
01daba  56                 push si
01dabb  57                 push di
01dabc  B83427             mov ax,0x2734
01dabf  8ED8               mov ds,ax
01dac1  9A5400FF1C         call 0x1cff:0x54
01dac6  3D0000             cmp ax,0x0
01dac9  7305               jnc 0x1dad0
01dacb  8946FE             mov [bp-0x2],ax
01dace  EB13               jmp short 0xdae3
01dad0  50                 push ax
01dad1  9A9A01651C         call 0x1c65:0x19a
01dad6  8BFB               mov di,bx
01dad8  8BC2               mov ax,dx
01dada  8EC0               mov es,ax
01dadc  268B450E           mov ax,[es:di+0xe]
01dae0  8946FE             mov [bp-0x2],ax
01dae3  8B46FE             mov ax,[bp-0x2]
01dae6  5F                 pop di
01dae7  5E                 pop si
01dae8  07                 pop es
01dae9  1F                 pop ds
01daea  8BE5               mov sp,bp
01daec  5D                 pop bp
01daed  CB                 retf
01daee  55                 push bp
01daef  8BEC               mov bp,sp
01daf1  83EC02             sub sp,byte +0x2
01daf4  1E                 push ds
01daf5  06                 push es
01daf6  56                 push si
01daf7  57                 push di
01daf8  B83427             mov ax,0x2734
01dafb  8ED8               mov ds,ax
01dafd  9A5400FF1C         call 0x1cff:0x54
01db02  3D0000             cmp ax,0x0
01db05  7305               jnc 0x1db0c
01db07  8946FE             mov [bp-0x2],ax
01db0a  EB13               jmp short 0xdb1f
01db0c  50                 push ax
01db0d  9A9A01651C         call 0x1c65:0x19a
01db12  8BFB               mov di,bx
01db14  8BC2               mov ax,dx
01db16  8EC0               mov es,ax
01db18  268B4514           mov ax,[es:di+0x14]
01db1c  8946FE             mov [bp-0x2],ax
01db1f  8B46FE             mov ax,[bp-0x2]
01db22  5F                 pop di
01db23  5E                 pop si
01db24  07                 pop es
01db25  1F                 pop ds
01db26  8BE5               mov sp,bp
01db28  5D                 pop bp
01db29  CB                 retf
01db2a  55                 push bp
01db2b  8BEC               mov bp,sp
01db2d  83EC02             sub sp,byte +0x2
01db30  1E                 push ds
01db31  06                 push es
01db32  56                 push si
01db33  57                 push di
01db34  B83427             mov ax,0x2734
01db37  8ED8               mov ds,ax
01db39  9A5400FF1C         call 0x1cff:0x54
01db3e  3D0000             cmp ax,0x0
01db41  7305               jnc 0x1db48
01db43  8946FE             mov [bp-0x2],ax
01db46  EB13               jmp short 0xdb5b
01db48  50                 push ax
01db49  9A9A01651C         call 0x1c65:0x19a
01db4e  8BFB               mov di,bx
01db50  8BC2               mov ax,dx
01db52  8EC0               mov es,ax
01db54  268B4516           mov ax,[es:di+0x16]
01db58  8946FE             mov [bp-0x2],ax
01db5b  8B46FE             mov ax,[bp-0x2]
01db5e  5F                 pop di
01db5f  5E                 pop si
01db60  07                 pop es
01db61  1F                 pop ds
01db62  8BE5               mov sp,bp
01db64  5D                 pop bp
01db65  CB                 retf
01db66  55                 push bp
01db67  8BEC               mov bp,sp
01db69  83EC02             sub sp,byte +0x2
01db6c  1E                 push ds
01db6d  06                 push es
01db6e  56                 push si
01db6f  57                 push di
01db70  B83427             mov ax,0x2734
01db73  8ED8               mov ds,ax
01db75  9A5400FF1C         call 0x1cff:0x54
01db7a  3D0000             cmp ax,0x0
01db7d  7305               jnc 0x1db84
01db7f  8946FE             mov [bp-0x2],ax
01db82  EB13               jmp short 0xdb97
01db84  50                 push ax
01db85  9A9A01651C         call 0x1c65:0x19a
01db8a  8BFB               mov di,bx
01db8c  8BC2               mov ax,dx
01db8e  8EC0               mov es,ax
01db90  268B4512           mov ax,[es:di+0x12]
01db94  8946FE             mov [bp-0x2],ax
01db97  8B46FE             mov ax,[bp-0x2]
01db9a  5F                 pop di
01db9b  5E                 pop si
01db9c  07                 pop es
01db9d  1F                 pop ds
01db9e  8BE5               mov sp,bp
01dba0  5D                 pop bp
01dba1  CB                 retf
01dba2  55                 push bp
01dba3  8BEC               mov bp,sp
01dba5  83EC02             sub sp,byte +0x2
01dba8  1E                 push ds
01dba9  06                 push es
01dbaa  56                 push si
01dbab  57                 push di
01dbac  B83427             mov ax,0x2734
01dbaf  8ED8               mov ds,ax
01dbb1  9A5400FF1C         call 0x1cff:0x54
01dbb6  3D0000             cmp ax,0x0
01dbb9  7305               jnc 0x1dbc0
01dbbb  8946FE             mov [bp-0x2],ax
01dbbe  EB13               jmp short 0xdbd3
01dbc0  50                 push ax
01dbc1  9A9A01651C         call 0x1c65:0x19a
01dbc6  8BFB               mov di,bx
01dbc8  8BC2               mov ax,dx
01dbca  8EC0               mov es,ax
01dbcc  268B4510           mov ax,[es:di+0x10]
01dbd0  8946FE             mov [bp-0x2],ax
01dbd3  8B46FE             mov ax,[bp-0x2]
01dbd6  5F                 pop di
01dbd7  5E                 pop si
01dbd8  07                 pop es
01dbd9  1F                 pop ds
01dbda  8BE5               mov sp,bp
01dbdc  5D                 pop bp
01dbdd  CB                 retf
01dbde  55                 push bp
01dbdf  8BEC               mov bp,sp
01dbe1  83EC02             sub sp,byte +0x2
01dbe4  1E                 push ds
01dbe5  06                 push es
01dbe6  56                 push si
01dbe7  57                 push di
01dbe8  B83427             mov ax,0x2734
01dbeb  8ED8               mov ds,ax
01dbed  9A5400FF1C         call 0x1cff:0x54
01dbf2  3D0000             cmp ax,0x0
01dbf5  7305               jnc 0x1dbfc
01dbf7  8946FE             mov [bp-0x2],ax
01dbfa  EB37               jmp short 0xdc33
01dbfc  50                 push ax
01dbfd  9A9A01651C         call 0x1c65:0x19a
01dc02  8BFB               mov di,bx
01dc04  8BC2               mov ax,dx
01dc06  8EC0               mov es,ax
01dc08  268B4504           mov ax,[es:di+0x4]
01dc0c  8ED8               mov ds,ax
01dc0e  268B7502           mov si,[es:di+0x2]
01dc12  8B5424             mov dx,[si+0x24]
01dc15  8B4C26             mov cx,[si+0x26]
01dc18  8B460C             mov ax,[bp+0xc]
01dc1b  8EC0               mov es,ax
01dc1d  8B7E0A             mov di,[bp+0xa]
01dc20  268915             mov [es:di],dx
01dc23  8B4608             mov ax,[bp+0x8]
01dc26  8EC0               mov es,ax
01dc28  8B7E06             mov di,[bp+0x6]
01dc2b  26890D             mov [es:di],cx
01dc2e  C746FE0000         mov word [bp-0x2],0x0
01dc33  8B46FE             mov ax,[bp-0x2]
01dc36  5F                 pop di
01dc37  5E                 pop si
01dc38  07                 pop es
01dc39  1F                 pop ds
01dc3a  8BE5               mov sp,bp
01dc3c  5D                 pop bp
01dc3d  CA0800             retf 0x8
01dc40  55                 push bp
01dc41  8BEC               mov bp,sp
01dc43  83EC02             sub sp,byte +0x2
01dc46  1E                 push ds
01dc47  06                 push es
01dc48  56                 push si
01dc49  57                 push di
01dc4a  B83427             mov ax,0x2734
01dc4d  8ED8               mov ds,ax
01dc4f  9A5400FF1C         call 0x1cff:0x54
01dc54  3D0000             cmp ax,0x0
01dc57  7305               jnc 0x1dc5e
01dc59  8946FE             mov [bp-0x2],ax
01dc5c  EB42               jmp short 0xdca0
01dc5e  50                 push ax
01dc5f  9A9A01651C         call 0x1c65:0x19a
01dc64  8BFB               mov di,bx
01dc66  8BC2               mov ax,dx
01dc68  8EC0               mov es,ax
01dc6a  268B4504           mov ax,[es:di+0x4]
01dc6e  50                 push ax
01dc6f  268B4502           mov ax,[es:di+0x2]
01dc73  50                 push ax
01dc74  9ABD02231D         call 0x1d23:0x2bd
01dc79  8BC2               mov ax,dx
01dc7b  8ED8               mov ds,ax
01dc7d  8BF3               mov si,bx
01dc7f  8B542A             mov dx,[si+0x2a]
01dc82  8B4C2E             mov cx,[si+0x2e]
01dc85  8B460C             mov ax,[bp+0xc]
01dc88  8EC0               mov es,ax
01dc8a  8B7E0A             mov di,[bp+0xa]
01dc8d  268915             mov [es:di],dx
01dc90  8B4608             mov ax,[bp+0x8]
01dc93  8EC0               mov es,ax
01dc95  8B7E06             mov di,[bp+0x6]
01dc98  26890D             mov [es:di],cx
01dc9b  C746FE0000         mov word [bp-0x2],0x0
01dca0  8B46FE             mov ax,[bp-0x2]
01dca3  5F                 pop di
01dca4  5E                 pop si
01dca5  07                 pop es
01dca6  1F                 pop ds
01dca7  8BE5               mov sp,bp
01dca9  5D                 pop bp
01dcaa  CA0800             retf 0x8
01dcad  55                 push bp
01dcae  8BEC               mov bp,sp
01dcb0  83EC02             sub sp,byte +0x2
01dcb3  1E                 push ds
01dcb4  06                 push es
01dcb5  56                 push si
01dcb6  57                 push di
01dcb7  B83427             mov ax,0x2734
01dcba  8ED8               mov ds,ax
01dcbc  9A5400FF1C         call 0x1cff:0x54
01dcc1  3D0000             cmp ax,0x0
01dcc4  7305               jnc 0x1dccb
01dcc6  8946FE             mov [bp-0x2],ax
01dcc9  EB42               jmp short 0xdd0d
01dccb  50                 push ax
01dccc  9A9A01651C         call 0x1c65:0x19a
01dcd1  8BFB               mov di,bx
01dcd3  8BC2               mov ax,dx
01dcd5  8EC0               mov es,ax
01dcd7  268B4504           mov ax,[es:di+0x4]
01dcdb  50                 push ax
01dcdc  268B4502           mov ax,[es:di+0x2]
01dce0  50                 push ax
01dce1  9ABD02231D         call 0x1d23:0x2bd
01dce6  8BC2               mov ax,dx
01dce8  8ED8               mov ds,ax
01dcea  8BF3               mov si,bx
01dcec  8B5434             mov dx,[si+0x34]
01dcef  8B4C52             mov cx,[si+0x52]
01dcf2  8B460C             mov ax,[bp+0xc]
01dcf5  8EC0               mov es,ax
01dcf7  8B7E0A             mov di,[bp+0xa]
01dcfa  268915             mov [es:di],dx
01dcfd  8B4608             mov ax,[bp+0x8]
01dd00  8EC0               mov es,ax
01dd02  8B7E06             mov di,[bp+0x6]
01dd05  26890D             mov [es:di],cx
01dd08  C746FE0000         mov word [bp-0x2],0x0
01dd0d  8B46FE             mov ax,[bp-0x2]
01dd10  5F                 pop di
01dd11  5E                 pop si
01dd12  07                 pop es
01dd13  1F                 pop ds
01dd14  8BE5               mov sp,bp
01dd16  5D                 pop bp
01dd17  CA0800             retf 0x8
01dd1a  1E                 push ds
01dd1b  B83427             mov ax,0x2734
01dd1e  8ED8               mov ds,ax
01dd20  BB6740             mov bx,0x4067
01dd23  8A46D4             mov al,[bp-0x2c]
01dd26  D7                 xlatb
01dd27  8AE0               mov ah,al
01dd29  8946D4             mov [bp-0x2c],ax
01dd2c  8A46D2             mov al,[bp-0x2e]
01dd2f  D7                 xlatb
01dd30  8AE0               mov ah,al
01dd32  8946D2             mov [bp-0x2e],ax
01dd35  1F                 pop ds
01dd36  C746F05000         mov word [bp-0x10],0x50
01dd3b  8B5608             mov dx,[bp+0x8]
01dd3e  B102               mov cl,0x2
01dd40  D3EA               shr dx,cl
01dd42  8B4606             mov ax,[bp+0x6]
01dd45  D1E8               shr ax,1
01dd47  B104               mov cl,0x4
01dd49  D3E0               shl ax,cl
01dd4b  03D0               add dx,ax
01dd4d  D1E0               shl ax,1
01dd4f  D1E0               shl ax,1
01dd51  03D0               add dx,ax
01dd53  BB0020             mov bx,0x2000
01dd56  8B4606             mov ax,[bp+0x6]
01dd59  A90100             test ax,0x1
01dd5c  7405               jz 0x1dd63
01dd5e  03D3               add dx,bx
01dd60  BB50E0             mov bx,0xe050
01dd63  895EFC             mov [bp-0x4],bx
01dd66  8956CC             mov [bp-0x34],dx
01dd69  8B46DC             mov ax,[bp-0x24]
01dd6c  D1E0               shl ax,1
01dd6e  B107               mov cl,0x7
01dd70  32C8               xor cl,al
01dd72  FEC1               inc cl
01dd74  80E107             and cl,0x7
01dd77  B5FF               mov ch,0xff
01dd79  D2E5               shl ch,cl
01dd7b  32C9               xor cl,cl
01dd7d  894EF6             mov [bp-0xa],cx
01dd80  8B46DC             mov ax,[bp-0x24]
01dd83  8BD8               mov bx,ax
01dd85  B103               mov cl,0x3
01dd87  D3E8               shr ax,cl
01dd89  8946F2             mov [bp-0xe],ax
01dd8c  D3E0               shl ax,cl
01dd8e  3BC3               cmp ax,bx
01dd90  7403               jz 0x1dd95
01dd92  FF46F2             inc word [bp-0xe]
01dd95  8B4452             mov ax,[si+0x52]
01dd98  8946F4             mov [bp-0xc],ax
01dd9b  8B4608             mov ax,[bp+0x8]
01dd9e  D1E0               shl ax,1
01dda0  32E4               xor ah,ah
01dda2  2407               and al,0x7
01dda4  0946F6             or [bp-0xa],ax
01dda7  268B451E           mov ax,[es:di+0x1e]
01ddab  8EC0               mov es,ax
01ddad  8B7ECC             mov di,[bp-0x34]
01ddb0  8B4450             mov ax,[si+0x50]
01ddb3  2B46F2             sub ax,[bp-0xe]
01ddb6  8946E4             mov [bp-0x1c],ax
01ddb9  8B444E             mov ax,[si+0x4e]
01ddbc  8ED8               mov ds,ax
01ddbe  8B76DE             mov si,[bp-0x22]
01ddc1  8B4EF6             mov cx,[bp-0xa]
01ddc4  FC                 cld
01ddc5  8B46D6             mov ax,[bp-0x2a]
01ddc8  3D0000             cmp ax,0x0
01ddcb  7413               jz 0x1dde0
01ddcd  3D0300             cmp ax,0x3
01ddd0  7503               jnz 0x1ddd5
01ddd2  E9FD00             jmp 0x1ded2
01ddd5  3D0100             cmp ax,0x1
01ddd8  7503               jnz 0x1dddd
01ddda  E96201             jmp 0x1df3f
01dddd  E9CB01             jmp 0x1dfab
01dde0  81F900FF           cmp cx,0xff00
01dde4  7558               jnz 0x1de3e
01dde6  8B4EF2             mov cx,[bp-0xe]
01dde9  57                 push di
01ddea  51                 push cx
01ddeb  8A04               mov al,[si]
01dded  33D2               xor dx,dx
01ddef  B408               mov ah,0x8
01ddf1  D0E8               shr al,1
01ddf3  D1DA               rcr dx,1
01ddf5  D1FA               sar dx,1
01ddf7  FECC               dec ah
01ddf9  75F6               jnz 0x1ddf1
01ddfb  F746D02000         test word [bp-0x30],0x20
01de00  7411               jz 0x1de13
01de02  8BC2               mov ax,dx
01de04  F7D2               not dx
01de06  262115             and [es:di],dx
01de09  2346D4             and ax,[bp-0x2c]
01de0c  86E0               xchg ah,al
01de0e  260905             or [es:di],ax
01de11  EB11               jmp short 0xde24
01de13  8BC2               mov ax,dx
01de15  2346D4             and ax,[bp-0x2c]
01de18  F7D2               not dx
01de1a  2356D2             and dx,[bp-0x2e]
01de1d  0BC2               or ax,dx
01de1f  86E0               xchg ah,al
01de21  268905             mov [es:di],ax
01de24  46                 inc si
01de25  47                 inc di
01de26  47                 inc di
01de27  E2C2               loop 0xddeb
01de29  59                 pop cx
01de2a  5F                 pop di
01de2b  037EFC             add di,[bp-0x4]
01de2e  8176FC50C0         xor word [bp-0x4],0xc050
01de33  0376E4             add si,[bp-0x1c]
01de36  FF4EF4             dec word [bp-0xc]
01de39  75AE               jnz 0x1dde9
01de3b  E9E101             jmp 0x1e01f
01de3e  8B5EF2             mov bx,[bp-0xe]
01de41  57                 push di
01de42  53                 push bx
01de43  8A04               mov al,[si]
01de45  33D2               xor dx,dx
01de47  B408               mov ah,0x8
01de49  D0E8               shr al,1
01de4b  D1DA               rcr dx,1
01de4d  D1FA               sar dx,1
01de4f  FECC               dec ah
01de51  75F6               jnz 0x1de49
01de53  F746D02000         test word [bp-0x30],0x20
01de58  742F               jz 0x1de89
01de5a  8AC6               mov al,dh
01de5c  32E4               xor ah,ah
01de5e  D3C8               ror ax,cl
01de60  F7D0               not ax
01de62  262105             and [es:di],ax
01de65  8AC2               mov al,dl
01de67  32E4               xor ah,ah
01de69  D3C8               ror ax,cl
01de6b  F7D0               not ax
01de6d  26214501           and [es:di+0x1],ax
01de71  2356D4             and dx,[bp-0x2c]
01de74  8AC6               mov al,dh
01de76  32E4               xor ah,ah
01de78  D3C8               ror ax,cl
01de7a  260905             or [es:di],ax
01de7d  8AC2               mov al,dl
01de7f  32E4               xor ah,ah
01de81  D3C8               ror ax,cl
01de83  26094501           or [es:di+0x1],ax
01de87  EB2B               jmp short 0xdeb4
01de89  B800FF             mov ax,0xff00
01de8c  D3C8               ror ax,cl
01de8e  262105             and [es:di],ax
01de91  26214501           and [es:di+0x1],ax
01de95  8BC2               mov ax,dx
01de97  2346D4             and ax,[bp-0x2c]
01de9a  F7D2               not dx
01de9c  2356D2             and dx,[bp-0x2e]
01de9f  0BD0               or dx,ax
01dea1  8AC6               mov al,dh
01dea3  32E4               xor ah,ah
01dea5  D3C8               ror ax,cl
01dea7  260905             or [es:di],ax
01deaa  8AC2               mov al,dl
01deac  32E4               xor ah,ah
01deae  D3C8               ror ax,cl
01deb0  26094501           or [es:di+0x1],ax
01deb4  46                 inc si
01deb5  47                 inc di
01deb6  47                 inc di
01deb7  4B                 dec bx
01deb8  7589               jnz 0x1de43
01deba  5B                 pop bx
01debb  5F                 pop di
01debc  037EFC             add di,[bp-0x4]
01debf  8176FC50C0         xor word [bp-0x4],0xc050
01dec4  0376E4             add si,[bp-0x1c]
01dec7  FF4EF4             dec word [bp-0xc]
01deca  7403               jz 0x1decf
01decc  E972FF             jmp 0x1de41
01decf  E94D01             jmp 0x1e01f
01ded2  8B5EF2             mov bx,[bp-0xe]
01ded5  57                 push di
01ded6  53                 push bx
01ded7  8A04               mov al,[si]
01ded9  33D2               xor dx,dx
01dedb  B408               mov ah,0x8
01dedd  D0E8               shr al,1
01dedf  D1DA               rcr dx,1
01dee1  D1FA               sar dx,1
01dee3  FECC               dec ah
01dee5  75F6               jnz 0x1dedd
01dee7  F746D02000         test word [bp-0x30],0x20
01deec  7418               jz 0x1df06
01deee  2356D4             and dx,[bp-0x2c]
01def1  8AC6               mov al,dh
01def3  32E4               xor ah,ah
01def5  D3C8               ror ax,cl
01def7  263105             xor [es:di],ax
01defa  8AC2               mov al,dl
01defc  32E4               xor ah,ah
01defe  D3C8               ror ax,cl
01df00  26314501           xor [es:di+0x1],ax
01df04  EB1F               jmp short 0xdf25
01df06  8BC2               mov ax,dx
01df08  2346D4             and ax,[bp-0x2c]
01df0b  F7D2               not dx
01df0d  2356D2             and dx,[bp-0x2e]
01df10  0BD0               or dx,ax
01df12  8AC6               mov al,dh
01df14  32E4               xor ah,ah
01df16  D3C8               ror ax,cl
01df18  263105             xor [es:di],ax
01df1b  8AC2               mov al,dl
01df1d  32E4               xor ah,ah
01df1f  D3C8               ror ax,cl
01df21  26314501           xor [es:di+0x1],ax
01df25  47                 inc di
01df26  47                 inc di
01df27  4B                 dec bx
01df28  75AD               jnz 0x1ded7
01df2a  5B                 pop bx
01df2b  5F                 pop di
01df2c  0376E4             add si,[bp-0x1c]
01df2f  037EFC             add di,[bp-0x4]
01df32  8176FC50C0         xor word [bp-0x4],0xc050
01df37  FF4EF4             dec word [bp-0xc]
01df3a  7599               jnz 0x1ded5
01df3c  E9E000             jmp 0x1e01f
01df3f  8B5EF2             mov bx,[bp-0xe]
01df42  57                 push di
01df43  53                 push bx
01df44  8A04               mov al,[si]
01df46  33D2               xor dx,dx
01df48  B408               mov ah,0x8
01df4a  D0E8               shr al,1
01df4c  D1DA               rcr dx,1
01df4e  D1FA               sar dx,1
01df50  FECC               dec ah
01df52  75F6               jnz 0x1df4a
01df54  F746D02000         test word [bp-0x30],0x20
01df59  7418               jz 0x1df73
01df5b  2356D4             and dx,[bp-0x2c]
01df5e  8AC6               mov al,dh
01df60  32E4               xor ah,ah
01df62  D3C8               ror ax,cl
01df64  262105             and [es:di],ax
01df67  8AC2               mov al,dl
01df69  32E4               xor ah,ah
01df6b  D3C8               ror ax,cl
01df6d  26214501           and [es:di+0x1],ax
01df71  EB1F               jmp short 0xdf92
01df73  8BC2               mov ax,dx
01df75  2346D4             and ax,[bp-0x2c]
01df78  F7D2               not dx
01df7a  2356D2             and dx,[bp-0x2e]
01df7d  0BD0               or dx,ax
01df7f  8AC6               mov al,dh
01df81  32E4               xor ah,ah
01df83  D3C8               ror ax,cl
01df85  262105             and [es:di],ax
01df88  8AC2               mov al,dl
01df8a  32E4               xor ah,ah
01df8c  D3C8               ror ax,cl
01df8e  26214501           and [es:di+0x1],ax
01df92  47                 inc di
01df93  47                 inc di
01df94  4B                 dec bx
01df95  75AD               jnz 0x1df44
01df97  5B                 pop bx
01df98  5F                 pop di
01df99  0376E4             add si,[bp-0x1c]
01df9c  037EFC             add di,[bp-0x4]
01df9f  8176FC50C0         xor word [bp-0x4],0xc050
01dfa4  FF4EF4             dec word [bp-0xc]
01dfa7  7599               jnz 0x1df42
01dfa9  EB74               jmp short 0xe01f
01dfab  8B5EF2             mov bx,[bp-0xe]
01dfae  57                 push di
01dfaf  53                 push bx
01dfb0  8A04               mov al,[si]
01dfb2  33D2               xor dx,dx
01dfb4  B408               mov ah,0x8
01dfb6  D0E8               shr al,1
01dfb8  D1DA               rcr dx,1
01dfba  D1FA               sar dx,1
01dfbc  FECC               dec ah
01dfbe  75F6               jnz 0x1dfb6
01dfc0  F746D02000         test word [bp-0x30],0x20
01dfc5  7418               jz 0x1dfdf
01dfc7  2356D4             and dx,[bp-0x2c]
01dfca  8AC6               mov al,dh
01dfcc  32E4               xor ah,ah
01dfce  D3C8               ror ax,cl
01dfd0  260905             or [es:di],ax
01dfd3  8AC2               mov al,dl
01dfd5  32E4               xor ah,ah
01dfd7  D3C8               ror ax,cl
01dfd9  26094501           or [es:di+0x1],ax
01dfdd  EB1F               jmp short 0xdffe
01dfdf  8BC2               mov ax,dx
01dfe1  2346D4             and ax,[bp-0x2c]
01dfe4  F7D2               not dx
01dfe6  2356D2             and dx,[bp-0x2e]
01dfe9  0BD0               or dx,ax
01dfeb  8AC6               mov al,dh
01dfed  32E4               xor ah,ah
01dfef  D3C8               ror ax,cl
01dff1  260905             or [es:di],ax
01dff4  8AC2               mov al,dl
01dff6  32E4               xor ah,ah
01dff8  D3C8               ror ax,cl
01dffa  26094501           or [es:di+0x1],ax
01dffe  47                 inc di
01dfff  47                 inc di
01e000  4B                 dec bx
01e001  75AD               jnz 0x1dfb0
01e003  5B                 pop bx
01e004  5F                 pop di
01e005  0376E4             add si,[bp-0x1c]
01e008  037EFC             add di,[bp-0x4]
01e00b  8176FC50C0         xor word [bp-0x4],0xc050
01e010  FF4EF4             dec word [bp-0xc]
01e013  7599               jnz 0x1dfae
01e015  F746D00500         test word [bp-0x30],0x5
01e01a  7503               jnz 0x1e01f
01e01c  E9A900             jmp 0x1e0c8
01e01f  8B46D8             mov ax,[bp-0x28]
01e022  50                 push ax
01e023  9A9A01651C         call 0x1c65:0x19a
01e028  8BF3               mov si,bx
01e02a  8BC2               mov ax,dx
01e02c  8ED8               mov ds,ax
01e02e  F746D00400         test word [bp-0x30],0x4
01e033  746F               jz 0x1e0a4
01e035  8B5608             mov dx,[bp+0x8]
01e038  B102               mov cl,0x2
01e03a  D3EA               shr dx,cl
01e03c  8B4606             mov ax,[bp+0x6]
01e03f  0346CE             add ax,[bp-0x32]
01e042  50                 push ax
01e043  D1E8               shr ax,1
01e045  B104               mov cl,0x4
01e047  D3E0               shl ax,cl
01e049  03D0               add dx,ax
01e04b  D1E0               shl ax,1
01e04d  D1E0               shl ax,1
01e04f  03D0               add dx,ax
01e051  58                 pop ax
01e052  A90100             test ax,0x1
01e055  7404               jz 0x1e05b
01e057  81C20020           add dx,0x2000
01e05b  8BFA               mov di,dx
01e05d  81F900FF           cmp cx,0xff00
01e061  7512               jnz 0x1e075
01e063  8B4EF2             mov cx,[bp-0xe]
01e066  B8FFFF             mov ax,0xffff
01e069  2346D4             and ax,[bp-0x2c]
01e06c  268905             mov [es:di],ax
01e06f  47                 inc di
01e070  47                 inc di
01e071  E2F3               loop 0xe066
01e073  EB2F               jmp short 0xe0a4
01e075  8B5EF2             mov bx,[bp-0xe]
01e078  8B4EF6             mov cx,[bp-0xa]
01e07b  BA00FF             mov dx,0xff00
01e07e  D3CA               ror dx,cl
01e080  B800FF             mov ax,0xff00
01e083  D3C8               ror ax,cl
01e085  262105             and [es:di],ax
01e088  26214501           and [es:di+0x1],ax
01e08c  BAFFFF             mov dx,0xffff
01e08f  2356D4             and dx,[bp-0x2c]
01e092  8AC6               mov al,dh
01e094  32E4               xor ah,ah
01e096  D3C8               ror ax,cl
01e098  260905             or [es:di],ax
01e09b  26094501           or [es:di+0x1],ax
01e09f  47                 inc di
01e0a0  47                 inc di
01e0a1  4B                 dec bx
01e0a2  75DC               jnz 0x1e080
01e0a4  F746D00100         test word [bp-0x30],0x1
01e0a9  741D               jz 0x1e0c8
01e0ab  C7440E2000         mov word [si+0xe],0x20
01e0b0  8B460A             mov ax,[bp+0xa]
01e0b3  50                 push ax
01e0b4  8B4608             mov ax,[bp+0x8]
01e0b7  40                 inc ax
01e0b8  50                 push ax
01e0b9  8B4606             mov ax,[bp+0x6]
01e0bc  50                 push ax
01e0bd  9A0600821F         call 0x1f82:0x6
01e0c2  8B46D0             mov ax,[bp-0x30]
01e0c5  89440E             mov [si+0xe],ax
01e0c8  C746FE0000         mov word [bp-0x2],0x0
01e0cd  8B46FE             mov ax,[bp-0x2]
01e0d0  5F                 pop di
01e0d1  5E                 pop si
01e0d2  07                 pop es
01e0d3  1F                 pop ds
01e0d4  8BE5               mov sp,bp
01e0d6  5D                 pop bp
01e0d7  CA0600             retf 0x6
01e0da  C746F8FFFF         mov word [bp-0x8],0xffff
01e0df  837ED400           cmp word [bp-0x2c],byte +0x0
01e0e3  740A               jz 0x1e0ef
01e0e5  C746F80000         mov word [bp-0x8],0x0
01e0ea  C746D4FFFF         mov word [bp-0x2c],0xffff
01e0ef  C746F05000         mov word [bp-0x10],0x50
01e0f4  8B5608             mov dx,[bp+0x8]
01e0f7  B103               mov cl,0x3
01e0f9  D3EA               shr dx,cl
01e0fb  8B4606             mov ax,[bp+0x6]
01e0fe  D1E8               shr ax,1
01e100  B104               mov cl,0x4
01e102  D3E0               shl ax,cl
01e104  03D0               add dx,ax
01e106  D1E0               shl ax,1
01e108  D1E0               shl ax,1
01e10a  03D0               add dx,ax
01e10c  BB0020             mov bx,0x2000
01e10f  8B4606             mov ax,[bp+0x6]
01e112  A90100             test ax,0x1
01e115  7405               jz 0x1e11c
01e117  03D3               add dx,bx
01e119  BB50E0             mov bx,0xe050
01e11c  895EFC             mov [bp-0x4],bx
01e11f  8956CC             mov [bp-0x34],dx
01e122  8B46DC             mov ax,[bp-0x24]
01e125  B107               mov cl,0x7
01e127  32C8               xor cl,al
01e129  FEC1               inc cl
01e12b  80E107             and cl,0x7
01e12e  B5FF               mov ch,0xff
01e130  D2E5               shl ch,cl
01e132  32C9               xor cl,cl
01e134  894EF6             mov [bp-0xa],cx
01e137  8BD8               mov bx,ax
01e139  B103               mov cl,0x3
01e13b  D3E8               shr ax,cl
01e13d  8946F2             mov [bp-0xe],ax
01e140  D3E0               shl ax,cl
01e142  3BC3               cmp ax,bx
01e144  7403               jz 0x1e149
01e146  FF46F2             inc word [bp-0xe]
01e149  8B4452             mov ax,[si+0x52]
01e14c  8946F4             mov [bp-0xc],ax
01e14f  8B4608             mov ax,[bp+0x8]
01e152  32E4               xor ah,ah
01e154  2407               and al,0x7
01e156  0946F6             or [bp-0xa],ax
01e159  268B451E           mov ax,[es:di+0x1e]
01e15d  8EC0               mov es,ax
01e15f  8B7ECC             mov di,[bp-0x34]
01e162  8B4450             mov ax,[si+0x50]
01e165  2B46F2             sub ax,[bp-0xe]
01e168  8946E4             mov [bp-0x1c],ax
01e16b  8B444E             mov ax,[si+0x4e]
01e16e  8ED8               mov ds,ax
01e170  8B76DE             mov si,[bp-0x22]
01e173  8B4EF6             mov cx,[bp-0xa]
01e176  FC                 cld
01e177  8B46D6             mov ax,[bp-0x2a]
01e17a  3D0000             cmp ax,0x0
01e17d  7413               jz 0x1e192
01e17f  3D0300             cmp ax,0x3
01e182  7503               jnz 0x1e187
01e184  E9A600             jmp 0x1e22d
01e187  3D0100             cmp ax,0x1
01e18a  7503               jnz 0x1e18f
01e18c  E9C600             jmp 0x1e255
01e18f  E9FF00             jmp 0x1e291
01e192  81F900FF           cmp cx,0xff00
01e196  7540               jnz 0x1e1d8
01e198  8B4EF2             mov cx,[bp-0xe]
01e19b  57                 push di
01e19c  51                 push cx
01e19d  F746D02000         test word [bp-0x30],0x20
01e1a2  7413               jz 0x1e1b7
01e1a4  8A04               mov al,[si]
01e1a6  8AE0               mov ah,al
01e1a8  F6D4               not ah
01e1aa  262025             and [es:di],ah
01e1ad  3246F8             xor al,[bp-0x8]
01e1b0  2204               and al,[si]
01e1b2  260805             or [es:di],al
01e1b5  EB08               jmp short 0xe1bf
01e1b7  8A04               mov al,[si]
01e1b9  3246F8             xor al,[bp-0x8]
01e1bc  268805             mov [es:di],al
01e1bf  46                 inc si
01e1c0  47                 inc di
01e1c1  E2DA               loop 0xe19d
01e1c3  59                 pop cx
01e1c4  5F                 pop di
01e1c5  037EFC             add di,[bp-0x4]
01e1c8  8176FC50C0         xor word [bp-0x4],0xc050
01e1cd  0376E4             add si,[bp-0x1c]
01e1d0  FF4EF4             dec word [bp-0xc]
01e1d3  75C6               jnz 0x1e19b
01e1d5  E9E900             jmp 0x1e2c1
01e1d8  8B5EF2             mov bx,[bp-0xe]
01e1db  BA00FF             mov dx,0xff00
01e1de  D3CA               ror dx,cl
01e1e0  57                 push di
01e1e1  53                 push bx
01e1e2  F746D02000         test word [bp-0x30],0x20
01e1e7  741B               jz 0x1e204
01e1e9  8A04               mov al,[si]
01e1eb  32E4               xor ah,ah
01e1ed  D3C8               ror ax,cl
01e1ef  F7D0               not ax
01e1f1  262105             and [es:di],ax
01e1f4  8A04               mov al,[si]
01e1f6  3246F8             xor al,[bp-0x8]
01e1f9  2204               and al,[si]
01e1fb  32E4               xor ah,ah
01e1fd  D3C8               ror ax,cl
01e1ff  260905             or [es:di],ax
01e202  EB0F               jmp short 0xe213
01e204  262115             and [es:di],dx
01e207  8A04               mov al,[si]
01e209  3246F8             xor al,[bp-0x8]
01e20c  32E4               xor ah,ah
01e20e  D3C8               ror ax,cl
01e210  260905             or [es:di],ax
01e213  46                 inc si
01e214  47                 inc di
01e215  4B                 dec bx
01e216  75CA               jnz 0x1e1e2
01e218  5B                 pop bx
01e219  5F                 pop di
01e21a  037EFC             add di,[bp-0x4]
01e21d  8176FC50C0         xor word [bp-0x4],0xc050
01e222  0376E4             add si,[bp-0x1c]
01e225  FF4EF4             dec word [bp-0xc]
01e228  75B6               jnz 0x1e1e0
01e22a  E99400             jmp 0x1e2c1
01e22d  8B5EF2             mov bx,[bp-0xe]
01e230  57                 push di
01e231  53                 push bx
01e232  AC                 lodsb
01e233  3246F8             xor al,[bp-0x8]
01e236  32E4               xor ah,ah
01e238  D3C8               ror ax,cl
01e23a  263105             xor [es:di],ax
01e23d  47                 inc di
01e23e  4B                 dec bx
01e23f  75F1               jnz 0x1e232
01e241  5B                 pop bx
01e242  5F                 pop di
01e243  0376E4             add si,[bp-0x1c]
01e246  037EFC             add di,[bp-0x4]
01e249  8176FC50C0         xor word [bp-0x4],0xc050
01e24e  FF4EF4             dec word [bp-0xc]
01e251  75DD               jnz 0x1e230
01e253  EB6C               jmp short 0xe2c1
01e255  F6D5               not ch
01e257  8B5EF2             mov bx,[bp-0xe]
01e25a  4B                 dec bx
01e25b  57                 push di
01e25c  85DB               test bx,bx
01e25e  7411               jz 0x1e271
01e260  53                 push bx
01e261  AC                 lodsb
01e262  3246F8             xor al,[bp-0x8]
01e265  B4FF               mov ah,0xff
01e267  D3C8               ror ax,cl
01e269  262105             and [es:di],ax
01e26c  47                 inc di
01e26d  4B                 dec bx
01e26e  75F1               jnz 0x1e261
01e270  5B                 pop bx
01e271  AC                 lodsb
01e272  3246F8             xor al,[bp-0x8]
01e275  22C5               and al,ch
01e277  B4FF               mov ah,0xff
01e279  D3C8               ror ax,cl
01e27b  262105             and [es:di],ax
01e27e  0376E4             add si,[bp-0x1c]
01e281  5F                 pop di
01e282  037EFC             add di,[bp-0x4]
01e285  8176FC50C0         xor word [bp-0x4],0xc050
01e28a  FF4EF4             dec word [bp-0xc]
01e28d  75CC               jnz 0x1e25b
01e28f  EB30               jmp short 0xe2c1
01e291  8B5EF2             mov bx,[bp-0xe]
01e294  57                 push di
01e295  53                 push bx
01e296  AC                 lodsb
01e297  3246F8             xor al,[bp-0x8]
01e29a  32E4               xor ah,ah
01e29c  D3C8               ror ax,cl
01e29e  260905             or [es:di],ax
01e2a1  47                 inc di
01e2a2  4B                 dec bx
01e2a3  75F1               jnz 0x1e296
01e2a5  0376E4             add si,[bp-0x1c]
01e2a8  5B                 pop bx
01e2a9  5F                 pop di
01e2aa  037EFC             add di,[bp-0x4]
01e2ad  8176FC50C0         xor word [bp-0x4],0xc050
01e2b2  FF4EF4             dec word [bp-0xc]
01e2b5  75DD               jnz 0x1e294
01e2b7  F746D00500         test word [bp-0x30],0x5
01e2bc  7503               jnz 0x1e2c1
01e2be  E9A500             jmp 0x1e366
01e2c1  8B46D8             mov ax,[bp-0x28]
01e2c4  50                 push ax
01e2c5  9A9A01651C         call 0x1c65:0x19a
01e2ca  8BF3               mov si,bx
01e2cc  8BC2               mov ax,dx
01e2ce  8ED8               mov ds,ax
01e2d0  F746D00400         test word [bp-0x30],0x4
01e2d5  746B               jz 0x1e342
01e2d7  8B5608             mov dx,[bp+0x8]
01e2da  B103               mov cl,0x3
01e2dc  D3EA               shr dx,cl
01e2de  8B4606             mov ax,[bp+0x6]
01e2e1  0346CE             add ax,[bp-0x32]
01e2e4  50                 push ax
01e2e5  D1E8               shr ax,1
01e2e7  B104               mov cl,0x4
01e2e9  D3E0               shl ax,cl
01e2eb  03D0               add dx,ax
01e2ed  D1E0               shl ax,1
01e2ef  D1E0               shl ax,1
01e2f1  03D0               add dx,ax
01e2f3  58                 pop ax
01e2f4  A90100             test ax,0x1
01e2f7  7404               jz 0x1e2fd
01e2f9  81C20020           add dx,0x2000
01e2fd  8BFA               mov di,dx
01e2ff  81F900FF           cmp cx,0xff00
01e303  7517               jnz 0x1e31c
01e305  8B4EF2             mov cx,[bp-0xe]
01e308  B0FF               mov al,0xff
01e30a  8AE0               mov ah,al
01e30c  F6D4               not ah
01e30e  262025             and [es:di],ah
01e311  3246F8             xor al,[bp-0x8]
01e314  260805             or [es:di],al
01e317  47                 inc di
01e318  E2EE               loop 0xe308
01e31a  EB26               jmp short 0xe342
01e31c  8B5EF2             mov bx,[bp-0xe]
01e31f  8B4EF6             mov cx,[bp-0xa]
01e322  BA00FF             mov dx,0xff00
01e325  D3CA               ror dx,cl
01e327  B0FF               mov al,0xff
01e329  32E4               xor ah,ah
01e32b  D3C8               ror ax,cl
01e32d  F7D0               not ax
01e32f  262105             and [es:di],ax
01e332  B0FF               mov al,0xff
01e334  3246F8             xor al,[bp-0x8]
01e337  32E4               xor ah,ah
01e339  D3C8               ror ax,cl
01e33b  260905             or [es:di],ax
01e33e  47                 inc di
01e33f  4B                 dec bx
01e340  75E5               jnz 0x1e327
01e342  F746D00100         test word [bp-0x30],0x1
01e347  741D               jz 0x1e366
01e349  C7440E2000         mov word [si+0xe],0x20
01e34e  8B460A             mov ax,[bp+0xa]
01e351  50                 push ax
01e352  8B4608             mov ax,[bp+0x8]
01e355  40                 inc ax
01e356  50                 push ax
01e357  8B4606             mov ax,[bp+0x6]
01e35a  50                 push ax
01e35b  9A0600821F         call 0x1f82:0x6
01e360  8B46D0             mov ax,[bp-0x30]
01e363  89440E             mov [si+0xe],ax
01e366  C746FE0000         mov word [bp-0x2],0x0
01e36b  8B46FE             mov ax,[bp-0x2]
01e36e  5F                 pop di
01e36f  5E                 pop si
01e370  07                 pop es
01e371  1F                 pop ds
01e372  8BE5               mov sp,bp
01e374  5D                 pop bp
01e375  CA0600             retf 0x6
01e378  268B4518           mov ax,[es:di+0x18]
01e37c  B103               mov cl,0x3
01e37e  D3E8               shr ax,cl
01e380  8946F0             mov [bp-0x10],ax
01e383  B002               mov al,0x2
01e385  B40F               mov ah,0xf
01e387  BAC403             mov dx,0x3c4
01e38a  EF                 out dx,ax
01e38b  268B4520           mov ax,[es:di+0x20]
01e38f  8B5ECA             mov bx,[bp-0x36]
01e392  F7E3               mul bx
01e394  8BD0               mov dx,ax
01e396  8B4608             mov ax,[bp+0x8]
01e399  B103               mov cl,0x3
01e39b  D3E8               shr ax,cl
01e39d  03D0               add dx,ax
01e39f  8B4606             mov ax,[bp+0x6]
01e3a2  837EF050           cmp word [bp-0x10],byte +0x50
01e3a6  7414               jz 0x1e3bc
01e3a8  837EF064           cmp word [bp-0x10],byte +0x64
01e3ac  741C               jz 0x1e3ca
01e3ae  B103               mov cl,0x3
01e3b0  D3E0               shl ax,cl
01e3b2  03D0               add dx,ax
01e3b4  D1E0               shl ax,1
01e3b6  D1E0               shl ax,1
01e3b8  03D0               add dx,ax
01e3ba  EB20               jmp short 0xe3dc
01e3bc  B104               mov cl,0x4
01e3be  D3E0               shl ax,cl
01e3c0  03D0               add dx,ax
01e3c2  D1E0               shl ax,1
01e3c4  D1E0               shl ax,1
01e3c6  03D0               add dx,ax
01e3c8  EB12               jmp short 0xe3dc
01e3ca  D1E0               shl ax,1
01e3cc  D1E0               shl ax,1
01e3ce  03D0               add dx,ax
01e3d0  D1E0               shl ax,1
01e3d2  D1E0               shl ax,1
01e3d4  D1E0               shl ax,1
01e3d6  03D0               add dx,ax
01e3d8  D1E0               shl ax,1
01e3da  03D0               add dx,ax
01e3dc  8956CC             mov [bp-0x34],dx
01e3df  8B46DC             mov ax,[bp-0x24]
01e3e2  B107               mov cl,0x7
01e3e4  32C8               xor cl,al
01e3e6  FEC1               inc cl
01e3e8  80E107             and cl,0x7
01e3eb  B5FF               mov ch,0xff
01e3ed  D2E5               shl ch,cl
01e3ef  32C9               xor cl,cl
01e3f1  894EF6             mov [bp-0xa],cx
01e3f4  8BD8               mov bx,ax
01e3f6  B103               mov cl,0x3
01e3f8  D3E8               shr ax,cl
01e3fa  8946F2             mov [bp-0xe],ax
01e3fd  D3E0               shl ax,cl
01e3ff  3BC3               cmp ax,bx
01e401  7403               jz 0x1e406
01e403  FF46F2             inc word [bp-0xe]
01e406  8B4450             mov ax,[si+0x50]
01e409  8946EE             mov [bp-0x12],ax
01e40c  2B46F2             sub ax,[bp-0xe]
01e40f  8946E4             mov [bp-0x1c],ax
01e412  8B4452             mov ax,[si+0x52]
01e415  8946F4             mov [bp-0xc],ax
01e418  8B4608             mov ax,[bp+0x8]
01e41b  32E4               xor ah,ah
01e41d  3407               xor al,0x7
01e41f  FEC0               inc al
01e421  2407               and al,0x7
01e423  0946F6             or [bp-0xa],ax
01e426  268B451E           mov ax,[es:di+0x1e]
01e42a  8EC0               mov es,ax
01e42c  8B7ECC             mov di,[bp-0x34]
01e42f  8B5ED6             mov bx,[bp-0x2a]
01e432  B103               mov cl,0x3
01e434  D3E3               shl bx,cl
01e436  B003               mov al,0x3
01e438  8AE3               mov ah,bl
01e43a  BACE03             mov dx,0x3ce
01e43d  EF                 out dx,ax
01e43e  B005               mov al,0x5
01e440  B40A               mov ah,0xa
01e442  BACE03             mov dx,0x3ce
01e445  EF                 out dx,ax
01e446  B007               mov al,0x7
01e448  B400               mov ah,0x0
01e44a  BACE03             mov dx,0x3ce
01e44d  EF                 out dx,ax
01e44e  8B444E             mov ax,[si+0x4e]
01e451  8ED8               mov ds,ax
01e453  8B76DE             mov si,[bp-0x22]
01e456  8B4EF6             mov cx,[bp-0xa]
01e459  FC                 cld
01e45a  81F900FF           cmp cx,0xff00
01e45e  7402               jz 0x1e462
01e460  EB37               jmp short 0xe499
01e462  8B4EF2             mov cx,[bp-0xe]
01e465  8A7ED4             mov bh,[bp-0x2c]
01e468  8A5ED2             mov bl,[bp-0x2e]
01e46b  BACE03             mov dx,0x3ce
01e46e  B008               mov al,0x8
01e470  57                 push di
01e471  51                 push cx
01e472  8A24               mov ah,[si]
01e474  EF                 out dx,ax
01e475  26203D             and [es:di],bh
01e478  F746D02000         test word [bp-0x30],0x20
01e47d  7506               jnz 0x1e485
01e47f  F6D4               not ah
01e481  EF                 out dx,ax
01e482  26201D             and [es:di],bl
01e485  46                 inc si
01e486  47                 inc di
01e487  E2E9               loop 0xe472
01e489  59                 pop cx
01e48a  5F                 pop di
01e48b  0376E4             add si,[bp-0x1c]
01e48e  037EF0             add di,[bp-0x10]
01e491  FF4EF4             dec word [bp-0xc]
01e494  75DA               jnz 0x1e470
01e496  E9D300             jmp 0x1e56c
01e499  BBFF00             mov bx,0xff
01e49c  8AC5               mov al,ch
01e49e  98                 cbw
01e49f  837EF201           cmp word [bp-0xe],byte +0x1
01e4a3  7506               jnz 0x1e4ab
01e4a5  8ADD               mov bl,ch
01e4a7  8AE5               mov ah,ch
01e4a9  32C0               xor al,al
01e4ab  D3E0               shl ax,cl
01e4ad  D3E3               shl bx,cl
01e4af  8866E2             mov [bp-0x1e],ah
01e4b2  8846E0             mov [bp-0x20],al
01e4b5  887EF6             mov [bp-0xa],bh
01e4b8  8B5EF2             mov bx,[bp-0xe]
01e4bb  BACE03             mov dx,0x3ce
01e4be  B008               mov al,0x8
01e4c0  57                 push di
01e4c1  56                 push si
01e4c2  53                 push bx
01e4c3  AD                 lodsw
01e4c4  4E                 dec si
01e4c5  84C9               test cl,cl
01e4c7  7505               jnz 0x1e4ce
01e4c9  4B                 dec bx
01e4ca  7529               jnz 0x1e4f5
01e4cc  EB4F               jmp short 0xe51d
01e4ce  D3C0               rol ax,cl
01e4d0  53                 push bx
01e4d1  8A7ED4             mov bh,[bp-0x2c]
01e4d4  8A5ED2             mov bl,[bp-0x2e]
01e4d7  50                 push ax
01e4d8  B008               mov al,0x8
01e4da  2266F6             and ah,[bp-0xa]
01e4dd  EF                 out dx,ax
01e4de  26203D             and [es:di],bh
01e4e1  F746D02000         test word [bp-0x30],0x20
01e4e6  7509               jnz 0x1e4f1
01e4e8  F6D4               not ah
01e4ea  2266F6             and ah,[bp-0xa]
01e4ed  EF                 out dx,ax
01e4ee  26201D             and [es:di],bl
01e4f1  58                 pop ax
01e4f2  5B                 pop bx
01e4f3  47                 inc di
01e4f4  4B                 dec bx
01e4f5  4B                 dec bx
01e4f6  7E25               jng 0x1e51d
01e4f8  53                 push bx
01e4f9  8A7ED4             mov bh,[bp-0x2c]
01e4fc  8A5ED2             mov bl,[bp-0x2e]
01e4ff  86E0               xchg ah,al
01e501  B008               mov al,0x8
01e503  EF                 out dx,ax
01e504  26203D             and [es:di],bh
01e507  F746D02000         test word [bp-0x30],0x20
01e50c  7506               jnz 0x1e514
01e50e  F6D4               not ah
01e510  EF                 out dx,ax
01e511  26201D             and [es:di],bl
01e514  5B                 pop bx
01e515  47                 inc di
01e516  AD                 lodsw
01e517  4E                 dec si
01e518  D3C0               rol ax,cl
01e51a  4B                 dec bx
01e51b  75DB               jnz 0x1e4f8
01e51d  8A7ED4             mov bh,[bp-0x2c]
01e520  8A5ED2             mov bl,[bp-0x2e]
01e523  50                 push ax
01e524  86E0               xchg ah,al
01e526  2266E2             and ah,[bp-0x1e]
01e529  B008               mov al,0x8
01e52b  EF                 out dx,ax
01e52c  26203D             and [es:di],bh
01e52f  F746D02000         test word [bp-0x30],0x20
01e534  7509               jnz 0x1e53f
01e536  F6D4               not ah
01e538  2266E2             and ah,[bp-0x1e]
01e53b  EF                 out dx,ax
01e53c  26201D             and [es:di],bl
01e53f  58                 pop ax
01e540  2266E0             and ah,[bp-0x20]
01e543  B008               mov al,0x8
01e545  EF                 out dx,ax
01e546  26207D01           and [es:di+0x1],bh
01e54a  F746D02000         test word [bp-0x30],0x20
01e54f  750A               jnz 0x1e55b
01e551  F6D4               not ah
01e553  2266E0             and ah,[bp-0x20]
01e556  EF                 out dx,ax
01e557  26205D01           and [es:di+0x1],bl
01e55b  5B                 pop bx
01e55c  5E                 pop si
01e55d  5F                 pop di
01e55e  0376EE             add si,[bp-0x12]
01e561  037EF0             add di,[bp-0x10]
01e564  FF4EF4             dec word [bp-0xc]
01e567  7403               jz 0x1e56c
01e569  E954FF             jmp 0x1e4c0
01e56c  F746D00500         test word [bp-0x30],0x5
01e571  7503               jnz 0x1e576
01e573  E9A300             jmp 0x1e619
01e576  8B46D8             mov ax,[bp-0x28]
01e579  50                 push ax
01e57a  9A9A01651C         call 0x1c65:0x19a
01e57f  8BF3               mov si,bx
01e581  8BC2               mov ax,dx
01e583  8ED8               mov ds,ax
01e585  F746D00400         test word [bp-0x30],0x4
01e58a  7469               jz 0x1e5f5
01e58c  8B46CE             mov ax,[bp-0x32]
01e58f  F766F0             mul word [bp-0x10]
01e592  8B7ECC             mov di,[bp-0x34]
01e595  03F8               add di,ax
01e597  817EF600FF         cmp word [bp-0xa],0xff00
01e59c  7402               jz 0x1e5a0
01e59e  EB16               jmp short 0xe5b6
01e5a0  8B4EF2             mov cx,[bp-0xe]
01e5a3  8A7ED4             mov bh,[bp-0x2c]
01e5a6  B008               mov al,0x8
01e5a8  B4FF               mov ah,0xff
01e5aa  BACE03             mov dx,0x3ce
01e5ad  EF                 out dx,ax
01e5ae  26203D             and [es:di],bh
01e5b1  47                 inc di
01e5b2  E2FA               loop 0xe5ae
01e5b4  EB3F               jmp short 0xe5f5
01e5b6  8B4EF2             mov cx,[bp-0xe]
01e5b9  8B5EF6             mov bx,[bp-0xa]
01e5bc  8A7ED4             mov bh,[bp-0x2c]
01e5bf  BACE03             mov dx,0x3ce
01e5c2  B008               mov al,0x8
01e5c4  B4FF               mov ah,0xff
01e5c6  84DB               test bl,bl
01e5c8  7505               jnz 0x1e5cf
01e5ca  49                 dec cx
01e5cb  750D               jnz 0x1e5da
01e5cd  EB15               jmp short 0xe5e4
01e5cf  50                 push ax
01e5d0  2266F6             and ah,[bp-0xa]
01e5d3  EF                 out dx,ax
01e5d4  26203D             and [es:di],bh
01e5d7  58                 pop ax
01e5d8  47                 inc di
01e5d9  49                 dec cx
01e5da  49                 dec cx
01e5db  7E07               jng 0x1e5e4
01e5dd  EF                 out dx,ax
01e5de  26203D             and [es:di],bh
01e5e1  47                 inc di
01e5e2  E2F9               loop 0xe5dd
01e5e4  50                 push ax
01e5e5  2266E2             and ah,[bp-0x1e]
01e5e8  EF                 out dx,ax
01e5e9  26203D             and [es:di],bh
01e5ec  58                 pop ax
01e5ed  2266E0             and ah,[bp-0x20]
01e5f0  EF                 out dx,ax
01e5f1  26207D01           and [es:di+0x1],bh
01e5f5  F746D00100         test word [bp-0x30],0x1
01e5fa  741D               jz 0x1e619
01e5fc  C7440E2000         mov word [si+0xe],0x20
01e601  8B460A             mov ax,[bp+0xa]
01e604  50                 push ax
01e605  8B4608             mov ax,[bp+0x8]
01e608  40                 inc ax
01e609  50                 push ax
01e60a  8B4606             mov ax,[bp+0x6]
01e60d  50                 push ax
01e60e  9A0600821F         call 0x1f82:0x6
01e613  8B46D0             mov ax,[bp-0x30]
01e616  89440E             mov [si+0xe],ax
01e619  B002               mov al,0x2
01e61b  B40F               mov ah,0xf
01e61d  BAC403             mov dx,0x3c4
01e620  EF                 out dx,ax
01e621  BACE03             mov dx,0x3ce
01e624  B008               mov al,0x8
01e626  B4FF               mov ah,0xff
01e628  EF                 out dx,ax
01e629  B003               mov al,0x3
01e62b  B400               mov ah,0x0
01e62d  EF                 out dx,ax
01e62e  B005               mov al,0x5
01e630  B400               mov ah,0x0
01e632  EF                 out dx,ax
01e633  B007               mov al,0x7
01e635  B40F               mov ah,0xf
01e637  EF                 out dx,ax
01e638  C746FE0000         mov word [bp-0x2],0x0
01e63d  8B46FE             mov ax,[bp-0x2]
01e640  5F                 pop di
01e641  5E                 pop si
01e642  07                 pop es
01e643  1F                 pop ds
01e644  8BE5               mov sp,bp
01e646  5D                 pop bp
01e647  CA0600             retf 0x6
01e64a  268B4518           mov ax,[es:di+0x18]
01e64e  8946F0             mov [bp-0x10],ax
01e651  8B4606             mov ax,[bp+0x6]
01e654  86E0               xchg ah,al
01e656  8BD0               mov dx,ax
01e658  D1E8               shr ax,1
01e65a  D1E8               shr ax,1
01e65c  03D0               add dx,ax
01e65e  8B4608             mov ax,[bp+0x8]
01e661  03D0               add dx,ax
01e663  8B46DC             mov ax,[bp-0x24]
01e666  8BD8               mov bx,ax
01e668  B103               mov cl,0x3
01e66a  D3E8               shr ax,cl
01e66c  8946F2             mov [bp-0xe],ax
01e66f  D3E0               shl ax,cl
01e671  3BC3               cmp ax,bx
01e673  7403               jz 0x1e678
01e675  FF46F2             inc word [bp-0xe]
01e678  8B4452             mov ax,[si+0x52]
01e67b  8946F4             mov [bp-0xc],ax
01e67e  268B451E           mov ax,[es:di+0x1e]
01e682  8EC0               mov es,ax
01e684  8BFA               mov di,dx
01e686  8B5EF0             mov bx,[bp-0x10]
01e689  2B5EDC             sub bx,[bp-0x24]
01e68c  8B5450             mov dx,[si+0x50]
01e68f  2B56F2             sub dx,[bp-0xe]
01e692  8B444E             mov ax,[si+0x4e]
01e695  8ED8               mov ds,ax
01e697  8B76DE             mov si,[bp-0x22]
01e69a  FC                 cld
01e69b  8B46D6             mov ax,[bp-0x2a]
01e69e  3D0000             cmp ax,0x0
01e6a1  740D               jz 0x1e6b0
01e6a3  3D0300             cmp ax,0x3
01e6a6  7445               jz 0x1e6ed
01e6a8  3D0100             cmp ax,0x1
01e6ab  747C               jz 0x1e729
01e6ad  E9B500             jmp 0x1e765
01e6b0  8B4EDC             mov cx,[bp-0x24]
01e6b3  51                 push cx
01e6b4  83F908             cmp cx,byte +0x8
01e6b7  7603               jna 0x1e6bc
01e6b9  B90800             mov cx,0x8
01e6bc  AC                 lodsb
01e6bd  8AE0               mov ah,al
01e6bf  8A46D4             mov al,[bp-0x2c]
01e6c2  D0E4               shl ah,1
01e6c4  720A               jc 0x1e6d0
01e6c6  F746D02000         test word [bp-0x30],0x20
01e6cb  7506               jnz 0x1e6d3
01e6cd  8A46D2             mov al,[bp-0x2e]
01e6d0  268805             mov [es:di],al
01e6d3  47                 inc di
01e6d4  E2E9               loop 0xe6bf
01e6d6  59                 pop cx
01e6d7  83F908             cmp cx,byte +0x8
01e6da  7605               jna 0x1e6e1
01e6dc  83E908             sub cx,byte +0x8
01e6df  EBD2               jmp short 0xe6b3
01e6e1  03F2               add si,dx
01e6e3  03FB               add di,bx
01e6e5  FF4EF4             dec word [bp-0xc]
01e6e8  75C6               jnz 0x1e6b0
01e6ea  E9B200             jmp 0x1e79f
01e6ed  8B4EDC             mov cx,[bp-0x24]
01e6f0  51                 push cx
01e6f1  83F908             cmp cx,byte +0x8
01e6f4  7603               jna 0x1e6f9
01e6f6  B90800             mov cx,0x8
01e6f9  AC                 lodsb
01e6fa  8AE0               mov ah,al
01e6fc  8A46D4             mov al,[bp-0x2c]
01e6ff  D0E4               shl ah,1
01e701  720A               jc 0x1e70d
01e703  F746D02000         test word [bp-0x30],0x20
01e708  7506               jnz 0x1e710
01e70a  8A46D2             mov al,[bp-0x2e]
01e70d  263005             xor [es:di],al
01e710  47                 inc di
01e711  E2E9               loop 0xe6fc
01e713  59                 pop cx
01e714  83F908             cmp cx,byte +0x8
01e717  7605               jna 0x1e71e
01e719  83E908             sub cx,byte +0x8
01e71c  EBD2               jmp short 0xe6f0
01e71e  03F2               add si,dx
01e720  03FB               add di,bx
01e722  FF4EF4             dec word [bp-0xc]
01e725  75C6               jnz 0x1e6ed
01e727  EB76               jmp short 0xe79f
01e729  8B4EDC             mov cx,[bp-0x24]
01e72c  51                 push cx
01e72d  83F908             cmp cx,byte +0x8
01e730  7603               jna 0x1e735
01e732  B90800             mov cx,0x8
01e735  AC                 lodsb
01e736  8AE0               mov ah,al
01e738  8A46D4             mov al,[bp-0x2c]
01e73b  D0E4               shl ah,1
01e73d  720A               jc 0x1e749
01e73f  F746D02000         test word [bp-0x30],0x20
01e744  7506               jnz 0x1e74c
01e746  8A46D2             mov al,[bp-0x2e]
01e749  262005             and [es:di],al
01e74c  47                 inc di
01e74d  E2E9               loop 0xe738
01e74f  59                 pop cx
01e750  83F908             cmp cx,byte +0x8
01e753  7605               jna 0x1e75a
01e755  83E908             sub cx,byte +0x8
01e758  EBD2               jmp short 0xe72c
01e75a  03F2               add si,dx
01e75c  03FB               add di,bx
01e75e  FF4EF4             dec word [bp-0xc]
01e761  75C6               jnz 0x1e729
01e763  EB3A               jmp short 0xe79f
01e765  8B4EDC             mov cx,[bp-0x24]
01e768  51                 push cx
01e769  83F908             cmp cx,byte +0x8
01e76c  7603               jna 0x1e771
01e76e  B90800             mov cx,0x8
01e771  AC                 lodsb
01e772  8AE0               mov ah,al
01e774  8A46D4             mov al,[bp-0x2c]
01e777  D0E4               shl ah,1
01e779  720A               jc 0x1e785
01e77b  F746D02000         test word [bp-0x30],0x20
01e780  7506               jnz 0x1e788
01e782  8A46D2             mov al,[bp-0x2e]
01e785  260805             or [es:di],al
01e788  47                 inc di
01e789  E2E9               loop 0xe774
01e78b  59                 pop cx
01e78c  83F908             cmp cx,byte +0x8
01e78f  7605               jna 0x1e796
01e791  83E908             sub cx,byte +0x8
01e794  EBD2               jmp short 0xe768
01e796  03F2               add si,dx
01e798  03FB               add di,bx
01e79a  FF4EF4             dec word [bp-0xc]
01e79d  75C6               jnz 0x1e765
01e79f  F746D00500         test word [bp-0x30],0x5
01e7a4  7502               jnz 0x1e7a8
01e7a6  EB58               jmp short 0xe800
01e7a8  8B46D8             mov ax,[bp-0x28]
01e7ab  50                 push ax
01e7ac  9A9A01651C         call 0x1c65:0x19a
01e7b1  8BF3               mov si,bx
01e7b3  8BC2               mov ax,dx
01e7b5  8ED8               mov ds,ax
01e7b7  F746D00400         test word [bp-0x30],0x4
01e7bc  741E               jz 0x1e7dc
01e7be  8B4606             mov ax,[bp+0x6]
01e7c1  0346CE             add ax,[bp-0x32]
01e7c4  86E0               xchg ah,al
01e7c6  8BF8               mov di,ax
01e7c8  D1E8               shr ax,1
01e7ca  D1E8               shr ax,1
01e7cc  03F8               add di,ax
01e7ce  8B4608             mov ax,[bp+0x8]
01e7d1  03F8               add di,ax
01e7d3  8B4EDC             mov cx,[bp-0x24]
01e7d6  8A46D4             mov al,[bp-0x2c]
01e7d9  AA                 stosb
01e7da  E2FD               loop 0xe7d9
01e7dc  F746D00100         test word [bp-0x30],0x1
01e7e1  741D               jz 0x1e800
01e7e3  C7440E2000         mov word [si+0xe],0x20
01e7e8  8B460A             mov ax,[bp+0xa]
01e7eb  50                 push ax
01e7ec  8B4608             mov ax,[bp+0x8]
01e7ef  40                 inc ax
01e7f0  50                 push ax
01e7f1  8B4606             mov ax,[bp+0x6]
01e7f4  50                 push ax
01e7f5  9A0600821F         call 0x1f82:0x6
01e7fa  8B46D0             mov ax,[bp-0x30]
01e7fd  89440E             mov [si+0xe],ax
01e800  C746FE0000         mov word [bp-0x2],0x0
01e805  8B46FE             mov ax,[bp-0x2]
01e808  5F                 pop di
01e809  5E                 pop si
01e80a  07                 pop es
01e80b  1F                 pop ds
01e80c  8BE5               mov sp,bp
01e80e  5D                 pop bp
01e80f  CA0600             retf 0x6
01e812  C746F8FFFF         mov word [bp-0x8],0xffff
01e817  837ED400           cmp word [bp-0x2c],byte +0x0
01e81b  740A               jz 0x1e827
01e81d  C746F80000         mov word [bp-0x8],0x0
01e822  C746D4FFFF         mov word [bp-0x2c],0xffff
01e827  C746F05A00         mov word [bp-0x10],0x5a
01e82c  8B4606             mov ax,[bp+0x6]
01e82f  32E4               xor ah,ah
01e831  2403               and al,0x3
01e833  C646FA04           mov byte [bp-0x6],0x4
01e837  2846FA             sub [bp-0x6],al
01e83a  268B4520           mov ax,[es:di+0x20]
01e83e  8B5ECA             mov bx,[bp-0x36]
01e841  F7E3               mul bx
01e843  8BC8               mov cx,ax
01e845  8B4606             mov ax,[bp+0x6]
01e848  8B5E08             mov bx,[bp+0x8]
01e84b  D1E8               shr ax,1
01e84d  D1DB               rcr bx,1
01e84f  D1E8               shr ax,1
01e851  D1DB               rcr bx,1
01e853  D1EB               shr bx,1
01e855  B45A               mov ah,0x5a
01e857  F6E4               mul ah
01e859  03D8               add bx,ax
01e85b  03CB               add cx,bx
01e85d  8BD1               mov dx,cx
01e85f  8956CC             mov [bp-0x34],dx
01e862  8B46DC             mov ax,[bp-0x24]
01e865  8AC8               mov cl,al
01e867  80F107             xor cl,0x7
01e86a  FEC1               inc cl
01e86c  80E107             and cl,0x7
01e86f  B5FF               mov ch,0xff
01e871  D2E5               shl ch,cl
01e873  32C9               xor cl,cl
01e875  894EF6             mov [bp-0xa],cx
01e878  8BD8               mov bx,ax
01e87a  B103               mov cl,0x3
01e87c  D3E8               shr ax,cl
01e87e  8946F2             mov [bp-0xe],ax
01e881  D3E0               shl ax,cl
01e883  3BC3               cmp ax,bx
01e885  7403               jz 0x1e88a
01e887  FF46F2             inc word [bp-0xe]
01e88a  8B4452             mov ax,[si+0x52]
01e88d  8946F4             mov [bp-0xc],ax
01e890  8B4608             mov ax,[bp+0x8]
01e893  32E4               xor ah,ah
01e895  2407               and al,0x7
01e897  0946F6             or [bp-0xa],ax
01e89a  268B451E           mov ax,[es:di+0x1e]
01e89e  8EC0               mov es,ax
01e8a0  8B7ECC             mov di,[bp-0x34]
01e8a3  8B4450             mov ax,[si+0x50]
01e8a6  2B46F2             sub ax,[bp-0xe]
01e8a9  8946E4             mov [bp-0x1c],ax
01e8ac  8B444E             mov ax,[si+0x4e]
01e8af  8ED8               mov ds,ax
01e8b1  8B76DE             mov si,[bp-0x22]
01e8b4  8B4EF6             mov cx,[bp-0xa]
01e8b7  FC                 cld
01e8b8  8B46D6             mov ax,[bp-0x2a]
01e8bb  3D0000             cmp ax,0x0
01e8be  7413               jz 0x1e8d3
01e8c0  3D0300             cmp ax,0x3
01e8c3  7503               jnz 0x1e8c8
01e8c5  E9B800             jmp 0x1e980
01e8c8  3D0100             cmp ax,0x1
01e8cb  7503               jnz 0x1e8d0
01e8cd  E9E100             jmp 0x1e9b1
01e8d0  E92301             jmp 0x1e9f6
01e8d3  81F900FF           cmp cx,0xff00
01e8d7  7549               jnz 0x1e922
01e8d9  8B4EF2             mov cx,[bp-0xe]
01e8dc  57                 push di
01e8dd  51                 push cx
01e8de  F746D02000         test word [bp-0x30],0x20
01e8e3  7413               jz 0x1e8f8
01e8e5  8A04               mov al,[si]
01e8e7  8AE0               mov ah,al
01e8e9  F6D4               not ah
01e8eb  262025             and [es:di],ah
01e8ee  3246F8             xor al,[bp-0x8]
01e8f1  2204               and al,[si]
01e8f3  260805             or [es:di],al
01e8f6  EB08               jmp short 0xe900
01e8f8  8A04               mov al,[si]
01e8fa  3246F8             xor al,[bp-0x8]
01e8fd  268805             mov [es:di],al
01e900  46                 inc si
01e901  47                 inc di
01e902  E2DA               loop 0xe8de
01e904  59                 pop cx
01e905  5F                 pop di
01e906  0376E4             add si,[bp-0x1c]
01e909  81C70020           add di,0x2000
01e90d  FE4EFA             dec byte [bp-0x6]
01e910  7508               jnz 0x1e91a
01e912  81EFA67F           sub di,0x7fa6
01e916  C646FA04           mov byte [bp-0x6],0x4
01e91a  FF4EF4             dec word [bp-0xc]
01e91d  75BD               jnz 0x1e8dc
01e91f  E90D01             jmp 0x1ea2f
01e922  8B5EF2             mov bx,[bp-0xe]
01e925  BA00FF             mov dx,0xff00
01e928  D3CA               ror dx,cl
01e92a  57                 push di
01e92b  53                 push bx
01e92c  F746D02000         test word [bp-0x30],0x20
01e931  741B               jz 0x1e94e
01e933  8A04               mov al,[si]
01e935  32E4               xor ah,ah
01e937  D3C8               ror ax,cl
01e939  F7D0               not ax
01e93b  262105             and [es:di],ax
01e93e  8A04               mov al,[si]
01e940  3246F8             xor al,[bp-0x8]
01e943  2204               and al,[si]
01e945  32E4               xor ah,ah
01e947  D3C8               ror ax,cl
01e949  260905             or [es:di],ax
01e94c  EB0F               jmp short 0xe95d
01e94e  262115             and [es:di],dx
01e951  8A04               mov al,[si]
01e953  3246F8             xor al,[bp-0x8]
01e956  32E4               xor ah,ah
01e958  D3C8               ror ax,cl
01e95a  260905             or [es:di],ax
01e95d  46                 inc si
01e95e  47                 inc di
01e95f  4B                 dec bx
01e960  75CA               jnz 0x1e92c
01e962  5B                 pop bx
01e963  5F                 pop di
01e964  0376E4             add si,[bp-0x1c]
01e967  81C70020           add di,0x2000
01e96b  FE4EFA             dec byte [bp-0x6]
01e96e  7508               jnz 0x1e978
01e970  81EFA67F           sub di,0x7fa6
01e974  C646FA04           mov byte [bp-0x6],0x4
01e978  FF4EF4             dec word [bp-0xc]
01e97b  75AD               jnz 0x1e92a
01e97d  E9AF00             jmp 0x1ea2f
01e980  8B5EF2             mov bx,[bp-0xe]
01e983  57                 push di
01e984  53                 push bx
01e985  AC                 lodsb
01e986  3246F8             xor al,[bp-0x8]
01e989  32E4               xor ah,ah
01e98b  D3C8               ror ax,cl
01e98d  263105             xor [es:di],ax
01e990  47                 inc di
01e991  4B                 dec bx
01e992  75F1               jnz 0x1e985
01e994  5B                 pop bx
01e995  5F                 pop di
01e996  0376E4             add si,[bp-0x1c]
01e999  81C70020           add di,0x2000
01e99d  FE4EFA             dec byte [bp-0x6]
01e9a0  7508               jnz 0x1e9aa
01e9a2  81EFA67F           sub di,0x7fa6
01e9a6  C646FA04           mov byte [bp-0x6],0x4
01e9aa  FF4EF4             dec word [bp-0xc]
01e9ad  75D4               jnz 0x1e983
01e9af  EB7E               jmp short 0xea2f
01e9b1  F6D5               not ch
01e9b3  8B5EF2             mov bx,[bp-0xe]
01e9b6  4B                 dec bx
01e9b7  57                 push di
01e9b8  85DB               test bx,bx
01e9ba  7411               jz 0x1e9cd
01e9bc  53                 push bx
01e9bd  AC                 lodsb
01e9be  3246F8             xor al,[bp-0x8]
01e9c1  B4FF               mov ah,0xff
01e9c3  D3C8               ror ax,cl
01e9c5  262105             and [es:di],ax
01e9c8  47                 inc di
01e9c9  4B                 dec bx
01e9ca  75F1               jnz 0x1e9bd
01e9cc  5B                 pop bx
01e9cd  AC                 lodsb
01e9ce  3246F8             xor al,[bp-0x8]
01e9d1  22C5               and al,ch
01e9d3  B4FF               mov ah,0xff
01e9d5  D3C8               ror ax,cl
01e9d7  262105             and [es:di],ax
01e9da  0376E4             add si,[bp-0x1c]
01e9dd  5F                 pop di
01e9de  81C70020           add di,0x2000
01e9e2  FE4EFA             dec byte [bp-0x6]
01e9e5  7508               jnz 0x1e9ef
01e9e7  81EFA67F           sub di,0x7fa6
01e9eb  C646FA04           mov byte [bp-0x6],0x4
01e9ef  FF4EF4             dec word [bp-0xc]
01e9f2  75C3               jnz 0x1e9b7
01e9f4  EB39               jmp short 0xea2f
01e9f6  8B5EF2             mov bx,[bp-0xe]
01e9f9  57                 push di
01e9fa  53                 push bx
01e9fb  AC                 lodsb
01e9fc  3246F8             xor al,[bp-0x8]
01e9ff  32E4               xor ah,ah
01ea01  D3C8               ror ax,cl
01ea03  260905             or [es:di],ax
01ea06  47                 inc di
01ea07  4B                 dec bx
01ea08  75F1               jnz 0x1e9fb
01ea0a  0376E4             add si,[bp-0x1c]
01ea0d  5B                 pop bx
01ea0e  5F                 pop di
01ea0f  81C70020           add di,0x2000
01ea13  FE4EFA             dec byte [bp-0x6]
01ea16  7508               jnz 0x1ea20
01ea18  81EFA67F           sub di,0x7fa6
01ea1c  C646FA04           mov byte [bp-0x6],0x4
01ea20  FF4EF4             dec word [bp-0xc]
01ea23  75D4               jnz 0x1e9f9
01ea25  F746D00500         test word [bp-0x30],0x5
01ea2a  7503               jnz 0x1ea2f
01ea2c  E9B800             jmp 0x1eae7
01ea2f  8B46D8             mov ax,[bp-0x28]
01ea32  50                 push ax
01ea33  9A9A01651C         call 0x1c65:0x19a
01ea38  8BF3               mov si,bx
01ea3a  8BC2               mov ax,dx
01ea3c  8ED8               mov ds,ax
01ea3e  F746D00400         test word [bp-0x30],0x4
01ea43  747E               jz 0x1eac3
01ea45  8B4606             mov ax,[bp+0x6]
01ea48  0346CE             add ax,[bp-0x32]
01ea4b  32E4               xor ah,ah
01ea4d  2403               and al,0x3
01ea4f  C646FA04           mov byte [bp-0x6],0x4
01ea53  2846FA             sub [bp-0x6],al
01ea56  268B4520           mov ax,[es:di+0x20]
01ea5a  8B5ECA             mov bx,[bp-0x36]
01ea5d  F7E3               mul bx
01ea5f  8BC8               mov cx,ax
01ea61  8B4606             mov ax,[bp+0x6]
01ea64  0346CE             add ax,[bp-0x32]
01ea67  8B5E08             mov bx,[bp+0x8]
01ea6a  D1E8               shr ax,1
01ea6c  D1DB               rcr bx,1
01ea6e  D1E8               shr ax,1
01ea70  D1DB               rcr bx,1
01ea72  D1EB               shr bx,1
01ea74  B45A               mov ah,0x5a
01ea76  F6E4               mul ah
01ea78  03D8               add bx,ax
01ea7a  03CB               add cx,bx
01ea7c  8BD1               mov dx,cx
01ea7e  8BFA               mov di,dx
01ea80  81F900FF           cmp cx,0xff00
01ea84  7517               jnz 0x1ea9d
01ea86  8B4EF2             mov cx,[bp-0xe]
01ea89  B0FF               mov al,0xff
01ea8b  8AE0               mov ah,al
01ea8d  F6D4               not ah
01ea8f  262025             and [es:di],ah
01ea92  3246F8             xor al,[bp-0x8]
01ea95  260805             or [es:di],al
01ea98  47                 inc di
01ea99  E2EE               loop 0xea89
01ea9b  EB26               jmp short 0xeac3
01ea9d  8B5EF2             mov bx,[bp-0xe]
01eaa0  8B4EF6             mov cx,[bp-0xa]
01eaa3  BA00FF             mov dx,0xff00
01eaa6  D3CA               ror dx,cl
01eaa8  B0FF               mov al,0xff
01eaaa  32E4               xor ah,ah
01eaac  D3C8               ror ax,cl
01eaae  F7D0               not ax
01eab0  262105             and [es:di],ax
01eab3  B0FF               mov al,0xff
01eab5  3246F8             xor al,[bp-0x8]
01eab8  32E4               xor ah,ah
01eaba  D3C8               ror ax,cl
01eabc  260905             or [es:di],ax
01eabf  47                 inc di
01eac0  4B                 dec bx
01eac1  75E5               jnz 0x1eaa8
01eac3  F746D00100         test word [bp-0x30],0x1
01eac8  741D               jz 0x1eae7
01eaca  C7440E2000         mov word [si+0xe],0x20
01eacf  8B460A             mov ax,[bp+0xa]
01ead2  50                 push ax
01ead3  8B4608             mov ax,[bp+0x8]
01ead6  40                 inc ax
01ead7  50                 push ax
01ead8  8B4606             mov ax,[bp+0x6]
01eadb  50                 push ax
01eadc  9A0600821F         call 0x1f82:0x6
01eae1  8B46D0             mov ax,[bp-0x30]
01eae4  89440E             mov [si+0xe],ax
01eae7  C746FE0000         mov word [bp-0x2],0x0
01eaec  8B46FE             mov ax,[bp-0x2]
01eaef  5F                 pop di
