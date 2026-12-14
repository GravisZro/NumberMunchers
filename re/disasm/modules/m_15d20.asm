015d20  A17A5A             mov ax,[0x5a7a]
015d23  A3F21F             mov [0x1ff2],ax
015d26  8BE5               mov sp,bp
015d28  5D                 pop bp
015d29  CB                 retf
015d2a  55                 push bp
015d2b  8BEC               mov bp,sp
015d2d  33C0               xor ax,ax
015d2f  50                 push ax
015d30  FF7608             push word [bp+0x8]
015d33  FF7606             push word [bp+0x6]
015d36  9A0200DF24         call 0x24df:0x2
015d3b  8BE5               mov sp,bp
015d3d  0BC0               or ax,ax
015d3f  7405               jz 0x15d46
015d41  B8FFFF             mov ax,0xffff
015d44  EB32               jmp short 0x5d78
015d46  803E7D0003         cmp byte [0x7d],0x3
015d4b  7315               jnc 0x15d62
015d4d  B80100             mov ax,0x1
015d50  50                 push ax
015d51  FF7608             push word [bp+0x8]
015d54  FF7606             push word [bp+0x6]
015d57  9A3D008E24         call 0x248e:0x3d
015d5c  8BE5               mov sp,bp
015d5e  EB18               jmp short 0x5d78
015d60  EB16               jmp short 0x5d78
015d62  33C0               xor ax,ax
015d64  50                 push ax
015d65  B82180             mov ax,0x8021
015d68  50                 push ax
015d69  FF7608             push word [bp+0x8]
015d6c  FF7606             push word [bp+0x6]
015d6f  9A3D008E24         call 0x248e:0x3d
015d74  8BE5               mov sp,bp
015d76  EB00               jmp short 0x5d78
015d78  5D                 pop bp
015d79  CB                 retf
015d7a  55                 push bp
015d7b  8BEC               mov bp,sp
015d7d  33C0               xor ax,ax
015d7f  50                 push ax
015d80  FF7608             push word [bp+0x8]
015d83  FF7606             push word [bp+0x6]
015d86  9A0200DF24         call 0x24df:0x2
015d8b  8BE5               mov sp,bp
015d8d  0BC0               or ax,ax
015d8f  7515               jnz 0x15da6
015d91  B80200             mov ax,0x2
015d94  50                 push ax
015d95  FF7608             push word [bp+0x8]
015d98  FF7606             push word [bp+0x6]
015d9b  9A0200DF24         call 0x24df:0x2
015da0  8BE5               mov sp,bp
015da2  0BC0               or ax,ax
015da4  7405               jz 0x15dab
015da6  B8FFFF             mov ax,0xffff
015da9  EB13               jmp short 0x5dbe
015dab  B80480             mov ax,0x8004
015dae  50                 push ax
015daf  FF7608             push word [bp+0x8]
015db2  FF7606             push word [bp+0x6]
015db5  9A3D008E24         call 0x248e:0x3d
015dba  8BE5               mov sp,bp
015dbc  EB00               jmp short 0x5dbe
015dbe  5D                 pop bp
015dbf  CB                 retf
015dc0  55                 push bp
015dc1  8BEC               mov bp,sp
015dc3  1E                 push ds
015dc4  B87003             mov ax,0x370
015dc7  50                 push ax
015dc8  1E                 push ds
015dc9  B82A2B             mov ax,0x2b2a
015dcc  50                 push ax
015dcd  1E                 push ds
015dce  B8292B             mov ax,0x2b29
015dd1  50                 push ax
015dd2  8B5E06             mov bx,[bp+0x6]
015dd5  D1E3               shl bx,1
015dd7  D1E3               shl bx,1
015dd9  FFB7DC2A           push word [bx+0x2adc]
015ddd  FFB7DA2A           push word [bx+0x2ada]
015de1  1E                 push ds
015de2  B8162B             mov ax,0x2b16
015de5  50                 push ax
015de6  9A0100A907         call 0x7a9:0x1
015deb  8BE5               mov sp,bp
015ded  5D                 pop bp
015dee  CB                 retf
015def  55                 push bp
015df0  8BEC               mov bp,sp
015df2  83EC04             sub sp,byte +0x4
015df5  FF760A             push word [bp+0xa]
015df8  FF7608             push word [bp+0x8]
015dfb  1E                 push ds
015dfc  8B4606             mov ax,[bp+0x6]
015dff  BA0D00             mov dx,0xd
015e02  F7E2               mul dx
015e04  05F662             add ax,0x62f6
015e07  50                 push ax
015e08  9A0900FE24         call 0x24fe:0x9
015e0d  83C408             add sp,byte +0x8
015e10  FF760A             push word [bp+0xa]
015e13  FF7608             push word [bp+0x8]
015e16  0E                 push cs
015e17  E810FF             call 0x15d2a
015e1a  83C404             add sp,byte +0x4
015e1d  8946FC             mov [bp-0x4],ax
015e20  837EFCFF           cmp word [bp-0x4],byte -0x1
015e24  752B               jnz 0x15e51
015e26  833E106300         cmp word [0x6310],byte +0x0
015e2b  751A               jnz 0x15e47
015e2d  C70610630200       mov word [0x6310],0x2
015e33  8C1EDC2A           mov [0x2adc],ds
015e37  C706DA2A2B2B       mov word [0x2ada],0x2b2b
015e3d  8C1EE02A           mov [0x2ae0],ds
015e41  C706DE2A432B       mov word [0x2ade],0x2b43
015e47  B80100             mov ax,0x1
015e4a  50                 push ax
015e4b  0E                 push cs
015e4c  E871FF             call 0x15dc0
015e4f  44                 inc sp
015e50  44                 inc sp
015e51  837EFCFF           cmp word [bp-0x4],byte -0x1
015e55  74B9               jz 0x15e10
015e57  833E106300         cmp word [0x6310],byte +0x0
015e5c  7525               jnz 0x15e83
015e5e  837E0601           cmp word [bp+0x6],byte +0x1
015e62  751F               jnz 0x15e83
015e64  C70610630100       mov word [0x6310],0x1
015e6a  8C1EE02A           mov [0x2ae0],ds
015e6e  C706DE2A5B2B       mov word [0x2ade],0x2b5b
015e74  8CDB               mov bx,ds
015e76  8EC3               mov es,bx
015e78  BB5B2B             mov bx,0x2b5b
015e7b  8C06DC2A           mov [0x2adc],es
015e7f  891EDA2A           mov [0x2ada],bx
015e83  B80200             mov ax,0x2
015e86  50                 push ax
015e87  16                 push ss
015e88  8D46FE             lea ax,[bp-0x2]
015e8b  50                 push ax
015e8c  FF76FC             push word [bp-0x4]
015e8f  9A0B00B524         call 0x24b5:0xb
015e94  83C408             add sp,byte +0x8
015e97  8B46FE             mov ax,[bp-0x2]
015e9a  33D2               xor dx,dx
015e9c  52                 push dx
015e9d  50                 push ax
015e9e  9A03024524         call 0x2445:0x203
015ea3  83C404             add sp,byte +0x4
015ea6  8B5E06             mov bx,[bp+0x6]
015ea9  D1E3               shl bx,1
015eab  D1E3               shl bx,1
015ead  8997F062           mov [bx+0x62f0],dx
015eb1  8987EE62           mov [bx+0x62ee],ax
015eb5  33C0               xor ax,ax
015eb7  50                 push ax
015eb8  33C0               xor ax,ax
015eba  50                 push ax
015ebb  50                 push ax
015ebc  FF76FC             push word [bp-0x4]
015ebf  9A0100E324         call 0x24e3:0x1
015ec4  83C408             add sp,byte +0x8
015ec7  FF76FE             push word [bp-0x2]
015eca  8B5E06             mov bx,[bp+0x6]
015ecd  D1E3               shl bx,1
015ecf  D1E3               shl bx,1
015ed1  FFB7F062           push word [bx+0x62f0]
015ed5  FFB7EE62           push word [bx+0x62ee]
015ed9  FF76FC             push word [bp-0x4]
015edc  9A0B00B524         call 0x24b5:0xb
015ee1  83C408             add sp,byte +0x8
015ee4  FF76FC             push word [bp-0x4]
015ee7  9A0400B024         call 0x24b0:0x4
015eec  44                 inc sp
015eed  44                 inc sp
015eee  8B4606             mov ax,[bp+0x6]
015ef1  A31263             mov [0x6312],ax
015ef4  8BE5               mov sp,bp
015ef6  5D                 pop bp
015ef7  CB                 retf
015ef8  55                 push bp
015ef9  8BEC               mov bp,sp
015efb  83EC0E             sub sp,byte +0xe
015efe  C746F60000         mov word [bp-0xa],0x0
015f03  837E0601           cmp word [bp+0x6],byte +0x1
015f07  7406               jz 0x15f0f
015f09  837E0602           cmp word [bp+0x6],byte +0x2
015f0d  7508               jnz 0x15f17
015f0f  C70612630100       mov word [0x6312],0x1
015f15  EB06               jmp short 0x5f1d
015f17  C70612630000       mov word [0x6312],0x0
015f1d  8B1E1263           mov bx,[0x6312]
015f21  D1E3               shl bx,1
015f23  D1E3               shl bx,1
015f25  C49FEE62           les bx,[bx+0x62ee]
015f29  8C46FA             mov [bp-0x6],es
015f2c  895EF8             mov [bp-0x8],bx
015f2f  8B1E1263           mov bx,[0x6312]
015f33  D1E3               shl bx,1
015f35  D1E3               shl bx,1
015f37  C49FEE62           les bx,[bx+0x62ee]
015f3b  8C46FE             mov [bp-0x2],es
015f3e  895EFC             mov [bp-0x4],bx
015f41  C45EFC             les bx,[bp-0x4]
015f44  83C304             add bx,byte +0x4
015f47  8C46F4             mov [bp-0xc],es
015f4a  895EF2             mov [bp-0xe],bx
015f4d  837E0600           cmp word [bp+0x6],byte +0x0
015f51  7533               jnz 0x15f86
015f53  C45EF8             les bx,[bp-0x8]
015f56  268B4702           mov ax,[es:bx+0x2]
015f5a  D1E0               shl ax,1
015f5c  D1E0               shl ax,1
015f5e  D1E0               shl ax,1
015f60  C45EF8             les bx,[bp-0x8]
015f63  268B17             mov dx,[es:bx]
015f66  83C2FC             add dx,byte -0x4
015f69  2BD0               sub dx,ax
015f6b  B104               mov cl,0x4
015f6d  D3EA               shr dx,cl
015f6f  8916B02A           mov [0x2ab0],dx
015f73  C45EF2             les bx,[bp-0xe]
015f76  268B4706           mov ax,[es:bx+0x6]
015f7a  50                 push ax
015f7b  8B56FE             mov dx,[bp-0x2]
015f7e  8B46FC             mov ax,[bp-0x4]
015f81  5B                 pop bx
015f82  03C3               add ax,bx
015f84  EB5E               jmp short 0x5fe4
015f86  EB07               jmp short 0x5f8f
015f88  8346F208           add word [bp-0xe],byte +0x8
015f8c  FF46F6             inc word [bp-0xa]
015f8f  B80400             mov ax,0x4
015f92  50                 push ax
015f93  8B5E06             mov bx,[bp+0x6]
015f96  D1E3               shl bx,1
015f98  D1E3               shl bx,1
015f9a  FFB7B42A           push word [bx+0x2ab4]
015f9e  FFB7B22A           push word [bx+0x2ab2]
015fa2  FF76F4             push word [bp-0xc]
015fa5  FF76F2             push word [bp-0xe]
015fa8  9A0F00AF26         call 0x26af:0xf
015fad  83C40A             add sp,byte +0xa
015fb0  0BC0               or ax,ax
015fb2  7406               jz 0x15fba
015fb4  837EF60A           cmp word [bp-0xa],byte +0xa
015fb8  7CCE               jl 0x15f88
015fba  837EF60A           cmp word [bp-0xa],byte +0xa
015fbe  7C06               jl 0x15fc6
015fc0  33D2               xor dx,dx
015fc2  33C0               xor ax,ax
015fc4  EB1E               jmp short 0x5fe4
015fc6  C45EF2             les bx,[bp-0xe]
015fc9  268B4704           mov ax,[es:bx+0x4]
015fcd  40                 inc ax
015fce  A3B02A             mov [0x2ab0],ax
015fd1  C45EF2             les bx,[bp-0xe]
015fd4  268B4706           mov ax,[es:bx+0x6]
015fd8  50                 push ax
015fd9  8B56FE             mov dx,[bp-0x2]
015fdc  8B46FC             mov ax,[bp-0x4]
015fdf  5B                 pop bx
015fe0  03C3               add ax,bx
015fe2  EB00               jmp short 0x5fe4
015fe4  8BE5               mov sp,bp
015fe6  5D                 pop bp
015fe7  CB                 retf
015fe8  55                 push bp
015fe9  8BEC               mov bp,sp
015feb  FF7606             push word [bp+0x6]
015fee  0E                 push cs
015fef  E806FF             call 0x15ef8
015ff2  8BE5               mov sp,bp
015ff4  8916EC62           mov [0x62ec],dx
015ff8  A3EA62             mov [0x62ea],ax
015ffb  EB05               jmp short 0x6002
015ffd  8306EA6210         add word [0x62ea],byte +0x10
016002  C41EEA62           les bx,[0x62ea]
016006  268B07             mov ax,[es:bx]
016009  3B4608             cmp ax,[bp+0x8]
01600c  75EF               jnz 0x15ffd
01600e  8B16EC62           mov dx,[0x62ec]
016012  A1EA62             mov ax,[0x62ea]
016015  EB00               jmp short 0x6017
016017  5D                 pop bp
016018  CB                 retf
016019  55                 push bp
01601a  8BEC               mov bp,sp
01601c  83EC0A             sub sp,byte +0xa
01601f  C646FF00           mov byte [bp-0x1],0x0
016023  FF7608             push word [bp+0x8]
016026  FF7606             push word [bp+0x6]
016029  0E                 push cs
01602a  E8BBFF             call 0x15fe8
01602d  83C404             add sp,byte +0x4
016030  C41EEA62           les bx,[0x62ea]
016034  268B470C           mov ax,[es:bx+0xc]
016038  260B470E           or ax,[es:bx+0xe]
01603c  7403               jz 0x16041
01603e  E93901             jmp 0x1617a
016041  837E0605           cmp word [bp+0x6],byte +0x5
016045  740C               jz 0x16053
016047  837E0604           cmp word [bp+0x6],byte +0x4
01604b  7406               jz 0x16053
01604d  837E0606           cmp word [bp+0x6],byte +0x6
016051  7512               jnz 0x16065
016053  C646FF01           mov byte [bp-0x1],0x1
016057  C41EEA62           les bx,[0x62ea]
01605b  2683470810         add word [es:bx+0x8],byte +0x10
016060  2683570A00         adc word [es:bx+0xa],byte +0x0
016065  EB1D               jmp short 0x6084
016067  9AB8340000         call 0x0:0x34b8
01606c  1E                 push ds
01606d  B8752B             mov ax,0x2b75
016070  50                 push ax
016071  9A04004225         call 0x2542:0x4
016076  83C404             add sp,byte +0x4
016079  B80100             mov ax,0x1
01607c  50                 push ax
01607d  9A2F06C90B         call 0xbc9:0x62f
016082  44                 inc sp
016083  44                 inc sp
016084  C41EEA62           les bx,[0x62ea]
016088  26FF770A           push word [es:bx+0xa]
01608c  26FF7708           push word [es:bx+0x8]
016090  9A03024524         call 0x2445:0x203
016095  83C404             add sp,byte +0x4
016098  C41EEA62           les bx,[0x62ea]
01609c  2689570E           mov [es:bx+0xe],dx
0160a0  2689470C           mov [es:bx+0xc],ax
0160a4  0BD0               or dx,ax
0160a6  74BF               jz 0x16067
0160a8  EB0A               jmp short 0x60b4
0160aa  B80100             mov ax,0x1
0160ad  50                 push ax
0160ae  0E                 push cs
0160af  E80EFD             call 0x15dc0
0160b2  44                 inc sp
0160b3  44                 inc sp
0160b4  1E                 push ds
0160b5  A11263             mov ax,[0x6312]
0160b8  BA0D00             mov dx,0xd
0160bb  F7E2               mul dx
0160bd  05F662             add ax,0x62f6
0160c0  50                 push ax
0160c1  0E                 push cs
0160c2  E865FC             call 0x15d2a
0160c5  83C404             add sp,byte +0x4
0160c8  8946F6             mov [bp-0xa],ax
0160cb  3DFFFF             cmp ax,0xffff
0160ce  74DA               jz 0x160aa
0160d0  807EFF00           cmp byte [bp-0x1],0x0
0160d4  7435               jz 0x1610b
0160d6  C41EEA62           les bx,[0x62ea]
0160da  26836F0810         sub word [es:bx+0x8],byte +0x10
0160df  26835F0A00         sbb word [es:bx+0xa],byte +0x0
0160e4  C41EEA62           les bx,[0x62ea]
0160e8  268B470E           mov ax,[es:bx+0xe]
0160ec  C41EEA62           les bx,[0x62ea]
0160f0  268B570C           mov dx,[es:bx+0xc]
0160f4  B104               mov cl,0x4
0160f6  D3EA               shr dx,cl
0160f8  03C2               add ax,dx
0160fa  40                 inc ax
0160fb  8946F8             mov [bp-0x8],ax
0160fe  8B56F8             mov dx,[bp-0x8]
016101  33C0               xor ax,ax
016103  8956FC             mov [bp-0x4],dx
016106  8946FA             mov [bp-0x6],ax
016109  EB0E               jmp short 0x6119
01610b  C41EEA62           les bx,[0x62ea]
01610f  26C45F0C           les bx,[es:bx+0xc]
016113  8C46FC             mov [bp-0x4],es
016116  895EFA             mov [bp-0x6],bx
016119  33C0               xor ax,ax
01611b  50                 push ax
01611c  C41EEA62           les bx,[0x62ea]
016120  26FF7706           push word [es:bx+0x6]
016124  26FF7704           push word [es:bx+0x4]
016128  FF76F6             push word [bp-0xa]
01612b  9A0100E324         call 0x24e3:0x1
016130  83C408             add sp,byte +0x8
016133  C41EEA62           les bx,[0x62ea]
016137  26FF7708           push word [es:bx+0x8]
01613b  FF76FC             push word [bp-0x4]
01613e  FF76FA             push word [bp-0x6]
016141  FF76F6             push word [bp-0xa]
016144  9A0B00B524         call 0x24b5:0xb
016149  83C408             add sp,byte +0x8
01614c  FF76F6             push word [bp-0xa]
01614f  9A0400B024         call 0x24b0:0x4
016154  44                 inc sp
016155  44                 inc sp
016156  807EFF00           cmp byte [bp-0x1],0x0
01615a  741E               jz 0x1617a
01615c  FF76F8             push word [bp-0x8]
01615f  9AE1090000         call 0x0:0x9e1
016164  44                 inc sp
016165  44                 inc sp
016166  C41EEA62           les bx,[0x62ea]
01616a  26FF770A           push word [es:bx+0xa]
01616e  26FF7708           push word [es:bx+0x8]
016172  9A040A0000         call 0x0:0xa04
016177  83C404             add sp,byte +0x4
01617a  C41EEA62           les bx,[0x62ea]
01617e  268B570E           mov dx,[es:bx+0xe]
016182  268B470C           mov ax,[es:bx+0xc]
016186  EB00               jmp short 0x6188
016188  8BE5               mov sp,bp
01618a  5D                 pop bp
01618b  CB                 retf
01618c  55                 push bp
01618d  8BEC               mov bp,sp
01618f  81EC9000           sub sp,0x90
016193  FF7606             push word [bp+0x6]
016196  B80100             mov ax,0x1
016199  50                 push ax
01619a  0E                 push cs
01619b  E87BFE             call 0x16019
01619e  83C404             add sp,byte +0x4
0161a1  899672FF           mov [bp-0x8e],dx
0161a5  898670FF           mov [bp-0x90],ax
0161a9  C41EEA62           les bx,[0x62ea]
0161ad  26F6470208         test byte [es:bx+0x2],0x8
0161b2  7411               jz 0x161c5
0161b4  8B9672FF           mov dx,[bp-0x8e]
0161b8  8B8670FF           mov ax,[bp-0x90]
0161bc  8956FE             mov [bp-0x2],dx
0161bf  8946FC             mov [bp-0x4],ax
0161c2  E9FC00             jmp 0x162c1
0161c5  FFB672FF           push word [bp-0x8e]
0161c9  FFB670FF           push word [bp-0x90]
0161cd  16                 push ss
0161ce  8D8674FF           lea ax,[bp-0x8c]
0161d2  50                 push ax
0161d3  9A3600A818         call 0x18a8:0x36
0161d8  8B867CFF           mov ax,[bp-0x84]
0161dc  2B8678FF           sub ax,[bp-0x88]
0161e0  8946F4             mov [bp-0xc],ax
0161e3  8B867EFF           mov ax,[bp-0x82]
0161e7  2B867AFF           sub ax,[bp-0x86]
0161eb  8946F6             mov [bp-0xa],ax
0161ee  803EBE6100         cmp byte [0x61be],0x0
0161f3  7407               jz 0x161fc
0161f5  C746FA0800         mov word [bp-0x6],0x8
0161fa  EB05               jmp short 0x6201
0161fc  C746FA0000         mov word [bp-0x6],0x0
016201  FF76F6             push word [bp-0xa]
016204  FF76F4             push word [bp-0xc]
016207  FF76FA             push word [bp-0x6]
01620a  16                 push ss
01620b  8D46FC             lea ax,[bp-0x4]
01620e  50                 push ax
01620f  B80100             mov ax,0x1
016212  50                 push ax
016213  9A0A008B13         call 0x138b:0xa
016218  83C40C             add sp,byte +0xc
01621b  8946F8             mov [bp-0x8],ax
01621e  837EF800           cmp word [bp-0x8],byte +0x0
016222  741D               jz 0x16241
016224  9AB8340000         call 0x0:0x34b8
016229  1E                 push ds
01622a  B8A22B             mov ax,0x2ba2
01622d  50                 push ax
01622e  9A04004225         call 0x2542:0x4
016233  83C404             add sp,byte +0x4
016236  B80100             mov ax,0x1
016239  50                 push ax
01623a  9A2F06C90B         call 0xbc9:0x62f
01623f  44                 inc sp
016240  44                 inc sp
016241  FFB672FF           push word [bp-0x8e]
016245  FFB670FF           push word [bp-0x90]
016249  C41EEA62           les bx,[0x62ea]
01624d  26FF7708           push word [es:bx+0x8]
016251  FF76FE             push word [bp-0x2]
016254  FF76FC             push word [bp-0x4]
016257  9A0000FD19         call 0x19fd:0x0
01625c  8946F8             mov [bp-0x8],ax
01625f  837EF800           cmp word [bp-0x8],byte +0x0
016263  742C               jz 0x16291
016265  1E                 push ds
016266  B87003             mov ax,0x370
016269  50                 push ax
01626a  1E                 push ds
01626b  B8E82B             mov ax,0x2be8
01626e  50                 push ax
01626f  1E                 push ds
016270  B8E72B             mov ax,0x2be7
016273  50                 push ax
016274  1E                 push ds
016275  B8D02B             mov ax,0x2bd0
016278  50                 push ax
016279  1E                 push ds
01627a  B8CF2B             mov ax,0x2bcf
01627d  50                 push ax
01627e  9A0100A907         call 0x7a9:0x1
016283  83C414             add sp,byte +0x14
016286  B80100             mov ax,0x1
016289  50                 push ax
01628a  9A2F06C90B         call 0xbc9:0x62f
01628f  44                 inc sp
016290  44                 inc sp
016291  C41EEA62           les bx,[0x62ea]
016295  26FF770E           push word [es:bx+0xe]
016299  26FF770C           push word [es:bx+0xc]
01629d  9ADB02AC25         call 0x25ac:0x2db
0162a2  83C404             add sp,byte +0x4
0162a5  8B56FE             mov dx,[bp-0x2]
0162a8  4A                 dec dx
0162a9  B80800             mov ax,0x8
0162ac  C41EEA62           les bx,[0x62ea]
0162b0  2689570E           mov [es:bx+0xe],dx
0162b4  2689470C           mov [es:bx+0xc],ax
0162b8  C41EEA62           les bx,[0x62ea]
0162bc  26804F0208         or byte [es:bx+0x2],0x8
0162c1  8B56FE             mov dx,[bp-0x2]
0162c4  8B46FC             mov ax,[bp-0x4]
0162c7  EB00               jmp short 0x62c9
0162c9  8BE5               mov sp,bp
0162cb  5D                 pop bp
0162cc  CB                 retf
0162cd  55                 push bp
0162ce  8BEC               mov bp,sp
0162d0  83EC12             sub sp,byte +0x12
0162d3  C746FE0000         mov word [bp-0x2],0x0
0162d8  FF7606             push word [bp+0x6]
0162db  B80200             mov ax,0x2
0162de  50                 push ax
0162df  0E                 push cs
0162e0  E805FD             call 0x15fe8
0162e3  83C404             add sp,byte +0x4
0162e6  C41EEA62           les bx,[0x62ea]
0162ea  268B470C           mov ax,[es:bx+0xc]
0162ee  260B470E           or ax,[es:bx+0xe]
0162f2  7411               jz 0x16305
0162f4  C41EEA62           les bx,[0x62ea]
0162f8  26C45F0C           les bx,[es:bx+0xc]
0162fc  8C46F2             mov [bp-0xe],es
0162ff  895EF0             mov [bp-0x10],bx
016302  E97E00             jmp 0x16383
016305  FF7606             push word [bp+0x6]
016308  B80200             mov ax,0x2
01630b  50                 push ax
01630c  0E                 push cs
01630d  E809FD             call 0x16019
016310  83C404             add sp,byte +0x4
016313  8956F2             mov [bp-0xe],dx
016316  8946F0             mov [bp-0x10],ax
016319  8956F6             mov [bp-0xa],dx
01631c  8946F4             mov [bp-0xc],ax
01631f  33D2               xor dx,dx
016321  B80C00             mov ax,0xc
016324  52                 push dx
016325  50                 push ax
016326  C41EEA62           les bx,[0x62ea]
01632a  26FF770A           push word [es:bx+0xa]
01632e  26FF7708           push word [es:bx+0x8]
016332  9A78250000         call 0x0:0x2578
016337  8946EE             mov [bp-0x12],ax
01633a  C746FC0000         mov word [bp-0x4],0x0
01633f  EB3A               jmp short 0x637b
016341  C45EF4             les bx,[bp-0xc]
016344  268B07             mov ax,[es:bx]
016347  3B46FE             cmp ax,[bp-0x2]
01634a  7418               jz 0x16364
01634c  C45EF4             les bx,[bp-0xc]
01634f  268B07             mov ax,[es:bx]
016352  8946FE             mov [bp-0x2],ax
016355  FF76FE             push word [bp-0x2]
016358  0E                 push cs
016359  E830FE             call 0x1618c
01635c  44                 inc sp
01635d  44                 inc sp
01635e  8956FA             mov [bp-0x6],dx
016361  8946F8             mov [bp-0x8],ax
016364  8B56FA             mov dx,[bp-0x6]
016367  8B46F8             mov ax,[bp-0x8]
01636a  C45EF4             les bx,[bp-0xc]
01636d  26895702           mov [es:bx+0x2],dx
016371  268907             mov [es:bx],ax
016374  8346F40C           add word [bp-0xc],byte +0xc
016378  FF46FC             inc word [bp-0x4]
01637b  8B46FC             mov ax,[bp-0x4]
01637e  3B46EE             cmp ax,[bp-0x12]
016381  7CBE               jl 0x16341
016383  8B56F2             mov dx,[bp-0xe]
016386  8B46F0             mov ax,[bp-0x10]
016389  EB00               jmp short 0x638b
01638b  8BE5               mov sp,bp
01638d  5D                 pop bp
01638e  CB                 retf
01638f  55                 push bp
016390  8BEC               mov bp,sp
016392  FF7608             push word [bp+0x8]
016395  FF7606             push word [bp+0x6]
016398  0E                 push cs
016399  E84CFC             call 0x15fe8
01639c  8BE5               mov sp,bp
01639e  C41EEA62           les bx,[0x62ea]
0163a2  268B470C           mov ax,[es:bx+0xc]
0163a6  260B470E           or ax,[es:bx+0xe]
0163aa  743F               jz 0x163eb
0163ac  837E0605           cmp word [bp+0x6],byte +0x5
0163b0  740C               jz 0x163be
0163b2  837E0604           cmp word [bp+0x6],byte +0x4
0163b6  7406               jz 0x163be
0163b8  837E0606           cmp word [bp+0x6],byte +0x6
0163bc  750A               jnz 0x163c8
0163be  33C0               xor ax,ax
0163c0  50                 push ax
0163c1  9AE1090000         call 0x0:0x9e1
0163c6  8BE5               mov sp,bp
0163c8  C41EEA62           les bx,[0x62ea]
0163cc  26FF770E           push word [es:bx+0xe]
0163d0  26FF770C           push word [es:bx+0xc]
0163d4  9ADB02AC25         call 0x25ac:0x2db
0163d9  8BE5               mov sp,bp
0163db  C41EEA62           les bx,[0x62ea]
0163df  26C7470E0000       mov word [es:bx+0xe],0x0
0163e5  26C7470C0000       mov word [es:bx+0xc],0x0
0163eb  C41EEA62           les bx,[0x62ea]
0163ef  26C6470200         mov byte [es:bx+0x2],0x0
0163f4  5D                 pop bp
0163f5  CB                 retf
0163f6  55                 push bp
0163f7  8BEC               mov bp,sp
0163f9  83EC1C             sub sp,byte +0x1c
0163fc  C746EC0000         mov word [bp-0x14],0x0
016401  C746EA0000         mov word [bp-0x16],0x0
016406  B80100             mov ax,0x1
016409  50                 push ax
01640a  0E                 push cs
01640b  E8EAFA             call 0x15ef8
01640e  44                 inc sp
01640f  44                 inc sp
016410  8956F8             mov [bp-0x8],dx
016413  8946F6             mov [bp-0xa],ax
016416  A1B02A             mov ax,[0x2ab0]
016419  8946FE             mov [bp-0x2],ax
01641c  FF7606             push word [bp+0x6]
01641f  B80200             mov ax,0x2
016422  50                 push ax
016423  0E                 push cs
016424  E8C1FB             call 0x15fe8
016427  83C404             add sp,byte +0x4
01642a  C41EEA62           les bx,[0x62ea]
01642e  268B570E           mov dx,[es:bx+0xe]
016432  268B470C           mov ax,[es:bx+0xc]
016436  8956E6             mov [bp-0x1a],dx
016439  8946E4             mov [bp-0x1c],ax
01643c  0BD0               or dx,ax
01643e  7503               jnz 0x16443
016440  E9DB00             jmp 0x1651e
016443  33D2               xor dx,dx
016445  B80C00             mov ax,0xc
016448  52                 push dx
016449  50                 push ax
01644a  C41EEA62           les bx,[0x62ea]
01644e  26FF770A           push word [es:bx+0xa]
016452  26FF7708           push word [es:bx+0x8]
016456  9A78250000         call 0x0:0x2578
01645b  8946E8             mov [bp-0x18],ax
01645e  C746EE0000         mov word [bp-0x12],0x0
016463  E99F00             jmp 0x16505
016466  C45EE4             les bx,[bp-0x1c]
016469  268B5702           mov dx,[es:bx+0x2]
01646d  268B07             mov ax,[es:bx]
016470  3B56EC             cmp dx,[bp-0x14]
016473  7508               jnz 0x1647d
016475  3B46EA             cmp ax,[bp-0x16]
016478  7503               jnz 0x1647d
01647a  E98100             jmp 0x164fe
01647d  C45EE4             les bx,[bp-0x1c]
016480  268B5702           mov dx,[es:bx+0x2]
016484  4A                 dec dx
016485  B80800             mov ax,0x8
016488  8956F4             mov [bp-0xc],dx
01648b  8946F2             mov [bp-0xe],ax
01648e  C45EF6             les bx,[bp-0xa]
016491  8C46FC             mov [bp-0x4],es
016494  895EFA             mov [bp-0x6],bx
016497  C746F00000         mov word [bp-0x10],0x0
01649c  EB48               jmp short 0x64e6
01649e  C45EFA             les bx,[bp-0x6]
0164a1  268B570E           mov dx,[es:bx+0xe]
0164a5  268B470C           mov ax,[es:bx+0xc]
0164a9  3B56F4             cmp dx,[bp-0xc]
0164ac  7531               jnz 0x164df
0164ae  3B46F2             cmp ax,[bp-0xe]
0164b1  752C               jnz 0x164df
0164b3  C45EFA             les bx,[bp-0x6]
0164b6  26FF770E           push word [es:bx+0xe]
0164ba  26FF770C           push word [es:bx+0xc]
0164be  9ADB02AC25         call 0x25ac:0x2db
0164c3  83C404             add sp,byte +0x4
0164c6  C45EFA             les bx,[bp-0x6]
0164c9  26C7470E0000       mov word [es:bx+0xe],0x0
0164cf  26C7470C0000       mov word [es:bx+0xc],0x0
0164d5  C45EFA             les bx,[bp-0x6]
0164d8  26C6470200         mov byte [es:bx+0x2],0x0
0164dd  EB0F               jmp short 0x64ee
0164df  8346FA10           add word [bp-0x6],byte +0x10
0164e3  FF46F0             inc word [bp-0x10]
0164e6  8B46F0             mov ax,[bp-0x10]
0164e9  3B46FE             cmp ax,[bp-0x2]
0164ec  7CB0               jl 0x1649e
0164ee  C45EE4             les bx,[bp-0x1c]
0164f1  268B5702           mov dx,[es:bx+0x2]
0164f5  268B07             mov ax,[es:bx]
0164f8  8956EC             mov [bp-0x14],dx
0164fb  8946EA             mov [bp-0x16],ax
0164fe  8346E40C           add word [bp-0x1c],byte +0xc
016502  FF46EE             inc word [bp-0x12]
016505  8B46EE             mov ax,[bp-0x12]
016508  3B46E8             cmp ax,[bp-0x18]
01650b  7D03               jnl 0x16510
01650d  E956FF             jmp 0x16466
016510  FF7606             push word [bp+0x6]
016513  B80200             mov ax,0x2
016516  50                 push ax
016517  0E                 push cs
016518  E874FE             call 0x1638f
01651b  83C404             add sp,byte +0x4
01651e  8BE5               mov sp,bp
