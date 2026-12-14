000000  BA3427             mov dx,0x2734
000003  2E8916C701         mov [cs:0x1c7],dx
000008  B430               mov ah,0x30
00000a  CD21               int 0x21
00000c  8B2E0200           mov bp,[0x2]
000010  8B1E2C00           mov bx,[0x2c]
000014  8EDA               mov ds,dx
000016  A37D00             mov [0x7d],ax
000019  8C067B00           mov [0x7b],es
00001d  891E7700           mov [0x77],bx
000021  892E9100           mov [0x91],bp
000025  C7068100FFFF       mov word [0x81],0xffff
00002b  E80101             call 0x12f
00002e  C43E7500           les di,[0x75]
000032  8BC7               mov ax,di
000034  8BD8               mov bx,ax
000036  B9FF7F             mov cx,0x7fff
000039  26813D3837         cmp word [es:di],0x3738
00003e  7519               jnz 0x59
000040  268B5502           mov dx,[es:di+0x2]
000044  80FA3D             cmp dl,0x3d
000047  7510               jnz 0x59
000049  80E6DF             and dh,0xdf
00004c  FF068100           inc word [0x81]
000050  80FE59             cmp dh,0x59
000053  7504               jnz 0x59
000055  FF068100           inc word [0x81]
000059  F2AE               repne scasb
00005b  E33C               jcxz 0x99
00005d  43                 inc bx
00005e  263805             cmp [es:di],al
000061  75D6               jnz 0x39
000063  80CD80             or ch,0x80
000066  F7D9               neg cx
000068  890E7500           mov [0x75],cx
00006c  B90200             mov cx,0x2
00006f  D3E3               shl bx,cl
000071  83C310             add bx,byte +0x10
000074  83E3F0             and bx,byte -0x10
000077  891E7900           mov [0x79],bx
00007b  8CD2               mov dx,ss
00007d  2BEA               sub bp,dx
00007f  8B3E3415           mov di,[0x1534]
000083  81FF0002           cmp di,0x200
000087  7307               jnc 0x90
000089  BF0002             mov di,0x200
00008c  893E3415           mov [0x1534],di
000090  B104               mov cl,0x4
000092  D3EF               shr di,cl
000094  47                 inc di
000095  3BEF               cmp bp,di
000097  7303               jnc 0x9c
000099  E91301             jmp 0x1af
00009c  8BDF               mov bx,di
00009e  03DA               add bx,dx
0000a0  891E8900           mov [0x89],bx
0000a4  891E8D00           mov [0x8d],bx
0000a8  A17B00             mov ax,[0x7b]
0000ab  2BD8               sub bx,ax
0000ad  8EC0               mov es,ax
0000af  B44A               mov ah,0x4a
0000b1  57                 push di
0000b2  CD21               int 0x21
0000b4  5F                 pop di
0000b5  D3E7               shl di,cl
0000b7  FA                 cli
0000b8  8ED2               mov ss,dx
0000ba  8BE7               mov sp,di
0000bc  FB                 sti
0000bd  33C0               xor ax,ax
0000bf  2E8E06C701         mov es,[cs:0x1c7]
0000c4  BF4E57             mov di,0x574e
0000c7  B9B663             mov cx,0x63b6
0000ca  2BCF               sub cx,di
0000cc  F3AA               rep stosb
0000ce  0E                 push cs
0000cf  FF162857           call [0x5728]
0000d3  9AC7210000         call 0x0:0x21c7
0000d8  9AC5220000         call 0x0:0x22c5
0000dd  B400               mov ah,0x0
0000df  CD1A               int 0x1a
0000e1  89168300           mov [0x83],dx
0000e5  890E8500           mov [0x85],cx
0000e9  0E                 push cs
0000ea  FF162C57           call [0x572c]
0000ee  FF367300           push word [0x73]
0000f2  FF367100           push word [0x71]
0000f6  FF366F00           push word [0x6f]
0000fa  FF366D00           push word [0x6d]
0000fe  FF366B00           push word [0x6b]
000102  9A0A001812         call 0x1218:0xa
000107  50                 push ax
000108  9A10003E24         call 0x243e:0x10
00010d  2E8E1EC701         mov ds,[cs:0x1c7]
000112  9A72010000         call 0x0:0x172
000117  0E                 push cs
000118  FF162A57           call [0x572a]
00011c  8BEC               mov bp,sp
00011e  B44C               mov ah,0x4c
000120  8A4604             mov al,[bp+0x4]
000123  CD21               int 0x21
000125  B90E00             mov cx,0xe
000128  90                 nop
000129  BA2F00             mov dx,0x2f
00012c  E98700             jmp 0x1b6
00012f  1E                 push ds
000130  B80035             mov ax,0x3500
000133  CD21               int 0x21
000135  891E5B00           mov [0x5b],bx
000139  8C065D00           mov [0x5d],es
00013d  B80435             mov ax,0x3504
000140  CD21               int 0x21
000142  891E5F00           mov [0x5f],bx
000146  8C066100           mov [0x61],es
00014a  B80535             mov ax,0x3505
00014d  CD21               int 0x21
00014f  891E6300           mov [0x63],bx
000153  8C066500           mov [0x65],es
000157  B80635             mov ax,0x3506
00015a  CD21               int 0x21
00015c  891E6700           mov [0x67],bx
000160  8C066900           mov [0x69],es
000164  B80025             mov ax,0x2500
000167  8CCA               mov dx,cs
000169  8EDA               mov ds,dx
00016b  BA2501             mov dx,0x125
00016e  CD21               int 0x21
000170  1F                 pop ds
000171  C3                 ret
000172  1E                 push ds
000173  B80025             mov ax,0x2500
000176  C5165B00           lds dx,[0x5b]
00017a  CD21               int 0x21
00017c  1F                 pop ds
00017d  1E                 push ds
00017e  B80425             mov ax,0x2504
000181  C5165F00           lds dx,[0x5f]
000185  CD21               int 0x21
000187  1F                 pop ds
000188  1E                 push ds
000189  B80525             mov ax,0x2505
00018c  C5166300           lds dx,[0x63]
000190  CD21               int 0x21
000192  1F                 pop ds
000193  1E                 push ds
000194  B80625             mov ax,0x2506
000197  C5166700           lds dx,[0x67]
00019b  CD21               int 0x21
00019d  1F                 pop ds
00019e  CB                 retf
00019f  C70681000000       mov word [0x81],0x0
0001a5  CB                 retf
0001a6  CB                 retf
0001a7  B440               mov ah,0x40
0001a9  BB0200             mov bx,0x2
0001ac  CD21               int 0x21
0001ae  C3                 ret
0001af  B91E00             mov cx,0x1e
0001b2  90                 nop
0001b3  BA3D00             mov dx,0x3d
0001b6  2E8E1EC701         mov ds,[cs:0x1c7]
0001bb  E8E9FF             call 0x1a7
0001be  B80300             mov ax,0x3
0001c1  50                 push ax
0001c2  9A0D010000         call 0x0:0x10d
0001c7  0000               add [bx+si],al
0001c9  00E6               add dh,ah
0001cb  01060226           add [0x2602],ax
0001cf  024602             add al,[bp+0x2]
0001d2  66028602A6         o32 add al,[bp-0x59fe]
0001d7  02C6               add al,dh
0001d9  02E6               add ah,dh
0001db  02060326           add al,[0x2603]
0001df  034603             add ax,[bp+0x3]
0001e2  6603860300         add eax,[bp+0x3]
0001e7  0102               add [bp+si],ax
0001e9  0304               add ax,[si]
0001eb  050608             add ax,0x806
0001ee  090A               or [bp+si],cx
0001f0  0B0C               or cx,[si]
0001f2  0D0E0F             or ax,0xf0e
0001f5  1011               adc [bx+di],dl
0001f7  1213               adc dl,[bp+di]
0001f9  1415               adc al,0x15
0001fb  16                 push ss
0001fc  17                 pop ss
0001fd  191A               sbb [bp+si],bx
0001ff  1B1C               sbb bx,[si]
000201  1D1E1F             sbb ax,0x1f1e
000204  2021               and [bx+di],ah
000206  0001               add [bx+di],al
000208  0203               add al,[bp+di]
00020a  0406               add al,0x6
00020c  07                 pop es
00020d  090A               or [bp+si],cx
00020f  0B0C               or cx,[si]
000211  0D0E0F             or ax,0xf0e
000214  1011               adc [bx+di],dl
000216  1213               adc dl,[bp+di]
000218  1415               adc al,0x15
00021a  16                 push ss
00021b  17                 pop ss
00021c  181A               sbb [bp+si],bl
00021e  1B1C               sbb bx,[si]
000220  1D1E1F             sbb ax,0x1f1e
000223  2022               and [bp+si],ah
000225  2400               and al,0x0
000227  0102               add [bp+si],ax
000229  0304               add ax,[si]
00022b  06                 push es
00022c  0809               or [bx+di],cl
00022e  0A0C               or cl,[si]
000230  0D0E0F             or ax,0xf0e
000233  1112               adc [bp+si],dx
000235  1314               adc dx,[si]
000237  151617             adc ax,0x1716
00023a  191A               sbb [bp+si],bx
00023c  1C1D               sbb al,0x1d
00023e  1E                 push ds
00023f  1F                 pop ds
000240  2021               and [bx+di],ah
000242  2224               and ah,[si]
000244  252600             and ax,0x26
000247  0102               add [bp+si],ax
000249  0304               add ax,[si]
00024b  06                 push es
00024c  080A               or [bp+si],cl
00024e  0B0C               or cx,[si]
000250  0D0E0F             or ax,0xf0e
000253  1112               adc [bp+si],dx
000255  1314               adc dx,[si]
000257  151617             adc ax,0x1716
00025a  181A               sbb [bp+si],bl
00025c  1C1D               sbb al,0x1d
00025e  1E                 push ds
00025f  1F                 pop ds
000260  2021               and [bx+di],ah
000262  2325               and sp,[di]
000264  27                 daa
000265  2800               sub [bx+si],al
000267  0102               add [bp+si],ax
000269  0304               add ax,[si]
00026b  06                 push es
00026c  080A               or [bp+si],cl
00026e  0B0C               or cx,[si]
000270  0D0E0F             or ax,0xf0e
000273  1113               adc [bp+di],dx
000275  151617             adc ax,0x1716
000278  1819               sbb [bx+di],bl
00027a  1B1D               sbb bx,[di]
00027c  1F                 pop ds
00027d  2021               and [bx+di],ah
00027f  2223               and ah,[bp+di]
000281  2425               and al,0x25
000283  26282A             sub [es:bp+si],ch
000286  0001               add [bx+di],al
000288  0203               add al,[bp+di]
00028a  050709             add ax,0x907
00028d  0B0C               or cx,[si]
00028f  0D0E0F             or ax,0xf0e
000292  1011               adc [bx+di],dl
000294  1315               adc dx,[di]
000296  16                 push ss
000297  17                 pop ss
000298  1819               sbb [bx+di],bl
00029a  1B1D               sbb bx,[di]
00029c  1F                 pop ds
00029d  2021               and [bx+di],ah
00029f  2223               and ah,[bp+di]
0002a1  252729             and ax,0x2927
0002a4  2B2D               sub bp,[di]
0002a6  0001               add [bx+di],al
0002a8  0203               add al,[bp+di]
0002aa  050709             add ax,0x907
0002ad  0B0C               or cx,[si]
0002af  0D0E0F             or ax,0xf0e
0002b2  1011               adc [bx+di],dl
0002b4  1315               adc dx,[di]
0002b6  16                 push ss
0002b7  17                 pop ss
0002b8  181A               sbb [bp+si],bl
0002ba  1C1E               sbb al,0x1e
0002bc  2124               and [si],sp
0002be  252627             and ax,0x2726
0002c1  292B               sub [bp+di],bp
0002c3  2D2F30             sub ax,0x302f
0002c6  0001               add [bx+di],al
0002c8  0204               add al,[si]
0002ca  06                 push es
0002cb  080A               or [bp+si],cl
0002cd  0C0D               or al,0xd
0002cf  0E                 push cs
0002d0  0F1011             movups xmm2,oword [bx+di]
0002d3  1315               adc dx,[di]
0002d5  1819               sbb [bx+di],bl
0002d7  1A1C               sbb bl,[si]
0002d9  1D1F21             sbb ax,0x211f
0002dc  2325               and sp,[di]
0002de  2627               es daa
0002e0  292B               sub [bp+di],bp
0002e2  2D2F30             sub ax,0x302f
0002e5  3200               xor al,[bx+si]
0002e7  0102               add [bp+si],ax
0002e9  0406               add al,0x6
0002eb  080A               or [bp+si],cl
0002ed  0D0E0F             or ax,0xf0e
0002f0  1011               adc [bx+di],dl
0002f2  1214               adc dl,[si]
0002f4  17                 pop ss
0002f5  1A19               sbb bl,[bx+di]
0002f7  1A1C               sbb bl,[si]
0002f9  1E                 push ds
0002fa  2022               and [bp+si],ah
0002fc  252829             and ax,0x2928
0002ff  2A2B               sub ch,[bp+di]
000301  2D2F31             sub ax,0x312f
000304  3335               xor si,[di]
000306  0001               add [bx+di],al
000308  0305               add ax,[di]
00030a  07                 pop es
00030b  090B               or [bp+di],cx
00030d  0E                 push cs
00030e  0F1012             movups xmm2,oword [bp+si]
000311  1416               adc al,0x16
000313  181A               sbb [bp+si],bl
000315  1B1C               sbb bx,[si]
000317  1D1E20             sbb ax,0x201e
00031a  2224               and ah,[si]
00031c  26292A             sub [es:bp+si],bp
00031f  2C2E               sub al,0x2e
000321  3032               xor [bp+si],dh
000323  3436               xor al,0x36
000325  3900               cmp [bx+si],ax
000327  0103               add [bp+di],ax
000329  050709             add ax,0x907
00032c  0B0E0F10           or cx,[0x100f]
000330  1214               adc dl,[si]
000332  16                 push ss
000333  191B               sbb [bp+di],bx
000335  1E                 push ds
000336  1F                 pop ds
000337  2123               and [bp+di],sp
000339  252729             and ax,0x2927
00033c  2B2D               sub bp,[di]
00033e  2E2F               cs das
000340  3132               xor [bp+si],si
000342  3436               xor al,0x36
000344  393C               cmp [si],di
000346  0001               add [bx+di],al
000348  0305               add ax,[di]
00034a  07                 pop es
00034b  0A0C               or cl,[si]
00034d  0F1011             movups xmm2,oword [bx+di]
000350  1315               adc dx,[di]
000352  17                 pop ss
000353  191B               sbb [bp+di],bx
000355  1E                 push ds
000356  1F                 pop ds
000357  2022               and [bp+si],ah
000359  2426               and al,0x26
00035b  282B               sub [bp+di],ch
00035d  2E2F               cs das
00035f  3032               xor [bp+si],dh
000361  3436               xor al,0x36
000363  393C               cmp [si],di
000365  3F                 aas
000366  0002               add [bp+si],al
000368  0406               add al,0x6
00036a  080B               or [bp+di],cl
00036c  0D1011             or ax,0x1110
00036f  1214               adc dl,[si]
000371  16                 push ss
000372  181B               sbb [bp+di],bl
000374  1E                 push ds
000375  2122               and [bp+si],sp
000377  2325               and sp,[di]
000379  27                 daa
00037a  292C               sub [si],bp
00037c  2F                 das
00037d  3233               xor dh,[bp+di]
00037f  3436               xor al,0x36
000381  383B               cmp [bp+di],bh
000383  3441               xor al,0x41
000385  44                 inc sp
000386  0002               add [bp+si],al
000388  0406               add al,0x6
00038a  080B               or [bp+di],cl
00038c  0D1112             or ax,0x1211
00038f  1315               adc dx,[di]
000391  17                 pop ss
000392  1A1D               sbb bl,[di]
000394  2023               and [bp+di],ah
000396  2425               and al,0x25
000398  27                 daa
000399  292C               sub [si],bp
00039b  2F                 das
00039c  3235               xor dh,[di]
00039e  3637               ss aaa
0003a0  393B               cmp [bp+di],di
0003a2  3E41               ds inc cx
0003a4  44                 inc sp
0003a5  47                 inc di
0003a6  0000               add [bx+si],al
0003a8  0000               add [bx+si],al
0003aa  0000               add [bx+si],al
0003ac  8813               mov [bp+di],dl
0003ae  0000               add [bx+si],al
0003b0  0000               add [bx+si],al
0003b2  0000               add [bx+si],al
0003b4  0000               add [bx+si],al
0003b6  00FF               add bh,bh
0003b8  FF34               push word [si]
0003ba  1200               adc al,[bx+si]
0003bc  0000               add [bx+si],al
0003be  0000               add [bx+si],al
0003c0  0000               add [bx+si],al
0003c2  0000               add [bx+si],al
0003c4  0000               add [bx+si],al
0003c6  0000               add [bx+si],al
0003c8  0000               add [bx+si],al
0003ca  0000               add [bx+si],al
0003cc  0000               add [bx+si],al
0003ce  00FF               add bh,bh
0003d0  0000               add [bx+si],al
0003d2  0000               add [bx+si],al
0003d4  0000               add [bx+si],al
0003d6  0000               add [bx+si],al
0003d8  0000               add [bx+si],al
0003da  0000               add [bx+si],al
0003dc  0000               add [bx+si],al
0003de  0000               add [bx+si],al
0003e0  0000               add [bx+si],al
0003e2  1D0000             sbb ax,0x0
0003e5  0000               add [bx+si],al
0003e7  0C30               or al,0x30
0003e9  0000               add [bx+si],al
0003eb  0000               add [bx+si],al
0003ed  0000               add [bx+si],al
0003ef  0000               add [bx+si],al
0003f1  0000               add [bx+si],al
0003f3  0000               add [bx+si],al
0003f5  0000               add [bx+si],al
0003f7  0000               add [bx+si],al
0003f9  0000               add [bx+si],al
0003fb  0000               add [bx+si],al
0003fd  0000               add [bx+si],al
0003ff  0000               add [bx+si],al
000401  0000               add [bx+si],al
000403  0000               add [bx+si],al
000405  0000               add [bx+si],al
000407  0000               add [bx+si],al
000409  0000               add [bx+si],al
00040b  0000               add [bx+si],al
00040d  0000               add [bx+si],al
00040f  0000               add [bx+si],al
000411  0000               add [bx+si],al
000413  0000               add [bx+si],al
000415  0000               add [bx+si],al
000417  0000               add [bx+si],al
000419  0000               add [bx+si],al
00041b  0000               add [bx+si],al
00041d  0000               add [bx+si],al
00041f  0000               add [bx+si],al
000421  0000               add [bx+si],al
000423  0000               add [bx+si],al
000425  0000               add [bx+si],al
000427  0000               add [bx+si],al
000429  0000               add [bx+si],al
00042b  0000               add [bx+si],al
00042d  0000               add [bx+si],al
00042f  0000               add [bx+si],al
000431  0000               add [bx+si],al
000433  0000               add [bx+si],al
000435  0000               add [bx+si],al
000437  0000               add [bx+si],al
000439  0000               add [bx+si],al
00043b  0000               add [bx+si],al
00043d  0000               add [bx+si],al
00043f  0000               add [bx+si],al
000441  0000               add [bx+si],al
000443  0000               add [bx+si],al
000445  0000               add [bx+si],al
000447  0000               add [bx+si],al
000449  0000               add [bx+si],al
00044b  0000               add [bx+si],al
00044d  0000               add [bx+si],al
00044f  0000               add [bx+si],al
000451  0000               add [bx+si],al
000453  0000               add [bx+si],al
000455  0000               add [bx+si],al
000457  0000               add [bx+si],al
000459  0000               add [bx+si],al
00045b  0000               add [bx+si],al
00045d  0000               add [bx+si],al
00045f  0000               add [bx+si],al
000461  0000               add [bx+si],al
000463  0000               add [bx+si],al
000465  0000               add [bx+si],al
000467  0000               add [bx+si],al
000469  0000               add [bx+si],al
00046b  0000               add [bx+si],al
00046d  0000               add [bx+si],al
00046f  0000               add [bx+si],al
000471  0000               add [bx+si],al
000473  0000               add [bx+si],al
000475  0000               add [bx+si],al
000477  0000               add [bx+si],al
000479  0000               add [bx+si],al
00047b  0000               add [bx+si],al
00047d  0000               add [bx+si],al
00047f  0000               add [bx+si],al
000481  0000               add [bx+si],al
000483  0000               add [bx+si],al
000485  0000               add [bx+si],al
000487  0000               add [bx+si],al
000489  0000               add [bx+si],al
00048b  0000               add [bx+si],al
00048d  0000               add [bx+si],al
00048f  0000               add [bx+si],al
000491  0000               add [bx+si],al
000493  0000               add [bx+si],al
000495  0000               add [bx+si],al
000497  0000               add [bx+si],al
000499  0000               add [bx+si],al
00049b  0000               add [bx+si],al
00049d  0000               add [bx+si],al
00049f  0000               add [bx+si],al
0004a1  0000               add [bx+si],al
0004a3  0000               add [bx+si],al
0004a5  0000               add [bx+si],al
0004a7  0000               add [bx+si],al
0004a9  0000               add [bx+si],al
0004ab  0000               add [bx+si],al
0004ad  0000               add [bx+si],al
0004af  0000               add [bx+si],al
0004b1  0000               add [bx+si],al
0004b3  0000               add [bx+si],al
0004b5  0000               add [bx+si],al
0004b7  0000               add [bx+si],al
0004b9  0000               add [bx+si],al
0004bb  0000               add [bx+si],al
0004bd  0000               add [bx+si],al
0004bf  0000               add [bx+si],al
0004c1  0000               add [bx+si],al
0004c3  0000               add [bx+si],al
0004c5  0000               add [bx+si],al
0004c7  0000               add [bx+si],al
0004c9  0000               add [bx+si],al
0004cb  0000               add [bx+si],al
0004cd  0000               add [bx+si],al
0004cf  0000               add [bx+si],al
0004d1  0000               add [bx+si],al
0004d3  0000               add [bx+si],al
0004d5  0000               add [bx+si],al
0004d7  0000               add [bx+si],al
0004d9  0000               add [bx+si],al
0004db  0000               add [bx+si],al
0004dd  0000               add [bx+si],al
0004df  0000               add [bx+si],al
0004e1  0000               add [bx+si],al
0004e3  0000               add [bx+si],al
0004e5  0000               add [bx+si],al
0004e7  0000               add [bx+si],al
0004e9  0000               add [bx+si],al
0004eb  0000               add [bx+si],al
0004ed  0000               add [bx+si],al
0004ef  0000               add [bx+si],al
0004f1  0000               add [bx+si],al
0004f3  0000               add [bx+si],al
0004f5  0000               add [bx+si],al
0004f7  0000               add [bx+si],al
0004f9  0000               add [bx+si],al
0004fb  0000               add [bx+si],al
0004fd  0000               add [bx+si],al
0004ff  0000               add [bx+si],al
000501  0000               add [bx+si],al
000503  0000               add [bx+si],al
000505  0000               add [bx+si],al
000507  0000               add [bx+si],al
000509  0000               add [bx+si],al
00050b  0000               add [bx+si],al
00050d  0000               add [bx+si],al
00050f  0000               add [bx+si],al
000511  0000               add [bx+si],al
000513  0000               add [bx+si],al
000515  0000               add [bx+si],al
000517  0000               add [bx+si],al
000519  0000               add [bx+si],al
00051b  0000               add [bx+si],al
00051d  0000               add [bx+si],al
00051f  0000               add [bx+si],al
000521  0000               add [bx+si],al
000523  0000               add [bx+si],al
000525  0000               add [bx+si],al
000527  0000               add [bx+si],al
000529  0000               add [bx+si],al
00052b  0000               add [bx+si],al
00052d  0000               add [bx+si],al
00052f  0000               add [bx+si],al
000531  0000               add [bx+si],al
000533  0000               add [bx+si],al
000535  0000               add [bx+si],al
000537  0000               add [bx+si],al
000539  0000               add [bx+si],al
00053b  0000               add [bx+si],al
00053d  0000               add [bx+si],al
00053f  0000               add [bx+si],al
000541  0000               add [bx+si],al
000543  0000               add [bx+si],al
000545  0000               add [bx+si],al
000547  0000               add [bx+si],al
000549  0000               add [bx+si],al
00054b  0000               add [bx+si],al
00054d  0000               add [bx+si],al
00054f  0000               add [bx+si],al
000551  0000               add [bx+si],al
000553  0000               add [bx+si],al
000555  0000               add [bx+si],al
000557  0000               add [bx+si],al
000559  0000               add [bx+si],al
00055b  0000               add [bx+si],al
00055d  0000               add [bx+si],al
00055f  0000               add [bx+si],al
000561  0000               add [bx+si],al
000563  0000               add [bx+si],al
000565  0000               add [bx+si],al
000567  0000               add [bx+si],al
000569  0000               add [bx+si],al
00056b  0000               add [bx+si],al
00056d  0000               add [bx+si],al
00056f  0000               add [bx+si],al
000571  0000               add [bx+si],al
000573  0000               add [bx+si],al
000575  0000               add [bx+si],al
000577  0000               add [bx+si],al
000579  0000               add [bx+si],al
00057b  0000               add [bx+si],al
00057d  0000               add [bx+si],al
00057f  0000               add [bx+si],al
000581  0000               add [bx+si],al
000583  0000               add [bx+si],al
000585  0000               add [bx+si],al
000587  0000               add [bx+si],al
000589  0000               add [bx+si],al
00058b  0000               add [bx+si],al
00058d  0000               add [bx+si],al
00058f  0000               add [bx+si],al
000591  0000               add [bx+si],al
000593  0000               add [bx+si],al
000595  0000               add [bx+si],al
000597  0000               add [bx+si],al
000599  0000               add [bx+si],al
00059b  0000               add [bx+si],al
00059d  0000               add [bx+si],al
00059f  0000               add [bx+si],al
0005a1  0000               add [bx+si],al
0005a3  0000               add [bx+si],al
0005a5  0000               add [bx+si],al
0005a7  0000               add [bx+si],al
0005a9  0000               add [bx+si],al
0005ab  0000               add [bx+si],al
0005ad  0000               add [bx+si],al
0005af  0000               add [bx+si],al
0005b1  0000               add [bx+si],al
0005b3  0000               add [bx+si],al
0005b5  0000               add [bx+si],al
0005b7  0000               add [bx+si],al
0005b9  0000               add [bx+si],al
0005bb  0000               add [bx+si],al
0005bd  0000               add [bx+si],al
0005bf  0000               add [bx+si],al
0005c1  0000               add [bx+si],al
0005c3  0000               add [bx+si],al
0005c5  0000               add [bx+si],al
0005c7  0000               add [bx+si],al
0005c9  0000               add [bx+si],al
0005cb  0000               add [bx+si],al
0005cd  0000               add [bx+si],al
0005cf  0000               add [bx+si],al
0005d1  0000               add [bx+si],al
0005d3  0000               add [bx+si],al
0005d5  0000               add [bx+si],al
0005d7  0000               add [bx+si],al
0005d9  0000               add [bx+si],al
0005db  0000               add [bx+si],al
0005dd  0000               add [bx+si],al
0005df  0000               add [bx+si],al
0005e1  0000               add [bx+si],al
0005e3  0000               add [bx+si],al
0005e5  0000               add [bx+si],al
0005e7  0000               add [bx+si],al
0005e9  0000               add [bx+si],al
0005eb  0000               add [bx+si],al
0005ed  0000               add [bx+si],al
0005ef  0000               add [bx+si],al
0005f1  0000               add [bx+si],al
0005f3  0000               add [bx+si],al
0005f5  0000               add [bx+si],al
0005f7  0000               add [bx+si],al
0005f9  0000               add [bx+si],al
0005fb  0000               add [bx+si],al
0005fd  0000               add [bx+si],al
0005ff  0000               add [bx+si],al
000601  0000               add [bx+si],al
000603  0000               add [bx+si],al
000605  0000               add [bx+si],al
000607  0000               add [bx+si],al
000609  0000               add [bx+si],al
00060b  0000               add [bx+si],al
00060d  0000               add [bx+si],al
00060f  0000               add [bx+si],al
000611  0000               add [bx+si],al
000613  0000               add [bx+si],al
000615  0000               add [bx+si],al
000617  0000               add [bx+si],al
000619  0000               add [bx+si],al
00061b  0000               add [bx+si],al
00061d  0000               add [bx+si],al
00061f  0000               add [bx+si],al
000621  0000               add [bx+si],al
000623  0000               add [bx+si],al
000625  0000               add [bx+si],al
000627  0000               add [bx+si],al
000629  0000               add [bx+si],al
00062b  0000               add [bx+si],al
00062d  0000               add [bx+si],al
00062f  0000               add [bx+si],al
000631  0000               add [bx+si],al
000633  0000               add [bx+si],al
000635  0000               add [bx+si],al
000637  0000               add [bx+si],al
000639  0000               add [bx+si],al
00063b  0000               add [bx+si],al
00063d  0000               add [bx+si],al
00063f  0000               add [bx+si],al
000641  0000               add [bx+si],al
000643  0000               add [bx+si],al
000645  0000               add [bx+si],al
000647  0000               add [bx+si],al
000649  0000               add [bx+si],al
00064b  0000               add [bx+si],al
00064d  0000               add [bx+si],al
00064f  0000               add [bx+si],al
000651  0000               add [bx+si],al
000653  0000               add [bx+si],al
000655  0000               add [bx+si],al
000657  0000               add [bx+si],al
000659  0000               add [bx+si],al
00065b  0000               add [bx+si],al
00065d  0000               add [bx+si],al
00065f  0000               add [bx+si],al
000661  0000               add [bx+si],al
000663  0000               add [bx+si],al
000665  0000               add [bx+si],al
000667  0000               add [bx+si],al
000669  0000               add [bx+si],al
00066b  0000               add [bx+si],al
00066d  0000               add [bx+si],al
00066f  0000               add [bx+si],al
000671  0000               add [bx+si],al
000673  0000               add [bx+si],al
000675  0000               add [bx+si],al
000677  0000               add [bx+si],al
000679  0000               add [bx+si],al
00067b  0000               add [bx+si],al
00067d  0000               add [bx+si],al
00067f  0000               add [bx+si],al
000681  0000               add [bx+si],al
000683  0000               add [bx+si],al
000685  0000               add [bx+si],al
000687  0000               add [bx+si],al
000689  0000               add [bx+si],al
00068b  0000               add [bx+si],al
00068d  0000               add [bx+si],al
00068f  0000               add [bx+si],al
000691  0000               add [bx+si],al
000693  0000               add [bx+si],al
000695  0000               add [bx+si],al
000697  0000               add [bx+si],al
000699  0000               add [bx+si],al
00069b  0000               add [bx+si],al
00069d  0000               add [bx+si],al
00069f  0104               add [si],ax
0006a1  44                 inc sp
0006a2  0487               add al,0x87
0006a4  04CA               add al,0xca
0006a6  040D               add al,0xd
0006a8  055005             add ax,0x550
0006ab  93                 xchg ax,bx
0006ac  05D605             add ax,0x5d6
0006af  19065C06           sbb [0x65c],ax
0006b3  0001               add [bx+di],al
0006b5  0208               add cl,[bx+si]
0006b7  090A               or [bp+si],cx
0006b9  1011               adc [bx+di],dl
0006bb  1234               adc dh,[si]
0006bd  014701             add [bx+0x1],ax
0006c0  5A                 pop dx
0006c1  016F01             add [bx+0x1],bp
0006c4  8401               test [bx+di],al
0006c6  9C                 pushf
0006c7  01B401CE           add [si-0x31ff],si
0006cb  01E9               add cx,bp
0006cd  0107               add [bx],ax
0006cf  0225               add ah,[di]
0006d1  024602             add al,[bp+0x2]
0006d4  1000               adc [bx+si],al
0006d6  1100               adc [bx+si],ax
0006d8  1200               adc al,[bx+si]
0006da  1300               adc ax,[bx+si]
0006dc  150016             adc ax,0x1600
0006df  0017               add [bx],dl
0006e1  0018               add [bx+si],bl
0006e3  001A               add [bp+si],bl
0006e5  001B               add [bp+di],bl
0006e7  001D               add [di],bl
0006e9  001F               add [bx],bl
0006eb  001F               add [bx],bl
0006ed  001F               add [bx],bl
0006ef  0020               add [bx+si],ah
0006f1  0020               add [bx+si],ah
0006f3  0021               add [bx+di],ah
0006f5  0023               add [bp+di],ah
0006f7  0025               add [di],ah
0006f9  0027               add [bx],ah
0006fb  0029               add [bx+di],ch
0006fd  002C               add [si],ch
0006ff  002E0031           add [0x3100],ch
000703  0034               add [si],dh
000705  0037               add [bx],dh
000707  003A               add [bp+si],bh
000709  003E003F           add [0x3f00],bh
00070d  004000             add [bx+si+0x0],al
000710  41                 inc cx
000711  004100             add [bx+di+0x0],al
000714  41                 inc cx
000715  004500             add [di+0x0],al
000718  49                 dec cx
000719  004E00             add [bp+0x0],cl
00071c  52                 push dx
00071d  005700             add [bx+0x0],dl
000720  5C                 pop sp
000721  006200             add [bp+si+0x0],ah
000724  68006E             push word 0x6e00
000727  007500             add [di+0x0],dh
00072a  7B00               jpo 0x72c
00072c  7D00               jnl 0x72e
00072e  7F00               jg 0x730
000730  800081             add byte [bx+si],0x81
000733  0083008B           add [bp+di-0x7500],al
000737  0093009C           add [bp+di-0x6400],dl
00073b  00A500AF           add [di-0x5100],ah
00073f  00B900C4           add [bx+di-0x3c00],bh
000743  00D0               add al,dl
000745  00DC               add ah,bl
000747  00E9               add cl,ch
000749  00F7               add bh,dh
00074b  00FA               add dl,bh
00074d  00FD               add ch,bh
00074f  0000               add [bx+si],al
000751  0103               add [bp+di],ax
000753  01060115           add [0x1501],ax
000757  01260137           add [0x3701],sp
00075b  014A01             add [bp+si+0x1],cx
00075e  5D                 pop bp
00075f  017201             add [bp+si+0x1],si
000762  8801               mov [bx+di],al
000764  9F                 lahf
000765  01B801D2           add [bx+si-0x2dff],di
000769  01EE               add si,bp
00076b  01F4               add sp,si
00076d  01F9               add cx,di
00076f  01FE               add si,di
000771  0103               add [bp+di],ax
000773  020B               add cl,[bp+di]
000775  022A               add ch,[bp+si]
000777  024B02             add cl,[bp+di+0x2]
00077a  6E                 outsb
00077b  029302BA           add dl,[bp+di-0x45fe]
00077f  02E4               add ah,ah
000781  0210               add dl,[bx+si]
000783  033F               add di,[bx]
000785  037003             add si,[bx+si+0x3]
000788  A4                 movsb
000789  03DC               add bx,sp
00078b  03E8               add bp,ax
00078d  03F1               add si,cx
00078f  03FC               add di,sp
000791  0308               add cx,[bx+si]
000793  0416               add al,0x16
000795  04F1               add al,0xf1
000797  039704DD           add dx,[bx-0x22fc]
00079b  0430               add al,0x30
00079d  057505             add ax,0x575
0007a0  C8052006           enter 0x2005,0x6
0007a4  7D06               jnl 0x7ac
0007a6  E006               loopne 0x7ae
0007a8  49                 dec cx
0007a9  07                 pop es
0007aa  B807D3             mov ax,0xd307
0007ad  07                 pop es
0007ae  EA0707081A         jmp 0x1a08:0x707
0007b3  082D               or [di],ch
0007b5  08A9082D           or [bx+di+0x2d08],ch
0007b9  09B9094D           or [bx+di+0x4d09],di
0007bd  0AEA               or ch,dl
0007bf  0A900B40           or dl,[bx+si+0x400b]
0007c3  0CFA               or al,0xfa
0007c5  0CC0               or al,0xc0
0007c7  0D910E             or ax,0xe91
0007ca  6F                 outsw
0007cb  0F1410             unpcklps xmm2,oword [bx+si]
0007ce  2210               and dl,[bx+si]
0007d0  3910               cmp [bx+si],dx
0007d2  4F                 dec di
0007d3  105053             adc [bx+si+0x53],dl
0007d6  52                 push dx
0007d7  1E                 push ds
0007d8  B80000             mov ax,0x0
0007db  8ED8               mov ds,ax
0007dd  FE0EE703           dec byte [0x3e7]
0007e1  750F               jnz 0x7f2
0007e3  C606E7030C         mov byte [0x3e7],0xc
0007e8  803EB00301         cmp byte [0x3b0],0x1
0007ed  7403               jz 0x7f2
0007ef  E82501             call 0x917
0007f2  FE0EE203           dec byte [0x3e2]
0007f6  750F               jnz 0x807
0007f8  C606E2031E         mov byte [0x3e2],0x1e
0007fd  8306E50301         add word [0x3e5],byte +0x1
000802  8316E30300         adc word [0x3e3],byte +0x0
000807  FE0EE803           dec byte [0x3e8]
00080b  750E               jnz 0x81b
00080d  C606E80330         mov byte [0x3e8],0x30
000812  1F                 pop ds
000813  5A                 pop dx
000814  5B                 pop bx
000815  58                 pop ax
000816  2EFF2EDE03         jmp far [cs:0x3de]
00081b  B020               mov al,0x20
00081d  E620               out 0x20,al
00081f  1F                 pop ds
000820  5A                 pop dx
000821  5B                 pop bx
000822  58                 pop ax
000823  CF                 iret
000824  55                 push bp
000825  8BEC               mov bp,sp
000827  1E                 push ds
000828  53                 push bx
000829  BB0000             mov bx,0x0
00082c  8EDB               mov ds,bx
00082e  8A4606             mov al,[bp+0x6]
000831  3C03               cmp al,0x3
000833  7508               jnz 0x83d
000835  C606AE0300         mov byte [0x3ae],0x0
00083a  EB18               jmp short 0x854
00083c  90                 nop
00083d  3C04               cmp al,0x4
00083f  7509               jnz 0x84a
000841  A0AF03             mov al,[0x3af]
000844  A2AE03             mov [0x3ae],al
000847  EB0B               jmp short 0x854
000849  90                 nop
00084a  3C02               cmp al,0x2
00084c  7406               jz 0x854
00084e  A2AE03             mov [0x3ae],al
000851  A2AF03             mov [0x3af],al
000854  A0AE03             mov al,[0x3ae]
000857  32E4               xor ah,ah
000859  5B                 pop bx
00085a  1F                 pop ds
00085b  5D                 pop bp
00085c  CB                 retf
00085d  55                 push bp
00085e  8BEC               mov bp,sp
000860  A0B003             mov al,[0x3b0]
000863  3C00               cmp al,0x0
000865  7408               jz 0x86f
000867  C606B00300         mov byte [0x3b0],0x0
00086c  EB06               jmp short 0x874
00086e  90                 nop
00086f  C606B00301         mov byte [0x3b0],0x1
000874  5D                 pop bp
000875  CB                 retf
000876  8CCA               mov dx,cs
000878  B8D603             mov ax,0x3d6
00087b  CB                 retf
00087c  2E8B16E303         mov dx,[cs:0x3e3]
000881  2EA1E503           mov ax,[cs:0x3e5]
000885  CB                 retf
000886  2EA0AE03           mov al,[cs:0x3ae]
00088a  98                 cbw
00088b  CB                 retf
00088c  1E                 push ds
00088d  06                 push es
00088e  56                 push si
00088f  57                 push di
000890  B80000             mov ax,0x0
000893  8ED8               mov ds,ax
000895  A3DC03             mov [0x3dc],ax
000898  BB5619             mov bx,0x1956
00089b  891EDA03           mov [0x3da],bx
00089f  FA                 cli
0008a0  B80835             mov ax,0x3508
0008a3  CD21               int 0x21
0008a5  8C06E003           mov [0x3e0],es
0008a9  891EDE03           mov [0x3de],bx
0008ad  BAD407             mov dx,0x7d4
0008b0  B80825             mov ax,0x2508
0008b3  CD21               int 0x21
0008b5  E88B01             call 0xa43
0008b8  B036               mov al,0x36
0008ba  E643               out 0x43,al
0008bc  EB00               jmp short 0x8be
0008be  B055               mov al,0x55
0008c0  E640               out 0x40,al
0008c2  EB00               jmp short 0x8c4
0008c4  B005               mov al,0x5
0008c6  E640               out 0x40,al
0008c8  E461               in al,0x61
0008ca  24FE               and al,0xfe
0008cc  E661               out 0x61,al
0008ce  C706EF030000       mov word [0x3ef],0x0
0008d4  C706ED030000       mov word [0x3ed],0x0
0008da  FB                 sti
0008db  C606AB0301         mov byte [0x3ab],0x1
0008e0  5F                 pop di
0008e1  5E                 pop si
0008e2  07                 pop es
0008e3  1F                 pop ds
0008e4  CB                 retf
0008e5  1E                 push ds
0008e6  B80000             mov ax,0x0
0008e9  8ED8               mov ds,ax
0008eb  803EAB0300         cmp byte [0x3ab],0x0
0008f0  7423               jz 0x915
0008f2  1E                 push ds
0008f3  FA                 cli
0008f4  8B16DE03           mov dx,[0x3de]
0008f8  A1E003             mov ax,[0x3e0]
0008fb  8ED8               mov ds,ax
0008fd  B80825             mov ax,0x2508
000900  CD21               int 0x21
000902  FB                 sti
000903  1F                 pop ds
000904  E83C01             call 0xa43
000907  B036               mov al,0x36
000909  E643               out 0x43,al
00090b  EB00               jmp short 0x90d
00090d  B000               mov al,0x0
00090f  E640               out 0x40,al
000911  EB00               jmp short 0x913
000913  E640               out 0x40,al
000915  1F                 pop ds
000916  CB                 retf
000917  51                 push cx
000918  52                 push dx
000919  57                 push di
00091a  56                 push si
00091b  1E                 push ds
00091c  B80000             mov ax,0x0
00091f  8ED8               mov ds,ax
000921  E83100             call 0x955
000924  E86B01             call 0xa92
000927  E8F50B             call 0x151f
00092a  1F                 pop ds
00092b  5E                 pop si
00092c  5F                 pop di
00092d  5A                 pop dx
00092e  59                 pop cx
00092f  C3                 ret
000930  55                 push bp
000931  8BEC               mov bp,sp
000933  1E                 push ds
000934  BB0000             mov bx,0x0
000937  8EDB               mov ds,bx
000939  8B1EED03           mov bx,[0x3ed]
00093d  8B4606             mov ax,[bp+0x6]
000940  53                 push bx
000941  81C3F103           add bx,0x3f1
000945  8907               mov [bx],ax
000947  5B                 pop bx
000948  43                 inc bx
000949  83E30F             and bx,byte +0xf
00094c  891EED03           mov [0x3ed],bx
000950  1F                 pop ds
000951  8BE5               mov sp,bp
000953  5D                 pop bp
000954  CB                 retf
000955  1E                 push ds
000956  56                 push si
000957  57                 push di
000958  06                 push es
000959  BB0000             mov bx,0x0
00095c  8EDB               mov ds,bx
00095e  A1D803             mov ax,[0x3d8]
000961  8EC0               mov es,ax
000963  0BC0               or ax,ax
000965  7506               jnz 0x96d
000967  A1EF03             mov ax,[0x3ef]
00096a  A3ED03             mov [0x3ed],ax
00096d  8B1EEF03           mov bx,[0x3ef]
000971  3B1EED03           cmp bx,[0x3ed]
000975  7502               jnz 0x979
000977  EB63               jmp short 0x9dc
000979  57                 push di
00097a  BFF103             mov di,0x3f1
00097d  8B19               mov bx,[bx+di]
00097f  5F                 pop di
000980  2AFF               sub bh,bh
000982  D1E3               shl bx,1
000984  031ED603           add bx,[0x3d6]
000988  268B07             mov ax,[es:bx]
00098b  3B06AC03           cmp ax,[0x3ac]
00098f  774B               ja 0x9dc
000991  8BF0               mov si,ax
000993  268B1C             mov bx,[es:si]
000996  80FBFF             cmp bl,0xff
000999  7436               jz 0x9d1
00099b  8AC7               mov al,bh
00099d  8ACB               mov cl,bl
00099f  2AFF               sub bh,bh
0009a1  D1E3               shl bx,1
0009a3  BF9F06             mov di,0x69f
0009a6  8B39               mov di,[bx+di]
0009a8  3A4508             cmp al,[di+0x8]
0009ab  7C24               jl 0x9d1
0009ad  E8760C             call 0x1626
0009b0  884508             mov [di+0x8],al
0009b3  46                 inc si
0009b4  46                 inc si
0009b5  897503             mov [di+0x3],si
0009b8  C64525FF           mov byte [di+0x25],0xff
0009bc  C64526FF           mov byte [di+0x26],0xff
0009c0  C6450501           mov byte [di+0x5],0x1
0009c4  C606B40301         mov byte [0x3b4],0x1
0009c9  80FB12             cmp bl,0x12
0009cc  7403               jz 0x9d1
0009ce  E8040D             call 0x16d5
0009d1  FF06EF03           inc word [0x3ef]
0009d5  8326EF030F         and word [0x3ef],byte +0xf
0009da  EB91               jmp short 0x96d
0009dc  07                 pop es
0009dd  5F                 pop di
0009de  5E                 pop si
0009df  1F                 pop ds
0009e0  C3                 ret
0009e1  55                 push bp
0009e2  8BEC               mov bp,sp
0009e4  1E                 push ds
0009e5  BB0000             mov bx,0x0
0009e8  8EDB               mov ds,bx
0009ea  8B5E06             mov bx,[bp+0x6]
0009ed  891ED803           mov [0x3d8],bx
0009f1  C706D6030000       mov word [0x3d6],0x0
0009f7  83FB00             cmp bx,byte +0x0
0009fa  7503               jnz 0x9ff
0009fc  E84400             call 0xa43
0009ff  1F                 pop ds
000a00  8BE5               mov sp,bp
000a02  5D                 pop bp
000a03  CB                 retf
000a04  55                 push bp
000a05  8BEC               mov bp,sp
000a07  8B4606             mov ax,[bp+0x6]
000a0a  2EA3AC03           mov [cs:0x3ac],ax
000a0e  8BE5               mov sp,bp
000a10  5D                 pop bp
000a11  CB                 retf
000a12  55                 push bp
000a13  8BEC               mov bp,sp
000a15  837E0600           cmp word [bp+0x6],byte +0x0
000a19  7505               jnz 0xa20
000a1b  B80000             mov ax,0x0
000a1e  EB1F               jmp short 0xa3f
000a20  837E0601           cmp word [bp+0x6],byte +0x1
000a24  7506               jnz 0xa2c
000a26  2EA1D603           mov ax,[cs:0x3d6]
000a2a  EB13               jmp short 0xa3f
000a2c  837E0602           cmp word [bp+0x6],byte +0x2
000a30  7504               jnz 0xa36
000a32  2EA1D603           mov ax,[cs:0x3d6]
000a36  837E0603           cmp word [bp+0x6],byte +0x3
000a3a  7503               jnz 0xa3f
000a3c  B85619             mov ax,0x1956
000a3f  8BE5               mov sp,bp
000a41  5D                 pop bp
000a42  CB                 retf
000a43  C606B40300         mov byte [0x3b4],0x0
000a48  C706B9033412       mov word [0x3b9],0x1234
000a4e  B82001             mov ax,0x120
000a51  E8A90A             call 0x14fd
000a54  B80008             mov ax,0x800
000a57  E8A30A             call 0x14fd
000a5a  B800BD             mov ax,0xbd00
000a5d  E89D0A             call 0x14fd
000a60  B90A00             mov cx,0xa
000a63  B700               mov bh,0x0
000a65  8AD9               mov bl,cl
000a67  FECB               dec bl
000a69  80FB09             cmp bl,0x9
000a6c  7417               jz 0xa85
000a6e  BFB306             mov di,0x6b3
000a71  8A21               mov ah,[bx+di]
000a73  80C440             add ah,0x40
000a76  B03F               mov al,0x3f
000a78  E8820A             call 0x14fd
000a7b  8A21               mov ah,[bx+di]
000a7d  80C443             add ah,0x43
000a80  B03F               mov al,0x3f
000a82  E8780A             call 0x14fd
000a85  D0E3               shl bl,1
000a87  BF9F06             mov di,0x69f
000a8a  8B39               mov di,[bx+di]
000a8c  E8970B             call 0x1626
000a8f  E2D4               loop 0xa65
000a91  C3                 ret
000a92  803EB40300         cmp byte [0x3b4],0x0
000a97  7501               jnz 0xa9a
000a99  C3                 ret
000a9a  C606B30309         mov byte [0x3b3],0x9
000a9f  8A1EB303           mov bl,[0x3b3]
000aa3  B700               mov bh,0x0
000aa5  D0E3               shl bl,1
000aa7  BF9F06             mov di,0x69f
000aaa  8B39               mov di,[bx+di]
000aac  8A4505             mov al,[di+0x5]
000aaf  0AC0               or al,al
000ab1  7503               jnz 0xab6
000ab3  E9CA00             jmp 0xb80
000ab6  BBB306             mov bx,0x6b3
000ab9  021EB303           add bl,[0x3b3]
000abd  8A07               mov al,[bx]
000abf  A2BD03             mov [0x3bd],al
000ac2  807D4000           cmp byte [di+0x40],0x0
000ac6  7406               jz 0xace
000ac8  A0B603             mov al,[0x3b6]
000acb  884525             mov [di+0x25],al
000ace  8A4526             mov al,[di+0x26]
000ad1  024525             add al,[di+0x25]
000ad4  884526             mov [di+0x26],al
000ad7  7203               jc 0xadc
000ad9  E99E00             jmp 0xb7a
000adc  FE4D05             dec byte [di+0x5]
000adf  741C               jz 0xafd
000ae1  8A4505             mov al,[di+0x5]
000ae4  3A4521             cmp al,[di+0x21]
000ae7  7503               jnz 0xaec
000ae9  E8AB09             call 0x1497
000aec  3A4535             cmp al,[di+0x35]
000aef  750A               jnz 0xafb
000af1  803EB30309         cmp byte [0x3b3],0x9
000af6  7403               jz 0xafb
000af8  E89C09             call 0x1497
000afb  EB7D               jmp short 0xb7a
000afd  8B7503             mov si,[di+0x3]
000b00  3B36AC03           cmp si,[0x3ac]
000b04  7763               ja 0xb69
000b06  06                 push es
000b07  8E06D803           mov es,[0x3d8]
000b0b  26AD               es lodsw
000b0d  07                 pop es
000b0e  0AC0               or al,al
000b10  7902               jns 0xb14
000b12  EB4F               jmp short 0xb63
000b14  E86D08             call 0x1384
000b17  E84D09             call 0x1467
000b1a  E8A709             call 0x14c4
000b1d  837D3200           cmp word [di+0x32],byte +0x0
000b21  7402               jz 0xb25
000b23  7506               jnz 0xb2b
000b25  837D3300           cmp word [di+0x33],byte +0x0
000b29  742C               jz 0xb57
000b2b  1E                 push ds
000b2c  8E1ED803           mov ds,[0x3d8]
000b30  8A04               mov al,[si]
000b32  46                 inc si
000b33  1F                 pop ds
000b34  884534             mov [di+0x34],al
000b37  E8760A             call 0x15b0
000b3a  BA8803             mov dx,0x388
000b3d  8A26BD03           mov ah,[0x3bd]
000b41  80C443             add ah,0x43
000b44  E8B609             call 0x14fd
000b47  E89E0A             call 0x15e8
000b4a  BA8803             mov dx,0x388
000b4d  8A26BD03           mov ah,[0x3bd]
000b51  80C440             add ah,0x40
000b54  E8A609             call 0x14fd
000b57  A0AA03             mov al,[0x3aa]
000b5a  0AC0               or al,al
000b5c  74A2               jz 0xb00
000b5e  897503             mov [di+0x3],si
000b61  EB17               jmp short 0xb7a
000b63  247F               and al,0x7f
000b65  3C70               cmp al,0x70
000b67  7E03               jng 0xb6c
000b69  E9DE00             jmp 0xc4a
000b6c  8AD8               mov bl,al
000b6e  2AFF               sub bh,bh
000b70  D0E3               shl bl,1
000b72  81C35818           add bx,0x1858
000b76  8B1F               mov bx,[bx]
000b78  FFE3               jmp bx
000b7a  FF5529             call [di+0x29]
000b7d  FF552B             call [di+0x2b]
000b80  FE0EB303           dec byte [0x3b3]
000b84  7803               js 0xb89
000b86  E916FF             jmp 0xa9f
000b89  C3                 ret
000b8a  886506             mov [di+0x6],ah
000b8d  E970FF             jmp 0xb00
000b90  FE4D06             dec byte [di+0x6]
000b93  7569               jnz 0xbfe
000b95  46                 inc si
000b96  E967FF             jmp 0xb00
000b99  56                 push si
000b9a  57                 push di
000b9b  53                 push bx
000b9c  06                 push es
000b9d  50                 push ax
000b9e  A1D803             mov ax,[0x3d8]
000ba1  8EC0               mov es,ax
000ba3  0BC0               or ax,ax
000ba5  58                 pop ax
000ba6  7449               jz 0xbf1
000ba8  8ADC               mov bl,ah
000baa  80FBFF             cmp bl,0xff
000bad  7202               jc 0xbb1
000baf  EB40               jmp short 0xbf1
000bb1  2AFF               sub bh,bh
000bb3  D1E3               shl bx,1
000bb5  031ED603           add bx,[0x3d6]
000bb9  268B37             mov si,[es:bx]
000bbc  268B1C             mov bx,[es:si]
000bbf  8AC7               mov al,bh
000bc1  8ACB               mov cl,bl
000bc3  2AFF               sub bh,bh
000bc5  D1E3               shl bx,1
000bc7  81C39F06           add bx,0x69f
000bcb  8B3F               mov di,[bx]
000bcd  3A4508             cmp al,[di+0x8]
000bd0  7C1F               jl 0xbf1
000bd2  E8510A             call 0x1626
000bd5  884508             mov [di+0x8],al
000bd8  46                 inc si
000bd9  46                 inc si
000bda  897503             mov [di+0x3],si
000bdd  C64525FF           mov byte [di+0x25],0xff
000be1  C64526FF           mov byte [di+0x26],0xff
000be5  C6450501           mov byte [di+0x5],0x1
000be9  C606B40301         mov byte [0x3b4],0x1
000bee  E8E40A             call 0x16d5
000bf1  07                 pop es
000bf2  5B                 pop bx
000bf3  5F                 pop di
000bf4  5E                 pop si
000bf5  E908FF             jmp 0xb00
000bf8  886535             mov [di+0x35],ah
000bfb  E902FF             jmp 0xb00
000bfe  8ACC               mov cl,ah
000c00  1E                 push ds
000c01  8E1ED803           mov ds,[0x3d8]
000c05  8A04               mov al,[si]
000c07  46                 inc si
000c08  1F                 pop ds
000c09  86E0               xchg ah,al
000c0b  8AC1               mov al,cl
000c0d  8BF0               mov si,ax
000c0f  E9EEFE             jmp 0xb00
000c12  4E                 dec si
000c13  8A5D09             mov bl,[di+0x9]
000c16  B700               mov bh,0x0
000c18  D0E3               shl bl,1
000c1a  8BC6               mov ax,si
000c1c  40                 inc ax
000c1d  40                 inc ax
000c1e  89410A             mov [bx+di+0xa],ax
000c21  FE4509             inc byte [di+0x9]
000c24  06                 push es
000c25  8E06D803           mov es,[0x3d8]
000c29  26AD               es lodsw
000c2b  07                 pop es
000c2c  8BF0               mov si,ax
000c2e  E9CFFE             jmp 0xb00
000c31  4E                 dec si
000c32  FE4D09             dec byte [di+0x9]
000c35  8A5D09             mov bl,[di+0x9]
000c38  B700               mov bh,0x0
000c3a  D0E3               shl bl,1
000c3c  8B410A             mov ax,[bx+di+0xa]
000c3f  8BF0               mov si,ax
000c41  E9BCFE             jmp 0xb00
000c44  886507             mov [di+0x7],ah
000c47  E9B6FE             jmp 0xb00
000c4a  90                 nop
000c4b  C6450800           mov byte [di+0x8],0x0
000c4f  C745030000         mov word [di+0x3],0x0
000c54  803EB30309         cmp byte [0x3b3],0x9
000c59  7403               jz 0xc5e
000c5b  E83908             call 0x1497
000c5e  E91FFF             jmp 0xb80
000c61  E86008             call 0x14c4
000c64  897503             mov [di+0x3],si
000c67  803EB30309         cmp byte [0x3b3],0x9
000c6c  7403               jz 0xc71
000c6e  E82608             call 0x1497
000c71  A0AA03             mov al,[0x3aa]
000c74  0AC0               or al,al
000c76  7403               jz 0xc7b
000c78  E9FFFE             jmp 0xb7a
000c7b  E982FE             jmp 0xb00
000c7e  1E                 push ds
000c7f  8E1ED803           mov ds,[0x3d8]
000c83  8A04               mov al,[si]
000c85  46                 inc si
000c86  1F                 pop ds
000c87  E87308             call 0x14fd
000c8a  E973FE             jmp 0xb00
000c8d  86E0               xchg ah,al
000c8f  E8F206             call 0x1384
000c92  1E                 push ds
000c93  8E1ED803           mov ds,[0x3d8]
000c97  8A04               mov al,[si]
000c99  46                 inc si
000c9a  1F                 pop ds
000c9b  86E0               xchg ah,al
000c9d  E82408             call 0x14c4
000ca0  897503             mov [di+0x3],si
000ca3  A0AA03             mov al,[0x3aa]
000ca6  0AC0               or al,al
000ca8  7403               jz 0xcad
000caa  E9CDFE             jmp 0xb7a
000cad  E950FE             jmp 0xb00
000cb0  886512             mov [di+0x12],ah
000cb3  E94AFE             jmp 0xb00
000cb6  88653A             mov [di+0x3a],ah
000cb9  886539             mov [di+0x39],ah
000cbc  1E                 push ds
000cbd  8E1ED803           mov ds,[0x3d8]
000cc1  8A04               mov al,[si]
000cc3  46                 inc si
000cc4  1F                 pop ds
000cc5  88453B             mov [di+0x3b],al
000cc8  88453C             mov [di+0x3c],al
000ccb  1E                 push ds
000ccc  8E1ED803           mov ds,[0x3d8]
000cd0  8A04               mov al,[si]
000cd2  46                 inc si
000cd3  1F                 pop ds
000cd4  88453D             mov [di+0x3d],al
000cd7  AD                 lodsw
000cd8  89453E             mov [di+0x3e],ax
000cdb  C7452B9B17         mov word [di+0x2b],0x179b
000ce0  E91DFE             jmp 0xb00
000ce3  A0B303             mov al,[0x3b3]
000ce6  50                 push ax
000ce7  57                 push di
000ce8  8ADC               mov bl,ah
000cea  B700               mov bh,0x0
000cec  D0E3               shl bl,1
000cee  BF9F06             mov di,0x69f
000cf1  8B39               mov di,[bx+di]
000cf3  C6450500           mov byte [di+0x5],0x0
000cf7  C6450800           mov byte [di+0x8],0x0
000cfb  C745030000         mov word [di+0x3],0x0
000d00  5F                 pop di
000d01  58                 pop ax
000d02  A2B303             mov [0x3b3],al
000d05  E9F8FD             jmp 0xb00
000d08  56                 push si
000d09  8A0EBD03           mov cl,[0x3bd]
000d0d  2BDB               sub bx,bx
000d0f  8ADC               mov bl,ah
000d11  D1E3               shl bx,1
000d13  8B16DA03           mov dx,[0x3da]
000d17  03DA               add bx,dx
000d19  06                 push es
000d1a  8E06DC03           mov es,[0x3dc]
000d1e  268B37             mov si,[es:bx]
000d21  E83509             call 0x1659
000d24  07                 pop es
000d25  5E                 pop si
000d26  E9D7FD             jmp 0xb00
000d29  886513             mov [di+0x13],ah
000d2c  1E                 push ds
000d2d  8E1ED803           mov ds,[0x3d8]
000d31  8A04               mov al,[si]
000d33  46                 inc si
000d34  1F                 pop ds
000d35  86E0               xchg ah,al
000d37  1E                 push ds
000d38  8E1ED803           mov ds,[0x3d8]
000d3c  8A04               mov al,[si]
000d3e  46                 inc si
000d3f  1F                 pop ds
000d40  894515             mov [di+0x15],ax
000d43  C74529C417         mov word [di+0x29],0x17c4
000d48  C64514FF           mov byte [di+0x14],0xff
000d4c  E9B1FD             jmp 0xb00
000d4f  4E                 dec si
000d50  C745291E17         mov word [di+0x29],0x171e
000d55  C745150000         mov word [di+0x15],0x0
000d5a  E9A3FD             jmp 0xb00
000d5d  886524             mov [di+0x24],ah
000d60  E99DFD             jmp 0xb00
000d63  88651D             mov [di+0x1d],ah
000d66  1E                 push ds
000d67  8E1ED803           mov ds,[0x3d8]
000d6b  8A04               mov al,[si]
000d6d  46                 inc si
000d6e  1F                 pop ds
000d6f  884519             mov [di+0x19],al
000d72  1E                 push ds
000d73  8E1ED803           mov ds,[0x3d8]
000d77  8A04               mov al,[si]
000d79  46                 inc si
000d7a  1F                 pop ds
000d7b  88451A             mov [di+0x1a],al
000d7e  FE451A             inc byte [di+0x1a]
000d81  D0E0               shl al,1
000d83  88451B             mov [di+0x1b],al
000d86  1E                 push ds
000d87  8E1ED803           mov ds,[0x3d8]
000d8b  8A04               mov al,[si]
000d8d  46                 inc si
000d8e  1F                 pop ds
000d8f  88451C             mov [di+0x1c],al
000d92  C745291F17         mov word [di+0x29],0x171f
000d97  E966FD             jmp 0xb00
000d9a  886508             mov [di+0x8],ah
000d9d  E960FD             jmp 0xb00
000da0  D0EC               shr ah,1
000da2  8826CD03           mov [0x3cd],ah
000da6  8826CE03           mov [0x3ce],ah
000daa  C606CF03FF         mov byte [0x3cf],0xff
000daf  B400               mov ah,0x0
000db1  8826D003           mov [0x3d0],ah
000db5  8826D103           mov [0x3d1],ah
000db9  E944FD             jmp 0xb00
000dbc  A0D103             mov al,[0x3d1]
000dbf  0AC0               or al,al
000dc1  750C               jnz 0xdcf
000dc3  2226D003           and ah,[0x3d0]
000dc7  7514               jnz 0xddd
000dc9  FE06D103           inc byte [0x3d1]
000dcd  EB0E               jmp short 0xddd
000dcf  2226D003           and ah,[0x3d0]
000dd3  7408               jz 0xddd
000dd5  C606D10300         mov byte [0x3d1],0x0
000dda  E923FD             jmp 0xb00
000ddd  4E                 dec si
000dde  4E                 dec si
000ddf  C6450501           mov byte [di+0x5],0x1
000de3  897503             mov [di+0x3],si
000de6  E997FD             jmp 0xb80
000de9  E914FD             jmp 0xb00
000dec  886520             mov [di+0x20],ah
000def  E88F07             call 0x1581
000df2  E90BFD             jmp 0xb00
000df5  E8CC06             call 0x14c4
000df8  897503             mov [di+0x3],si
000dfb  A0AA03             mov al,[0x3aa]
000dfe  0AC0               or al,al
000e00  7403               jz 0xe05
000e02  E975FD             jmp 0xb7a
000e05  E9F8FC             jmp 0xb00
000e08  E8B906             call 0x14c4
000e0b  E85906             call 0x1467
000e0e  897503             mov [di+0x3],si
000e11  A0AA03             mov al,[0x3aa]
000e14  0AC0               or al,al
000e16  7403               jz 0xe1b
000e18  E95FFD             jmp 0xb7a
000e1b  E9E2FC             jmp 0xb00
000e1e  80E407             and ah,0x7
000e21  88652D             mov [di+0x2d],ah
000e24  E9D9FC             jmp 0xb00
000e27  8826B603           mov [0x3b6],ah
000e2b  E9D2FC             jmp 0xb00
000e2e  4E                 dec si
000e2f  C7452B1E17         mov word [di+0x2b],0x171e
000e34  E9C9FC             jmp 0xb00
000e37  886525             mov [di+0x25],ah
000e3a  E9C3FC             jmp 0xb00
000e3d  886530             mov [di+0x30],ah
000e40  E9BDFC             jmp 0xb00
000e43  A0B303             mov al,[0x3b3]
000e46  50                 push ax
000e47  57                 push di
000e48  1E                 push ds
000e49  8E1ED803           mov ds,[0x3d8]
000e4d  8A04               mov al,[si]
000e4f  46                 inc si
000e50  1F                 pop ds
000e51  8826B303           mov [0x3b3],ah
000e55  8ADC               mov bl,ah
000e57  B700               mov bh,0x0
000e59  D0E3               shl bl,1
000e5b  BF9F06             mov di,0x69f
000e5e  8B39               mov di,[bx+di]
000e60  8805               mov [di],al
000e62  E81C07             call 0x1581
000e65  5F                 pop di
000e66  58                 pop ax
000e67  A2B303             mov [0x3b3],al
000e6a  E993FC             jmp 0xb00
000e6d  A0B303             mov al,[0x3b3]
000e70  50                 push ax
000e71  57                 push di
000e72  8826B303           mov [0x3b3],ah
000e76  2BDB               sub bx,bx
000e78  8ADC               mov bl,ah
000e7a  1E                 push ds
000e7b  8E1ED803           mov ds,[0x3d8]
000e7f  8A04               mov al,[si]
000e81  46                 inc si
000e82  1F                 pop ds
000e83  D0E3               shl bl,1
000e85  BF9F06             mov di,0x69f
000e88  8B39               mov di,[bx+di]
000e8a  0205               add al,[di]
000e8c  8805               mov [di],al
000e8e  E8F006             call 0x1581
000e91  5F                 pop di
000e92  58                 pop ax
000e93  A2B303             mov [0x3b3],al
000e96  E967FC             jmp 0xb00
000e99  80E401             and ah,0x1
000e9c  B107               mov cl,0x7
000e9e  D2E4               shl ah,cl
000ea0  8A1EBC03           mov bl,[0x3bc]
000ea4  80E37F             and bl,0x7f
000ea7  0ADC               or bl,ah
000ea9  881EBC03           mov [0x3bc],bl
000ead  B4BD               mov ah,0xbd
000eaf  8AC3               mov al,bl
000eb1  E84906             call 0x14fd
000eb4  E949FC             jmp 0xb00
000eb7  80E401             and ah,0x1
000eba  B106               mov cl,0x6
000ebc  D2E4               shl ah,cl
000ebe  8A1EBC03           mov bl,[0x3bc]
000ec2  80E3BF             and bl,0xbf
000ec5  0ADC               or bl,ah
000ec7  881EBC03           mov [0x3bc],bl
000ecb  B4BD               mov ah,0xbd
000ecd  8AC3               mov al,bl
000ecf  E82B06             call 0x14fd
000ed2  E92BFC             jmp 0xb00
000ed5  026520             add ah,[di+0x20]
000ed8  886520             mov [di+0x20],ah
000edb  E8A306             call 0x1581
000ede  E91FFC             jmp 0xb00
000ee1  9A2D009426         call 0x2694:0x2d
000ee6  A0B303             mov al,[0x3b3]
000ee9  50                 push ax
000eea  57                 push di
000eeb  8826B303           mov [0x3b3],ah
000eef  8ADC               mov bl,ah
000ef1  B700               mov bh,0x0
000ef3  D0E3               shl bl,1
000ef5  BF9F06             mov di,0x69f
000ef8  8B39               mov di,[bx+di]
000efa  C6450500           mov byte [di+0x5],0x0
000efe  C6450800           mov byte [di+0x8],0x0
000f02  C745030000         mov word [di+0x3],0x0
000f07  C60500             mov byte [di],0x0
000f0a  803EB30309         cmp byte [0x3b3],0x9
000f0f  7431               jz 0xf42
000f11  8ADC               mov bl,ah
000f13  32FF               xor bh,bh
000f15  BFB306             mov di,0x6b3
000f18  8A09               mov cl,[bx+di]
000f1a  B4C0               mov ah,0xc0
000f1c  0226B303           add ah,[0x3b3]
000f20  B000               mov al,0x0
000f22  E8D805             call 0x14fd
000f25  B443               mov ah,0x43
000f27  02E1               add ah,cl
000f29  B03F               mov al,0x3f
000f2b  E8CF05             call 0x14fd
000f2e  B483               mov ah,0x83
000f30  02E1               add ah,cl
000f32  B0FF               mov al,0xff
000f34  E8C605             call 0x14fd
000f37  B4B0               mov ah,0xb0
000f39  0226B303           add ah,[0x3b3]
000f3d  B000               mov al,0x0
000f3f  E8BB05             call 0x14fd
000f42  5F                 pop di
000f43  58                 pop ax
000f44  A2B303             mov [0x3b3],al
000f47  E9B6FB             jmp 0xb00
000f4a  1E                 push ds
000f4b  8E1ED803           mov ds,[0x3d8]
000f4f  8A04               mov al,[si]
000f51  46                 inc si
000f52  1F                 pop ds
000f53  8BD8               mov bx,ax
000f55  E8F008             call 0x1848
000f58  23C3               and ax,bx
000f5a  803EAE0300         cmp byte [0x3ae],0x0
000f5f  751F               jnz 0xf80
000f61  57                 push di
000f62  50                 push ax
000f63  53                 push bx
000f64  32FF               xor bh,bh
000f66  8A5D41             mov bl,[di+0x41]
000f69  D1E3               shl bx,1
000f6b  BFD406             mov di,0x6d4
000f6e  8B11               mov dx,[bx+di]
000f70  03D0               add dx,ax
000f72  52                 push dx
000f73  9A01009426         call 0x2694:0x1
000f78  44                 inc sp
000f79  44                 inc sp
000f7a  5B                 pop bx
000f7b  58                 pop ax
000f7c  5F                 pop di
000f7d  E980FB             jmp 0xb00
000f80  8A4D28             mov cl,[di+0x28]
000f83  8AF9               mov bh,cl
000f85  80E120             and cl,0x20
000f88  8A5D27             mov bl,[di+0x27]
000f8b  80E71F             and bh,0x1f
000f8e  03D8               add bx,ax
000f90  0AF9               or bh,cl
000f92  B4A0               mov ah,0xa0
000f94  0226B303           add ah,[0x3b3]
000f98  8AC3               mov al,bl
000f9a  E86005             call 0x14fd
000f9d  B4B0               mov ah,0xb0
000f9f  0226B303           add ah,[0x3b3]
000fa3  8AC7               mov al,bh
000fa5  E85505             call 0x14fd
000fa8  E955FB             jmp 0xb00
000fab  4E                 dec si
000fac  C745291E17         mov word [di+0x29],0x171e
000fb1  E94CFB             jmp 0xb00
000fb4  EB07               jmp short 0xfbd
000fb6  90                 nop
000fb7  A0B603             mov al,[0x3b6]
000fba  884525             mov [di+0x25],al
000fbd  4E                 dec si
000fbe  E93FFB             jmp 0xb00
000fc1  886536             mov [di+0x36],ah
000fc4  E939FB             jmp 0xb00
000fc7  0AE4               or ah,ah
000fc9  7809               js 0xfd4
000fcb  026525             add ah,[di+0x25]
000fce  730E               jnc 0xfde
000fd0  B4FF               mov ah,0xff
000fd2  EB0A               jmp short 0xfde
000fd4  026525             add ah,[di+0x25]
000fd7  3A6525             cmp ah,[di+0x25]
000fda  7202               jc 0xfde
000fdc  B401               mov ah,0x1
000fde  886525             mov [di+0x25],ah
000fe1  E91CFB             jmp 0xb00
000fe4  1E                 push ds
000fe5  8E1ED803           mov ds,[0x3d8]
000fe9  8A04               mov al,[si]
000feb  46                 inc si
000fec  1F                 pop ds
000fed  E910FB             jmp 0xb00
000ff0  4E                 dec si
000ff1  E90CFB             jmp 0xb00
000ff4  A0B303             mov al,[0x3b3]
000ff7  50                 push ax
000ff8  A0BD03             mov al,[0x3bd]
000ffb  50                 push ax
000ffc  56                 push si
000ffd  C606B30306         mov byte [0x3b3],0x6
001002  BBB306             mov bx,0x6b3
001005  80C306             add bl,0x6
001008  8A07               mov al,[bx]
00100a  A2BD03             mov [0x3bd],al
00100d  BA8803             mov dx,0x388
001010  8A0EBD03           mov cl,[0x3bd]
001014  2BDB               sub bx,bx
001016  8ADC               mov bl,ah
001018  D1E3               shl bx,1
00101a  8B16DA03           mov dx,[0x3da]
00101e  03DA               add bx,dx
001020  06                 push es
001021  8E06DC03           mov es,[0x3dc]
001025  268B37             mov si,[es:bx]
001028  268A4406           mov al,[es:si+0x6]
00102c  A2BE03             mov [0x3be],al
00102f  E82706             call 0x1659
001032  07                 pop es
001033  5E                 pop si
001034  1E                 push ds
001035  8E1ED803           mov ds,[0x3d8]
001039  8A04               mov al,[si]
00103b  46                 inc si
00103c  1F                 pop ds
00103d  56                 push si
00103e  C606B30307         mov byte [0x3b3],0x7
001043  BBB306             mov bx,0x6b3
001046  80C307             add bl,0x7
001049  8A27               mov ah,[bx]
00104b  8826BD03           mov [0x3bd],ah
00104f  BA8803             mov dx,0x388
001052  8A0EBD03           mov cl,[0x3bd]
001056  2BDB               sub bx,bx
001058  8AD8               mov bl,al
00105a  D1E3               shl bx,1
00105c  8B16DA03           mov dx,[0x3da]
001060  03DA               add bx,dx
001062  06                 push es
001063  8E06DC03           mov es,[0x3dc]
001067  268B37             mov si,[es:bx]
00106a  268A4405           mov al,[es:si+0x5]
00106e  A2C003             mov [0x3c0],al
001071  268A4406           mov al,[es:si+0x6]
001075  A2BF03             mov [0x3bf],al
001078  E8DE05             call 0x1659
00107b  07                 pop es
00107c  5E                 pop si
00107d  1E                 push ds
00107e  8E1ED803           mov ds,[0x3d8]
001082  8A04               mov al,[si]
001084  46                 inc si
001085  1F                 pop ds
001086  56                 push si
001087  C606B30308         mov byte [0x3b3],0x8
00108c  BBB306             mov bx,0x6b3
00108f  80C308             add bl,0x8
001092  8A27               mov ah,[bx]
001094  8826BD03           mov [0x3bd],ah
001098  BA8803             mov dx,0x388
00109b  8A0EBD03           mov cl,[0x3bd]
00109f  2BDB               sub bx,bx
0010a1  8AD8               mov bl,al
0010a3  D1E3               shl bx,1
0010a5  8B16DA03           mov dx,[0x3da]
0010a9  03DA               add bx,dx
0010ab  06                 push es
0010ac  8E06DC03           mov es,[0x3dc]
0010b0  268B37             mov si,[es:bx]
0010b3  268A4405           mov al,[es:si+0x5]
0010b7  A2C103             mov [0x3c1],al
0010ba  268A4406           mov al,[es:si+0x6]
0010be  A2C203             mov [0x3c2],al
0010c1  E89505             call 0x1659
0010c4  07                 pop es
0010c5  5E                 pop si
0010c6  1E                 push ds
0010c7  8E1ED803           mov ds,[0x3d8]
0010cb  8A04               mov al,[si]
0010cd  46                 inc si
0010ce  1F                 pop ds
0010cf  242F               and al,0x2f
0010d1  A2BB05             mov [0x5bb],al
0010d4  B4B6               mov ah,0xb6
0010d6  E82404             call 0x14fd
0010d9  1E                 push ds
0010da  8E1ED803           mov ds,[0x3d8]
0010de  8A04               mov al,[si]
0010e0  46                 inc si
0010e1  1F                 pop ds
0010e2  B4A6               mov ah,0xa6
0010e4  E81604             call 0x14fd
0010e7  1E                 push ds
0010e8  8E1ED803           mov ds,[0x3d8]
0010ec  8A04               mov al,[si]
0010ee  46                 inc si
0010ef  1F                 pop ds
0010f0  242F               and al,0x2f
0010f2  A2FE05             mov [0x5fe],al
0010f5  B4B7               mov ah,0xb7
0010f7  E80304             call 0x14fd
0010fa  1E                 push ds
0010fb  8E1ED803           mov ds,[0x3d8]
0010ff  8A04               mov al,[si]
001101  46                 inc si
001102  1F                 pop ds
001103  B4A7               mov ah,0xa7
001105  E8F503             call 0x14fd
001108  1E                 push ds
001109  8E1ED803           mov ds,[0x3d8]
00110d  8A04               mov al,[si]
00110f  46                 inc si
001110  1F                 pop ds
001111  242F               and al,0x2f
001113  A24106             mov [0x641],al
001116  B4B8               mov ah,0xb8
001118  E8E203             call 0x14fd
00111b  1E                 push ds
00111c  8E1ED803           mov ds,[0x3d8]
001120  8A04               mov al,[si]
001122  46                 inc si
001123  1F                 pop ds
001124  B4A8               mov ah,0xa8
001126  E8D403             call 0x14fd
001129  C606B50320         mov byte [0x3b5],0x20
00112e  58                 pop ax
00112f  A2BD03             mov [0x3bd],al
001132  58                 pop ax
001133  A2B303             mov [0x3b3],al
001136  E9C7F9             jmp 0xb00
001139  BA8803             mov dx,0x388
00113c  B0BD               mov al,0xbd
00113e  EE                 out dx,al
00113f  E82F04             call 0x1571
001142  42                 inc dx
001143  86E0               xchg ah,al
001145  50                 push ax
001146  241F               and al,0x1f
001148  34FF               xor al,0xff
00114a  2206B503           and al,[0x3b5]
00114e  0C20               or al,0x20
001150  EE                 out dx,al
001151  E80D04             call 0x1561
001154  58                 pop ax
001155  0A06B503           or al,[0x3b5]
001159  A2B503             mov [0x3b5],al
00115c  0A06BC03           or al,[0x3bc]
001160  0C20               or al,0x20
001162  EE                 out dx,al
001163  E8FB03             call 0x1561
001166  E997F9             jmp 0xb00
001169  4E                 dec si
00116a  A0BC03             mov al,[0x3bc]
00116d  C606B50300         mov byte [0x3b5],0x0
001172  24C0               and al,0xc0
001174  B4BD               mov ah,0xbd
001176  E88403             call 0x14fd
001179  E984F9             jmp 0xb00
00117c  1E                 push ds
00117d  8E1ED803           mov ds,[0x3d8]
001181  8A04               mov al,[si]
001183  46                 inc si
001184  1F                 pop ds
001185  8BD8               mov bx,ax
001187  F6C401             test ah,0x1
00118a  7419               jz 0x11a5
00118c  A2CA03             mov [0x3ca],al
00118f  32E4               xor ah,ah
001191  0206C003           add al,[0x3c0]
001195  0206C503           add al,[0x3c5]
001199  0206CA03           add al,[0x3ca]
00119d  E86E03             call 0x150e
0011a0  B451               mov ah,0x51
0011a2  E85803             call 0x14fd
0011a5  8BC3               mov ax,bx
0011a7  F6C402             test ah,0x2
0011aa  7419               jz 0x11c5
0011ac  A2CC03             mov [0x3cc],al
0011af  32E4               xor ah,ah
0011b1  0206C203           add al,[0x3c2]
0011b5  0206C703           add al,[0x3c7]
0011b9  0206CC03           add al,[0x3cc]
0011bd  E84E03             call 0x150e
0011c0  B455               mov ah,0x55
0011c2  E83803             call 0x14fd
0011c5  8BC3               mov ax,bx
0011c7  F6C404             test ah,0x4
0011ca  7419               jz 0x11e5
0011cc  A2CB03             mov [0x3cb],al
0011cf  32E4               xor ah,ah
0011d1  0206C103           add al,[0x3c1]
0011d5  0206C603           add al,[0x3c6]
0011d9  0206CB03           add al,[0x3cb]
0011dd  E82E03             call 0x150e
0011e0  B452               mov ah,0x52
0011e2  E81803             call 0x14fd
0011e5  8BC3               mov ax,bx
0011e7  F6C408             test ah,0x8
0011ea  7419               jz 0x1205
0011ec  A2C903             mov [0x3c9],al
0011ef  32E4               xor ah,ah
0011f1  0206BF03           add al,[0x3bf]
0011f5  0206C403           add al,[0x3c4]
0011f9  0206C903           add al,[0x3c9]
0011fd  E80E03             call 0x150e
001200  B454               mov ah,0x54
001202  E8F802             call 0x14fd
001205  8BC3               mov ax,bx
001207  F6C410             test ah,0x10
00120a  7419               jz 0x1225
00120c  A2C803             mov [0x3c8],al
00120f  32E4               xor ah,ah
001211  0206BE03           add al,[0x3be]
001215  0206C303           add al,[0x3c3]
001219  0206C803           add al,[0x3c8]
00121d  E8EE02             call 0x150e
001220  B453               mov ah,0x53
001222  E8D802             call 0x14fd
001225  E9D8F8             jmp 0xb00
001228  1E                 push ds
001229  8E1ED803           mov ds,[0x3d8]
00122d  8A04               mov al,[si]
00122f  46                 inc si
001230  1F                 pop ds
001231  8BD8               mov bx,ax
001233  F6C401             test ah,0x1
001236  7419               jz 0x1251
001238  32E4               xor ah,ah
00123a  0206C003           add al,[0x3c0]
00123e  0206C503           add al,[0x3c5]
001242  0206CA03           add al,[0x3ca]
001246  E8C502             call 0x150e
001249  A2C503             mov [0x3c5],al
00124c  B451               mov ah,0x51
00124e  E8AC02             call 0x14fd
001251  8BC3               mov ax,bx
001253  F6C402             test ah,0x2
001256  7419               jz 0x1271
001258  32E4               xor ah,ah
00125a  0206C203           add al,[0x3c2]
00125e  0206C703           add al,[0x3c7]
001262  0206CC03           add al,[0x3cc]
001266  E8A502             call 0x150e
001269  A2C703             mov [0x3c7],al
00126c  B455               mov ah,0x55
00126e  E88C02             call 0x14fd
001271  8BC3               mov ax,bx
001273  F6C404             test ah,0x4
001276  7419               jz 0x1291
001278  32E4               xor ah,ah
00127a  0206C103           add al,[0x3c1]
00127e  0206C603           add al,[0x3c6]
001282  0206CB03           add al,[0x3cb]
001286  E88502             call 0x150e
001289  A2C603             mov [0x3c6],al
00128c  B452               mov ah,0x52
00128e  E86C02             call 0x14fd
001291  8BC3               mov ax,bx
001293  F6C408             test ah,0x8
001296  7419               jz 0x12b1
001298  32E4               xor ah,ah
00129a  0206BF03           add al,[0x3bf]
00129e  0206C403           add al,[0x3c4]
0012a2  0206C903           add al,[0x3c9]
0012a6  E86502             call 0x150e
0012a9  A2C403             mov [0x3c4],al
0012ac  B454               mov ah,0x54
0012ae  E84C02             call 0x14fd
0012b1  8BC3               mov ax,bx
0012b3  F6C410             test ah,0x10
0012b6  7419               jz 0x12d1
0012b8  32E4               xor ah,ah
0012ba  0206BE03           add al,[0x3be]
0012be  0206C303           add al,[0x3c3]
0012c2  0206C803           add al,[0x3c8]
0012c6  E84502             call 0x150e
0012c9  A2C303             mov [0x3c3],al
0012cc  B453               mov ah,0x53
0012ce  E82C02             call 0x14fd
0012d1  E92CF8             jmp 0xb00
0012d4  1E                 push ds
0012d5  8E1ED803           mov ds,[0x3d8]
0012d9  8A04               mov al,[si]
0012db  46                 inc si
0012dc  1F                 pop ds
0012dd  8BD8               mov bx,ax
0012df  F6C401             test ah,0x1
0012e2  7415               jz 0x12f9
0012e4  A2C503             mov [0x3c5],al
0012e7  32E4               xor ah,ah
0012e9  0206C003           add al,[0x3c0]
0012ed  0206CA03           add al,[0x3ca]
0012f1  E81A02             call 0x150e
0012f4  B451               mov ah,0x51
0012f6  E80402             call 0x14fd
0012f9  8BC3               mov ax,bx
0012fb  F6C402             test ah,0x2
0012fe  7415               jz 0x1315
001300  A2C703             mov [0x3c7],al
001303  32E4               xor ah,ah
001305  0206C203           add al,[0x3c2]
001309  0206CC03           add al,[0x3cc]
00130d  E8FE01             call 0x150e
001310  B455               mov ah,0x55
001312  E8E801             call 0x14fd
001315  8BC3               mov ax,bx
001317  F6C404             test ah,0x4
00131a  7415               jz 0x1331
00131c  A2C603             mov [0x3c6],al
00131f  32E4               xor ah,ah
001321  0206C103           add al,[0x3c1]
001325  0206CB03           add al,[0x3cb]
001329  E8E201             call 0x150e
00132c  B452               mov ah,0x52
00132e  E8CC01             call 0x14fd
001331  8BC3               mov ax,bx
001333  F6C408             test ah,0x8
001336  7415               jz 0x134d
001338  A2C403             mov [0x3c4],al
00133b  32E4               xor ah,ah
00133d  0206BF03           add al,[0x3bf]
001341  0206C903           add al,[0x3c9]
001345  E8C601             call 0x150e
001348  B454               mov ah,0x54
00134a  E8B001             call 0x14fd
00134d  8BC3               mov ax,bx
00134f  F6C410             test ah,0x10
001352  7415               jz 0x1369
001354  A2C303             mov [0x3c3],al
001357  32E4               xor ah,ah
001359  0206BE03           add al,[0x3be]
00135d  0206C803           add al,[0x3c8]
001361  E8AA01             call 0x150e
001364  B453               mov ah,0x53
001366  E89401             call 0x14fd
001369  E994F7             jmp 0xb00
00136c  886540             mov [di+0x40],ah
00136f  E98EF7             jmp 0xb00
001372  886532             mov [di+0x32],ah
001375  1E                 push ds
001376  8E1ED803           mov ds,[0x3d8]
00137a  8A04               mov al,[si]
00137c  46                 inc si
00137d  1F                 pop ds
00137e  884533             mov [di+0x33],al
001381  E97CF7             jmp 0xb00
001384  50                 push ax
001385  884541             mov [di+0x41],al
001388  8AE8               mov ch,al
00138a  80E5F0             and ch,0xf0
00138d  8A5D07             mov bl,[di+0x7]
001390  02EB               add ch,bl
001392  240F               and al,0xf
001394  8A5D12             mov bl,[di+0x12]
001397  02C3               add al,bl
001399  3C0C               cmp al,0xc
00139b  7D0B               jnl 0x13a8
00139d  3C00               cmp al,0x0
00139f  7D0C               jnl 0x13ad
0013a1  040C               add al,0xc
0013a3  80ED10             sub ch,0x10
0013a6  EB05               jmp short 0x13ad
0013a8  2C0C               sub al,0xc
0013aa  80C510             add ch,0x10
0013ad  8AD8               mov bl,al
0013af  B700               mov bh,0x0
0013b1  D0E3               shl bl,1
0013b3  81C3BC06           add bx,0x6bc
0013b7  8B07               mov ax,[bx]
0013b9  2BD2               sub dx,dx
0013bb  8A5524             mov dl,[di+0x24]
0013be  03C2               add ax,dx
0013c0  32FF               xor bh,bh
0013c2  8A5D41             mov bl,[di+0x41]
0013c5  D1E3               shl bx,1
0013c7  81C3D406           add bx,0x6d4
0013cb  50                 push ax
0013cc  8B07               mov ax,[bx]
0013ce  03D0               add dx,ax
0013d0  58                 pop ax
0013d1  D0ED               shr ch,1
0013d3  D0ED               shr ch,1
0013d5  80E51C             and ch,0x1c
0013d8  0AEC               or ch,ah
0013da  8AC8               mov cl,al
0013dc  807D4200           cmp byte [di+0x42],0x0
0013e0  744B               jz 0x142d
0013e2  7C25               jl 0x1409
0013e4  32FF               xor bh,bh
0013e6  8A5D41             mov bl,[di+0x41]
0013e9  80E30F             and bl,0xf
0013ec  FEC3               inc bl
0013ee  FEC3               inc bl
0013f0  D1E3               shl bx,1
0013f2  56                 push si
0013f3  81C3CA01           add bx,0x1ca
0013f7  8B37               mov si,[bx]
0013f9  32FF               xor bh,bh
0013fb  8A5D42             mov bl,[di+0x42]
0013fe  8A00               mov al,[bx+si]
001400  5E                 pop si
001401  32E4               xor ah,ah
001403  03C8               add cx,ax
001405  03D0               add dx,ax
001407  EB24               jmp short 0x142d
001409  32FF               xor bh,bh
00140b  8A5D41             mov bl,[di+0x41]
00140e  80E30F             and bl,0xf
001411  D1E3               shl bx,1
001413  56                 push si
001414  81C3CA01           add bx,0x1ca
001418  8B37               mov si,[bx]
00141a  32FF               xor bh,bh
00141c  8A5D42             mov bl,[di+0x42]
00141f  80F3FF             xor bl,0xff
001422  FEC3               inc bl
001424  8A00               mov al,[bx+si]
001426  5E                 pop si
001427  32E4               xor ah,ah
001429  2BC8               sub cx,ax
00142b  2BD0               sub dx,ax
00142d  803EAE0300         cmp byte [0x3ae],0x0
001432  750C               jnz 0x1440
001434  57                 push di
001435  51                 push cx
001436  52                 push dx
001437  9A01009426         call 0x2694:0x1
00143c  44                 inc sp
00143d  44                 inc sp
00143e  59                 pop cx
00143f  5F                 pop di
001440  B4A0               mov ah,0xa0
001442  8A4528             mov al,[di+0x28]
001445  2420               and al,0x20
001447  0AE8               or ch,al
001449  886D28             mov [di+0x28],ch
00144c  884D27             mov [di+0x27],cl
00144f  B4A0               mov ah,0xa0
001451  0226B303           add ah,[0x3b3]
001455  8AC1               mov al,cl
001457  E8A300             call 0x14fd
00145a  B4B0               mov ah,0xb0
00145c  0226B303           add ah,[0x3b3]
001460  8AC5               mov al,ch
001462  E89800             call 0x14fd
001465  58                 pop ax
001466  C3                 ret
001467  50                 push ax
001468  B4B0               mov ah,0xb0
00146a  0226B303           add ah,[0x3b3]
00146e  8A4528             mov al,[di+0x28]
001471  0C20               or al,0x20
001473  884528             mov [di+0x28],al
001476  E88400             call 0x14fd
001479  8A4D19             mov cl,[di+0x19]
00147c  B009               mov al,0x9
00147e  2AC1               sub al,cl
001480  8AC8               mov cl,al
001482  8B4527             mov ax,[di+0x27]
001485  25FF03             and ax,0x3ff
001488  D3E8               shr ax,cl
00148a  B400               mov ah,0x0
00148c  894517             mov [di+0x17],ax
00148f  8A4D1C             mov cl,[di+0x1c]
001492  884D1F             mov [di+0x1f],cl
001495  58                 pop ax
001496  C3                 ret
001497  9A2D009426         call 0x2694:0x2d
00149c  803EB50300         cmp byte [0x3b5],0x0
0014a1  7408               jz 0x14ab
0014a3  803EB30306         cmp byte [0x3b3],0x6
0014a8  7C01               jl 0x14ab
0014aa  C3                 ret
0014ab  803EB30309         cmp byte [0x3b3],0x9
0014b0  7411               jz 0x14c3
0014b2  B4B0               mov ah,0xb0
0014b4  0226B303           add ah,[0x3b3]
0014b8  8A4528             mov al,[di+0x28]
0014bb  24DF               and al,0xdf
0014bd  884528             mov [di+0x28],al
0014c0  E83A00             call 0x14fd
0014c3  C3                 ret
0014c4  8826AA03           mov [0x3aa],ah
0014c8  807D3600           cmp byte [di+0x36],0x0
0014cc  8ADC               mov bl,ah
0014ce  740C               jz 0x14dc
0014d0  E87503             call 0x1848
0014d3  224536             and al,[di+0x36]
0014d6  02D8               add bl,al
0014d8  885D05             mov [di+0x5],bl
0014db  C3                 ret
0014dc  807D2D00           cmp byte [di+0x2d],0x0
0014e0  7416               jz 0x14f8
0014e2  8ADC               mov bl,ah
0014e4  D0EC               shr ah,1
0014e6  D0EC               shr ah,1
0014e8  D0EC               shr ah,1
0014ea  8A4D2D             mov cl,[di+0x2d]
0014ed  32ED               xor ch,ch
0014ef  32C0               xor al,al
0014f1  02C4               add al,ah
0014f3  E2FC               loop 0x14f1
0014f5  884521             mov [di+0x21],al
0014f8  885D05             mov [di+0x5],bl
0014fb  C3                 ret
0014fc  CB                 retf
0014fd  BA8803             mov dx,0x388
001500  86C4               xchg al,ah
001502  EE                 out dx,al
001503  E86B00             call 0x1571
001506  42                 inc dx
001507  86C4               xchg al,ah
001509  EE                 out dx,al
00150a  E85400             call 0x1561
00150d  C3                 ret
00150e  3D0000             cmp ax,0x0
001511  7C06               jl 0x1519
001513  3D3F00             cmp ax,0x3f
001516  7F04               jg 0x151c
001518  C3                 ret
001519  B000               mov al,0x0
00151b  C3                 ret
00151c  B03F               mov al,0x3f
00151e  C3                 ret
00151f  A0CF03             mov al,[0x3cf]
001522  0206B603           add al,[0x3b6]
001526  A2CF03             mov [0x3cf],al
001529  7201               jc 0x152c
00152b  C3                 ret
00152c  FE0ECE03           dec byte [0x3ce]
001530  7401               jz 0x1533
001532  C3                 ret
001533  A0CD03             mov al,[0x3cd]
001536  A2CE03             mov [0x3ce],al
001539  FE06D003           inc byte [0x3d0]
00153d  C3                 ret
00153e  CB                 retf
00153f  55                 push bp
001540  8BEC               mov bp,sp
001542  1E                 push ds
001543  57                 push di
001544  B80000             mov ax,0x0
001547  8ED8               mov ds,ax
001549  8B5E06             mov bx,[bp+0x6]
00154c  2AFF               sub bh,bh
00154e  D1E3               shl bx,1
001550  81C39F06           add bx,0x69f
001554  8B3F               mov di,[bx]
001556  8A4505             mov al,[di+0x5]
001559  32E4               xor ah,ah
00155b  5F                 pop di
00155c  1F                 pop ds
00155d  8BE5               mov sp,bp
00155f  5D                 pop bp
001560  CB                 retf
001561  50                 push ax
001562  51                 push cx
001563  52                 push dx
001564  BA8803             mov dx,0x388
001567  B91700             mov cx,0x17
00156a  EC                 in al,dx
00156b  E2FD               loop 0x156a
00156d  5A                 pop dx
00156e  59                 pop cx
00156f  58                 pop ax
001570  C3                 ret
001571  50                 push ax
001572  51                 push cx
001573  52                 push dx
001574  BA8803             mov dx,0x388
001577  B90400             mov cx,0x4
00157a  EC                 in al,dx
00157b  E2FD               loop 0x157a
00157d  5A                 pop dx
00157e  59                 pop cx
00157f  58                 pop ax
001580  C3                 ret
001581  E82C00             call 0x15b0
001584  BBB306             mov bx,0x6b3
001587  021EB303           add bl,[0x3b3]
00158b  8A0F               mov cl,[bx]
00158d  8AE1               mov ah,cl
00158f  80C443             add ah,0x43
001592  E868FF             call 0x14fd
001595  807D3100           cmp byte [di+0x31],0x0
001599  7414               jz 0x15af
00159b  E84A00             call 0x15e8
00159e  BBB306             mov bx,0x6b3
0015a1  021EB303           add bl,[0x3b3]
0015a5  8A0F               mov cl,[bx]
0015a7  8AE1               mov ah,cl
0015a9  80C440             add ah,0x40
0015ac  E84EFF             call 0x14fd
0015af  C3                 ret
0015b0  8A452F             mov al,[di+0x2f]
0015b3  243F               and al,0x3f
0015b5  024520             add al,[di+0x20]
0015b8  0205               add al,[di]
0015ba  024530             add al,[di+0x30]
0015bd  807D3300           cmp byte [di+0x33],0x0
0015c1  740E               jz 0x15d1
0015c3  8A4D33             mov cl,[di+0x33]
0015c6  FEC1               inc cl
0015c8  32FF               xor bh,bh
0015ca  8A5D34             mov bl,[di+0x34]
0015cd  D3E3               shl bx,cl
0015cf  2AC7               sub al,bh
0015d1  3C3F               cmp al,0x3f
0015d3  760A               jna 0x15df
0015d5  3C00               cmp al,0x0
0015d7  7C04               jl 0x15dd
0015d9  B03F               mov al,0x3f
0015db  EB02               jmp short 0x15df
0015dd  B000               mov al,0x0
0015df  8A5D2F             mov bl,[di+0x2f]
0015e2  80E3C0             and bl,0xc0
0015e5  0AC3               or al,bl
0015e7  C3                 ret
0015e8  8A452E             mov al,[di+0x2e]
0015eb  243F               and al,0x3f
0015ed  807D3100           cmp byte [di+0x31],0x0
0015f1  7408               jz 0x15fb
0015f3  024520             add al,[di+0x20]
0015f6  0205               add al,[di]
0015f8  024530             add al,[di+0x30]
0015fb  807D3200           cmp byte [di+0x32],0x0
0015ff  740E               jz 0x160f
001601  8A4D32             mov cl,[di+0x32]
001604  FEC1               inc cl
001606  32FF               xor bh,bh
001608  8A5D34             mov bl,[di+0x34]
00160b  D3E3               shl bx,cl
00160d  2AC7               sub al,bh
00160f  3C3F               cmp al,0x3f
001611  760A               jna 0x161d
001613  3C00               cmp al,0x0
001615  7C04               jl 0x161b
001617  B03F               mov al,0x3f
001619  EB02               jmp short 0x161d
00161b  B000               mov al,0x0
00161d  8A5D2E             mov bl,[di+0x2e]
001620  80E3C0             and bl,0xc0
001623  0AC3               or al,bl
001625  C3                 ret
001626  06                 push es
001627  50                 push ax
001628  51                 push cx
001629  8CD9               mov cx,ds
00162b  8EC1               mov es,cx
00162d  B94000             mov cx,0x40
001630  2BC0               sub ax,ax
001632  57                 push di
001633  83C703             add di,byte +0x3
001636  D1E9               shr cx,1
001638  F2AB               repne stosw
00163a  13C9               adc cx,cx
00163c  F2AA               repne stosb
00163e  5F                 pop di
00163f  C64525FF           mov byte [di+0x25],0xff
001643  C6450800           mov byte [di+0x8],0x0
001647  C745291E17         mov word [di+0x29],0x171e
00164c  C7452B1E17         mov word [di+0x2b],0x171e
001651  C6453501           mov byte [di+0x35],0x1
001655  59                 pop cx
001656  58                 pop ax
001657  07                 pop es
001658  C3                 ret
001659  06                 push es
00165a  8E06DC03           mov es,[0x3dc]
00165e  B420               mov ah,0x20
001660  02E1               add ah,cl
001662  AC                 lodsb
001663  E897FE             call 0x14fd
001666  B423               mov ah,0x23
001668  02E1               add ah,cl
00166a  26AC               es lodsb
00166c  E88EFE             call 0x14fd
00166f  B4C0               mov ah,0xc0
001671  0226B303           add ah,[0x3b3]
001675  26AC               es lodsb
001677  E883FE             call 0x14fd
00167a  2401               and al,0x1
00167c  884531             mov [di+0x31],al
00167f  B4E0               mov ah,0xe0
001681  02E1               add ah,cl
001683  26AC               es lodsb
001685  E875FE             call 0x14fd
001688  B4E3               mov ah,0xe3
00168a  02E1               add ah,cl
00168c  26AC               es lodsb
00168e  E86CFE             call 0x14fd
001691  B440               mov ah,0x40
001693  02E1               add ah,cl
001695  26AC               es lodsb
001697  88452E             mov [di+0x2e],al
00169a  E84BFF             call 0x15e8
00169d  E85DFE             call 0x14fd
0016a0  B443               mov ah,0x43
0016a2  02E1               add ah,cl
0016a4  26AC               es lodsb
0016a6  88452F             mov [di+0x2f],al
0016a9  E804FF             call 0x15b0
0016ac  E84EFE             call 0x14fd
0016af  B460               mov ah,0x60
0016b1  02E1               add ah,cl
0016b3  26AC               es lodsb
0016b5  E845FE             call 0x14fd
0016b8  B463               mov ah,0x63
0016ba  02E1               add ah,cl
0016bc  26AC               es lodsb
0016be  E83CFE             call 0x14fd
0016c1  B480               mov ah,0x80
0016c3  02E1               add ah,cl
0016c5  26AC               es lodsb
0016c7  E833FE             call 0x14fd
0016ca  B483               mov ah,0x83
0016cc  02E1               add ah,cl
0016ce  26AC               es lodsb
0016d0  E82AFE             call 0x14fd
0016d3  07                 pop es
0016d4  C3                 ret
0016d5  803EB50300         cmp byte [0x3b5],0x0
0016da  7406               jz 0x16e2
0016dc  80F906             cmp cl,0x6
0016df  7C01               jl 0x16e2
0016e1  C3                 ret
0016e2  BBB306             mov bx,0x6b3
0016e5  8AE9               mov ch,cl
0016e7  02D9               add bl,cl
0016e9  8A0F               mov cl,[bx]
0016eb  B460               mov ah,0x60
0016ed  02E1               add ah,cl
0016ef  B0FF               mov al,0xff
0016f1  E809FE             call 0x14fd
0016f4  B463               mov ah,0x63
0016f6  02E1               add ah,cl
0016f8  B0FF               mov al,0xff
0016fa  E800FE             call 0x14fd
0016fd  B480               mov ah,0x80
0016ff  02E1               add ah,cl
001701  B0FF               mov al,0xff
001703  E8F7FD             call 0x14fd
001706  B483               mov ah,0x83
001708  02E1               add ah,cl
00170a  B0FF               mov al,0xff
00170c  E8EEFD             call 0x14fd
00170f  B4B0               mov ah,0xb0
001711  02E5               add ah,ch
001713  B000               mov al,0x0
001715  E8E5FD             call 0x14fd
001718  B020               mov al,0x20
00171a  E8E0FD             call 0x14fd
00171d  C3                 ret
00171e  C3                 ret
00171f  807D1F00           cmp byte [di+0x1f],0x0
001723  7404               jz 0x1729
001725  FE4D1F             dec byte [di+0x1f]
001728  C3                 ret
001729  8A4D1E             mov cl,[di+0x1e]
00172c  024D1D             add cl,[di+0x1d]
00172f  884D1E             mov [di+0x1e],cl
001732  7201               jc 0x1735
001734  C3                 ret
001735  8B5D17             mov bx,[di+0x17]
001738  FE4D1A             dec byte [di+0x1a]
00173b  750D               jnz 0x174a
00173d  83F3FF             xor bx,byte -0x1
001740  43                 inc bx
001741  895D17             mov [di+0x17],bx
001744  8A451B             mov al,[di+0x1b]
001747  88451A             mov [di+0x1a],al
00174a  8B4527             mov ax,[di+0x27]
00174d  25FF03             and ax,0x3ff
001750  803EAE0300         cmp byte [0x3ae],0x0
001755  751C               jnz 0x1773
001757  57                 push di
001758  50                 push ax
001759  53                 push bx
00175a  32FF               xor bh,bh
00175c  8A5D41             mov bl,[di+0x41]
00175f  D1E3               shl bx,1
001761  BFD406             mov di,0x6d4
001764  8B11               mov dx,[bx+di]
001766  03D0               add dx,ax
001768  52                 push dx
001769  9A01009426         call 0x2694:0x1
00176e  44                 inc sp
00176f  44                 inc sp
001770  5B                 pop bx
001771  58                 pop ax
001772  5F                 pop di
001773  03C3               add ax,bx
001775  884527             mov [di+0x27],al
001778  8A4528             mov al,[di+0x28]
00177b  24FC               and al,0xfc
00177d  0AC4               or al,ah
00177f  884528             mov [di+0x28],al
001782  B4A0               mov ah,0xa0
001784  0226B303           add ah,[0x3b3]
001788  8A4527             mov al,[di+0x27]
00178b  E86FFD             call 0x14fd
00178e  B4B0               mov ah,0xb0
001790  0226B303           add ah,[0x3b3]
001794  8A4528             mov al,[di+0x28]
001797  E863FD             call 0x14fd
00179a  C3                 ret
00179b  8A453A             mov al,[di+0x3a]
00179e  024539             add al,[di+0x39]
0017a1  88453A             mov [di+0x3a],al
0017a4  7201               jc 0x17a7
0017a6  C3                 ret
0017a7  FE4D3C             dec byte [di+0x3c]
0017aa  7906               jns 0x17b2
0017ac  8A453B             mov al,[di+0x3b]
0017af  88453C             mov [di+0x3c],al
0017b2  8A653D             mov ah,[di+0x3d]
0017b5  0226BD03           add ah,[0x3bd]
0017b9  8A453C             mov al,[di+0x3c]
0017bc  8B5D3E             mov bx,[di+0x3e]
0017bf  D7                 xlatb
0017c0  E83AFD             call 0x14fd
0017c3  C3                 ret
0017c4  8A4D14             mov cl,[di+0x14]
0017c7  024D13             add cl,[di+0x13]
0017ca  884D14             mov [di+0x14],cl
0017cd  7201               jc 0x17d0
0017cf  C3                 ret
0017d0  8A5D27             mov bl,[di+0x27]
0017d3  8A7D28             mov bh,[di+0x28]
0017d6  80E703             and bh,0x3
0017d9  8A5528             mov dl,[di+0x28]
0017dc  8AF2               mov dh,dl
0017de  80E21C             and dl,0x1c
0017e1  80E620             and dh,0x20
0017e4  8B4D15             mov cx,[di+0x15]
0017e7  0BC9               or cx,cx
0017e9  7C1C               jl 0x1807
0017eb  03D9               add bx,cx
0017ed  81FBDE02           cmp bx,0x2de
0017f1  7C2E               jl 0x1821
0017f3  D1EB               shr bx,1
0017f5  53                 push bx
0017f6  81E3FF03           and bx,0x3ff
0017fa  7502               jnz 0x17fe
0017fc  5B                 pop bx
0017fd  43                 inc bx
0017fe  5B                 pop bx
0017ff  80C204             add dl,0x4
001802  80E21C             and dl,0x1c
001805  EB1A               jmp short 0x1821
001807  03D9               add bx,cx
001809  81FB8401           cmp bx,0x184
00180d  7F12               jg 0x1821
00180f  D1E3               shl bx,1
001811  53                 push bx
001812  81E3FF03           and bx,0x3ff
001816  7502               jnz 0x181a
001818  5B                 pop bx
001819  4B                 dec bx
00181a  5B                 pop bx
00181b  80EA04             sub dl,0x4
00181e  80E21C             and dl,0x1c
001821  81E3FF03           and bx,0x3ff
001825  8BCA               mov cx,dx
001827  B4A0               mov ah,0xa0
001829  0226B303           add ah,[0x3b3]
00182d  8AC3               mov al,bl
00182f  E8CBFC             call 0x14fd
001832  884527             mov [di+0x27],al
001835  B4B0               mov ah,0xb0
001837  0226B303           add ah,[0x3b3]
00183b  0AF9               or bh,cl
00183d  0AFD               or bh,ch
00183f  8AC7               mov al,bh
001841  E8B9FC             call 0x14fd
001844  884528             mov [di+0x28],al
001847  C3                 ret
001848  A1B903             mov ax,[0x3b9]
00184b  054892             add ax,0x9248
00184e  D1C8               ror ax,1
001850  D1C8               ror ax,1
001852  D1C8               ror ax,1
001854  A3B903             mov [0x3b9],ax
001857  C3                 ret
001858  8A0B               mov cl,[bp+di]
00185a  90                 nop
00185b  0B990BF8           or bx,[bx+di-0x7f5]
00185f  0BFE               or di,si
001861  0B12               or dx,[bp+si]
001863  0C31               or al,0x31
001865  0C44               or al,0x44
001867  0C4B               or al,0x4b
001869  0C61               or al,0x61
00186b  0C7E               or al,0x7e
00186d  0C8D               or al,0x8d
00186f  0CB0               or al,0xb0
001871  0CB6               or al,0xb6
001873  0CE3               or al,0xe3
001875  0C4A               or al,0x4a
001877  0C08               or al,0x8
001879  0D290D             or ax,0xd29
00187c  4F                 dec di
00187d  0D5D0D             or ax,0xd5d
001880  4A                 dec dx
001881  0C63               or al,0x63
001883  0D4A0C             or ax,0xc4a
001886  4A                 dec dx
001887  0C4A               or al,0x4a
001889  0C4A               or al,0x4a
00188b  0C9A               or al,0x9a
00188d  0D4A0C             or ax,0xc4a
001890  A00DBC             mov al,[0xbc0d]
001893  0DEC0D             or ax,0xdec
001896  4A                 dec dx
001897  0CF5               or al,0xf5
001899  0D080E             or ax,0xe08
00189c  4A                 dec dx
00189d  0C4A               or al,0x4a
00189f  0C1E               or al,0x1e
0018a1  0E                 push cs
0018a2  4A                 dec dx
0018a3  0C27               or al,0x27
0018a5  0E                 push cs
0018a6  2E0E               cs push cs
0018a8  4A                 dec dx
0018a9  0C37               or al,0x37
0018ab  0E                 push cs
0018ac  4A                 dec dx
0018ad  0C3D               or al,0x3d
0018af  0E                 push cs
0018b0  43                 inc bx
0018b1  0E                 push cs
0018b2  6D                 insw
0018b3  0E                 push cs
0018b4  99                 cwd
0018b5  0E                 push cs
0018b6  B70E               mov bh,0xe
0018b8  D50E               aad 0xe
0018ba  4A                 dec dx
0018bb  0C4A               or al,0x4a
0018bd  0CE1               or al,0xe1
0018bf  0E                 push cs
0018c0  4A                 dec dx
0018c1  0C4A               or al,0x4a
0018c3  0FAB0F             bts [bx],cx
0018c6  4A                 dec dx
0018c7  0C4A               or al,0x4a
0018c9  0CB4               or al,0xb4
0018cb  0F                 db 0x0f
0018cc  B70F               mov bh,0xf
0018ce  BD0FC1             mov bp,0xc10f
0018d1  0FC70F             cmpxchg8b qword [bx]
0018d4  4A                 dec dx
0018d5  0CE4               or al,0xe4
0018d7  0F                 db 0x0f
0018d8  F00FF40F           lock pmuludq mm1,[bx]
0018dc  3911               cmp [bx+di],dx
0018de  69117C11           imul dx,[bx+di],word 0x117c
0018e2  2812               sub [bp+si],dl
0018e4  D412               aam 0x12
0018e6  4A                 dec dx
0018e7  0C6C               or al,0x6c
0018e9  137213             adc si,[bp+si+0x13]
0018ec  4A                 dec dx
0018ed  0C4A               or al,0x4a
0018ef  0C4A               or al,0x4a
0018f1  0C4A               or al,0x4a
0018f3  0C4A               or al,0x4a
0018f5  0C4A               or al,0x4a
0018f7  0C4A               or al,0x4a
0018f9  0C4A               or al,0x4a
0018fb  0C4A               or al,0x4a
0018fd  0C4A               or al,0x4a
0018ff  0C4A               or al,0x4a
001901  0C4A               or al,0x4a
001903  0C4A               or al,0x4a
001905  0C4A               or al,0x4a
001907  0C4A               or al,0x4a
001909  0C4A               or al,0x4a
00190b  0C4A               or al,0x4a
00190d  0C4A               or al,0x4a
00190f  0C4A               or al,0x4a
001911  0C4A               or al,0x4a
001913  0C4A               or al,0x4a
001915  0C4A               or al,0x4a
001917  0C4A               or al,0x4a
001919  0C4A               or al,0x4a
00191b  0C4A               or al,0x4a
00191d  0C4A               or al,0x4a
00191f  0C4A               or al,0x4a
001921  0C4A               or al,0x4a
001923  0C4A               or al,0x4a
001925  0C4A               or al,0x4a
001927  0C4A               or al,0x4a
001929  0C4A               or al,0x4a
00192b  0C4A               or al,0x4a
00192d  0C4A               or al,0x4a
00192f  0C4A               or al,0x4a
001931  0C4A               or al,0x4a
001933  0C4A               or al,0x4a
001935  0C4A               or al,0x4a
001937  0C4A               or al,0x4a
001939  0C4A               or al,0x4a
00193b  0C4A               or al,0x4a
00193d  0C4A               or al,0x4a
00193f  0C4A               or al,0x4a
001941  0C4A               or al,0x4a
001943  0C4A               or al,0x4a
001945  0C4A               or al,0x4a
001947  0C4A               or al,0x4a
001949  0C4A               or al,0x4a
00194b  0C4A               or al,0x4a
00194d  0C4A               or al,0x4a
00194f  0C4A               or al,0x4a
001951  0C4A               or al,0x4a
001953  0C4A               or al,0x4a
001955  0C70               or al,0x70
001957  1B651B             sbb sp,[di+0x1b]
00195a  651B651B           sbb sp,[gs:di+0x1b]
00195e  861B               xchg bl,[bp+di]
001960  651B911B65         sbb dx,[gs:bx+di+0x651b]
001965  1B651B             sbb sp,[di+0x1b]
001968  9C                 pushf
001969  1B651B             sbb sp,[di+0x1b]
00196c  A7                 cmpsw
00196d  1B651B             sbb sp,[di+0x1b]
001970  651BB21BBD         sbb si,[gs:bp+si-0x42e5]
001975  1B651B             sbb sp,[di+0x1b]
001978  651B651B           sbb sp,[gs:di+0x1b]
00197c  651B651B           sbb sp,[gs:di+0x1b]
001980  651B651B           sbb sp,[gs:di+0x1b]
001984  651B8E1C65         sbb cx,[gs:bp+0x651c]
001989  1B651B             sbb sp,[di+0x1b]
00198c  651B651B           sbb sp,[gs:di+0x1b]
001990  651B651B           sbb sp,[gs:di+0x1b]
001994  651B651B           sbb sp,[gs:di+0x1b]
001998  651B651B           sbb sp,[gs:di+0x1b]
00199c  651B651B           sbb sp,[gs:di+0x1b]
0019a0  651B651B           sbb sp,[gs:di+0x1b]
0019a4  651B651B           sbb sp,[gs:di+0x1b]
0019a8  651B651B           sbb sp,[gs:di+0x1b]
0019ac  651B651B           sbb sp,[gs:di+0x1b]
0019b0  651B651B           sbb sp,[gs:di+0x1b]
0019b4  651B651B           sbb sp,[gs:di+0x1b]
0019b8  651B651B           sbb sp,[gs:di+0x1b]
0019bc  651B651B           sbb sp,[gs:di+0x1b]
0019c0  651B651B           sbb sp,[gs:di+0x1b]
0019c4  651B651B           sbb sp,[gs:di+0x1b]
0019c8  651B651B           sbb sp,[gs:di+0x1b]
0019cc  651B651B           sbb sp,[gs:di+0x1b]
0019d0  651B651B           sbb sp,[gs:di+0x1b]
0019d4  651B651B           sbb sp,[gs:di+0x1b]
0019d8  651B651B           sbb sp,[gs:di+0x1b]
0019dc  651B651B           sbb sp,[gs:di+0x1b]
0019e0  651B651B           sbb sp,[gs:di+0x1b]
0019e4  651B651B           sbb sp,[gs:di+0x1b]
0019e8  651B651B           sbb sp,[gs:di+0x1b]
0019ec  D31B               rcr word [bp+di],cl
0019ee  651B651B           sbb sp,[gs:di+0x1b]
0019f2  651B651B           sbb sp,[gs:di+0x1b]
0019f6  651B651B           sbb sp,[gs:di+0x1b]
0019fa  651B651B           sbb sp,[gs:di+0x1b]
0019fe  DE1B               ficomp word [bp+di]
001a00  651B651B           sbb sp,[gs:di+0x1b]
001a04  651B651B           sbb sp,[gs:di+0x1b]
001a08  651B651B           sbb sp,[gs:di+0x1b]
001a0c  651B651B           sbb sp,[gs:di+0x1b]
001a10  651B651B           sbb sp,[gs:di+0x1b]
001a14  651B651B           sbb sp,[gs:di+0x1b]
001a18  651BE9             gs sbb bp,cx
001a1b  1B651B             sbb sp,[di+0x1b]
001a1e  651B651B           sbb sp,[gs:di+0x1b]
001a22  F4                 hlt
001a23  1BFF               sbb di,di
001a25  1B651B             sbb sp,[di+0x1b]
001a28  FF1B               call far [bp+di]
001a2a  0A1C               or bl,[si]
001a2c  151C20             adc ax,0x201c
001a2f  1C2B               sbb al,0x2b
001a31  1C36               sbb al,0x36
001a33  1C41               sbb al,0x41
001a35  1C4C               sbb al,0x4c
001a37  1CF4               sbb al,0xf4
001a39  1B701B             sbb si,[bx+si+0x1b]
001a3c  701B               jo 0x1a59
001a3e  651B651B           sbb sp,[gs:di+0x1b]
001a42  651B651B           sbb sp,[gs:di+0x1b]
001a46  651B651B           sbb sp,[gs:di+0x1b]
001a4a  651B651B           sbb sp,[gs:di+0x1b]
001a4e  651B651B           sbb sp,[gs:di+0x1b]
001a52  651B651B           sbb sp,[gs:di+0x1b]
001a56  651B651B           sbb sp,[gs:di+0x1b]
001a5a  651B651B           sbb sp,[gs:di+0x1b]
001a5e  651B651B           sbb sp,[gs:di+0x1b]
001a62  651B651B           sbb sp,[gs:di+0x1b]
001a66  651B651B           sbb sp,[gs:di+0x1b]
001a6a  651B651B           sbb sp,[gs:di+0x1b]
001a6e  651B651B           sbb sp,[gs:di+0x1b]
001a72  651B651B           sbb sp,[gs:di+0x1b]
001a76  651B651B           sbb sp,[gs:di+0x1b]
001a7a  651B651B           sbb sp,[gs:di+0x1b]
001a7e  651B651B           sbb sp,[gs:di+0x1b]
001a82  57                 push di
001a83  1C62               sbb al,0x62
001a85  1C6D               sbb al,0x6d
001a87  1C78               sbb al,0x78
001a89  1C65               sbb al,0x65
001a8b  1B651B             sbb sp,[di+0x1b]
001a8e  651B651B           sbb sp,[gs:di+0x1b]
001a92  651B651B           sbb sp,[gs:di+0x1b]
001a96  651B651B           sbb sp,[gs:di+0x1b]
001a9a  651B651B           sbb sp,[gs:di+0x1b]
001a9e  651B651B           sbb sp,[gs:di+0x1b]
001aa2  651B651B           sbb sp,[gs:di+0x1b]
001aa6  651B651B           sbb sp,[gs:di+0x1b]
001aaa  651B651B           sbb sp,[gs:di+0x1b]
001aae  651B651B           sbb sp,[gs:di+0x1b]
001ab2  651B651B           sbb sp,[gs:di+0x1b]
001ab6  651B651B           sbb sp,[gs:di+0x1b]
001aba  831C65             sbb word [si],byte +0x65
001abd  1B651B             sbb sp,[di+0x1b]
001ac0  651B651B           sbb sp,[gs:di+0x1b]
001ac4  651B651B           sbb sp,[gs:di+0x1b]
001ac8  651B651B           sbb sp,[gs:di+0x1b]
001acc  651B651B           sbb sp,[gs:di+0x1b]
001ad0  651B651B           sbb sp,[gs:di+0x1b]
001ad4  651B651B           sbb sp,[gs:di+0x1b]
001ad8  651B651B           sbb sp,[gs:di+0x1b]
001adc  651B651B           sbb sp,[gs:di+0x1b]
001ae0  99                 cwd
001ae1  1CA4               sbb al,0xa4
001ae3  1CAF               sbb al,0xaf
001ae5  1CBA               sbb al,0xba
001ae7  1CC5               sbb al,0xc5
001ae9  1CD0               sbb al,0xd0
001aeb  1CDB               sbb al,0xdb
001aed  1CE6               sbb al,0xe6
001aef  1CF1               sbb al,0xf1
001af1  1CFC               sbb al,0xfc
001af3  1C07               sbb al,0x7
001af5  1D121D             sbb ax,0x1d12
001af8  1D1D28             sbb ax,0x281d
001afb  1D331D             sbb ax,0x1d33
001afe  3E1D491D           ds sbb ax,0x1d49
001b02  54                 push sp
001b03  1D5F1D             sbb ax,0x1d5f
001b06  6A1D               push byte +0x1d
001b08  751D               jnz 0x1b27
001b0a  801D8B             sbb byte [di],0x8b
001b0d  1D651B             sbb ax,0x1b65
001b10  651B651B           sbb sp,[gs:di+0x1b]
001b14  651B651B           sbb sp,[gs:di+0x1b]
001b18  651B651B           sbb sp,[gs:di+0x1b]
001b1c  651B651B           sbb sp,[gs:di+0x1b]
001b20  651B651B           sbb sp,[gs:di+0x1b]
001b24  651B651B           sbb sp,[gs:di+0x1b]
001b28  651B651B           sbb sp,[gs:di+0x1b]
001b2c  651B651B           sbb sp,[gs:di+0x1b]
001b30  651B651B           sbb sp,[gs:di+0x1b]
001b34  651B651B           sbb sp,[gs:di+0x1b]
001b38  651B651B           sbb sp,[gs:di+0x1b]
001b3c  651B651B           sbb sp,[gs:di+0x1b]
001b40  651B651B           sbb sp,[gs:di+0x1b]
001b44  651B651B           sbb sp,[gs:di+0x1b]
001b48  651B651B           sbb sp,[gs:di+0x1b]
001b4c  651B651B           sbb sp,[gs:di+0x1b]
001b50  651B651B           sbb sp,[gs:di+0x1b]
001b54  651B456E           sbb ax,[gs:di+0x6e]
001b58  64207061           and [fs:bx+si+0x61],dh
001b5c  7463               jz 0x1bc1
001b5e  682074             push word 0x7420
001b61  61                 popa
001b62  626C65             bound bp,[si+0x65]
001b65  1211               adc dl,[bx+di]
001b67  06                 push es
001b68  0100               add [bx+si],ax
001b6a  FF                 db 0xff
001b6b  FF                 db 0xff
001b6c  FF                 db 0xff
001b6d  FF                 db 0xff
001b6e  FF                 db 0xff
001b6f  FF01               inc word [bx+di]
001b71  0108               add [bx+si],cx
001b73  0100               add [bx+si],ax
001b75  1800               sbb [bx+si],al
001b77  54                 push sp
001b78  F260               repne pusha
001b7a  46                 inc si
001b7b  0000               add [bx+si],al
001b7d  0000               add [bx+si],al
001b7f  003F               add [bx],bh
001b81  3F                 aas
001b82  0000               add [bx+si],al
001b84  0000               add [bx+si],al
001b86  2121               and [bx+di],sp
001b88  0001               add [bx+di],al
001b8a  0114               add [si],dx
001b8c  00A6C256           add [bp+0x56c2],ah
001b90  250200             and ax,0x2
001b93  0000               add [bx+si],al
001b95  002600F5           add [0xf500],ah
001b99  F27746             bnd ja 0x1be2
001b9c  2121               and [bx+di],sp
001b9e  0001               add [bx+di],al
001ba0  010E0066           add [0x6600],cx
001ba4  D456               aam 0x56
001ba6  2820               sub [bx+si],ah
001ba8  2100               and [bx+si],ax
001baa  0301               add ax,[bx+di]
001bac  1000               adc [bx+si],al
001bae  96                 xchg ax,si
001baf  C25825             ret 0x2558
001bb2  06                 push es
001bb3  07                 pop es
001bb4  07                 pop es
001bb5  0303               add ax,[bp+di]
001bb7  0000               add [bx+si],al
001bb9  A090F9             mov al,[0xf990]
001bbc  F8                 clc
001bbd  2222               and ah,[bp+si]
001bbf  0902               or [bp+si],ax
001bc1  0200               add al,[bx+si]
001bc3  00A1C307           add [bx+di+0x7c3],ah
001bc7  07                 pop es
001bc8  6311               arpl [bx+di],dx
001bca  0000               add [bx+si],al
001bcc  01160065           add [0x6500],dx
001bd0  F37524             rep jnz 0x1bf7
001bd3  60                 pusha
001bd4  61                 popa
001bd5  0402               add al,0x2
001bd7  0012               add [bp+si],dl
001bd9  00F5               add ch,dh
001bdb  B389               mov bl,0x89
001bdd  4F                 dec di
001bde  2120               and [bx+si],sp
001be0  0E                 push cs
001be1  0300               add ax,[bx+si]
001be3  0000               add [bx+si],al
001be5  74F9               jz 0x1be0
001be7  3DFF12             cmp ax,0x12ff
001bea  220E0000           and cl,[0x0]
001bee  2000               and [bx+si],al
001bf0  F9                 stc
001bf1  83F417             xor sp,byte +0x17
001bf4  E220               loop 0x1c16
001bf6  0E                 push cs
001bf7  0301               add ax,[bx+di]
001bf9  1000               adc [bx+si],al
001bfb  89F0               mov ax,si
001bfd  44                 inc sp
001bfe  660000             o32 add [bx+si],al
001c01  06                 push es
001c02  0000               add [bx+si],al
001c04  0100               add [bx+si],ax
001c06  C9                 leave
001c07  C474F7             les si,[si-0x9]
001c0a  60                 pusha
001c0b  60                 pusha
001c0c  0003               add [bp+di],al
001c0e  0001               add [bx+di],al
001c10  0DF4F3             or ax,0xf3f4
001c13  E73F               out 0x3f,ax
001c15  0A08               or cl,[bx+si]
001c17  0800               or [bx+si],al
001c19  0200               add al,[bx+si]
001c1b  0093A403           add [bp+di+0x3a4],dl
001c1f  F5                 cmc
001c20  62610E             bound sp,[bx+di+0xe]
001c23  0000               add [bx+si],al
001c25  1000               adc [bx+si],al
001c27  B2B3               mov dl,0xb3
001c29  F6F7               div bh
001c2b  C1210A             shl word [bx+di],byte 0xa
001c2e  0201               add al,[bx+di]
001c30  07                 pop es
001c31  0053C2             add [bp+di-0x3e],dl
001c34  127407             adc dh,[si+0x7]
001c37  050003             add ax,0x300
001c3a  0000               add [bx+si],al
001c3c  0093A503           add [bp+di+0x3a5],dl
001c40  F5                 cmc
001c41  0F0000             sldt [bx+si]
001c44  0000               add [bx+si],al
001c46  0000               add [bx+si],al
001c48  3170F1             xor [bx+si-0xf],si
001c4b  F5                 cmc
001c4c  3121               xor [bx+di],sp
001c4e  0C00               or al,0x0
001c50  004C00             add [si+0x0],cl
001c53  A1A1F3             mov ax,[0xf3a1]
001c56  153231             adc ax,0x3132
001c59  0801               or [bx+di],al
001c5b  008C00F7           add [si-0x900],cl
001c5f  F4                 hlt
001c60  96                 xchg ax,si
001c61  49                 dec cx
001c62  0003               add [bp+di],al
001c64  0E                 push cs
001c65  0000               add [bx+si],al
001c67  0017               add [bx],dl
001c69  FF                 db 0xff
001c6a  F8                 clc
001c6b  25FF00             and ax,0xff
001c6e  030E0000           add cx,[0x0]
001c72  0002               add [bp+si],al
001c74  FF                 db 0xff
001c75  F8                 clc
001c76  25FF00             and ax,0xff
001c79  00060000           add [0x0],al
001c7d  0105               add [di],ax
001c7f  C9                 leave
001c80  C474F7             les si,[si-0x9]
001c83  0008               add [bx+si],cl
001c85  0800               or [bx+si],al
001c87  0200               add al,[bx+si]
001c89  0093A403           add [bp+di+0x3a4],dl
001c8d  F6431106           test byte [bp+di+0x11],0x6
001c91  0101               add [bx+di],ax
001c93  0C00               or al,0x0
001c95  55                 push bp
001c96  F355               rep push bp
001c98  2403               and al,0x3
001c9a  110E0100           adc [0x1],cx
001c9e  5E                 pop si
001c9f  0285D251           add al,[di+0x51d2]
001ca3  7101               jno 0x1ca6
001ca5  11060000           adc [0x0],ax
001ca9  4F                 dec di
001caa  02F1               add dh,cl
001cac  D25374             rcl byte [bp+di+0x74],cl
001caf  0101               add [bx+di],ax
001cb1  0A00               or al,[bx+si]
001cb3  001D               add [di],bl
001cb5  00F2               add dl,dh
001cb7  F5                 cmc
001cb8  EF                 out dx,ax
001cb9  7800               js 0x1cbb
001cbb  0000               add [bx+si],al
001cbd  0000               add [bx+si],al
001cbf  0B00               or ax,[bx+si]
001cc1  A8D6               test al,0xd6
001cc3  4C                 dec sp
001cc4  4F                 dec di
001cc5  0000               add [bx+si],al
001cc7  0100               add [bx+si],ax
001cc9  0000               add [bx+si],al
001ccb  0000               add [bx+si],al
001ccd  D6                 salc
001cce  004F81             add [bx-0x7f],cl
001cd1  0100               add [bx+si],ax
001cd3  0000               add [bx+si],al
001cd5  6382F3F2           arpl [bp+si-0xd0d],ax
001cd9  58                 pop ax
001cda  58                 pop ax
001cdb  B2B1               mov dl,0xb1
001cdd  0902               or [bp+si],ax
001cdf  01CD               add bp,cx
001ce1  8091912A2A         adc byte [bx+di+0x2a91],0x2a
001ce6  0000               add [bx+si],al
001ce8  0000               add [bx+si],al
001cea  000B               add [bp+di],cl
001cec  00A8D64C           add [bx+si+0x4cd6],ch
001cf0  4F                 dec di
001cf1  00E2               add dl,ah
001cf3  0100               add [bx+si],ax
001cf5  0000               add [bx+si],al
001cf7  DD00               fld qword [bx+si]
001cf9  C20011             ret 0x1100
001cfc  0C00               or al,0x0
001cfe  0100               add [bx+si],ax
001d00  0000               add [bx+si],al
001d02  00F8               add al,bh
001d04  00B50031           add [di+0x3100],dh
001d08  61                 popa
001d09  0C00               or al,0x0
001d0b  001C               add [si],bl
001d0d  82                 db 0x82
001d0e  41                 inc cx
001d0f  92                 xchg ax,dx
001d10  0B3B               or di,[bp+di]
001d12  2021               and [bx+di],ah
001d14  0E                 push cs
001d15  0100               add [bx+si],ax
001d17  4B                 dec bx
001d18  027BF5             add bh,[bp+di-0xb]
001d1b  0472               add al,0x72
001d1d  0000               add [bx+si],al
001d1f  0000               add [bx+si],al
001d21  000B               add [bp+di],cl
001d23  00A8D64C           add [bx+si+0x4cd6],ch
001d27  4F                 dec di
001d28  00E2               add dl,ah
001d2a  0100               add [bx+si],ax
001d2c  0000               add [bx+si],al
001d2e  DD00               fld qword [bx+si]
001d30  C20011             ret 0x1100
001d33  0C00               or al,0x0
001d35  0100               add [bx+si],ax
001d37  0000               add [bx+si],al
001d39  00F8               add al,bh
001d3b  00B50006           add [di+0x600],dh
001d3f  000E0000           add [0x0],cl
001d43  0000               add [bx+si],al
001d45  F0F6F0             lock div al
001d48  B430               mov ah,0x30
001d4a  710C               jno 0x1d58
001d4c  0000               add [bx+si],al
001d4e  8880D561           mov [bx+si+0x61d5],al
001d52  191B               sbb [bp+di],bx
001d54  0000               add [bx+si],al
001d56  0000               add [bx+si],al
001d58  000B               add [bp+di],cl
001d5a  00A8D64C           add [bx+si+0x4cd6],ch
001d5e  4F                 dec di
001d5f  002E0100           add [0x1],ch
001d63  0000               add [bx+si],al
001d65  6D                 insw
001d66  002C               add [si],ch
001d68  0021               add [bx+di],ah
001d6a  06                 push es
001d6b  000E0000           add [0x0],cl
001d6f  0000               add [bx+si],al
001d71  F0F8               lock clc
001d73  F0B684             lock mov dh,0x84
001d76  A00600             mov al,[0x6]
001d79  005380             add [bp+di-0x80],dl
001d7c  F5                 cmc
001d7d  FD                 std
001d7e  3325               xor sp,[di]
001d80  0000               add [bx+si],al
001d82  0000               add [bx+si],al
001d84  000B               add [bp+di],cl
001d86  00A8D64C           add [bx+si+0x4cd6],ch
001d8a  4F                 dec di
001d8b  0000               add [bx+si],al
001d8d  0100               add [bx+si],ax
001d8f  0000               add [bx+si],al
001d91  0000               add [bx+si],al
001d93  D6                 salc
001d94  004F55             add [bx+0x55],cl
001d97  8BEC               mov bp,sp
001d99  83EC02             sub sp,byte +0x2
001d9c  54                 push sp
001d9d  58                 pop ax
001d9e  3BC4               cmp ax,sp
001da0  7533               jnz 0x1dd5
001da2  CD11               int 0x11
001da4  250200             and ax,0x2
001da7  7464               jz 0x1e0d
001da9  33C0               xor ax,ax
001dab  E6F0               out 0xf0,al
001dad  DBE3               fninit
001daf  9BD9E8             wait fld1
001db2  9BD9EE             wait fldz
001db5  9BDEF9             wait fdivp st1
001db8  9BD9C0             wait fld st0
001dbb  9BD9E0             wait fchs
001dbe  9BDED9             wait fcompp
001dc1  9BDD7EFE           fstsw [bp-0x2]
001dc5  8B46FE             mov ax,[bp-0x2]
001dc8  9E                 sahf
001dc9  7505               jnz 0x1dd0
001dcb  B80200             mov ax,0x2
001dce  EB3D               jmp short 0x1e0d
001dd0  B80300             mov ax,0x3
001dd3  EB38               jmp short 0x1e0d
001dd5  33C0               xor ax,ax
001dd7  E6F0               out 0xf0,al
001dd9  DBE3               fninit
001ddb  C746FE0000         mov word [bp-0x2],0x0
001de0  D97EFE             fnstcw [bp-0x2]
001de3  B91400             mov cx,0x14
001de6  E2FE               loop 0x1de6
001de8  8B46FE             mov ax,[bp-0x2]
001deb  253F0F             and ax,0xf3f
001dee  3D3F03             cmp ax,0x33f
001df1  B80000             mov ax,0x0
001df4  7517               jnz 0x1e0d
001df6  C746FEFFFF         mov word [bp-0x2],0xffff
001dfb  DD7EFE             fnstsw [bp-0x2]
001dfe  B91400             mov cx,0x14
001e01  E2FE               loop 0x1e01
001e03  F746FEBFB8         test word [bp-0x2],0xb8bf
001e08  7503               jnz 0x1e0d
001e0a  B80100             mov ax,0x1
001e0d  8BE5               mov sp,bp
001e0f  5D                 pop bp
001e10  C3                 ret
001e11  0000               add [bx+si],al
001e13  0000               add [bx+si],al
001e15  0000               add [bx+si],al
001e17  0000               add [bx+si],al
001e19  0000               add [bx+si],al
001e1b  0000               add [bx+si],al
001e1d  0000               add [bx+si],al
001e1f  0000               add [bx+si],al
001e21  0000               add [bx+si],al
001e23  0000               add [bx+si],al
001e25  0000               add [bx+si],al
001e27  0000               add [bx+si],al
001e29  0000               add [bx+si],al
001e2b  0000               add [bx+si],al
001e2d  0000               add [bx+si],al
001e2f  0000               add [bx+si],al
001e31  0000               add [bx+si],al
001e33  0000               add [bx+si],al
001e35  0000               add [bx+si],al
001e37  0000               add [bx+si],al
001e39  0000               add [bx+si],al
001e3b  0000               add [bx+si],al
001e3d  0000               add [bx+si],al
001e3f  0000               add [bx+si],al
001e41  50                 push ax
001e42  32C0               xor al,al
001e44  E6F0               out 0xf0,al
001e46  B020               mov al,0x20
001e48  E6A0               out 0xa0,al
001e4a  E620               out 0x20,al
001e4c  58                 pop ax
001e4d  CD02               int 0x2
001e4f  CF                 iret
001e50  57                 push di
001e51  06                 push es
001e52  9A6C210000         call 0x0:0x216c
001e57  B83435             mov ax,0x3534
001e5a  B90B00             mov cx,0xb
001e5d  BF111E             mov di,0x1e11
001e60  CD21               int 0x21
001e62  2E891D             mov [cs:di],bx
001e65  2E8C4502           mov [cs:di+0x2],es
001e69  83C704             add di,byte +0x4
001e6c  40                 inc ax
001e6d  E2F1               loop 0x1e60
001e6f  B87535             mov ax,0x3575
001e72  CD21               int 0x21
001e74  2E891D             mov [cs:di],bx
001e77  2E8C4502           mov [cs:di+0x2],es
001e7b  07                 pop es
001e7c  5F                 pop di
001e7d  833E8100FF         cmp word [0x81],byte -0x1
001e82  7506               jnz 0x1e8a
001e84  E80FFF             call 0x1d96
001e87  A38100             mov [0x81],ax
001e8a  1E                 push ds
001e8b  55                 push bp
001e8c  8BEC               mov bp,sp
001e8e  83EC08             sub sp,byte +0x8
001e91  B83427             mov ax,0x2734
001e94  8ED8               mov ds,ax
001e96  8BD8               mov bx,ax
001e98  833E810000         cmp word [0x81],byte +0x0
001e9d  C746FCEA02         mov word [bp-0x4],0x2ea
001ea2  C746FE5323         mov word [bp-0x2],0x2353
001ea7  C746F86A03         mov word [bp-0x8],0x36a
001eac  C746FA5323         mov word [bp-0x6],0x2353
001eb1  7514               jnz 0x1ec7
001eb3  C746FCE020         mov word [bp-0x4],0x20e0
001eb8  C746FEF020         mov word [bp-0x2],0x20f0
001ebd  C746F8B01D         mov word [bp-0x8],0x1db0
001ec2  C746FAF020         mov word [bp-0x6],0x20f0
001ec7  B83425             mov ax,0x2534
001eca  B90A00             mov cx,0xa
001ecd  C556FC             lds dx,[bp-0x4]
001ed0  CD21               int 0x21
001ed2  40                 inc ax
001ed3  E2FB               loop 0x1ed0
001ed5  B83E25             mov ax,0x253e
001ed8  C556F8             lds dx,[bp-0x8]
001edb  CD21               int 0x21
001edd  8EDB               mov ds,bx
001edf  833E810000         cmp word [0x81],byte +0x0
001ee4  7419               jz 0x1eff
001ee6  A17D00             mov ax,[0x7d]
001ee9  86E0               xchg ah,al
001eeb  3D1003             cmp ax,0x310
001eee  7C0F               jl 0x1eff
001ef0  3D000A             cmp ax,0xa00
001ef3  7D0A               jnl 0x1eff
001ef5  B87525             mov ax,0x2575
001ef8  0E                 push cs
001ef9  1F                 pop ds
001efa  BA411E             mov dx,0x1e41
001efd  CD21               int 0x21
001eff  CD37               int 0x37
001f01  E3C7               jcxz 0x1eca
001f03  46                 inc si
001f04  FE                 db 0xfe
001f05  3013               xor [bp+di],dl
001f07  CD35               int 0x35
001f09  6E                 outsb
001f0a  FE8BE55D           dec byte [bp+di+0x5de5]
001f0e  1F                 pop ds
001f0f  CB                 retf
001f10  9A87210000         call 0x0:0x2187
001f15  1E                 push ds
001f16  B83425             mov ax,0x2534
001f19  BB111E             mov bx,0x1e11
001f1c  B90B00             mov cx,0xb
001f1f  2EC517             lds dx,[cs:bx]
001f22  CD21               int 0x21
001f24  83C304             add bx,byte +0x4
001f27  40                 inc ax
001f28  E2F5               loop 0x1f1f
001f2a  B87525             mov ax,0x2575
001f2d  2EC517             lds dx,[cs:bx]
001f30  CD21               int 0x21
001f32  1F                 pop ds
001f33  CB                 retf
001f34  E8A901             call 0x20e0
001f37  FB                 sti
001f38  51                 push cx
001f39  06                 push es
001f3a  53                 push bx
001f3b  BB604A             mov bx,0x4a60
001f3e  8B4C0A             mov cx,[si+0xa]
001f41  894F06             mov [bx+0x6],cx
001f44  8B4C0C             mov cx,[si+0xc]
001f47  894F08             mov [bx+0x8],cx
001f4a  8B4C06             mov cx,[si+0x6]
001f4d  894F0A             mov [bx+0xa],cx
001f50  8B4C08             mov cx,[si+0x8]
001f53  894F0C             mov [bx+0xc],cx
001f56  81670C00F0         and word [bx+0xc],0xf000
001f5b  80E507             and ch,0x7
001f5e  80CDD8             or ch,0xd8
001f61  894F04             mov [bx+0x4],cx
001f64  C747020100         mov word [bx+0x2],0x1
001f69  8B4C08             mov cx,[si+0x8]
001f6c  80E507             and ch,0x7
001f6f  8BD9               mov bx,cx
001f71  80E3C0             and bl,0xc0
001f74  80FBC0             cmp bl,0xc0
001f77  7403               jz 0x1f7c
001f79  80E138             and cl,0x38
001f7c  833E810000         cmp word [0x81],byte +0x0
001f81  741D               jz 0x1fa0
001f83  A805               test al,0x5
001f85  7405               jz 0x1f8c
001f87  E87001             call 0x20fa
001f8a  EB14               jmp short 0x1fa0
001f8c  A802               test al,0x2
001f8e  7405               jz 0x1f95
001f90  E84000             call 0x1fd3
001f93  EB32               jmp short 0x1fc7
001f95  A818               test al,0x18
001f97  7407               jz 0x1fa0
001f99  50                 push ax
001f9a  E88501             call 0x2122
001f9d  58                 pop ax
001f9e  EB00               jmp short 0x1fa0
001fa0  253D00             and ax,0x3d
001fa3  7422               jz 0x1fc7
001fa5  52                 push dx
001fa6  33D2               xor dx,dx
001fa8  8BD8               mov bx,ax
001faa  42                 inc dx
001fab  D1EB               shr bx,1
001fad  73FB               jnc 0x1faa
001faf  8916604A           mov [0x4a60],dx
001fb3  C706624A0100       mov word [0x4a62],0x1
001fb9  1E                 push ds
001fba  BE604A             mov si,0x4a60
001fbd  56                 push si
001fbe  9A07009423         call 0x2394:0x7
001fc3  83C404             add sp,byte +0x4
001fc6  5A                 pop dx
001fc7  5B                 pop bx
001fc8  07                 pop es
001fc9  59                 pop cx
001fca  5E                 pop si
001fcb  58                 pop ax
001fcc  1F                 pop ds
001fcd  0E                 push cs
001fce  E80100             call 0x1fd2
001fd1  90                 nop
001fd2  CF                 iret
001fd3  833E810003         cmp word [0x81],byte +0x3
001fd8  7D72               jnl 0x204c
001fda  E8EC00             call 0x20c9
001fdd  8BC1               mov ax,cx
001fdf  24F8               and al,0xf8
001fe1  81F90001           cmp cx,0x100
001fe5  7465               jz 0x204c
001fe7  81F90005           cmp cx,0x500
001feb  745F               jz 0x204c
001fed  81F92803           cmp cx,0x328
001ff1  7459               jz 0x204c
001ff3  3DC001             cmp ax,0x1c0
001ff6  7454               jz 0x204c
001ff8  3DE401             cmp ax,0x1e4
001ffb  744F               jz 0x204c
001ffd  3D1000             cmp ax,0x10
002000  744A               jz 0x204c
002002  3D1800             cmp ax,0x18
002005  7445               jz 0x204c
002007  3D1004             cmp ax,0x410
00200a  7440               jz 0x204c
00200c  3D1804             cmp ax,0x418
00200f  743B               jz 0x204c
002011  3DD000             cmp ax,0xd0
002014  7436               jz 0x204c
002016  3DD800             cmp ax,0xd8
002019  7431               jz 0x204c
00201b  3DD906             cmp ax,0x6d9
00201e  742C               jz 0x204c
002020  3D1006             cmp ax,0x610
002023  7427               jz 0x204c
002025  3D1806             cmp ax,0x618
002028  7422               jz 0x204c
00202a  3D1002             cmp ax,0x210
00202d  741D               jz 0x204c
00202f  3D1802             cmp ax,0x218
002032  7418               jz 0x204c
002034  C45C0A             les bx,[si+0xa]
002037  3D3000             cmp ax,0x30
00203a  7511               jnz 0x204d
00203c  E8F500             call 0x2134
00203f  CD3C               int 0x3c
002041  D907               fld dword [bx]
002043  E82600             call 0x206c
002046  CD3A               int 0x3a
002048  F9                 stc
002049  E8FD00             call 0x2149
00204c  C3                 ret
00204d  3D3004             cmp ax,0x430
002050  7513               jnz 0x2065
002052  E8DF00             call 0x2134
002055  50                 push ax
002056  CD3C               int 0x3c
002058  DD07               fld qword [bx]
00205a  E80F00             call 0x206c
00205d  CD3A               int 0x3a
00205f  F9                 stc
002060  58                 pop ax
002061  E8E500             call 0x2149
002064  C3                 ret
002065  E89200             call 0x20fa
002068  E85E00             call 0x20c9
00206b  C3                 ret
00206c  CD35               int 0x35
00206e  E5CD               in ax,0xcd
002070  393E544A           cmp [0x4a54],di
002074  CD3D               int 0x3d
002076  A1544A             mov ax,[0x4a54]
002079  250047             and ax,0x4700
00207c  A90040             test ax,0x4000
00207f  7406               jz 0x2087
002081  A90001             test ax,0x100
002084  7401               jz 0x2087
002086  C3                 ret
002087  A90045             test ax,0x4500
00208a  740D               jz 0x2099
00208c  A90040             test ax,0x4000
00208f  7501               jnz 0x2092
002091  C3                 ret
002092  CD39               int 0x39
002094  D8CD               fmul st5
002096  35EEC3             xor ax,0xc3ee
002099  CD37               int 0x37
00209b  3E56               ds push si
00209d  4A                 dec dx
00209e  52                 push dx
00209f  CD3B               int 0x3b
0020a1  2E56               cs push si
0020a3  4A                 dec dx
0020a4  A15E4A             mov ax,[0x4a5e]
0020a7  8BD0               mov dx,ax
0020a9  81E20080           and dx,0x8000
0020ad  CD37               int 0x37
0020af  3E56               ds push si
0020b1  4A                 dec dx
0020b2  33C2               xor ax,dx
0020b4  CD3D               int 0x3d
0020b6  03065E4A           add ax,[0x4a5e]
0020ba  2D3E40             sub ax,0x403e
0020bd  33C2               xor ax,dx
0020bf  A35E4A             mov [0x4a5e],ax
0020c2  CD37               int 0x37
0020c4  2E56               cs push si
0020c6  4A                 dec dx
0020c7  5A                 pop dx
0020c8  C3                 ret
0020c9  51                 push cx
0020ca  50                 push ax
0020cb  B90800             mov cx,0x8
0020ce  E89BFF             call 0x206c
0020d1  833E810000         cmp word [0x81],byte +0x0
0020d6  7405               jz 0x20dd
0020d8  CD35               int 0x35
0020da  F7E2               mul dx
0020dc  F1                 int1
0020dd  58                 pop ax
0020de  59                 pop cx
0020df  C3                 ret
0020e0  CD37               int 0x37
0020e2  E250               loop 0x2134
0020e4  8A04               mov al,[si]
0020e6  8A6402             mov ah,[si+0x2]
0020e9  0C40               or al,0x40
0020eb  22E0               and ah,al
0020ed  80E47F             and ah,0x7f
0020f0  886402             mov [si+0x2],ah
0020f3  CD35               int 0x35
0020f5  2458               and al,0x58
0020f7  CD3D               int 0x3d
0020f9  C3                 ret
0020fa  80FBC0             cmp bl,0xc0
0020fd  7403               jz 0x2102
0020ff  80C907             or cl,0x7
002102  80CDD8             or ch,0xd8
002105  86E9               xchg ch,cl
002107  890EC04A           mov [0x4ac0],cx
00210b  E8BBFF             call 0x20c9
00210e  E82300             call 0x2134
002111  1E                 push ds
002112  C55C0A             lds bx,[si+0xa]
002115  9ABF4A3427         call 0x2734:0x4abf
00211a  1F                 pop ds
00211b  E82B00             call 0x2149
00211e  E8A8FF             call 0x20c9
002121  C3                 ret
002122  8BC1               mov ax,cx
002124  25F8FF             and ax,0xfff8
002127  25D001             and ax,0x1d0
00212a  3D1001             cmp ax,0x110
00212d  7401               jz 0x2130
00212f  C3                 ret
002130  E8C7FF             call 0x20fa
002133  C3                 ret
002134  CD35               int 0x35
002136  3E54               ds push sp
002138  4A                 dec dx
002139  CD3D               int 0x3d
00213b  A1544A             mov ax,[0x4a54]
00213e  830E544A3F         or word [0x4a54],byte +0x3f
002143  CD35               int 0x35
002145  2E54               cs push sp
002147  4A                 dec dx
002148  C3                 ret
002149  51                 push cx
00214a  CD35               int 0x35
00214c  34CD               xor al,0xcd
00214e  37                 aaa
00214f  E289               loop 0x20da
002151  048A               add al,0x8a
002153  64028BC8F6         add cl,[fs:bp+di-0x938]
002158  D122               shl word [bp+si],1
00215a  E980E5             jmp 0x6dd
00215d  3F                 aas
00215e  2AE5               sub ah,ch
002160  886402             mov [si+0x2],ah
002163  CD35               int 0x35
002165  248A               and al,0x8a
002167  C52A               lds bp,[bp+si]
002169  E459               in al,0x59
00216b  C3                 ret
00216c  B80235             mov ax,0x3502
00216f  CD21               int 0x21
002171  8C06444A           mov [0x4a44],es
002175  891E424A           mov [0x4a42],bx
002179  8C0EB04A           mov [0x4ab0],cs
00217d  BA6E4A             mov dx,0x4a6e
002180  B80225             mov ax,0x2502
002183  CD21               int 0x21
002185  F8                 clc
002186  CB                 retf
002187  1E                 push ds
002188  C516424A           lds dx,[0x4a42]
00218c  B80225             mov ax,0x2502
00218f  CD21               int 0x21
002191  F8                 clc
002192  1F                 pop ds
002193  CB                 retf
002194  55                 push bp
002195  8BEC               mov bp,sp
002197  83EC0C             sub sp,byte +0xc
00219a  CD35               int 0x35
00219c  7EF4               jng 0x2192
00219e  CD3D               int 0x3d
0021a0  8B46F4             mov ax,[bp-0xc]
0021a3  0D000C             or ax,0xc00
0021a6  8946F6             mov [bp-0xa],ax
0021a9  CD35               int 0x35
0021ab  6E                 outsb
0021ac  F6                 db 0xf6
0021ad  CD3B               int 0x3b
0021af  7EF8               jng 0x21a9
0021b1  CD35               int 0x35
0021b3  6E                 outsb
0021b4  F4                 hlt
0021b5  8B56FA             mov dx,[bp-0x6]
0021b8  8B46F8             mov ax,[bp-0x8]
0021bb  8BE5               mov sp,bp
0021bd  5D                 pop bp
0021be  CB                 retf
0021bf  0000               add [bx+si],al
0021c1  0000               add [bx+si],al
0021c3  0000               add [bx+si],al
0021c5  0000               add [bx+si],al
0021c7  2E8F06BF21         pop word [cs:0x21bf]
0021cc  2E8F06C121         pop word [cs:0x21c1]
0021d1  2E8C1EC321         mov [cs:0x21c3],ds
0021d6  FC                 cld
0021d7  8E067B00           mov es,[0x7b]
0021db  BE8000             mov si,0x80
0021de  32E4               xor ah,ah
0021e0  26AC               es lodsb
0021e2  40                 inc ax
0021e3  8CC5               mov bp,es
0021e5  87D6               xchg dx,si
0021e7  93                 xchg ax,bx
0021e8  8B367500           mov si,[0x75]
0021ec  83C602             add si,byte +0x2
0021ef  B90100             mov cx,0x1
0021f2  803E7D0003         cmp byte [0x7d],0x3
0021f7  7211               jc 0x220a
0021f9  8E067700           mov es,[0x77]
0021fd  8BFE               mov di,si
0021ff  B17F               mov cl,0x7f
002201  32C0               xor al,al
002203  F2AE               repne scasb
002205  E376               jcxz 0x227d
002207  80F17F             xor cl,0x7f
00220a  83EC02             sub sp,byte +0x2
00220d  B80100             mov ax,0x1
002210  03C3               add ax,bx
002212  03C1               add ax,cx
002214  25FEFF             and ax,0xfffe
002217  8BFC               mov di,sp
002219  2BF8               sub di,ax
00221b  7260               jc 0x227d
00221d  8BE7               mov sp,di
00221f  8CC0               mov ax,es
002221  8ED8               mov ds,ax
002223  8CD0               mov ax,ss
002225  8EC0               mov es,ax
002227  51                 push cx
002228  49                 dec cx
002229  F3A4               rep movsb
00222b  32C0               xor al,al
00222d  AA                 stosb
00222e  8EDD               mov ds,bp
002230  87F2               xchg si,dx
002232  87D9               xchg bx,cx
002234  8BC3               mov ax,bx
002236  8BD0               mov dx,ax
002238  43                 inc bx
002239  E81900             call 0x2255
00223c  7707               ja 0x2245
00223e  7242               jc 0x2282
002240  E81200             call 0x2255
002243  77F9               ja 0x223e
002245  3C20               cmp al,0x20
002247  7408               jz 0x2251
002249  3C0D               cmp al,0xd
00224b  7404               jz 0x2251
00224d  3C09               cmp al,0x9
00224f  75E8               jnz 0x2239
002251  32C0               xor al,al
002253  EBE4               jmp short 0x2239
002255  0BC0               or ax,ax
002257  7407               jz 0x2260
002259  42                 inc dx
00225a  AA                 stosb
00225b  0AC0               or al,al
00225d  7501               jnz 0x2260
00225f  43                 inc bx
002260  86E0               xchg ah,al
002262  32C0               xor al,al
002264  F9                 stc
002265  E315               jcxz 0x227c
002267  AC                 lodsb
002268  49                 dec cx
002269  2C22               sub al,0x22
00226b  740F               jz 0x227c
00226d  0422               add al,0x22
00226f  3C5C               cmp al,0x5c
002271  7507               jnz 0x227a
002273  803C22             cmp byte [si],0x22
002276  7502               jnz 0x227a
002278  AC                 lodsb
002279  49                 dec cx
00227a  0BF6               or si,si
00227c  C3                 ret
00227d  EAAF010000         jmp 0x0:0x1af
002282  59                 pop cx
002283  03CA               add cx,dx
002285  2E8E1EC321         mov ds,[cs:0x21c3]
00228a  891E6B00           mov [0x6b],bx
00228e  43                 inc bx
00228f  03DB               add bx,bx
002291  03DB               add bx,bx
002293  8BF4               mov si,sp
002295  8BEC               mov bp,sp
002297  2BEB               sub bp,bx
002299  72E2               jc 0x227d
00229b  8BE5               mov sp,bp
00229d  892E6D00           mov [0x6d],bp
0022a1  8C166F00           mov [0x6f],ss
0022a5  E311               jcxz 0x22b8
0022a7  897600             mov [bp+0x0],si
0022aa  8C5602             mov [bp+0x2],ss
0022ad  83C504             add bp,byte +0x4
0022b0  36AC               ss lodsb
0022b2  0AC0               or al,al
0022b4  E0FA               loopne 0x22b0
0022b6  74ED               jz 0x22a5
0022b8  33C0               xor ax,ax
0022ba  894600             mov [bp+0x0],ax
0022bd  894602             mov [bp+0x2],ax
0022c0  2EFF2EBF21         jmp far [cs:0x21bf]
0022c5  8E067700           mov es,[0x77]
0022c9  33FF               xor di,di
0022cb  06                 push es
0022cc  FF367900           push word [0x79]
0022d0  9A02004524         call 0x2445:0x2
0022d5  83C402             add sp,byte +0x2
0022d8  8BD8               mov bx,ax
0022da  07                 pop es
0022db  A37100             mov [0x71],ax
0022de  89167300           mov [0x73],dx
0022e2  1E                 push ds
0022e3  8EDA               mov ds,dx
0022e5  0BC2               or ax,dx
0022e7  7505               jnz 0x22ee
0022e9  EAAF010000         jmp 0x0:0x1af
0022ee  33C0               xor ax,ax
0022f0  B9FFFF             mov cx,0xffff
0022f3  893F               mov [bx],di
0022f5  8C4702             mov [bx+0x2],es
0022f8  83C304             add bx,byte +0x4
0022fb  F2AE               repne scasb
0022fd  263805             cmp [es:di],al
002300  75F1               jnz 0x22f3
002302  8907               mov [bx],ax
002304  894702             mov [bx+0x2],ax
002307  1F                 pop ds
002308  CB                 retf
002309  8EC2               mov es,dx
00230b  93                 xchg ax,bx
00230c  268B5702           mov dx,[es:bx+0x2]
002310  53                 push bx
002311  268B1F             mov bx,[es:bx]
002314  0BC9               or cx,cx
002316  7D0D               jnl 0x2325
002318  F7D0               not ax
00231a  F7D1               not cx
00231c  050100             add ax,0x1
00231f  83D100             adc cx,byte +0x0
002322  EB42               jmp short 0x2366
002324  90                 nop
002325  03D8               add bx,ax
002327  7304               jnc 0x232d
002329  81C20010           add dx,0x1000
00232d  8AE1               mov ah,cl
00232f  B104               mov cl,0x4
002331  D2E4               shl ah,cl
002333  32C0               xor al,al
002335  03D0               add dx,ax
002337  8AEB               mov ch,bl
002339  D3EB               shr bx,cl
00233b  03D3               add dx,bx
00233d  8AC5               mov al,ch
00233f  250F00             and ax,0xf
002342  5B                 pop bx
002343  268907             mov [es:bx],ax
002346  26895702           mov [es:bx+0x2],dx
00234a  CB                 retf
00234b  8EC2               mov es,dx
00234d  93                 xchg ax,bx
00234e  268B5702           mov dx,[es:bx+0x2]
002352  53                 push bx
002353  268B1F             mov bx,[es:bx]
002356  0BC9               or cx,cx
002358  7D0C               jnl 0x2366
00235a  F7D0               not ax
00235c  F7D1               not cx
00235e  050100             add ax,0x1
002361  83D100             adc cx,byte +0x0
002364  EBBF               jmp short 0x2325
002366  2BD8               sub bx,ax
002368  7304               jnc 0x236e
00236a  81EA0010           sub dx,0x1000
00236e  8AE1               mov ah,cl
002370  B104               mov cl,0x4
002372  D2E4               shl ah,cl
002374  32C0               xor al,al
002376  2BD0               sub dx,ax
002378  8AEB               mov ch,bl
00237a  D3EB               shr bx,cl
00237c  03D3               add dx,bx
00237e  8AC5               mov al,ch
002380  250F00             and ax,0xf
002383  5B                 pop bx
002384  268907             mov [es:bx],ax
002387  26895702           mov [es:bx+0x2],dx
00238b  CB                 retf
00238c  0BC9               or cx,cx
00238e  7D0D               jnl 0x239d
002390  F7D3               not bx
002392  F7D1               not cx
002394  83C301             add bx,byte +0x1
002397  83D100             adc cx,byte +0x0
00239a  EB2D               jmp short 0x23c9
00239c  90                 nop
00239d  03C3               add ax,bx
00239f  7304               jnc 0x23a5
0023a1  81C20010           add dx,0x1000
0023a5  8AE9               mov ch,cl
0023a7  B104               mov cl,0x4
0023a9  D2E5               shl ch,cl
0023ab  02F5               add dh,ch
0023ad  8AE8               mov ch,al
0023af  D3E8               shr ax,cl
0023b1  03D0               add dx,ax
0023b3  8AC5               mov al,ch
0023b5  250F00             and ax,0xf
0023b8  CB                 retf
0023b9  0BC9               or cx,cx
0023bb  7D0C               jnl 0x23c9
0023bd  F7D3               not bx
0023bf  F7D1               not cx
0023c1  83C301             add bx,byte +0x1
0023c4  83D100             adc cx,byte +0x0
0023c7  EBD4               jmp short 0x239d
0023c9  2BC3               sub ax,bx
0023cb  7304               jnc 0x23d1
0023cd  81EA0010           sub dx,0x1000
0023d1  8AF9               mov bh,cl
0023d3  B104               mov cl,0x4
0023d5  D2E7               shl bh,cl
0023d7  32DB               xor bl,bl
0023d9  2BD3               sub dx,bx
0023db  8AE8               mov ch,al
0023dd  D3E8               shr ax,cl
0023df  03D0               add dx,ax
0023e1  8AC5               mov al,ch
0023e3  250F00             and ax,0xf
0023e6  CB                 retf
0023e7  51                 push cx
0023e8  8AE8               mov ch,al
0023ea  B104               mov cl,0x4
0023ec  D3E8               shr ax,cl
0023ee  03D0               add dx,ax
0023f0  8AC5               mov al,ch
0023f2  8AE3               mov ah,bl
0023f4  D3EB               shr bx,cl
0023f6  59                 pop cx
0023f7  03CB               add cx,bx
0023f9  8ADC               mov bl,ah
0023fb  250F00             and ax,0xf
0023fe  83E30F             and bx,byte +0xf
002401  3BD1               cmp dx,cx
002403  7502               jnz 0x2407
002405  3BC3               cmp ax,bx
002407  CB                 retf
002408  56                 push si
002409  96                 xchg ax,si
00240a  92                 xchg ax,dx
00240b  85C0               test ax,ax
00240d  7402               jz 0x2411
00240f  F7E3               mul bx
002411  91                 xchg ax,cx
002412  85C0               test ax,ax
002414  7404               jz 0x241a
002416  F7E6               mul si
002418  03C8               add cx,ax
00241a  96                 xchg ax,si
00241b  F7E3               mul bx
00241d  03D1               add dx,cx
00241f  5E                 pop si
002420  CB                 retf
002421  BAB04F             mov dx,0x4fb0
002424  EB03               jmp short 0x2429
002426  BAB54F             mov dx,0x4fb5
002429  B90500             mov cx,0x5
00242c  90                 nop
00242d  B440               mov ah,0x40
00242f  BB0200             mov bx,0x2
002432  CD21               int 0x21
002434  B92700             mov cx,0x27
002437  90                 nop
002438  BABA4F             mov dx,0x4fba
00243b  B440               mov ah,0x40
00243d  CD21               int 0x21
00243f  EAAF010000         jmp 0x0:0x1af
002444  FF2E2E57           jmp far [0x572e]
002448  55                 push bp
002449  8BEC               mov bp,sp
00244b  EB18               jmp short 0x2465
00244d  C45E04             les bx,[bp+0x4]
002450  FF4604             inc word [bp+0x4]
002453  268A07             mov al,[es:bx]
002456  C45E08             les bx,[bp+0x8]
002459  FF4608             inc word [bp+0x8]
00245c  263A07             cmp al,[es:bx]
00245f  7404               jz 0x2465
002461  33C0               xor ax,ax
002463  EB0E               jmp short 0x2473
002465  C45E04             les bx,[bp+0x4]
002468  26803F00           cmp byte [es:bx],0x0
00246c  75DF               jnz 0x244d
00246e  B80100             mov ax,0x1
002471  EB00               jmp short 0x2473
002473  5D                 pop bp
002474  C20800             ret 0x8
002477  B83011             mov ax,0x1130
00247a  B700               mov bh,0x0
00247c  B2FF               mov dl,0xff
00247e  9A8C240000         call 0x0:0x248c
002483  8AC2               mov al,dl
002485  FEC0               inc al
002487  B400               mov ah,0x0
002489  EB00               jmp short 0x248b
00248b  C3                 ret
00248c  56                 push si
00248d  57                 push di
00248e  892EA863           mov [0x63a8],bp
002492  CD10               int 0x10
002494  8B2EA863           mov bp,[0x63a8]
002498  5F                 pop di
002499  5E                 pop si
00249a  CB                 retf
00249b  B40F               mov ah,0xf
00249d  0E                 push cs
00249e  E8EBFF             call 0x248c
0024a1  50                 push ax
0024a2  9ABC240000         call 0x0:0x24bc
0024a7  59                 pop cx
0024a8  B408               mov ah,0x8
0024aa  B700               mov bh,0x0
0024ac  0E                 push cs
0024ad  E8DCFF             call 0x248c
0024b0  80E47F             and ah,0x7f
0024b3  88266150           mov [0x5061],ah
0024b7  88266050           mov [0x5060],ah
0024bb  CB                 retf
0024bc  55                 push bp
0024bd  8BEC               mov bp,sp
0024bf  8A4606             mov al,[bp+0x6]
0024c2  3C03               cmp al,0x3
0024c4  7606               jna 0x24cc
0024c6  3C07               cmp al,0x7
0024c8  7402               jz 0x24cc
0024ca  B003               mov al,0x3
0024cc  A26250             mov [0x5062],al
0024cf  B40F               mov ah,0xf
0024d1  0E                 push cs
0024d2  E8B7FF             call 0x248c
0024d5  3A066250           cmp al,[0x5062]
0024d9  7412               jz 0x24ed
0024db  A06250             mov al,[0x5062]
0024de  B400               mov ah,0x0
0024e0  0E                 push cs
0024e1  E8A8FF             call 0x248c
0024e4  B40F               mov ah,0xf
0024e6  0E                 push cs
0024e7  E8A2FF             call 0x248c
0024ea  A26250             mov [0x5062],al
0024ed  88266450           mov [0x5064],ah
0024f1  803E625003         cmp byte [0x5062],0x3
0024f6  760C               jna 0x2504
0024f8  803E625007         cmp byte [0x5062],0x7
0024fd  7405               jz 0x2504
0024ff  B80100             mov ax,0x1
002502  EB02               jmp short 0x2506
002504  33C0               xor ax,ax
002506  A26550             mov [0x5065],al
002509  C606635019         mov byte [0x5063],0x19
00250e  803E625007         cmp byte [0x5062],0x7
002513  7420               jz 0x2535
002515  BA00F0             mov dx,0xf000
002518  B8EAFF             mov ax,0xffea
00251b  52                 push dx
00251c  50                 push ax
00251d  1E                 push ds
00251e  B86D50             mov ax,0x506d
002521  50                 push ax
002522  E823FF             call 0x2448
002525  0BC0               or ax,ax
002527  750C               jnz 0x2535
002529  E84BFF             call 0x2477
00252c  0BC0               or ax,ax
00252e  7505               jnz 0x2535
002530  B80100             mov ax,0x1
002533  EB02               jmp short 0x2537
002535  33C0               xor ax,ax
002537  A26650             mov [0x5066],al
00253a  803E625007         cmp byte [0x5062],0x7
00253f  7505               jnz 0x2546
002541  B800B0             mov ax,0xb000
002544  EB03               jmp short 0x2549
002546  B800B8             mov ax,0xb800
002549  A36950             mov [0x5069],ax
00254c  C70667500000       mov word [0x5067],0x0
002552  B000               mov al,0x0
002554  A25D50             mov [0x505d],al
002557  A25C50             mov [0x505c],al
00255a  A06450             mov al,[0x5064]
00255d  04FF               add al,0xff
00255f  A25E50             mov [0x505e],al
002562  C6065F5018         mov byte [0x505f],0x18
002567  5D                 pop bp
002568  CB                 retf
002569  CB                 retf
00256a  55                 push bp
00256b  8BEC               mov bp,sp
00256d  FF7606             push word [bp+0x6]
002570  9A10003E24         call 0x243e:0x10
002575  59                 pop cx
002576  5D                 pop bp
002577  CB                 retf
002578  33C9               xor cx,cx
00257a  EB0D               jmp short 0x2589
00257c  B90100             mov cx,0x1
00257f  EB08               jmp short 0x2589
002581  B90200             mov cx,0x2
002584  EB03               jmp short 0x2589
002586  B90300             mov cx,0x3
002589  55                 push bp
00258a  56                 push si
00258b  57                 push di
00258c  8BEC               mov bp,sp
00258e  8BF9               mov di,cx
002590  8B460A             mov ax,[bp+0xa]
002593  8B560C             mov dx,[bp+0xc]
002596  8B5E0E             mov bx,[bp+0xe]
002599  8B4E10             mov cx,[bp+0x10]
00259c  0BC9               or cx,cx
00259e  7508               jnz 0x25a8
0025a0  0BD2               or dx,dx
0025a2  7469               jz 0x260d
0025a4  0BDB               or bx,bx
0025a6  7465               jz 0x260d
0025a8  F7C70100           test di,0x1
0025ac  751C               jnz 0x25ca
0025ae  0BD2               or dx,dx
0025b0  790A               jns 0x25bc
0025b2  F7DA               neg dx
0025b4  F7D8               neg ax
0025b6  83DA00             sbb dx,byte +0x0
0025b9  83CF0C             or di,byte +0xc
0025bc  0BC9               or cx,cx
0025be  790A               jns 0x25ca
0025c0  F7D9               neg cx
0025c2  F7DB               neg bx
0025c4  83D900             sbb cx,byte +0x0
0025c7  83F704             xor di,byte +0x4
0025ca  8BE9               mov bp,cx
0025cc  B92000             mov cx,0x20
0025cf  57                 push di
0025d0  33FF               xor di,di
0025d2  33F6               xor si,si
0025d4  D1E0               shl ax,1
0025d6  D1D2               rcl dx,1
0025d8  D1D6               rcl si,1
0025da  D1D7               rcl di,1
0025dc  3BFD               cmp di,bp
0025de  720B               jc 0x25eb
0025e0  7704               ja 0x25e6
0025e2  3BF3               cmp si,bx
0025e4  7205               jc 0x25eb
0025e6  2BF3               sub si,bx
0025e8  1BFD               sbb di,bp
0025ea  40                 inc ax
0025eb  E2E7               loop 0x25d4
0025ed  5B                 pop bx
0025ee  F7C30200           test bx,0x2
0025f2  7406               jz 0x25fa
0025f4  8BC6               mov ax,si
0025f6  8BD7               mov dx,di
0025f8  D1EB               shr bx,1
0025fa  F7C30400           test bx,0x4
0025fe  7407               jz 0x2607
002600  F7DA               neg dx
002602  F7D8               neg ax
002604  83DA00             sbb dx,byte +0x0
002607  5F                 pop di
002608  5E                 pop si
002609  5D                 pop bp
00260a  CA0800             retf 0x8
00260d  F7F3               div bx
00260f  F7C70200           test di,0x2
002613  7402               jz 0x2617
002615  8BC2               mov ax,dx
002617  33D2               xor dx,dx
002619  EBEC               jmp short 0x2607
00261b  57                 push di
00261c  8BF9               mov di,cx
00261e  8AEE               mov ch,dh
002620  B104               mov cl,0x4
002622  D3E2               shl dx,cl
002624  D2ED               shr ch,cl
002626  03D0               add dx,ax
002628  80D500             adc ch,0x0
00262b  8BC7               mov ax,di
00262d  D3E7               shl di,cl
00262f  D2EC               shr ah,cl
002631  03DF               add bx,di
002633  80D400             adc ah,0x0
002636  2BD3               sub dx,bx
002638  1AEC               sbb ch,ah
00263a  8AC5               mov al,ch
00263c  98                 cbw
00263d  92                 xchg ax,dx
00263e  5F                 pop di
00263f  CB                 retf
002640  55                 push bp
002641  8BEC               mov bp,sp
002643  56                 push si
002644  57                 push di
002645  1E                 push ds
002646  C57606             lds si,[bp+0x6]
002649  C47E0A             les di,[bp+0xa]
00264c  FC                 cld
00264d  D1E9               shr cx,1
00264f  F3A5               rep movsw
002651  13C9               adc cx,cx
002653  F3A4               rep movsb
002655  1F                 pop ds
002656  5F                 pop di
002657  5E                 pop si
002658  5D                 pop bp
002659  CA0800             retf 0x8
00265c  5B                 pop bx
00265d  07                 pop es
00265e  2BE1               sub sp,cx
002660  55                 push bp
002661  8BEC               mov bp,sp
002663  56                 push si
002664  57                 push di
002665  1E                 push ds
002666  8EDA               mov ds,dx
002668  8BF0               mov si,ax
00266a  8CC2               mov dx,es
00266c  8D7E02             lea di,[bp+0x2]
00266f  8CD0               mov ax,ss
002671  8EC0               mov es,ax
002673  FC                 cld
002674  D1E9               shr cx,1
002676  F3A5               rep movsw
002678  13C9               adc cx,cx
00267a  F3A4               rep movsb
00267c  1F                 pop ds
00267d  5F                 pop di
00267e  5E                 pop si
00267f  5D                 pop bp
002680  52                 push dx
002681  53                 push bx
002682  CB                 retf
002683  55                 push bp
002684  8BEC               mov bp,sp
002686  56                 push si
002687  57                 push di
002688  8B7E04             mov di,[bp+0x4]
00268b  BE3054             mov si,0x5430
00268e  C606305400         mov byte [0x5430],0x0
002693  4E                 dec si
002694  8BC7               mov ax,di
002696  BB0A00             mov bx,0xa
002699  33D2               xor dx,dx
00269b  F7F3               div bx
00269d  80C230             add dl,0x30
0026a0  8814               mov [si],dl
0026a2  8BC7               mov ax,di
0026a4  33D2               xor dx,dx
0026a6  F7F3               div bx
0026a8  8BF8               mov di,ax
0026aa  0BFF               or di,di
0026ac  75E5               jnz 0x2693
0026ae  8BC6               mov ax,si
0026b0  5F                 pop di
0026b1  5E                 pop si
0026b2  5D                 pop bp
0026b3  C20200             ret 0x2
0026b6  55                 push bp
0026b7  8BEC               mov bp,sp
0026b9  56                 push si
0026ba  57                 push di
0026bb  1E                 push ds
0026bc  C57604             lds si,[bp+0x4]
0026bf  C47E08             les di,[bp+0x8]
0026c2  AC                 lodsb
0026c3  AA                 stosb
0026c4  22C0               and al,al
0026c6  75FA               jnz 0x26c2
0026c8  1F                 pop ds
0026c9  8B560A             mov dx,[bp+0xa]
0026cc  8B4608             mov ax,[bp+0x8]
0026cf  5F                 pop di
0026d0  5E                 pop si
0026d1  5D                 pop bp
0026d2  C20800             ret 0x8
0026d5  55                 push bp
0026d6  8BEC               mov bp,sp
0026d8  56                 push si
0026d9  57                 push di
0026da  1E                 push ds
0026db  FC                 cld
0026dc  C5760A             lds si,[bp+0xa]
0026df  C47E06             les di,[bp+0x6]
0026e2  8B4E04             mov cx,[bp+0x4]
0026e5  F3A6               repe cmpsb
0026e7  8A44FF             mov al,[si-0x1]
0026ea  262A45FF           sub al,[es:di-0x1]
0026ee  98                 cbw
0026ef  1F                 pop ds
0026f0  5F                 pop di
0026f1  5E                 pop si
0026f2  5D                 pop bp
0026f3  C20A00             ret 0xa
0026f6  55                 push bp
0026f7  8BEC               mov bp,sp
0026f9  56                 push si
0026fa  C47604             les si,[bp+0x4]
0026fd  268A04             mov al,[es:si]
002700  0AC0               or al,al
002702  7410               jz 0x2714
002704  3C61               cmp al,0x61
002706  7209               jc 0x2711
002708  3C7A               cmp al,0x7a
00270a  7F05               jg 0x2711
00270c  245F               and al,0x5f
00270e  268804             mov [es:si],al
002711  46                 inc si
002712  EBE9               jmp short 0x26fd
002714  5E                 pop si
002715  5D                 pop bp
002716  C20400             ret 0x4
002719  55                 push bp
00271a  8BEC               mov bp,sp
00271c  56                 push si
00271d  57                 push di
00271e  C47E04             les di,[bp+0x4]
002721  B9FFFF             mov cx,0xffff
002724  32C0               xor al,al
002726  FC                 cld
002727  F2AE               repne scasb
002729  4F                 dec di
00272a  8BC7               mov ax,di
00272c  8CC2               mov dx,es
00272e  5F                 pop di
00272f  5E                 pop si
002730  5D                 pop bp
002731  C20400             ret 0x4
002734  55                 push bp
002735  8BEC               mov bp,sp
002737  56                 push si
002738  57                 push di
002739  1E                 push ds
00273a  C47E0C             les di,[bp+0xc]
00273d  C57608             lds si,[bp+0x8]
002740  8CD8               mov ax,ds
002742  0BC6               or ax,si
002744  7407               jz 0x274d
002746  AC                 lodsb
002747  AA                 stosb
002748  22C0               and al,al
00274a  75FA               jnz 0x2746
00274c  4F                 dec di
00274d  C57604             lds si,[bp+0x4]
002750  AC                 lodsb
002751  AA                 stosb
002752  22C0               and al,al
002754  75FA               jnz 0x2750
002756  4F                 dec di
002757  1F                 pop ds
002758  8BC7               mov ax,di
00275a  8CC2               mov dx,es
00275c  5F                 pop di
00275d  5E                 pop si
00275e  5D                 pop bp
00275f  C20C00             ret 0xc
002762  55                 push bp
002763  8BEC               mov bp,sp
002765  1E                 push ds
002766  C55604             lds dx,[bp+0x4]
002769  B409               mov ah,0x9
00276b  CD21               int 0x21
00276d  1F                 pop ds
00276e  5D                 pop bp
00276f  C20400             ret 0x4
002772  8B1E3154           mov bx,[0x5431]
002776  B43E               mov ah,0x3e
002778  CD21               int 0x21
00277a  C3                 ret
00277b  55                 push bp
00277c  8BEC               mov bp,sp
00277e  56                 push si
00277f  57                 push di
002780  1E                 push ds
002781  C5560A             lds dx,[bp+0xa]
002784  B8003D             mov ax,0x3d00
002787  CD21               int 0x21
002789  1F                 pop ds
00278a  7305               jnc 0x2791
00278c  B8FDFF             mov ax,0xfffd
00278f  EB2B               jmp short 0x27bc
002791  A33154             mov [0x5431],ax
002794  8BD8               mov bx,ax
002796  33C9               xor cx,cx
002798  33D2               xor dx,dx
00279a  B80242             mov ax,0x4202
00279d  CD21               int 0x21
00279f  720D               jc 0x27ae
0027a1  23C0               and ax,ax
0027a3  7409               jz 0x27ae
0027a5  23D2               and dx,dx
0027a7  7505               jnz 0x27ae
0027a9  3DFF7F             cmp ax,0x7fff
0027ac  7608               jna 0x27b6
0027ae  E8C1FF             call 0x2772
0027b1  8B4604             mov ax,[bp+0x4]
0027b4  EB06               jmp short 0x27bc
0027b6  C47E06             les di,[bp+0x6]
0027b9  AB                 stosw
0027ba  33C0               xor ax,ax
0027bc  5F                 pop di
0027bd  5E                 pop si
0027be  5D                 pop bp
0027bf  C20A00             ret 0xa
0027c2  55                 push bp
0027c3  8BEC               mov bp,sp
0027c5  8B1E3154           mov bx,[0x5431]
0027c9  33C9               xor cx,cx
0027cb  8B560A             mov dx,[bp+0xa]
0027ce  B80042             mov ax,0x4200
0027d1  CD21               int 0x21
0027d3  7216               jc 0x27eb
0027d5  1E                 push ds
0027d6  8B1E3154           mov bx,[0x5431]
0027da  8B4E08             mov cx,[bp+0x8]
0027dd  C55604             lds dx,[bp+0x4]
0027e0  B43F               mov ah,0x3f
0027e2  CD21               int 0x21
0027e4  1F                 pop ds
0027e5  7204               jc 0x27eb
0027e7  33C0               xor ax,ax
0027e9  EB0C               jmp short 0x27f7
0027eb  E884FF             call 0x2772
0027ee  C706D452F4FF       mov word [0x52d4],0xfff4
0027f4  B80100             mov ax,0x1
0027f7  5D                 pop bp
0027f8  C20800             ret 0x8
0027fb  55                 push bp
0027fc  8BEC               mov bp,sp
0027fe  56                 push si
0027ff  57                 push di
002800  56                 push si
002801  57                 push di
002802  1E                 push ds
002803  C57608             lds si,[bp+0x8]
002806  C47E04             les di,[bp+0x4]
002809  8B4E0C             mov cx,[bp+0xc]
00280c  FC                 cld
00280d  F3A4               rep movsb
00280f  1F                 pop ds
002810  5F                 pop di
002811  5E                 pop si
002812  5F                 pop di
002813  5E                 pop si
002814  5D                 pop bp
002815  C3                 ret
002816  55                 push bp
002817  8BEC               mov bp,sp
002819  83EC08             sub sp,byte +0x8
00281c  1E                 push ds
00281d  B83427             mov ax,0x2734
002820  8ED8               mov ds,ax
002822  C746FE0000         mov word [bp-0x2],0x0
002827  C746FC0000         mov word [bp-0x4],0x0
00282c  8B4606             mov ax,[bp+0x6]
00282f  2DEEFF             sub ax,0xffee
002832  3D1200             cmp ax,0x12
002835  7603               jna 0x283a
002837  E9FA00             jmp 0x2934
00283a  8BD8               mov bx,ax
00283c  D1E3               shl bx,1
00283e  2EFFA74328         jmp [cs:bx+0x2843]
002843  2A29               sub ch,[bx+di]
002845  2029               and [bx+di],ch
002847  16                 push ss
002848  2934               sub [si],si
00284a  290C               sub [si],cx
00284c  29FA               sub dx,di
00284e  28F0               sub al,dh
002850  28E6               sub dh,ah
002852  28DC               sub ah,bl
002854  28D2               sub dl,dl
002856  28C8               sub al,cl
002858  28BD28B2           sub [di-0x4dd8],bh
00285c  28A72894           sub [bx-0x6bd8],ah
002860  288A287F           sub [bp+si+0x7f28],cl
002864  287428             sub [si+0x28],dh
002867  69288C5E           imul bp,[bx+si],word 0x5e8c
00286b  FA                 cli
00286c  C746F8C754         mov word [bp-0x8],0x54c7
002871  E9D800             jmp 0x294c
002874  8C5EFA             mov [bp-0x6],ds
002877  C746F8D054         mov word [bp-0x8],0x54d0
00287c  E9CD00             jmp 0x294c
00287f  8C5EFA             mov [bp-0x6],ds
002882  C746F8ED54         mov word [bp-0x8],0x54ed
002887  E9C200             jmp 0x294c
00288a  8C5EFA             mov [bp-0x6],ds
00288d  C746F80C55         mov word [bp-0x8],0x550c
002892  EB08               jmp short 0x289c
002894  8C5EFA             mov [bp-0x6],ds
002897  C746F82B55         mov word [bp-0x8],0x552b
00289c  8C5EFE             mov [bp-0x2],ds
00289f  C746FCC950         mov word [bp-0x4],0x50c9
0028a4  E9A500             jmp 0x294c
0028a7  8C5EFA             mov [bp-0x6],ds
0028aa  C746F84855         mov word [bp-0x8],0x5548
0028af  E99A00             jmp 0x294c
0028b2  8C5EFA             mov [bp-0x6],ds
0028b5  C746F86955         mov word [bp-0x8],0x5569
0028ba  E98F00             jmp 0x294c
0028bd  8C5EFA             mov [bp-0x6],ds
0028c0  C746F88455         mov word [bp-0x8],0x5584
0028c5  E98400             jmp 0x294c
0028c8  8C5EFA             mov [bp-0x6],ds
0028cb  C746F8A055         mov word [bp-0x8],0x55a0
0028d0  EB30               jmp short 0x2902
0028d2  8C5EFA             mov [bp-0x6],ds
0028d5  C746F8B655         mov word [bp-0x8],0x55b6
0028da  EB70               jmp short 0x294c
0028dc  8C5EFA             mov [bp-0x6],ds
0028df  C746F8D555         mov word [bp-0x8],0x55d5
0028e4  EB66               jmp short 0x294c
0028e6  8C5EFA             mov [bp-0x6],ds
0028e9  C746F8FF55         mov word [bp-0x8],0x55ff
0028ee  EB5C               jmp short 0x294c
0028f0  8C5EFA             mov [bp-0x6],ds
0028f3  C746F80E56         mov word [bp-0x8],0x560e
0028f8  EB52               jmp short 0x294c
0028fa  8C5EFA             mov [bp-0x6],ds
0028fd  C746F82156         mov word [bp-0x8],0x5621
002902  8C5EFE             mov [bp-0x2],ds
002905  C746FCC050         mov word [bp-0x4],0x50c0
00290a  EB40               jmp short 0x294c
00290c  8C5EFA             mov [bp-0x6],ds
00290f  C746F83556         mov word [bp-0x8],0x5635
002914  EB36               jmp short 0x294c
002916  8C5EFA             mov [bp-0x6],ds
002919  C746F84956         mov word [bp-0x8],0x5649
00291e  EB2C               jmp short 0x294c
002920  8C5EFA             mov [bp-0x6],ds
002923  C746F86456         mov word [bp-0x8],0x5664
002928  EB22               jmp short 0x294c
00292a  8C5EFA             mov [bp-0x6],ds
00292d  C746F87E56         mov word [bp-0x8],0x567e
002932  EB18               jmp short 0x294c
002934  8C5EFA             mov [bp-0x6],ds
002937  C746F89A56         mov word [bp-0x8],0x569a
00293c  FF7606             push word [bp+0x6]
00293f  E841FD             call 0x2683
002942  8BD8               mov bx,ax
002944  1E                 push ds
002945  07                 pop es
002946  8C46FE             mov [bp-0x2],es
002949  895EFC             mov [bp-0x4],bx
00294c  8B46FC             mov ax,[bp-0x4]
00294f  0B46FE             or ax,[bp-0x2]
002952  7425               jz 0x2979
002954  1E                 push ds
002955  B83354             mov ax,0x5433
002958  50                 push ax
002959  FF76FA             push word [bp-0x6]
00295c  FF76F8             push word [bp-0x8]
00295f  FF76FE             push word [bp-0x2]
002962  FF76FC             push word [bp-0x4]
002965  E8CCFD             call 0x2734
002968  52                 push dx
002969  50                 push ax
00296a  1E                 push ds
00296b  B8AB56             mov ax,0x56ab
00296e  50                 push ax
00296f  E844FD             call 0x26b6
002972  B83354             mov ax,0x5433
002975  8CDA               mov dx,ds
002977  EB0E               jmp short 0x2987
002979  1E                 push ds
00297a  B83354             mov ax,0x5433
00297d  50                 push ax
00297e  FF76FA             push word [bp-0x6]
002981  FF76F8             push word [bp-0x8]
002984  E82FFD             call 0x26b6
002987  1F                 pop ds
002988  8BE5               mov sp,bp
00298a  5D                 pop bp
00298b  CB                 retf
00298c  56                 push si
00298d  1E                 push ds
00298e  B83427             mov ax,0x2734
002991  8ED8               mov ds,ax
002993  8B36D452           mov si,[0x52d4]
002997  C706D4520000       mov word [0x52d4],0x0
00299d  8BC6               mov ax,si
00299f  1F                 pop ds
0029a0  5E                 pop si
0029a1  CB                 retf
0029a2  833EE75200         cmp word [0x52e7],byte +0x0
0029a7  740A               jz 0x29b3
0029a9  1E                 push ds
0029aa  B8AD56             mov ax,0x56ad
0029ad  50                 push ax
0029ae  E8B1FD             call 0x2762
0029b1  EB08               jmp short 0x29bb
0029b3  1E                 push ds
0029b4  B8D456             mov ax,0x56d4
0029b7  50                 push ax
0029b8  E8A7FD             call 0x2762
0029bb  B8FFFF             mov ax,0xffff
0029be  50                 push ax
0029bf  9A6A250000         call 0x0:0x256a
0029c4  59                 pop cx
0029c5  CB                 retf
0029c6  55                 push bp
0029c7  8BEC               mov bp,sp
0029c9  FF7608             push word [bp+0x8]
0029cc  9A03000D26         call 0x260d:0x3
0029d1  59                 pop cx
0029d2  8BC8               mov cx,ax
0029d4  0BCA               or cx,dx
0029d6  740E               jz 0x29e6
0029d8  0BC0               or ax,ax
0029da  750A               jnz 0x29e6
0029dc  8CDB               mov bx,ds
0029de  3BDA               cmp bx,dx
0029e0  7504               jnz 0x29e6
0029e2  33C9               xor cx,cx
0029e4  33D2               xor dx,dx
0029e6  C45E04             les bx,[bp+0x4]
0029e9  268907             mov [es:bx],ax
0029ec  26895702           mov [es:bx+0x2],dx
0029f0  B80100             mov ax,0x1
0029f3  E301               jcxz 0x29f6
0029f5  48                 dec ax
0029f6  5D                 pop bp
0029f7  C3                 ret
0029f8  55                 push bp
0029f9  8BEC               mov bp,sp
0029fb  C45E04             les bx,[bp+0x4]
0029fe  268B07             mov ax,[es:bx]
002a01  260B4702           or ax,[es:bx+0x2]
002a05  7417               jz 0x2a1e
002a07  837E0800           cmp word [bp+0x8],byte +0x0
002a0b  7411               jz 0x2a1e
002a0d  FF7608             push word [bp+0x8]
002a10  26FF7702           push word [es:bx+0x2]
002a14  26FF37             push word [es:bx]
002a17  9A01000C26         call 0x260c:0x1
002a1c  8BE5               mov sp,bp
002a1e  C45E04             les bx,[bp+0x4]
002a21  26C747020000       mov word [es:bx+0x2],0x0
002a27  26C7070000         mov word [es:bx],0x0
002a2c  5D                 pop bp
002a2d  C3                 ret
002a2e  55                 push bp
002a2f  8BEC               mov bp,sp
002a31  56                 push si
002a32  57                 push di
002a33  8B760A             mov si,[bp+0xa]
002a36  C45E06             les bx,[bp+0x6]
002a39  260337             add si,[es:bx]
002a3c  8BC6               mov ax,si
002a3e  250F00             and ax,0xf
002a41  262907             sub [es:bx],ax
002a44  8B560C             mov dx,[bp+0xc]
002a47  8BC6               mov ax,si
002a49  B104               mov cl,0x4
002a4b  D3E8               shr ax,cl
002a4d  03D0               add dx,ax
002a4f  83E60F             and si,byte +0xf
002a52  740E               jz 0x2a62
002a54  8B4E04             mov cx,[bp+0x4]
002a57  1E                 push ds
002a58  8EDA               mov ds,dx
002a5a  8EC2               mov es,dx
002a5c  33FF               xor di,di
002a5e  FC                 cld
002a5f  F3A4               rep movsb
002a61  1F                 pop ds
002a62  33C0               xor ax,ax
002a64  5F                 pop di
002a65  5E                 pop si
002a66  5D                 pop bp
002a67  C20A00             ret 0xa
002a6a  55                 push bp
002a6b  8BEC               mov bp,sp
002a6d  83EC04             sub sp,byte +0x4
002a70  56                 push si
002a71  1E                 push ds
002a72  B83427             mov ax,0x2734
002a75  8ED8               mov ds,ax
002a77  C45E06             les bx,[bp+0x6]
002a7a  81C38000           add bx,0x80
002a7e  8C46FE             mov [bp-0x2],es
002a81  895EFC             mov [bp-0x4],bx
002a84  833EE75203         cmp word [0x52e7],byte +0x3
002a89  7503               jnz 0x2a8e
002a8b  E98E00             jmp 0x2b1c
002a8e  8B5E06             mov bx,[bp+0x6]
002a91  26813F706B         cmp word [es:bx],0x6b70
002a96  7409               jz 0x2aa1
002a98  B8FCFF             mov ax,0xfffc
002a9b  A3D452             mov [0x52d4],ax
002a9e  E98100             jmp 0x2b22
002aa1  C45EFC             les bx,[bp-0x4]
002aa4  26807F0602         cmp byte [es:bx+0x6],0x2
002aa9  7207               jc 0x2ab2
002aab  26807F0801         cmp byte [es:bx+0x8],0x1
002ab0  7608               jna 0x2aba
002ab2  B8EEFF             mov ax,0xffee
002ab5  A3D452             mov [0x52d4],ax
002ab8  EB68               jmp short 0x2b22
002aba  33F6               xor si,si
002abc  EB58               jmp short 0x2b16
002abe  8B56FE             mov dx,[bp-0x2]
002ac1  8B46FC             mov ax,[bp-0x4]
002ac4  050B00             add ax,0xb
002ac7  52                 push dx
002ac8  50                 push ax
002ac9  1E                 push ds
002aca  8BC6               mov ax,si
002acc  BA1A00             mov dx,0x1a
002acf  F7E2               mul dx
002ad1  052F53             add ax,0x532f
002ad4  50                 push ax
002ad5  B80800             mov ax,0x8
002ad8  50                 push ax
002ad9  E8F9FB             call 0x26d5
002adc  0BC0               or ax,ax
002ade  7535               jnz 0x2b15
002ae0  FF7608             push word [bp+0x8]
002ae3  FF7606             push word [bp+0x6]
002ae6  FF76FE             push word [bp-0x2]
002ae9  FF76FC             push word [bp-0x4]
002aec  C45EFC             les bx,[bp-0x4]
002aef  26FF7704           push word [es:bx+0x4]
002af3  E838FF             call 0x2a2e
002af6  52                 push dx
002af7  50                 push ax
002af8  8BC6               mov ax,si
002afa  BA1A00             mov dx,0x1a
002afd  F7E2               mul dx
002aff  8BD8               mov bx,ax
002b01  58                 pop ax
002b02  5A                 pop dx
002b03  89973E53           mov [bx+0x533e],dx
002b07  89873C53           mov [bx+0x533c],ax
002b0b  C706D4520000       mov word [0x52d4],0x0
002b11  8BC6               mov ax,si
002b13  EB0D               jmp short 0x2b22
002b15  46                 inc si
002b16  3B362453           cmp si,[0x5324]
002b1a  7CA2               jl 0x2abe
002b1c  B8F5FF             mov ax,0xfff5
002b1f  A3D452             mov [0x52d4],ax
002b22  1F                 pop ds
002b23  5E                 pop si
002b24  8BE5               mov sp,bp
002b26  5D                 pop bp
002b27  CB                 retf
002b28  55                 push bp
002b29  8BEC               mov bp,sp
002b2b  83EC0E             sub sp,byte +0xe
002b2e  56                 push si
002b2f  57                 push di
002b30  1E                 push ds
002b31  B83427             mov ax,0x2734
002b34  8ED8               mov ds,ax
002b36  C45E06             les bx,[bp+0x6]
002b39  26813F504B         cmp word [es:bx],0x4b50
002b3e  7522               jnz 0x2b62
002b40  C47E06             les di,[bp+0x6]
002b43  B9FFFF             mov cx,0xffff
002b46  B01A               mov al,0x1a
002b48  FC                 cld
002b49  F2AE               repne scasb
002b4b  897EF2             mov [bp-0xe],di
002b4e  8C46F4             mov [bp-0xc],es
002b51  C45EF2             les bx,[bp-0xe]
002b54  26807F0801         cmp byte [es:bx+0x8],0x1
002b59  7207               jc 0x2b62
002b5b  26807F0A01         cmp byte [es:bx+0xa],0x1
002b60  7609               jna 0x2b6b
002b62  B8F3FF             mov ax,0xfff3
002b65  A3D452             mov [0x52d4],ax
002b68  E99C00             jmp 0x2c07
002b6b  C45EF2             les bx,[bp-0xe]
002b6e  43                 inc bx
002b6f  43                 inc bx
002b70  8C46F8             mov [bp-0x8],es
002b73  895EF6             mov [bp-0xa],bx
002b76  C746FA3551         mov word [bp-0x6],0x5135
002b7b  C746FC0000         mov word [bp-0x4],0x0
002b80  EB77               jmp short 0x2bf9
002b82  90                 nop
002b83  C45EF6             les bx,[bp-0xa]
002b86  268B5702           mov dx,[es:bx+0x2]
002b8a  268B07             mov ax,[es:bx]
002b8d  8B5EFA             mov bx,[bp-0x6]
002b90  52                 push dx
002b91  50                 push ax
002b92  1E                 push ds
002b93  07                 pop es
002b94  58                 pop ax
002b95  5A                 pop dx
002b96  263B5702           cmp dx,[es:bx+0x2]
002b9a  7556               jnz 0x2bf2
002b9c  263B07             cmp ax,[es:bx]
002b9f  7551               jnz 0x2bf2
002ba1  8B46FC             mov ax,[bp-0x4]
002ba4  BA0F00             mov dx,0xf
002ba7  F7E2               mul dx
002ba9  052B51             add ax,0x512b
002bac  8946FE             mov [bp-0x2],ax
002baf  8BD8               mov bx,ax
002bb1  FF7708             push word [bx+0x8]
002bb4  1E                 push ds
002bb5  50                 push ax
002bb6  E83FFE             call 0x29f8
002bb9  83C406             add sp,byte +0x6
002bbc  8B5EFE             mov bx,[bp-0x2]
002bbf  C747020000         mov word [bx+0x2],0x0
002bc4  C7070000           mov word [bx],0x0
002bc8  FF7608             push word [bp+0x8]
002bcb  FF7606             push word [bp+0x6]
002bce  FF76F4             push word [bp-0xc]
002bd1  FF76F2             push word [bp-0xe]
002bd4  C45EF2             les bx,[bp-0xe]
002bd7  26FF7706           push word [es:bx+0x6]
002bdb  E850FE             call 0x2a2e
002bde  8B5EFE             mov bx,[bp-0x2]
002be1  895706             mov [bx+0x6],dx
002be4  894704             mov [bx+0x4],ax
002be7  C747080000         mov word [bx+0x8],0x0
002bec  8B46FC             mov ax,[bp-0x4]
002bef  40                 inc ax
002bf0  EB15               jmp short 0x2c07
002bf2  8346FA0F           add word [bp-0x6],byte +0xf
002bf6  FF46FC             inc word [bp-0x4]
002bf9  837EFC14           cmp word [bp-0x4],byte +0x14
002bfd  7302               jnc 0x2c01
002bff  EB82               jmp short 0x2b83
002c01  B8F5FF             mov ax,0xfff5
002c04  A3D452             mov [0x52d4],ax
002c07  1F                 pop ds
002c08  5F                 pop di
002c09  5E                 pop si
002c0a  8BE5               mov sp,bp
002c0c  5D                 pop bp
002c0d  CB                 retf
002c0e  55                 push bp
002c0f  8BEC               mov bp,sp
002c11  56                 push si
002c12  1E                 push ds
002c13  B83427             mov ax,0x2734
002c16  8ED8               mov ds,ax
002c18  8B362751           mov si,[0x5127]
002c1c  833EE75200         cmp word [0x52e7],byte +0x0
002c21  7507               jnz 0x2c2a
002c23  817E060001         cmp word [bp+0x6],0x100
002c28  7308               jnc 0x2c32
002c2a  C706D452F5FF       mov word [0x52d4],0xfff5
002c30  EB06               jmp short 0x2c38
002c32  8B4606             mov ax,[bp+0x6]
002c35  A32751             mov [0x5127],ax
002c38  8BC6               mov ax,si
002c3a  1F                 pop ds
002c3b  5E                 pop si
002c3c  5D                 pop bp
002c3d  CB                 retf
002c3e  55                 push bp
002c3f  8BEC               mov bp,sp
002c41  1E                 push ds
002c42  B83427             mov ax,0x2734
002c45  8ED8               mov ds,ax
002c47  C45E08             les bx,[bp+0x8]
002c4a  26C7070000         mov word [es:bx],0x0
002c4f  8B4606             mov ax,[bp+0x6]
002c52  40                 inc ax
002c53  3D0B00             cmp ax,0xb
002c56  7772               ja 0x2cca
002c58  8BD8               mov bx,ax
002c5a  D1E3               shl bx,1
002c5c  2EFFA7612C         jmp [cs:bx+0x2c61]
002c61  BD2CCA             mov bp,0xca2c
002c64  2C79               sub al,0x79
002c66  2C83               sub al,0x83
002c68  2CB3               sub al,0xb3
002c6a  2CB3               sub al,0xb3
002c6c  2C97               sub al,0x97
002c6e  2CB3               sub al,0xb3
002c70  2CA9               sub al,0xa9
002c72  2C83               sub al,0x83
002c74  2C8D               sub al,0x8d
002c76  2CA9               sub al,0xa9
002c78  2CC4               sub al,0xc4
002c7a  5E                 pop si
002c7b  0C26               or al,0x26
002c7d  C7070400           mov word [bx],0x4
002c81  EB57               jmp short 0x2cda
002c83  C45E0C             les bx,[bp+0xc]
002c86  26C7070500         mov word [es:bx],0x5
002c8b  EB4D               jmp short 0x2cda
002c8d  C45E0C             les bx,[bp+0xc]
002c90  26C7070200         mov word [es:bx],0x2
002c95  EB43               jmp short 0x2cda
002c97  C45E08             les bx,[bp+0x8]
002c9a  26C7070300         mov word [es:bx],0x3
002c9f  C45E0C             les bx,[bp+0xc]
002ca2  26C7070300         mov word [es:bx],0x3
002ca7  EB31               jmp short 0x2cda
002ca9  C45E0C             les bx,[bp+0xc]
002cac  26C7070000         mov word [es:bx],0x0
002cb1  EB27               jmp short 0x2cda
002cb3  C45E0C             les bx,[bp+0xc]
002cb6  26C7070100         mov word [es:bx],0x1
002cbb  EB1D               jmp short 0x2cda
002cbd  9A56440000         call 0x0:0x4456
002cc2  C45E0C             les bx,[bp+0xc]
002cc5  268907             mov [es:bx],ax
002cc8  EB10               jmp short 0x2cda
002cca  C45E08             les bx,[bp+0x8]
002ccd  26C707FFFF         mov word [es:bx],0xffff
002cd2  C45E0C             les bx,[bp+0xc]
002cd5  26C707FFFF         mov word [es:bx],0xffff
002cda  1F                 pop ds
002cdb  5D                 pop bp
002cdc  CB                 retf
002cdd  55                 push bp
002cde  8BEC               mov bp,sp
002ce0  1E                 push ds
002ce1  B83427             mov ax,0x2734
002ce4  8ED8               mov ds,ax
002ce6  FF760C             push word [bp+0xc]
002ce9  FF760A             push word [bp+0xa]
002cec  FF7608             push word [bp+0x8]
002cef  FF7606             push word [bp+0x6]
002cf2  9A81410000         call 0x0:0x4181
002cf7  83C408             add sp,byte +0x8
002cfa  C45E06             les bx,[bp+0x6]
002cfd  26833F00           cmp word [es:bx],byte +0x0
002d01  7D09               jnl 0x2d0c
002d03  B8FEFF             mov ax,0xfffe
002d06  268907             mov [es:bx],ax
002d09  A3D452             mov [0x52d4],ax
002d0c  1F                 pop ds
002d0d  5D                 pop bp
002d0e  CB                 retf
002d0f  C7065D520000       mov word [0x525d],0x0
002d15  C7065B52A229       mov word [0x525b],0x29a2
002d1b  C70659520000       mov word [0x5259],0x0
002d21  C7065752A229       mov word [0x5257],0x29a2
002d27  C706BA527252       mov word [0x52ba],0x5272
002d2d  C706C2520000       mov word [0x52c2],0x0
002d33  C706C0520000       mov word [0x52c0],0x0
002d39  C706D8520000       mov word [0x52d8],0x0
002d3f  C706D6520000       mov word [0x52d6],0x0
002d45  C706C6520000       mov word [0x52c6],0x0
002d4b  C706C4520000       mov word [0x52c4],0x0
002d51  C706CC520000       mov word [0x52cc],0x0
002d57  C706CA520000       mov word [0x52ca],0x0
002d5d  8B1EBA52           mov bx,[0x52ba]
002d61  C7470E0000         mov word [bx+0xe],0x0
002d66  C7470C0000         mov word [bx+0xc],0x0
002d6b  C747100000         mov word [bx+0x10],0x0
002d70  C747280000         mov word [bx+0x28],0x0
002d75  C747260000         mov word [bx+0x26],0x0
002d7a  C7472A0000         mov word [bx+0x2a],0x0
002d7f  C6471600           mov byte [bx+0x16],0x0
002d83  B80100             mov ax,0x1
002d86  A3D052             mov [0x52d0],ax
002d89  A3CE52             mov [0x52ce],ax
002d8c  C706EB520000       mov word [0x52eb],0x0
002d92  C706E7520000       mov word [0x52e7],0x0
002d98  C3                 ret
002d99  55                 push bp
002d9a  8BEC               mov bp,sp
002d9c  83EC64             sub sp,byte +0x64
002d9f  C45E06             les bx,[bp+0x6]
002da2  26C7070000         mov word [es:bx],0x0
002da7  16                 push ss
002da8  8D469C             lea ax,[bp-0x64]
002dab  50                 push ax
002dac  FF7610             push word [bp+0x10]
002daf  FF760E             push word [bp+0xe]
002db2  FF760C             push word [bp+0xc]
002db5  FF760A             push word [bp+0xa]
002db8  E879F9             call 0x2734
002dbb  16                 push ss
002dbc  8D469C             lea ax,[bp-0x64]
002dbf  50                 push ax
002dc0  FF7608             push word [bp+0x8]
002dc3  FF7606             push word [bp+0x6]
002dc6  FF7604             push word [bp+0x4]
002dc9  E8AFF9             call 0x277b
002dcc  A3D452             mov [0x52d4],ax
002dcf  0BC0               or ax,ax
002dd1  742A               jz 0x2dfd
002dd3  16                 push ss
002dd4  8D469C             lea ax,[bp-0x64]
002dd7  50                 push ax
002dd8  33C0               xor ax,ax
002dda  50                 push ax
002ddb  50                 push ax
002ddc  FF760C             push word [bp+0xc]
002ddf  FF760A             push word [bp+0xa]
002de2  E84FF9             call 0x2734
002de5  16                 push ss
002de6  8D469C             lea ax,[bp-0x64]
002de9  50                 push ax
002dea  FF7608             push word [bp+0x8]
002ded  FF7606             push word [bp+0x6]
002df0  FF7604             push word [bp+0x4]
002df3  E885F9             call 0x277b
002df6  A3D452             mov [0x52d4],ax
002df9  0BC0               or ax,ax
002dfb  7504               jnz 0x2e01
002dfd  33C0               xor ax,ax
002dff  EB03               jmp short 0x2e04
002e01  B80100             mov ax,0x1
002e04  8BE5               mov sp,bp
002e06  5D                 pop bp
002e07  C20E00             ret 0xe
002e0a  55                 push bp
002e0b  8BEC               mov bp,sp
002e0d  56                 push si
002e0e  8B7608             mov si,[bp+0x8]
002e11  1E                 push ds
002e12  B8C950             mov ax,0x50c9
002e15  50                 push ax
002e16  1E                 push ds
002e17  8BC6               mov ax,si
002e19  BA1A00             mov dx,0x1a
002e1c  F7E2               mul dx
002e1e  052653             add ax,0x5326
002e21  50                 push ax
002e22  1E                 push ds
002e23  B81157             mov ax,0x5711
002e26  50                 push ax
002e27  E80AF9             call 0x2734
002e2a  8BC6               mov ax,si
002e2c  BA1A00             mov dx,0x1a
002e2f  F7E2               mul dx
002e31  8BD8               mov bx,ax
002e33  8B973E53           mov dx,[bx+0x533e]
002e37  8B873C53           mov ax,[bx+0x533c]
002e3b  89165D52           mov [0x525d],dx
002e3f  A35B52             mov [0x525b],ax
002e42  0BD0               or dx,ax
002e44  7415               jz 0x2e5b
002e46  C706C6520000       mov word [0x52c6],0x0
002e4c  C706C4520000       mov word [0x52c4],0x0
002e52  C706C8520000       mov word [0x52c8],0x0
002e58  E99500             jmp 0x2ef0
002e5b  FF7606             push word [bp+0x6]
002e5e  FF7604             push word [bp+0x4]
002e61  1E                 push ds
002e62  B8C950             mov ax,0x50c9
002e65  50                 push ax
002e66  1E                 push ds
002e67  B8C852             mov ax,0x52c8
002e6a  50                 push ax
002e6b  B8FCFF             mov ax,0xfffc
002e6e  50                 push ax
002e6f  E827FF             call 0x2d99
002e72  0BC0               or ax,ax
002e74  755E               jnz 0x2ed4
002e76  FF36C852           push word [0x52c8]
002e7a  1E                 push ds
002e7b  B8C452             mov ax,0x52c4
002e7e  50                 push ax
002e7f  E844FB             call 0x29c6
002e82  83C406             add sp,byte +0x6
002e85  0BC0               or ax,ax
002e87  740B               jz 0x2e94
002e89  E8E6F8             call 0x2772
002e8c  C706D452FBFF       mov word [0x52d4],0xfffb
002e92  EB40               jmp short 0x2ed4
002e94  33C0               xor ax,ax
002e96  50                 push ax
002e97  FF36C852           push word [0x52c8]
002e9b  FF36C652           push word [0x52c6]
002e9f  FF36C452           push word [0x52c4]
002ea3  E81CF9             call 0x27c2
002ea6  0BC0               or ax,ax
002ea8  751B               jnz 0x2ec5
002eaa  FF36C652           push word [0x52c6]
002eae  FF36C452           push word [0x52c4]
002eb2  0E                 push cs
002eb3  E8B4FB             call 0x2a6a
002eb6  59                 pop cx
002eb7  59                 pop cx
002eb8  3BC6               cmp ax,si
002eba  741C               jz 0x2ed8
002ebc  E8B3F8             call 0x2772
002ebf  C706D452FCFF       mov word [0x52d4],0xfffc
002ec5  FF36C852           push word [0x52c8]
002ec9  1E                 push ds
002eca  B8C452             mov ax,0x52c4
002ecd  50                 push ax
002ece  E827FB             call 0x29f8
002ed1  83C406             add sp,byte +0x6
002ed4  33C0               xor ax,ax
002ed6  EB1B               jmp short 0x2ef3
002ed8  8BC6               mov ax,si
002eda  BA1A00             mov dx,0x1a
002edd  F7E2               mul dx
002edf  8BD8               mov bx,ax
002ee1  C49F3C53           les bx,[bx+0x533c]
002ee5  8C065D52           mov [0x525d],es
002ee9  891E5B52           mov [0x525b],bx
002eed  E882F8             call 0x2772
002ef0  B80100             mov ax,0x1
002ef3  5E                 pop si
002ef4  5D                 pop bp
002ef5  C20600             ret 0x6
002ef8  55                 push bp
002ef9  8BEC               mov bp,sp
002efb  83EC04             sub sp,byte +0x4
002efe  56                 push si
002eff  57                 push di
002f00  1E                 push ds
002f01  B83427             mov ax,0x2734
002f04  8ED8               mov ds,ax
002f06  833EE75200         cmp word [0x52e7],byte +0x0
002f0b  7504               jnz 0x2f11
002f0d  0E                 push cs
002f0e  E891FA             call 0x29a2
002f11  B80100             mov ax,0x1
002f14  50                 push ax
002f15  8B1EB852           mov bx,[0x52b8]
002f19  FF7704             push word [bx+0x4]
002f1c  FF7702             push word [bx+0x2]
002f1f  33C0               xor ax,ax
002f21  50                 push ax
002f22  50                 push ax
002f23  9A74350000         call 0x0:0x3574
002f28  83C40A             add sp,byte +0xa
002f2b  9A18440000         call 0x0:0x4418
002f30  8956FE             mov [bp-0x2],dx
002f33  8946FC             mov [bp-0x4],ax
002f36  56                 push si
002f37  57                 push di
002f38  1E                 push ds
002f39  07                 pop es
002f3a  C576FC             lds si,[bp-0x4]
002f3d  8D3E0953           lea di,[0x5309]
002f41  B91100             mov cx,0x11
002f44  FC                 cld
002f45  F3A4               rep movsb
002f47  06                 push es
002f48  1F                 pop ds
002f49  5F                 pop di
002f4a  5E                 pop si
002f4b  1E                 push ds
002f4c  B80953             mov ax,0x5309
002f4f  50                 push ax
002f50  9A453A0000         call 0x0:0x3a45
002f55  59                 pop cx
002f56  59                 pop cx
002f57  9AFD430000         call 0x0:0x43fd
002f5c  3D0100             cmp ax,0x1
002f5f  7409               jz 0x2f6a
002f61  33C0               xor ax,ax
002f63  50                 push ax
002f64  9AF1390000         call 0x0:0x39f1
002f69  59                 pop cx
002f6a  C606E05200         mov byte [0x52e0],0x0
002f6f  9AE2430000         call 0x0:0x43e2
002f74  50                 push ax
002f75  9AC1430000         call 0x0:0x43c1
002f7a  59                 pop cx
002f7b  9AE2430000         call 0x0:0x43e2
002f80  50                 push ax
002f81  1E                 push ds
002f82  B89754             mov ax,0x5497
002f85  50                 push ax
002f86  9AC1380000         call 0x0:0x38c1
002f8b  83C406             add sp,byte +0x6
002f8e  9AE2430000         call 0x0:0x43e2
002f93  50                 push ax
002f94  B80100             mov ax,0x1
002f97  50                 push ax
002f98  9A70380000         call 0x0:0x3870
002f9d  59                 pop cx
002f9e  59                 pop cx
002f9f  B80100             mov ax,0x1
002fa2  50                 push ax
002fa3  33C0               xor ax,ax
002fa5  50                 push ax
002fa6  50                 push ax
002fa7  9ABC370000         call 0x0:0x37bc
002fac  83C406             add sp,byte +0x6
002faf  B80100             mov ax,0x1
002fb2  50                 push ax
002fb3  33C0               xor ax,ax
002fb5  50                 push ax
002fb6  50                 push ax
002fb7  9AAB3C0000         call 0x0:0x3cab
002fbc  83C406             add sp,byte +0x6
002fbf  B80200             mov ax,0x2
002fc2  50                 push ax
002fc3  33C0               xor ax,ax
002fc5  50                 push ax
002fc6  9A6A3C0000         call 0x0:0x3c6a
002fcb  59                 pop cx
002fcc  59                 pop cx
002fcd  33C0               xor ax,ax
002fcf  50                 push ax
002fd0  9A56400000         call 0x0:0x4056
002fd5  59                 pop cx
002fd6  33C0               xor ax,ax
002fd8  50                 push ax
002fd9  50                 push ax
002fda  9A85360000         call 0x0:0x3685
002fdf  59                 pop cx
002fe0  59                 pop cx
002fe1  1F                 pop ds
002fe2  5F                 pop di
002fe3  5E                 pop si
002fe4  8BE5               mov sp,bp
002fe6  5D                 pop bp
002fe7  CB                 retf
002fe8  55                 push bp
002fe9  8BEC               mov bp,sp
002feb  83EC08             sub sp,byte +0x8
002fee  56                 push si
002fef  57                 push di
002ff0  1E                 push ds
002ff1  B83427             mov ax,0x2734
002ff4  8ED8               mov ds,ax
002ff6  C746FE0000         mov word [bp-0x2],0x0
002ffb  B83427             mov ax,0x2734
002ffe  8EC0               mov es,ax
003000  268B16BC50         mov dx,[es:0x50bc]
003005  B83427             mov ax,0x2734
003008  8EC0               mov es,ax
00300a  26A1BA50           mov ax,[es:0x50ba]
00300e  052000             add ax,0x20
003011  B104               mov cl,0x4
003013  D3E8               shr ax,cl
003015  03D0               add dx,ax
003017  33C0               xor ax,ax
003019  89165952           mov [0x5259],dx
00301d  A35752             mov [0x5257],ax
003020  C45E06             les bx,[bp+0x6]
003023  263907             cmp [es:bx],ax
003026  755A               jnz 0x3082
003028  EB46               jmp short 0x3070
00302a  8B46FE             mov ax,[bp-0x2]
00302d  BA1A00             mov dx,0x1a
003030  F7E2               mul dx
003032  8BD8               mov bx,ax
003034  8B873853           mov ax,[bx+0x5338]
003038  0B873A53           or ax,[bx+0x533a]
00303c  742F               jz 0x306d
00303e  8B46FE             mov ax,[bp-0x2]
003041  BA1A00             mov dx,0x1a
003044  F7E2               mul dx
003046  8BD8               mov bx,ax
003048  FF9F3853           call far [bx+0x5338]
00304c  8946FC             mov [bp-0x4],ax
00304f  0BC0               or ax,ax
003051  7C1A               jl 0x306d
003053  8B46FE             mov ax,[bp-0x2]
003056  A3BC52             mov [0x52bc],ax
003059  058000             add ax,0x80
00305c  C45E06             les bx,[bp+0x6]
00305f  268907             mov [es:bx],ax
003062  8B46FC             mov ax,[bp-0x4]
003065  C45E0A             les bx,[bp+0xa]
003068  268907             mov [es:bx],ax
00306b  EB15               jmp short 0x3082
00306d  FF46FE             inc word [bp-0x2]
003070  8B46FE             mov ax,[bp-0x2]
003073  3B062453           cmp ax,[0x5324]
003077  7D09               jnl 0x3082
003079  C45E06             les bx,[bp+0x6]
00307c  26833F00           cmp word [es:bx],byte +0x0
003080  74A8               jz 0x302a
003082  FF760C             push word [bp+0xc]
003085  FF760A             push word [bp+0xa]
003088  FF7608             push word [bp+0x8]
00308b  FF7606             push word [bp+0x6]
00308e  1E                 push ds
00308f  B8BC52             mov ax,0x52bc
003092  50                 push ax
003093  9A1A410000         call 0x0:0x411a
003098  83C40C             add sp,byte +0xc
00309b  C45E06             les bx,[bp+0x6]
00309e  26833F00           cmp word [es:bx],byte +0x0
0030a2  7D0E               jnl 0x30b2
0030a4  C706D452FEFF       mov word [0x52d4],0xfffe
0030aa  26C707FEFF         mov word [es:bx],0xfffe
0030af  E95E01             jmp 0x3210
0030b2  C45E0A             les bx,[bp+0xa]
0030b5  268B07             mov ax,[es:bx]
0030b8  A3BE52             mov [0x52be],ax
0030bb  8B460E             mov ax,[bp+0xe]
0030be  0B4610             or ax,[bp+0x10]
0030c1  7507               jnz 0x30ca
0030c3  C606D65000         mov byte [0x50d6],0x0
0030c8  EB46               jmp short 0x3110
0030ca  1E                 push ds
0030cb  B8D650             mov ax,0x50d6
0030ce  50                 push ax
0030cf  FF7610             push word [bp+0x10]
0030d2  FF760E             push word [bp+0xe]
0030d5  E8DEF5             call 0x26b6
0030d8  803ED65000         cmp byte [0x50d6],0x0
0030dd  7431               jz 0x3110
0030df  1E                 push ds
0030e0  B8D650             mov ax,0x50d6
0030e3  50                 push ax
0030e4  E832F6             call 0x2719
0030e7  8956FA             mov [bp-0x6],dx
0030ea  8946F8             mov [bp-0x8],ax
0030ed  C45EF8             les bx,[bp-0x8]
0030f0  4B                 dec bx
0030f1  26803F3A           cmp byte [es:bx],0x3a
0030f5  7419               jz 0x3110
0030f7  8BD8               mov bx,ax
0030f9  4B                 dec bx
0030fa  26803F5C           cmp byte [es:bx],0x5c
0030fe  7410               jz 0x3110
003100  8BD8               mov bx,ax
003102  26C6075C           mov byte [es:bx],0x5c
003106  FF46F8             inc word [bp-0x8]
003109  8B5EF8             mov bx,[bp-0x8]
00310c  26C60700           mov byte [es:bx],0x0
003110  C45E06             les bx,[bp+0x6]
003113  26813F8000         cmp word [es:bx],0x80
003118  7E09               jng 0x3123
00311a  268B07             mov ax,[es:bx]
00311d  257F00             and ax,0x7f
003120  A3BC52             mov [0x52bc],ax
003123  FF36BC52           push word [0x52bc]
003127  1E                 push ds
003128  B8D650             mov ax,0x50d6
00312b  50                 push ax
00312c  E8DBFC             call 0x2e0a
00312f  0BC0               or ax,ax
003131  750C               jnz 0x313f
003133  A1D452             mov ax,[0x52d4]
003136  C45E06             les bx,[bp+0x6]
003139  268907             mov [es:bx],ax
00313c  E9D100             jmp 0x3210
00313f  56                 push si
003140  57                 push di
003141  1E                 push ds
003142  07                 pop es
003143  FC                 cld
003144  BF7252             mov di,0x5272
003147  8E1EDC52           mov ds,[0x52dc]
00314b  B94500             mov cx,0x45
00314e  32C0               xor al,al
003150  F3AA               rep stosb
003152  8CC0               mov ax,es
003154  8ED8               mov ds,ax
003156  5F                 pop di
003157  5E                 pop si
003158  FF362751           push word [0x5127]
00315c  1E                 push ds
00315d  B87E52             mov ax,0x527e
003160  50                 push ax
003161  E862F8             call 0x29c6
003164  83C406             add sp,byte +0x6
003167  0BC0               or ax,ax
003169  7420               jz 0x318b
00316b  C706D452FBFF       mov word [0x52d4],0xfffb
003171  C45E06             les bx,[bp+0x6]
003174  26C707FBFF         mov word [es:bx],0xfffb
003179  FF36C852           push word [0x52c8]
00317d  1E                 push ds
00317e  B8C452             mov ax,0x52c4
003181  50                 push ax
003182  E873F8             call 0x29f8
003185  83C406             add sp,byte +0x6
003188  E98500             jmp 0x3210
00318b  C606735200         mov byte [0x5273],0x0
003190  C606885200         mov byte [0x5288],0x0
003195  C41E7E52           les bx,[0x527e]
003199  8C06CC52           mov [0x52cc],es
00319d  891ECA52           mov [0x52ca],bx
0031a1  8C069A52           mov [0x529a],es
0031a5  891E9852           mov [0x5298],bx
0031a9  A12751             mov ax,[0x5127]
0031ac  A38252             mov [0x5282],ax
0031af  A39C52             mov [0x529c],ax
0031b2  8C1E8E52           mov [0x528e],ds
0031b6  C7068C52D452       mov word [0x528c],0x52d4
0031bc  803EB75200         cmp byte [0x52b7],0x0
0031c1  740E               jz 0x31d1
0031c3  1E                 push ds
0031c4  B87252             mov ax,0x5272
0031c7  50                 push ax
0031c8  9A283F0000         call 0x0:0x3f28
0031cd  59                 pop cx
0031ce  59                 pop cx
0031cf  EB0C               jmp short 0x31dd
0031d1  1E                 push ds
0031d2  B87252             mov ax,0x5272
0031d5  50                 push ax
0031d6  9A233F0000         call 0x0:0x3f23
0031db  59                 pop cx
0031dc  59                 pop cx
0031dd  B81300             mov ax,0x13
0031e0  50                 push ax
0031e1  8B16DC52           mov dx,[0x52dc]
0031e5  A1DA52             mov ax,[0x52da]
0031e8  52                 push dx
0031e9  50                 push ax
0031ea  1E                 push ds
0031eb  B85F52             mov ax,0x525f
0031ee  50                 push ax
0031ef  E809F6             call 0x27fb
0031f2  83C40A             add sp,byte +0xa
0031f5  1E                 push ds
0031f6  B87252             mov ax,0x5272
0031f9  50                 push ax
0031fa  9ABE410000         call 0x0:0x41be
0031ff  59                 pop cx
003200  59                 pop cx
003201  803E5F5200         cmp byte [0x525f],0x0
003206  740D               jz 0x3215
003208  A05F52             mov al,[0x525f]
00320b  B400               mov ah,0x0
00320d  A3D452             mov [0x52d4],ax
003210  E8FCFA             call 0x2d0f
003213  EB34               jmp short 0x3249
003215  C706BA527252       mov word [0x52ba],0x5272
00321b  C706B8525F52       mov word [0x52b8],0x525f
003221  9A56440000         call 0x0:0x4456
003226  A3D252             mov [0x52d2],ax
003229  A16D52             mov ax,[0x526d]
00322c  A3CE52             mov [0x52ce],ax
00322f  C706D0521027       mov word [0x52d0],0x2710
003235  B003               mov al,0x3
003237  A2B752             mov [0x52b7],al
00323a  B400               mov ah,0x0
00323c  A3E752             mov [0x52e7],ax
00323f  0E                 push cs
003240  E8B5FC             call 0x2ef8
003243  C706D4520000       mov word [0x52d4],0x0
003249  1F                 pop ds
00324a  5F                 pop di
00324b  5E                 pop si
00324c  8BE5               mov sp,bp
00324e  5D                 pop bp
00324f  CB                 retf
003250  55                 push bp
003251  8BEC               mov bp,sp
003253  83EC04             sub sp,byte +0x4
003256  56                 push si
003257  1E                 push ds
003258  B83427             mov ax,0x2734
00325b  8ED8               mov ds,ax
00325d  FF7608             push word [bp+0x8]
003260  FF7606             push word [bp+0x6]
003263  E8B3F4             call 0x2719
003266  48                 dec ax
003267  8956FE             mov [bp-0x2],dx
00326a  8946FC             mov [bp-0x4],ax
00326d  EB0A               jmp short 0x3279
00326f  C45EFC             les bx,[bp-0x4]
003272  26C60700           mov byte [es:bx],0x0
003276  FF4EFC             dec word [bp-0x4]
003279  C45EFC             les bx,[bp-0x4]
00327c  26803F20           cmp byte [es:bx],0x20
003280  7507               jnz 0x3289
003282  8BC3               mov ax,bx
003284  3B4606             cmp ax,[bp+0x6]
003287  73E6               jnc 0x326f
003289  FF7608             push word [bp+0x8]
00328c  FF7606             push word [bp+0x6]
00328f  E864F4             call 0x26f6
003292  33F6               xor si,si
003294  EB3E               jmp short 0x32d4
003296  FF7608             push word [bp+0x8]
003299  FF7606             push word [bp+0x6]
00329c  1E                 push ds
00329d  8BC6               mov ax,si
00329f  BA1A00             mov dx,0x1a
0032a2  F7E2               mul dx
0032a4  052653             add ax,0x5326
0032a7  50                 push ax
0032a8  B80800             mov ax,0x8
0032ab  50                 push ax
0032ac  E826F4             call 0x26d5
0032af  0BC0               or ax,ax
0032b1  7520               jnz 0x32d3
0032b3  8B560C             mov dx,[bp+0xc]
0032b6  8B460A             mov ax,[bp+0xa]
0032b9  52                 push dx
0032ba  50                 push ax
0032bb  8BC6               mov ax,si
0032bd  BA1A00             mov dx,0x1a
0032c0  F7E2               mul dx
0032c2  8BD8               mov bx,ax
0032c4  58                 pop ax
0032c5  5A                 pop dx
0032c6  89973A53           mov [bx+0x533a],dx
0032ca  89873853           mov [bx+0x5338],ax
0032ce  8BC6               mov ax,si
0032d0  40                 inc ax
0032d1  EB65               jmp short 0x3338
0032d3  46                 inc si
0032d4  3B362453           cmp si,[0x5324]
0032d8  7CBC               jl 0x3296
0032da  833E24530A         cmp word [0x5324],byte +0xa
0032df  7C08               jl 0x32e9
0032e1  B8F5FF             mov ax,0xfff5
0032e4  A3D452             mov [0x52d4],ax
0032e7  EB4F               jmp short 0x3338
0032e9  1E                 push ds
0032ea  A12453             mov ax,[0x5324]
0032ed  BA1A00             mov dx,0x1a
0032f0  F7E2               mul dx
0032f2  052653             add ax,0x5326
0032f5  50                 push ax
0032f6  FF7608             push word [bp+0x8]
0032f9  FF7606             push word [bp+0x6]
0032fc  E8B7F3             call 0x26b6
0032ff  1E                 push ds
003300  A12453             mov ax,[0x5324]
003303  BA1A00             mov dx,0x1a
003306  F7E2               mul dx
003308  052F53             add ax,0x532f
00330b  50                 push ax
00330c  FF7608             push word [bp+0x8]
00330f  FF7606             push word [bp+0x6]
003312  E8A1F3             call 0x26b6
003315  8B560C             mov dx,[bp+0xc]
003318  8B460A             mov ax,[bp+0xa]
00331b  52                 push dx
00331c  50                 push ax
00331d  A12453             mov ax,[0x5324]
003320  BA1A00             mov dx,0x1a
003323  F7E2               mul dx
003325  8BD8               mov bx,ax
003327  58                 pop ax
003328  5A                 pop dx
003329  89973A53           mov [bx+0x533a],dx
00332d  89873853           mov [bx+0x5338],ax
003331  A12453             mov ax,[0x5324]
003334  FF062453           inc word [0x5324]
003338  1F                 pop ds
003339  5E                 pop si
00333a  8BE5               mov sp,bp
00333c  5D                 pop bp
00333d  CB                 retf
00333e  55                 push bp
00333f  8BEC               mov bp,sp
003341  83EC04             sub sp,byte +0x4
003344  56                 push si
003345  1E                 push ds
003346  B83427             mov ax,0x2734
003349  8ED8               mov ds,ax
00334b  FF7608             push word [bp+0x8]
00334e  FF7606             push word [bp+0x6]
003351  E8C5F3             call 0x2719
003354  48                 dec ax
003355  8956FE             mov [bp-0x2],dx
003358  8946FC             mov [bp-0x4],ax
00335b  EB0A               jmp short 0x3367
00335d  C45EFC             les bx,[bp-0x4]
003360  26C60700           mov byte [es:bx],0x0
003364  FF4EFC             dec word [bp-0x4]
003367  C45EFC             les bx,[bp-0x4]
00336a  26803F20           cmp byte [es:bx],0x20
00336e  7507               jnz 0x3377
003370  8BC3               mov ax,bx
003372  3B4606             cmp ax,[bp+0x6]
003375  73E6               jnc 0x335d
003377  FF7608             push word [bp+0x8]
00337a  FF7606             push word [bp+0x6]
00337d  E876F3             call 0x26f6
003380  33F6               xor si,si
003382  EB23               jmp short 0x33a7
003384  FF7608             push word [bp+0x8]
003387  FF7606             push word [bp+0x6]
00338a  1E                 push ds
00338b  8BC6               mov ax,si
00338d  BA0F00             mov dx,0xf
003390  F7E2               mul dx
003392  053551             add ax,0x5135
003395  50                 push ax
003396  B80400             mov ax,0x4
003399  50                 push ax
00339a  E838F3             call 0x26d5
00339d  0BC0               or ax,ax
00339f  7505               jnz 0x33a6
0033a1  8BC6               mov ax,si
0033a3  40                 inc ax
0033a4  EB3B               jmp short 0x33e1
0033a6  46                 inc si
0033a7  3B362951           cmp si,[0x5129]
0033ab  7CD7               jl 0x3384
0033ad  833E295114         cmp word [0x5129],byte +0x14
0033b2  7C08               jl 0x33bc
0033b4  B8F5FF             mov ax,0xfff5
0033b7  A3D452             mov [0x52d4],ax
0033ba  EB25               jmp short 0x33e1
0033bc  8B5E06             mov bx,[bp+0x6]
0033bf  8B5702             mov dx,[bx+0x2]
0033c2  8B07               mov ax,[bx]
0033c4  52                 push dx
0033c5  50                 push ax
0033c6  A12951             mov ax,[0x5129]
0033c9  BA0F00             mov dx,0xf
0033cc  F7E2               mul dx
0033ce  8BD8               mov bx,ax
0033d0  58                 pop ax
0033d1  5A                 pop dx
0033d2  89973751           mov [bx+0x5137],dx
0033d6  89873551           mov [bx+0x5135],ax
0033da  FF062951           inc word [0x5129]
0033de  A12951             mov ax,[0x5129]
0033e1  1F                 pop ds
0033e2  5E                 pop si
0033e3  8BE5               mov sp,bp
0033e5  5D                 pop bp
0033e6  CB                 retf
0033e7  55                 push bp
0033e8  8BEC               mov bp,sp
0033ea  56                 push si
0033eb  1E                 push ds
0033ec  B83427             mov ax,0x2734
0033ef  8ED8               mov ds,ax
0033f1  8B7606             mov si,[bp+0x6]
0033f4  833EE75202         cmp word [0x52e7],byte +0x2
0033f9  746E               jz 0x3469
0033fb  3B36D252           cmp si,[0x52d2]
0033ff  7E08               jng 0x3409
003401  C706D452F6FF       mov word [0x52d4],0xfff6
003407  EB60               jmp short 0x3469
003409  A1C052             mov ax,[0x52c0]
00340c  0B06C252           or ax,[0x52c2]
003410  7418               jz 0x342a
003412  C41EC052           les bx,[0x52c0]
003416  8C065952           mov [0x5259],es
00341a  891E5752           mov [0x5257],bx
00341e  C706C2520000       mov word [0x52c2],0x0
003424  C706C0520000       mov word [0x52c0],0x0
00342a  8936BE52           mov [0x52be],si
00342e  56                 push si
00342f  9A983F0000         call 0x0:0x3f98
003434  59                 pop cx
003435  B81300             mov ax,0x13
003438  50                 push ax
003439  8B16DC52           mov dx,[0x52dc]
00343d  A1DA52             mov ax,[0x52da]
003440  52                 push dx
003441  50                 push ax
003442  1E                 push ds
003443  B85F52             mov ax,0x525f
003446  50                 push ax
003447  E8B1F3             call 0x27fb
00344a  83C40A             add sp,byte +0xa
00344d  C706B8525F52       mov word [0x52b8],0x525f
003453  C706BA527252       mov word [0x52ba],0x5272
003459  A16D52             mov ax,[0x526d]
00345c  A3CE52             mov [0x52ce],ax
00345f  C706D0521027       mov word [0x52d0],0x2710
003465  0E                 push cs
003466  E88FFA             call 0x2ef8
003469  1F                 pop ds
00346a  5E                 pop si
00346b  5D                 pop bp
00346c  CB                 retf
00346d  1E                 push ds
00346e  B83427             mov ax,0x2734
003471  8ED8               mov ds,ax
003473  803EB75200         cmp byte [0x52b7],0x0
003478  750B               jnz 0x3485
00347a  C706D452FFFF       mov word [0x52d4],0xffff
003480  B8FFFF             mov ax,0xffff
003483  EB03               jmp short 0x3488
003485  A1BE52             mov ax,[0x52be]
003488  1F                 pop ds
003489  CB                 retf
00348a  1E                 push ds
00348b  B83427             mov ax,0x2734
00348e  8ED8               mov ds,ax
003490  9ACE3F0000         call 0x0:0x3fce
003495  A1C052             mov ax,[0x52c0]
003498  0B06C252           or ax,[0x52c2]
00349c  7518               jnz 0x34b6
00349e  C41E5752           les bx,[0x5257]
0034a2  8C06C252           mov [0x52c2],es
0034a6  891EC052           mov [0x52c0],bx
0034aa  C70659520000       mov word [0x5259],0x0
0034b0  C7065752A229       mov word [0x5257],0x29a2
0034b6  1F                 pop ds
0034b7  CB                 retf
0034b8  56                 push si
0034b9  57                 push di
0034ba  1E                 push ds
0034bb  B83427             mov ax,0x2734
0034be  8ED8               mov ds,ax
0034c0  803EB75200         cmp byte [0x52b7],0x0
0034c5  7509               jnz 0x34d0
0034c7  C706D452FFFF       mov word [0x52d4],0xffff
0034cd  E98800             jmp 0x3558
0034d0  C606B75200         mov byte [0x52b7],0x0
0034d5  0E                 push cs
0034d6  E8B1FF             call 0x348a
0034d9  FF362751           push word [0x5127]
0034dd  1E                 push ds
0034de  B8CA52             mov ax,0x52ca
0034e1  50                 push ax
0034e2  E813F5             call 0x29f8
0034e5  83C406             add sp,byte +0x6
0034e8  A1C452             mov ax,[0x52c4]
0034eb  0B06C652           or ax,[0x52c6]
0034ef  7425               jz 0x3516
0034f1  FF36C852           push word [0x52c8]
0034f5  1E                 push ds
0034f6  B8C452             mov ax,0x52c4
0034f9  50                 push ax
0034fa  E8FBF4             call 0x29f8
0034fd  83C406             add sp,byte +0x6
003500  A1BC52             mov ax,[0x52bc]
003503  BA1A00             mov dx,0x1a
003506  F7E2               mul dx
003508  8BD8               mov bx,ax
00350a  C7873E530000       mov word [bx+0x533e],0x0
003510  C7873C530000       mov word [bx+0x533c],0x0
003516  E8F6F7             call 0x2d0f
003519  33FF               xor di,di
00351b  BE2B51             mov si,0x512b
00351e  EB33               jmp short 0x3553
003520  807C0A00           cmp byte [si+0xa],0x0
003524  7429               jz 0x354f
003526  837C0800           cmp word [si+0x8],byte +0x0
00352a  7423               jz 0x354f
00352c  FF7408             push word [si+0x8]
00352f  1E                 push ds
003530  56                 push si
003531  E8C4F4             call 0x29f8
003534  83C406             add sp,byte +0x6
003537  C744020000         mov word [si+0x2],0x0
00353c  C7040000           mov word [si],0x0
003540  C744060000         mov word [si+0x6],0x0
003545  C744040000         mov word [si+0x4],0x0
00354a  C744080000         mov word [si+0x8],0x0
00354f  47                 inc di
003550  83C60F             add si,byte +0xf
003553  83FF14             cmp di,byte +0x14
003556  72C8               jc 0x3520
003558  1F                 pop ds
003559  5F                 pop di
00355a  5E                 pop si
00355b  CB                 retf
00355c  1E                 push ds
00355d  B83427             mov ax,0x2734
003560  8ED8               mov ds,ax
003562  9AE3410000         call 0x0:0x41e3
003567  33C0               xor ax,ax
003569  50                 push ax
00356a  50                 push ax
00356b  9A85360000         call 0x0:0x3685
003570  59                 pop cx
003571  59                 pop cx
003572  1F                 pop ds
003573  CB                 retf
003574  55                 push bp
003575  8BEC               mov bp,sp
003577  56                 push si
003578  57                 push di
003579  1E                 push ds
00357a  B83427             mov ax,0x2734
00357d  8ED8               mov ds,ax
00357f  8B7E08             mov di,[bp+0x8]
003582  8B7606             mov si,[bp+0x6]
003585  0BF6               or si,si
003587  7C26               jl 0x35af
003589  0BFF               or di,di
00358b  7C22               jl 0x35af
00358d  8B1EB852           mov bx,[0x52b8]
003591  8B4702             mov ax,[bx+0x2]
003594  3B460A             cmp ax,[bp+0xa]
003597  7216               jc 0x35af
003599  8B4704             mov ax,[bx+0x4]
00359c  3B460C             cmp ax,[bp+0xc]
00359f  720E               jc 0x35af
0035a1  8B460A             mov ax,[bp+0xa]
0035a4  3BC6               cmp ax,si
0035a6  7C07               jl 0x35af
0035a8  8B460C             mov ax,[bp+0xc]
0035ab  3BC7               cmp ax,di
0035ad  7D08               jnl 0x35b7
0035af  C706D452F5FF       mov word [0x52d4],0xfff5
0035b5  EB36               jmp short 0x35ed
0035b7  8936ED52           mov [0x52ed],si
0035bb  893EEF52           mov [0x52ef],di
0035bf  8B460A             mov ax,[bp+0xa]
0035c2  A3F152             mov [0x52f1],ax
0035c5  8B460C             mov ax,[bp+0xc]
0035c8  A3F352             mov [0x52f3],ax
0035cb  8B460E             mov ax,[bp+0xe]
0035ce  A3F552             mov [0x52f5],ax
0035d1  50                 push ax
0035d2  FF760C             push word [bp+0xc]
0035d5  FF760A             push word [bp+0xa]
0035d8  57                 push di
0035d9  56                 push si
0035da  9A6C3F0000         call 0x0:0x3f6c
0035df  83C40A             add sp,byte +0xa
0035e2  33C0               xor ax,ax
0035e4  50                 push ax
0035e5  50                 push ax
0035e6  9A85360000         call 0x0:0x3685
0035eb  59                 pop cx
0035ec  59                 pop cx
0035ed  1F                 pop ds
0035ee  5F                 pop di
0035ef  5E                 pop si
0035f0  5D                 pop bp
0035f1  CB                 retf
0035f2  55                 push bp
0035f3  8BEC               mov bp,sp
0035f5  1E                 push ds
0035f6  B83427             mov ax,0x2734
0035f9  8ED8               mov ds,ax
0035fb  C45E06             les bx,[bp+0x6]
0035fe  06                 push es
0035ff  53                 push bx
003600  BBED52             mov bx,0x52ed
003603  1E                 push ds
003604  53                 push bx
003605  B90A00             mov cx,0xa
003608  9A40260000         call 0x0:0x2640
00360d  1F                 pop ds
00360e  5D                 pop bp
00360f  CB                 retf
003610  55                 push bp
003611  8BEC               mov bp,sp
003613  83EC04             sub sp,byte +0x4
003616  1E                 push ds
003617  B83427             mov ax,0x2734
00361a  8ED8               mov ds,ax
00361c  8B16FF52           mov dx,[0x52ff]
003620  A1FD52             mov ax,[0x52fd]
003623  8956FE             mov [bp-0x2],dx
003626  8946FC             mov [bp-0x4],ax
003629  33C0               xor ax,ax
00362b  50                 push ax
00362c  50                 push ax
00362d  9A70380000         call 0x0:0x3870
003632  59                 pop cx
003633  59                 pop cx
003634  A1F352             mov ax,[0x52f3]
003637  2B06EF52           sub ax,[0x52ef]
00363b  50                 push ax
00363c  A1F152             mov ax,[0x52f1]
00363f  2B06ED52           sub ax,[0x52ed]
003643  50                 push ax
003644  33C0               xor ax,ax
003646  50                 push ax
003647  50                 push ax
003648  9A97420000         call 0x0:0x4297
00364d  83C408             add sp,byte +0x8
003650  837EFC0C           cmp word [bp-0x4],byte +0xc
003654  7512               jnz 0x3668
003656  FF76FE             push word [bp-0x2]
003659  1E                 push ds
00365a  B80153             mov ax,0x5301
00365d  50                 push ax
00365e  9AC1380000         call 0x0:0x38c1
003663  83C406             add sp,byte +0x6
003666  EB0D               jmp short 0x3675
003668  FF76FE             push word [bp-0x2]
00366b  FF76FC             push word [bp-0x4]
00366e  9A70380000         call 0x0:0x3870
003673  59                 pop cx
003674  59                 pop cx
003675  33C0               xor ax,ax
003677  50                 push ax
003678  50                 push ax
003679  9A85360000         call 0x0:0x3685
00367e  59                 pop cx
00367f  59                 pop cx
003680  1F                 pop ds
003681  8BE5               mov sp,bp
003683  5D                 pop bp
003684  CB                 retf
003685  55                 push bp
003686  8BEC               mov bp,sp
003688  1E                 push ds
003689  B83427             mov ax,0x2734
00368c  8ED8               mov ds,ax
00368e  FF7608             push word [bp+0x8]
003691  FF7606             push word [bp+0x6]
003694  9AFA410000         call 0x0:0x41fa
003699  59                 pop cx
00369a  59                 pop cx
00369b  8B4606             mov ax,[bp+0x6]
00369e  A3E352             mov [0x52e3],ax
0036a1  8B4608             mov ax,[bp+0x8]
0036a4  A3E552             mov [0x52e5],ax
0036a7  1F                 pop ds
0036a8  5D                 pop bp
0036a9  CB                 retf
0036aa  55                 push bp
0036ab  8BEC               mov bp,sp
0036ad  1E                 push ds
0036ae  B83427             mov ax,0x2734
0036b1  8ED8               mov ds,ax
0036b3  A1E552             mov ax,[0x52e5]
0036b6  034608             add ax,[bp+0x8]
0036b9  50                 push ax
0036ba  A1E352             mov ax,[0x52e3]
0036bd  034606             add ax,[bp+0x6]
0036c0  50                 push ax
0036c1  0E                 push cs
0036c2  E8C0FF             call 0x3685
0036c5  59                 pop cx
0036c6  59                 pop cx
0036c7  1F                 pop ds
0036c8  5D                 pop bp
0036c9  CB                 retf
0036ca  1E                 push ds
0036cb  B83427             mov ax,0x2734
0036ce  8ED8               mov ds,ax
0036d0  A1E352             mov ax,[0x52e3]
0036d3  1F                 pop ds
0036d4  CB                 retf
0036d5  1E                 push ds
0036d6  B83427             mov ax,0x2734
0036d9  8ED8               mov ds,ax
0036db  A1E552             mov ax,[0x52e5]
0036de  1F                 pop ds
0036df  CB                 retf
0036e0  1E                 push ds
0036e1  B83427             mov ax,0x2734
0036e4  8ED8               mov ds,ax
0036e6  8B1EB852           mov bx,[0x52b8]
0036ea  8B4702             mov ax,[bx+0x2]
0036ed  1F                 pop ds
0036ee  CB                 retf
0036ef  1E                 push ds
0036f0  B83427             mov ax,0x2734
0036f3  8ED8               mov ds,ax
0036f5  8B1EB852           mov bx,[0x52b8]
0036f9  8B4704             mov ax,[bx+0x4]
0036fc  1F                 pop ds
0036fd  CB                 retf
0036fe  1E                 push ds
0036ff  B83427             mov ax,0x2734
003702  8ED8               mov ds,ax
003704  833EE75203         cmp word [0x52e7],byte +0x3
003709  7406               jz 0x3711
00370b  33D2               xor dx,dx
00370d  8BC2               mov ax,dx
00370f  EB0D               jmp short 0x371e
003711  A1BC52             mov ax,[0x52bc]
003714  BA1A00             mov dx,0x1a
003717  F7E2               mul dx
003719  052F53             add ax,0x532f
00371c  8CDA               mov dx,ds
00371e  1F                 pop ds
00371f  CB                 retf
003720  55                 push bp
003721  8BEC               mov bp,sp
003723  1E                 push ds
003724  B83427             mov ax,0x2734
003727  8ED8               mov ds,ax
003729  1E                 push ds
00372a  B89F54             mov ax,0x549f
00372d  50                 push ax
00372e  FF7606             push word [bp+0x6]
003731  9A35440000         call 0x0:0x4435
003736  59                 pop cx
003737  52                 push dx
003738  50                 push ax
003739  E87AEF             call 0x26b6
00373c  B89F54             mov ax,0x549f
00373f  8CDA               mov dx,ds
003741  1F                 pop ds
003742  5D                 pop bp
003743  CB                 retf
003744  55                 push bp
003745  8BEC               mov bp,sp
003747  1E                 push ds
003748  B83427             mov ax,0x2734
00374b  8ED8               mov ds,ax
00374d  FF7608             push word [bp+0x8]
003750  FF7606             push word [bp+0x6]
003753  9A17420000         call 0x0:0x4217
003758  59                 pop cx
003759  59                 pop cx
00375a  FF7608             push word [bp+0x8]
00375d  FF7606             push word [bp+0x6]
003760  0E                 push cs
003761  E821FF             call 0x3685
003764  59                 pop cx
003765  59                 pop cx
003766  1F                 pop ds
003767  5D                 pop bp
003768  CB                 retf
003769  55                 push bp
00376a  8BEC               mov bp,sp
00376c  1E                 push ds
00376d  B83427             mov ax,0x2734
003770  8ED8               mov ds,ax
003772  A1E552             mov ax,[0x52e5]
003775  034608             add ax,[bp+0x8]
003778  50                 push ax
003779  A1E352             mov ax,[0x52e3]
00377c  034606             add ax,[bp+0x6]
00377f  50                 push ax
003780  9A17420000         call 0x0:0x4217
003785  59                 pop cx
003786  59                 pop cx
003787  A1E552             mov ax,[0x52e5]
00378a  034608             add ax,[bp+0x8]
00378d  50                 push ax
00378e  A1E352             mov ax,[0x52e3]
003791  034606             add ax,[bp+0x6]
003794  50                 push ax
003795  0E                 push cs
003796  E8ECFE             call 0x3685
003799  59                 pop cx
00379a  59                 pop cx
00379b  1F                 pop ds
00379c  5D                 pop bp
00379d  CB                 retf
00379e  55                 push bp
00379f  8BEC               mov bp,sp
0037a1  1E                 push ds
0037a2  B83427             mov ax,0x2734
0037a5  8ED8               mov ds,ax
0037a7  C45E06             les bx,[bp+0x6]
0037aa  06                 push es
0037ab  53                 push bx
0037ac  BBF752             mov bx,0x52f7
0037af  1E                 push ds
0037b0  53                 push bx
0037b1  B90600             mov cx,0x6
0037b4  9A40260000         call 0x0:0x2640
0037b9  1F                 pop ds
0037ba  5D                 pop bp
0037bb  CB                 retf
0037bc  55                 push bp
0037bd  8BEC               mov bp,sp
0037bf  56                 push si
0037c0  57                 push di
0037c1  1E                 push ds
0037c2  B83427             mov ax,0x2734
0037c5  8ED8               mov ds,ax
0037c7  8B7E0A             mov di,[bp+0xa]
0037ca  8B7606             mov si,[bp+0x6]
0037cd  83FE04             cmp si,byte +0x4
0037d0  7705               ja 0x37d7
0037d2  83FF03             cmp di,byte +0x3
0037d5  7608               jna 0x37df
0037d7  C706D452F5FF       mov word [0x52d4],0xfff5
0037dd  EB19               jmp short 0x37f8
0037df  8936F752           mov [0x52f7],si
0037e3  8B4608             mov ax,[bp+0x8]
0037e6  A3F952             mov [0x52f9],ax
0037e9  893EFB52           mov [0x52fb],di
0037ed  57                 push di
0037ee  50                 push ax
0037ef  56                 push si
0037f0  9AF1440000         call 0x0:0x44f1
0037f5  83C406             add sp,byte +0x6
0037f8  1F                 pop ds
0037f9  5F                 pop di
0037fa  5E                 pop si
0037fb  5D                 pop bp
0037fc  CB                 retf
0037fd  55                 push bp
0037fe  8BEC               mov bp,sp
003800  56                 push si
003801  57                 push di
003802  1E                 push ds
003803  B83427             mov ax,0x2734
003806  8ED8               mov ds,ax
003808  8B7E08             mov di,[bp+0x8]
00380b  8B7606             mov si,[bp+0x6]
00380e  57                 push di
00380f  FF760A             push word [bp+0xa]
003812  57                 push di
003813  56                 push si
003814  9A34420000         call 0x0:0x4234
003819  83C408             add sp,byte +0x8
00381c  FF760C             push word [bp+0xc]
00381f  FF760A             push word [bp+0xa]
003822  57                 push di
003823  FF760A             push word [bp+0xa]
003826  9A34420000         call 0x0:0x4234
00382b  83C408             add sp,byte +0x8
00382e  FF760C             push word [bp+0xc]
003831  56                 push si
003832  FF760C             push word [bp+0xc]
003835  FF760A             push word [bp+0xa]
003838  9A34420000         call 0x0:0x4234
00383d  83C408             add sp,byte +0x8
003840  57                 push di
003841  56                 push si
003842  FF760C             push word [bp+0xc]
003845  56                 push si
003846  9A34420000         call 0x0:0x4234
00384b  83C408             add sp,byte +0x8
00384e  1F                 pop ds
00384f  5F                 pop di
003850  5E                 pop si
003851  5D                 pop bp
003852  CB                 retf
003853  55                 push bp
003854  8BEC               mov bp,sp
003856  1E                 push ds
003857  B83427             mov ax,0x2734
00385a  8ED8               mov ds,ax
00385c  8B16FF52           mov dx,[0x52ff]
003860  A1FD52             mov ax,[0x52fd]
003863  C45E06             les bx,[bp+0x6]
003866  26895702           mov [es:bx+0x2],dx
00386a  268907             mov [es:bx],ax
00386d  1F                 pop ds
00386e  5D                 pop bp
00386f  CB                 retf
003870  55                 push bp
003871  8BEC               mov bp,sp
003873  56                 push si
003874  1E                 push ds
003875  B83427             mov ax,0x2734
003878  8ED8               mov ds,ax
00387a  8B7606             mov si,[bp+0x6]
00387d  83FE0B             cmp si,byte +0xb
003880  7608               jna 0x388a
003882  C706D452F5FF       mov word [0x52d4],0xfff5
003888  EB13               jmp short 0x389d
00388a  8936FD52           mov [0x52fd],si
00388e  8B4608             mov ax,[bp+0x8]
003891  A3FF52             mov [0x52ff],ax
003894  50                 push ax
003895  56                 push si
003896  9A5F450000         call 0x0:0x455f
00389b  59                 pop cx
00389c  59                 pop cx
00389d  1F                 pop ds
00389e  5E                 pop si
00389f  5D                 pop bp
0038a0  CB                 retf
0038a1  55                 push bp
0038a2  8BEC               mov bp,sp
0038a4  56                 push si
0038a5  57                 push di
0038a6  1E                 push ds
0038a7  B83427             mov ax,0x2734
0038aa  8ED8               mov ds,ax
0038ac  56                 push si
0038ad  57                 push di
0038ae  BE0153             mov si,0x5301
0038b1  C47E06             les di,[bp+0x6]
0038b4  B90800             mov cx,0x8
0038b7  FC                 cld
0038b8  F3A4               rep movsb
0038ba  5F                 pop di
0038bb  5E                 pop si
0038bc  1F                 pop ds
0038bd  5F                 pop di
0038be  5E                 pop si
0038bf  5D                 pop bp
0038c0  CB                 retf
0038c1  55                 push bp
0038c2  8BEC               mov bp,sp
0038c4  56                 push si
0038c5  57                 push di
0038c6  1E                 push ds
0038c7  B83427             mov ax,0x2734
0038ca  8ED8               mov ds,ax
0038cc  9AE2430000         call 0x0:0x43e2
0038d1  3B460A             cmp ax,[bp+0xa]
0038d4  7308               jnc 0x38de
0038d6  C706D452F5FF       mov word [0x52d4],0xfff5
0038dc  EB33               jmp short 0x3911
0038de  C706FD520C00       mov word [0x52fd],0xc
0038e4  8B460A             mov ax,[bp+0xa]
0038e7  A3FF52             mov [0x52ff],ax
0038ea  56                 push si
0038eb  57                 push di
0038ec  8CD8               mov ax,ds
0038ee  8EC0               mov es,ax
0038f0  C57606             lds si,[bp+0x6]
0038f3  BF0153             mov di,0x5301
0038f6  B90800             mov cx,0x8
0038f9  FC                 cld
0038fa  F3A4               rep movsb
0038fc  8ED8               mov ds,ax
0038fe  5F                 pop di
0038ff  5E                 pop si
003900  FF760A             push word [bp+0xa]
003903  FF7608             push word [bp+0x8]
003906  FF7606             push word [bp+0x6]
003909  9A79400000         call 0x0:0x4079
00390e  83C406             add sp,byte +0x6
003911  1F                 pop ds
003912  5F                 pop di
003913  5E                 pop si
003914  5D                 pop bp
003915  CB                 retf
003916  55                 push bp
003917  8BEC               mov bp,sp
003919  A1D052             mov ax,[0x52d0]
00391c  99                 cwd
00391d  52                 push dx
00391e  50                 push ax
00391f  8B4604             mov ax,[bp+0x4]
003922  33D2               xor dx,dx
003924  52                 push dx
003925  50                 push ax
003926  A1CE52             mov ax,[0x52ce]
003929  99                 cwd
00392a  5B                 pop bx
00392b  59                 pop cx
00392c  9A08240000         call 0x0:0x2408
003931  52                 push dx
003932  50                 push ax
003933  9A78250000         call 0x0:0x2578
003938  5D                 pop bp
003939  C20200             ret 0x2
00393c  55                 push bp
00393d  8BEC               mov bp,sp
00393f  1E                 push ds
003940  B83427             mov ax,0x2734
003943  8ED8               mov ds,ax
003945  FF760E             push word [bp+0xe]
003948  E8CBFF             call 0x3916
00394b  50                 push ax
00394c  FF760E             push word [bp+0xe]
00394f  FF760C             push word [bp+0xc]
003952  FF760A             push word [bp+0xa]
003955  FF7608             push word [bp+0x8]
003958  FF7606             push word [bp+0x6]
00395b  9AFB420000         call 0x0:0x42fb
003960  83C40C             add sp,byte +0xc
003963  1F                 pop ds
003964  5D                 pop bp
003965  CB                 retf
003966  55                 push bp
003967  8BEC               mov bp,sp
003969  1E                 push ds
00396a  B83427             mov ax,0x2734
00396d  8ED8               mov ds,ax
00396f  FF760A             push word [bp+0xa]
003972  E8A1FF             call 0x3916
003975  50                 push ax
003976  FF760A             push word [bp+0xa]
003979  B86801             mov ax,0x168
00397c  50                 push ax
00397d  33C0               xor ax,ax
00397f  50                 push ax
003980  FF7608             push word [bp+0x8]
003983  FF7606             push word [bp+0x6]
003986  9AFB420000         call 0x0:0x42fb
00398b  83C40C             add sp,byte +0xc
00398e  1F                 pop ds
00398f  5D                 pop bp
003990  CB                 retf
003991  55                 push bp
003992  8BEC               mov bp,sp
003994  1E                 push ds
003995  B83427             mov ax,0x2734
003998  8ED8               mov ds,ax
00399a  A1CE52             mov ax,[0x52ce]
00399d  C45E06             les bx,[bp+0x6]
0039a0  268907             mov [es:bx],ax
0039a3  A1D052             mov ax,[0x52d0]
0039a6  C45E0A             les bx,[bp+0xa]
0039a9  268907             mov [es:bx],ax
0039ac  1F                 pop ds
0039ad  5D                 pop bp
0039ae  CB                 retf
0039af  55                 push bp
0039b0  8BEC               mov bp,sp
0039b2  1E                 push ds
0039b3  B83427             mov ax,0x2734
0039b6  8ED8               mov ds,ax
0039b8  8B4606             mov ax,[bp+0x6]
0039bb  A3CE52             mov [0x52ce],ax
0039be  8B4608             mov ax,[bp+0x8]
0039c1  A3D052             mov [0x52d0],ax
0039c4  1F                 pop ds
0039c5  5D                 pop bp
0039c6  CB                 retf
0039c7  55                 push bp
0039c8  8BEC               mov bp,sp
0039ca  1E                 push ds
0039cb  B83427             mov ax,0x2734
0039ce  8ED8               mov ds,ax
0039d0  FF760E             push word [bp+0xe]
0039d3  E840FF             call 0x3916
0039d6  50                 push ax
0039d7  FF760E             push word [bp+0xe]
0039da  FF760C             push word [bp+0xc]
0039dd  FF760A             push word [bp+0xa]
0039e0  FF7608             push word [bp+0x8]
0039e3  FF7606             push word [bp+0x6]
0039e6  9A68430000         call 0x0:0x4368
0039eb  83C40C             add sp,byte +0xc
0039ee  1F                 pop ds
0039ef  5D                 pop bp
0039f0  CB                 retf
0039f1  55                 push bp
0039f2  8BEC               mov bp,sp
0039f4  1E                 push ds
0039f5  B83427             mov ax,0x2734
0039f8  8ED8               mov ds,ax
0039fa  837E060F           cmp word [bp+0x6],byte +0xf
0039fe  7728               ja 0x3a28
003a00  8A4606             mov al,[bp+0x6]
003a03  A2E052             mov [0x52e0],al
003a06  837E0600           cmp word [bp+0x6],byte +0x0
003a0a  7507               jnz 0x3a13
003a0c  C6060A5300         mov byte [0x530a],0x0
003a11  EB0A               jmp short 0x3a1d
003a13  8B5E06             mov bx,[bp+0x6]
003a16  8A870A53           mov al,[bx+0x530a]
003a1a  A20A53             mov [0x530a],al
003a1d  A00A53             mov al,[0x530a]
003a20  98                 cbw
003a21  50                 push ax
003a22  9A72440000         call 0x0:0x4472
003a27  59                 pop cx
003a28  1F                 pop ds
003a29  5D                 pop bp
003a2a  CB                 retf
003a2b  1E                 push ds
003a2c  B83427             mov ax,0x2734
003a2f  8ED8               mov ds,ax
003a31  A0DE52             mov al,[0x52de]
003a34  B400               mov ah,0x0
003a36  1F                 pop ds
003a37  CB                 retf
003a38  1E                 push ds
003a39  B83427             mov ax,0x2734
003a3c  8ED8               mov ds,ax
003a3e  A0E052             mov al,[0x52e0]
003a41  B400               mov ah,0x0
003a43  1F                 pop ds
003a44  CB                 retf
003a45  55                 push bp
003a46  8BEC               mov bp,sp
003a48  83EC1A             sub sp,byte +0x1a
003a4b  56                 push si
003a4c  57                 push di
003a4d  1E                 push ds
003a4e  B83427             mov ax,0x2734
003a51  8ED8               mov ds,ax
003a53  C45E06             les bx,[bp+0x6]
003a56  8C46EC             mov [bp-0x14],es
003a59  895EEA             mov [bp-0x16],bx
003a5c  833EE75200         cmp word [0x52e7],byte +0x0
003a61  7503               jnz 0x3a66
003a63  EB7D               jmp short 0x3ae2
003a65  90                 nop
003a66  C45EEA             les bx,[bp-0x16]
003a69  26803F10           cmp byte [es:bx],0x10
003a6d  7605               jna 0x3a74
003a6f  B81000             mov ax,0x10
003a72  EB08               jmp short 0x3a7c
003a74  C45EEA             les bx,[bp-0x16]
003a77  268A07             mov al,[es:bx]
003a7a  B400               mov ah,0x0
003a7c  8946E8             mov [bp-0x18],ax
003a7f  C746E60000         mov word [bp-0x1a],0x0
003a84  EB21               jmp short 0x3aa7
003a86  C45EEA             les bx,[bp-0x16]
003a89  035EE6             add bx,[bp-0x1a]
003a8c  26807F01FF         cmp byte [es:bx+0x1],0xff
003a91  7E11               jng 0x3aa4
003a93  8B5EEA             mov bx,[bp-0x16]
003a96  035EE6             add bx,[bp-0x1a]
003a99  268A4701           mov al,[es:bx+0x1]
003a9d  8B5EE6             mov bx,[bp-0x1a]
003aa0  88870A53           mov [bx+0x530a],al
003aa4  FF46E6             inc word [bp-0x1a]
003aa7  8B46E6             mov ax,[bp-0x1a]
003aaa  3B46E8             cmp ax,[bp-0x18]
003aad  72D7               jc 0x3a86
003aaf  C45EEA             les bx,[bp-0x16]
003ab2  26807F01FF         cmp byte [es:bx+0x1],0xff
003ab7  7405               jz 0x3abe
003ab9  C606E05200         mov byte [0x52e0],0x0
003abe  56                 push si
003abf  57                 push di
003ac0  16                 push ss
003ac1  07                 pop es
003ac2  BE0953             mov si,0x5309
003ac5  8D7EEE             lea di,[bp-0x12]
003ac8  B91100             mov cx,0x11
003acb  FC                 cld
003acc  F3A4               rep movsb
003ace  5F                 pop di
003acf  5E                 pop si
003ad0  A0E952             mov al,[0x52e9]
003ad3  8846FF             mov [bp-0x1],al
003ad6  16                 push ss
003ad7  8D46EE             lea ax,[bp-0x12]
003ada  50                 push ax
003adb  9AD6440000         call 0x0:0x44d6
003ae0  59                 pop cx
003ae1  59                 pop cx
003ae2  1F                 pop ds
003ae3  5F                 pop di
003ae4  5E                 pop si
003ae5  8BE5               mov sp,bp
003ae7  5D                 pop bp
003ae8  CB                 retf
003ae9  55                 push bp
003aea  8BEC               mov bp,sp
003aec  56                 push si
003aed  1E                 push ds
003aee  B83427             mov ax,0x2734
003af1  8ED8               mov ds,ax
003af3  8B7606             mov si,[bp+0x6]
003af6  833EE75200         cmp word [0x52e7],byte +0x0
003afb  742B               jz 0x3b28
003afd  A00953             mov al,[0x5309]
003b00  B400               mov ah,0x0
003b02  48                 dec ax
003b03  3BC6               cmp ax,si
003b05  7221               jc 0x3b28
003b07  837E0800           cmp word [bp+0x8],byte +0x0
003b0b  7C1B               jl 0x3b28
003b0d  8A4608             mov al,[bp+0x8]
003b10  88840A53           mov [si+0x530a],al
003b14  0BF6               or si,si
003b16  7505               jnz 0x3b1d
003b18  C606E05200         mov byte [0x52e0],0x0
003b1d  FF7608             push word [bp+0x8]
003b20  56                 push si
003b21  9AB7440000         call 0x0:0x44b7
003b26  59                 pop cx
003b27  59                 pop cx
003b28  1F                 pop ds
003b29  5E                 pop si
003b2a  5D                 pop bp
003b2b  CB                 retf
003b2c  55                 push bp
003b2d  8BEC               mov bp,sp
003b2f  1E                 push ds
003b30  B83427             mov ax,0x2734
003b33  8ED8               mov ds,ax
003b35  C45E06             les bx,[bp+0x6]
003b38  06                 push es
003b39  53                 push bx
003b3a  BB0953             mov bx,0x5309
003b3d  1E                 push ds
003b3e  53                 push bx
003b3f  B91100             mov cx,0x11
003b42  9A40260000         call 0x0:0x2640
003b47  1F                 pop ds
003b48  5D                 pop bp
003b49  CB                 retf
003b4a  55                 push bp
003b4b  8BEC               mov bp,sp
003b4d  56                 push si
003b4e  1E                 push ds
003b4f  B83427             mov ax,0x2734
003b52  8ED8               mov ds,ax
003b54  FF760C             push word [bp+0xc]
003b57  FF760A             push word [bp+0xa]
003b5a  FF7608             push word [bp+0x8]
003b5d  FF7606             push word [bp+0x6]
003b60  9AC9400000         call 0x0:0x40c9
003b65  83C408             add sp,byte +0x8
003b68  8BF0               mov si,ax
003b6a  83FEFF             cmp si,byte -0x1
003b6d  7506               jnz 0x3b75
003b6f  C706D452F5FF       mov word [0x52d4],0xfff5
003b75  8BC6               mov ax,si
003b77  1F                 pop ds
003b78  5E                 pop si
003b79  5D                 pop bp
003b7a  CB                 retf
003b7b  55                 push bp
003b7c  8BEC               mov bp,sp
003b7e  4C                 dec sp
003b7f  4C                 dec sp
003b80  56                 push si
003b81  57                 push di
003b82  1E                 push ds
003b83  B83427             mov ax,0x2734
003b86  8ED8               mov ds,ax
003b88  C45E0A             les bx,[bp+0xa]
003b8b  268B07             mov ax,[es:bx]
003b8e  8946FE             mov [bp-0x2],ax
003b91  268B7702           mov si,[es:bx+0x2]
003b95  8BFE               mov di,si
003b97  8B1EB852           mov bx,[0x52b8]
003b9b  8B7704             mov si,[bx+0x4]
003b9e  8B4608             mov ax,[bp+0x8]
003ba1  0306EF52           add ax,[0x52ef]
003ba5  2BF0               sub si,ax
003ba7  3BF7               cmp si,di
003ba9  7602               jna 0x3bad
003bab  8BF7               mov si,di
003bad  8B4606             mov ax,[bp+0x6]
003bb0  0306ED52           add ax,[0x52ed]
003bb4  0346FE             add ax,[bp-0x2]
003bb7  8B1EB852           mov bx,[0x52b8]
003bbb  3B4702             cmp ax,[bx+0x2]
003bbe  7739               ja 0x3bf9
003bc0  8B4606             mov ax,[bp+0x6]
003bc3  0306ED52           add ax,[0x52ed]
003bc7  7C30               jl 0x3bf9
003bc9  0BF6               or si,si
003bcb  722C               jc 0x3bf9
003bcd  8B4608             mov ax,[bp+0x8]
003bd0  0306EF52           add ax,[0x52ef]
003bd4  7C23               jl 0x3bf9
003bd6  C45E0A             les bx,[bp+0xa]
003bd9  26897702           mov [es:bx+0x2],si
003bdd  FF760E             push word [bp+0xe]
003be0  FF760C             push word [bp+0xc]
003be3  53                 push bx
003be4  FF7608             push word [bp+0x8]
003be7  FF7606             push word [bp+0x6]
003bea  9A08470000         call 0x0:0x4708
003bef  83C40A             add sp,byte +0xa
003bf2  C45E0A             les bx,[bp+0xa]
003bf5  26897F02           mov [es:bx+0x2],di
003bf9  1F                 pop ds
003bfa  5F                 pop di
003bfb  5E                 pop si
003bfc  8BE5               mov sp,bp
003bfe  5D                 pop bp
003bff  CB                 retf
003c00  55                 push bp
003c01  8BEC               mov bp,sp
003c03  1E                 push ds
003c04  B83427             mov ax,0x2734
003c07  8ED8               mov ds,ax
003c09  C45E06             les bx,[bp+0x6]
003c0c  06                 push es
003c0d  53                 push bx
003c0e  BB1A53             mov bx,0x531a
003c11  1E                 push ds
003c12  53                 push bx
003c13  B90A00             mov cx,0xa
003c16  9A40260000         call 0x0:0x2640
003c1b  1F                 pop ds
003c1c  5D                 pop bp
003c1d  CB                 retf
003c1e  55                 push bp
003c1f  8BEC               mov bp,sp
003c21  1E                 push ds
003c22  B83427             mov ax,0x2734
003c25  8ED8               mov ds,ax
003c27  FF7608             push word [bp+0x8]
003c2a  FF7606             push word [bp+0x6]
003c2d  FF36E552           push word [0x52e5]
003c31  FF36E352           push word [0x52e3]
003c35  9A8F450000         call 0x0:0x458f
003c3a  83C408             add sp,byte +0x8
003c3d  833E205300         cmp word [0x5320],byte +0x0
003c42  7523               jnz 0x3c67
003c44  833E1C5300         cmp word [0x531c],byte +0x0
003c49  751C               jnz 0x3c67
003c4b  FF36E552           push word [0x52e5]
003c4f  FF7608             push word [bp+0x8]
003c52  FF7606             push word [bp+0x6]
003c55  9A3C460000         call 0x0:0x463c
003c5a  59                 pop cx
003c5b  59                 pop cx
003c5c  0306E352           add ax,[0x52e3]
003c60  50                 push ax
003c61  0E                 push cs
003c62  E820FA             call 0x3685
003c65  59                 pop cx
003c66  59                 pop cx
003c67  1F                 pop ds
003c68  5D                 pop bp
003c69  CB                 retf
003c6a  55                 push bp
003c6b  8BEC               mov bp,sp
003c6d  56                 push si
003c6e  57                 push di
003c6f  1E                 push ds
003c70  B83427             mov ax,0x2734
003c73  8ED8               mov ds,ax
003c75  8B7E08             mov di,[bp+0x8]
003c78  8B7606             mov si,[bp+0x6]
003c7b  0BF6               or si,si
003c7d  7C0E               jl 0x3c8d
003c7f  83FE02             cmp si,byte +0x2
003c82  7F09               jg 0x3c8d
003c84  0BFF               or di,di
003c86  7C05               jl 0x3c8d
003c88  83FF02             cmp di,byte +0x2
003c8b  7E08               jng 0x3c95
003c8d  C706D452F5FF       mov word [0x52d4],0xfff5
003c93  EB11               jmp short 0x3ca6
003c95  89362053           mov [0x5320],si
003c99  893E2253           mov [0x5322],di
003c9d  57                 push di
003c9e  56                 push si
003c9f  9AAC400000         call 0x0:0x40ac
003ca4  59                 pop cx
003ca5  59                 pop cx
003ca6  1F                 pop ds
003ca7  5F                 pop di
003ca8  5E                 pop si
003ca9  5D                 pop bp
003caa  CB                 retf
003cab  55                 push bp
003cac  8BEC               mov bp,sp
003cae  83EC0C             sub sp,byte +0xc
003cb1  56                 push si
003cb2  57                 push di
003cb3  1E                 push ds
003cb4  B83427             mov ax,0x2734
003cb7  8ED8               mov ds,ax
003cb9  8B7606             mov si,[bp+0x6]
003cbc  8B1EB852           mov bx,[0x52b8]
003cc0  807F0103           cmp byte [bx+0x1],0x3
003cc4  7503               jnz 0x3cc9
003cc6  E98201             jmp 0x3e4b
003cc9  0BF6               or si,si
003ccb  7503               jnz 0x3cd0
003ccd  E97B01             jmp 0x3e4b
003cd0  0BF6               or si,si
003cd2  7C06               jl 0x3cda
003cd4  3B362951           cmp si,[0x5129]
003cd8  7E09               jng 0x3ce3
003cda  C706D452F2FF       mov word [0x52d4],0xfff2
003ce0  E96101             jmp 0x3e44
003ce3  3B361A53           cmp si,[0x531a]
003ce7  7503               jnz 0x3cec
003ce9  E95F01             jmp 0x3e4b
003cec  8BC6               mov ax,si
003cee  48                 dec ax
003cef  BA0F00             mov dx,0xf
003cf2  F7E2               mul dx
003cf4  8BF8               mov di,ax
003cf6  81C72B51           add di,0x512b
003cfa  3B36EB52           cmp si,[0x52eb]
003cfe  7503               jnz 0x3d03
003d00  E92E01             jmp 0x3e31
003d03  A1EB52             mov ax,[0x52eb]
003d06  48                 dec ax
003d07  BA0F00             mov dx,0xf
003d0a  F7E2               mul dx
003d0c  8BD8               mov bx,ax
003d0e  83BF335100         cmp word [bx+0x5133],byte +0x0
003d13  7437               jz 0x3d4c
003d15  A1EB52             mov ax,[0x52eb]
003d18  48                 dec ax
003d19  BA0F00             mov dx,0xf
003d1c  F7E2               mul dx
003d1e  052B51             add ax,0x512b
003d21  8946FE             mov [bp-0x2],ax
003d24  8BD8               mov bx,ax
003d26  FF7708             push word [bx+0x8]
003d29  1E                 push ds
003d2a  50                 push ax
003d2b  E8CAEC             call 0x29f8
003d2e  83C406             add sp,byte +0x6
003d31  8B5EFE             mov bx,[bp-0x2]
003d34  C747020000         mov word [bx+0x2],0x0
003d39  C7070000           mov word [bx],0x0
003d3d  C747060000         mov word [bx+0x6],0x0
003d42  C747040000         mov word [bx+0x4],0x0
003d47  C747080000         mov word [bx+0x8],0x0
003d4c  8B4504             mov ax,[di+0x4]
003d4f  0B4506             or ax,[di+0x6]
003d52  7403               jz 0x3d57
003d54  E9D600             jmp 0x3e2d
003d57  1E                 push ds
003d58  B8C050             mov ax,0x50c0
003d5b  50                 push ax
003d5c  1E                 push ds
003d5d  8BC7               mov ax,di
003d5f  050A00             add ax,0xa
003d62  50                 push ax
003d63  1E                 push ds
003d64  B81657             mov ax,0x5716
003d67  50                 push ax
003d68  E8C9E9             call 0x2734
003d6b  1E                 push ds
003d6c  B8D650             mov ax,0x50d6
003d6f  50                 push ax
003d70  1E                 push ds
003d71  B8C050             mov ax,0x50c0
003d74  50                 push ax
003d75  16                 push ss
003d76  8D46F4             lea ax,[bp-0xc]
003d79  50                 push ax
003d7a  B8F3FF             mov ax,0xfff3
003d7d  50                 push ax
003d7e  E818F0             call 0x2d99
003d81  0BC0               or ax,ax
003d83  7413               jz 0x3d98
003d85  833ED452FD         cmp word [0x52d4],byte -0x3
003d8a  7403               jz 0x3d8f
003d8c  E9B500             jmp 0x3e44
003d8f  C706D452F8FF       mov word [0x52d4],0xfff8
003d95  E9AC00             jmp 0x3e44
003d98  8B46F4             mov ax,[bp-0xc]
003d9b  051000             add ax,0x10
003d9e  50                 push ax
003d9f  16                 push ss
003da0  8D46F6             lea ax,[bp-0xa]
003da3  50                 push ax
003da4  E81FEC             call 0x29c6
003da7  83C406             add sp,byte +0x6
003daa  0BC0               or ax,ax
003dac  740C               jz 0x3dba
003dae  E8C1E9             call 0x2772
003db1  C706D452F7FF       mov word [0x52d4],0xfff7
003db7  E98A00             jmp 0x3e44
003dba  8B56F8             mov dx,[bp-0x8]
003dbd  8B46F6             mov ax,[bp-0xa]
003dc0  050F00             add ax,0xf
003dc3  B104               mov cl,0x4
003dc5  D3E8               shr ax,cl
003dc7  03D0               add dx,ax
003dc9  33C0               xor ax,ax
003dcb  8956FC             mov [bp-0x4],dx
003dce  8946FA             mov [bp-0x6],ax
003dd1  50                 push ax
003dd2  FF76F4             push word [bp-0xc]
003dd5  52                 push dx
003dd6  50                 push ax
003dd7  E8E8E9             call 0x27c2
003dda  0BC0               or ax,ax
003ddc  7414               jz 0x3df2
003dde  8B46F4             mov ax,[bp-0xc]
003de1  051000             add ax,0x10
003de4  50                 push ax
003de5  16                 push ss
003de6  8D46F6             lea ax,[bp-0xa]
003de9  50                 push ax
003dea  E80BEC             call 0x29f8
003ded  83C406             add sp,byte +0x6
003df0  EB52               jmp short 0x3e44
003df2  E87DE9             call 0x2772
003df5  FF76FC             push word [bp-0x4]
003df8  FF76FA             push word [bp-0x6]
003dfb  0E                 push cs
003dfc  E829ED             call 0x2b28
003dff  59                 pop cx
003e00  59                 pop cx
003e01  3BC6               cmp ax,si
003e03  7414               jz 0x3e19
003e05  8B46F4             mov ax,[bp-0xc]
003e08  051000             add ax,0x10
003e0b  50                 push ax
003e0c  16                 push ss
003e0d  8D46F6             lea ax,[bp-0xa]
003e10  50                 push ax
003e11  E8E4EB             call 0x29f8
003e14  83C406             add sp,byte +0x6
003e17  EB25               jmp short 0x3e3e
003e19  8B56F8             mov dx,[bp-0x8]
003e1c  8B46F6             mov ax,[bp-0xa]
003e1f  895502             mov [di+0x2],dx
003e22  8905               mov [di],ax
003e24  8B46F4             mov ax,[bp-0xc]
003e27  051000             add ax,0x10
003e2a  894508             mov [di+0x8],ax
003e2d  8936EB52           mov [0x52eb],si
003e31  C45D04             les bx,[di+0x4]
003e34  8C06D852           mov [0x52d8],es
003e38  891ED652           mov [0x52d6],bx
003e3c  EB0D               jmp short 0x3e4b
003e3e  C706D452F3FF       mov word [0x52d4],0xfff3
003e44  33F6               xor si,si
003e46  C7460A0100         mov word [bp+0xa],0x1
003e4b  89361A53           mov [0x531a],si
003e4f  8B4608             mov ax,[bp+0x8]
003e52  A31C53             mov [0x531c],ax
003e55  8B460A             mov ax,[bp+0xa]
003e58  A31E53             mov [0x531e],ax
003e5b  50                 push ax
003e5c  FF7608             push word [bp+0x8]
003e5f  56                 push si
003e60  9AC5450000         call 0x0:0x45c5
003e65  83C406             add sp,byte +0x6
003e68  1F                 pop ds
003e69  5F                 pop di
003e6a  5E                 pop si
003e6b  8BE5               mov sp,bp
003e6d  5D                 pop bp
003e6e  CB                 retf
003e6f  55                 push bp
003e70  8BEC               mov bp,sp
003e72  1E                 push ds
003e73  B83427             mov ax,0x2734
003e76  8ED8               mov ds,ax
003e78  8B1EB852           mov bx,[0x52b8]
003e7c  8B4702             mov ax,[bx+0x2]
003e7f  3B4606             cmp ax,[bp+0x6]
003e82  722C               jc 0x3eb0
003e84  8B4702             mov ax,[bx+0x2]
003e87  3B4608             cmp ax,[bp+0x8]
003e8a  7224               jc 0x3eb0
003e8c  8B4704             mov ax,[bx+0x4]
003e8f  3B460A             cmp ax,[bp+0xa]
003e92  721C               jc 0x3eb0
003e94  8B4704             mov ax,[bx+0x4]
003e97  3B460C             cmp ax,[bp+0xc]
003e9a  7214               jc 0x3eb0
003e9c  FF760C             push word [bp+0xc]
003e9f  FF760A             push word [bp+0xa]
003ea2  FF7608             push word [bp+0x8]
003ea5  FF7606             push word [bp+0x6]
003ea8  9A16460000         call 0x0:0x4616
003ead  83C408             add sp,byte +0x8
003eb0  C7061E530000       mov word [0x531e],0x0
003eb6  1F                 pop ds
003eb7  5D                 pop bp
003eb8  CB                 retf
003eb9  55                 push bp
003eba  8BEC               mov bp,sp
003ebc  1E                 push ds
003ebd  B83427             mov ax,0x2734
003ec0  8ED8               mov ds,ax
003ec2  9A69460000         call 0x0:0x4669
003ec7  1F                 pop ds
003ec8  5D                 pop bp
003ec9  CB                 retf
003eca  06                 push es
003ecb  53                 push bx
003ecc  CB                 retf
003ecd  803E2557FF         cmp byte [0x5725],0xff
003ed2  7537               jnz 0x3f0b
003ed4  803EBE50A5         cmp byte [0x50be],0xa5
003ed9  7506               jnz 0x3ee1
003edb  C606255700         mov byte [0x5725],0x0
003ee0  C3                 ret
003ee1  B40F               mov ah,0xf
003ee3  CD10               int 0x10
003ee5  A22557             mov [0x5725],al
003ee8  B84000             mov ax,0x40
003eeb  8EC0               mov es,ax
003eed  BB1000             mov bx,0x10
003ef0  268A07             mov al,[es:bx]
003ef3  A22657             mov [0x5726],al
003ef6  803E1E5705         cmp byte [0x571e],0x5
003efb  740E               jz 0x3f0b
003efd  803E1E5707         cmp byte [0x571e],0x7
003f02  7407               jz 0x3f0b
003f04  24CF               and al,0xcf
003f06  0C20               or al,0x20
003f08  268807             mov [es:bx],al
003f0b  C3                 ret
003f0c  55                 push bp
003f0d  8BEC               mov bp,sp
003f0f  1E                 push ds
003f10  2E8E1EC701         mov ds,[cs:0x1c7]
003f15  56                 push si
003f16  57                 push di
003f17  BE0600             mov si,0x6
003f1a  FF1E5752           call far [0x5257]
003f1e  5F                 pop di
003f1f  5E                 pop si
003f20  1F                 pop ds
003f21  5D                 pop bp
003f22  CB                 retf
003f23  C6062557FF         mov byte [0x5725],0xff
003f28  55                 push bp
003f29  8BEC               mov bp,sp
003f2b  1E                 push ds
003f2c  2E8E1EC701         mov ds,[cs:0x1c7]
003f31  56                 push si
003f32  57                 push di
003f33  33C0               xor ax,ax
003f35  8A2E1F57           mov ch,[0x571f]
003f39  803E1E5705         cmp byte [0x571e],0x5
003f3e  7502               jnz 0x3f42
003f40  B503               mov ch,0x3
003f42  8A0E1D57           mov cl,[0x571d]
003f46  C45E06             les bx,[bp+0x6]
003f49  B401               mov ah,0x1
003f4b  26807F1600         cmp byte [es:bx+0x16],0x0
003f50  7506               jnz 0x3f58
003f52  32E4               xor ah,ah
003f54  C41E5B52           les bx,[0x525b]
003f58  BE0000             mov si,0x0
003f5b  FF1E5752           call far [0x5257]
003f5f  891EDA52           mov [0x52da],bx
003f63  8C06DC52           mov [0x52dc],es
003f67  5F                 pop di
003f68  5E                 pop si
003f69  1F                 pop ds
003f6a  5D                 pop bp
003f6b  CB                 retf
003f6c  55                 push bp
003f6d  8BEC               mov bp,sp
003f6f  1E                 push ds
003f70  2E8E1EC701         mov ds,[cs:0x1c7]
003f75  56                 push si
003f76  57                 push di
003f77  8B4606             mov ax,[bp+0x6]
003f7a  8B5E08             mov bx,[bp+0x8]
003f7d  8B4E0A             mov cx,[bp+0xa]
003f80  8B560C             mov dx,[bp+0xc]
003f83  807E0E00           cmp byte [bp+0xe],0x0
003f87  7503               jnz 0x3f8c
003f89  80CC80             or ah,0x80
003f8c  BE3800             mov si,0x38
003f8f  FF1E5752           call far [0x5257]
003f93  5F                 pop di
003f94  5E                 pop si
003f95  1F                 pop ds
003f96  5D                 pop bp
003f97  CB                 retf
003f98  55                 push bp
003f99  8BEC               mov bp,sp
003f9b  1E                 push ds
003f9c  2E8E1EC701         mov ds,[cs:0x1c7]
003fa1  56                 push si
003fa2  57                 push di
003fa3  E827FF             call 0x3ecd
003fa6  8A4606             mov al,[bp+0x6]
003fa9  3C0A               cmp al,0xa
003fab  7311               jnc 0x3fbe
003fad  A21D57             mov [0x571d],al
003fb0  FF362357           push word [0x5723]
003fb4  FF362157           push word [0x5721]
003fb8  0E                 push cs
003fb9  E86CFF             call 0x3f28
003fbc  58                 pop ax
003fbd  58                 pop ax
003fbe  C41E2157           les bx,[0x5721]
003fc2  BE0200             mov si,0x2
003fc5  FF1E5752           call far [0x5257]
003fc9  5F                 pop di
003fca  5E                 pop si
003fcb  1F                 pop ds
003fcc  5D                 pop bp
003fcd  CB                 retf
003fce  55                 push bp
003fcf  8BEC               mov bp,sp
003fd1  1E                 push ds
003fd2  2E8E1EC701         mov ds,[cs:0x1c7]
003fd7  56                 push si
003fd8  57                 push di
003fd9  803E2557FF         cmp byte [0x5725],0xff
003fde  7423               jz 0x4003
003fe0  BE0600             mov si,0x6
003fe3  FF1E5752           call far [0x5257]
003fe7  803EBE50A5         cmp byte [0x50be],0xa5
003fec  7415               jz 0x4003
003fee  B84000             mov ax,0x40
003ff1  8EC0               mov es,ax
003ff3  BB1000             mov bx,0x10
003ff6  A02657             mov al,[0x5726]
003ff9  268807             mov [es:bx],al
003ffc  32E4               xor ah,ah
003ffe  A02557             mov al,[0x5725]
004001  CD10               int 0x10
004003  C6062557FF         mov byte [0x5725],0xff
004008  5F                 pop di
004009  5E                 pop si
00400a  1F                 pop ds
00400b  5D                 pop bp
00400c  CB                 retf
00400d  55                 push bp
00400e  8BEC               mov bp,sp
004010  1E                 push ds
004011  2E8E1EC701         mov ds,[cs:0x1c7]
004016  56                 push si
004017  57                 push di
004018  8A4606             mov al,[bp+0x6]
00401b  32E4               xor ah,ah
00401d  50                 push ax
00401e  BE3200             mov si,0x32
004021  FF1E5752           call far [0x5257]
004025  268B5F0C           mov bx,[es:bx+0xc]
004029  EB21               jmp short 0x404c
00402b  5F                 pop di
00402c  5E                 pop si
00402d  1F                 pop ds
00402e  5D                 pop bp
00402f  CB                 retf
004030  55                 push bp
004031  8BEC               mov bp,sp
004033  1E                 push ds
004034  2E8E1EC701         mov ds,[cs:0x1c7]
004039  56                 push si
00403a  57                 push di
00403b  8A4606             mov al,[bp+0x6]
00403e  32E4               xor ah,ah
004040  50                 push ax
004041  BE3200             mov si,0x32
004044  FF1E5752           call far [0x5257]
004048  268B5F0A           mov bx,[es:bx+0xa]
00404c  58                 pop ax
00404d  0E                 push cs
00404e  E879FE             call 0x3eca
004051  5F                 pop di
004052  5E                 pop si
004053  1F                 pop ds
004054  5D                 pop bp
004055  CB                 retf
004056  55                 push bp
004057  8BEC               mov bp,sp
004059  1E                 push ds
00405a  2E8E1EC701         mov ds,[cs:0x1c7]
00405f  56                 push si
004060  57                 push di
004061  8A4606             mov al,[bp+0x6]
004064  32E4               xor ah,ah
004066  50                 push ax
004067  BE3200             mov si,0x32
00406a  FF1E5752           call far [0x5257]
00406e  268B5F0E           mov bx,[es:bx+0xe]
004072  EBD8               jmp short 0x404c
004074  5F                 pop di
004075  5E                 pop si
004076  1F                 pop ds
004077  5D                 pop bp
004078  CB                 retf
004079  55                 push bp
00407a  8BEC               mov bp,sp
00407c  1E                 push ds
00407d  2E8E1EC701         mov ds,[cs:0x1c7]
004082  56                 push si
004083  57                 push di
004084  8A660A             mov ah,[bp+0xa]
004087  8826DF52           mov [0x52df],ah
00408b  A0DE52             mov al,[0x52de]
00408e  BE1E00             mov si,0x1e
004091  FF1E5752           call far [0x5257]
004095  C606E2520C         mov byte [0x52e2],0xc
00409a  C45E06             les bx,[bp+0x6]
00409d  B8FFFF             mov ax,0xffff
0040a0  BE2000             mov si,0x20
0040a3  FF1E5752           call far [0x5257]
0040a7  5F                 pop di
0040a8  5E                 pop si
0040a9  1F                 pop ds
0040aa  5D                 pop bp
0040ab  CB                 retf
0040ac  55                 push bp
0040ad  8BEC               mov bp,sp
0040af  1E                 push ds
0040b0  2E8E1EC701         mov ds,[cs:0x1c7]
0040b5  56                 push si
0040b6  57                 push di
0040b7  8A6606             mov ah,[bp+0x6]
0040ba  8A4608             mov al,[bp+0x8]
0040bd  BE2A00             mov si,0x2a
0040c0  FF1E5752           call far [0x5257]
0040c4  5F                 pop di
0040c5  5E                 pop si
0040c6  1F                 pop ds
0040c7  5D                 pop bp
0040c8  CB                 retf
0040c9  55                 push bp
0040ca  8BEC               mov bp,sp
0040cc  1E                 push ds
0040cd  2E8E1EC701         mov ds,[cs:0x1c7]
0040d2  56                 push si
0040d3  57                 push di
0040d4  8B460A             mov ax,[bp+0xa]
0040d7  2B4606             sub ax,[bp+0x6]
0040da  7902               jns 0x40de
0040dc  F7D8               neg ax
0040de  40                 inc ax
0040df  050700             add ax,0x7
0040e2  D1E8               shr ax,1
0040e4  D1E8               shr ax,1
0040e6  D1E8               shr ax,1
0040e8  50                 push ax
0040e9  BE3200             mov si,0x32
0040ec  FF1E5752           call far [0x5257]
0040f0  268B5F08           mov bx,[es:bx+0x8]
0040f4  0E                 push cs
0040f5  E8D2FD             call 0x3eca
0040f8  5B                 pop bx
0040f9  F7E3               mul bx
0040fb  8B4E0C             mov cx,[bp+0xc]
0040fe  2B4E08             sub cx,[bp+0x8]
004101  7902               jns 0x4105
004103  F7D9               neg cx
004105  41                 inc cx
004106  F7E1               mul cx
004108  050600             add ax,0x6
00410b  7204               jc 0x4111
00410d  23D2               and dx,dx
00410f  7404               jz 0x4115
004111  33C0               xor ax,ax
004113  8BD0               mov dx,ax
004115  5F                 pop di
004116  5E                 pop si
004117  1F                 pop ds
004118  5D                 pop bp
004119  CB                 retf
00411a  55                 push bp
00411b  8BEC               mov bp,sp
00411d  1E                 push ds
00411e  2E8E1EC701         mov ds,[cs:0x1c7]
004123  56                 push si
004124  57                 push di
004125  C6061C57FF         mov byte [0x571c],0xff
00412a  C6061D5700         mov byte [0x571d],0x0
00412f  C6061F570A         mov byte [0x571f],0xa
004134  C47E0A             les di,[bp+0xa]
004137  268A05             mov al,[es:di]
00413a  A21E57             mov [0x571e],al
00413d  22C0               and al,al
00413f  750E               jnz 0x414f
004141  83C504             add bp,byte +0x4
004144  E85500             call 0x419c
004147  83ED04             sub bp,byte +0x4
00414a  A01C57             mov al,[0x571c]
00414d  EB25               jmp short 0x4174
00414f  C47E0E             les di,[bp+0xe]
004152  268A05             mov al,[es:di]
004155  A21D57             mov [0x571d],al
004158  C47E0A             les di,[bp+0xa]
00415b  268A1D             mov bl,[es:di]
00415e  22DB               and bl,bl
004160  781A               js 0x417c
004162  32FF               xor bh,bh
004164  2E8A874747         mov al,[cs:bx+0x4747]
004169  A21F57             mov [0x571f],al
00416c  2E8A872B47         mov al,[cs:bx+0x472b]
004171  A21C57             mov [0x571c],al
004174  C47E06             les di,[bp+0x6]
004177  32E4               xor ah,ah
004179  268905             mov [es:di],ax
00417c  5F                 pop di
00417d  5E                 pop si
00417e  1F                 pop ds
00417f  5D                 pop bp
004180  CB                 retf
004181  55                 push bp
004182  8BEC               mov bp,sp
004184  1E                 push ds
004185  2E8E1EC701         mov ds,[cs:0x1c7]
00418a  56                 push si
00418b  57                 push di
00418c  FF361C57           push word [0x571c]
004190  E80900             call 0x419c
004193  8F061C57           pop word [0x571c]
004197  5F                 pop di
004198  5E                 pop si
004199  1F                 pop ds
00419a  5D                 pop bp
00419b  CB                 retf
00419c  55                 push bp
00419d  E8B505             call 0x4755
0041a0  5D                 pop bp
0041a1  C47E06             les di,[bp+0x6]
0041a4  A01E57             mov al,[0x571e]
0041a7  32E4               xor ah,ah
0041a9  3CFF               cmp al,0xff
0041ab  7502               jnz 0x41af
0041ad  8AE0               mov ah,al
0041af  268905             mov [es:di],ax
0041b2  32E4               xor ah,ah
0041b4  A01D57             mov al,[0x571d]
0041b7  C47E0A             les di,[bp+0xa]
0041ba  268905             mov [es:di],ax
0041bd  C3                 ret
0041be  55                 push bp
0041bf  8BEC               mov bp,sp
0041c1  1E                 push ds
0041c2  2E8E1EC701         mov ds,[cs:0x1c7]
0041c7  56                 push si
0041c8  57                 push di
0041c9  E801FD             call 0x3ecd
0041cc  C45E06             les bx,[bp+0x6]
0041cf  891E2157           mov [0x5721],bx
0041d3  8C062357           mov [0x5723],es
0041d7  BE0200             mov si,0x2
0041da  FF1E5752           call far [0x5257]
0041de  5F                 pop di
0041df  5E                 pop si
0041e0  1F                 pop ds
0041e1  5D                 pop bp
0041e2  CB                 retf
0041e3  55                 push bp
0041e4  8BEC               mov bp,sp
0041e6  1E                 push ds
0041e7  2E8E1EC701         mov ds,[cs:0x1c7]
0041ec  56                 push si
0041ed  57                 push di
0041ee  BE0400             mov si,0x4
0041f1  FF1E5752           call far [0x5257]
0041f5  5F                 pop di
0041f6  5E                 pop si
0041f7  1F                 pop ds
0041f8  5D                 pop bp
0041f9  CB                 retf
0041fa  55                 push bp
0041fb  8BEC               mov bp,sp
0041fd  1E                 push ds
0041fe  2E8E1EC701         mov ds,[cs:0x1c7]
004203  56                 push si
004204  57                 push di
004205  8B4606             mov ax,[bp+0x6]
004208  8B5E08             mov bx,[bp+0x8]
00420b  BE0800             mov si,0x8
00420e  FF1E5752           call far [0x5257]
004212  5F                 pop di
004213  5E                 pop si
004214  1F                 pop ds
004215  5D                 pop bp
004216  CB                 retf
004217  55                 push bp
004218  8BEC               mov bp,sp
00421a  1E                 push ds
00421b  2E8E1EC701         mov ds,[cs:0x1c7]
004220  56                 push si
004221  57                 push di
004222  8B4606             mov ax,[bp+0x6]
004225  8B5E08             mov bx,[bp+0x8]
004228  BE0A00             mov si,0xa
00422b  FF1E5752           call far [0x5257]
00422f  5F                 pop di
004230  5E                 pop si
004231  1F                 pop ds
004232  5D                 pop bp
004233  CB                 retf
004234  55                 push bp
004235  8BEC               mov bp,sp
004237  1E                 push ds
004238  2E8E1EC701         mov ds,[cs:0x1c7]
00423d  56                 push si
00423e  57                 push di
00423f  8B4606             mov ax,[bp+0x6]
004242  8B5E08             mov bx,[bp+0x8]
004245  8B4E0A             mov cx,[bp+0xa]
004248  8B560C             mov dx,[bp+0xc]
00424b  BE0C00             mov si,0xc
00424e  FF1E5752           call far [0x5257]
004252  5F                 pop di
004253  5E                 pop si
004254  1F                 pop ds
004255  5D                 pop bp
004256  CB                 retf
004257  55                 push bp
004258  8BEC               mov bp,sp
00425a  1E                 push ds
00425b  2E8E1EC701         mov ds,[cs:0x1c7]
004260  56                 push si
004261  57                 push di
004262  8B4E06             mov cx,[bp+0x6]
004265  C45E08             les bx,[bp+0x8]
004268  B80600             mov ax,0x6
00426b  BE0E00             mov si,0xe
00426e  FF1E5752           call far [0x5257]
004272  5F                 pop di
004273  5E                 pop si
004274  1F                 pop ds
004275  5D                 pop bp
004276  CB                 retf
004277  55                 push bp
004278  8BEC               mov bp,sp
00427a  1E                 push ds
00427b  2E8E1EC701         mov ds,[cs:0x1c7]
004280  56                 push si
004281  57                 push di
004282  8B4E06             mov cx,[bp+0x6]
004285  C45E08             les bx,[bp+0x8]
004288  B80700             mov ax,0x7
00428b  BE0E00             mov si,0xe
00428e  FF1E5752           call far [0x5257]
004292  5F                 pop di
004293  5E                 pop si
004294  1F                 pop ds
004295  5D                 pop bp
004296  CB                 retf
004297  55                 push bp
004298  8BEC               mov bp,sp
00429a  1E                 push ds
00429b  2E8E1EC701         mov ds,[cs:0x1c7]
0042a0  56                 push si
0042a1  57                 push di
0042a2  8B4606             mov ax,[bp+0x6]
0042a5  8B5E08             mov bx,[bp+0x8]
0042a8  8B4E0A             mov cx,[bp+0xa]
0042ab  8B560C             mov dx,[bp+0xc]
0042ae  BE1200             mov si,0x12
0042b1  FF1E5752           call far [0x5257]
0042b5  5F                 pop di
0042b6  5E                 pop si
0042b7  1F                 pop ds
0042b8  5D                 pop bp
0042b9  CB                 retf
0042ba  55                 push bp
0042bb  8BEC               mov bp,sp
0042bd  1E                 push ds
0042be  2E8E1EC701         mov ds,[cs:0x1c7]
0042c3  56                 push si
0042c4  57                 push di
0042c5  8B4606             mov ax,[bp+0x6]
0042c8  8B5E08             mov bx,[bp+0x8]
0042cb  8B4E0A             mov cx,[bp+0xa]
0042ce  8B560C             mov dx,[bp+0xc]
0042d1  3BC1               cmp ax,cx
0042d3  7201               jc 0x42d6
0042d5  91                 xchg ax,cx
0042d6  3BDA               cmp bx,dx
0042d8  7302               jnc 0x42dc
0042da  87DA               xchg bx,dx
0042dc  51                 push cx
0042dd  52                 push dx
0042de  BE0800             mov si,0x8
0042e1  FF1E5752           call far [0x5257]
0042e5  5B                 pop bx
0042e6  58                 pop ax
0042e7  8B4E0E             mov cx,[bp+0xe]
0042ea  8A5610             mov dl,[bp+0x10]
0042ed  32F6               xor dh,dh
0042ef  BE1000             mov si,0x10
0042f2  FF1E5752           call far [0x5257]
0042f6  5F                 pop di
0042f7  5E                 pop si
0042f8  1F                 pop ds
0042f9  5D                 pop bp
0042fa  CB                 retf
0042fb  55                 push bp
0042fc  8BEC               mov bp,sp
0042fe  1E                 push ds
0042ff  2E8E1EC701         mov ds,[cs:0x1c7]
004304  56                 push si
004305  57                 push di
004306  8B4606             mov ax,[bp+0x6]
004309  8B5E08             mov bx,[bp+0x8]
00430c  BE0800             mov si,0x8
00430f  FF1E5752           call far [0x5257]
004313  8B460A             mov ax,[bp+0xa]
004316  8B5E0C             mov bx,[bp+0xc]
004319  8B4E0E             mov cx,[bp+0xe]
00431c  8B5610             mov dx,[bp+0x10]
00431f  BE1400             mov si,0x14
004322  FF1E5752           call far [0x5257]
004326  5F                 pop di
004327  5E                 pop si
004328  1F                 pop ds
004329  5D                 pop bp
00432a  CB                 retf
00432b  55                 push bp
00432c  8BEC               mov bp,sp
00432e  1E                 push ds
00432f  2E8E1EC701         mov ds,[cs:0x1c7]
004334  56                 push si
004335  57                 push di
004336  8B4606             mov ax,[bp+0x6]
004339  8B5E08             mov bx,[bp+0x8]
00433c  BE0800             mov si,0x8
00433f  FF1E5752           call far [0x5257]
004343  8B460A             mov ax,[bp+0xa]
004346  8B5E0C             mov bx,[bp+0xc]
004349  BE1800             mov si,0x18
00434c  FF1E5752           call far [0x5257]
004350  B80000             mov ax,0x0
004353  BB6801             mov bx,0x168
004356  8B4E0A             mov cx,[bp+0xa]
004359  8B560C             mov dx,[bp+0xc]
00435c  BE1400             mov si,0x14
00435f  FF1E5752           call far [0x5257]
004363  5F                 pop di
004364  5E                 pop si
004365  1F                 pop ds
004366  5D                 pop bp
004367  CB                 retf
004368  55                 push bp
004369  8BEC               mov bp,sp
00436b  1E                 push ds
00436c  2E8E1EC701         mov ds,[cs:0x1c7]
004371  56                 push si
004372  57                 push di
004373  8B4606             mov ax,[bp+0x6]
004376  8B5E08             mov bx,[bp+0x8]
004379  BE0800             mov si,0x8
00437c  FF1E5752           call far [0x5257]
004380  8B460A             mov ax,[bp+0xa]
004383  8B5E0C             mov bx,[bp+0xc]
004386  8B4E0E             mov cx,[bp+0xe]
004389  8B5610             mov dx,[bp+0x10]
00438c  BE1600             mov si,0x16
00438f  FF1E5752           call far [0x5257]
004393  5F                 pop di
004394  5E                 pop si
004395  1F                 pop ds
004396  5D                 pop bp
004397  CB                 retf
004398  55                 push bp
004399  8BEC               mov bp,sp
00439b  1E                 push ds
00439c  2E8E1EC701         mov ds,[cs:0x1c7]
0043a1  56                 push si
0043a2  57                 push di
0043a3  1E                 push ds
0043a4  B8FFFF             mov ax,0xffff
0043a7  BE1400             mov si,0x14
0043aa  FF1E5752           call far [0x5257]
0043ae  8BF3               mov si,bx
0043b0  06                 push es
0043b1  1F                 pop ds
0043b2  C47E06             les di,[bp+0x6]
0043b5  FC                 cld
0043b6  B90600             mov cx,0x6
0043b9  F3A5               rep movsw
0043bb  1F                 pop ds
0043bc  5F                 pop di
0043bd  5E                 pop si
0043be  1F                 pop ds
0043bf  5D                 pop bp
0043c0  CB                 retf
0043c1  55                 push bp
0043c2  8BEC               mov bp,sp
0043c4  1E                 push ds
0043c5  2E8E1EC701         mov ds,[cs:0x1c7]
0043ca  56                 push si
0043cb  57                 push di
0043cc  8A4606             mov al,[bp+0x6]
0043cf  A2DE52             mov [0x52de],al
0043d2  8A26DF52           mov ah,[0x52df]
0043d6  BE1E00             mov si,0x1e
0043d9  FF1E5752           call far [0x5257]
0043dd  5F                 pop di
0043de  5E                 pop si
0043df  1F                 pop ds
0043e0  5D                 pop bp
0043e1  CB                 retf
0043e2  55                 push bp
0043e3  8BEC               mov bp,sp
0043e5  1E                 push ds
0043e6  2E8E1EC701         mov ds,[cs:0x1c7]
0043eb  56                 push si
0043ec  57                 push di
0043ed  32C0               xor al,al
0043ef  BE3A00             mov si,0x3a
0043f2  FF1E5752           call far [0x5257]
0043f6  8BC1               mov ax,cx
0043f8  5F                 pop di
0043f9  5E                 pop si
0043fa  1F                 pop ds
0043fb  5D                 pop bp
0043fc  CB                 retf
0043fd  55                 push bp
0043fe  8BEC               mov bp,sp
004400  1E                 push ds
004401  2E8E1EC701         mov ds,[cs:0x1c7]
004406  56                 push si
004407  57                 push di
004408  32C0               xor al,al
00440a  BE3A00             mov si,0x3a
00440d  FF1E5752           call far [0x5257]
004411  8BC3               mov ax,bx
004413  5F                 pop di
004414  5E                 pop si
004415  1F                 pop ds
004416  5D                 pop bp
004417  CB                 retf
004418  55                 push bp
004419  8BEC               mov bp,sp
00441b  1E                 push ds
00441c  2E8E1EC701         mov ds,[cs:0x1c7]
004421  56                 push si
004422  57                 push di
004423  B001               mov al,0x1
004425  BE3A00             mov si,0x3a
004428  FF1E5752           call far [0x5257]
00442c  8CC2               mov dx,es
00442e  8BC3               mov ax,bx
004430  5F                 pop di
004431  5E                 pop si
004432  1F                 pop ds
004433  5D                 pop bp
004434  CB                 retf
004435  55                 push bp
004436  8BEC               mov bp,sp
004438  1E                 push ds
004439  2E8E1EC701         mov ds,[cs:0x1c7]
00443e  56                 push si
00443f  57                 push di
004440  B002               mov al,0x2
004442  8B4E06             mov cx,[bp+0x6]
004445  BE0000             mov si,0x0
004448  FF1E5752           call far [0x5257]
00444c  8CC2               mov dx,es
00444e  8BC3               mov ax,bx
004450  40                 inc ax
004451  5F                 pop di
004452  5E                 pop si
004453  1F                 pop ds
004454  5D                 pop bp
004455  CB                 retf
004456  55                 push bp
004457  8BEC               mov bp,sp
004459  1E                 push ds
00445a  2E8E1EC701         mov ds,[cs:0x1c7]
00445f  56                 push si
004460  57                 push di
004461  B001               mov al,0x1
004463  BE0000             mov si,0x0
004466  FF1E5752           call far [0x5257]
00446a  8BC1               mov ax,cx
00446c  48                 dec ax
00446d  5F                 pop di
00446e  5E                 pop si
00446f  1F                 pop ds
004470  5D                 pop bp
004471  CB                 retf
004472  55                 push bp
004473  8BEC               mov bp,sp
004475  1E                 push ds
004476  2E8E1EC701         mov ds,[cs:0x1c7]
00447b  56                 push si
00447c  57                 push di
00447d  8A5E06             mov bl,[bp+0x6]
004480  32FF               xor bh,bh
004482  B8FFFF             mov ax,0xffff
004485  BE1A00             mov si,0x1a
004488  FF1E5752           call far [0x5257]
00448c  5F                 pop di
00448d  5E                 pop si
00448e  1F                 pop ds
00448f  5D                 pop bp
004490  CB                 retf
004491  55                 push bp
004492  8BEC               mov bp,sp
004494  1E                 push ds
004495  2E8E1EC701         mov ds,[cs:0x1c7]
00449a  56                 push si
00449b  57                 push di
00449c  8B4606             mov ax,[bp+0x6]
00449f  80CC80             or ah,0x80
0044a2  8B5E08             mov bx,[bp+0x8]
0044a5  8B4E0A             mov cx,[bp+0xa]
0044a8  8B560C             mov dx,[bp+0xc]
0044ab  BE1A00             mov si,0x1a
0044ae  FF1E5752           call far [0x5257]
0044b2  5F                 pop di
0044b3  5E                 pop si
0044b4  1F                 pop ds
0044b5  5D                 pop bp
0044b6  CB                 retf
0044b7  55                 push bp
0044b8  8BEC               mov bp,sp
0044ba  1E                 push ds
0044bb  2E8E1EC701         mov ds,[cs:0x1c7]
0044c0  56                 push si
0044c1  57                 push di
0044c2  8B4606             mov ax,[bp+0x6]
0044c5  32E4               xor ah,ah
0044c7  8B5E08             mov bx,[bp+0x8]
0044ca  BE1A00             mov si,0x1a
0044cd  FF1E5752           call far [0x5257]
0044d1  5F                 pop di
0044d2  5E                 pop si
0044d3  1F                 pop ds
0044d4  5D                 pop bp
0044d5  CB                 retf
0044d6  55                 push bp
0044d7  8BEC               mov bp,sp
0044d9  1E                 push ds
0044da  2E8E1EC701         mov ds,[cs:0x1c7]
0044df  56                 push si
0044e0  57                 push di
0044e1  C45E06             les bx,[bp+0x6]
0044e4  43                 inc bx
0044e5  BE1C00             mov si,0x1c
0044e8  FF1E5752           call far [0x5257]
0044ec  5F                 pop di
0044ed  5E                 pop si
0044ee  1F                 pop ds
0044ef  5D                 pop bp
0044f0  CB                 retf
0044f1  55                 push bp
0044f2  8BEC               mov bp,sp
0044f4  1E                 push ds
0044f5  2E8E1EC701         mov ds,[cs:0x1c7]
0044fa  56                 push si
0044fb  57                 push di
0044fc  8B4606             mov ax,[bp+0x6]
0044ff  A2E152             mov [0x52e1],al
004502  8B5E08             mov bx,[bp+0x8]
004505  8A4E0A             mov cl,[bp+0xa]
004508  880E2057           mov [0x5720],cl
00450c  32ED               xor ch,ch
00450e  BE2200             mov si,0x22
004511  FF1E5752           call far [0x5257]
004515  5F                 pop di
004516  5E                 pop si
004517  1F                 pop ds
004518  5D                 pop bp
004519  CB                 retf
00451a  55                 push bp
00451b  8BEC               mov bp,sp
00451d  1E                 push ds
00451e  2E8E1EC701         mov ds,[cs:0x1c7]
004523  56                 push si
004524  57                 push di
004525  8B4606             mov ax,[bp+0x6]
004528  8B5E08             mov bx,[bp+0x8]
00452b  8B4E0A             mov cx,[bp+0xa]
00452e  C4362157           les si,[0x5721]
004532  268B7C0C           mov di,[es:si+0xc]
004536  268B540E           mov dx,[es:si+0xe]
00453a  26037C10           add di,[es:si+0x10]
00453e  83EF02             sub di,byte +0x2
004541  FA                 cli
004542  87E7               xchg sp,di
004544  8CD5               mov bp,ss
004546  8ED2               mov ss,dx
004548  FB                 sti
004549  57                 push di
00454a  55                 push bp
00454b  BE2C00             mov si,0x2c
00454e  FF1E5752           call far [0x5257]
004552  5B                 pop bx
004553  58                 pop ax
004554  FA                 cli
004555  8ED3               mov ss,bx
004557  8BE0               mov sp,ax
004559  FB                 sti
00455a  5F                 pop di
00455b  5E                 pop si
00455c  1F                 pop ds
00455d  5D                 pop bp
00455e  CB                 retf
00455f  55                 push bp
004560  8BEC               mov bp,sp
004562  1E                 push ds
004563  2E8E1EC701         mov ds,[cs:0x1c7]
004568  56                 push si
004569  57                 push di
00456a  8A6608             mov ah,[bp+0x8]
00456d  8826DF52           mov [0x52df],ah
004571  A0DE52             mov al,[0x52de]
004574  BE1E00             mov si,0x1e
004577  FF1E5752           call far [0x5257]
00457b  8A4606             mov al,[bp+0x6]
00457e  A2E252             mov [0x52e2],al
004581  8AE0               mov ah,al
004583  BE2000             mov si,0x20
004586  FF1E5752           call far [0x5257]
00458a  5F                 pop di
00458b  5E                 pop si
00458c  1F                 pop ds
00458d  5D                 pop bp
00458e  CB                 retf
00458f  55                 push bp
004590  8BEC               mov bp,sp
004592  1E                 push ds
004593  2E8E1EC701         mov ds,[cs:0x1c7]
004598  56                 push si
004599  57                 push di
00459a  8B4606             mov ax,[bp+0x6]
00459d  8B5E08             mov bx,[bp+0x8]
0045a0  BE0800             mov si,0x8
0045a3  FF1E5752           call far [0x5257]
0045a7  C45E0A             les bx,[bp+0xa]
0045aa  8BFB               mov di,bx
0045ac  32C0               xor al,al
0045ae  B9FFFF             mov cx,0xffff
0045b1  FC                 cld
0045b2  F2AE               repne scasb
0045b4  8BCF               mov cx,di
0045b6  2BCB               sub cx,bx
0045b8  49                 dec cx
0045b9  BE2600             mov si,0x26
0045bc  FF1E5752           call far [0x5257]
0045c0  5F                 pop di
0045c1  5E                 pop si
0045c2  1F                 pop ds
0045c3  5D                 pop bp
0045c4  CB                 retf
0045c5  55                 push bp
0045c6  8BEC               mov bp,sp
0045c8  1E                 push ds
0045c9  2E8E1EC701         mov ds,[cs:0x1c7]
0045ce  56                 push si
0045cf  57                 push di
0045d0  C41EDA52           les bx,[0x52da]
0045d4  268B5F10           mov bx,[es:bx+0x10]
0045d8  81E37F7F           and bx,0x7f7f
0045dc  8A560A             mov dl,[bp+0xa]
0045df  8AC7               mov al,bh
0045e1  F6E2               mul dl
0045e3  8BC8               mov cx,ax
0045e5  8AC3               mov al,bl
0045e7  F6E2               mul dl
0045e9  8BD8               mov bx,ax
0045eb  8A4606             mov al,[bp+0x6]
0045ee  8A6608             mov ah,[bp+0x8]
0045f1  22C0               and al,al
0045f3  7415               jz 0x460a
0045f5  C43EDA52           les di,[0x52da]
0045f9  26807D0103         cmp byte [es:di+0x1],0x3
0045fe  740A               jz 0x460a
004600  8ACA               mov cl,dl
004602  32ED               xor ch,ch
004604  8BD9               mov bx,cx
004606  8B16D852           mov dx,[0x52d8]
00460a  BE2400             mov si,0x24
00460d  FF1E5752           call far [0x5257]
004611  5F                 pop di
004612  5E                 pop si
004613  1F                 pop ds
004614  5D                 pop bp
004615  CB                 retf
004616  55                 push bp
004617  8BEC               mov bp,sp
004619  1E                 push ds
00461a  2E8E1EC701         mov ds,[cs:0x1c7]
00461f  56                 push si
004620  57                 push di
004621  8B4606             mov ax,[bp+0x6]
004624  8B5E08             mov bx,[bp+0x8]
004627  8B4E0A             mov cx,[bp+0xa]
00462a  8B560C             mov dx,[bp+0xc]
00462d  80CC80             or ah,0x80
004630  BE2400             mov si,0x24
004633  FF1E5752           call far [0x5257]
004637  5F                 pop di
004638  5E                 pop si
004639  1F                 pop ds
00463a  5D                 pop bp
00463b  CB                 retf
00463c  55                 push bp
00463d  8BEC               mov bp,sp
00463f  1E                 push ds
004640  2E8E1EC701         mov ds,[cs:0x1c7]
004645  56                 push si
004646  57                 push di
004647  C45E06             les bx,[bp+0x6]
00464a  8BFB               mov di,bx
00464c  32C0               xor al,al
00464e  B9FFFF             mov cx,0xffff
004651  FC                 cld
004652  F2AE               repne scasb
004654  8BCF               mov cx,di
004656  2BCB               sub cx,bx
004658  49                 dec cx
004659  BE2800             mov si,0x28
00465c  FF1E5752           call far [0x5257]
004660  8BC3               mov ax,bx
004662  5F                 pop di
004663  5E                 pop si
004664  1F                 pop ds
004665  5D                 pop bp
004666  CB                 retf
004667  4D                 dec bp
004668  00558B             add [di-0x75],dl
00466b  EC                 in al,dx
00466c  1E                 push ds
00466d  2E8E1EC701         mov ds,[cs:0x1c7]
004672  56                 push si
004673  57                 push di
004674  B90100             mov cx,0x1
004677  0E                 push cs
004678  07                 pop es
004679  BB6746             mov bx,0x4667
00467c  BE2800             mov si,0x28
00467f  FF1E5752           call far [0x5257]
004683  8BC1               mov ax,cx
004685  5F                 pop di
004686  5E                 pop si
004687  1F                 pop ds
004688  5D                 pop bp
004689  CB                 retf
00468a  55                 push bp
00468b  8BEC               mov bp,sp
00468d  1E                 push ds
00468e  2E8E1EC701         mov ds,[cs:0x1c7]
004693  56                 push si
004694  57                 push di
004695  8B4606             mov ax,[bp+0x6]
004698  8B5E08             mov bx,[bp+0x8]
00469b  BE2E00             mov si,0x2e
00469e  FF1E5752           call far [0x5257]
0046a2  32E4               xor ah,ah
0046a4  8AC2               mov al,dl
0046a6  5F                 pop di
0046a7  5E                 pop si
0046a8  1F                 pop ds
0046a9  5D                 pop bp
0046aa  CB                 retf
0046ab  55                 push bp
0046ac  8BEC               mov bp,sp
0046ae  1E                 push ds
0046af  2E8E1EC701         mov ds,[cs:0x1c7]
0046b4  56                 push si
0046b5  57                 push di
0046b6  8B4606             mov ax,[bp+0x6]
0046b9  8B5E08             mov bx,[bp+0x8]
0046bc  8A560A             mov dl,[bp+0xa]
0046bf  BE3000             mov si,0x30
0046c2  FF1E5752           call far [0x5257]
0046c6  5F                 pop di
0046c7  5E                 pop si
0046c8  1F                 pop ds
0046c9  5D                 pop bp
0046ca  CB                 retf
0046cb  55                 push bp
0046cc  8BEC               mov bp,sp
0046ce  1E                 push ds
0046cf  2E8E1EC701         mov ds,[cs:0x1c7]
0046d4  56                 push si
0046d5  57                 push di
0046d6  C45E0E             les bx,[bp+0xe]
0046d9  8B4E06             mov cx,[bp+0x6]
0046dc  8B5608             mov dx,[bp+0x8]
0046df  8B760A             mov si,[bp+0xa]
0046e2  8B7E0C             mov di,[bp+0xc]
0046e5  3BCE               cmp cx,si
0046e7  7202               jc 0x46eb
0046e9  87F1               xchg si,cx
0046eb  3BD7               cmp dx,di
0046ed  7202               jc 0x46f1
0046ef  87FA               xchg di,dx
0046f1  2BF1               sub si,cx
0046f3  268937             mov [es:bx],si
0046f6  2BFA               sub di,dx
0046f8  26897F02           mov [es:bx+0x2],di
0046fc  BE3400             mov si,0x34
0046ff  FF1E5752           call far [0x5257]
004703  5F                 pop di
004704  5E                 pop si
004705  1F                 pop ds
004706  5D                 pop bp
004707  CB                 retf
004708  55                 push bp
004709  8BEC               mov bp,sp
00470b  1E                 push ds
00470c  2E8E1EC701         mov ds,[cs:0x1c7]
004711  56                 push si
004712  57                 push di
004713  C45E0A             les bx,[bp+0xa]
004716  8B4E06             mov cx,[bp+0x6]
004719  8B5608             mov dx,[bp+0x8]
00471c  8A460E             mov al,[bp+0xe]
00471f  BE3600             mov si,0x36
004722  FF1E5752           call far [0x5257]
004726  5F                 pop di
004727  5E                 pop si
004728  1F                 pop ds
004729  5D                 pop bp
00472a  CB                 retf
00472b  0000               add [bx+si],al
00472d  0001               add [bx+di],al
00472f  0101               add [bx+di],ax
004731  0203               add al,[bp+di]
004733  0401               add al,0x1
004735  050607             add ax,0x706
004738  FF00               inc word [bx+si]
00473a  0405               add al,0x5
00473c  0100               add [bx+si],ax
00473e  0000               add [bx+si],al
004740  0005               add [di],al
004742  0200               add al,[bx+si]
004744  0000               add [bx+si],al
004746  0000               add [bx+si],al
004748  0405               add al,0x5
00474a  0101               add [bx+di],ax
00474c  0001               add [bx+di],al
00474e  0005               add [di],al
004750  0200               add al,[bx+si]
004752  0000               add [bx+si],al
004754  7FC6               jg 0x471c
004756  06                 push es
004757  1C57               sbb al,0x57
004759  FFC6               inc si
00475b  06                 push es
00475c  1E                 push ds
00475d  57                 push di
00475e  FFC6               inc si
004760  06                 push es
004761  1D5700             sbb ax,0x57
004764  E82400             call 0x478b
004767  8A1E1E57           mov bl,[0x571e]
00476b  80FBFF             cmp bl,0xff
00476e  741A               jz 0x478a
004770  32FF               xor bh,bh
004772  2E8A872B47         mov al,[cs:bx+0x472b]
004777  A21C57             mov [0x571c],al
00477a  2E8A873947         mov al,[cs:bx+0x4739]
00477f  A21D57             mov [0x571d],al
004782  2E8A874747         mov al,[cs:bx+0x4747]
004787  A21F57             mov [0x571f],al
00478a  C3                 ret
00478b  B40F               mov ah,0xf
00478d  CD10               int 0x10
00478f  3C07               cmp al,0x7
004791  7431               jz 0x47c4
004793  E8EA00             call 0x4880
004796  7306               jnc 0x479e
004798  C6061E5706         mov byte [0x571e],0x6
00479d  C3                 ret
00479e  E85100             call 0x47f2
0047a1  7304               jnc 0x47a7
0047a3  E86A00             call 0x4810
0047a6  C3                 ret
0047a7  E80B01             call 0x48b5
0047aa  23C0               and ax,ax
0047ac  7406               jz 0x47b4
0047ae  C6061E570A         mov byte [0x571e],0xa
0047b3  C3                 ret
0047b4  C6061E5701         mov byte [0x571e],0x1
0047b9  E8A300             call 0x485f
0047bc  7305               jnc 0x47c3
0047be  C6061E5702         mov byte [0x571e],0x2
0047c3  C3                 ret
0047c4  E82B00             call 0x47f2
0047c7  72DA               jc 0x47a3
0047c9  E8B700             call 0x4883
0047cc  22C0               and al,al
0047ce  7406               jz 0x47d6
0047d0  C6061E5707         mov byte [0x571e],0x7
0047d5  C3                 ret
0047d6  BE00B8             mov si,0xb800
0047d9  8EC6               mov es,si
0047db  33F6               xor si,si
0047dd  268B04             mov ax,[es:si]
0047e0  F7D0               not ax
0047e2  26F714             not word [es:si]
0047e5  90                 nop
0047e6  90                 nop
0047e7  263B04             cmp ax,[es:si]
0047ea  7505               jnz 0x47f1
0047ec  C6061E5701         mov byte [0x571e],0x1
0047f1  C3                 ret
0047f2  B80012             mov ax,0x1200
0047f5  B310               mov bl,0x10
0047f7  B7FF               mov bh,0xff
0047f9  B10F               mov cl,0xf
0047fb  CD10               int 0x10
0047fd  80F90C             cmp cl,0xc
004800  7D0C               jnl 0x480e
004802  80FF01             cmp bh,0x1
004805  7F07               jg 0x480e
004807  80FB03             cmp bl,0x3
00480a  7F02               jg 0x480e
00480c  F9                 stc
00480d  C3                 ret
00480e  F8                 clc
00480f  C3                 ret
004810  C6061E5704         mov byte [0x571e],0x4
004815  80FF01             cmp bh,0x1
004818  7430               jz 0x484a
00481a  E83300             call 0x4850
00481d  722A               jc 0x4849
00481f  22DB               and bl,bl
004821  7426               jz 0x4849
004823  C6061E5703         mov byte [0x571e],0x3
004828  E83400             call 0x485f
00482b  7217               jc 0x4844
00482d  BB00C0             mov bx,0xc000
004830  8EC3               mov es,bx
004832  BB3900             mov bx,0x39
004835  26813F5A34         cmp word [es:bx],0x345a
00483a  750D               jnz 0x4849
00483c  26817F023439       cmp word [es:bx+0x2],0x3934
004842  7505               jnz 0x4849
004844  C6061E5709         mov byte [0x571e],0x9
004849  C3                 ret
00484a  C6061E5705         mov byte [0x571e],0x5
00484f  C3                 ret
004850  80F902             cmp cl,0x2
004853  7209               jc 0x485e
004855  80F906             cmp cl,0x6
004858  F5                 cmc
004859  7303               jnc 0x485e
00485b  80F908             cmp cl,0x8
00485e  C3                 ret
00485f  B8001A             mov ax,0x1a00
004862  CD10               int 0x10
004864  3C1A               cmp al,0x1a
004866  7516               jnz 0x487e
004868  80FB07             cmp bl,0x7
00486b  740F               jz 0x487c
00486d  80FB08             cmp bl,0x8
004870  740A               jz 0x487c
004872  80FB0B             cmp bl,0xb
004875  7207               jc 0x487e
004877  80FB0C             cmp bl,0xc
00487a  7702               ja 0x487e
00487c  F9                 stc
00487d  C3                 ret
00487e  F8                 clc
00487f  C3                 ret
004880  32C0               xor al,al
004882  C3                 ret
004883  BABA03             mov dx,0x3ba
004886  32DB               xor bl,bl
004888  EC                 in al,dx
004889  2480               and al,0x80
00488b  8AE0               mov ah,al
00488d  B90080             mov cx,0x8000
004890  EC                 in al,dx
004891  2480               and al,0x80
004893  3AC4               cmp al,ah
004895  7407               jz 0x489e
004897  FEC3               inc bl
004899  80FB0A             cmp bl,0xa
00489c  7305               jnc 0x48a3
00489e  E2F0               loop 0x4890
0048a0  32C0               xor al,al
0048a2  C3                 ret
0048a3  B90080             mov cx,0x8000
0048a6  EC                 in al,dx
0048a7  2430               and al,0x30
0048a9  3C10               cmp al,0x10
0048ab  7505               jnz 0x48b2
0048ad  E2F7               loop 0x48a6
0048af  B002               mov al,0x2
0048b1  C3                 ret
0048b2  B001               mov al,0x1
0048b4  C3                 ret
0048b5  B006               mov al,0x6
0048b7  33C9               xor cx,cx
0048b9  33D2               xor dx,dx
0048bb  B430               mov ah,0x30
0048bd  CD10               int 0x10
0048bf  8BC1               mov ax,cx
0048c1  0BC2               or ax,dx
0048c3  741D               jz 0x48e2
0048c5  1E                 push ds
0048c6  8ED9               mov ds,cx
0048c8  8BDA               mov bx,dx
0048ca  8A4702             mov al,[bx+0x2]
0048cd  1F                 pop ds
0048ce  0AC0               or al,al
0048d0  7404               jz 0x48d6
0048d2  3C02               cmp al,0x2
0048d4  750C               jnz 0x48e2
0048d6  BA8801             mov dx,0x188
0048d9  EC                 in al,dx
0048da  A804               test al,0x4
0048dc  7404               jz 0x48e2
0048de  B80100             mov ax,0x1
0048e1  C3                 ret
0048e2  33C0               xor ax,ax
0048e4  C3                 ret
0048e5  0000               add [bx+si],al
0048e7  0000               add [bx+si],al
0048e9  0000               add [bx+si],al
0048eb  0000               add [bx+si],al
0048ed  0000               add [bx+si],al
0048ef  0020               add [bx+si],ah
0048f1  005019             add [bx+si+0x19],dl
0048f4  0000               add [bx+si],al
0048f6  0000               add [bx+si],al
0048f8  0000               add [bx+si],al
0048fa  0000               add [bx+si],al
0048fc  0000               add [bx+si],al
0048fe  0000               add [bx+si],al
004900  0000               add [bx+si],al
004902  0000               add [bx+si],al
004904  0000               add [bx+si],al
004906  0000               add [bx+si],al
004908  0000               add [bx+si],al
00490a  0000               add [bx+si],al
00490c  0000               add [bx+si],al
00490e  0000               add [bx+si],al
004910  1E                 push ds
004911  0E                 push cs
004912  1F                 pop ds
004913  56                 push si
004914  FF941300           call [si+0x13]
004918  5E                 pop si
004919  1F                 pop ds
00491a  2EFF2E7000         jmp far [cs:0x70]
00491f  90                 nop
004920  2020               and [bx+si],ah
004922  00DF               add bh,bl
004924  016902             add [bx+di+0x2],bp
004927  A7                 cmpsw
004928  00A7000D           add [bx+0xd00],ah
00492c  0118               add [bx+si],bx
00492e  016501             add [di+0x1],sp
004931  A9005C             test ax,0x5c00
004934  017B01             add [bp+di+0x1],di
004937  8401               test [bx+di],al
004939  A7                 cmpsw
00493a  00A700A7           add [bx-0x5900],ah
00493e  00A700B4           add [bx-0x4c00],ah
004942  02C3               add al,bl
004944  02F4               add dh,ah
004946  02A013AB           add ah,[bx+si-0x54ed]
00494a  01B101D5           add [bx+di-0x2aff],si
00494e  0134               add [si],si
004950  015C01             add [si+0x1],bx
004953  53                 push bx
004954  01A70071           add [bx+0x7100],sp
004958  017101             add [bx+di+0x1],si
00495b  B000               mov al,0x0
00495d  A7                 cmpsw
00495e  00A800AE           add [bx+si-0x5200],ch
004962  00A700A7           add [bx-0x5900],ah
004966  00A700A7           add [bx-0x5900],ah
00496a  00A700A7           add [bx-0x5900],ah
00496e  00A700A7           add [bx-0x5900],ah
004972  00A700A7           add [bx-0x5900],ah
004976  00A700A7           add [bx-0x5900],ah
00497a  00A700A7           add [bx-0x5900],ah
00497e  0000               add [bx+si],al
004980  0000               add [bx+si],al
004982  0000               add [bx+si],al
004984  0000               add [bx+si],al
004986  0000               add [bx+si],al
004988  0000               add [bx+si],al
00498a  0000               add [bx+si],al
00498c  0000               add [bx+si],al
00498e  0000               add [bx+si],al
004990  0010               add [bx+si],dl
004992  27                 daa
004993  0000               add [bx+si],al
004995  0000               add [bx+si],al
004997  0000               add [bx+si],al
004999  0000               add [bx+si],al
00499b  0000               add [bx+si],al
00499d  0800               or [bx+si],al
00499f  0801               or [bx+di],al
0049a1  0000               add [bx+si],al
0049a3  0000               add [bx+si],al
0049a5  64006400           add [fs:si+0x0],ah
0049a9  0001               add [bx+di],al
0049ab  0000               add [bx+si],al
0049ad  0000               add [bx+si],al
0049af  0100               add [bx+si],ax
0049b1  0000               add [bx+si],al
0049b3  5E                 pop si
0049b4  5E                 pop si
0049b5  1F                 pop ds
0049b6  CB                 retf
0049b7  C3                 ret
0049b8  C3                 ret
0049b9  E81104             call 0x4dcd
0049bc  EBF5               jmp short 0x49b3
0049be  EBF3               jmp short 0x49b3
0049c0  50                 push ax
0049c1  C70684000000       mov word [0x84],0x0
0049c7  C70686000000       mov word [0x86],0x0
0049cd  80E47F             and ah,0x7f
0049d0  3BC1               cmp ax,cx
0049d2  7201               jc 0x49d5
0049d4  91                 xchg ax,cx
0049d5  3BDA               cmp bx,dx
0049d7  7202               jc 0x49db
0049d9  87DA               xchg bx,dx
0049db  23C0               and ax,ax
0049dd  7821               js 0x4a00
0049df  23DB               and bx,bx
0049e1  781D               js 0x4a00
0049e3  83F901             cmp cx,byte +0x1
0049e6  7C18               jl 0x4a00
0049e8  83FA01             cmp dx,byte +0x1
0049eb  7C13               jl 0x4a00
0049ed  A38400             mov [0x84],ax
0049f0  891E8600           mov [0x86],bx
0049f4  E81600             call 0x4a0d
0049f7  58                 pop ax
0049f8  22E4               and ah,ah
0049fa  7903               jns 0x49ff
0049fc  E80200             call 0x4a01
0049ff  C3                 ret
004a00  58                 pop ax
004a01  33C0               xor ax,ax
004a03  8BD8               mov bx,ax
004a05  8B0E7D00           mov cx,[0x7d]
004a09  8B167F00           mov dx,[0x7f]
004a0d  A38800             mov [0x88],ax
004a10  891E8A00           mov [0x8a],bx
004a14  890E8C00           mov [0x8c],cx
004a18  89168E00           mov [0x8e],dx
004a1c  C3                 ret
004a1d  E84C00             call 0x4a6c
004a20  A30003             mov [0x300],ax
004a23  891E0203           mov [0x302],bx
004a27  C3                 ret
004a28  8B0E0003           mov cx,[0x300]
004a2c  8B160203           mov dx,[0x302]
004a30  E8EAFF             call 0x4a1d
004a33  50                 push ax
004a34  53                 push bx
004a35  E82D03             call 0x4d65
004a38  5B                 pop bx
004a39  58                 pop ax
004a3a  BE0800             mov si,0x8
004a3d  FF1E7000           call far [0x70]
004a41  E96FFF             jmp 0x49b3
004a44  E82500             call 0x4a6c
004a47  E82312             call 0x5c6d
004a4a  7314               jnc 0x4a60
004a4c  BE2C00             mov si,0x2c
004a4f  FF1E7000           call far [0x70]
004a53  3CFF               cmp al,0xff
004a55  7509               jnz 0x4a60
004a57  C41E7800           les bx,[0x78]
004a5b  26C707F9FF         mov word [es:bx],0xfff9
004a60  E950FF             jmp 0x49b3
004a63  E80600             call 0x4a6c
004a66  E80412             call 0x5c6d
004a69  73F5               jnc 0x4a60
004a6b  C3                 ret
004a6c  03068400           add ax,[0x84]
004a70  031E8600           add bx,[0x86]
004a74  C3                 ret
004a75  E80600             call 0x4a7e
004a78  E8EA02             call 0x4d65
004a7b  E935FF             jmp 0x49b3
004a7e  E8EBFF             call 0x4a6c
004a81  91                 xchg ax,cx
004a82  87DA               xchg bx,dx
004a84  E8E5FF             call 0x4a6c
004a87  91                 xchg ax,cx
004a88  87DA               xchg bx,dx
004a8a  C3                 ret
004a8b  E8F0FF             call 0x4a7e
004a8e  E88F11             call 0x5c20
004a91  73CD               jnc 0x4a60
004a93  C3                 ret
004a94  3DFFFF             cmp ax,0xffff
004a97  741A               jz 0x4ab3
004a99  FF360003           push word [0x300]
004a9d  FF360203           push word [0x302]
004aa1  BE1400             mov si,0x14
004aa4  FF1E7000           call far [0x70]
004aa8  8F060203           pop word [0x302]
004aac  8F060003           pop word [0x300]
004ab0  E900FF             jmp 0x49b3
004ab3  0E                 push cs
004ab4  07                 pop es
004ab5  BB0403             mov bx,0x304
004ab8  E9F8FE             jmp 0x49b3
004abb  E8DF11             call 0x5c9d
004abe  E9F2FE             jmp 0x49b3
004ac1  803E990000         cmp byte [0x99],0x0
004ac6  7406               jz 0x4ace
004ac8  E8D814             call 0x5fa3
004acb  E9E5FE             jmp 0x49b3
004ace  803E6F0000         cmp byte [0x6f],0x0
004ad3  740F               jz 0x4ae4
004ad5  8BC1               mov ax,cx
004ad7  F7268413           mul word [0x1384]
004adb  8BD8               mov bx,ax
004add  8B0E8613           mov cx,[0x1386]
004ae1  E9CFFE             jmp 0x49b3
004ae4  C3                 ret
004ae5  88268213           mov [0x1382],ah
004ae9  A28313             mov [0x1383],al
004aec  E9C4FE             jmp 0x49b3
004aef  22C0               and al,al
004af1  7401               jz 0x4af4
004af3  C3                 ret
004af4  C606920000         mov byte [0x92],0x0
004af9  C6067C0000         mov byte [0x7c],0x0
004afe  891E7000           mov [0x70],bx
004b02  8C067200           mov [0x72],es
004b06  A26F00             mov [0x6f],al
004b09  33C0               xor ax,ax
004b0b  8BF0               mov si,ax
004b0d  FF1E7000           call far [0x70]
004b11  891E7400           mov [0x74],bx
004b15  8C067600           mov [0x76],es
004b19  06                 push es
004b1a  53                 push bx
004b1b  C43E7000           les di,[0x70]
004b1f  83C710             add di,byte +0x10
004b22  B09A               mov al,0x9a
004b24  FC                 cld
004b25  AA                 stosb
004b26  B84803             mov ax,0x348
004b29  AB                 stosw
004b2a  8CC8               mov ax,cs
004b2c  AB                 stosw
004b2d  2EC4367400         les si,[cs:0x74]
004b32  83C602             add si,byte +0x2
004b35  268B04             mov ax,[es:si]
004b38  A37D00             mov [0x7d],ax
004b3b  2EC4367400         les si,[cs:0x74]
004b40  83C604             add si,byte +0x4
004b43  268B04             mov ax,[es:si]
004b46  A37F00             mov [0x7f],ax
004b49  A17D00             mov ax,[0x7d]
004b4c  B9E803             mov cx,0x3e8
004b4f  F7E1               mul cx
004b51  2EC4367400         les si,[cs:0x74]
004b56  83C60A             add si,byte +0xa
004b59  26F734             div word [es:si]
004b5c  40                 inc ax
004b5d  A39500             mov [0x95],ax
004b60  A17F00             mov ax,[0x7f]
004b63  F7E1               mul cx
004b65  2EC4367400         les si,[cs:0x74]
004b6a  83C60C             add si,byte +0xc
004b6d  26F734             div word [es:si]
004b70  40                 inc ax
004b71  A39700             mov [0x97],ax
004b74  5B                 pop bx
004b75  07                 pop es
004b76  E93AFE             jmp 0x49b3
004b79  50                 push ax
004b7a  53                 push bx
004b7b  51                 push cx
004b7c  52                 push dx
004b7d  06                 push es
004b7e  268B470C           mov ax,[es:bx+0xc]
004b82  40                 inc ax
004b83  40                 inc ax
004b84  A3B304             mov [0x4b3],ax
004b87  268B470E           mov ax,[es:bx+0xe]
004b8b  A3B504             mov [0x4b5],ax
004b8e  268B4710           mov ax,[es:bx+0x10]
004b92  33D2               xor dx,dx
004b94  B90600             mov cx,0x6
004b97  F7F1               div cx
004b99  A3AF04             mov [0x4af],ax
004b9c  26C45F1A           les bx,[es:bx+0x1a]
004ba0  891E7800           mov [0x78],bx
004ba4  8C067A00           mov [0x7a],es
004ba8  07                 pop es
004ba9  5A                 pop dx
004baa  59                 pop cx
004bab  5B                 pop bx
004bac  58                 pop ax
004bad  FF1E7000           call far [0x70]
004bb1  C606990000         mov byte [0x99],0x0
004bb6  E9FAFD             jmp 0x49b3
004bb9  A39A00             mov [0x9a],ax
004bbc  BE1E00             mov si,0x1e
004bbf  FF1E7000           call far [0x70]
004bc3  C3                 ret
004bc4  A39A00             mov [0x9a],ax
004bc7  C3                 ret
004bc8  A39000             mov [0x90],ax
004bcb  BE2000             mov si,0x20
004bce  FF1E7000           call far [0x70]
004bd2  C3                 ret
004bd3  3CFF               cmp al,0xff
004bd5  7507               jnz 0x4bde
004bd7  C70690000C0C       mov word [0x90],0xc0c
004bdd  C3                 ret
004bde  A39000             mov [0x90],ax
004be1  C3                 ret
004be2  32C0               xor al,al
004be4  8B1EA100           mov bx,[0xa1]
004be8  B90100             mov cx,0x1
004beb  EB05               jmp short 0x4bf2
004bed  32C0               xor al,al
004bef  B90300             mov cx,0x3
004bf2  A29E00             mov [0x9e],al
004bf5  880E9F00           mov [0x9f],cl
004bf9  B90100             mov cx,0x1
004bfc  BE2200             mov si,0x22
004bff  FF1E7000           call far [0x70]
004c03  C3                 ret
004c04  A29E00             mov [0x9e],al
004c07  880E9F00           mov [0x9f],cl
004c0b  891EA100           mov [0xa1],bx
004c0f  C3                 ret
004c10  0000               add [bx+si],al
004c12  0000               add [bx+si],al
004c14  0000               add [bx+si],al
004c16  0000               add [bx+si],al
004c18  0000               add [bx+si],al
004c1a  0000               add [bx+si],al
004c1c  0000               add [bx+si],al
004c1e  0000               add [bx+si],al
004c20  0000               add [bx+si],al
004c22  0000               add [bx+si],al
004c24  0000               add [bx+si],al
004c26  0000               add [bx+si],al
004c28  0000               add [bx+si],al
004c2a  0000               add [bx+si],al
004c2c  0000               add [bx+si],al
004c2e  1000               adc [bx+si],al
004c30  9A06120013         call 0x1300:0x1206
004c35  0420               add al,0x20
004c37  00DA               add dl,bl
004c39  03260049           add sp,[0x4900]
004c3d  1824               sbb [si],ah
004c3f  00B71328           add [bx+0x2813],dh
004c43  00931616           add [bp+di+0x1616],dl
004c47  0022               add [bp+si],ah
004c49  0818               or [bx+si],bl
004c4b  00FF               add bh,bh
004c4d  07                 pop es
004c4e  0E                 push cs
004c4f  0003               add [bp+di],al
004c51  0B14               or dx,[si]
004c53  00A30700           add [bp+di+0x7],ah
004c57  001E0E1F           add [0x1f0e],bl
004c5b  50                 push ax
004c5c  8BFE               mov di,si
004c5e  BE1E03             mov si,0x31e
004c61  AD                 lodsw
004c62  23C0               and ax,ax
004c64  740C               jz 0x4c72
004c66  3BC7               cmp ax,di
004c68  AD                 lodsw
004c69  75F6               jnz 0x4c61
004c6b  8BF8               mov di,ax
004c6d  58                 pop ax
004c6e  FFD7               call di
004c70  1F                 pop ds
004c71  CB                 retf
004c72  58                 pop ax
004c73  1F                 pop ds
004c74  CB                 retf
004c75  A10003             mov ax,[0x300]
004c78  8B1E0203           mov bx,[0x302]
004c7c  EB0A               jmp short 0x4c88
004c7e  2EA30003           mov [cs:0x300],ax
004c82  2E891E0203         mov [cs:0x302],bx
004c87  C3                 ret
004c88  E89A02             call 0x4f25
004c8b  720E               jc 0x4c9b
004c8d  A30003             mov [0x300],ax
004c90  891E0203           mov [0x302],bx
004c94  BE0800             mov si,0x8
004c97  FF1E7000           call far [0x70]
004c9b  C3                 ret
004c9c  03060003           add ax,[0x300]
004ca0  031E0203           add bx,[0x302]
004ca4  A30003             mov [0x300],ax
004ca7  891E0203           mov [0x302],bx
004cab  EBDB               jmp short 0x4c88
004cad  03060003           add ax,[0x300]
004cb1  031E0203           add bx,[0x302]
004cb5  50                 push ax
004cb6  53                 push bx
004cb7  E80A00             call 0x4cc4
004cba  5B                 pop bx
004cbb  58                 pop ax
004cbc  A30003             mov [0x300],ax
004cbf  891E0203           mov [0x302],bx
004cc3  C3                 ret
004cc4  E85E02             call 0x4f25
004cc7  7213               jc 0x4cdc
004cc9  51                 push cx
004cca  52                 push dx
004ccb  8BC8               mov cx,ax
004ccd  8BD3               mov dx,bx
004ccf  87060003           xchg ax,[0x300]
004cd3  871E0203           xchg bx,[0x302]
004cd7  E88B00             call 0x4d65
004cda  5A                 pop dx
004cdb  59                 pop cx
004cdc  C3                 ret
004cdd  E8400F             call 0x5c20
004ce0  7307               jnc 0x4ce9
004ce2  BE1200             mov si,0x12
004ce5  FF1E7000           call far [0x70]
004ce9  C3                 ret
004cea  A39000             mov [0x90],ax
004ced  C606020BFF         mov byte [0xb02],0xff
004cf2  C3                 ret
004cf3  0000               add [bx+si],al
004cf5  0000               add [bx+si],al
004cf7  0000               add [bx+si],al
004cf9  0000               add [bx+si],al
004cfb  0000               add [bx+si],al
004cfd  0000               add [bx+si],al
004cff  0000               add [bx+si],al
004d01  0000               add [bx+si],al
004d03  0000               add [bx+si],al
004d05  0000               add [bx+si],al
004d07  0000               add [bx+si],al
004d09  0000               add [bx+si],al
004d0b  0000               add [bx+si],al
004d0d  0000               add [bx+si],al
004d0f  0000               add [bx+si],al
004d11  0000               add [bx+si],al
004d13  0000               add [bx+si],al
004d15  0000               add [bx+si],al
004d17  0000               add [bx+si],al
004d19  0000               add [bx+si],al
004d1b  0000               add [bx+si],al
004d1d  0000               add [bx+si],al
004d1f  0000               add [bx+si],al
004d21  0000               add [bx+si],al
004d23  0E                 push cs
004d24  07                 pop es
004d25  43                 inc bx
004d26  41                 inc cx
004d27  8BFB               mov di,bx
004d29  BBE303             mov bx,0x3e3
004d2c  8907               mov [bx],ax
004d2e  897F02             mov [bx+0x2],di
004d31  894704             mov [bx+0x4],ax
004d34  895706             mov [bx+0x6],dx
004d37  894F08             mov [bx+0x8],cx
004d3a  89570A             mov [bx+0xa],dx
004d3d  894F0C             mov [bx+0xc],cx
004d40  897F0E             mov [bx+0xe],di
004d43  894710             mov [bx+0x10],ax
004d46  897F12             mov [bx+0x12],di
004d49  B80080             mov ax,0x8000
004d4c  894714             mov [bx+0x14],ax
004d4f  894716             mov [bx+0x16],ax
004d52  B80600             mov ax,0x6
004d55  B90800             mov cx,0x8
004d58  BE0E00             mov si,0xe
004d5b  FF1E7000           call far [0x70]
004d5f  C3                 ret
004d60  E8C201             call 0x4f25
004d63  7213               jc 0x4d78
004d65  803E9F0003         cmp byte [0x9f],0x3
004d6a  730D               jnc 0x4d79
004d6c  E8FD0C             call 0x5a6c
004d6f  7307               jnc 0x4d78
004d71  BE0C00             mov si,0xc
004d74  FF1E7000           call far [0x70]
004d78  C3                 ret
004d79  E83400             call 0x4db0
004d7c  8BF8               mov di,ax
004d7e  2BF9               sub di,cx
004d80  7902               jns 0x4d84
004d82  F7DF               neg di
004d84  8BF3               mov si,bx
004d86  2BF2               sub si,dx
004d88  7902               jns 0x4d8c
004d8a  F7DE               neg si
004d8c  3BFE               cmp di,si
004d8e  8B3E000B           mov di,[0xb00]
004d92  730F               jnc 0x4da3
004d94  2BC7               sub ax,di
004d96  2BCF               sub cx,di
004d98  E81500             call 0x4db0
004d9b  D1E7               shl di,1
004d9d  03C7               add ax,di
004d9f  03CF               add cx,di
004da1  EB0D               jmp short 0x4db0
004da3  2BDF               sub bx,di
004da5  2BD7               sub dx,di
004da7  E80600             call 0x4db0
004daa  D1E7               shl di,1
004dac  03DF               add bx,di
004dae  03D7               add dx,di
004db0  50                 push ax
004db1  53                 push bx
004db2  51                 push cx
004db3  52                 push dx
004db4  57                 push di
004db5  E8B4FF             call 0x4d6c
004db8  5F                 pop di
004db9  5A                 pop dx
004dba  59                 pop cx
004dbb  5B                 pop bx
004dbc  58                 pop ax
004dbd  C3                 ret
004dbe  0000               add [bx+si],al
004dc0  0000               add [bx+si],al
004dc2  0000               add [bx+si],al
004dc4  0000               add [bx+si],al
004dc6  0000               add [bx+si],al
004dc8  0000               add [bx+si],al
004dca  0000               add [bx+si],al
004dcc  003C               add [si],bh
004dce  087202             or [bp+si+0x2],dh
004dd1  B005               mov al,0x5
004dd3  32E4               xor ah,ah
004dd5  D0E0               shl al,1
004dd7  8BF8               mov di,ax
004dd9  FFA5CD04           jmp [di+0x4cd]
004ddd  DD04               fld qword [si]
004ddf  41                 inc cx
004de0  057F05             add ax,0x57f
004de3  46                 inc si
004de4  05EF04             add ax,0x4ef
004de7  6B05F5             imul ax,[di],byte -0xb
004dea  04F9               add al,0xf9
004dec  04C6               add al,0xc6
004dee  06                 push es
004def  AE                 scasb
004df0  0401               add al,0x1
004df2  C706B1040000       mov word [0x4b1],0x0
004df8  C706B7040000       mov word [0x4b7],0x0
004dfe  C3                 ret
004dff  C606AE0402         mov byte [0x4ae],0x2
004e04  C3                 ret
004e05  32C0               xor al,al
004e07  EB02               jmp short 0x4e0b
004e09  B0FF               mov al,0xff
004e0b  E343               jcxz 0x4e50
004e0d  50                 push ax
004e0e  06                 push es
004e0f  53                 push bx
004e10  51                 push cx
004e11  33C0               xor ax,ax
004e13  E8B7FF             call 0x4dcd
004e16  59                 pop cx
004e17  5F                 pop di
004e18  07                 pop es
004e19  E8F000             call 0x4f0c
004e1c  E84DFC             call 0x4a6c
004e1f  E8E000             call 0x4f02
004e22  23C9               and cx,cx
004e24  75F3               jnz 0x4e19
004e26  58                 pop ax
004e27  22C0               and al,al
004e29  B80100             mov ax,0x1
004e2c  741F               jz 0x4e4d
004e2e  C41EB304           les bx,[0x4b3]
004e32  268B07             mov ax,[es:bx]
004e35  268B5F02           mov bx,[es:bx+0x2]
004e39  C706B7040000       mov word [0x4b7],0x0
004e3f  E846FE             call 0x4c88
004e42  B80300             mov ax,0x3
004e45  803E9A0000         cmp byte [0x9a],0x0
004e4a  7401               jz 0x4e4d
004e4c  48                 dec ax
004e4d  E87DFF             call 0x4dcd
004e50  C3                 ret
004e51  E82D00             call 0x4e81
004e54  EB58               jmp short 0x4eae
004e56  E82800             call 0x4e81
004e59  A1B104             mov ax,[0x4b1]
004e5c  3B06AF04           cmp ax,[0x4af]
004e60  7319               jnc 0x4e7b
004e62  3D0400             cmp ax,0x4
004e65  7214               jc 0x4e7b
004e67  C41EB304           les bx,[0x4b3]
004e6b  8B0EAF04           mov cx,[0x4af]
004e6f  C606AE0400         mov byte [0x4ae],0x0
004e74  BE0E00             mov si,0xe
004e77  FF1E7000           call far [0x70]
004e7b  C606AE0400         mov byte [0x4ae],0x0
004e80  C3                 ret
004e81  B80080             mov ax,0x8000
004e84  8BD8               mov bx,ax
004e86  E8FFFD             call 0x4c88
004e89  C606AE0400         mov byte [0x4ae],0x0
004e8e  C3                 ret
004e8f  813E9700B400       cmp word [0x97],0xb4
004e95  7205               jc 0x4e9c
004e97  C606020BFF         mov byte [0xb02],0xff
004e9c  803E020B00         cmp byte [0xb02],0x0
004ea1  7408               jz 0x4eab
004ea3  E8DBFF             call 0x4e81
004ea6  E80500             call 0x4eae
004ea9  EBAE               jmp short 0x4e59
004eab  E8A8FF             call 0x4e56
004eae  C606AE0400         mov byte [0x4ae],0x0
004eb3  C43EB304           les di,[0x4b3]
004eb7  8B0EB104           mov cx,[0x4b1]
004ebb  3B0EAF04           cmp cx,[0x4af]
004ebf  7203               jc 0x4ec4
004ec1  E9D700             jmp 0x4f9b
004ec4  83F902             cmp cx,byte +0x2
004ec7  72B2               jc 0x4e7b
004ec9  FF360003           push word [0x300]
004ecd  FF360203           push word [0x302]
004ed1  E82B00             call 0x4eff
004ed4  E83500             call 0x4f0c
004ed7  80FF80             cmp bh,0x80
004eda  750D               jnz 0x4ee9
004edc  22DB               and bl,bl
004ede  7416               jz 0x4ef6
004ee0  E81C00             call 0x4eff
004ee3  23C9               and cx,cx
004ee5  75ED               jnz 0x4ed4
004ee7  EB0D               jmp short 0x4ef6
004ee9  06                 push es
004eea  57                 push di
004eeb  51                 push cx
004eec  E8D5FD             call 0x4cc4
004eef  59                 pop cx
004ef0  5F                 pop di
004ef1  07                 pop es
004ef2  23C9               and cx,cx
004ef4  75DE               jnz 0x4ed4
004ef6  8F060203           pop word [0x302]
004efa  8F060003           pop word [0x300]
004efe  C3                 ret
004eff  E80A00             call 0x4f0c
004f02  06                 push es
004f03  57                 push di
004f04  51                 push cx
004f05  E880FD             call 0x4c88
004f08  59                 pop cx
004f09  5F                 pop di
004f0a  07                 pop es
004f0b  C3                 ret
004f0c  BB0080             mov bx,0x8000
004f0f  E30B               jcxz 0x4f1c
004f11  268B05             mov ax,[es:di]
004f14  47                 inc di
004f15  47                 inc di
004f16  268B1D             mov bx,[es:di]
004f19  47                 inc di
004f1a  47                 inc di
004f1b  49                 dec cx
004f1c  C3                 ret
004f1d  1E                 push ds
004f1e  0E                 push cs
004f1f  1F                 pop ds
004f20  E80200             call 0x4f25
004f23  1F                 pop ds
004f24  C3                 ret
004f25  803EAE0400         cmp byte [0x4ae],0x0
004f2a  746E               jz 0x4f9a
004f2c  803EAE0402         cmp byte [0x4ae],0x2
004f31  7410               jz 0x4f43
004f33  833EB70400         cmp word [0x4b7],byte +0x0
004f38  751A               jnz 0x4f54
004f3a  A3B904             mov [0x4b9],ax
004f3d  891EBB04           mov [0x4bb],bx
004f41  EB36               jmp short 0x4f79
004f43  8A169A00           mov dl,[0x9a]
004f47  E8230D             call 0x5c6d
004f4a  7307               jnc 0x4f53
004f4c  BE3000             mov si,0x30
004f4f  FF1E7000           call far [0x70]
004f53  C3                 ret
004f54  3B06B904           cmp ax,[0x4b9]
004f58  751F               jnz 0x4f79
004f5a  3B1EBB04           cmp bx,[0x4bb]
004f5e  7519               jnz 0x4f79
004f60  833EB70401         cmp word [0x4b7],byte +0x1
004f65  7432               jz 0x4f99
004f67  E80F00             call 0x4f79
004f6a  B80180             mov ax,0x8001
004f6d  8BD8               mov bx,ax
004f6f  E80700             call 0x4f79
004f72  C706B7040000       mov word [0x4b7],0x0
004f78  C3                 ret
004f79  FF06B704           inc word [0x4b7]
004f7d  8B3EB104           mov di,[0x4b1]
004f81  3B3EAF04           cmp di,[0x4af]
004f85  7314               jnc 0x4f9b
004f87  D1E7               shl di,1
004f89  D1E7               shl di,1
004f8b  C436B304           les si,[0x4b3]
004f8f  03FE               add di,si
004f91  AB                 stosw
004f92  26891D             mov [es:di],bx
004f95  FF06B104           inc word [0x4b1]
004f99  F9                 stc
004f9a  C3                 ret
004f9b  06                 push es
004f9c  53                 push bx
004f9d  C41E7800           les bx,[0x78]
004fa1  26C707FAFF         mov word [es:bx],0xfffa
004fa6  5B                 pop bx
004fa7  07                 pop es
004fa8  F9                 stc
004fa9  C3                 ret
004faa  51                 push cx
004fab  52                 push dx
004fac  A31403             mov [0x314],ax
004faf  891E1603           mov [0x316],bx
004fb3  8B0E0003           mov cx,[0x300]
004fb7  8B160203           mov dx,[0x302]
004fbb  890E1003           mov [0x310],cx
004fbf  89161203           mov [0x312],dx
004fc3  E8D100             call 0x5097
004fc6  A19A00             mov ax,[0x9a]
004fc9  7209               jc 0x4fd4
004fcb  86E0               xchg ah,al
004fcd  BE1E00             mov si,0x1e
004fd0  FF1E7000           call far [0x70]
004fd4  8B1E1603           mov bx,[0x316]
004fd8  53                 push bx
004fd9  A11003             mov ax,[0x310]
004fdc  E8E5FC             call 0x4cc4
004fdf  A11403             mov ax,[0x314]
004fe2  5B                 pop bx
004fe3  50                 push ax
004fe4  E8DDFC             call 0x4cc4
004fe7  58                 pop ax
004fe8  8B1E1203           mov bx,[0x312]
004fec  53                 push bx
004fed  E8D4FC             call 0x4cc4
004ff0  5B                 pop bx
004ff1  A11003             mov ax,[0x310]
004ff4  E8CDFC             call 0x4cc4
004ff7  A11403             mov ax,[0x314]
004ffa  8B1E1203           mov bx,[0x312]
004ffe  50                 push ax
004fff  E886FC             call 0x4c88
005002  58                 pop ax
005003  5A                 pop dx
005004  59                 pop cx
005005  0BC9               or cx,cx
005007  743F               jz 0x5048
005009  52                 push dx
00500a  8BD1               mov dx,cx
00500c  8BFA               mov di,dx
00500e  D1E2               shl dx,1
005010  03D7               add dx,di
005012  D1EA               shr dx,1
005014  D1EA               shr dx,1
005016  803E920000         cmp byte [0x92],0x0
00501b  740F               jz 0x502c
00501d  8BCA               mov cx,dx
00501f  F7D9               neg cx
005021  5F                 pop di
005022  23FF               and di,di
005024  7505               jnz 0x502b
005026  E84F00             call 0x5078
005029  EB1D               jmp short 0x5048
00502b  57                 push di
00502c  03C1               add ax,cx
00502e  2BDA               sub bx,dx
005030  50                 push ax
005031  E890FC             call 0x4cc4
005034  58                 pop ax
005035  8B1E1603           mov bx,[0x316]
005039  2BDA               sub bx,dx
00503b  53                 push bx
00503c  E885FC             call 0x4cc4
00503f  5B                 pop bx
005040  5F                 pop di
005041  23FF               and di,di
005043  7403               jz 0x5048
005045  E80B00             call 0x5053
005048  A19A00             mov ax,[0x9a]
00504b  BE1E00             mov si,0x1e
00504e  FF1E7000           call far [0x70]
005052  C3                 ret
005053  A11003             mov ax,[0x310]
005056  03C1               add ax,cx
005058  E869FC             call 0x4cc4
00505b  A11003             mov ax,[0x310]
00505e  8B1E1603           mov bx,[0x316]
005062  53                 push bx
005063  E85EFC             call 0x4cc4
005066  5B                 pop bx
005067  A11403             mov ax,[0x314]
00506a  50                 push ax
00506b  53                 push bx
00506c  E819FC             call 0x4c88
00506f  5B                 pop bx
005070  58                 pop ax
005071  03C1               add ax,cx
005073  2BDA               sub bx,dx
005075  E94CFC             jmp 0x4cc4
005078  A11003             mov ax,[0x310]
00507b  8B1E1603           mov bx,[0x316]
00507f  53                 push bx
005080  50                 push ax
005081  E804FC             call 0x4c88
005084  58                 pop ax
005085  5B                 pop bx
005086  2BDA               sub bx,dx
005088  03C1               add ax,cx
00508a  53                 push bx
00508b  E836FC             call 0x4cc4
00508e  A11403             mov ax,[0x314]
005091  03C1               add ax,cx
005093  5B                 pop bx
005094  E92DFC             jmp 0x4cc4
005097  3BC1               cmp ax,cx
005099  7C01               jl 0x509c
00509b  91                 xchg ax,cx
00509c  3BDA               cmp bx,dx
00509e  7D02               jnl 0x50a2
0050a0  87DA               xchg bx,dx
0050a2  40                 inc ax
0050a3  49                 dec cx
0050a4  4B                 dec bx
0050a5  42                 inc dx
0050a6  E834FC             call 0x4cdd
0050a9  F9                 stc
0050aa  C3                 ret
0050ab  F8                 clc
0050ac  C3                 ret
0050ad  0000               add [bx+si],al
0050af  0000               add [bx+si],al
0050b1  00FF               add bh,bh
0050b3  C606A20700         mov byte [0x7a2],0x0
0050b8  E84401             call 0x51ff
0050bb  803E9F0003         cmp byte [0x9f],0x3
0050c0  7312               jnc 0x50d4
0050c2  BE0400             mov si,0x4
0050c5  803E020B00         cmp byte [0xb02],0x0
0050ca  7508               jnz 0x50d4
0050cc  813E9700B400       cmp word [0x97],0xb4
0050d2  722F               jc 0x5103
0050d4  50                 push ax
0050d5  53                 push bx
0050d6  32C0               xor al,al
0050d8  B90100             mov cx,0x1
0050db  BE2200             mov si,0x22
0050de  FF1E7000           call far [0x70]
0050e2  33C0               xor ax,ax
0050e4  E8E6FC             call 0x4dcd
0050e7  5B                 pop bx
0050e8  58                 pop ax
0050e9  E8A502             call 0x5391
0050ec  E87602             call 0x5365
0050ef  B80100             mov ax,0x1
0050f2  E8D8FC             call 0x4dcd
0050f5  A09E00             mov al,[0x9e]
0050f8  B90100             mov cx,0x1
0050fb  BE2200             mov si,0x22
0050fe  FF1E7000           call far [0x70]
005102  C3                 ret
005103  E81001             call 0x5216
005106  E85C02             call 0x5365
005109  B80500             mov ax,0x5
00510c  E9BEFC             jmp 0x4dcd
00510f  FF360003           push word [0x300]
005113  FF360203           push word [0x302]
005117  50                 push ax
005118  53                 push bx
005119  FF369A00           push word [0x9a]
00511d  33FF               xor di,di
00511f  57                 push di
005120  8B3E0003           mov di,[0x300]
005124  03F8               add di,ax
005126  8B360203           mov si,[0x302]
00512a  57                 push di
00512b  56                 push si
00512c  57                 push di
00512d  56                 push si
00512e  E84F05             call 0x5680
005131  C3                 ret
005132  C606A207FF         mov byte [0x7a2],0xff
005137  803E920000         cmp byte [0x92],0x0
00513c  7402               jz 0x5140
00513e  87CA               xchg cx,dx
005140  E8BC00             call 0x51ff
005143  803E020B00         cmp byte [0xb02],0x0
005148  7508               jnz 0x5152
00514a  813E9700B400       cmp word [0x97],0xb4
005150  7203               jc 0x5155
005152  E98F02             jmp 0x53e4
005155  33D2               xor dx,dx
005157  8816A107           mov [0x7a1],dl
00515b  89169D07           mov [0x79d],dx
00515f  89169F07           mov [0x79f],dx
005163  89161403           mov [0x314],dx
005167  89161603           mov [0x316],dx
00516b  89161803           mov [0x318],dx
00516f  89161A03           mov [0x31a],dx
005173  E8D001             call 0x5346
005176  50                 push ax
005177  53                 push bx
005178  33D2               xor dx,dx
00517a  B95A00             mov cx,0x5a
00517d  F7F1               div cx
00517f  8BF8               mov di,ax
005181  8BC3               mov ax,bx
005183  33D2               xor dx,dx
005185  F7F1               div cx
005187  3D0400             cmp ax,0x4
00518a  7203               jc 0x518f
00518c  B80300             mov ax,0x3
00518f  8BF0               mov si,ax
005191  5B                 pop bx
005192  58                 pop ax
005193  3BF7               cmp si,di
005195  741E               jz 0x51b5
005197  53                 push bx
005198  50                 push ax
005199  B85A00             mov ax,0x5a
00519c  47                 inc di
00519d  F7E7               mul di
00519f  8BD8               mov bx,ax
0051a1  58                 pop ax
0051a2  53                 push bx
0051a3  33F6               xor si,si
0051a5  3BC3               cmp ax,bx
0051a7  9C                 pushf
0051a8  E86B00             call 0x5216
0051ab  9D                 popf
0051ac  7403               jz 0x51b1
0051ae  E80E01             call 0x52bf
0051b1  58                 pop ax
0051b2  5B                 pop bx
0051b3  EBC1               jmp short 0x5176
0051b5  33F6               xor si,si
0051b7  3BC3               cmp ax,bx
0051b9  9C                 pushf
0051ba  E85900             call 0x5216
0051bd  9D                 popf
0051be  7403               jz 0x51c3
0051c0  E8FC00             call 0x52bf
0051c3  A10003             mov ax,[0x300]
0051c6  8B1E0203           mov bx,[0x302]
0051ca  8B0E9D07           mov cx,[0x79d]
0051ce  890E1403           mov [0x314],cx
0051d2  8B169F07           mov dx,[0x79f]
0051d6  89161603           mov [0x316],dx
0051da  803EA20700         cmp byte [0x7a2],0x0
0051df  741A               jz 0x51fb
0051e1  03C8               add cx,ax
0051e3  03D3               add dx,bx
0051e5  50                 push ax
0051e6  53                 push bx
0051e7  E876FB             call 0x4d60
0051ea  5B                 pop bx
0051eb  58                 pop ax
0051ec  8B0E1803           mov cx,[0x318]
0051f0  8B161A03           mov dx,[0x31a]
0051f4  03C8               add cx,ax
0051f6  03D3               add dx,bx
0051f8  E865FB             call 0x4d60
0051fb  E86701             call 0x5365
0051fe  C3                 ret
0051ff  890E1003           mov [0x310],cx
005203  89161203           mov [0x312],dx
005207  50                 push ax
005208  A10003             mov ax,[0x300]
00520b  A30403             mov [0x304],ax
00520e  A10203             mov ax,[0x302]
005211  A30603             mov [0x306],ax
005214  58                 pop ax
005215  C3                 ret
005216  8B0E1003           mov cx,[0x310]
00521a  8B161203           mov dx,[0x312]
00521e  803E920000         cmp byte [0x92],0x0
005223  7406               jz 0x522b
005225  055A00             add ax,0x5a
005228  83C35A             add bx,byte +0x5a
00522b  8BFB               mov di,bx
00522d  2BF8               sub di,ax
00522f  893E9300           mov [0x93],di
005233  23FF               and di,di
005235  7503               jnz 0x523a
005237  E9BF00             jmp 0x52f9
00523a  FF360003           push word [0x300]
00523e  FF360203           push word [0x302]
005242  51                 push cx
005243  52                 push dx
005244  FF369A00           push word [0x9a]
005248  BFFFFF             mov di,0xffff
00524b  57                 push di
00524c  56                 push si
00524d  53                 push bx
00524e  53                 push bx
00524f  50                 push ax
005250  50                 push ax
005251  E8BE00             call 0x5312
005254  A31403             mov [0x314],ax
005257  58                 pop ax
005258  E8C400             call 0x531f
00525b  A31603             mov [0x316],ax
00525e  58                 pop ax
00525f  E8B000             call 0x5312
005262  A31803             mov [0x318],ax
005265  58                 pop ax
005266  E8B600             call 0x531f
005269  A31A03             mov [0x31a],ax
00526c  5E                 pop si
00526d  5E                 pop si
00526e  FF361403           push word [0x314]
005272  FF361603           push word [0x316]
005276  FF361803           push word [0x318]
00527a  50                 push ax
00527b  8BC6               mov ax,si
00527d  E84DFB             call 0x4dcd
005280  A11403             mov ax,[0x314]
005283  3B061803           cmp ax,[0x318]
005287  7516               jnz 0x529f
005289  A11603             mov ax,[0x316]
00528c  3B061A03           cmp ax,[0x31a]
005290  750D               jnz 0x529f
005292  813E93005E01       cmp word [0x93],0x15e
005298  7321               jnc 0x52bb
00529a  83C414             add sp,byte +0x14
00529d  EB0A               jmp short 0x52a9
00529f  833E930002         cmp word [0x93],byte +0x2
0052a4  7315               jnc 0x52bb
0052a6  83C414             add sp,byte +0x14
0052a9  A11803             mov ax,[0x318]
0052ac  8B1E1A03           mov bx,[0x31a]
0052b0  03060003           add ax,[0x300]
0052b4  031E0203           add bx,[0x302]
0052b8  E9CDF9             jmp 0x4c88
0052bb  E8C203             call 0x5680
0052be  C3                 ret
0052bf  803EA20700         cmp byte [0x7a2],0x0
0052c4  7508               jnz 0x52ce
0052c6  B80100             mov ax,0x1
0052c9  E801FB             call 0x4dcd
0052cc  EB2B               jmp short 0x52f9
0052ce  E8A4F9             call 0x4c75
0052d1  C41EB304           les bx,[0x4b3]
0052d5  268B07             mov ax,[es:bx]
0052d8  268B5F02           mov bx,[es:bx+0x2]
0052dc  C706B7040000       mov word [0x4b7],0x0
0052e2  E8A3F9             call 0x4c88
0052e5  B80300             mov ax,0x3
0052e8  E8E2FA             call 0x4dcd
0052eb  A1B104             mov ax,[0x4b1]
0052ee  2D0300             sub ax,0x3
0052f1  7206               jc 0x52f9
0052f3  A3B104             mov [0x4b1],ax
0052f6  E8B5FB             call 0x4eae
0052f9  803EA10700         cmp byte [0x7a1],0x0
0052fe  7511               jnz 0x5311
005300  C606A107FF         mov byte [0x7a1],0xff
005305  A11403             mov ax,[0x314]
005308  A39D07             mov [0x79d],ax
00530b  A11603             mov ax,[0x316]
00530e  A39F07             mov [0x79f],ax
005311  C3                 ret
005312  5F                 pop di
005313  E8D106             call 0x59e7
005316  8B0E1003           mov cx,[0x310]
00531a  E81100             call 0x532e
00531d  FFE7               jmp di
00531f  5F                 pop di
005320  E8D106             call 0x59f4
005323  8B0E1203           mov cx,[0x312]
005327  E80400             call 0x532e
00532a  F7D8               neg ax
00532c  FFE7               jmp di
00532e  8BD0               mov dx,ax
005330  8BC3               mov ax,bx
005332  8BD9               mov bx,cx
005334  E80300             call 0x533a
005337  8BC2               mov ax,dx
005339  C3                 ret
00533a  8BC8               mov cx,ax
00533c  8BC2               mov ax,dx
00533e  F7E3               mul bx
005340  91                 xchg ax,cx
005341  F7E3               mul bx
005343  03D1               add dx,cx
005345  C3                 ret
005346  51                 push cx
005347  52                 push dx
005348  B96801             mov cx,0x168
00534b  33D2               xor dx,dx
00534d  F7F1               div cx
00534f  52                 push dx
005350  3BD9               cmp bx,cx
005352  7408               jz 0x535c
005354  33D2               xor dx,dx
005356  8BC3               mov ax,bx
005358  F7F1               div cx
00535a  8BDA               mov bx,dx
00535c  58                 pop ax
00535d  3BC3               cmp ax,bx
00535f  7201               jc 0x5362
005361  93                 xchg ax,bx
005362  5A                 pop dx
005363  59                 pop cx
005364  C3                 ret
005365  0E                 push cs
005366  07                 pop es
005367  FC                 cld
005368  BE0403             mov si,0x304
00536b  8BFE               mov di,si
00536d  AD                 lodsw
00536e  2B068400           sub ax,[0x84]
005372  AB                 stosw
005373  8BD8               mov bx,ax
005375  AD                 lodsw
005376  2B068600           sub ax,[0x86]
00537a  AB                 stosw
00537b  8BC8               mov cx,ax
00537d  BE1403             mov si,0x314
005380  AD                 lodsw
005381  03C3               add ax,bx
005383  AB                 stosw
005384  AD                 lodsw
005385  03C1               add ax,cx
005387  AB                 stosw
005388  AD                 lodsw
005389  03C3               add ax,bx
00538b  AB                 stosw
00538c  AD                 lodsw
00538d  03C1               add ax,cx
00538f  AB                 stosw
005390  C3                 ret
005391  3BC3               cmp ax,bx
005393  720B               jc 0x53a0
005395  81C36801           add bx,0x168
005399  EB05               jmp short 0x53a0
00539b  3BC3               cmp ax,bx
00539d  7201               jc 0x53a0
00539f  93                 xchg ax,bx
0053a0  803E920000         cmp byte [0x92],0x0
0053a5  7406               jz 0x53ad
0053a7  055A00             add ax,0x5a
0053aa  83C35A             add bx,byte +0x5a
0053ad  8B0E1003           mov cx,[0x310]
0053b1  890E1003           mov [0x310],cx
0053b5  8B0E1203           mov cx,[0x312]
0053b9  890E1203           mov [0x312],cx
0053bd  53                 push bx
0053be  50                 push ax
0053bf  50                 push ax
0053c0  50                 push ax
0053c1  E84EFF             call 0x5312
0053c4  A31C03             mov [0x31c],ax
0053c7  58                 pop ax
0053c8  E854FF             call 0x531f
0053cb  8BD8               mov bx,ax
0053cd  A11C03             mov ax,[0x31c]
0053d0  03060003           add ax,[0x300]
0053d4  031E0203           add bx,[0x302]
0053d8  E8ADF8             call 0x4c88
0053db  58                 pop ax
0053dc  58                 pop ax
0053dd  5B                 pop bx
0053de  40                 inc ax
0053df  3BC3               cmp ax,bx
0053e1  7EDA               jng 0x53bd
0053e3  C3                 ret
0053e4  50                 push ax
0053e5  53                 push bx
0053e6  33C0               xor ax,ax
0053e8  E8E2F9             call 0x4dcd
0053eb  5B                 pop bx
0053ec  58                 pop ax
0053ed  E8ABFF             call 0x539b
0053f0  E882F8             call 0x4c75
0053f3  C41EB304           les bx,[0x4b3]
0053f7  268B07             mov ax,[es:bx]
0053fa  268B5F02           mov bx,[es:bx+0x2]
0053fe  E887F8             call 0x4c88
005401  B80200             mov ax,0x2
005404  E9C6F9             jmp 0x4dcd
005407  0000               add [bx+si],al
005409  0000               add [bx+si],al
00540b  0000               add [bx+si],al
00540d  0000               add [bx+si],al
00540f  0001               add [bx+di],al
005411  0000               add [bx+si],al
005413  813E9700B400       cmp word [0x97],0xb4
005419  7205               jc 0x5420
00541b  C606020BFF         mov byte [0xb02],0xff
005420  8BEC               mov bp,sp
005422  83EC18             sub sp,byte +0x18
005425  3D0300             cmp ax,0x3
005428  7226               jc 0x5450
00542a  894EF0             mov [bp-0x10],cx
00542d  895EFE             mov [bp-0x2],bx
005430  8946F8             mov [bp-0x8],ax
005433  D1E0               shl ax,1
005435  D1E0               shl ax,1
005437  03D8               add bx,ax
005439  895EFC             mov [bp-0x4],bx
00543c  FF369A00           push word [0x9a]
005440  E8D201             call 0x5615
005443  730B               jnc 0x5450
005445  E80F00             call 0x5457
005448  E82A02             call 0x5675
00544b  7303               jnc 0x5450
00544d  E80700             call 0x5457
005450  58                 pop ax
005451  83C418             add sp,byte +0x18
005454  E962F7             jmp 0x4bb9
005457  06                 push es
005458  1F                 pop ds
005459  E8DA00             call 0x5536
00545c  8B46F4             mov ax,[bp-0xc]
00545f  8946F6             mov [bp-0xa],ax
005462  C746EE0000         mov word [bp-0x12],0x0
005467  E82E00             call 0x5498
00546a  E8F800             call 0x5565
00546d  8B46EC             mov ax,[bp-0x14]
005470  807EE802           cmp byte [bp-0x18],0x2
005474  7212               jc 0x5488
005476  FF46EE             inc word [bp-0x12]
005479  8B5EEA             mov bx,[bp-0x16]
00547c  3B5EEE             cmp bx,[bp-0x12]
00547f  7507               jnz 0x5488
005481  C746EE0000         mov word [bp-0x12],0x0
005486  F7EB               imul bx
005488  0146F6             add [bp-0xa],ax
00548b  8B46F6             mov ax,[bp-0xa]
00548e  3B46F2             cmp ax,[bp-0xe]
005491  7CD4               jl 0x5467
005493  1E                 push ds
005494  07                 pop es
005495  0E                 push cs
005496  1F                 pop ds
005497  C3                 ret
005498  C746FA0000         mov word [bp-0x6],0x0
00549d  8B5EFE             mov bx,[bp-0x2]
0054a0  43                 inc bx
0054a1  43                 inc bx
0054a2  8B0F               mov cx,[bx]
0054a4  8B46F6             mov ax,[bp-0xa]
0054a7  83C304             add bx,byte +0x4
0054aa  8BF9               mov di,cx
0054ac  8B17               mov dx,[bx]
0054ae  8BCA               mov cx,dx
0054b0  80FE80             cmp dh,0x80
0054b3  741A               jz 0x54cf
0054b5  3BD7               cmp dx,di
0054b7  7C02               jl 0x54bb
0054b9  87D7               xchg dx,di
0054bb  3BC2               cmp ax,dx
0054bd  7CE8               jl 0x54a7
0054bf  3BC7               cmp ax,di
0054c1  7DE4               jnl 0x54a7
0054c3  53                 push bx
0054c4  51                 push cx
0054c5  E81700             call 0x54df
0054c8  E83B00             call 0x5506
0054cb  59                 pop cx
0054cc  5B                 pop bx
0054cd  EBD5               jmp short 0x54a4
0054cf  80FA01             cmp dl,0x1
0054d2  750A               jnz 0x54de
0054d4  83C304             add bx,byte +0x4
0054d7  8B0F               mov cx,[bx]
0054d9  80FD80             cmp ch,0x80
0054dc  75C6               jnz 0x54a4
0054de  C3                 ret
0054df  8B77FA             mov si,[bx-0x6]
0054e2  8B7FFC             mov di,[bx-0x4]
0054e5  8B4FFE             mov cx,[bx-0x2]
0054e8  8B17               mov dx,[bx]
0054ea  3BD7               cmp dx,di
0054ec  7C04               jl 0x54f2
0054ee  87CE               xchg cx,si
0054f0  87D7               xchg dx,di
0054f2  8BC1               mov ax,cx
0054f4  2BFA               sub di,dx
0054f6  740D               jz 0x5505
0054f8  8B46F6             mov ax,[bp-0xa]
0054fb  2BC2               sub ax,dx
0054fd  2BF1               sub si,cx
0054ff  F7EE               imul si
005501  F7FF               idiv di
005503  03C1               add ax,cx
005505  C3                 ret
005506  8BD0               mov dx,ax
005508  8B76FC             mov si,[bp-0x4]
00550b  8B46FA             mov ax,[bp-0x6]
00550e  3B46F0             cmp ax,[bp-0x10]
005511  7322               jnc 0x5535
005513  FF46FA             inc word [bp-0x6]
005516  23C0               and ax,ax
005518  7415               jz 0x552f
00551a  48                 dec ax
00551b  8BD8               mov bx,ax
00551d  D1E3               shl bx,1
00551f  8B08               mov cx,[bx+si]
005521  40                 inc ax
005522  3BCA               cmp cx,dx
005524  7C09               jl 0x552f
005526  8BD8               mov bx,ax
005528  D1E3               shl bx,1
00552a  8908               mov [bx+si],cx
00552c  48                 dec ax
00552d  75EB               jnz 0x551a
00552f  8BD8               mov bx,ax
005531  D1E3               shl bx,1
005533  8910               mov [bx+si],dx
005535  C3                 ret
005536  C746F4FF7F         mov word [bp-0xc],0x7fff
00553b  C746F20080         mov word [bp-0xe],0x8000
005540  8B5EFE             mov bx,[bp-0x2]
005543  43                 inc bx
005544  43                 inc bx
005545  8B07               mov ax,[bx]
005547  43                 inc bx
005548  43                 inc bx
005549  80FC80             cmp ah,0x80
00554c  7505               jnz 0x5553
00554e  3C01               cmp al,0x1
005550  74F1               jz 0x5543
005552  C3                 ret
005553  3B46F4             cmp ax,[bp-0xc]
005556  7D03               jnl 0x555b
005558  8946F4             mov [bp-0xc],ax
00555b  3B46F2             cmp ax,[bp-0xe]
00555e  7CE3               jl 0x5543
005560  8946F2             mov [bp-0xe],ax
005563  EBDE               jmp short 0x5543
005565  8B76FC             mov si,[bp-0x4]
005568  33C0               xor ax,ax
00556a  8B4EFA             mov cx,[bp-0x6]
00556d  E326               jcxz 0x5595
00556f  8BD8               mov bx,ax
005571  D1E3               shl bx,1
005573  50                 push ax
005574  56                 push si
005575  1E                 push ds
005576  55                 push bp
005577  A90100             test ax,0x1
00557a  8B00               mov ax,[bx+si]
00557c  8B5EF6             mov bx,[bp-0xa]
00557f  0E                 push cs
005580  1F                 pop ds
005581  7505               jnz 0x5588
005583  E81400             call 0x559a
005586  EB03               jmp short 0x558b
005588  E82100             call 0x55ac
00558b  5D                 pop bp
00558c  1F                 pop ds
00558d  5E                 pop si
00558e  58                 pop ax
00558f  40                 inc ax
005590  3B46FA             cmp ax,[bp-0x6]
005593  72DA               jc 0x556f
005595  C3                 ret
005596  0000               add [bx+si],al
005598  0000               add [bx+si],al
00559a  833E630D00         cmp word [0xd63],byte +0x0
00559f  7403               jz 0x55a4
0055a1  E8D100             call 0x5675
0055a4  A3860C             mov [0xc86],ax
0055a7  891E880C           mov [0xc88],bx
0055ab  C3                 ret
0055ac  833E630D00         cmp word [0xd63],byte +0x0
0055b1  7403               jz 0x55b6
0055b3  E8BF00             call 0x5675
0055b6  8BC8               mov cx,ax
0055b8  8BD3               mov dx,bx
0055ba  870E860C           xchg cx,[0xc86]
0055be  8716880C           xchg dx,[0xc88]
0055c2  3BC1               cmp ax,cx
0055c4  7201               jc 0x55c7
0055c6  91                 xchg ax,cx
0055c7  803E020B00         cmp byte [0xb02],0x0
0055cc  7503               jnz 0x55d1
0055ce  E90CF7             jmp 0x4cdd
0055d1  BE0C00             mov si,0xc
0055d4  FF1E7000           call far [0x70]
0055d8  C3                 ret
0055d9  0000               add [bx+si],al
0055db  0100               add [bx+si],ax
0055dd  0002               add [bp+si],al
0055df  0402               add al,0x2
0055e1  005A00             add [bp+si+0x0],bl
0055e4  000A               add [bp+si],cl
0055e6  E187               loope 0x556f
0055e8  020A               add cl,[bp+si]
0055ea  01E1               add cx,sp
0055ec  8702               xchg ax,[bp+si]
0055ee  0205               add al,[di]
0055f0  87E1               xchg sp,cx
0055f2  0302               add ax,[bp+si]
0055f4  058787             add ax,0x8787
0055f7  015A0A             add [bp+si+0xa],bx
0055fa  0000               add [bx+si],al
0055fc  018711E1           add [bx-0x1eef],ax
005600  E103               loope 0x5605
005602  050100             add ax,0x1
005605  0003               add [bp+di],al
005607  0A01               or al,[bx+di]
005609  0000               add [bx+si],al
00560b  0305               add ax,[di]
00560d  0200               add al,[bx+si]
00560f  0000               add [bx+si],al
005611  0001               add [bx+di],al
005613  0000               add [bx+si],al
005615  C706630D0000       mov word [0xd63],0x0
00561b  A09000             mov al,[0x90]
00561e  FEC8               dec al
005620  F8                 clc
005621  784F               js 0x5672
005623  803E020B00         cmp byte [0xb02],0x0
005628  7502               jnz 0x562c
00562a  32C0               xor al,al
00562c  8AD8               mov bl,al
00562e  D0E3               shl bl,1
005630  D0E3               shl bl,1
005632  02D8               add bl,al
005634  32FF               xor bh,bh
005636  81C3C90C           add bx,0xcc9
00563a  8BF3               mov si,bx
00563c  AC                 lodsb
00563d  8846E8             mov [bp-0x18],al
005640  AC                 lodsb
005641  32E4               xor ah,ah
005643  8946EA             mov [bp-0x16],ax
005646  AC                 lodsb
005647  F72E000B           imul word [0xb00]
00564b  8946EC             mov [bp-0x14],ax
00564e  AC                 lodsb
00564f  32E4               xor ah,ah
005651  803E920000         cmp byte [0x92],0x0
005656  7408               jz 0x5660
005658  803E020B00         cmp byte [0xb02],0x0
00565d  7401               jz 0x5660
00565f  AC                 lodsb
005660  E81200             call 0x5675
005663  06                 push es
005664  A09B00             mov al,[0x9b]
005667  8AE0               mov ah,al
005669  BE1E00             mov si,0x1e
00566c  FF1E7000           call far [0x70]
005670  07                 pop es
005671  F9                 stc
005672  C3                 ret
005673  0000               add [bx+si],al
005675  32C0               xor al,al
005677  C3                 ret
005678  0000               add [bx+si],al
00567a  0000               add [bx+si],al
00567c  0000               add [bx+si],al
00567e  0000               add [bx+si],al
005680  55                 push bp
005681  8BEC               mov bp,sp
005683  83EC2A             sub sp,byte +0x2a
005686  8B460E             mov ax,[bp+0xe]
005689  E87202             call 0x58fe
00568c  89460E             mov [bp+0xe],ax
00568f  A39A00             mov [0x9a],ax
005692  8B460A             mov ax,[bp+0xa]
005695  8B5E08             mov bx,[bp+0x8]
005698  E81502             call 0x58b0
00569b  8946DA             mov [bp-0x26],ax
00569e  8B4606             mov ax,[bp+0x6]
0056a1  8B5E04             mov bx,[bp+0x4]
0056a4  E80902             call 0x58b0
0056a7  C646D600           mov byte [bp-0x2a],0x0
0056ab  3B46DA             cmp ax,[bp-0x26]
0056ae  7F04               jg 0x56b4
0056b0  C646D6FF           mov byte [bp-0x2a],0xff
0056b4  8946D8             mov [bp-0x28],ax
0056b7  F74612FFFF         test word [bp+0x12],0xffff
0056bc  7503               jnz 0x56c1
0056be  FF4612             inc word [bp+0x12]
0056c1  F74610FFFF         test word [bp+0x10],0xffff
0056c6  7503               jnz 0x56cb
0056c8  FF4610             inc word [bp+0x10]
0056cb  8B4610             mov ax,[bp+0x10]
0056ce  8B5E12             mov bx,[bp+0x12]
0056d1  3BC3               cmp ax,bx
0056d3  7702               ja 0x56d7
0056d5  8BC3               mov ax,bx
0056d7  F7E0               mul ax
0056d9  BB6400             mov bx,0x64
0056dc  E80A02             call 0x58e9
0056df  7303               jnc 0x56e4
0056e1  E9D100             jmp 0x57b5
0056e4  8946DC             mov [bp-0x24],ax
0056e7  8956DE             mov [bp-0x22],dx
0056ea  8B5E12             mov bx,[bp+0x12]
0056ed  E8E701             call 0x58d7
0056f0  E8E401             call 0x58d7
0056f3  8946F8             mov [bp-0x8],ax
0056f6  8956FA             mov [bp-0x6],dx
0056f9  33C0               xor ax,ax
0056fb  8946FE             mov [bp-0x2],ax
0056fe  8946EC             mov [bp-0x14],ax
005701  8946EE             mov [bp-0x12],ax
005704  8B46DC             mov ax,[bp-0x24]
005707  8B56DE             mov dx,[bp-0x22]
00570a  8B5E10             mov bx,[bp+0x10]
00570d  895EFC             mov [bp-0x4],bx
005710  E8C401             call 0x58d7
005713  E8C101             call 0x58d7
005716  8946F4             mov [bp-0xc],ax
005719  8956F6             mov [bp-0xa],dx
00571c  E8CA01             call 0x58e9
00571f  7303               jnc 0x5724
005721  E99100             jmp 0x57b5
005724  8BF2               mov si,dx
005726  8BF8               mov di,ax
005728  E8BE01             call 0x58e9
00572b  7303               jnc 0x5730
00572d  E98500             jmp 0x57b5
005730  2B46DC             sub ax,[bp-0x24]
005733  1B56DE             sbb dx,[bp-0x22]
005736  8946F0             mov [bp-0x10],ax
005739  8956F2             mov [bp-0xe],dx
00573c  D1E7               shl di,1
00573e  D1D6               rcl si,1
005740  897EE8             mov [bp-0x18],di
005743  8976EA             mov [bp-0x16],si
005746  E8DE00             call 0x5827
005749  E87200             call 0x57be
00574c  8B46F0             mov ax,[bp-0x10]
00574f  8B5EF2             mov bx,[bp-0xe]
005752  03C0               add ax,ax
005754  13DB               adc bx,bx
005756  0346E4             add ax,[bp-0x1c]
005759  135EE6             adc bx,[bp-0x1a]
00575c  0346E4             add ax,[bp-0x1c]
00575f  135EE6             adc bx,[bp-0x1a]
005762  3B5EE2             cmp bx,[bp-0x1e]
005765  7C0A               jl 0x5771
005767  7505               jnz 0x576e
005769  3B46E0             cmp ax,[bp-0x20]
00576c  7203               jc 0x5771
00576e  E89400             call 0x5805
005771  E86F00             call 0x57e3
005774  8B46EE             mov ax,[bp-0x12]
005777  3B46EA             cmp ax,[bp-0x16]
00577a  7CCA               jl 0x5746
00577c  7508               jnz 0x5786
00577e  8B46EC             mov ax,[bp-0x14]
005781  3B46E8             cmp ax,[bp-0x18]
005784  72C0               jc 0x5746
005786  E89E00             call 0x5827
005789  E83200             call 0x57be
00578c  8B46E4             mov ax,[bp-0x1c]
00578f  8B5EE6             mov bx,[bp-0x1a]
005792  D1EB               shr bx,1
005794  D1D8               rcr ax,1
005796  0346F0             add ax,[bp-0x10]
005799  135EF2             adc bx,[bp-0xe]
00579c  3B5EE2             cmp bx,[bp-0x1e]
00579f  7F0A               jg 0x57ab
0057a1  7505               jnz 0x57a8
0057a3  3B46E0             cmp ax,[bp-0x20]
0057a6  7703               ja 0x57ab
0057a8  E83800             call 0x57e3
0057ab  E85700             call 0x5805
0057ae  F746FC0080         test word [bp-0x4],0x8000
0057b3  74D1               jz 0x5786
0057b5  8BE5               mov sp,bp
0057b7  5D                 pop bp
0057b8  E85801             call 0x5913
0057bb  C21400             ret 0x14
0057be  8B46EC             mov ax,[bp-0x14]
0057c1  0346F8             add ax,[bp-0x8]
0057c4  8946E4             mov [bp-0x1c],ax
0057c7  8B46EE             mov ax,[bp-0x12]
0057ca  1346FA             adc ax,[bp-0x6]
0057cd  8946E6             mov [bp-0x1a],ax
0057d0  8B46E8             mov ax,[bp-0x18]
0057d3  2B46F4             sub ax,[bp-0xc]
0057d6  8946E0             mov [bp-0x20],ax
0057d9  8B46EA             mov ax,[bp-0x16]
0057dc  1B46F6             sbb ax,[bp-0xa]
0057df  8946E2             mov [bp-0x1e],ax
0057e2  C3                 ret
0057e3  FF46FE             inc word [bp-0x2]
0057e6  8B46E4             mov ax,[bp-0x1c]
0057e9  0146F0             add [bp-0x10],ax
0057ec  8B46E6             mov ax,[bp-0x1a]
0057ef  1146F2             adc [bp-0xe],ax
0057f2  8B46E4             mov ax,[bp-0x1c]
0057f5  0346F8             add ax,[bp-0x8]
0057f8  8946EC             mov [bp-0x14],ax
0057fb  8B46E6             mov ax,[bp-0x1a]
0057fe  1346FA             adc ax,[bp-0x6]
005801  8946EE             mov [bp-0x12],ax
005804  C3                 ret
005805  FF4EFC             dec word [bp-0x4]
005808  8B46E0             mov ax,[bp-0x20]
00580b  2946F0             sub [bp-0x10],ax
00580e  8B46E2             mov ax,[bp-0x1e]
005811  1946F2             sbb [bp-0xe],ax
005814  8B46E0             mov ax,[bp-0x20]
005817  2B46F4             sub ax,[bp-0xc]
00581a  8946E8             mov [bp-0x18],ax
00581d  8B46E2             mov ax,[bp-0x1e]
005820  1B46F6             sbb ax,[bp-0xa]
005823  8946EA             mov [bp-0x16],ax
005826  C3                 ret
005827  8B560E             mov dx,[bp+0xe]
00582a  8B76FE             mov si,[bp-0x2]
00582d  8B7EFC             mov di,[bp-0x4]
005830  F7460C0080         test word [bp+0xc],0x8000
005835  7537               jnz 0x586e
005837  56                 push si
005838  57                 push di
005839  8BC6               mov ax,si
00583b  8BDF               mov bx,di
00583d  8BC8               mov cx,ax
00583f  8BD3               mov dx,bx
005841  F7D8               neg ax
005843  E81600             call 0x585c
005846  5F                 pop di
005847  5E                 pop si
005848  56                 push si
005849  57                 push di
00584a  F7DF               neg di
00584c  8BC6               mov ax,si
00584e  8BDF               mov bx,di
005850  8BC8               mov cx,ax
005852  8BD3               mov dx,bx
005854  F7D8               neg ax
005856  E80300             call 0x585c
005859  5F                 pop di
00585a  5E                 pop si
00585b  C3                 ret
00585c  034616             add ax,[bp+0x16]
00585f  035E14             add bx,[bp+0x14]
005862  034E16             add cx,[bp+0x16]
005865  035614             add dx,[bp+0x14]
005868  55                 push bp
005869  E871F4             call 0x4cdd
00586c  5D                 pop bp
00586d  C3                 ret
00586e  E80E00             call 0x587f
005871  F7DE               neg si
005873  E80900             call 0x587f
005876  F7DE               neg si
005878  F7DF               neg di
00587a  E80200             call 0x587f
00587d  F7DE               neg si
00587f  8BC6               mov ax,si
005881  8BDF               mov bx,di
005883  E82A00             call 0x58b0
005886  807ED600           cmp byte [bp-0x2a],0x0
00588a  750B               jnz 0x5897
00588c  3B46DA             cmp ax,[bp-0x26]
00588f  7C05               jl 0x5896
005891  3B46D8             cmp ax,[bp-0x28]
005894  7E0C               jng 0x58a2
005896  C3                 ret
005897  3B46DA             cmp ax,[bp-0x26]
00589a  7D06               jnl 0x58a2
00589c  3B46D8             cmp ax,[bp-0x28]
00589f  7E01               jng 0x58a2
0058a1  C3                 ret
0058a2  57                 push di
0058a3  56                 push si
0058a4  037616             add si,[bp+0x16]
0058a7  037E14             add di,[bp+0x14]
0058aa  E84A00             call 0x58f7
0058ad  5E                 pop si
0058ae  5F                 pop di
0058af  C3                 ret
0058b0  F7DB               neg bx
0058b2  0AE4               or ah,ah
0058b4  780F               js 0x58c5
0058b6  0AFF               or bh,bh
0058b8  7805               js 0x58bf
0058ba  2BD8               sub bx,ax
0058bc  8BC3               mov ax,bx
0058be  C3                 ret
0058bf  057017             add ax,0x1770
0058c2  03C3               add ax,bx
0058c4  C3                 ret
0058c5  0AFF               or bh,bh
0058c7  7808               js 0x58d1
0058c9  F7D8               neg ax
0058cb  05D007             add ax,0x7d0
0058ce  2BC3               sub ax,bx
0058d0  C3                 ret
0058d1  05A00F             add ax,0xfa0
0058d4  2BC3               sub ax,bx
0058d6  C3                 ret
0058d7  0BDB               or bx,bx
0058d9  F9                 stc
0058da  740C               jz 0x58e8
0058dc  33C9               xor cx,cx
0058de  87CA               xchg cx,dx
0058e0  91                 xchg ax,cx
0058e1  F7F3               div bx
0058e3  91                 xchg ax,cx
0058e4  F7F3               div bx
0058e6  87CA               xchg cx,dx
0058e8  C3                 ret
0058e9  8BC8               mov cx,ax
0058eb  8BC2               mov ax,dx
0058ed  F7E3               mul bx
0058ef  7205               jc 0x58f6
0058f1  91                 xchg ax,cx
0058f2  F7E3               mul bx
0058f4  03D1               add dx,cx
0058f6  C3                 ret
0058f7  8BC6               mov ax,si
0058f9  8BDF               mov bx,di
0058fb  E98AF3             jmp 0x4c88
0058fe  803E6F0000         cmp byte [0x6f],0x0
005903  7524               jnz 0x5929
005905  50                 push ax
005906  BE3200             mov si,0x32
005909  FF1E7000           call far [0x70]
00590d  268B1F             mov bx,[es:bx]
005910  58                 pop ax
005911  EB12               jmp short 0x5925
005913  803E6F0000         cmp byte [0x6f],0x0
005918  750F               jnz 0x5929
00591a  BE3200             mov si,0x32
00591d  FF1E7000           call far [0x70]
005921  268B5F02           mov bx,[es:bx+0x2]
005925  0E                 push cs
005926  E80100             call 0x592a
005929  C3                 ret
00592a  06                 push es
00592b  53                 push bx
00592c  CB                 retf
00592d  0000               add [bx+si],al
00592f  0000               add [bx+si],al
005931  0000               add [bx+si],al
005933  3B02               cmp ax,[bp+si]
005935  7704               ja 0x593b
005937  B206               mov dl,0x6
005939  ED                 in ax,dx
00593a  0827               or [bx],ah
00593c  0B610D             or sp,[bx+di+0xd]
00593f  99                 cwd
005940  0F                 db 0x0f
005941  D011               rcl byte [bx+di],1
005943  06                 push es
005944  143A               adc al,0x3a
005946  16                 push ss
005947  6C                 insb
005948  189C1ACB           sbb [si-0x34e6],bl
00594c  1CF7               sbb al,0xf7
00594e  1E                 push ds
00594f  2021               and [bx+di],ah
005951  48                 dec ax
005952  236C25             and bp,[si+0x25]
005955  8D27               lea sp,[bx]
005957  AC                 lodsb
005958  29C7               sub di,ax
00595a  2BDF               sub bx,di
00595c  2DF32F             sub ax,0x2ff3
00595f  0332               add si,[bp+si]
005961  0F34               sysenter
005963  18361C38           sbb [0x381c],dh
005967  1C3A               sbb al,0x3a
005969  17                 pop ss
00596a  3C0E               cmp al,0xe
00596c  3E0040EC           add [ds:bx+si-0x14],al
005970  41                 inc cx
005971  D443               aam 0x43
005973  B645               mov dh,0x45
005975  93                 xchg ax,bx
005976  47                 inc di
005977  6A49               push byte +0x49
005979  3C4B               cmp al,0x4b
00597b  084DCD             or [di-0x33],cl
00597e  4E                 dec si
00597f  8D5046             lea dx,[bx+si+0x46]
005982  52                 push dx
005983  F9                 stc
005984  53                 push bx
005985  A6                 cmpsb
005986  55                 push bp
005987  4B                 dec bx
005988  57                 push di
005989  EA58825A13         jmp 0x135a:0x8258
00598e  5C                 pop sp
00598f  9C                 pushf
005990  5D                 pop bp
005991  1F                 pop ds
005992  5F                 pop di
005993  9A600D6279         call 0x7962:0xd60
005998  63DD               arpl bp,bx
00599a  6439668D           cmp [fs:bp-0x73],sp
00599e  67D9681D           fldcw [eax+0x1d]
0059a2  6A59               push byte +0x59
0059a4  6B8C6CB76D         imul cx,[si-0x4894],byte +0x6d
0059a9  D96EF3             fldcw [bp-0xd]
0059ac  6F                 outsw
0059ad  0471               add al,0x71
0059af  0C72               or al,0x72
0059b1  0B7301             or si,[bp+di+0x1]
0059b4  74EF               jz 0x59a5
0059b6  74D3               jz 0x598b
0059b8  75AD               jnz 0x5967
0059ba  767F               jna 0x5a3b
0059bc  7747               ja 0x5a05
0059be  7806               js 0x59c6
0059c0  79BC               jns 0x597e
0059c2  7968               jns 0x5a2c
0059c4  7A0A               jpe 0x59d0
0059c6  7BA3               jpo 0x596b
0059c8  7B32               jpo 0x59fc
0059ca  7CB8               jl 0x5984
0059cc  7C33               jl 0x5a01
0059ce  7DA5               jnl 0x5975
0059d0  7D0E               jnl 0x59e0
0059d2  7E6C               jng 0x5a40
0059d4  7EC1               jng 0x5997
0059d6  7E0B               jng 0x59e3
0059d8  7F4C               jg 0x5a26
0059da  7F83               jg 0x595f
0059dc  7FB0               jg 0x598e
0059de  7FD3               jg 0x59b3
0059e0  7FEC               jg 0x59ce
0059e2  7FFB               jg 0x59df
0059e4  7F00               jg 0x59e6
0059e6  805583EC           adc byte [di-0x7d],0xec
0059ea  008BEC83           add [bp+di-0x7c14],cl
0059ee  46                 inc si
0059ef  045A               add al,0x5a
0059f1  EB07               jmp short 0x59fa
0059f3  90                 nop
0059f4  55                 push bp
0059f5  83EC00             sub sp,byte +0x0
0059f8  8BEC               mov bp,sp
0059fa  C606201000         mov byte [0x1020],0x0
0059ff  8B4604             mov ax,[bp+0x4]
005a02  85C0               test ax,ax
005a04  7D06               jnl 0x5a0c
005a06  F7D8               neg ax
005a08  F6162010           not byte [0x1020]
005a0c  33D2               xor dx,dx
005a0e  B96801             mov cx,0x168
005a11  F7F9               idiv cx
005a13  8BC2               mov ax,dx
005a15  3DB400             cmp ax,0xb4
005a18  7E07               jng 0x5a21
005a1a  2DB400             sub ax,0xb4
005a1d  F6162010           not byte [0x1020]
005a21  3D5A00             cmp ax,0x5a
005a24  7E05               jng 0x5a2b
005a26  F7D8               neg ax
005a28  05B400             add ax,0xb4
005a2b  D1E0               shl ax,1
005a2d  8BF0               mov si,ax
005a2f  8B9C2110           mov bx,[si+0x1021]
005a33  8BCB               mov cx,bx
005a35  33C0               xor ax,ax
005a37  F8                 clc
005a38  D1D3               rcl bx,1
005a3a  D1D0               rcl ax,1
005a3c  803E201000         cmp byte [0x1020],0x0
005a41  740A               jz 0x5a4d
005a43  F7D3               not bx
005a45  F7D0               not ax
005a47  83C301             add bx,byte +0x1
005a4a  150000             adc ax,0x0
005a4d  83C400             add sp,byte +0x0
005a50  5D                 pop bp
005a51  C3                 ret
005a52  0000               add [bx+si],al
005a54  0000               add [bx+si],al
005a56  0000               add [bx+si],al
005a58  0000               add [bx+si],al
005a5a  0000               add [bx+si],al
005a5c  0000               add [bx+si],al
005a5e  0000               add [bx+si],al
005a60  0000               add [bx+si],al
005a62  0000               add [bx+si],al
005a64  0000               add [bx+si],al
005a66  0000               add [bx+si],al
005a68  0000               add [bx+si],al
005a6a  0000               add [bx+si],al
005a6c  C606830001         mov byte [0x83],0x1
005a71  803E920000         cmp byte [0x92],0x0
005a76  7539               jnz 0x5ab1
005a78  E8F201             call 0x5c6d
005a7b  730C               jnc 0x5a89
005a7d  91                 xchg ax,cx
005a7e  87DA               xchg bx,dx
005a80  E8EA01             call 0x5c6d
005a83  91                 xchg ax,cx
005a84  87DA               xchg bx,dx
005a86  7301               jnc 0x5a89
005a88  C3                 ret
005a89  A35411             mov [0x1154],ax
005a8c  891E5611           mov [0x1156],bx
005a90  890E5811           mov [0x1158],cx
005a94  89165A11           mov [0x115a],dx
005a98  E82800             call 0x5ac3
005a9b  803E830000         cmp byte [0x83],0x0
005aa0  7411               jz 0x5ab3
005aa2  A15411             mov ax,[0x1154]
005aa5  8B1E5611           mov bx,[0x1156]
005aa9  8B0E5811           mov cx,[0x1158]
005aad  8B165A11           mov dx,[0x115a]
005ab1  F9                 stc
005ab2  C3                 ret
005ab3  B8FFFF             mov ax,0xffff
005ab6  8BD8               mov bx,ax
005ab8  8BC8               mov cx,ax
005aba  8BD0               mov dx,ax
005abc  C606830000         mov byte [0x83],0x0
005ac1  F8                 clc
005ac2  C3                 ret
005ac3  BB5411             mov bx,0x1154
005ac6  E8F400             call 0x5bbd
005ac9  8AE8               mov ch,al
005acb  BB5811             mov bx,0x1158
005ace  E8EC00             call 0x5bbd
005ad1  0AC5               or al,ch
005ad3  7501               jnz 0x5ad6
005ad5  C3                 ret
005ad6  A15811             mov ax,[0x1158]
005ad9  2B065411           sub ax,[0x1154]
005add  70D4               jo 0x5ab3
005adf  A35011             mov [0x1150],ax
005ae2  A15A11             mov ax,[0x115a]
005ae5  2B065611           sub ax,[0x1156]
005ae9  70C8               jo 0x5ab3
005aeb  A35211             mov [0x1152],ax
005aee  BB5411             mov bx,0x1154
005af1  E8C900             call 0x5bbd
005af4  8AE8               mov ch,al
005af6  BB5811             mov bx,0x1158
005af9  E8C100             call 0x5bbd
005afc  8AD0               mov dl,al
005afe  0AC5               or al,ch
005b00  7501               jnz 0x5b03
005b02  C3                 ret
005b03  22D5               and dl,ch
005b05  7406               jz 0x5b0d
005b07  C606830000         mov byte [0x83],0x0
005b0c  C3                 ret
005b0d  22ED               and ch,ch
005b0f  7503               jnz 0x5b14
005b11  E8D500             call 0x5be9
005b14  C606830002         mov byte [0x83],0x2
005b19  833E501100         cmp word [0x1150],byte +0x0
005b1e  751E               jnz 0x5b3e
005b20  A15611             mov ax,[0x1156]
005b23  3B068A00           cmp ax,[0x8a]
005b27  7D06               jnl 0x5b2f
005b29  A18A00             mov ax,[0x8a]
005b2c  A35611             mov [0x1156],ax
005b2f  A18E00             mov ax,[0x8e]
005b32  3B065611           cmp ax,[0x1156]
005b36  7D03               jnl 0x5b3b
005b38  A35611             mov [0x1156],ax
005b3b  EB76               jmp short 0x5bb3
005b3d  90                 nop
005b3e  833E521100         cmp word [0x1152],byte +0x0
005b43  751E               jnz 0x5b63
005b45  A15411             mov ax,[0x1154]
005b48  3B068800           cmp ax,[0x88]
005b4c  7D06               jnl 0x5b54
005b4e  A18800             mov ax,[0x88]
005b51  A35411             mov [0x1154],ax
005b54  A18C00             mov ax,[0x8c]
005b57  3B065411           cmp ax,[0x1154]
005b5b  7D03               jnl 0x5b60
005b5d  A35411             mov [0x1154],ax
005b60  EB51               jmp short 0x5bb3
005b62  90                 nop
005b63  A15411             mov ax,[0x1154]
005b66  3B068800           cmp ax,[0x88]
005b6a  7D0D               jnl 0x5b79
005b6c  A18800             mov ax,[0x88]
005b6f  50                 push ax
005b70  E89C00             call 0x5c0f
005b73  8F065411           pop word [0x1154]
005b77  EB3A               jmp short 0x5bb3
005b79  A18C00             mov ax,[0x8c]
005b7c  3B065411           cmp ax,[0x1154]
005b80  7D0A               jnl 0x5b8c
005b82  50                 push ax
005b83  E88900             call 0x5c0f
005b86  8F065411           pop word [0x1154]
005b8a  EB27               jmp short 0x5bb3
005b8c  A15611             mov ax,[0x1156]
005b8f  3B068A00           cmp ax,[0x8a]
005b93  7D0D               jnl 0x5ba2
005b95  A18A00             mov ax,[0x8a]
005b98  50                 push ax
005b99  E86200             call 0x5bfe
005b9c  8F065611           pop word [0x1156]
005ba0  EB11               jmp short 0x5bb3
005ba2  A18E00             mov ax,[0x8e]
005ba5  3B065611           cmp ax,[0x1156]
005ba9  7D08               jnl 0x5bb3
005bab  50                 push ax
005bac  E84F00             call 0x5bfe
005baf  8F065611           pop word [0x1156]
005bb3  22ED               and ch,ch
005bb5  7503               jnz 0x5bba
005bb7  E82F00             call 0x5be9
005bba  E931FF             jmp 0x5aee
005bbd  32D2               xor dl,dl
005bbf  8B07               mov ax,[bx]
005bc1  3B068800           cmp ax,[0x88]
005bc5  7D02               jnl 0x5bc9
005bc7  B201               mov dl,0x1
005bc9  3B068C00           cmp ax,[0x8c]
005bcd  7E02               jng 0x5bd1
005bcf  B202               mov dl,0x2
005bd1  8B4702             mov ax,[bx+0x2]
005bd4  3B068A00           cmp ax,[0x8a]
005bd8  7D03               jnl 0x5bdd
005bda  80C204             add dl,0x4
005bdd  3B068E00           cmp ax,[0x8e]
005be1  7E03               jng 0x5be6
005be3  80C208             add dl,0x8
005be6  8AC2               mov al,dl
005be8  C3                 ret
005be9  A15411             mov ax,[0x1154]
005bec  87065811           xchg ax,[0x1158]
005bf0  A35411             mov [0x1154],ax
005bf3  A15611             mov ax,[0x1156]
005bf6  87065A11           xchg ax,[0x115a]
005bfa  A35611             mov [0x1156],ax
005bfd  C3                 ret
005bfe  2B065611           sub ax,[0x1156]
005c02  F72E5011           imul word [0x1150]
005c06  F73E5211           idiv word [0x1152]
005c0a  01065411           add [0x1154],ax
005c0e  C3                 ret
005c0f  2B065411           sub ax,[0x1154]
005c13  F72E5211           imul word [0x1152]
005c17  F73E5011           idiv word [0x1150]
005c1b  01065611           add [0x1156],ax
005c1f  C3                 ret
005c20  803E920000         cmp byte [0x92],0x0
005c25  7536               jnz 0x5c5d
005c27  50                 push ax
005c28  53                 push bx
005c29  51                 push cx
005c2a  52                 push dx
005c2b  E83EFE             call 0x5a6c
005c2e  7205               jc 0x5c35
005c30  87DA               xchg bx,dx
005c32  E837FE             call 0x5a6c
005c35  5A                 pop dx
005c36  59                 pop cx
005c37  5B                 pop bx
005c38  58                 pop ax
005c39  7323               jnc 0x5c5e
005c3b  8B3E8800           mov di,[0x88]
005c3f  8B368C00           mov si,[0x8c]
005c43  E81900             call 0x5c5f
005c46  91                 xchg ax,cx
005c47  E81500             call 0x5c5f
005c4a  91                 xchg ax,cx
005c4b  8B3E8A00           mov di,[0x8a]
005c4f  8B368E00           mov si,[0x8e]
005c53  93                 xchg ax,bx
005c54  E80800             call 0x5c5f
005c57  93                 xchg ax,bx
005c58  92                 xchg ax,dx
005c59  E80300             call 0x5c5f
005c5c  92                 xchg ax,dx
005c5d  F9                 stc
005c5e  C3                 ret
005c5f  3BC7               cmp ax,di
005c61  7D03               jnl 0x5c66
005c63  8BC7               mov ax,di
005c65  C3                 ret
005c66  3BC6               cmp ax,si
005c68  7602               jna 0x5c6c
005c6a  8BC6               mov ax,si
005c6c  C3                 ret
005c6d  803E920000         cmp byte [0x92],0x0
005c72  7518               jnz 0x5c8c
005c74  3B068C00           cmp ax,[0x8c]
005c78  7714               ja 0x5c8e
005c7a  3B1E8E00           cmp bx,[0x8e]
005c7e  770E               ja 0x5c8e
005c80  3B068800           cmp ax,[0x88]
005c84  7C08               jl 0x5c8e
005c86  3B1E8A00           cmp bx,[0x8a]
005c8a  7C02               jl 0x5c8e
005c8c  F9                 stc
005c8d  C3                 ret
005c8e  F8                 clc
005c8f  C3                 ret
005c90  0000               add [bx+si],al
005c92  0000               add [bx+si],al
005c94  0000               add [bx+si],al
005c96  0000               add [bx+si],al
005c98  0800               or [bx+si],al
005c9a  0000               add [bx+si],al
005c9c  0032               add [bp+si],dh
005c9e  ED                 in ax,dx
005c9f  E30E               jcxz 0x5caf
005ca1  53                 push bx
005ca2  06                 push es
005ca3  880E8C13           mov [0x138c],cl
005ca7  E80E01             call 0x5db8
005caa  07                 pop es
005cab  5B                 pop bx
005cac  E83B01             call 0x5dea
005caf  C3                 ret
005cb0  803E6F0000         cmp byte [0x6f],0x0
005cb5  7506               jnz 0x5cbd
005cb7  E80D00             call 0x5cc7
005cba  E9F6EC             jmp 0x49b3
005cbd  BE2400             mov si,0x24
005cc0  FF1E7000           call far [0x70]
005cc4  E9ECEC             jmp 0x49b3
005cc7  22E4               and ah,ah
005cc9  7928               jns 0x5cf3
005ccb  803E6F0000         cmp byte [0x6f],0x0
005cd0  7518               jnz 0x5cea
005cd2  50                 push ax
005cd3  53                 push bx
005cd4  51                 push cx
005cd5  52                 push dx
005cd6  BE2400             mov si,0x24
005cd9  FF1E7000           call far [0x70]
005cdd  E80A00             call 0x5cea
005ce0  5A                 pop dx
005ce1  59                 pop cx
005ce2  5B                 pop bx
005ce3  58                 pop ax
005ce4  80E47F             and ah,0x7f
005ce7  E9DB01             jmp 0x5ec5
005cea  891E8413           mov [0x1384],bx
005cee  890E8613           mov [0x1386],cx
005cf2  C3                 ret
005cf3  A38013             mov [0x1380],ax
005cf6  891E8413           mov [0x1384],bx
005cfa  890E8613           mov [0x1386],cx
005cfe  C70688130800       mov word [0x1388],0x8
005d04  C606990000         mov byte [0x99],0x0
005d09  C7068A130000       mov word [0x138a],0x0
005d0f  C70688150000       mov word [0x1588],0x0
005d15  803E7C0003         cmp byte [0x7c],0x3
005d1a  7417               jz 0x5d33
005d1c  22C0               and al,al
005d1e  7419               jz 0x5d39
005d20  E84F02             call 0x5f72
005d23  833E881500         cmp word [0x1588],byte +0x0
005d28  740F               jz 0x5d39
005d2a  C6069900FF         mov byte [0x99],0xff
005d2f  891E8813           mov [0x1388],bx
005d33  C7068A13FFFF       mov word [0x138a],0xffff
005d39  8B1E8413           mov bx,[0x1384]
005d3d  8B0E8613           mov cx,[0x1386]
005d41  803E990000         cmp byte [0x99],0x0
005d46  7403               jz 0x5d4b
005d48  E85400             call 0x5d9f
005d4b  A18013             mov ax,[0x1380]
005d4e  8B168213           mov dx,[0x1382]
005d52  803E990000         cmp byte [0x99],0x0
005d57  7405               jz 0x5d5e
005d59  E84601             call 0x5ea2
005d5c  EB19               jmp short 0x5d77
005d5e  0BDB               or bx,bx
005d60  7505               jnz 0x5d67
005d62  BB0800             mov bx,0x8
005d65  8BCB               mov cx,bx
005d67  33D2               xor dx,dx
005d69  803E6F0000         cmp byte [0x6f],0x0
005d6e  7507               jnz 0x5d77
005d70  BE2400             mov si,0x24
005d73  FF1E7000           call far [0x70]
005d77  891E8413           mov [0x1384],bx
005d7b  890E8613           mov [0x1386],cx
005d7f  C3                 ret
005d80  0000               add [bx+si],al
005d82  0305               add ax,[di]
005d84  0203               add al,[bp+di]
005d86  0304               add ax,[si]
005d88  0101               add [bx+di],ax
005d8a  0403               add al,0x3
005d8c  050302             add ax,0x203
005d8f  0105               add [di],ax
005d91  0203               add al,[bp+di]
005d93  0104               add [si],ax
005d95  01E8               add ax,bp
005d97  06                 push es
005d98  00A18013           add [bx+di+0x1380],ah
005d9c  E90301             jmp 0x5ea2
005d9f  8B1E8813           mov bx,[0x1388]
005da3  83FB0A             cmp bx,byte +0xa
005da6  7203               jc 0x5dab
005da8  BB0A00             mov bx,0xa
005dab  D0E3               shl bl,1
005dad  8B9F7014           mov bx,[bx+0x1470]
005db1  8ACF               mov cl,bh
005db3  32ED               xor ch,ch
005db5  32FF               xor bh,bh
005db7  C3                 ret
005db8  A10003             mov ax,[0x300]
005dbb  8B1E0203           mov bx,[0x302]
005dbf  53                 push bx
005dc0  8BD8               mov bx,ax
005dc2  803E8A1300         cmp byte [0x138a],0x0
005dc7  7503               jnz 0x5dcc
005dc9  E84F00             call 0x5e1b
005dcc  58                 pop ax
005dcd  53                 push bx
005dce  8BD8               mov bx,ax
005dd0  803E8B1300         cmp byte [0x138b],0x0
005dd5  7503               jnz 0x5dda
005dd7  E86800             call 0x5e42
005dda  58                 pop ax
005ddb  A30003             mov [0x300],ax
005dde  891E0203           mov [0x302],bx
005de2  BE0800             mov si,0x8
005de5  FF1E7000           call far [0x70]
005de9  C3                 ret
005dea  803E8A1300         cmp byte [0x138a],0x0
005def  7508               jnz 0x5df9
005df1  A10003             mov ax,[0x300]
005df4  23C0               and ax,ax
005df6  7901               jns 0x5df9
005df8  C3                 ret
005df9  8A0E8C13           mov cl,[0x138c]
005dfd  32ED               xor ch,ch
005dff  A18213             mov ax,[0x1382]
005e02  803E7C0000         cmp byte [0x7c],0x0
005e07  750A               jnz 0x5e13
005e09  803E990000         cmp byte [0x99],0x0
005e0e  7403               jz 0x5e13
005e10  E94603             jmp 0x6159
005e13  BE2600             mov si,0x26
005e16  FF1E7000           call far [0x70]
005e1a  C3                 ret
005e1b  A18613             mov ax,[0x1386]
005e1e  803E811301         cmp byte [0x1381],0x1
005e23  7410               jz 0x5e35
005e25  803E821300         cmp byte [0x1382],0x0
005e2a  7415               jz 0x5e41
005e2c  A08C13             mov al,[0x138c]
005e2f  32E4               xor ah,ah
005e31  F7268413           mul word [0x1384]
005e35  803E821301         cmp byte [0x1382],0x1
005e3a  7503               jnz 0x5e3f
005e3c  D1E8               shr ax,1
005e3e  48                 dec ax
005e3f  2BD8               sub bx,ax
005e41  C3                 ret
005e42  A18613             mov ax,[0x1386]
005e45  803E811301         cmp byte [0x1381],0x1
005e4a  7509               jnz 0x5e55
005e4c  A08C13             mov al,[0x138c]
005e4f  32E4               xor ah,ah
005e51  F7268413           mul word [0x1384]
005e55  803E831302         cmp byte [0x1383],0x2
005e5a  740B               jz 0x5e67
005e5c  803E831301         cmp byte [0x1383],0x1
005e61  7502               jnz 0x5e65
005e63  D1E8               shr ax,1
005e65  2BD8               sub bx,ax
005e67  C3                 ret
005e68  0000               add [bx+si],al
005e6a  0000               add [bx+si],al
005e6c  0000               add [bx+si],al
005e6e  0000               add [bx+si],al
005e70  FF00               inc word [bx+si]
005e72  0100               add [bx+si],ax
005e74  0100               add [bx+si],ax
005e76  0100               add [bx+si],ax
005e78  0100               add [bx+si],ax
005e7a  0100               add [bx+si],ax
005e7c  0100               add [bx+si],ax
005e7e  0100               add [bx+si],ax
005e80  0100               add [bx+si],ax
005e82  2B00               sub ax,[bx+si]
005e84  0000               add [bx+si],al
005e86  0000               add [bx+si],al
005e88  0000               add [bx+si],al
005e8a  0000               add [bx+si],al
005e8c  0000               add [bx+si],al
005e8e  0000               add [bx+si],al
005e90  0000               add [bx+si],al
005e92  0000               add [bx+si],al
005e94  0000               add [bx+si],al
005e96  0000               add [bx+si],al
005e98  0000               add [bx+si],al
005e9a  0000               add [bx+si],al
005e9c  0000               add [bx+si],al
005e9e  0000               add [bx+si],al
005ea0  0000               add [bx+si],al
005ea2  803E7C0003         cmp byte [0x7c],0x3
005ea7  741B               jz 0x5ec4
005ea9  88266115           mov [0x1561],ah
005ead  3A066015           cmp al,[0x1560]
005eb1  7427               jz 0x5eda
005eb3  A26015             mov [0x1560],al
005eb6  53                 push bx
005eb7  51                 push cx
005eb8  E88500             call 0x5f40
005ebb  59                 pop cx
005ebc  5B                 pop bx
005ebd  721B               jc 0x5eda
005ebf  C6066015FF         mov byte [0x1560],0xff
005ec4  C3                 ret
005ec5  A36A15             mov [0x156a],ax
005ec8  891E6C15           mov [0x156c],bx
005ecc  890E6E15           mov [0x156e],cx
005ed0  89167015           mov [0x1570],dx
005ed4  33DB               xor bx,bx
005ed6  891E8813           mov [0x1388],bx
005eda  23DB               and bx,bx
005edc  7524               jnz 0x5f02
005ede  A16A15             mov ax,[0x156a]
005ee1  A36215             mov [0x1562],ax
005ee4  A16E15             mov ax,[0x156e]
005ee7  A36615             mov [0x1566],ax
005eea  A16C15             mov ax,[0x156c]
005eed  23C0               and ax,ax
005eef  7501               jnz 0x5ef2
005ef1  40                 inc ax
005ef2  A36415             mov [0x1564],ax
005ef5  A17015             mov ax,[0x1570]
005ef8  23C0               and ax,ax
005efa  7501               jnz 0x5efd
005efc  40                 inc ax
005efd  A36815             mov [0x1568],ax
005f00  EB31               jmp short 0x5f33
005f02  891E6215           mov [0x1562],bx
005f06  891E6615           mov [0x1566],bx
005f0a  890E6415           mov [0x1564],cx
005f0e  890E6815           mov [0x1568],cx
005f12  803E611500         cmp byte [0x1561],0x0
005f17  751A               jnz 0x5f33
005f19  8B1E8100           mov bx,[0x81]
005f1d  B91027             mov cx,0x2710
005f20  3BD9               cmp bx,cx
005f22  730F               jnc 0x5f33
005f24  F7E1               mul cx
005f26  F7F3               div bx
005f28  8BD8               mov bx,ax
005f2a  23DB               and bx,bx
005f2c  7501               jnz 0x5f2f
005f2e  43                 inc bx
005f2f  891E6215           mov [0x1562],bx
005f33  E84B00             call 0x5f81
005f36  8B1E8A15           mov bx,[0x158a]
005f3a  8B0E8C15           mov cx,[0x158c]
005f3e  F9                 stc
005f3f  C3                 ret
005f40  A18815             mov ax,[0x1588]
005f43  23C0               and ax,ax
005f45  7506               jnz 0x5f4d
005f47  C6066015FF         mov byte [0x1560],0xff
005f4c  C3                 ret
005f4d  C70686150000       mov word [0x1586],0x0
005f53  C5368615           lds si,[0x1586]
005f57  B91000             mov cx,0x10
005f5a  BF7215             mov di,0x1572
005f5d  0E                 push cs
005f5e  07                 pop es
005f5f  F3A4               rep movsb
005f61  0E                 push cs
005f62  1F                 pop ds
005f63  803E72152B         cmp byte [0x1572],0x2b
005f68  C606791500         mov byte [0x1579],0x0
005f6d  F9                 stc
005f6e  7401               jz 0x5f71
005f70  F5                 cmc
005f71  C3                 ret
005f72  8EC2               mov es,dx
005f74  33F6               xor si,si
005f76  26803C2B           cmp byte [es:si],0x2b
005f7a  7504               jnz 0x5f80
005f7c  89168815           mov [0x1588],dx
005f80  C3                 ret
005f81  A07A15             mov al,[0x157a]
005f84  2A067C15           sub al,[0x157c]
005f88  32E4               xor ah,ah
005f8a  50                 push ax
005f8b  F7266215           mul word [0x1562]
005f8f  F7366415           div word [0x1564]
005f93  A38A15             mov [0x158a],ax
005f96  58                 pop ax
005f97  F7266615           mul word [0x1566]
005f9b  F7366815           div word [0x1568]
005f9f  A38C15             mov [0x158c],ax
005fa2  C3                 ret
005fa3  E80900             call 0x5faf
005fa6  8B1E8E15           mov bx,[0x158e]
005faa  8B0E8C15           mov cx,[0x158c]
005fae  C3                 ret
005faf  53                 push bx
005fb0  51                 push cx
005fb1  E8CDFF             call 0x5f81
005fb4  A17315             mov ax,[0x1573]
005fb7  D1E0               shl ax,1
005fb9  051000             add ax,0x10
005fbc  C53E8615           lds di,[0x1586]
005fc0  03F8               add di,ax
005fc2  33D2               xor dx,dx
005fc4  E31E               jcxz 0x5fe4
005fc6  268A07             mov al,[es:bx]
005fc9  43                 inc bx
005fca  2E2A067615         sub al,[cs:0x1576]
005fcf  2E3A067315         cmp al,[cs:0x1573]
005fd4  730C               jnc 0x5fe2
005fd6  32E4               xor ah,ah
005fd8  8BF7               mov si,di
005fda  03F0               add si,ax
005fdc  0214               add dl,[si]
005fde  7302               jnc 0x5fe2
005fe0  FEC6               inc dh
005fe2  E2E2               loop 0x5fc6
005fe4  0E                 push cs
005fe5  1F                 pop ds
005fe6  8BC2               mov ax,dx
005fe8  F7266215           mul word [0x1562]
005fec  F7366415           div word [0x1564]
005ff0  A38E15             mov [0x158e],ax
005ff3  59                 pop cx
005ff4  5B                 pop bx
005ff5  C3                 ret
005ff6  C70682150000       mov word [0x1582],0x0
005ffc  C70684150000       mov word [0x1584],0x0
006002  2A067615           sub al,[0x1576]
006006  3A067315           cmp al,[0x1573]
00600a  7201               jc 0x600d
00600c  C3                 ret
00600d  32E4               xor ah,ah
00600f  D1E0               shl ax,1
006011  C43E8615           les di,[0x1586]
006015  8BDF               mov bx,di
006017  83C310             add bx,byte +0x10
00601a  03D8               add bx,ax
00601c  26033F             add di,[es:bx]
00601f  033E7715           add di,[0x1577]
006023  803E791500         cmp byte [0x1579],0x0
006028  7405               jz 0x602f
00602a  EB77               jmp short 0x60a3
00602c  90                 nop
00602d  5F                 pop di
00602e  07                 pop es
00602f  E85900             call 0x608b
006032  06                 push es
006033  57                 push di
006034  D0E0               shl al,1
006036  32E4               xor ah,ah
006038  8BF8               mov di,ax
00603a  FFA52E17           jmp [di+0x172e]
00603e  3617               ss pop ss
006040  6517               gs pop ss
006042  5B                 pop bx
006043  17                 pop ss
006044  6717               pop ss
006046  A18215             mov ax,[0x1582]
006049  8B1E8415           mov bx,[0x1584]
00604d  8A0E9200           mov cl,[0x92]
006051  80E101             and cl,0x1
006054  8A2E6115           mov ch,[0x1561]
006058  3ACD               cmp cl,ch
00605a  7508               jnz 0x6064
00605c  22C9               and cl,cl
00605e  7405               jz 0x6065
006060  F7D8               neg ax
006062  EB01               jmp short 0x6065
006064  93                 xchg ax,bx
006065  E8AB01             call 0x6213
006068  5F                 pop di
006069  07                 pop es
00606a  C3                 ret
00606b  E89300             call 0x6101
00606e  A38215             mov [0x1582],ax
006071  891E8415           mov [0x1584],bx
006075  EBB6               jmp short 0x602d
006077  E88700             call 0x6101
00607a  8BC8               mov cx,ax
00607c  8BD3               mov dx,bx
00607e  870E8215           xchg cx,[0x1582]
006082  87168415           xchg dx,[0x1584]
006086  E89501             call 0x621e
006089  EBA2               jmp short 0x602d
00608b  268B0D             mov cx,[es:di]
00608e  86E9               xchg ch,cl
006090  47                 inc di
006091  47                 inc di
006092  32C0               xor al,al
006094  F6C580             test ch,0x80
006097  7402               jz 0x609b
006099  0402               add al,0x2
00609b  F6C180             test cl,0x80
00609e  7402               jz 0x60a2
0060a0  FEC0               inc al
0060a2  C3                 ret
0060a3  06                 push es
0060a4  57                 push di
0060a5  33C0               xor ax,ax
0060a7  E823ED             call 0x4dcd
0060aa  5F                 pop di
0060ab  07                 pop es
0060ac  E8DCFF             call 0x608b
0060af  06                 push es
0060b0  57                 push di
0060b1  D0E0               shl al,1
0060b3  32E4               xor ah,ah
0060b5  8BF8               mov di,ax
0060b7  FF95AF17           call [di+0x17af]
0060bb  5F                 pop di
0060bc  07                 pop es
0060bd  EBED               jmp short 0x60ac
0060bf  B717               mov bh,0x17
0060c1  C517               lds dx,[bx]
0060c3  D017               rcl byte [bx],1
0060c5  D017               rcl byte [bx],1
0060c7  FF0EB104           dec word [0x4b1]
0060cb  B80300             mov ax,0x3
0060ce  E8FCEC             call 0x4dcd
0060d1  58                 pop ax
0060d2  E971FF             jmp 0x6046
0060d5  B80300             mov ax,0x3
0060d8  E8F2EC             call 0x4dcd
0060db  33C0               xor ax,ax
0060dd  E9EDEC             jmp 0x4dcd
0060e0  E81E00             call 0x6101
0060e3  A38215             mov [0x1582],ax
0060e6  891E8415           mov [0x1584],bx
0060ea  F7DB               neg bx
0060ec  803E920000         cmp byte [0x92],0x0
0060f1  7403               jz 0x60f6
0060f3  F7D8               neg ax
0060f5  93                 xchg ax,bx
0060f6  03060003           add ax,[0x300]
0060fa  031E0203           add bx,[0x302]
0060fe  E987EB             jmp 0x4c88
006101  8AC5               mov al,ch
006103  E81000             call 0x6116
006106  E82200             call 0x612b
006109  50                 push ax
00610a  8AC1               mov al,cl
00610c  E80700             call 0x6116
00610f  E83000             call 0x6142
006112  8BD8               mov bx,ax
006114  58                 pop ax
006115  C3                 ret
006116  33D2               xor dx,dx
006118  247F               and al,0x7f
00611a  8AD8               mov bl,al
00611c  32FF               xor bh,bh
00611e  2440               and al,0x40
006120  7406               jz 0x6128
006122  FECF               dec bh
006124  4A                 dec dx
006125  80CB80             or bl,0x80
006128  8BC3               mov ax,bx
00612a  C3                 ret
00612b  8B1E6215           mov bx,[0x1562]
00612f  83FB01             cmp bx,byte +0x1
006132  7402               jz 0x6136
006134  F7EB               imul bx
006136  8B1E6415           mov bx,[0x1564]
00613a  83FB01             cmp bx,byte +0x1
00613d  7402               jz 0x6141
00613f  F7FB               idiv bx
006141  C3                 ret
006142  8B1E6615           mov bx,[0x1566]
006146  83FB01             cmp bx,byte +0x1
006149  7402               jz 0x614d
00614b  F7EB               imul bx
00614d  8B1E6815           mov bx,[0x1568]
006151  83FB01             cmp bx,byte +0x1
006154  7402               jz 0x6158
006156  F7FB               idiv bx
006158  C3                 ret
006159  803E6015FF         cmp byte [0x1560],0xff
00615e  7445               jz 0x61a5
006160  E343               jcxz 0x61a5
006162  FF369E00           push word [0x9e]
006166  A39015             mov [0x1590],ax
006169  06                 push es
00616a  53                 push bx
00616b  E83800             call 0x61a6
00616e  51                 push cx
00616f  32C0               xor al,al
006171  B90100             mov cx,0x1
006174  E86DEA             call 0x4be4
006177  803E791500         cmp byte [0x1579],0x0
00617c  7408               jz 0x6186
00617e  A19A00             mov ax,[0x9a]
006181  86C4               xchg al,ah
006183  E833EA             call 0x4bb9
006186  59                 pop cx
006187  5B                 pop bx
006188  07                 pop es
006189  268A07             mov al,[es:bx]
00618c  22C0               and al,al
00618e  740C               jz 0x619c
006190  06                 push es
006191  53                 push bx
006192  51                 push cx
006193  E860FE             call 0x5ff6
006196  59                 pop cx
006197  5B                 pop bx
006198  07                 pop es
006199  43                 inc bx
00619a  E2ED               loop 0x6189
00619c  58                 pop ax
00619d  50                 push ax
00619e  E843EA             call 0x4be4
0061a1  8F069E00           pop word [0x9e]
0061a5  C3                 ret
0061a6  51                 push cx
0061a7  E805FE             call 0x5faf
0061aa  E80500             call 0x61b2
0061ad  E83500             call 0x61e5
0061b0  59                 pop cx
0061b1  C3                 ret
0061b2  A18E15             mov ax,[0x158e]
0061b5  803E611500         cmp byte [0x1561],0x0
0061ba  7407               jz 0x61c3
0061bc  A18C15             mov ax,[0x158c]
0061bf  01060003           add [0x300],ax
0061c3  803E901500         cmp byte [0x1590],0x0
0061c8  741A               jz 0x61e4
0061ca  803E901501         cmp byte [0x1590],0x1
0061cf  7503               jnz 0x61d4
0061d1  D1E8               shr ax,1
0061d3  48                 dec ax
0061d4  803E920000         cmp byte [0x92],0x0
0061d9  7405               jz 0x61e0
0061db  01060203           add [0x302],ax
0061df  C3                 ret
0061e0  29060003           sub [0x300],ax
0061e4  C3                 ret
0061e5  A18E15             mov ax,[0x158e]
0061e8  803E611500         cmp byte [0x1561],0x0
0061ed  7503               jnz 0x61f2
0061ef  A18C15             mov ax,[0x158c]
0061f2  803E911500         cmp byte [0x1591],0x0
0061f7  7419               jz 0x6212
0061f9  803E911501         cmp byte [0x1591],0x1
0061fe  7502               jnz 0x6202
006200  D1E8               shr ax,1
006202  803E920000         cmp byte [0x92],0x0
006207  7405               jz 0x620e
006209  01060003           add [0x300],ax
00620d  C3                 ret
00620e  01060203           add [0x302],ax
006212  C3                 ret
006213  F7DB               neg bx
006215  011E0203           add [0x302],bx
006219  01060003           add [0x300],ax
00621d  C3                 ret
00621e  50                 push ax
00621f  A09200             mov al,[0x92]
006222  2401               and al,0x1
006224  8A266115           mov ah,[0x1561]
006228  3AC4               cmp al,ah
00622a  750B               jnz 0x6237
00622c  22C0               and al,al
00622e  58                 pop ax
00622f  740E               jz 0x623f
006231  F7D8               neg ax
006233  F7D9               neg cx
006235  EB0C               jmp short 0x6243
006237  58                 pop ax
006238  93                 xchg ax,bx
006239  87CA               xchg cx,dx
00623b  F7D8               neg ax
00623d  F7D9               neg cx
00623f  F7DB               neg bx
006241  F7DA               neg dx
006243  03060003           add ax,[0x300]
006247  031E0203           add bx,[0x302]
00624b  030E0003           add cx,[0x300]
00624f  03160203           add dx,[0x302]
006253  E816F8             call 0x5a6c
006256  7307               jnc 0x625f
006258  BE0C00             mov si,0xc
00625b  FF1E7000           call far [0x70]
00625f  C3                 ret
