00d430  CB                 retf
00d431  55                 push bp
00d432  8BEC               mov bp,sp
00d434  5D                 pop bp
00d435  CB                 retf
00d436  55                 push bp
00d437  8BEC               mov bp,sp
00d439  81EC6A01           sub sp,0x16a
00d43d  16                 push ss
00d43e  8D8696FE           lea ax,[bp-0x16a]
00d442  50                 push ax
00d443  FF7608             push word [bp+0x8]
00d446  FF7606             push word [bp+0x6]
00d449  9A9F0A430D         call 0xd43:0xa9f
00d44e  83C408             add sp,byte +0x8
00d451  F786ECFE0200       test word [bp-0x114],0x2
00d457  7505               jnz 0xd45e
00d459  C746EA0100         mov word [bp-0x16],0x1
00d45e  8B460A             mov ax,[bp+0xa]
00d461  8986ECFE           mov [bp-0x114],ax
00d465  C45E14             les bx,[bp+0x14]
00d468  8C86F4FE           mov [bp-0x10c],es
00d46c  899EF2FE           mov [bp-0x10e],bx
00d470  8CD3               mov bx,ss
00d472  8EC3               mov es,bx
00d474  8D5EFD             lea bx,[bp-0x3]
00d477  8C86F0FE           mov [bp-0x110],es
00d47b  899EEEFE           mov [bp-0x112],bx
00d47f  8CD3               mov bx,ss
00d481  8EC3               mov es,bx
00d483  8D5EEC             lea bx,[bp-0x14]
00d486  8C46C6             mov [bp-0x3a],es
00d489  895EC4             mov [bp-0x3c],bx
00d48c  33C0               xor ax,ax
00d48e  50                 push ax
00d48f  16                 push ss
00d490  8D8696FE           lea ax,[bp-0x16a]
00d494  50                 push ax
00d495  9A7804430D         call 0xd43:0x478
00d49a  83C406             add sp,byte +0x6
00d49d  8946FE             mov [bp-0x2],ax
00d4a0  C746FA0000         mov word [bp-0x6],0x0
00d4a5  E9BF00             jmp 0xd567
00d4a8  8B5EFA             mov bx,[bp-0x6]
00d4ab  D1E3               shl bx,1
00d4ad  8D469E             lea ax,[bp-0x62]
00d4b0  03D8               add bx,ax
00d4b2  368B07             mov ax,[ss:bx]
00d4b5  8B56FA             mov dx,[bp-0x6]
00d4b8  D1E2               shl dx,1
00d4ba  C45E10             les bx,[bp+0x10]
00d4bd  03DA               add bx,dx
00d4bf  268907             mov [es:bx],ax
00d4c2  8B5EFA             mov bx,[bp-0x6]
00d4c5  D1E3               shl bx,1
00d4c7  D1E3               shl bx,1
00d4c9  D1E3               shl bx,1
00d4cb  8D86F8FE           lea ax,[bp-0x108]
00d4cf  03D8               add bx,ax
00d4d1  8CD0               mov ax,ss
00d4d3  8EC0               mov es,ax
00d4d5  268B07             mov ax,[es:bx]
00d4d8  8B56FA             mov dx,[bp-0x6]
00d4db  D1E2               shl dx,1
00d4dd  D1E2               shl dx,1
00d4df  D1E2               shl dx,1
00d4e1  C45E0C             les bx,[bp+0xc]
00d4e4  03DA               add bx,dx
00d4e6  268907             mov [es:bx],ax
00d4e9  8B5EFA             mov bx,[bp-0x6]
00d4ec  D1E3               shl bx,1
00d4ee  D1E3               shl bx,1
00d4f0  D1E3               shl bx,1
00d4f2  8D86F8FE           lea ax,[bp-0x108]
00d4f6  03D8               add bx,ax
00d4f8  8CD0               mov ax,ss
00d4fa  8EC0               mov es,ax
00d4fc  268B4702           mov ax,[es:bx+0x2]
00d500  8B56FA             mov dx,[bp-0x6]
00d503  D1E2               shl dx,1
00d505  D1E2               shl dx,1
00d507  D1E2               shl dx,1
00d509  C45E0C             les bx,[bp+0xc]
00d50c  03DA               add bx,dx
00d50e  26894702           mov [es:bx+0x2],ax
00d512  8B5EFA             mov bx,[bp-0x6]
00d515  D1E3               shl bx,1
00d517  D1E3               shl bx,1
00d519  D1E3               shl bx,1
00d51b  8D86F8FE           lea ax,[bp-0x108]
00d51f  03D8               add bx,ax
00d521  8CD0               mov ax,ss
00d523  8EC0               mov es,ax
00d525  268B4706           mov ax,[es:bx+0x6]
00d529  8B56FA             mov dx,[bp-0x6]
00d52c  D1E2               shl dx,1
00d52e  D1E2               shl dx,1
00d530  D1E2               shl dx,1
00d532  C45E0C             les bx,[bp+0xc]
00d535  03DA               add bx,dx
00d537  26894706           mov [es:bx+0x6],ax
00d53b  8B5EFA             mov bx,[bp-0x6]
00d53e  D1E3               shl bx,1
00d540  D1E3               shl bx,1
00d542  D1E3               shl bx,1
00d544  8D86F8FE           lea ax,[bp-0x108]
00d548  03D8               add bx,ax
00d54a  8CD0               mov ax,ss
00d54c  8EC0               mov es,ax
00d54e  268B4704           mov ax,[es:bx+0x4]
00d552  8B56FA             mov dx,[bp-0x6]
00d555  D1E2               shl dx,1
00d557  D1E2               shl dx,1
00d559  D1E2               shl dx,1
00d55b  C45E0C             les bx,[bp+0xc]
00d55e  03DA               add bx,dx
00d560  26894704           mov [es:bx+0x4],ax
00d564  FF46FA             inc word [bp-0x6]
00d567  8B46FA             mov ax,[bp-0x6]
00d56a  3B86EAFE           cmp ax,[bp-0x116]
00d56e  7F03               jg 0xd573
00d570  E935FF             jmp 0xd4a8
00d573  8B46FE             mov ax,[bp-0x2]
00d576  EB00               jmp short 0xd578
00d578  8BE5               mov sp,bp
00d57a  5D                 pop bp
00d57b  CB                 retf
00d57c  55                 push bp
00d57d  8BEC               mov bp,sp
00d57f  EB00               jmp short 0xd581
00d581  5D                 pop bp
00d582  CB                 retf
00d583  55                 push bp
00d584  8BEC               mov bp,sp
00d586  83EC04             sub sp,byte +0x4
00d589  9A7C080000         call 0x0:0x87c
00d58e  8956FE             mov [bp-0x2],dx
00d591  8946FC             mov [bp-0x4],ax
00d594  8B56FE             mov dx,[bp-0x2]
00d597  8B46FC             mov ax,[bp-0x4]
00d59a  3B16025E           cmp dx,[0x5e02]
00d59e  7221               jc 0xd5c1
00d5a0  7506               jnz 0xd5a8
00d5a2  3B06005E           cmp ax,[0x5e00]
00d5a6  7219               jc 0xd5c1
00d5a8  8B16025E           mov dx,[0x5e02]
00d5ac  A1005E             mov ax,[0x5e00]
00d5af  050500             add ax,0x5
00d5b2  83D200             adc dx,byte +0x0
00d5b5  3B56FE             cmp dx,[bp-0x2]
00d5b8  7718               ja 0xd5d2
00d5ba  7205               jc 0xd5c1
00d5bc  3B46FC             cmp ax,[bp-0x4]
00d5bf  7311               jnc 0xd5d2
00d5c1  8B56FE             mov dx,[bp-0x2]
00d5c4  8B46FC             mov ax,[bp-0x4]
00d5c7  8916025E           mov [0x5e02],dx
00d5cb  A3005E             mov [0x5e00],ax
00d5ce  B000               mov al,0x0
00d5d0  EB04               jmp short 0xd5d6
00d5d2  B001               mov al,0x1
00d5d4  EB00               jmp short 0xd5d6
00d5d6  8BE5               mov sp,bp
00d5d8  5D                 pop bp
00d5d9  CB                 retf
00d5da  55                 push bp
00d5db  8BEC               mov bp,sp
00d5dd  83EC02             sub sp,byte +0x2
00d5e0  C45E06             les bx,[bp+0x6]
00d5e3  268B874C01         mov ax,[es:bx+0x14c]
00d5e8  03460E             add ax,[bp+0xe]
00d5eb  C45E06             les bx,[bp+0x6]
00d5ee  263B873601         cmp ax,[es:bx+0x136]
00d5f3  7F14               jg 0xd609
00d5f5  C45E06             les bx,[bp+0x6]
00d5f8  268B873401         mov ax,[es:bx+0x134]
00d5fd  03460A             add ax,[bp+0xa]
00d600  C45E06             les bx,[bp+0x6]
00d603  263B4754           cmp ax,[es:bx+0x54]
00d607  7E06               jng 0xd60f
00d609  B8FFFF             mov ax,0xffff
00d60c  E91D01             jmp 0xd72c
00d60f  837E1000           cmp word [bp+0x10],byte +0x0
00d613  7450               jz 0xd665
00d615  8B460A             mov ax,[bp+0xa]
00d618  D1E0               shl ax,1
00d61a  D1E0               shl ax,1
00d61c  D1E0               shl ax,1
00d61e  C45E06             les bx,[bp+0x6]
00d621  03D8               add bx,ax
00d623  26FF7766           push word [es:bx+0x66]
00d627  8B460A             mov ax,[bp+0xa]
00d62a  D1E0               shl ax,1
00d62c  D1E0               shl ax,1
00d62e  D1E0               shl ax,1
00d630  C45E06             les bx,[bp+0x6]
00d633  03D8               add bx,ax
00d635  26FF7768           push word [es:bx+0x68]
00d639  8B460A             mov ax,[bp+0xa]
00d63c  D1E0               shl ax,1
00d63e  D1E0               shl ax,1
00d640  D1E0               shl ax,1
00d642  C45E06             les bx,[bp+0x6]
00d645  03D8               add bx,ax
00d647  26FF7762           push word [es:bx+0x62]
00d64b  8B460A             mov ax,[bp+0xa]
00d64e  D1E0               shl ax,1
00d650  D1E0               shl ax,1
00d652  D1E0               shl ax,1
00d654  C45E06             les bx,[bp+0x6]
00d657  03D8               add bx,ax
00d659  26FF7764           push word [es:bx+0x64]
00d65d  9A4B007E0A         call 0xa7e:0x4b
00d662  83C408             add sp,byte +0x8
00d665  C45E06             les bx,[bp+0x6]
00d668  268B875401         mov ax,[es:bx+0x154]
00d66d  8B560E             mov dx,[bp+0xe]
00d670  2BD0               sub dx,ax
00d672  8B460A             mov ax,[bp+0xa]
00d675  D1E0               shl ax,1
00d677  D1E0               shl ax,1
00d679  D1E0               shl ax,1
00d67b  C45E06             les bx,[bp+0x6]
00d67e  03D8               add bx,ax
00d680  26895762           mov [es:bx+0x62],dx
00d684  C45E06             les bx,[bp+0x6]
00d687  2603974C01         add dx,[es:bx+0x14c]
00d68c  8B460A             mov ax,[bp+0xa]
00d68f  D1E0               shl ax,1
00d691  D1E0               shl ax,1
00d693  D1E0               shl ax,1
00d695  C45E06             les bx,[bp+0x6]
00d698  03D8               add bx,ax
00d69a  26895766           mov [es:bx+0x66],dx
00d69e  8B460C             mov ax,[bp+0xc]
00d6a1  8B560A             mov dx,[bp+0xa]
00d6a4  D1E2               shl dx,1
00d6a6  C45E06             les bx,[bp+0x6]
00d6a9  03DA               add bx,dx
00d6ab  2689870801         mov [es:bx+0x108],ax
00d6b0  8B560A             mov dx,[bp+0xa]
00d6b3  D1E2               shl dx,1
00d6b5  D1E2               shl dx,1
00d6b7  D1E2               shl dx,1
00d6b9  C45E06             les bx,[bp+0x6]
00d6bc  03DA               add bx,dx
00d6be  26894764           mov [es:bx+0x64],ax
00d6c2  FF760A             push word [bp+0xa]
00d6c5  FF7608             push word [bp+0x8]
00d6c8  FF7606             push word [bp+0x6]
00d6cb  9A0003430D         call 0xd43:0x300
00d6d0  83C406             add sp,byte +0x6
00d6d3  8946FE             mov [bp-0x2],ax
00d6d6  C45E06             les bx,[bp+0x6]
00d6d9  268B873801         mov ax,[es:bx+0x138]
00d6de  8B560A             mov dx,[bp+0xa]
00d6e1  D1E2               shl dx,1
00d6e3  D1E2               shl dx,1
00d6e5  D1E2               shl dx,1
00d6e7  C45E06             les bx,[bp+0x6]
00d6ea  03DA               add bx,dx
00d6ec  268B5764           mov dx,[es:bx+0x64]
00d6f0  0356FE             add dx,[bp-0x2]
00d6f3  3BC2               cmp ax,dx
00d6f5  7D0A               jnl 0xd701
00d6f7  C45E06             les bx,[bp+0x6]
00d6fa  268B873801         mov ax,[es:bx+0x138]
00d6ff  EB15               jmp short 0xd716
00d701  8B460A             mov ax,[bp+0xa]
00d704  D1E0               shl ax,1
00d706  D1E0               shl ax,1
00d708  D1E0               shl ax,1
00d70a  C45E06             les bx,[bp+0x6]
00d70d  03D8               add bx,ax
00d70f  268B4764           mov ax,[es:bx+0x64]
00d713  0346FE             add ax,[bp-0x2]
00d716  8B560A             mov dx,[bp+0xa]
00d719  D1E2               shl dx,1
00d71b  D1E2               shl dx,1
00d71d  D1E2               shl dx,1
00d71f  C45E06             les bx,[bp+0x6]
00d722  03DA               add bx,dx
00d724  26894768           mov [es:bx+0x68],ax
00d728  33C0               xor ax,ax
00d72a  EB00               jmp short 0xd72c
00d72c  8BE5               mov sp,bp
00d72e  5D                 pop bp
00d72f  CB                 retf
00d730  55                 push bp
00d731  8BEC               mov bp,sp
00d733  83EC5A             sub sp,byte +0x5a
00d736  C746FC0000         mov word [bp-0x4],0x0
00d73b  C45E06             les bx,[bp+0x6]
00d73e  268B4756           mov ax,[es:bx+0x56]
00d742  8946FE             mov [bp-0x2],ax
00d745  B000               mov al,0x0
00d747  8846AF             mov [bp-0x51],al
00d74a  8846AC             mov [bp-0x54],al
00d74d  8B46FE             mov ax,[bp-0x2]
00d750  258000             and ax,0x80
00d753  3D8000             cmp ax,0x80
00d756  752A               jnz 0xd782
00d758  16                 push ss
00d759  8D46AC             lea ax,[bp-0x54]
00d75c  50                 push ax
00d75d  FF760A             push word [bp+0xa]
00d760  9A82067E0A         call 0xa7e:0x682
00d765  83C406             add sp,byte +0x6
00d768  B80300             mov ax,0x3
00d76b  50                 push ax
00d76c  16                 push ss
00d76d  8D46AC             lea ax,[bp-0x54]
00d770  50                 push ax
00d771  9A95087E0A         call 0xa7e:0x895
00d776  83C406             add sp,byte +0x6
00d779  C646AE2E           mov byte [bp-0x52],0x2e
00d77d  C746FC0300         mov word [bp-0x4],0x3
00d782  F746FE0800         test word [bp-0x2],0x8
00d787  7443               jz 0xd7cc
00d789  33C0               xor ax,ax
00d78b  50                 push ax
00d78c  9AE300791D         call 0x1d79:0xe3
00d791  C45E06             les bx,[bp+0x6]
00d794  268B873401         mov ax,[es:bx+0x134]
00d799  03460A             add ax,[bp+0xa]
00d79c  C45E06             les bx,[bp+0x6]
00d79f  26C49F5001         les bx,[es:bx+0x150]
00d7a4  03D8               add bx,ax
00d7a6  268A07             mov al,[es:bx]
00d7a9  8D5EAC             lea bx,[bp-0x54]
00d7ac  035EFC             add bx,[bp-0x4]
00d7af  368807             mov [ss:bx],al
00d7b2  FF46FC             inc word [bp-0x4]
00d7b5  8D5EAC             lea bx,[bp-0x54]
00d7b8  035EFC             add bx,[bp-0x4]
00d7bb  36C60720           mov byte [ss:bx],0x20
00d7bf  FF46FC             inc word [bp-0x4]
00d7c2  8D5EAC             lea bx,[bp-0x54]
00d7c5  035EFC             add bx,[bp-0x4]
00d7c8  36C60700           mov byte [ss:bx],0x0
00d7cc  16                 push ss
00d7cd  8D46AC             lea ax,[bp-0x54]
00d7d0  50                 push ax
00d7d1  9A240C7E0A         call 0xa7e:0xc24
00d7d6  83C404             add sp,byte +0x4
00d7d9  8B560A             mov dx,[bp+0xa]
00d7dc  D1E2               shl dx,1
00d7de  C45E06             les bx,[bp+0x6]
00d7e1  03DA               add bx,dx
00d7e3  2601870801         add [es:bx+0x108],ax
00d7e8  8B460A             mov ax,[bp+0xa]
00d7eb  D1E0               shl ax,1
00d7ed  D1E0               shl ax,1
00d7ef  C45E06             les bx,[bp+0x6]
00d7f2  03D8               add bx,ax
00d7f4  26FF7706           push word [es:bx+0x6]
00d7f8  26FF7704           push word [es:bx+0x4]
00d7fc  16                 push ss
00d7fd  8D46AC             lea ax,[bp-0x54]
00d800  0346FC             add ax,[bp-0x4]
00d803  50                 push ax
00d804  9A0900FE24         call 0x24fe:0x9
00d809  83C408             add sp,byte +0x8
00d80c  C45E06             les bx,[bp+0x6]
00d80f  268B873801         mov ax,[es:bx+0x138]
00d814  8B560A             mov dx,[bp+0xa]
00d817  D1E2               shl dx,1
00d819  D1E2               shl dx,1
00d81b  D1E2               shl dx,1
00d81d  C45E06             les bx,[bp+0x6]
00d820  03DA               add bx,dx
00d822  262B4764           sub ax,[es:bx+0x64]
00d826  8946AA             mov [bp-0x56],ax
00d829  16                 push ss
00d82a  8D46AC             lea ax,[bp-0x54]
00d82d  50                 push ax
00d82e  9A0C00F924         call 0x24f9:0xc
00d833  83C404             add sp,byte +0x4
00d836  8946A8             mov [bp-0x58],ax
00d839  8D5EAC             lea bx,[bp-0x54]
00d83c  035EA8             add bx,[bp-0x58]
00d83f  36C60700           mov byte [ss:bx],0x0
00d843  FF4EA8             dec word [bp-0x58]
00d846  16                 push ss
00d847  8D46AC             lea ax,[bp-0x54]
00d84a  50                 push ax
00d84b  9A240C7E0A         call 0xa7e:0xc24
00d850  83C404             add sp,byte +0x4
00d853  8946A6             mov [bp-0x5a],ax
00d856  8B46A6             mov ax,[bp-0x5a]
00d859  3B46AA             cmp ax,[bp-0x56]
00d85c  7FDB               jg 0xd839
00d85e  F746FE1000         test word [bp-0x2],0x10
00d863  753A               jnz 0xd89f
00d865  8B460A             mov ax,[bp+0xa]
00d868  D1E0               shl ax,1
00d86a  D1E0               shl ax,1
00d86c  D1E0               shl ax,1
00d86e  C45E06             les bx,[bp+0x6]
00d871  03D8               add bx,ax
00d873  268B4762           mov ax,[es:bx+0x62]
00d877  C45E06             les bx,[bp+0x6]
00d87a  2603875401         add ax,[es:bx+0x154]
00d87f  50                 push ax
00d880  8B460A             mov ax,[bp+0xa]
00d883  D1E0               shl ax,1
00d885  D1E0               shl ax,1
00d887  D1E0               shl ax,1
00d889  C45E06             les bx,[bp+0x6]
00d88c  03D8               add bx,ax
00d88e  26FF7764           push word [es:bx+0x64]
00d892  16                 push ss
00d893  8D46AC             lea ax,[bp-0x54]
00d896  50                 push ax
00d897  9A1D087E0A         call 0xa7e:0x81d
00d89c  83C408             add sp,byte +0x8
00d89f  8B46A6             mov ax,[bp-0x5a]
00d8a2  EB00               jmp short 0xd8a4
00d8a4  8BE5               mov sp,bp
00d8a6  5D                 pop bp
00d8a7  CB                 retf
00d8a8  55                 push bp
00d8a9  8BEC               mov bp,sp
00d8ab  83EC0C             sub sp,byte +0xc
00d8ae  56                 push si
00d8af  C746FC0000         mov word [bp-0x4],0x0
00d8b4  C746FE0000         mov word [bp-0x2],0x0
00d8b9  C746F40000         mov word [bp-0xc],0x0
00d8be  C45E06             les bx,[bp+0x6]
00d8c1  268B873401         mov ax,[es:bx+0x134]
00d8c6  8946FA             mov [bp-0x6],ax
00d8c9  E9D800             jmp 0xd9a4
00d8cc  837EF400           cmp word [bp-0xc],byte +0x0
00d8d0  7430               jz 0xd902
00d8d2  C45E06             les bx,[bp+0x6]
00d8d5  26C45F5C           les bx,[es:bx+0x5c]
00d8d9  8B46F4             mov ax,[bp-0xc]
00d8dc  D1E0               shl ax,1
00d8de  D1E0               shl ax,1
00d8e0  03D8               add bx,ax
00d8e2  26837F0200         cmp word [es:bx+0x2],byte +0x0
00d8e7  7519               jnz 0xd902
00d8e9  C45E06             les bx,[bp+0x6]
00d8ec  26C45F5C           les bx,[es:bx+0x5c]
00d8f0  8B46F4             mov ax,[bp-0xc]
00d8f3  D1E0               shl ax,1
00d8f5  D1E0               shl ax,1
00d8f7  03D8               add bx,ax
00d8f9  26833F00           cmp word [es:bx],byte +0x0
00d8fd  7503               jnz 0xd902
00d8ff  E99D00             jmp 0xd99f
00d902  C45E06             les bx,[bp+0x6]
00d905  26C45F5C           les bx,[es:bx+0x5c]
00d909  8B46F4             mov ax,[bp-0xc]
00d90c  D1E0               shl ax,1
00d90e  D1E0               shl ax,1
00d910  03D8               add bx,ax
00d912  268B07             mov ax,[es:bx]
00d915  8946F8             mov [bp-0x8],ax
00d918  C45E06             les bx,[bp+0x6]
00d91b  26C45F5C           les bx,[es:bx+0x5c]
00d91f  8B46F4             mov ax,[bp-0xc]
00d922  D1E0               shl ax,1
00d924  D1E0               shl ax,1
00d926  03D8               add bx,ax
00d928  268B4702           mov ax,[es:bx+0x2]
00d92c  8946F6             mov [bp-0xa],ax
00d92f  C45E06             les bx,[bp+0x6]
00d932  26C45F50           les bx,[es:bx+0x50]
00d936  8B46FA             mov ax,[bp-0x6]
00d939  D1E0               shl ax,1
00d93b  D1E0               shl ax,1
00d93d  03D8               add bx,ax
00d93f  268B5702           mov dx,[es:bx+0x2]
00d943  268B07             mov ax,[es:bx]
00d946  8B5EF4             mov bx,[bp-0xc]
00d949  43                 inc bx
00d94a  D1E3               shl bx,1
00d94c  D1E3               shl bx,1
00d94e  52                 push dx
00d94f  50                 push ax
00d950  53                 push bx
00d951  C45E06             les bx,[bp+0x6]
00d954  58                 pop ax
00d955  03D8               add bx,ax
00d957  58                 pop ax
00d958  5A                 pop dx
00d959  26895706           mov [es:bx+0x6],dx
00d95d  26894704           mov [es:bx+0x4],ax
00d961  FF46FA             inc word [bp-0x6]
00d964  FF760A             push word [bp+0xa]
00d967  FF76F8             push word [bp-0x8]
00d96a  FF76F6             push word [bp-0xa]
00d96d  FF46F4             inc word [bp-0xc]
00d970  8B46F4             mov ax,[bp-0xc]
00d973  50                 push ax
00d974  FF7608             push word [bp+0x8]
00d977  FF7606             push word [bp+0x6]
00d97a  0E                 push cs
00d97b  E85CFC             call 0xd5da
00d97e  83C40C             add sp,byte +0xc
00d981  3DFFFF             cmp ax,0xffff
00d984  7412               jz 0xd998
00d986  C45E06             les bx,[bp+0x6]
00d989  268B4754           mov ax,[es:bx+0x54]
00d98d  3B46FA             cmp ax,[bp-0x6]
00d990  7C06               jl 0xd998
00d992  837EF413           cmp word [bp-0xc],byte +0x13
00d996  7505               jnz 0xd99d
00d998  C746FE0100         mov word [bp-0x2],0x1
00d99d  EB05               jmp short 0xd9a4
00d99f  C746FC0100         mov word [bp-0x4],0x1
00d9a4  837EFC00           cmp word [bp-0x4],byte +0x0
00d9a8  7503               jnz 0xd9ad
00d9aa  E91FFF             jmp 0xd8cc
00d9ad  E97E00             jmp 0xda2e
00d9b0  C45E06             les bx,[bp+0x6]
00d9b3  268B874C01         mov ax,[es:bx+0x14c]
00d9b8  0346F8             add ax,[bp-0x8]
00d9bb  40                 inc ax
00d9bc  40                 inc ax
00d9bd  8946F8             mov [bp-0x8],ax
00d9c0  C45E06             les bx,[bp+0x6]
00d9c3  26C45F50           les bx,[es:bx+0x50]
00d9c7  8B46FA             mov ax,[bp-0x6]
00d9ca  D1E0               shl ax,1
00d9cc  D1E0               shl ax,1
00d9ce  03D8               add bx,ax
00d9d0  268B5702           mov dx,[es:bx+0x2]
00d9d4  268B07             mov ax,[es:bx]
00d9d7  8B5EF4             mov bx,[bp-0xc]
00d9da  43                 inc bx
00d9db  D1E3               shl bx,1
00d9dd  D1E3               shl bx,1
00d9df  52                 push dx
00d9e0  50                 push ax
00d9e1  53                 push bx
00d9e2  C45E06             les bx,[bp+0x6]
00d9e5  58                 pop ax
00d9e6  03D8               add bx,ax
00d9e8  58                 pop ax
00d9e9  5A                 pop dx
00d9ea  26895706           mov [es:bx+0x6],dx
00d9ee  26894704           mov [es:bx+0x4],ax
00d9f2  FF46FA             inc word [bp-0x6]
00d9f5  FF760A             push word [bp+0xa]
00d9f8  FF76F8             push word [bp-0x8]
00d9fb  FF76F6             push word [bp-0xa]
00d9fe  FF46F4             inc word [bp-0xc]
00da01  8B46F4             mov ax,[bp-0xc]
00da04  50                 push ax
00da05  FF7608             push word [bp+0x8]
00da08  FF7606             push word [bp+0x6]
00da0b  0E                 push cs
00da0c  E8CBFB             call 0xd5da
00da0f  83C40C             add sp,byte +0xc
00da12  3DFFFF             cmp ax,0xffff
00da15  7412               jz 0xda29
00da17  C45E06             les bx,[bp+0x6]
00da1a  268B4754           mov ax,[es:bx+0x54]
00da1e  3B46FA             cmp ax,[bp-0x6]
00da21  7C06               jl 0xda29
00da23  837EF413           cmp word [bp-0xc],byte +0x13
00da27  7505               jnz 0xda2e
00da29  C746FE0100         mov word [bp-0x2],0x1
00da2e  837EFE00           cmp word [bp-0x2],byte +0x0
00da32  7503               jnz 0xda37
00da34  E979FF             jmp 0xd9b0
00da37  B8D60D             mov ax,0xdd6
00da3a  8CDA               mov dx,ds
00da3c  8B5EF4             mov bx,[bp-0xc]
00da3f  D1E3               shl bx,1
00da41  D1E3               shl bx,1
00da43  52                 push dx
00da44  50                 push ax
00da45  53                 push bx
00da46  C45E06             les bx,[bp+0x6]
00da49  58                 pop ax
00da4a  03D8               add bx,ax
00da4c  58                 pop ax
00da4d  5A                 pop dx
00da4e  26895706           mov [es:bx+0x6],dx
00da52  26894704           mov [es:bx+0x4],ax
00da56  C45E06             les bx,[bp+0x6]
00da59  26895706           mov [es:bx+0x6],dx
00da5d  26894704           mov [es:bx+0x4],ax
00da61  8B46F8             mov ax,[bp-0x8]
00da64  40                 inc ax
00da65  40                 inc ax
00da66  C45E06             les bx,[bp+0x6]
00da69  2689874201         mov [es:bx+0x142],ax
00da6e  C45E06             les bx,[bp+0x6]
00da71  2603874C01         add ax,[es:bx+0x14c]
00da76  C45E06             les bx,[bp+0x6]
00da79  2689874601         mov [es:bx+0x146],ax
00da7e  1E                 push ds
00da7f  B82D0D             mov ax,0xd2d
00da82  50                 push ax
00da83  9A240C7E0A         call 0xa7e:0xc24
00da88  83C404             add sp,byte +0x4
00da8b  8B56F4             mov dx,[bp-0xc]
00da8e  4A                 dec dx
00da8f  D1E2               shl dx,1
00da91  D1E2               shl dx,1
00da93  D1E2               shl dx,1
00da95  C45E06             les bx,[bp+0x6]
00da98  03DA               add bx,dx
00da9a  268B5764           mov dx,[es:bx+0x64]
00da9e  C45E06             les bx,[bp+0x6]
00daa1  2689974401         mov [es:bx+0x144],dx
00daa6  03C2               add ax,dx
00daa8  C45E06             les bx,[bp+0x6]
00daab  2689874801         mov [es:bx+0x148],ax
00dab0  C45E06             les bx,[bp+0x6]
00dab3  26C45F5C           les bx,[es:bx+0x5c]
00dab7  26837F0400         cmp word [es:bx+0x4],byte +0x0
00dabc  7403               jz 0xdac1
00dabe  E9EC00             jmp 0xdbad
00dac1  C45E06             les bx,[bp+0x6]
00dac4  26C49F3A01         les bx,[es:bx+0x13a]
00dac9  26833FFF           cmp word [es:bx],byte -0x1
00dacd  7403               jz 0xdad2
00dacf  E9D900             jmp 0xdbab
00dad2  C45E06             les bx,[bp+0x6]
00dad5  26C45F5C           les bx,[es:bx+0x5c]
00dad9  268B37             mov si,[es:bx]
00dadc  83C6FE             add si,byte -0x2
00dadf  C45E06             les bx,[bp+0x6]
00dae2  26C49F3A01         les bx,[es:bx+0x13a]
00dae7  26897704           mov [es:bx+0x4],si
00daeb  C45E06             les bx,[bp+0x6]
00daee  262BB74C01         sub si,[es:bx+0x14c]
00daf3  0BF6               or si,si
00daf5  7D0F               jnl 0xdb06
00daf7  C45E06             les bx,[bp+0x6]
00dafa  26C49F3A01         les bx,[es:bx+0x13a]
00daff  26C7070000         mov word [es:bx],0x0
00db04  EB0B               jmp short 0xdb11
00db06  C45E06             les bx,[bp+0x6]
00db09  26C49F3A01         les bx,[es:bx+0x13a]
00db0e  268937             mov [es:bx],si
00db11  C45E06             les bx,[bp+0x6]
00db14  268B873801         mov ax,[es:bx+0x138]
00db19  C45E06             les bx,[bp+0x6]
00db1c  26C49F3A01         les bx,[es:bx+0x13a]
00db21  26894706           mov [es:bx+0x6],ax
00db25  C45E06             les bx,[bp+0x6]
00db28  268B476C           mov ax,[es:bx+0x6c]
00db2c  C45E06             les bx,[bp+0x6]
00db2f  26C49F3A01         les bx,[es:bx+0x13a]
00db34  26894702           mov [es:bx+0x2],ax
00db38  8B76F8             mov si,[bp-0x8]
00db3b  46                 inc si
00db3c  46                 inc si
00db3d  C45E06             les bx,[bp+0x6]
00db40  26C49F3E01         les bx,[es:bx+0x13e]
00db45  268937             mov [es:bx],si
00db48  C45E06             les bx,[bp+0x6]
00db4b  2603B74C01         add si,[es:bx+0x14c]
00db50  9AEF360000         call 0x0:0x36ef
00db55  3BC6               cmp ax,si
00db57  7D13               jnl 0xdb6c
00db59  9AEF360000         call 0x0:0x36ef
00db5e  C45E06             les bx,[bp+0x6]
00db61  26C49F3E01         les bx,[es:bx+0x13e]
00db66  26894704           mov [es:bx+0x4],ax
00db6a  EB0C               jmp short 0xdb78
00db6c  C45E06             les bx,[bp+0x6]
00db6f  26C49F3E01         les bx,[es:bx+0x13e]
00db74  26897704           mov [es:bx+0x4],si
00db78  C45E06             les bx,[bp+0x6]
00db7b  268B873801         mov ax,[es:bx+0x138]
00db80  C45E06             les bx,[bp+0x6]
00db83  26C49F3E01         les bx,[es:bx+0x13e]
00db88  26894706           mov [es:bx+0x6],ax
00db8c  8B46F4             mov ax,[bp-0xc]
00db8f  48                 dec ax
00db90  D1E0               shl ax,1
00db92  D1E0               shl ax,1
00db94  D1E0               shl ax,1
00db96  C45E06             les bx,[bp+0x6]
00db99  03D8               add bx,ax
00db9b  268B4764           mov ax,[es:bx+0x64]
00db9f  C45E06             les bx,[bp+0x6]
00dba2  26C49F3E01         les bx,[es:bx+0x13e]
00dba7  26894702           mov [es:bx+0x2],ax
00dbab  EB60               jmp short 0xdc0d
00dbad  33C0               xor ax,ax
00dbaf  C45E06             les bx,[bp+0x6]
00dbb2  26C49F3E01         les bx,[es:bx+0x13e]
00dbb7  26894706           mov [es:bx+0x6],ax
00dbbb  C45E06             les bx,[bp+0x6]
00dbbe  26C49F3E01         les bx,[es:bx+0x13e]
00dbc3  26894704           mov [es:bx+0x4],ax
00dbc7  C45E06             les bx,[bp+0x6]
00dbca  26C49F3E01         les bx,[es:bx+0x13e]
00dbcf  26894702           mov [es:bx+0x2],ax
00dbd3  C45E06             les bx,[bp+0x6]
00dbd6  26C49F3E01         les bx,[es:bx+0x13e]
00dbdb  268907             mov [es:bx],ax
00dbde  C45E06             les bx,[bp+0x6]
00dbe1  26C49F3A01         les bx,[es:bx+0x13a]
00dbe6  26894706           mov [es:bx+0x6],ax
00dbea  C45E06             les bx,[bp+0x6]
00dbed  26C49F3A01         les bx,[es:bx+0x13a]
00dbf2  26894704           mov [es:bx+0x4],ax
00dbf6  C45E06             les bx,[bp+0x6]
00dbf9  26C49F3A01         les bx,[es:bx+0x13a]
00dbfe  26894702           mov [es:bx+0x2],ax
00dc02  C45E06             les bx,[bp+0x6]
00dc05  26C49F3A01         les bx,[es:bx+0x13a]
00dc0a  268907             mov [es:bx],ax
00dc0d  FF4EF4             dec word [bp-0xc]
00dc10  8B46F4             mov ax,[bp-0xc]
00dc13  C45E06             les bx,[bp+0x6]
00dc16  2689873201         mov [es:bx+0x132],ax
00dc1b  C45E06             les bx,[bp+0x6]
00dc1e  268B873401         mov ax,[es:bx+0x134]
00dc23  0346F4             add ax,[bp-0xc]
00dc26  EB00               jmp short 0xdc28
00dc28  5E                 pop si
00dc29  8BE5               mov sp,bp
00dc2b  5D                 pop bp
00dc2c  CB                 retf
00dc2d  55                 push bp
00dc2e  8BEC               mov bp,sp
00dc30  C45E06             les bx,[bp+0x6]
00dc33  268B873401         mov ax,[es:bx+0x134]
00dc38  C45E06             les bx,[bp+0x6]
00dc3b  2603873201         add ax,[es:bx+0x132]
00dc40  C45E06             les bx,[bp+0x6]
00dc43  263B4754           cmp ax,[es:bx+0x54]
00dc47  7D3C               jnl 0xdc85
00dc49  C45E06             les bx,[bp+0x6]
00dc4c  2683BF4A0100       cmp word [es:bx+0x14a],byte +0x0
00dc52  752F               jnz 0xdc83
00dc54  C45E06             les bx,[bp+0x6]
00dc57  26C7874A010100     mov word [es:bx+0x14a],0x1
00dc5e  C45E06             les bx,[bp+0x6]
00dc61  268B874201         mov ax,[es:bx+0x142]
00dc66  C45E06             les bx,[bp+0x6]
00dc69  2603875401         add ax,[es:bx+0x154]
00dc6e  50                 push ax
00dc6f  C45E06             les bx,[bp+0x6]
00dc72  26FFB74401         push word [es:bx+0x144]
00dc77  1E                 push ds
00dc78  B82D0D             mov ax,0xd2d
00dc7b  50                 push ax
00dc7c  9A1D087E0A         call 0xa7e:0x81d
00dc81  8BE5               mov sp,bp
00dc83  EB3C               jmp short 0xdcc1
00dc85  C45E06             les bx,[bp+0x6]
00dc88  2683BF4A0100       cmp word [es:bx+0x14a],byte +0x0
00dc8e  7431               jz 0xdcc1
00dc90  C45E06             les bx,[bp+0x6]
00dc93  26C7874A010000     mov word [es:bx+0x14a],0x0
00dc9a  C45E06             les bx,[bp+0x6]
00dc9d  26FFB74601         push word [es:bx+0x146]
00dca2  C45E06             les bx,[bp+0x6]
00dca5  26FFB74801         push word [es:bx+0x148]
00dcaa  C45E06             les bx,[bp+0x6]
00dcad  26FFB74201         push word [es:bx+0x142]
00dcb2  C45E06             les bx,[bp+0x6]
00dcb5  26FFB74401         push word [es:bx+0x144]
00dcba  9A4B007E0A         call 0xa7e:0x4b
00dcbf  8BE5               mov sp,bp
00dcc1  5D                 pop bp
00dcc2  CB                 retf
00dcc3  55                 push bp
00dcc4  8BEC               mov bp,sp
00dcc6  83EC0A             sub sp,byte +0xa
00dcc9  837E0A00           cmp word [bp+0xa],byte +0x0
00dccd  7556               jnz 0xdd25
00dccf  C45E06             les bx,[bp+0x6]
00dcd2  2683BF4E0100       cmp word [es:bx+0x14e],byte +0x0
00dcd8  7E47               jng 0xdd21
00dcda  C45E06             les bx,[bp+0x6]
00dcdd  268B874E01         mov ax,[es:bx+0x14e]
00dce2  C45E06             les bx,[bp+0x6]
00dce5  263B873201         cmp ax,[es:bx+0x132]
00dcea  7F35               jg 0xdd21
00dcec  C45E06             les bx,[bp+0x6]
00dcef  268B874E01         mov ax,[es:bx+0x14e]
00dcf4  D1E0               shl ax,1
00dcf6  D1E0               shl ax,1
00dcf8  D1E0               shl ax,1
00dcfa  C45E06             les bx,[bp+0x6]
00dcfd  03D8               add bx,ax
00dcff  83C362             add bx,byte +0x62
00dd02  8C46FC             mov [bp-0x4],es
00dd05  895EFA             mov [bp-0x6],bx
00dd08  C45E06             les bx,[bp+0x6]
00dd0b  268B874E01         mov ax,[es:bx+0x14e]
00dd10  D1E0               shl ax,1
00dd12  C45E06             les bx,[bp+0x6]
00dd15  03D8               add bx,ax
00dd17  268B870801         mov ax,[es:bx+0x108]
00dd1c  8946FE             mov [bp-0x2],ax
00dd1f  EB02               jmp short 0xdd23
00dd21  EB7B               jmp short 0xdd9e
00dd23  EB3E               jmp short 0xdd63
00dd25  C45E06             les bx,[bp+0x6]
00dd28  268B4760           mov ax,[es:bx+0x60]
00dd2c  D1E0               shl ax,1
00dd2e  D1E0               shl ax,1
00dd30  D1E0               shl ax,1
00dd32  C45E06             les bx,[bp+0x6]
00dd35  03D8               add bx,ax
00dd37  83C362             add bx,byte +0x62
00dd3a  8C46FC             mov [bp-0x4],es
00dd3d  895EFA             mov [bp-0x6],bx
00dd40  C45E06             les bx,[bp+0x6]
00dd43  268B4760           mov ax,[es:bx+0x60]
00dd47  D1E0               shl ax,1
00dd49  C45E06             les bx,[bp+0x6]
00dd4c  03D8               add bx,ax
00dd4e  268B870801         mov ax,[es:bx+0x108]
00dd53  8946FE             mov [bp-0x2],ax
00dd56  FF7608             push word [bp+0x8]
00dd59  FF7606             push word [bp+0x6]
00dd5c  0E                 push cs
00dd5d  E8CDFE             call 0xdc2d
00dd60  83C404             add sp,byte +0x4
00dd63  C45EFA             les bx,[bp-0x6]
00dd66  268B4704           mov ax,[es:bx+0x4]
00dd6a  C45EFA             les bx,[bp-0x6]
00dd6d  262B07             sub ax,[es:bx]
00dd70  8946F6             mov [bp-0xa],ax
00dd73  C45EFA             les bx,[bp-0x6]
00dd76  268B4706           mov ax,[es:bx+0x6]
00dd7a  2B46FE             sub ax,[bp-0x2]
00dd7d  050400             add ax,0x4
00dd80  8946F8             mov [bp-0x8],ax
00dd83  FF76F8             push word [bp-0x8]
00dd86  FF76F6             push word [bp-0xa]
00dd89  C45EFA             les bx,[bp-0x6]
00dd8c  26FF37             push word [es:bx]
00dd8f  8B46FE             mov ax,[bp-0x2]
00dd92  05FEFF             add ax,0xfffe
00dd95  50                 push ax
00dd96  9A040B7E0A         call 0xa7e:0xb04
00dd9b  83C408             add sp,byte +0x8
00dd9e  8BE5               mov sp,bp
00dda0  5D                 pop bp
00dda1  CB                 retf
00dda2  55                 push bp
00dda3  8BEC               mov bp,sp
00dda5  83EC02             sub sp,byte +0x2
00dda8  C746FE0100         mov word [bp-0x2],0x1
00ddad  EB35               jmp short 0xdde4
00ddaf  C45E06             les bx,[bp+0x6]
00ddb2  26FF7708           push word [es:bx+0x8]
00ddb6  C45E06             les bx,[bp+0x6]
00ddb9  26FF770A           push word [es:bx+0xa]
00ddbd  8B46FE             mov ax,[bp-0x2]
00ddc0  D1E0               shl ax,1
00ddc2  D1E0               shl ax,1
00ddc4  D1E0               shl ax,1
00ddc6  8B4E0C             mov cx,[bp+0xc]
00ddc9  8B5E0A             mov bx,[bp+0xa]
00ddcc  03D8               add bx,ax
00ddce  51                 push cx
00ddcf  53                 push bx
00ddd0  9AE7055F0B         call 0xb5f:0x5e7
00ddd5  83C408             add sp,byte +0x8
00ddd8  0AC0               or al,al
00ddda  7405               jz 0xdde1
00dddc  8B46FE             mov ax,[bp-0x2]
00dddf  EB0F               jmp short 0xddf0
00dde1  FF46FE             inc word [bp-0x2]
00dde4  8B46FE             mov ax,[bp-0x2]
00dde7  3B460E             cmp ax,[bp+0xe]
00ddea  7EC3               jng 0xddaf
00ddec  33C0               xor ax,ax
00ddee  EB00               jmp short 0xddf0
00ddf0  8BE5               mov sp,bp
00ddf2  5D                 pop bp
00ddf3  CB                 retf
00ddf4  55                 push bp
00ddf5  8BEC               mov bp,sp
00ddf7  33C0               xor ax,ax
00ddf9  50                 push ax
00ddfa  FF7608             push word [bp+0x8]
00ddfd  FF7606             push word [bp+0x6]
00de00  0E                 push cs
00de01  E8BFFE             call 0xdcc3
00de04  8BE5               mov sp,bp
00de06  817E0CC800         cmp word [bp+0xc],0xc8
00de0b  7549               jnz 0xde56
00de0d  C45E06             les bx,[bp+0x6]
00de10  268B873401         mov ax,[es:bx+0x134]
00de15  2B460A             sub ax,[bp+0xa]
00de18  7C0D               jl 0xde27
00de1a  8B460A             mov ax,[bp+0xa]
00de1d  C45E06             les bx,[bp+0x6]
00de20  2629873401         sub [es:bx+0x134],ax
00de25  EB2D               jmp short 0xde54
00de27  B80100             mov ax,0x1
00de2a  C45E06             les bx,[bp+0x6]
00de2d  26894760           mov [es:bx+0x60],ax
00de31  C45E06             les bx,[bp+0x6]
00de34  2689874E01         mov [es:bx+0x14e],ax
00de39  C45E06             les bx,[bp+0x6]
00de3c  268B4754           mov ax,[es:bx+0x54]
00de40  C45E06             les bx,[bp+0x6]
00de43  263B873201         cmp ax,[es:bx+0x132]
00de48  7E0A               jng 0xde54
00de4a  C45E06             les bx,[bp+0x6]
00de4d  26C78734010000     mov word [es:bx+0x134],0x0
00de54  EB57               jmp short 0xdead
00de56  C45E06             les bx,[bp+0x6]
00de59  268B873401         mov ax,[es:bx+0x134]
00de5e  C45E06             les bx,[bp+0x6]
00de61  2603873201         add ax,[es:bx+0x132]
00de66  03460A             add ax,[bp+0xa]
00de69  C45E06             les bx,[bp+0x6]
00de6c  263B4754           cmp ax,[es:bx+0x54]
00de70  7F0D               jg 0xde7f
00de72  8B460A             mov ax,[bp+0xa]
00de75  C45E06             les bx,[bp+0x6]
00de78  2601873401         add [es:bx+0x134],ax
00de7d  EB2E               jmp short 0xdead
00de7f  C45E06             les bx,[bp+0x6]
00de82  268B873201         mov ax,[es:bx+0x132]
00de87  C45E06             les bx,[bp+0x6]
00de8a  26894760           mov [es:bx+0x60],ax
00de8e  C45E06             les bx,[bp+0x6]
00de91  2689874E01         mov [es:bx+0x14e],ax
00de96  C45E06             les bx,[bp+0x6]
00de99  268B4754           mov ax,[es:bx+0x54]
00de9d  C45E06             les bx,[bp+0x6]
00dea0  262B873201         sub ax,[es:bx+0x132]
00dea5  C45E06             les bx,[bp+0x6]
00dea8  2689873401         mov [es:bx+0x134],ax
00dead  B80100             mov ax,0x1
00deb0  50                 push ax
00deb1  FF7608             push word [bp+0x8]
00deb4  FF7606             push word [bp+0x6]
00deb7  0E                 push cs
00deb8  E8EDF9             call 0xd8a8
00debb  8BE5               mov sp,bp
00debd  B80100             mov ax,0x1
00dec0  50                 push ax
00dec1  FF7608             push word [bp+0x8]
00dec4  FF7606             push word [bp+0x6]
00dec7  0E                 push cs
00dec8  E8F8FD             call 0xdcc3
00decb  8BE5               mov sp,bp
00decd  5D                 pop bp
00dece  CB                 retf
00decf  55                 push bp
00ded0  8BEC               mov bp,sp
00ded2  C45E0A             les bx,[bp+0xa]
00ded5  268C5F02           mov [es:bx+0x2],ds
00ded9  26C707D70D         mov word [es:bx],0xdd7
00dede  C45E0A             les bx,[bp+0xa]
00dee1  26C747560000       mov word [es:bx+0x56],0x0
00dee7  C45E0A             les bx,[bp+0xa]
00deea  26C747600100       mov word [es:bx+0x60],0x1
00def0  C45E0A             les bx,[bp+0xa]
00def3  268C9F0401         mov [es:bx+0x104],ds
00def8  26C7870201360D     mov word [es:bx+0x102],0xd36
00deff  C45E0A             les bx,[bp+0xa]
00df02  26C7870601FFFF     mov word [es:bx+0x106],0xffff
00df09  C45E0A             les bx,[bp+0xa]
00df0c  26C78734010000     mov word [es:bx+0x134],0x0
00df13  9AEF360000         call 0x0:0x36ef
00df18  8BE5               mov sp,bp
00df1a  C45E0A             les bx,[bp+0xa]
00df1d  2689873601         mov [es:bx+0x136],ax
00df22  9AE0360000         call 0x0:0x36e0
00df27  8BE5               mov sp,bp
00df29  C45E0A             les bx,[bp+0xa]
00df2c  2689873801         mov [es:bx+0x138],ax
00df31  C45E0A             les bx,[bp+0xa]
00df34  26C7874E010000     mov word [es:bx+0x14e],0x0
00df3b  C706045EFFFF       mov word [0x5e04],0xffff
00df41  C45E0A             les bx,[bp+0xa]
00df44  268C9F3C01         mov [es:bx+0x13c],ds
00df49  26C7873A01045E     mov word [es:bx+0x13a],0x5e04
00df50  C45E0A             les bx,[bp+0xa]
00df53  268C9F4001         mov [es:bx+0x140],ds
00df58  26C7873E010C5E     mov word [es:bx+0x13e],0x5e0c
00df5f  C45E0A             les bx,[bp+0xa]
00df62  26C7874A010000     mov word [es:bx+0x14a],0x0
00df69  9A50077E0A         call 0xa7e:0x750
00df6e  8BE5               mov sp,bp
00df70  C45E0A             les bx,[bp+0xa]
00df73  2689874C01         mov [es:bx+0x14c],ax
00df78  C45E0A             les bx,[bp+0xa]
00df7b  26C78752010000     mov word [es:bx+0x152],0x0
00df82  26C78750010000     mov word [es:bx+0x150],0x0
00df89  C45E0A             les bx,[bp+0xa]
00df8c  268C5F5E           mov [es:bx+0x5e],ds
00df90  26C7475C3E0D       mov word [es:bx+0x5c],0xd3e
00df96  C45E0A             les bx,[bp+0xa]
00df99  268C5F5A           mov [es:bx+0x5a],ds
00df9d  26C74758225E       mov word [es:bx+0x58],0x5e22
00dfa3  C45E0A             les bx,[bp+0xa]
00dfa6  268C9F3001         mov [es:bx+0x130],ds
00dfab  26C7872E01145E     mov word [es:bx+0x12e],0x5e14
00dfb2  8B4606             mov ax,[bp+0x6]
00dfb5  0B4608             or ax,[bp+0x8]
00dfb8  744F               jz 0xe009
00dfba  C45E0A             les bx,[bp+0xa]
00dfbd  26C747540100       mov word [es:bx+0x54],0x1
00dfc3  EB07               jmp short 0xdfcc
00dfc5  C45E0A             les bx,[bp+0xa]
00dfc8  26FF4754           inc word [es:bx+0x54]
00dfcc  C45E0A             les bx,[bp+0xa]
00dfcf  268B4754           mov ax,[es:bx+0x54]
00dfd3  D1E0               shl ax,1
00dfd5  D1E0               shl ax,1
00dfd7  C45E06             les bx,[bp+0x6]
00dfda  03D8               add bx,ax
00dfdc  26FF7702           push word [es:bx+0x2]
00dfe0  26FF37             push word [es:bx]
00dfe3  9A0C00F924         call 0x24f9:0xc
00dfe8  8BE5               mov sp,bp
00dfea  0BC0               or ax,ax
00dfec  75D7               jnz 0xdfc5
00dfee  C45E0A             les bx,[bp+0xa]
00dff1  26FF4F54           dec word [es:bx+0x54]
00dff5  8B5608             mov dx,[bp+0x8]
00dff8  8B4606             mov ax,[bp+0x6]
00dffb  050400             add ax,0x4
00dffe  C45E0A             les bx,[bp+0xa]
00e001  26895752           mov [es:bx+0x52],dx
00e005  26894750           mov [es:bx+0x50],ax
00e009  5D                 pop bp
00e00a  CB                 retf
00e00b  55                 push bp
00e00c  8BEC               mov bp,sp
00e00e  81EC6601           sub sp,0x166
00e012  16                 push ss
00e013  8D869AFE           lea ax,[bp-0x166]
00e017  50                 push ax
00e018  FF760C             push word [bp+0xc]
00e01b  FF760A             push word [bp+0xa]
00e01e  0E                 push cs
00e01f  E8ADFE             call 0xdecf
00e022  83C408             add sp,byte +0x8
00e025  C45E06             les bx,[bp+0x6]
00e028  8C869CFE           mov [bp-0x164],es
00e02c  899E9AFE           mov [bp-0x166],bx
00e030  8B460E             mov ax,[bp+0xe]
00e033  8986F0FE           mov [bp-0x110],ax
00e037  C45E10             les bx,[bp+0x10]
00e03a  8C86F4FE           mov [bp-0x10c],es
00e03e  899EF2FE           mov [bp-0x10e],bx
00e042  C45E14             les bx,[bp+0x14]
00e045  8C86F8FE           mov [bp-0x108],es
00e049  899EF6FE           mov [bp-0x10a],bx
00e04d  8B4618             mov ax,[bp+0x18]
00e050  8986FAFE           mov [bp-0x106],ax
00e054  8CD3               mov bx,ss
00e056  8EC3               mov es,bx
00e058  8D5EF0             lea bx,[bp-0x10]
00e05b  8C46CA             mov [bp-0x36],es
00e05e  895EC8             mov [bp-0x38],bx
00e061  16                 push ss
00e062  8D869AFE           lea ax,[bp-0x166]
00e066  50                 push ax
00e067  9A610C430D         call 0xd43:0xc61
00e06c  83C404             add sp,byte +0x4
00e06f  8946FE             mov [bp-0x2],ax
00e072  C45ED4             les bx,[bp-0x2c]
00e075  26C707FFFF         mov word [es:bx],0xffff
00e07a  F7460E0400         test word [bp+0xe],0x4
00e07f  7407               jz 0xe088
00e081  8B46CC             mov ax,[bp-0x34]
00e084  EB07               jmp short 0xe08d
00e086  EB05               jmp short 0xe08d
00e088  8B46FE             mov ax,[bp-0x2]
00e08b  EB00               jmp short 0xe08d
00e08d  8BE5               mov sp,bp
00e08f  5D                 pop bp
00e090  CB                 retf
00e091  55                 push bp
00e092  8BEC               mov bp,sp
00e094  83EC0E             sub sp,byte +0xe
00e097  C646FB00           mov byte [bp-0x5],0x0
00e09b  C45E06             les bx,[bp+0x6]
00e09e  26F747560200       test word [es:bx+0x56],0x2
00e0a4  750A               jnz 0xe0b0
00e0a6  C45E06             les bx,[bp+0x6]
00e0a9  26C78754010100     mov word [es:bx+0x154],0x1
00e0b0  C45E06             les bx,[bp+0x6]
00e0b3  268B4760           mov ax,[es:bx+0x60]
00e0b7  C45E06             les bx,[bp+0x6]
00e0ba  263B4754           cmp ax,[es:bx+0x54]
00e0be  7D09               jnl 0xe0c9
00e0c0  C45E06             les bx,[bp+0x6]
00e0c3  268B4760           mov ax,[es:bx+0x60]
00e0c7  EB07               jmp short 0xe0d0
00e0c9  C45E06             les bx,[bp+0x6]
00e0cc  268B4754           mov ax,[es:bx+0x54]
00e0d0  C45E06             les bx,[bp+0x6]
00e0d3  26894760           mov [es:bx+0x60],ax
00e0d7  C45E06             les bx,[bp+0x6]
00e0da  26837F6001         cmp word [es:bx+0x60],byte +0x1
00e0df  7E09               jng 0xe0ea
00e0e1  C45E06             les bx,[bp+0x6]
00e0e4  268B4760           mov ax,[es:bx+0x60]
00e0e8  EB03               jmp short 0xe0ed
00e0ea  B80100             mov ax,0x1
00e0ed  C45E06             les bx,[bp+0x6]
00e0f0  26894760           mov [es:bx+0x60],ax
00e0f4  C45E06             les bx,[bp+0x6]
00e0f7  268B873401         mov ax,[es:bx+0x134]
00e0fc  C45E06             les bx,[bp+0x6]
00e0ff  268B5760           mov dx,[es:bx+0x60]
00e103  4A                 dec dx
00e104  3BC2               cmp ax,dx
00e106  7D0A               jnl 0xe112
00e108  C45E06             les bx,[bp+0x6]
00e10b  268B873401         mov ax,[es:bx+0x134]
00e110  EB08               jmp short 0xe11a
00e112  C45E06             les bx,[bp+0x6]
00e115  268B4760           mov ax,[es:bx+0x60]
00e119  48                 dec ax
00e11a  C45E06             les bx,[bp+0x6]
00e11d  2689873401         mov [es:bx+0x134],ax
00e122  C45E06             les bx,[bp+0x6]
00e125  268B873401         mov ax,[es:bx+0x134]
00e12a  C45E06             les bx,[bp+0x6]
00e12d  26294760           sub [es:bx+0x60],ax
00e131  C45E06             les bx,[bp+0x6]
00e134  26C49F2E01         les bx,[es:bx+0x12e]
00e139  8C46FE             mov [bp-0x2],es
00e13c  895EFC             mov [bp-0x4],bx
00e13f  C746F80000         mov word [bp-0x8],0x0
00e144  C746F60000         mov word [bp-0xa],0x0
00e149  C746F40000         mov word [bp-0xc],0x0
00e14e  EB1C               jmp short 0xe16c
00e150  C45E06             les bx,[bp+0x6]
00e153  26C41F             les bx,[es:bx]
00e156  035EF4             add bx,[bp-0xc]
00e159  26803FFF           cmp byte [es:bx],0xff
00e15d  750A               jnz 0xe169
00e15f  C746F80000         mov word [bp-0x8],0x0
00e164  C746F68403         mov word [bp-0xa],0x384
00e169  FF46F4             inc word [bp-0xc]
00e16c  C45E06             les bx,[bp+0x6]
00e16f  26C41F             les bx,[es:bx]
00e172  035EF4             add bx,[bp-0xc]
00e175  26803F00           cmp byte [es:bx],0x0
00e179  75D5               jnz 0xe150
00e17b  33C0               xor ax,ax
00e17d  50                 push ax
00e17e  FF7608             push word [bp+0x8]
00e181  FF7606             push word [bp+0x6]
00e184  0E                 push cs
00e185  E820F7             call 0xd8a8
00e188  83C406             add sp,byte +0x6
00e18b  C45E06             les bx,[bp+0x6]
00e18e  26F747560400       test word [es:bx+0x56],0x4
00e194  7412               jz 0xe1a8
00e196  C45E06             les bx,[bp+0x6]
00e199  268B4760           mov ax,[es:bx+0x60]
00e19d  C45E06             les bx,[bp+0x6]
00e1a0  2603873401         add ax,[es:bx+0x134]
00e1a5  E93706             jmp 0xe7df
00e1a8  C45E06             les bx,[bp+0x6]
00e1ab  26F747560100       test word [es:bx+0x56],0x1
00e1b1  750F               jnz 0xe1c2
00e1b3  C45E06             les bx,[bp+0x6]
00e1b6  268B4756           mov ax,[es:bx+0x56]
00e1ba  251000             and ax,0x10
00e1bd  3D1000             cmp ax,0x10
00e1c0  7411               jz 0xe1d3
00e1c2  B80100             mov ax,0x1
00e1c5  50                 push ax
00e1c6  FF7608             push word [bp+0x8]
00e1c9  FF7606             push word [bp+0x6]
00e1cc  0E                 push cs
00e1cd  E8F3FA             call 0xdcc3
00e1d0  83C406             add sp,byte +0x6
00e1d3  C45E06             les bx,[bp+0x6]
00e1d6  268B4760           mov ax,[es:bx+0x60]
00e1da  C45E06             les bx,[bp+0x6]
00e1dd  2689874E01         mov [es:bx+0x14e],ax
00e1e2  9ADB025216         call 0x1652:0x2db
00e1e7  C646F300           mov byte [bp-0xd],0x0
00e1eb  E99E05             jmp 0xe78c
00e1ee  803E960800         cmp byte [0x896],0x0
00e1f3  742D               jz 0xe222
00e1f5  8B56FE             mov dx,[bp-0x2]
00e1f8  8B46FC             mov ax,[bp-0x4]
00e1fb  050800             add ax,0x8
00e1fe  52                 push dx
00e1ff  50                 push ax
00e200  8B56FE             mov dx,[bp-0x2]
00e203  8B46FC             mov ax,[bp-0x4]
00e206  050A00             add ax,0xa
00e209  52                 push dx
00e20a  50                 push ax
00e20b  9A3B025F0B         call 0xb5f:0x23b
00e210  83C408             add sp,byte +0x8
00e213  A90100             test ax,0x1
00e216  740A               jz 0xe222
00e218  C45EFC             les bx,[bp-0x4]
00e21b  26C7070100         mov word [es:bx],0x1
00e220  EB1F               jmp short 0xe241
00e222  FF76FE             push word [bp-0x2]
00e225  FF76FC             push word [bp-0x4]
00e228  FF76F8             push word [bp-0x8]
00e22b  FF76F6             push word [bp-0xa]
00e22e  9A45097E0A         call 0xa7e:0x945
00e233  83C408             add sp,byte +0x8
00e236  50                 push ax
00e237  9ABB035F0B         call 0xb5f:0x3bb
00e23c  44                 inc sp
00e23d  44                 inc sp
00e23e  8846F3             mov [bp-0xd],al
00e241  C45EFC             les bx,[bp-0x4]
00e244  268B07             mov ax,[es:bx]
00e247  48                 dec ax
00e248  3D0C00             cmp ax,0xc
00e24b  7603               jna 0xe250
00e24d  E9A201             jmp 0xe3f2
00e250  8BD8               mov bx,ax
00e252  D1E3               shl bx,1
00e254  2EFFA7290E         jmp [cs:bx+0xe29]
00e259  43                 inc bx
00e25a  0E                 push cs
00e25b  340F               xor al,0xf
00e25d  C20FC2             ret 0xc20f
00e260  0FC20FC2           cmpps xmm1,oword [bx],byte 0xc2
00e264  0FC20FC2           cmpps xmm1,oword [bx],byte 0xc2
00e268  0FC20FC2           cmpps xmm1,oword [bx],byte 0xc2
00e26c  0FC20F2D           cmpps xmm1,oword [bx],byte 0x2d
00e270  0FBC0F             bsf cx,[bx]
00e273  C45EFC             les bx,[bp-0x4]
00e276  26FF7708           push word [es:bx+0x8]
00e27a  C45EFC             les bx,[bp-0x4]
00e27d  26FF770A           push word [es:bx+0xa]
00e281  C45E06             les bx,[bp+0x6]
00e284  26FFB73C01         push word [es:bx+0x13c]
00e289  26FFB73A01         push word [es:bx+0x13a]
00e28e  9AE7055F0B         call 0xb5f:0x5e7
00e293  83C408             add sp,byte +0x8
00e296  0AC0               or al,al
00e298  7415               jz 0xe2af
00e29a  0E                 push cs
00e29b  E8E5F2             call 0xd583
00e29e  0AC0               or al,al
00e2a0  7506               jnz 0xe2a8
00e2a2  C646F3C8           mov byte [bp-0xd],0xc8
00e2a6  EB04               jmp short 0xe2ac
00e2a8  C646F300           mov byte [bp-0xd],0x0
00e2ac  E9AB00             jmp 0xe35a
00e2af  C45EFC             les bx,[bp-0x4]
00e2b2  26FF7708           push word [es:bx+0x8]
00e2b6  C45EFC             les bx,[bp-0x4]
00e2b9  26FF770A           push word [es:bx+0xa]
00e2bd  C45E06             les bx,[bp+0x6]
00e2c0  26FFB74001         push word [es:bx+0x140]
00e2c5  26FFB73E01         push word [es:bx+0x13e]
00e2ca  9AE7055F0B         call 0xb5f:0x5e7
00e2cf  83C408             add sp,byte +0x8
00e2d2  0AC0               or al,al
00e2d4  7414               jz 0xe2ea
00e2d6  0E                 push cs
00e2d7  E8A9F2             call 0xd583
00e2da  0AC0               or al,al
00e2dc  7506               jnz 0xe2e4
00e2de  C646F3D0           mov byte [bp-0xd],0xd0
00e2e2  EB04               jmp short 0xe2e8
00e2e4  C646F300           mov byte [bp-0xd],0x0
00e2e8  EB70               jmp short 0xe35a
00e2ea  C646F3FC           mov byte [bp-0xd],0xfc
00e2ee  C746F40000         mov word [bp-0xc],0x0
00e2f3  EB46               jmp short 0xe33b
00e2f5  C45EFC             les bx,[bp-0x4]
00e2f8  26FF7708           push word [es:bx+0x8]
00e2fc  C45EFC             les bx,[bp-0x4]
00e2ff  26FF770A           push word [es:bx+0xa]
00e303  C45E06             les bx,[bp+0x6]
00e306  268B970401         mov dx,[es:bx+0x104]
00e30b  268B870201         mov ax,[es:bx+0x102]
00e310  8B5EF4             mov bx,[bp-0xc]
00e313  D1E3               shl bx,1
00e315  D1E3               shl bx,1
00e317  D1E3               shl bx,1
00e319  03C3               add ax,bx
00e31b  52                 push dx
00e31c  50                 push ax
00e31d  9AE7055F0B         call 0xb5f:0x5e7
00e322  83C408             add sp,byte +0x8
00e325  0AC0               or al,al
00e327  740F               jz 0xe338
00e329  8B46F4             mov ax,[bp-0xc]
00e32c  C45E06             les bx,[bp+0x6]
00e32f  2689870601         mov [es:bx+0x106],ax
00e334  C646FB01           mov byte [bp-0x5],0x1
00e338  FF46F4             inc word [bp-0xc]
00e33b  807EFB00           cmp byte [bp-0x5],0x0
00e33f  7519               jnz 0xe35a
00e341  C45E06             les bx,[bp+0x6]
00e344  26C49F0201         les bx,[es:bx+0x102]
00e349  8B46F4             mov ax,[bp-0xc]
00e34c  D1E0               shl ax,1
00e34e  D1E0               shl ax,1
00e350  D1E0               shl ax,1
00e352  03D8               add bx,ax
00e354  26833FFF           cmp word [es:bx],byte -0x1
00e358  759B               jnz 0xe2f5
00e35a  E99700             jmp 0xe3f4
00e35d  C646F3FE           mov byte [bp-0xd],0xfe
00e361  E99000             jmp 0xe3f4
00e364  C646F3FB           mov byte [bp-0xd],0xfb
00e368  C45EFC             les bx,[bp-0x4]
00e36b  26FF7708           push word [es:bx+0x8]
00e36f  C45EFC             les bx,[bp-0x4]
00e372  26FF770A           push word [es:bx+0xa]
00e376  C45E06             les bx,[bp+0x6]
00e379  26FFB73C01         push word [es:bx+0x13c]
00e37e  26FFB73A01         push word [es:bx+0x13a]
00e383  9AE7055F0B         call 0xb5f:0x5e7
00e388  83C408             add sp,byte +0x8
00e38b  0AC0               or al,al
00e38d  7527               jnz 0xe3b6
00e38f  C45EFC             les bx,[bp-0x4]
00e392  26FF7708           push word [es:bx+0x8]
00e396  C45EFC             les bx,[bp-0x4]
00e399  26FF770A           push word [es:bx+0xa]
00e39d  C45E06             les bx,[bp+0x6]
00e3a0  26FFB74001         push word [es:bx+0x140]
00e3a5  26FFB73E01         push word [es:bx+0x13e]
00e3aa  9AE7055F0B         call 0xb5f:0x5e7
00e3af  83C408             add sp,byte +0x8
00e3b2  0AC0               or al,al
00e3b4  7406               jz 0xe3bc
00e3b6  C646F300           mov byte [bp-0xd],0x0
00e3ba  EB2E               jmp short 0xe3ea
00e3bc  C45E06             les bx,[bp+0x6]
00e3bf  26FFB73201         push word [es:bx+0x132]
00e3c4  8B5608             mov dx,[bp+0x8]
00e3c7  8B4606             mov ax,[bp+0x6]
00e3ca  056200             add ax,0x62
00e3cd  52                 push dx
00e3ce  50                 push ax
00e3cf  C45E06             les bx,[bp+0x6]
00e3d2  26FFB73001         push word [es:bx+0x130]
00e3d7  26FFB72E01         push word [es:bx+0x12e]
00e3dc  0E                 push cs
00e3dd  E8C2F9             call 0xdda2
00e3e0  83C40A             add sp,byte +0xa
00e3e3  C45E06             les bx,[bp+0x6]
00e3e6  26894760           mov [es:bx+0x60],ax
00e3ea  EB08               jmp short 0xe3f4
00e3ec  C646F3FD           mov byte [bp-0xd],0xfd
00e3f0  EB02               jmp short 0xe3f4
00e3f2  EB00               jmp short 0xe3f4
00e3f4  8A46F3             mov al,[bp-0xd]
00e3f7  C45E06             les bx,[bp+0x6]
00e3fa  26C45F58           les bx,[es:bx+0x58]
00e3fe  268807             mov [es:bx],al
00e401  C746F40000         mov word [bp-0xc],0x0
00e406  EB03               jmp short 0xe40b
00e408  FF46F4             inc word [bp-0xc]
00e40b  C45E06             les bx,[bp+0x6]
00e40e  26C41F             les bx,[es:bx]
00e411  035EF4             add bx,[bp-0xc]
00e414  26803F00           cmp byte [es:bx],0x0
00e418  7411               jz 0xe42b
00e41a  C45E06             les bx,[bp+0x6]
00e41d  26C41F             les bx,[es:bx]
00e420  035EF4             add bx,[bp-0xc]
00e423  268A07             mov al,[es:bx]
00e426  3A46F3             cmp al,[bp-0xd]
00e429  75DD               jnz 0xe408
00e42b  C45E06             les bx,[bp+0x6]
00e42e  26C41F             les bx,[es:bx]
00e431  035EF4             add bx,[bp-0xc]
00e434  26803F00           cmp byte [es:bx],0x0
00e438  7403               jz 0xe43d
00e43a  E96403             jmp 0xe7a1
00e43d  807EF3FB           cmp byte [bp-0xd],0xfb
00e441  7403               jz 0xe446
00e443  E97900             jmp 0xe4bf
00e446  C45E06             les bx,[bp+0x6]
00e449  26837F6000         cmp word [es:bx+0x60],byte +0x0
00e44e  745E               jz 0xe4ae
00e450  C45E06             les bx,[bp+0x6]
00e453  26F747560800       test word [es:bx+0x56],0x8
00e459  7431               jz 0xe48c
00e45b  C45EFC             les bx,[bp-0x4]
00e45e  268B470A           mov ax,[es:bx+0xa]
00e462  C45E06             les bx,[bp+0x6]
00e465  268B5760           mov dx,[es:bx+0x60]
00e469  D1E2               shl dx,1
00e46b  C45E06             les bx,[bp+0x6]
00e46e  03DA               add bx,dx
00e470  263B870801         cmp ax,[es:bx+0x108]
00e475  7F15               jg 0xe48c
00e477  B020               mov al,0x20
00e479  8846F3             mov [bp-0xd],al
00e47c  C45E06             les bx,[bp+0x6]
00e47f  26C45F58           les bx,[es:bx+0x58]
00e483  268807             mov [es:bx],al
00e486  C646FB01           mov byte [bp-0x5],0x1
00e48a  EB20               jmp short 0xe4ac
00e48c  C45E06             les bx,[bp+0x6]
00e48f  268B4760           mov ax,[es:bx+0x60]
00e493  C45E06             les bx,[bp+0x6]
00e496  263B874E01         cmp ax,[es:bx+0x14e]
00e49b  750F               jnz 0xe4ac
00e49d  B00D               mov al,0xd
00e49f  8846F3             mov [bp-0xd],al
00e4a2  C45E06             les bx,[bp+0x6]
00e4a5  26C45F58           les bx,[es:bx+0x58]
00e4a9  268807             mov [es:bx],al
00e4ac  EB0F               jmp short 0xe4bd
00e4ae  C45E06             les bx,[bp+0x6]
00e4b1  268B874E01         mov ax,[es:bx+0x14e]
00e4b6  C45E06             les bx,[bp+0x6]
00e4b9  26894760           mov [es:bx+0x60],ax
00e4bd  EB15               jmp short 0xe4d4
00e4bf  807EF3FD           cmp byte [bp-0xd],0xfd
00e4c3  750F               jnz 0xe4d4
00e4c5  B00D               mov al,0xd
00e4c7  8846F3             mov [bp-0xd],al
00e4ca  C45E06             les bx,[bp+0x6]
00e4cd  26C45F58           les bx,[es:bx+0x58]
00e4d1  268807             mov [es:bx],al
00e4d4  C45E06             les bx,[bp+0x6]
00e4d7  268B4754           mov ax,[es:bx+0x54]
00e4db  C45E06             les bx,[bp+0x6]
00e4de  263B873201         cmp ax,[es:bx+0x132]
00e4e3  7F03               jg 0xe4e8
00e4e5  E91C01             jmp 0xe604
00e4e8  8A46F3             mov al,[bp-0xd]
00e4eb  B400               mov ah,0x0
00e4ed  2DC700             sub ax,0xc7
00e4f0  3D0A00             cmp ax,0xa
00e4f3  7603               jna 0xe4f8
00e4f5  E90901             jmp 0xe601
00e4f8  8BD8               mov bx,ax
00e4fa  D1E3               shl bx,1
00e4fc  2EFFA7D110         jmp [cs:bx+0x10d1]
00e501  671132             adc [edx],si
00e504  11B611D1           adc [bp-0x2eef],si
00e508  1132               adc [bp+si],si
00e50a  11D1               adc cx,dx
00e50c  11E7               adc di,sp
00e50e  10D1               adc cl,dl
00e510  118111E7           adc [bx+di-0x18ef],ax
00e514  109B11C4           adc [bp+di-0x3bef],bl
00e518  5E                 pop si
00e519  06                 push es
00e51a  268B4760           mov ax,[es:bx+0x60]
00e51e  C45E06             les bx,[bp+0x6]
00e521  263B873201         cmp ax,[es:bx+0x132]
00e526  7C30               jl 0xe558
00e528  C45E06             les bx,[bp+0x6]
00e52b  268B873401         mov ax,[es:bx+0x134]
00e530  C45E06             les bx,[bp+0x6]
00e533  2603873201         add ax,[es:bx+0x132]
00e538  C45E06             les bx,[bp+0x6]
00e53b  263B4754           cmp ax,[es:bx+0x54]
00e53f  7D15               jnl 0xe556
00e541  B8D000             mov ax,0xd0
00e544  50                 push ax
00e545  B80100             mov ax,0x1
00e548  50                 push ax
00e549  FF7608             push word [bp+0x8]
00e54c  FF7606             push word [bp+0x6]
00e54f  0E                 push cs
00e550  E8A1F8             call 0xddf4
00e553  83C408             add sp,byte +0x8
00e556  EB07               jmp short 0xe55f
00e558  C45E06             les bx,[bp+0x6]
00e55b  26FF4760           inc word [es:bx+0x60]
00e55f  E99F00             jmp 0xe601
00e562  C45E06             les bx,[bp+0x6]
00e565  26837F6001         cmp word [es:bx+0x60],byte +0x1
00e56a  7F22               jg 0xe58e
00e56c  C45E06             les bx,[bp+0x6]
00e56f  2683BF340100       cmp word [es:bx+0x134],byte +0x0
00e575  7E15               jng 0xe58c
00e577  B8C800             mov ax,0xc8
00e57a  50                 push ax
00e57b  B80100             mov ax,0x1
00e57e  50                 push ax
00e57f  FF7608             push word [bp+0x8]
00e582  FF7606             push word [bp+0x6]
00e585  0E                 push cs
00e586  E86BF8             call 0xddf4
00e589  83C408             add sp,byte +0x8
00e58c  EB07               jmp short 0xe595
00e58e  C45E06             les bx,[bp+0x6]
00e591  26FF4F60           dec word [es:bx+0x60]
00e595  EB6A               jmp short 0xe601
00e597  B8C800             mov ax,0xc8
00e59a  50                 push ax
00e59b  C45E06             les bx,[bp+0x6]
00e59e  26FF7754           push word [es:bx+0x54]
00e5a2  FF7608             push word [bp+0x8]
00e5a5  FF7606             push word [bp+0x6]
00e5a8  0E                 push cs
00e5a9  E848F8             call 0xddf4
00e5ac  83C408             add sp,byte +0x8
00e5af  EB50               jmp short 0xe601
00e5b1  B8D000             mov ax,0xd0
00e5b4  50                 push ax
00e5b5  C45E06             les bx,[bp+0x6]
00e5b8  26FF7754           push word [es:bx+0x54]
00e5bc  FF7608             push word [bp+0x8]
00e5bf  FF7606             push word [bp+0x6]
00e5c2  0E                 push cs
00e5c3  E82EF8             call 0xddf4
00e5c6  83C408             add sp,byte +0x8
00e5c9  EB36               jmp short 0xe601
00e5cb  B8D000             mov ax,0xd0
00e5ce  50                 push ax
00e5cf  C45E06             les bx,[bp+0x6]
00e5d2  26FFB73201         push word [es:bx+0x132]
00e5d7  FF7608             push word [bp+0x8]
00e5da  FF7606             push word [bp+0x6]
00e5dd  0E                 push cs
00e5de  E813F8             call 0xddf4
00e5e1  83C408             add sp,byte +0x8
00e5e4  EB1B               jmp short 0xe601
00e5e6  B8C800             mov ax,0xc8
00e5e9  50                 push ax
00e5ea  C45E06             les bx,[bp+0x6]
00e5ed  26FFB73201         push word [es:bx+0x132]
00e5f2  FF7608             push word [bp+0x8]
00e5f5  FF7606             push word [bp+0x6]
00e5f8  0E                 push cs
00e5f9  E8F8F7             call 0xddf4
00e5fc  83C408             add sp,byte +0x8
00e5ff  EB00               jmp short 0xe601
00e601  E9DB00             jmp 0xe6df
00e604  8A46F3             mov al,[bp-0xd]
00e607  B400               mov ah,0x0
00e609  3DC800             cmp ax,0xc8
00e60c  7503               jnz 0xe611
00e60e  E98E00             jmp 0xe69f
00e611  7F24               jg 0xe637
00e613  3D3600             cmp ax,0x36
00e616  743F               jz 0xe657
00e618  7F0D               jg 0xe627
00e61a  3D3200             cmp ax,0x32
00e61d  7438               jz 0xe657
00e61f  3D3400             cmp ax,0x34
00e622  746A               jz 0xe68e
00e624  E9B800             jmp 0xe6df
00e627  3D3800             cmp ax,0x38
00e62a  7462               jz 0xe68e
00e62c  3DC700             cmp ax,0xc7
00e62f  7503               jnz 0xe634
00e631  E98F00             jmp 0xe6c3
00e634  E9A800             jmp 0xe6df
00e637  2DCB00             sub ax,0xcb
00e63a  3D0500             cmp ax,0x5
00e63d  7603               jna 0xe642
00e63f  E99D00             jmp 0xe6df
00e642  8BD8               mov bx,ax
00e644  D1E3               shl bx,1
00e646  2EFFA71B12         jmp [cs:bx+0x121b]
00e64b  6F                 outsw
00e64c  12AF1239           adc ch,[bx+0x3912]
00e650  12AF129E           adc ch,[bx-0x61ee]
00e654  1239               adc bh,[bx+di]
00e656  12C4               adc al,ah
00e658  5E                 pop si
00e659  06                 push es
00e65a  268B4756           mov ax,[es:bx+0x56]
00e65e  258000             and ax,0x80
00e661  3D8000             cmp ax,0x80
00e664  7503               jnz 0xe669
00e666  E97600             jmp 0xe6df
00e669  C45E06             les bx,[bp+0x6]
00e66c  268B4760           mov ax,[es:bx+0x60]
00e670  C45E06             les bx,[bp+0x6]
00e673  263B873201         cmp ax,[es:bx+0x132]
00e678  7C0B               jl 0xe685
00e67a  C45E06             les bx,[bp+0x6]
00e67d  26C747600100       mov word [es:bx+0x60],0x1
00e683  EB07               jmp short 0xe68c
00e685  C45E06             les bx,[bp+0x6]
00e688  26FF4760           inc word [es:bx+0x60]
00e68c  EB51               jmp short 0xe6df
00e68e  C45E06             les bx,[bp+0x6]
00e691  268B4756           mov ax,[es:bx+0x56]
00e695  258000             and ax,0x80
00e698  3D8000             cmp ax,0x80
00e69b  7502               jnz 0xe69f
00e69d  EB40               jmp short 0xe6df
00e69f  C45E06             les bx,[bp+0x6]
00e6a2  26837F6001         cmp word [es:bx+0x60],byte +0x1
00e6a7  7F11               jg 0xe6ba
00e6a9  C45E06             les bx,[bp+0x6]
00e6ac  268B873201         mov ax,[es:bx+0x132]
00e6b1  C45E06             les bx,[bp+0x6]
00e6b4  26894760           mov [es:bx+0x60],ax
00e6b8  EB07               jmp short 0xe6c1
00e6ba  C45E06             les bx,[bp+0x6]
00e6bd  26FF4F60           dec word [es:bx+0x60]
00e6c1  EB1C               jmp short 0xe6df
00e6c3  C45E06             les bx,[bp+0x6]
00e6c6  26C747600100       mov word [es:bx+0x60],0x1
00e6cc  EB11               jmp short 0xe6df
00e6ce  C45E06             les bx,[bp+0x6]
00e6d1  268B873201         mov ax,[es:bx+0x132]
00e6d6  C45E06             les bx,[bp+0x6]
00e6d9  26894760           mov [es:bx+0x60],ax
00e6dd  EB00               jmp short 0xe6df
00e6df  C45E06             les bx,[bp+0x6]
00e6e2  268B4756           mov ax,[es:bx+0x56]
00e6e6  258000             and ax,0x80
00e6e9  3D8000             cmp ax,0x80
00e6ec  755D               jnz 0xe74b
00e6ee  FF76F3             push word [bp-0xd]
00e6f1  9A6F077E0A         call 0xa7e:0x76f
00e6f6  44                 inc sp
00e6f7  44                 inc sp
00e6f8  0AC0               or al,al
00e6fa  744F               jz 0xe74b
00e6fc  C45E06             les bx,[bp+0x6]
00e6ff  26837F6001         cmp word [es:bx+0x60],byte +0x1
00e704  7518               jnz 0xe71e
00e706  C45E06             les bx,[bp+0x6]
00e709  268B873201         mov ax,[es:bx+0x132]
00e70e  8A56F3             mov dl,[bp-0xd]
00e711  B600               mov dh,0x0
00e713  83C2DA             add dx,byte -0x26
00e716  3BC2               cmp ax,dx
00e718  7C04               jl 0xe71e
00e71a  8046F30A           add byte [bp-0xd],0xa
00e71e  8A46F3             mov al,[bp-0xd]
00e721  B400               mov ah,0x0
00e723  05D0FF             add ax,0xffd0
00e726  7E23               jng 0xe74b
00e728  C45E06             les bx,[bp+0x6]
00e72b  268B873201         mov ax,[es:bx+0x132]
00e730  8A56F3             mov dl,[bp-0xd]
00e733  B600               mov dh,0x0
00e735  83C2D0             add dx,byte -0x30
00e738  3BC2               cmp ax,dx
00e73a  7C0F               jl 0xe74b
00e73c  8A46F3             mov al,[bp-0xd]
00e73f  B400               mov ah,0x0
00e741  05D0FF             add ax,0xffd0
00e744  C45E06             les bx,[bp+0x6]
00e747  26894760           mov [es:bx+0x60],ax
00e74b  C45E06             les bx,[bp+0x6]
00e74e  268B874E01         mov ax,[es:bx+0x14e]
00e753  C45E06             les bx,[bp+0x6]
00e756  263B4760           cmp ax,[es:bx+0x60]
00e75a  7421               jz 0xe77d
00e75c  33C0               xor ax,ax
00e75e  50                 push ax
00e75f  FF7608             push word [bp+0x8]
00e762  FF7606             push word [bp+0x6]
00e765  0E                 push cs
00e766  E85AF5             call 0xdcc3
00e769  83C406             add sp,byte +0x6
00e76c  B80100             mov ax,0x1
00e76f  50                 push ax
00e770  FF7608             push word [bp+0x8]
00e773  FF7606             push word [bp+0x6]
00e776  0E                 push cs
00e777  E849F5             call 0xdcc3
00e77a  83C406             add sp,byte +0x6
00e77d  C45E06             les bx,[bp+0x6]
00e780  268B4760           mov ax,[es:bx+0x60]
00e784  C45E06             les bx,[bp+0x6]
00e787  2689874E01         mov [es:bx+0x14e],ax
00e78c  807EF31B           cmp byte [bp-0xd],0x1b
00e790  740F               jz 0xe7a1
00e792  807EF30D           cmp byte [bp-0xd],0xd
00e796  7409               jz 0xe7a1
00e798  807EFB00           cmp byte [bp-0x5],0x0
00e79c  7503               jnz 0xe7a1
00e79e  E94DFA             jmp 0xe1ee
00e7a1  C45E06             les bx,[bp+0x6]
00e7a4  268B4756           mov ax,[es:bx+0x56]
00e7a8  254000             and ax,0x40
00e7ab  3D4000             cmp ax,0x40
00e7ae  7410               jz 0xe7c0
00e7b0  33C0               xor ax,ax
00e7b2  50                 push ax
00e7b3  FF7608             push word [bp+0x8]
00e7b6  FF7606             push word [bp+0x6]
00e7b9  0E                 push cs
00e7ba  E806F5             call 0xdcc3
00e7bd  83C406             add sp,byte +0x6
00e7c0  C45E06             les bx,[bp+0x6]
00e7c3  26C7874A010000     mov word [es:bx+0x14a],0x0
00e7ca  C45E06             les bx,[bp+0x6]
00e7cd  268B873401         mov ax,[es:bx+0x134]
00e7d2  C45E06             les bx,[bp+0x6]
00e7d5  26014760           add [es:bx+0x60],ax
00e7d9  268B4760           mov ax,[es:bx+0x60]
00e7dd  EB00               jmp short 0xe7df
00e7df  8BE5               mov sp,bp
00e7e1  5D                 pop bp
00e7e2  CB                 retf
00e7e3  55                 push bp
00e7e4  8BEC               mov bp,sp
00e7e6  81EC9600           sub sp,0x96
00e7ea  C7866EFF0100       mov word [bp-0x92],0x1
00e7f0  C68671FF01         mov byte [bp-0x8f],0x1
00e7f5  C78672FF0000       mov word [bp-0x8e],0x0
00e7fb  16                 push ss
00e7fc  8D8674FF           lea ax,[bp-0x8c]
00e800  50                 push ax
00e801  1E                 push ds
00e802  B8460D             mov ax,0xd46
00e805  50                 push ax
00e806  B90200             mov cx,0x2
00e809  9A40260000         call 0x0:0x2640
00e80e  16                 push ss
00e80f  8D8676FF           lea ax,[bp-0x8a]
00e813  50                 push ax
00e814  1E                 push ds
00e815  B8480D             mov ax,0xd48
00e818  50                 push ax
00e819  B96000             mov cx,0x60
00e81c  9A40260000         call 0x0:0x2640
00e821  C746D68000         mov word [bp-0x2a],0x80
00e826  16                 push ss
00e827  8D46D8             lea ax,[bp-0x28]
00e82a  50                 push ax
00e82b  1E                 push ds
00e82c  B8B00D             mov ax,0xdb0
00e82f  50                 push ax
00e830  B92600             mov cx,0x26
00e833  9A40260000         call 0x0:0x2640
00e838  A14260             mov ax,[0x6042]
00e83b  8946FE             mov [bp-0x2],ax
00e83e  B80100             mov ax,0x1
00e841  50                 push ax
00e842  B80100             mov ax,0x1
00e845  50                 push ax
00e846  9ABA018B13         call 0x138b:0x1ba
00e84b  83C404             add sp,byte +0x4
00e84e  FF36AC5A           push word [0x5aac]
00e852  9A0800FF1C         call 0x1cff:0x8
00e857  33C0               xor ax,ax
00e859  50                 push ax
00e85a  9AEF01791D         call 0x1d79:0x1ef
00e85f  33C0               xor ax,ax
00e861  50                 push ax
00e862  9AE300791D         call 0x1d79:0xe3
00e867  C6866DFF00         mov byte [bp-0x93],0x0
00e86c  C78672FF0000       mov word [bp-0x8e],0x0
00e872  E98001             jmp 0xe9f5
00e875  80BE71FF00         cmp byte [bp-0x8f],0x0
00e87a  7424               jz 0xe8a0
00e87c  C68671FF00         mov byte [bp-0x8f],0x0
00e881  803EBE6100         cmp byte [0x61be],0x0
00e886  740D               jz 0xe895
00e888  B87917             mov ax,0x1779
00e88b  50                 push ax
00e88c  9A000D1812         call 0x1218:0xd00
00e891  44                 inc sp
00e892  44                 inc sp
00e893  EB0B               jmp short 0xe8a0
00e895  B87817             mov ax,0x1778
00e898  50                 push ax
00e899  9A000D1812         call 0x1218:0xd00
00e89e  44                 inc sp
00e89f  44                 inc sp
00e8a0  FF36AC5A           push word [0x5aac]
00e8a4  9A0800FF1C         call 0x1cff:0x8
00e8a9  A0BE61             mov al,[0x61be]
00e8ac  B400               mov ah,0x0
00e8ae  8BD8               mov bx,ax
00e8b0  8A878204           mov al,[bx+0x482]
00e8b4  98                 cbw
00e8b5  50                 push ax
00e8b6  33C0               xor ax,ax
00e8b8  50                 push ax
00e8b9  9A0C00791D         call 0x1d79:0xc
00e8be  B82000             mov ax,0x20
00e8c1  50                 push ax
00e8c2  9AE300791D         call 0x1d79:0xe3
00e8c7  B8AA00             mov ax,0xaa
00e8ca  50                 push ax
00e8cb  B80A00             mov ax,0xa
00e8ce  50                 push ax
00e8cf  9A85360000         call 0x0:0x3685
00e8d4  83C404             add sp,byte +0x4
00e8d7  16                 push ss
00e8d8  8D46D8             lea ax,[bp-0x28]
00e8db  50                 push ax
00e8dc  9ADF008B13         call 0x138b:0xdf
00e8e1  83C404             add sp,byte +0x4
00e8e4  FF36AC5A           push word [0x5aac]
00e8e8  9A0800FF1C         call 0x1cff:0x8
00e8ed  A0BE61             mov al,[0x61be]
00e8f0  B400               mov ah,0x0
00e8f2  8BD8               mov bx,ax
00e8f4  8A878204           mov al,[bx+0x482]
00e8f8  98                 cbw
00e8f9  50                 push ax
00e8fa  33C0               xor ax,ax
00e8fc  50                 push ax
00e8fd  9A0C00791D         call 0x1d79:0xc
00e902  B82000             mov ax,0x20
00e905  50                 push ax
00e906  9AE300791D         call 0x1d79:0xe3
00e90b  FFB66EFF           push word [bp-0x92]
00e90f  1E                 push ds
00e910  B8A80D             mov ax,0xda8
00e913  50                 push ax
00e914  16                 push ss
00e915  8D866DFF           lea ax,[bp-0x93]
00e919  50                 push ax
00e91a  FF76D6             push word [bp-0x2a]
00e91d  16                 push ss
00e91e  8D8676FF           lea ax,[bp-0x8a]
00e922  50                 push ax
00e923  16                 push ss
00e924  8D8674FF           lea ax,[bp-0x8c]
00e928  50                 push ax
00e929  0E                 push cs
00e92a  E8DEF6             call 0xe00b
00e92d  83C414             add sp,byte +0x14
00e930  89866AFF           mov [bp-0x96],ax
00e934  80BE6DFFFF         cmp byte [bp-0x93],0xff
00e939  7505               jnz 0xe940
00e93b  C6866DFF1B         mov byte [bp-0x93],0x1b
00e940  80BE6DFF1B         cmp byte [bp-0x93],0x1b
00e945  7503               jnz 0xe94a
00e947  E9AB00             jmp 0xe9f5
00e94a  83BE6AFF00         cmp word [bp-0x96],byte +0x0
00e94f  7408               jz 0xe959
00e951  8B866AFF           mov ax,[bp-0x96]
00e955  89866EFF           mov [bp-0x92],ax
00e959  8B866AFF           mov ax,[bp-0x96]
00e95d  48                 dec ax
00e95e  3D0400             cmp ax,0x4
00e961  7603               jna 0xe966
00e963  E98800             jmp 0xe9ee
00e966  8BD8               mov bx,ax
00e968  D1E3               shl bx,1
00e96a  2EFFA73F15         jmp [cs:bx+0x153f]
00e96f  49                 dec cx
00e970  155115             adc ax,0x1551
00e973  81159C15           adc word [di],0x159c
00e977  B215               mov dl,0x15
00e979  C78672FF0100       mov word [bp-0x8e],0x1
00e97f  EB74               jmp short 0xe9f5
00e981  B80100             mov ax,0x1
00e984  50                 push ax
00e985  FF76FE             push word [bp-0x2]
00e988  9AED091812         call 0x1218:0x9ed
00e98d  83C404             add sp,byte +0x4
00e990  0AC0               or al,al
00e992  7411               jz 0xe9a5
00e994  A14260             mov ax,[0x6042]
00e997  8946FE             mov [bp-0x2],ax
00e99a  B80700             mov ax,0x7
00e99d  50                 push ax
00e99e  9AF8021812         call 0x1218:0x2f8
00e9a3  44                 inc sp
00e9a4  44                 inc sp
00e9a5  9A29007E0A         call 0xa7e:0x29
00e9aa  C68671FF01         mov byte [bp-0x8f],0x1
00e9af  EB44               jmp short 0xe9f5
00e9b1  9A29007E0A         call 0xa7e:0x29
00e9b6  33C0               xor ax,ax
00e9b8  50                 push ax
00e9b9  9ABA001812         call 0x1218:0xba
00e9be  44                 inc sp
00e9bf  44                 inc sp
00e9c0  9A29007E0A         call 0xa7e:0x29
00e9c5  C68671FF01         mov byte [bp-0x8f],0x1
00e9ca  EB29               jmp short 0xe9f5
00e9cc  9A29007E0A         call 0xa7e:0x29
00e9d1  9AD103A20E         call 0xea2:0x3d1
00e9d6  9A29007E0A         call 0xa7e:0x29
00e9db  C68671FF01         mov byte [bp-0x8f],0x1
00e9e0  EB13               jmp short 0xe9f5
00e9e2  33C0               xor ax,ax
00e9e4  50                 push ax
00e9e5  9A2F06C90B         call 0xbc9:0x62f
00e9ea  44                 inc sp
00e9eb  44                 inc sp
00e9ec  EB07               jmp short 0xe9f5
00e9ee  9A29007E0A         call 0xa7e:0x29
00e9f3  EB00               jmp short 0xe9f5
00e9f5  83BE72FF00         cmp word [bp-0x8e],byte +0x0
00e9fa  750A               jnz 0xea06
00e9fc  80BE6DFF1B         cmp byte [bp-0x93],0x1b
00ea01  7403               jz 0xea06
00ea03  E96FFE             jmp 0xe875
00ea06  80BE6DFF1B         cmp byte [bp-0x93],0x1b
00ea0b  750B               jnz 0xea18
00ea0d  9A29007E0A         call 0xa7e:0x29
00ea12  33C0               xor ax,ax
00ea14  EB07               jmp short 0xea1d
00ea16  EB05               jmp short 0xea1d
00ea18  B80100             mov ax,0x1
00ea1b  EB00               jmp short 0xea1d
00ea1d  8BE5               mov sp,bp
00ea1f  5D                 pop bp
