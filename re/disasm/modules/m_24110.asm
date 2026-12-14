024110  50                 push ax
024111  B80100             mov ax,0x1
024114  50                 push ax
024115  9A08002F24         call 0x242f:0x8
02411a  8BE5               mov sp,bp
02411c  5D                 pop bp
02411d  CB                 retf
02411e  55                 push bp
02411f  8BEC               mov bp,sp
024121  83EC0E             sub sp,byte +0xe
024124  56                 push si
024125  57                 push di
024126  C746F20A00         mov word [bp-0xe],0xa
02412b  06                 push es
02412c  C47E12             les di,[bp+0x12]
02412f  B8FF7F             mov ax,0x7fff
024132  8B5E06             mov bx,[bp+0x6]
024135  268B09             mov cx,[es:bx+di]
024138  262101             and [es:bx+di],ax
02413b  D1EB               shr bx,1
02413d  D1EB               shr bx,1
02413f  D1E3               shl bx,1
024141  2EFFA73600         jmp [cs:bx+0x36]
024146  3C00               cmp al,0x0
024148  42                 inc dx
024149  004800             add [bx+si+0x0],cl
02414c  CD3C               int 0x3c
02414e  D905               fld dword [di]
024150  EB0E               jmp short 0x4160
024152  CD3C               int 0x3c
024154  DD05               fld qword [di]
024156  EB08               jmp short 0x4160
024158  268025F0           and byte [es:di],0xf0
02415c  CD3C               int 0x3c
02415e  DB2D               fld tword [di]
024160  33DB               xor bx,bx
024162  D1E1               shl cx,1
024164  D1D3               rcl bx,1
024166  C47E0C             les di,[bp+0xc]
024169  26891D             mov [es:di],bx
02416c  CD35               int 0x35
02416e  E5CD               in ax,0xcd
024170  397EF4             cmp [bp-0xc],di
024173  CD3D               int 0x3d
024175  8B46F4             mov ax,[bp-0xc]
024178  80E447             and ah,0x47
02417b  80FC40             cmp ah,0x40
02417e  7416               jz 0x24196
024180  80FC05             cmp ah,0x5
024183  740C               jz 0x24191
024185  80FC01             cmp ah,0x1
024188  7402               jz 0x2418c
02418a  EB30               jmp short 0x41bc
02418c  BAFE7F             mov dx,0x7ffe
02418f  EB25               jmp short 0x41b6
024191  BAFF7F             mov dx,0x7fff
024194  EB20               jmp short 0x41b6
024196  BA0100             mov dx,0x1
024199  B030               mov al,0x30
02419b  8B4E10             mov cx,[bp+0x10]
02419e  0BC9               or cx,cx
0241a0  7F03               jg 0x241a5
0241a2  F7D9               neg cx
0241a4  41                 inc cx
0241a5  83F928             cmp cx,byte +0x28
0241a8  7603               jna 0x241ad
0241aa  B92800             mov cx,0x28
0241ad  FC                 cld
0241ae  C47E08             les di,[bp+0x8]
0241b1  F3AA               rep stosb
0241b3  32C0               xor al,al
0241b5  AA                 stosb
0241b6  CD39               int 0x39
0241b8  D8E9               fsubr st1
0241ba  3001               xor [bx+di],al
0241bc  CD35               int 0x35
0241be  C0CD37             ror ch,byte 0x37
0241c1  7EF6               jng 0x241b9
0241c3  CD3D               int 0x3d
0241c5  8B46FE             mov ax,[bp-0x2]
0241c8  2DFF3F             sub ax,0x3fff
0241cb  BA104D             mov dx,0x4d10
0241ce  F7EA               imul dx
0241d0  93                 xchg ax,bx
0241d1  B44D               mov ah,0x4d
0241d3  8A46FD             mov al,[bp-0x3]
0241d6  D0E0               shl al,1
0241d8  F6E4               mul ah
0241da  03C3               add ax,bx
0241dc  83D200             adc dx,byte +0x0
0241df  F7D8               neg ax
0241e1  83D200             adc dx,byte +0x0
0241e4  8B4610             mov ax,[bp+0x10]
0241e7  0BC0               or ax,ax
0241e9  7F06               jg 0x241f1
0241eb  F7D8               neg ax
0241ed  03C2               add ax,dx
0241ef  7CA5               jl 0x24196
0241f1  3D1200             cmp ax,0x12
0241f4  7E03               jng 0x241f9
0241f6  B81200             mov ax,0x12
0241f9  8BD8               mov bx,ax
0241fb  2BC2               sub ax,dx
0241fd  8BF0               mov si,ax
0241ff  7422               jz 0x24223
024201  7D02               jnl 0x24205
024203  F7D8               neg ax
024205  50                 push ax
024206  9A0B00AC23         call 0x23ac:0xb
02420b  58                 pop ax
02420c  3D4413             cmp ax,0x1344
02420f  7E06               jng 0x24217
024211  CD39               int 0x39
024213  D8CD               fmul st5
024215  35EE0B             xor ax,0xbee
024218  F67F05             idiv byte [bx+0x5]
02421b  CD3A               int 0x3a
02421d  F9                 stc
02421e  EB03               jmp short 0x4223
024220  CD3A               int 0x3a
024222  C9                 leave
024223  53                 push bx
024224  9A0B00AC23         call 0x23ac:0xb
024229  58                 pop ax
02422a  CD34               int 0x34
02422c  D9CD               fxch st5
02422e  397EF4             cmp [bp-0xc],di
024231  CD3D               int 0x3d
024233  F646F545           test byte [bp-0xb],0x45
024237  7414               jz 0x2424d
024239  42                 inc dx
02423a  43                 inc bx
02423b  83FB12             cmp bx,byte +0x12
02423e  7706               ja 0x24246
024240  837E1000           cmp word [bp+0x10],byte +0x0
024244  7E2D               jng 0x24273
024246  CD3A               int 0x3a
024248  76F2               jna 0x2423c
02424a  4B                 dec bx
02424b  EB26               jmp short 0x4273
02424d  8BC3               mov ax,bx
02424f  48                 dec ax
024250  50                 push ax
024251  9A0B00AC23         call 0x23ac:0xb
024256  58                 pop ax
024257  CD34               int 0x34
024259  D9CD               fxch st5
02425b  397EF4             cmp [bp-0xc],di
02425e  CD3D               int 0x3d
024260  F646F541           test byte [bp-0xb],0x41
024264  750D               jnz 0x24273
024266  4A                 dec dx
024267  4B                 dec bx
024268  837E1000           cmp word [bp+0x10],byte +0x0
02426c  7E05               jng 0x24273
02426e  CD3A               int 0x3a
024270  4E                 dec si
024271  F243               repne inc bx
024273  CD35               int 0x35
024275  FC                 cld
024276  CD3B               int 0x3b
024278  76F6               jna 0x24270
02427a  C47E08             les di,[bp+0x8]
02427d  03FB               add di,bx
02427f  57                 push di
024280  32C0               xor al,al
024282  FD                 std
024283  AA                 stosb
024284  8D76F6             lea si,[bp-0xa]
024287  B90400             mov cx,0x4
02428a  CD3D               int 0x3d
02428c  0BDB               or bx,bx
02428e  7508               jnz 0x24298
024290  368A2C             mov ch,[ss:si]
024293  80F501             xor ch,0x1
024296  EB1B               jmp short 0x42b3
024298  368A04             mov al,[ss:si]
02429b  46                 inc si
02429c  8AE0               mov ah,al
02429e  D2EC               shr ah,cl
0242a0  240F               and al,0xf
0242a2  053030             add ax,0x3030
0242a5  AA                 stosb
0242a6  0AE8               or ch,al
0242a8  4B                 dec bx
0242a9  7408               jz 0x242b3
0242ab  8AC4               mov al,ah
0242ad  AA                 stosb
0242ae  0AE8               or ch,al
0242b0  4B                 dec bx
0242b1  75E5               jnz 0x24298
0242b3  5B                 pop bx
0242b4  80E50F             and ch,0xf
0242b7  750B               jnz 0x242c4
0242b9  42                 inc dx
0242ba  26C60730           mov byte [es:bx],0x30
0242be  43                 inc bx
0242bf  26C6450131         mov byte [es:di+0x1],0x31
0242c4  8B4E10             mov cx,[bp+0x10]
0242c7  0BC9               or cx,cx
0242c9  7F04               jg 0x242cf
0242cb  F7D9               neg cx
0242cd  03CA               add cx,dx
0242cf  83F928             cmp cx,byte +0x28
0242d2  7603               jna 0x242d7
0242d4  B92800             mov cx,0x28
0242d7  26C60700           mov byte [es:bx],0x0
0242db  8BC3               mov ax,bx
0242dd  2B4608             sub ax,[bp+0x8]
0242e0  2BC8               sub cx,ax
0242e2  7608               jna 0x242ec
0242e4  26C7073000         mov word [es:bx],0x30
0242e9  43                 inc bx
0242ea  E2F8               loop 0x42e4
0242ec  FC                 cld
0242ed  07                 pop es
0242ee  8BC2               mov ax,dx
