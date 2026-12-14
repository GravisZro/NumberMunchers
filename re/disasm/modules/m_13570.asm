013570  8BE5               mov sp,bp
013572  5D                 pop bp
013573  CB                 retf
013574  55                 push bp
013575  8BEC               mov bp,sp
013577  8B4606             mov ax,[bp+0x6]
01357a  3D0800             cmp ax,0x8
01357d  7503               jnz 0x13582
01357f  E9A200             jmp 0x13624
013582  7F20               jg 0x135a4
013584  48                 dec ax
013585  3D0600             cmp ax,0x6
013588  7603               jna 0x1358d
01358a  E9E700             jmp 0x13674
01358d  8BD8               mov bx,ax
01358f  D1E3               shl bx,1
013591  2EFFA72600         jmp [cs:bx+0x26]
013596  7E00               jng 0x13598
013598  7100               jno 0x1359a
01359a  95                 xchg ax,bp
01359b  008B00D8           add [bp+di-0x2800],cl
01359f  009F00AB           add [bx-0x5500],bl
0135a3  003D               add [di],bh
0135a5  0C00               or al,0x0
0135a7  7503               jnz 0x135ac
0135a9  E9A500             jmp 0x13651
0135ac  7F18               jg 0x135c6
0135ae  3D0900             cmp ax,0x9
0135b1  747A               jz 0x1362d
0135b3  3D0A00             cmp ax,0xa
0135b6  7503               jnz 0x135bb
0135b8  E97B00             jmp 0x13636
0135bb  3D0B00             cmp ax,0xb
0135be  7503               jnz 0x135c3
0135c0  E97C00             jmp 0x1363f
0135c3  E9AE00             jmp 0x13674
0135c6  3D0D00             cmp ax,0xd
0135c9  7503               jnz 0x135ce
0135cb  E98F00             jmp 0x1365d
0135ce  3D0E00             cmp ax,0xe
0135d1  7503               jnz 0x135d6
0135d3  E99C00             jmp 0x13672
0135d6  3D6400             cmp ax,0x64
0135d9  7503               jnz 0x135de
0135db  E98800             jmp 0x13666
0135de  E99300             jmp 0x13674
0135e1  FF7608             push word [bp+0x8]
0135e4  9ADD15E707         call 0x7e7:0x15dd
0135e9  8BE5               mov sp,bp
0135eb  E99800             jmp 0x13686
0135ee  FF7608             push word [bp+0x8]
0135f1  9A1A20E707         call 0x7e7:0x201a
0135f6  8BE5               mov sp,bp
0135f8  E98B00             jmp 0x13686
0135fb  9A861AE707         call 0x7e7:0x1a86
013600  8BE5               mov sp,bp
013602  E98100             jmp 0x13686
013605  9AA71AE707         call 0x7e7:0x1aa7
01360a  8BE5               mov sp,bp
01360c  E97700             jmp 0x13686
01360f  FF7608             push word [bp+0x8]
013612  9AC71AE707         call 0x7e7:0x1ac7
013617  8BE5               mov sp,bp
013619  EB6B               jmp short 0x3686
01361b  9AFE000811         call 0x1108:0xfe
013620  8BE5               mov sp,bp
013622  EB62               jmp short 0x3686
013624  9A6E047A11         call 0x117a:0x46e
013629  8BE5               mov sp,bp
01362b  EB59               jmp short 0x3686
01362d  9A41017A11         call 0x117a:0x141
013632  8BE5               mov sp,bp
013634  EB50               jmp short 0x3686
013636  9A76057A11         call 0x117a:0x576
01363b  8BE5               mov sp,bp
01363d  EB47               jmp short 0x3686
01363f  9A6B01100F         call 0xf10:0x16b
013644  8BE5               mov sp,bp
013646  EB3E               jmp short 0x3686
013648  9A5107E707         call 0x7e7:0x751
01364d  8BE5               mov sp,bp
01364f  EB35               jmp short 0x3686
013651  FF7608             push word [bp+0x8]
013654  9A54001812         call 0x1218:0x54
013659  8BE5               mov sp,bp
01365b  EB29               jmp short 0x3686
01365d  9A09000511         call 0x1105:0x9
013662  8BE5               mov sp,bp
013664  EB20               jmp short 0x3686
013666  FF7608             push word [bp+0x8]
013669  9AB1061812         call 0x1218:0x6b1
01366e  8BE5               mov sp,bp
013670  EB14               jmp short 0x3686
013672  EB12               jmp short 0x3686
013674  1E                 push ds
013675  B83E19             mov ax,0x193e
013678  50                 push ax
013679  B878EC             mov ax,0xec78
01367c  50                 push ax
01367d  9A0101330D         call 0xd33:0x101
013682  8BE5               mov sp,bp
013684  EB00               jmp short 0x3686
013686  5D                 pop bp
013687  CB                 retf
013688  55                 push bp
013689  8BEC               mov bp,sp
01368b  803E9A5900         cmp byte [0x599a],0x0
013690  7403               jz 0x13695
013692  E93F01             jmp 0x137d4
013695  F7460A0001         test word [bp+0xa],0x100
01369a  7403               jz 0x1369f
01369c  E93501             jmp 0x137d4
01369f  A1EA2B             mov ax,[0x2bea]
0136a2  40                 inc ax
0136a3  3D0700             cmp ax,0x7
0136a6  7603               jna 0x136ab
0136a8  E91701             jmp 0x137c2
0136ab  8BD8               mov bx,ax
0136ad  D1E3               shl bx,1
0136af  2EFFA74401         jmp [cs:bx+0x144]
0136b4  50                 push ax
0136b5  025202             add dl,[bp+si+0x2]
0136b8  50                 push ax
0136b9  025002             add dl,[bx+si+0x2]
0136bc  50                 push ax
0136bd  025401             add dl,[si+0x1]
0136c0  54                 push sp
0136c1  013D               add [di],di
0136c3  028B5608           add cl,[bp+di+0x856]
0136c7  8B4606             mov ax,[bp+0x6]
0136ca  25FF00             and ax,0xff
0136cd  81E20000           and dx,0x0
0136d1  895608             mov [bp+0x8],dx
0136d4  894606             mov [bp+0x6],ax
0136d7  837E0800           cmp word [bp+0x8],byte +0x0
0136db  7C28               jl 0x13705
0136dd  7506               jnz 0x136e5
0136df  837E0661           cmp word [bp+0x6],byte +0x61
0136e3  7220               jc 0x13705
0136e5  837E0800           cmp word [bp+0x8],byte +0x0
0136e9  7F1A               jg 0x13705
0136eb  7506               jnz 0x136f3
0136ed  837E067A           cmp word [bp+0x6],byte +0x7a
0136f1  7712               ja 0x13705
0136f3  8B5608             mov dx,[bp+0x8]
0136f6  8B4606             mov ax,[bp+0x6]
0136f9  05E0FF             add ax,0xffe0
0136fc  83D2FF             adc dx,byte -0x1
0136ff  895608             mov [bp+0x8],dx
013702  894606             mov [bp+0x6],ax
013705  8B4606             mov ax,[bp+0x6]
013708  3D4D00             cmp ax,0x4d
01370b  7450               jz 0x1375d
01370d  7F23               jg 0x13732
01370f  3D4900             cmp ax,0x49
013712  743D               jz 0x13751
013714  7F10               jg 0x13726
013716  3D2000             cmp ax,0x20
013719  7503               jnz 0x1371e
01371b  E96300             jmp 0x13781
01371e  3D4100             cmp ax,0x41
013721  742E               jz 0x13751
013723  E96700             jmp 0x1378d
013726  3D4A00             cmp ax,0x4a
013729  743E               jz 0x13769
01372b  3D4B00             cmp ax,0x4b
01372e  7445               jz 0x13775
013730  EB5B               jmp short 0x378d
013732  3DCB00             cmp ax,0xcb
013735  7432               jz 0x13769
013737  7F0C               jg 0x13745
013739  3D5A00             cmp ax,0x5a
01373c  741F               jz 0x1375d
01373e  3DC800             cmp ax,0xc8
013741  740E               jz 0x13751
013743  EB48               jmp short 0x378d
013745  3DCD00             cmp ax,0xcd
013748  742B               jz 0x13775
01374a  3DD000             cmp ax,0xd0
01374d  740E               jz 0x1375d
01374f  EB3C               jmp short 0x378d
013751  C746080000         mov word [bp+0x8],0x0
013756  C746064900         mov word [bp+0x6],0x49
01375b  EB3C               jmp short 0x3799
01375d  C746080000         mov word [bp+0x8],0x0
013762  C746064D00         mov word [bp+0x6],0x4d
013767  EB30               jmp short 0x3799
013769  C746080000         mov word [bp+0x8],0x0
01376e  C746064A00         mov word [bp+0x6],0x4a
013773  EB24               jmp short 0x3799
013775  C746080000         mov word [bp+0x8],0x0
01377a  C746064B00         mov word [bp+0x6],0x4b
01377f  EB18               jmp short 0x3799
013781  C746080000         mov word [bp+0x8],0x0
013786  C746062000         mov word [bp+0x6],0x20
01378b  EB0C               jmp short 0x3799
01378d  C746080000         mov word [bp+0x8],0x0
013792  C746060000         mov word [bp+0x6],0x0
013797  EB00               jmp short 0x3799
013799  8B4606             mov ax,[bp+0x6]
01379c  0B4608             or ax,[bp+0x8]
01379f  740A               jz 0x137ab
0137a1  FF7606             push word [bp+0x6]
0137a4  9A2E025216         call 0x1652:0x22e
0137a9  8BE5               mov sp,bp
0137ab  EB27               jmp short 0x37d4
0137ad  9AF701100F         call 0xf10:0x1f7
0137b2  8BE5               mov sp,bp
0137b4  B80500             mov ax,0x5
0137b7  50                 push ax
0137b8  0E                 push cs
0137b9  E8DC00             call 0x13898
0137bc  8BE5               mov sp,bp
0137be  EB14               jmp short 0x37d4
0137c0  EB12               jmp short 0x37d4
0137c2  1E                 push ds
0137c3  B84719             mov ax,0x1947
0137c6  50                 push ax
0137c7  B878EC             mov ax,0xec78
0137ca  50                 push ax
0137cb  9A0101330D         call 0xd33:0x101
0137d0  8BE5               mov sp,bp
0137d2  EB00               jmp short 0x37d4
0137d4  5D                 pop bp
0137d5  CB                 retf
0137d6  55                 push bp
0137d7  8BEC               mov bp,sp
0137d9  83EC02             sub sp,byte +0x2
0137dc  A1EC2B             mov ax,[0x2bec]
0137df  40                 inc ax
0137e0  3D0700             cmp ax,0x7
0137e3  7603               jna 0x137e8
0137e5  E99900             jmp 0x13881
0137e8  8BD8               mov bx,ax
0137ea  D1E3               shl bx,1
0137ec  2EFFA78102         jmp [cs:bx+0x281]
0137f1  0F0311             lsl dx,[bx+di]
0137f4  03F0               add si,ax
0137f6  02F7               add dh,bh
0137f8  0203               add al,[bp+di]
0137fa  03A302A3           add sp,[bp+di-0x5cfe]
0137fe  0291029A           add dl,[bx+di-0x65fe]
013802  F701100F           test word [bx+di],0xf10
013806  B80500             mov ax,0x5
013809  50                 push ax
01380a  0E                 push cs
01380b  E88A00             call 0x13898
01380e  44                 inc sp
01380f  44                 inc sp
013810  E98100             jmp 0x13894
013813  837E0814           cmp word [bp+0x8],byte +0x14
013817  7C45               jl 0x1385e
013819  817E083401         cmp word [bp+0x8],0x134
01381e  7D3E               jnl 0x1385e
013820  837E061A           cmp word [bp+0x6],byte +0x1a
013824  7C38               jl 0x1385e
013826  817E06B000         cmp word [bp+0x6],0xb0
01382b  7D31               jnl 0x1385e
01382d  8B4606             mov ax,[bp+0x6]
013830  05E6FF             add ax,0xffe6
013833  BB1E00             mov bx,0x1e
013836  99                 cwd
013837  F7FB               idiv bx
013839  BA0600             mov dx,0x6
01383c  F7E2               mul dx
01383e  50                 push ax
01383f  8B4608             mov ax,[bp+0x8]
013842  05ECFF             add ax,0xffec
013845  BB3000             mov bx,0x30
013848  99                 cwd
013849  F7FB               idiv bx
01384b  5A                 pop dx
01384c  03D0               add dx,ax
01384e  8956FE             mov [bp-0x2],dx
013851  8A46FE             mov al,[bp-0x2]
013854  F6D8               neg al
013856  50                 push ax
013857  9A2E025216         call 0x1652:0x22e
01385c  44                 inc sp
01385d  44                 inc sp
01385e  EB34               jmp short 0x3894
013860  9ACC091812         call 0x1218:0x9cc
013865  EB2D               jmp short 0x3894
013867  B80300             mov ax,0x3
01386a  50                 push ax
01386b  0E                 push cs
01386c  E82900             call 0x13898
01386f  44                 inc sp
013870  44                 inc sp
013871  EB21               jmp short 0x3894
013873  B80100             mov ax,0x1
013876  50                 push ax
013877  0E                 push cs
013878  E81D00             call 0x13898
01387b  44                 inc sp
01387c  44                 inc sp
01387d  EB15               jmp short 0x3894
01387f  EB13               jmp short 0x3894
013881  1E                 push ds
013882  B84F19             mov ax,0x194f
013885  50                 push ax
013886  B878EC             mov ax,0xec78
013889  50                 push ax
01388a  9A0101330D         call 0xd33:0x101
01388f  83C406             add sp,byte +0x6
013892  EB00               jmp short 0x3894
013894  8BE5               mov sp,bp
013896  5D                 pop bp
013897  CB                 retf
013898  55                 push bp
013899  8BEC               mov bp,sp
01389b  B80100             mov ax,0x1
01389e  50                 push ax
01389f  B80200             mov ax,0x2
0138a2  50                 push ax
0138a3  9A43045216         call 0x1652:0x443
0138a8  8BE5               mov sp,bp
0138aa  FF7606             push word [bp+0x6]
0138ad  B86400             mov ax,0x64
