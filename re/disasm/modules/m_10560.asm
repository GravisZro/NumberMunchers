010560  46                 inc si
010561  FEC4               inc ah
010563  5E                 pop si
010564  0A268907           or ah,[0x789]
010568  8BE5               mov sp,bp
01056a  5D                 pop bp
01056b  CB                 retf
01056c  55                 push bp
01056d  8BEC               mov bp,sp
01056f  B82001             mov ax,0x120
010572  2B4606             sub ax,[bp+0x6]
010575  BB0200             mov bx,0x2
010578  99                 cwd
010579  F7FB               idiv bx
01057b  051400             add ax,0x14
01057e  EB00               jmp short 0x580
010580  5D                 pop bp
010581  CB                 retf
010582  55                 push bp
010583  8BEC               mov bp,sp
010585  81ECE400           sub sp,0xe4
010589  C7862AFF0000       mov word [bp-0xd6],0x0
01058f  16                 push ss
010590  8D46FE             lea ax,[bp-0x2]
010593  50                 push ax
010594  1E                 push ds
010595  B8B412             mov ax,0x12b4
010598  50                 push ax
010599  B90200             mov cx,0x2
01059c  9A40260000         call 0x0:0x2640
0105a1  C7861EFF1500       mov word [bp-0xe2],0x15
0105a7  C7861CFF5700       mov word [bp-0xe4],0x57
0105ad  C78622FF3301       mov word [bp-0xde],0x133
0105b3  C78620FF7300       mov word [bp-0xe0],0x73
0105b9  16                 push ss
0105ba  8D8624FF           lea ax,[bp-0xdc]
0105be  50                 push ax
0105bf  16                 push ss
0105c0  8D861CFF           lea ax,[bp-0xe4]
0105c4  50                 push ax
0105c5  9A360C7E0A         call 0xa7e:0xc36
0105ca  83C408             add sp,byte +0x8
0105cd  16                 push ss
0105ce  8D861CFF           lea ax,[bp-0xe4]
0105d2  50                 push ax
0105d3  9A0900CF10         call 0x10cf:0x9
0105d8  83C404             add sp,byte +0x4
0105db  803E6C5900         cmp byte [0x596c],0x0
0105e0  7408               jz 0x105ea
0105e2  C78628FF5D00       mov word [bp-0xd8],0x5d
0105e8  EB06               jmp short 0x5f0
0105ea  C78628FF5800       mov word [bp-0xd8],0x58
0105f0  A18C60             mov ax,[0x608c]
0105f3  3D0400             cmp ax,0x4
0105f6  7603               jna 0x105fb
0105f8  E97703             jmp 0x10972
0105fb  8BD8               mov bx,ax
0105fd  D1E3               shl bx,1
0105ff  2EFFA7A400         jmp [cs:bx+0xa4]
010604  AE                 scasb
010605  00AE00CD           add [bp-0x3300],ch
010609  014C03             add [si+0x3],cx
01060c  4C                 dec sp
01060d  03168D86           add dx,[0x868d]
010611  2CFF               sub al,0xff
010613  50                 push ax
010614  8B4606             mov ax,[bp+0x6]
010617  F7D8               neg ax
010619  99                 cwd
01061a  52                 push dx
01061b  50                 push ax
01061c  9AA2067E0A         call 0xa7e:0x6a2
010621  83C408             add sp,byte +0x8
010624  16                 push ss
010625  8D46FE             lea ax,[bp-0x2]
010628  50                 push ax
010629  16                 push ss
01062a  8D864AFF           lea ax,[bp-0xb6]
01062e  50                 push ax
01062f  9A0900FE24         call 0x24fe:0x9
010634  83C408             add sp,byte +0x8
010637  16                 push ss
010638  8D862CFF           lea ax,[bp-0xd4]
01063c  50                 push ax
01063d  16                 push ss
01063e  8D864AFF           lea ax,[bp-0xb6]
010642  50                 push ax
010643  9A0A00F524         call 0x24f5:0xa
010648  83C408             add sp,byte +0x8
01064b  16                 push ss
01064c  8D46FE             lea ax,[bp-0x2]
01064f  50                 push ax
010650  16                 push ss
010651  8D864AFF           lea ax,[bp-0xb6]
010655  50                 push ax
010656  9A0A00F524         call 0x24f5:0xa
01065b  83C408             add sp,byte +0x8
01065e  833E8C6000         cmp word [0x608c],byte +0x0
010663  7529               jnz 0x1068e
010665  1E                 push ds
010666  B8FF12             mov ax,0x12ff
010669  50                 push ax
01066a  16                 push ss
01066b  8D864AFF           lea ax,[bp-0xb6]
01066f  50                 push ax
010670  9A0A00F524         call 0x24f5:0xa
010675  83C408             add sp,byte +0x8
010678  16                 push ss
010679  8D8640FF           lea ax,[bp-0xc0]
01067d  50                 push ax
01067e  A19E60             mov ax,[0x609e]
010681  99                 cwd
010682  52                 push dx
010683  50                 push ax
010684  9AA2067E0A         call 0xa7e:0x6a2
010689  83C408             add sp,byte +0x8
01068c  EB27               jmp short 0x6b5
01068e  1E                 push ds
01068f  B81613             mov ax,0x1316
010692  50                 push ax
010693  16                 push ss
010694  8D864AFF           lea ax,[bp-0xb6]
010698  50                 push ax
010699  9A0A00F524         call 0x24f5:0xa
01069e  83C408             add sp,byte +0x8
0106a1  16                 push ss
0106a2  8D8640FF           lea ax,[bp-0xc0]
0106a6  50                 push ax
0106a7  A18E60             mov ax,[0x608e]
0106aa  99                 cwd
0106ab  52                 push dx
0106ac  50                 push ax
0106ad  9AA2067E0A         call 0xa7e:0x6a2
0106b2  83C408             add sp,byte +0x8
0106b5  16                 push ss
0106b6  8D46FE             lea ax,[bp-0x2]
0106b9  50                 push ax
0106ba  16                 push ss
0106bb  8D864AFF           lea ax,[bp-0xb6]
0106bf  50                 push ax
0106c0  9A0A00F524         call 0x24f5:0xa
0106c5  83C408             add sp,byte +0x8
0106c8  16                 push ss
0106c9  8D8640FF           lea ax,[bp-0xc0]
0106cd  50                 push ax
0106ce  16                 push ss
0106cf  8D864AFF           lea ax,[bp-0xb6]
0106d3  50                 push ax
0106d4  9A0A00F524         call 0x24f5:0xa
0106d9  83C408             add sp,byte +0x8
0106dc  1E                 push ds
0106dd  B82B13             mov ax,0x132b
0106e0  50                 push ax
0106e1  16                 push ss
0106e2  8D864AFF           lea ax,[bp-0xb6]
0106e6  50                 push ax
0106e7  9A0A00F524         call 0x24f5:0xa
0106ec  83C408             add sp,byte +0x8
0106ef  16                 push ss
0106f0  8D864AFF           lea ax,[bp-0xb6]
0106f4  50                 push ax
0106f5  9A240C7E0A         call 0xa7e:0xc24
0106fa  83C404             add sp,byte +0x4
0106fd  50                 push ax
0106fe  0E                 push cs
0106ff  E86AFE             call 0x1056c
010702  44                 inc sp
010703  44                 inc sp
010704  898626FF           mov [bp-0xda],ax
010708  8B8628FF           mov ax,[bp-0xd8]
01070c  050500             add ax,0x5
01070f  50                 push ax
010710  FFB626FF           push word [bp-0xda]
010714  9A85360000         call 0x0:0x3685
010719  83C404             add sp,byte +0x4
01071c  16                 push ss
01071d  8D864AFF           lea ax,[bp-0xb6]
010721  50                 push ax
010722  9ADF008B13         call 0x138b:0xdf
010727  83C404             add sp,byte +0x4
01072a  E94702             jmp 0x10974
01072d  16                 push ss
01072e  8D862CFF           lea ax,[bp-0xd4]
010732  50                 push ax
010733  8B4606             mov ax,[bp+0x6]
010736  F7D8               neg ax
010738  99                 cwd
010739  52                 push dx
01073a  50                 push ax
01073b  9AA2067E0A         call 0xa7e:0x6a2
010740  83C408             add sp,byte +0x8
010743  1E                 push ds
010744  B82E13             mov ax,0x132e
010747  50                 push ax
010748  16                 push ss
010749  8D864AFF           lea ax,[bp-0xb6]
01074d  50                 push ax
01074e  9A0900FE24         call 0x24fe:0x9
010753  83C408             add sp,byte +0x8
010756  16                 push ss
010757  8D862CFF           lea ax,[bp-0xd4]
01075b  50                 push ax
01075c  16                 push ss
01075d  8D864AFF           lea ax,[bp-0xb6]
010761  50                 push ax
010762  9A0A00F524         call 0x24f5:0xa
010767  83C408             add sp,byte +0x8
01076a  1E                 push ds
01076b  B83B13             mov ax,0x133b
01076e  50                 push ax
01076f  16                 push ss
010770  8D864AFF           lea ax,[bp-0xb6]
010774  50                 push ax
010775  9A0A00F524         call 0x24f5:0xa
01077a  83C408             add sp,byte +0x8
01077d  16                 push ss
01077e  8D864AFF           lea ax,[bp-0xb6]
010782  50                 push ax
010783  9A240C7E0A         call 0xa7e:0xc24
010788  83C404             add sp,byte +0x4
01078b  50                 push ax
01078c  0E                 push cs
01078d  E8DCFD             call 0x1056c
010790  44                 inc sp
010791  44                 inc sp
010792  898626FF           mov [bp-0xda],ax
010796  837E06FF           cmp word [bp+0x6],byte -0x1
01079a  7525               jnz 0x107c1
01079c  8B8628FF           mov ax,[bp-0xd8]
0107a0  050500             add ax,0x5
0107a3  50                 push ax
0107a4  FFB626FF           push word [bp-0xda]
0107a8  9A85360000         call 0x0:0x3685
0107ad  83C404             add sp,byte +0x4
0107b0  16                 push ss
0107b1  8D864AFF           lea ax,[bp-0xb6]
0107b5  50                 push ax
0107b6  9ADF008B13         call 0x138b:0xdf
0107bb  83C404             add sp,byte +0x4
0107be  E9E800             jmp 0x108a9
0107c1  FFB628FF           push word [bp-0xd8]
0107c5  FFB626FF           push word [bp-0xda]
0107c9  9A85360000         call 0x0:0x3685
0107ce  83C404             add sp,byte +0x4
0107d1  16                 push ss
0107d2  8D864AFF           lea ax,[bp-0xb6]
0107d6  50                 push ax
0107d7  9ADF008B13         call 0x138b:0xdf
0107dc  83C404             add sp,byte +0x4
0107df  16                 push ss
0107e0  8D8640FF           lea ax,[bp-0xc0]
0107e4  50                 push ax
0107e5  16                 push ss
0107e6  8D8636FF           lea ax,[bp-0xca]
0107ea  50                 push ax
0107eb  8B4606             mov ax,[bp+0x6]
0107ee  F7D8               neg ax
0107f0  50                 push ax
0107f1  9A2B065610         call 0x1056:0x62b
0107f6  83C40A             add sp,byte +0xa
0107f9  1E                 push ds
0107fa  B84B13             mov ax,0x134b
0107fd  50                 push ax
0107fe  16                 push ss
0107ff  8D864AFF           lea ax,[bp-0xb6]
010803  50                 push ax
010804  9A0900FE24         call 0x24fe:0x9
010809  83C408             add sp,byte +0x8
01080c  16                 push ss
01080d  8D8636FF           lea ax,[bp-0xca]
010811  50                 push ax
010812  16                 push ss
010813  8D864AFF           lea ax,[bp-0xb6]
010817  50                 push ax
010818  9A0A00F524         call 0x24f5:0xa
01081d  83C408             add sp,byte +0x8
010820  1E                 push ds
010821  B85513             mov ax,0x1355
010824  50                 push ax
010825  16                 push ss
010826  8D864AFF           lea ax,[bp-0xb6]
01082a  50                 push ax
01082b  9A0A00F524         call 0x24f5:0xa
010830  83C408             add sp,byte +0x8
010833  16                 push ss
010834  8D8640FF           lea ax,[bp-0xc0]
010838  50                 push ax
010839  16                 push ss
01083a  8D864AFF           lea ax,[bp-0xb6]
01083e  50                 push ax
01083f  9A0A00F524         call 0x24f5:0xa
010844  83C408             add sp,byte +0x8
010847  1E                 push ds
010848  B85713             mov ax,0x1357
01084b  50                 push ax
01084c  16                 push ss
01084d  8D864AFF           lea ax,[bp-0xb6]
010851  50                 push ax
010852  9A0A00F524         call 0x24f5:0xa
010857  83C408             add sp,byte +0x8
01085a  16                 push ss
01085b  8D862CFF           lea ax,[bp-0xd4]
01085f  50                 push ax
010860  16                 push ss
010861  8D864AFF           lea ax,[bp-0xb6]
010865  50                 push ax
010866  9A0A00F524         call 0x24f5:0xa
01086b  83C408             add sp,byte +0x8
01086e  16                 push ss
01086f  8D864AFF           lea ax,[bp-0xb6]
010873  50                 push ax
010874  9A240C7E0A         call 0xa7e:0xc24
010879  83C404             add sp,byte +0x4
01087c  50                 push ax
01087d  0E                 push cs
01087e  E8EBFC             call 0x1056c
010881  44                 inc sp
010882  44                 inc sp
010883  898626FF           mov [bp-0xda],ax
010887  8B8628FF           mov ax,[bp-0xd8]
01088b  050A00             add ax,0xa
01088e  50                 push ax
01088f  FFB626FF           push word [bp-0xda]
010893  9A85360000         call 0x0:0x3685
010898  83C404             add sp,byte +0x4
01089b  16                 push ss
01089c  8D864AFF           lea ax,[bp-0xb6]
0108a0  50                 push ax
0108a1  9ADF008B13         call 0x138b:0xdf
0108a6  83C404             add sp,byte +0x4
0108a9  E9C800             jmp 0x10974
0108ac  16                 push ss
0108ad  8D862CFF           lea ax,[bp-0xd4]
0108b1  50                 push ax
0108b2  FF7608             push word [bp+0x8]
0108b5  9AE60C710F         call 0xf71:0xce6
0108ba  83C406             add sp,byte +0x6
0108bd  16                 push ss
0108be  8D8636FF           lea ax,[bp-0xca]
0108c2  50                 push ax
0108c3  8B4606             mov ax,[bp+0x6]
0108c6  40                 inc ax
0108c7  F7D8               neg ax
0108c9  99                 cwd
0108ca  52                 push dx
0108cb  50                 push ax
0108cc  9AA2067E0A         call 0xa7e:0x6a2
0108d1  83C408             add sp,byte +0x8
0108d4  1E                 push ds
0108d5  B85913             mov ax,0x1359
0108d8  50                 push ax
0108d9  16                 push ss
0108da  8D864AFF           lea ax,[bp-0xb6]
0108de  50                 push ax
0108df  9A0900FE24         call 0x24fe:0x9
0108e4  83C408             add sp,byte +0x8
0108e7  16                 push ss
0108e8  8D862CFF           lea ax,[bp-0xd4]
0108ec  50                 push ax
0108ed  16                 push ss
0108ee  8D864AFF           lea ax,[bp-0xb6]
0108f2  50                 push ax
0108f3  9A0A00F524         call 0x24f5:0xa
0108f8  83C408             add sp,byte +0x8
0108fb  1E                 push ds
0108fc  B86213             mov ax,0x1362
0108ff  50                 push ax
010900  16                 push ss
010901  8D864AFF           lea ax,[bp-0xb6]
010905  50                 push ax
010906  9A0A00F524         call 0x24f5:0xa
01090b  83C408             add sp,byte +0x8
01090e  16                 push ss
01090f  8D8636FF           lea ax,[bp-0xca]
010913  50                 push ax
010914  16                 push ss
010915  8D864AFF           lea ax,[bp-0xb6]
010919  50                 push ax
01091a  9A0A00F524         call 0x24f5:0xa
01091f  83C408             add sp,byte +0x8
010922  16                 push ss
010923  8D46FE             lea ax,[bp-0x2]
010926  50                 push ax
010927  16                 push ss
010928  8D864AFF           lea ax,[bp-0xb6]
01092c  50                 push ax
01092d  9A0A00F524         call 0x24f5:0xa
010932  83C408             add sp,byte +0x8
010935  16                 push ss
010936  8D864AFF           lea ax,[bp-0xb6]
01093a  50                 push ax
01093b  9A240C7E0A         call 0xa7e:0xc24
010940  83C404             add sp,byte +0x4
010943  50                 push ax
010944  0E                 push cs
010945  E824FC             call 0x1056c
010948  44                 inc sp
010949  44                 inc sp
01094a  898626FF           mov [bp-0xda],ax
01094e  8B8628FF           mov ax,[bp-0xd8]
010952  050500             add ax,0x5
010955  50                 push ax
010956  FFB626FF           push word [bp-0xda]
01095a  9A85360000         call 0x0:0x3685
01095f  83C404             add sp,byte +0x4
010962  16                 push ss
010963  8D864AFF           lea ax,[bp-0xb6]
010967  50                 push ax
010968  9ADF008B13         call 0x138b:0xdf
01096d  83C404             add sp,byte +0x4
010970  EB02               jmp short 0x974
010972  EB00               jmp short 0x974
010974  803E6C5900         cmp byte [0x596c],0x0
010979  7554               jnz 0x109cf
01097b  1E                 push ds
01097c  B89812             mov ax,0x1298
01097f  50                 push ax
010980  9A240C7E0A         call 0xa7e:0xc24
010985  83C404             add sp,byte +0x4
010988  50                 push ax
010989  0E                 push cs
01098a  E8DFFB             call 0x1056c
01098d  44                 inc sp
01098e  44                 inc sp
01098f  898626FF           mov [bp-0xda],ax
010993  8B8628FF           mov ax,[bp-0xd8]
010997  051400             add ax,0x14
01099a  50                 push ax
01099b  FFB626FF           push word [bp-0xda]
01099f  9A940D1812         call 0x1218:0xd94
0109a4  83C404             add sp,byte +0x4
0109a7  89862AFF           mov [bp-0xd6],ax
0109ab  83BE2AFF00         cmp word [bp-0xd6],byte +0x0
0109b0  741B               jz 0x109cd
0109b2  9A03005B0C         call 0xc5b:0x3
0109b7  0BC0               or ax,ax
0109b9  7412               jz 0x109cd
0109bb  FFB624FF           push word [bp-0xdc]
0109bf  9A80087E0A         call 0xa7e:0x880
0109c4  44                 inc sp
0109c5  44                 inc sp
0109c6  9A420AE707         call 0x7e7:0xa42
0109cb  EB12               jmp short 0x9df
0109cd  EB05               jmp short 0x9d4
0109cf  9A64075610         call 0x1056:0x764
0109d4  FFB624FF           push word [bp-0xdc]
0109d8  9A80087E0A         call 0xa7e:0x880
0109dd  44                 inc sp
0109de  44                 inc sp
0109df  8BE5               mov sp,bp
0109e1  5D                 pop bp
0109e2  CB                 retf
0109e3  55                 push bp
0109e4  8BEC               mov bp,sp
0109e6  81EC1001           sub sp,0x110
0109ea  C746FE0000         mov word [bp-0x2],0x0
0109ef  C746F21500         mov word [bp-0xe],0x15
0109f4  C746F05700         mov word [bp-0x10],0x57
0109f9  C746F63301         mov word [bp-0xa],0x133
0109fe  C746F47300         mov word [bp-0xc],0x73
010a03  16                 push ss
010a04  8D46F8             lea ax,[bp-0x8]
010a07  50                 push ax
010a08  16                 push ss
010a09  8D46F0             lea ax,[bp-0x10]
010a0c  50                 push ax
010a0d  9A360C7E0A         call 0xa7e:0xc36
010a12  83C408             add sp,byte +0x8
010a15  16                 push ss
010a16  8D46F0             lea ax,[bp-0x10]
010a19  50                 push ax
010a1a  9A0900CF10         call 0x10cf:0x9
010a1f  83C404             add sp,byte +0x4
010a22  803E6C5900         cmp byte [0x596c],0x0
010a27  7407               jz 0x10a30
010a29  C746FC5D00         mov word [bp-0x4],0x5d
010a2e  EB05               jmp short 0xa35
010a30  C746FC5800         mov word [bp-0x4],0x58
010a35  B80500             mov ax,0x5
010a38  50                 push ax
010a39  33C0               xor ax,ax
010a3b  50                 push ax
010a3c  9A44087E0A         call 0xa7e:0x844
010a41  83C404             add sp,byte +0x4
010a44  8BD8               mov bx,ax
010a46  D1E3               shl bx,1
010a48  D1E3               shl bx,1
010a4a  FFB77212           push word [bx+0x1272]
010a4e  FFB77012           push word [bx+0x1270]
010a52  16                 push ss
010a53  8D86F0FE           lea ax,[bp-0x110]
010a57  50                 push ax
010a58  9A0900FE24         call 0x24fe:0x9
010a5d  83C408             add sp,byte +0x8
010a60  1E                 push ds
010a61  B86413             mov ax,0x1364
010a64  50                 push ax
010a65  16                 push ss
010a66  8D86F0FE           lea ax,[bp-0x110]
010a6a  50                 push ax
010a6b  9A0A00F524         call 0x24f5:0xa
010a70  83C408             add sp,byte +0x8
010a73  16                 push ss
010a74  8D86F0FE           lea ax,[bp-0x110]
010a78  50                 push ax
010a79  9A240C7E0A         call 0xa7e:0xc24
010a7e  83C404             add sp,byte +0x4
010a81  50                 push ax
010a82  0E                 push cs
010a83  E8E6FA             call 0x1056c
010a86  44                 inc sp
010a87  44                 inc sp
010a88  8946FA             mov [bp-0x6],ax
010a8b  FF76FC             push word [bp-0x4]
010a8e  FF76FA             push word [bp-0x6]
010a91  9A85360000         call 0x0:0x3685
010a96  83C404             add sp,byte +0x4
010a99  16                 push ss
010a9a  8D86F0FE           lea ax,[bp-0x110]
010a9e  50                 push ax
010a9f  9ADF008B13         call 0x138b:0xdf
010aa4  83C404             add sp,byte +0x4
010aa7  1E                 push ds
010aa8  B87A13             mov ax,0x137a
010aab  50                 push ax
010aac  16                 push ss
010aad  8D86F0FE           lea ax,[bp-0x110]
010ab1  50                 push ax
010ab2  9A0900FE24         call 0x24fe:0x9
010ab7  83C408             add sp,byte +0x8
010aba  8B5E06             mov bx,[bp+0x6]
010abd  4B                 dec bx
010abe  D1E3               shl bx,1
010ac0  D1E3               shl bx,1
010ac2  FFB78612           push word [bx+0x1286]
010ac6  FFB78412           push word [bx+0x1284]
010aca  16                 push ss
010acb  8D86F0FE           lea ax,[bp-0x110]
010acf  50                 push ax
010ad0  9A0A00F524         call 0x24f5:0xa
010ad5  83C408             add sp,byte +0x8
010ad8  1E                 push ds
010ad9  B88413             mov ax,0x1384
010adc  50                 push ax
010add  16                 push ss
010ade  8D86F0FE           lea ax,[bp-0x110]
010ae2  50                 push ax
010ae3  9A0A00F524         call 0x24f5:0xa
010ae8  83C408             add sp,byte +0x8
010aeb  16                 push ss
010aec  8D86F0FE           lea ax,[bp-0x110]
010af0  50                 push ax
010af1  9A240C7E0A         call 0xa7e:0xc24
010af6  83C404             add sp,byte +0x4
010af9  50                 push ax
010afa  0E                 push cs
010afb  E86EFA             call 0x1056c
010afe  44                 inc sp
010aff  44                 inc sp
010b00  8946FA             mov [bp-0x6],ax
010b03  8B46FC             mov ax,[bp-0x4]
010b06  050A00             add ax,0xa
010b09  50                 push ax
010b0a  FF76FA             push word [bp-0x6]
010b0d  9A85360000         call 0x0:0x3685
010b12  83C404             add sp,byte +0x4
010b15  16                 push ss
010b16  8D86F0FE           lea ax,[bp-0x110]
010b1a  50                 push ax
010b1b  9ADF008B13         call 0x138b:0xdf
010b20  83C404             add sp,byte +0x4
010b23  803E6C5900         cmp byte [0x596c],0x0
010b28  754E               jnz 0x10b78
010b2a  1E                 push ds
010b2b  B89812             mov ax,0x1298
010b2e  50                 push ax
010b2f  9A240C7E0A         call 0xa7e:0xc24
010b34  83C404             add sp,byte +0x4
010b37  50                 push ax
010b38  0E                 push cs
010b39  E830FA             call 0x1056c
010b3c  44                 inc sp
010b3d  44                 inc sp
010b3e  8946FA             mov [bp-0x6],ax
010b41  8B46FC             mov ax,[bp-0x4]
010b44  051400             add ax,0x14
010b47  50                 push ax
010b48  FF76FA             push word [bp-0x6]
010b4b  9A940D1812         call 0x1218:0xd94
010b50  83C404             add sp,byte +0x4
010b53  8946FE             mov [bp-0x2],ax
010b56  FF76F8             push word [bp-0x8]
010b59  9A80087E0A         call 0xa7e:0x880
010b5e  44                 inc sp
010b5f  44                 inc sp
010b60  837EFE00           cmp word [bp-0x2],byte +0x0
010b64  7410               jz 0x10b76
010b66  9A03005B0C         call 0xc5b:0x3
010b6b  0BC0               or ax,ax
010b6d  7407               jz 0x10b76
010b6f  9A420AE707         call 0x7e7:0xa42
010b74  EB11               jmp short 0xb87
010b76  EB0F               jmp short 0xb87
010b78  9A64075610         call 0x1056:0x764
010b7d  FF76F8             push word [bp-0x8]
010b80  9A80087E0A         call 0xa7e:0x880
010b85  44                 inc sp
010b86  44                 inc sp
010b87  8BE5               mov sp,bp
010b89  5D                 pop bp
010b8a  CB                 retf
010b8b  55                 push bp
010b8c  8BEC               mov bp,sp
010b8e  83EC58             sub sp,byte +0x58
010b91  8B4606             mov ax,[bp+0x6]
010b94  BB0A00             mov bx,0xa
010b97  99                 cwd
010b98  F7FB               idiv bx
010b9a  0BD2               or dx,dx
010b9c  751A               jnz 0x10bb8
010b9e  837E060A           cmp word [bp+0x6],byte +0xa
010ba2  7E14               jng 0x10bb8
010ba4  C746A80A00         mov word [bp-0x58],0xa
010ba9  8B4606             mov ax,[bp+0x6]
010bac  BB0A00             mov bx,0xa
010baf  99                 cwd
010bb0  F7FB               idiv bx
010bb2  8946AA             mov [bp-0x56],ax
010bb5  E9E000             jmp 0x10c98
010bb8  8B4606             mov ax,[bp+0x6]
010bbb  BB0500             mov bx,0x5
010bbe  99                 cwd
010bbf  F7FB               idiv bx
010bc1  0BD2               or dx,dx
010bc3  751A               jnz 0x10bdf
010bc5  837E0605           cmp word [bp+0x6],byte +0x5
010bc9  7E14               jng 0x10bdf
010bcb  C746A80500         mov word [bp-0x58],0x5
010bd0  8B4606             mov ax,[bp+0x6]
010bd3  BB0500             mov bx,0x5
010bd6  99                 cwd
010bd7  F7FB               idiv bx
010bd9  8946AA             mov [bp-0x56],ax
010bdc  E9B900             jmp 0x10c98
010bdf  8B4606             mov ax,[bp+0x6]
010be2  BB0200             mov bx,0x2
010be5  99                 cwd
010be6  F7FB               idiv bx
010be8  0BD2               or dx,dx
010bea  7514               jnz 0x10c00
010bec  C746A80200         mov word [bp-0x58],0x2
010bf1  8B4606             mov ax,[bp+0x6]
010bf4  BB0200             mov bx,0x2
010bf7  99                 cwd
010bf8  F7FB               idiv bx
010bfa  8946AA             mov [bp-0x56],ax
010bfd  E99800             jmp 0x10c98
010c00  837E0601           cmp word [bp+0x6],byte +0x1
010c04  7503               jnz 0x10c09
010c06  E98500             jmp 0x10c8e
010c09  C746FE0000         mov word [bp-0x2],0x0
010c0e  8B4606             mov ax,[bp+0x6]
010c11  99                 cwd
010c12  52                 push dx
010c13  50                 push ax
010c14  CD37               int 0x37
010c16  46                 inc si
010c17  A4                 movsb
010c18  CD3D               int 0x3d
010c1a  83C404             add sp,byte +0x4
010c1d  83EC08             sub sp,byte +0x8
010c20  CD39               int 0x39
010c22  5E                 pop si
010c23  A0CD3D             mov al,[0x3dcd]
010c26  9A0B000D24         call 0x240d:0xb
010c2b  83C408             add sp,byte +0x8
010c2e  9A94210000         call 0x0:0x2194
010c33  8946A8             mov [bp-0x58],ax
010c36  8B46A8             mov ax,[bp-0x58]
010c39  8946AC             mov [bp-0x54],ax
010c3c  EB21               jmp short 0xc5f
010c3e  8B4606             mov ax,[bp+0x6]
010c41  99                 cwd
010c42  F77EAC             idiv word [bp-0x54]
010c45  0BD2               or dx,dx
010c47  7513               jnz 0x10c5c
010c49  8B46AC             mov ax,[bp-0x54]
010c4c  8B5EFE             mov bx,[bp-0x2]
010c4f  D1E3               shl bx,1
010c51  8D56AE             lea dx,[bp-0x52]
010c54  03DA               add bx,dx
010c56  368907             mov [ss:bx],ax
010c59  FF46FE             inc word [bp-0x2]
010c5c  FF4EAC             dec word [bp-0x54]
010c5f  837EAC02           cmp word [bp-0x54],byte +0x2
010c63  7FD9               jg 0x10c3e
010c65  FF76FE             push word [bp-0x2]
010c68  33C0               xor ax,ax
010c6a  50                 push ax
010c6b  9A44087E0A         call 0xa7e:0x844
010c70  83C404             add sp,byte +0x4
010c73  8BD8               mov bx,ax
010c75  D1E3               shl bx,1
010c77  8D46AE             lea ax,[bp-0x52]
010c7a  03D8               add bx,ax
010c7c  368B07             mov ax,[ss:bx]
010c7f  8946A8             mov [bp-0x58],ax
010c82  8B4606             mov ax,[bp+0x6]
010c85  99                 cwd
010c86  F77EA8             idiv word [bp-0x58]
010c89  8946AA             mov [bp-0x56],ax
010c8c  EB0A               jmp short 0xc98
010c8e  C746A80100         mov word [bp-0x58],0x1
010c93  C746AA0100         mov word [bp-0x56],0x1
010c98  FF760A             push word [bp+0xa]
010c9b  FF7608             push word [bp+0x8]
010c9e  8B46A8             mov ax,[bp-0x58]
010ca1  99                 cwd
010ca2  52                 push dx
010ca3  50                 push ax
010ca4  9AA2067E0A         call 0xa7e:0x6a2
010ca9  83C408             add sp,byte +0x8
010cac  FF760E             push word [bp+0xe]
010caf  FF760C             push word [bp+0xc]
010cb2  8B46AA             mov ax,[bp-0x56]
010cb5  99                 cwd
010cb6  52                 push dx
010cb7  50                 push ax
010cb8  9AA2067E0A         call 0xa7e:0x6a2
010cbd  83C408             add sp,byte +0x8
010cc0  8BE5               mov sp,bp
010cc2  5D                 pop bp
010cc3  CB                 retf
010cc4  55                 push bp
010cc5  8BEC               mov bp,sp
010cc7  83EC04             sub sp,byte +0x4
010cca  9A7C080000         call 0x0:0x87c
010ccf  059600             add ax,0x96
010cd2  83D200             adc dx,byte +0x0
010cd5  8956FE             mov [bp-0x2],dx
010cd8  8946FC             mov [bp-0x4],ax
010cdb  9A7C080000         call 0x0:0x87c
010ce0  3B56FE             cmp dx,[bp-0x2]
010ce3  7710               ja 0x10cf5
010ce5  7205               jc 0x10cec
010ce7  3B46FC             cmp ax,[bp-0x4]
010cea  7309               jnc 0x10cf5
010cec  9A                 db 0x9a
010ced  0C00               or al,0x0
010cef  45                 inc bp
