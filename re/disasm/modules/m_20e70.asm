020e70  0200               add al,[bx+si]
020e72  55                 push bp
020e73  8BEC               mov bp,sp
020e75  83EC02             sub sp,byte +0x2
020e78  1E                 push ds
020e79  06                 push es
020e7a  56                 push si
020e7b  57                 push di
020e7c  B83427             mov ax,0x2734
020e7f  8ED8               mov ds,ax
020e81  8B4606             mov ax,[bp+0x6]
020e84  A33449             mov [0x4934],ax
020e87  C70636490000       mov word [0x4936],0x0
020e8d  C746FE0000         mov word [bp-0x2],0x0
020e92  8B46FE             mov ax,[bp-0x2]
020e95  5F                 pop di
020e96  5E                 pop si
020e97  07                 pop es
020e98  1F                 pop ds
020e99  8BE5               mov sp,bp
020e9b  5D                 pop bp
020e9c  CA0200             retf 0x2
020e9f  55                 push bp
020ea0  8BEC               mov bp,sp
020ea2  83EC02             sub sp,byte +0x2
020ea5  1E                 push ds
020ea6  06                 push es
020ea7  56                 push si
020ea8  57                 push di
020ea9  B83427             mov ax,0x2734
020eac  8ED8               mov ds,ax
020eae  53                 push bx
020eaf  51                 push cx
020eb0  52                 push dx
020eb1  B80C00             mov ax,0xc
020eb4  8B1E3649           mov bx,[0x4936]
020eb8  F7E3               mul bx
020eba  8BC8               mov cx,ax
020ebc  B8DADA             mov ax,0xdada
020ebf  F7263449           mul word [0x4934]
020ec3  03C8               add cx,ax
020ec5  B8DADA             mov ax,0xdada
020ec8  F7E3               mul bx
020eca  03D1               add dx,cx
020ecc  05EDFE             add ax,0xfeed
020ecf  83D20C             adc dx,byte +0xc
020ed2  A33449             mov [0x4934],ax
020ed5  89163649           mov [0x4936],dx
020ed9  8BC2               mov ax,dx
020edb  80E47F             and ah,0x7f
020ede  33D2               xor dx,dx
020ee0  8B5E06             mov bx,[bp+0x6]
020ee3  F7E3               mul bx
020ee5  BBFF7F             mov bx,0x7fff
020ee8  F7F3               div bx
020eea  8946FE             mov [bp-0x2],ax
020eed  5A                 pop dx
020eee  59                 pop cx
020eef  5B                 pop bx
020ef0  8B46FE             mov ax,[bp-0x2]
020ef3  5F                 pop di
020ef4  5E                 pop si
020ef5  07                 pop es
020ef6  1F                 pop ds
020ef7  8BE5               mov sp,bp
020ef9  5D                 pop bp
020efa  CA0200             retf 0x2
020efd  0000               add [bx+si],al
020eff  0087E200           add [bx+0xe2],al
020f03  0C18               or al,0x18
020f05  2430               and al,0x30
020f07  3C48               cmp al,0x48
020f09  54                 push sp
020f0a  60                 pusha
020f0b  6C                 insb
020f0c  7884               js 0x20e92
020f0e  90                 nop
020f0f  9C                 pushf
020f10  A8B4               test al,0xb4
020f12  0000               add [bx+si],al
020f14  0000               add [bx+si],al
020f16  0000               add [bx+si],al
020f18  00800100           add [bx+si+0x1],al
020f1c  0000               add [bx+si],al
020f1e  B81200             mov ax,0x12
020f21  EB64               jmp short 0xf87
020f23  FE8A1BCD           dec byte [bp+si-0x32e5]
020f27  4B                 dec bx
020f28  789A               js 0x20ec4
020f2a  D402               aam 0x2
020f2c  0000               add [bx+si],al
020f2e  00B82300           add [bx+si+0x23],bh
020f32  EB53               jmp short 0xf87
020f34  BBF017             mov bx,0x17f0
020f37  5C                 pop sp
020f38  293B               sub [bp+di],di
020f3a  AA                 stosb
020f3b  B80100             mov ax,0x1
020f3e  0000               add [bx+si],al
020f40  B83400             mov ax,0x34
020f43  EB42               jmp short 0xf87
020f45  35C268             xor ax,0x68c2
020f48  21A2DA0F           and [bp+si+0xfda],sp
020f4c  C9                 leave
020f4d  0200               add al,[bx+si]
020f4f  0000               add [bx+si],al
020f51  B84500             mov ax,0x45
020f54  EB31               jmp short 0xf87
020f56  99                 cwd
020f57  F7                 db 0xf7
020f58  CF                 iret
020f59  FB                 sti
020f5a  849A209A           test [bp+si-0x65e0],bl
020f5e  FF                 db 0xff
020f5f  FF00               inc word [bx+si]
020f61  00B85600           add [bx+si+0x56],bh
020f65  EB20               jmp short 0xf87
020f67  AC                 lodsb
020f68  79CF               jns 0x20f39
020f6a  D1                 db 0xd1
020f6b  F717               not word [bx]
020f6d  72B1               jc 0x20f20
020f6f  0000               add [bx+si],al
020f71  0000               add [bx+si],al
020f73  B86700             mov ax,0x67
020f76  EB0F               jmp short 0xf87
020f78  0000               add [bx+si],al
020f7a  0000               add [bx+si],al
020f7c  0000               add [bx+si],al
020f7e  0000               add [bx+si],al
020f80  01C0               add ax,ax
020f82  0000               add [bx+si],al
020f84  B87800             mov ax,0x78
020f87  1E                 push ds
020f88  8CC9               mov cx,cs
020f8a  8ED9               mov ds,cx
020f8c  96                 xchg ax,si
020f8d  FC                 cld
020f8e  B90600             mov cx,0x6
020f91  F3A5               rep movsw
020f93  83EF0C             sub di,byte +0xc
020f96  96                 xchg ax,si
020f97  1F                 pop ds
020f98  C3                 ret
020f99  57                 push di
020f9a  50                 push ax
020f9b  2BC0               sub ax,ax
020f9d  FC                 cld
020f9e  AB                 stosw
020f9f  AB                 stosw
020fa0  AB                 stosw
020fa1  AB                 stosw
020fa2  58                 pop ax
020fa3  AB                 stosw
020fa4  8AC1               mov al,cl
020fa6  B400               mov ah,0x0
020fa8  AB                 stosw
020fa9  5F                 pop di
020faa  C3                 ret
020fab  B501               mov ch,0x1
020fad  E84D1D             call 0x22cfd
020fb0  57                 push di
020fb1  2BC0               sub ax,ax
020fb3  FC                 cld
020fb4  AB                 stosw
020fb5  AB                 stosw
020fb6  AB                 stosw
020fb7  B4C0               mov ah,0xc0
020fb9  AB                 stosw
020fba  B80140             mov ax,0x4001
020fbd  AB                 stosw
020fbe  B80100             mov ax,0x1
020fc1  AB                 stosw
020fc2  5F                 pop di
020fc3  C3                 ret
020fc4  56                 push si
020fc5  57                 push di
020fc6  8B3ED800           mov di,[0xd8]
020fca  83EF0C             sub di,byte +0xc
020fcd  893ED800           mov [0xd8],di
020fd1  06                 push es
020fd2  1E                 push ds
020fd3  07                 pop es
020fd4  FC                 cld
020fd5  B90600             mov cx,0x6
020fd8  F3A5               rep movsw
020fda  07                 pop es
020fdb  5F                 pop di
020fdc  5E                 pop si
020fdd  C3                 ret
020fde  56                 push si
020fdf  57                 push di
020fe0  8B3ED800           mov di,[0xd8]
020fe4  83EF0C             sub di,byte +0xc
020fe7  893ED800           mov [0xd8],di
020feb  1E                 push ds
020fec  06                 push es
020fed  1E                 push ds
020fee  07                 pop es
020fef  0E                 push cs
020ff0  1F                 pop ds
020ff1  FC                 cld
020ff2  B90600             mov cx,0x6
020ff5  F3A5               rep movsw
020ff7  07                 pop es
020ff8  1F                 pop ds
020ff9  5F                 pop di
020ffa  5E                 pop si
020ffb  C3                 ret
020ffc  56                 push si
020ffd  57                 push di
020ffe  8B36D800           mov si,[0xd8]
021002  FC                 cld
021003  B90600             mov cx,0x6
021006  F3A5               rep movsw
021008  8936D800           mov [0xd8],si
02100c  5F                 pop di
02100d  5E                 pop si
02100e  C3                 ret
02100f  56                 push si
021010  57                 push di
021011  8B36D800           mov si,[0xd8]
021015  8D7CF4             lea di,[si-0xc]
021018  893ED800           mov [0xd8],di
02101c  FC                 cld
02101d  06                 push es
02101e  1E                 push ds
02101f  07                 pop es
021020  B90600             mov cx,0x6
021023  F3A5               rep movsw
021025  07                 pop es
021026  5F                 pop di
021027  5E                 pop si
021028  C3                 ret
021029  56                 push si
02102a  57                 push di
02102b  8B36D800           mov si,[0xd8]
02102f  8BFE               mov di,si
021031  FC                 cld
021032  06                 push es
021033  1E                 push ds
021034  07                 pop es
021035  B90600             mov cx,0x6
021038  AD                 lodsw
021039  87450C             xchg ax,[di+0xc]
02103c  AB                 stosw
02103d  E2F9               loop 0x1038
02103f  07                 pop es
021040  5F                 pop di
021041  5E                 pop si
021042  C3                 ret
021043  268B04             mov ax,[es:si]
021046  2BC9               sub cx,cx
021048  BA0000             mov dx,0x0
02104b  0BC0               or ax,ax
02104d  7C07               jl 0x21056
02104f  7F09               jg 0x2105a
021051  BB01C0             mov bx,0xc001
021054  EB10               jmp short 0x1066
021056  F7D8               neg ax
021058  B201               mov dl,0x1
02105a  2BDB               sub bx,bx
02105c  91                 xchg ax,cx
02105d  43                 inc bx
02105e  D1E9               shr cx,1
021060  D1D8               rcr ax,1
021062  E302               jcxz 0x21066
021064  EBF7               jmp short 0x105d
021066  89550A             mov [di+0xa],dx
021069  895D08             mov [di+0x8],bx
02106c  894506             mov [di+0x6],ax
02106f  894D04             mov [di+0x4],cx
021072  894D02             mov [di+0x2],cx
021075  890D               mov [di],cx
021077  C3                 ret
021078  8B4C08             mov cx,[si+0x8]
02107b  83F910             cmp cx,byte +0x10
02107e  7F0A               jg 0x2108a
021080  81F901C0           cmp cx,0xc001
021084  7F0E               jg 0x21094
021086  2BC0               sub ax,ax
021088  EB79               jmp short 0x1103
02108a  B508               mov ch,0x8
02108c  E86E1C             call 0x22cfd
02108f  B80080             mov ax,0x8000
021092  EB6F               jmp short 0x1103
021094  8B5C06             mov bx,[si+0x6]
021097  2BC0               sub ax,ax
021099  83F900             cmp cx,byte +0x0
02109c  7D04               jnl 0x210a2
02109e  D1EB               shr bx,1
0210a0  D1DA               rcr dx,1
0210a2  8B5404             mov dx,[si+0x4]
0210a5  83F900             cmp cx,byte +0x0
0210a8  7E08               jng 0x210b2
0210aa  D1E2               shl dx,1
0210ac  D1D3               rcl bx,1
0210ae  D1D0               rcl ax,1
0210b0  E2F8               loop 0x10aa
0210b2  0B14               or dx,[si]
0210b4  0B5402             or dx,[si+0x2]
0210b7  0ADE               or bl,dh
0210b9  0ADA               or bl,dl
0210bb  B10C               mov cl,0xc
0210bd  220ED700           and cl,[0xd7]
0210c1  80F90C             cmp cl,0xc
0210c4  7432               jz 0x210f8
0210c6  80F900             cmp cl,0x0
0210c9  7421               jz 0x210ec
0210cb  024C0A             add cl,[si+0xa]
0210ce  80F904             cmp cl,0x4
0210d1  7425               jz 0x210f8
0210d3  80F909             cmp cl,0x9
0210d6  7420               jz 0x210f8
0210d8  F7DB               neg bx
0210da  150000             adc ax,0x0
0210dd  791C               jns 0x210fb
0210df  807C0A01           cmp byte [si+0xa],0x1
0210e3  75A5               jnz 0x2108a
0210e5  3D0080             cmp ax,0x8000
0210e8  75A0               jnz 0x2108a
0210ea  EB0F               jmp short 0x10fb
0210ec  B201               mov dl,0x1
0210ee  22D0               and dl,al
0210f0  0ADA               or bl,dl
0210f2  81C3FF7F           add bx,0x7fff
0210f6  EBE2               jmp short 0x10da
0210f8  F8                 clc
0210f9  EBDF               jmp short 0x10da
0210fb  807C0A01           cmp byte [si+0xa],0x1
0210ff  7502               jnz 0x21103
021101  F7D8               neg ax
021103  268905             mov [es:di],ax
021106  C3                 ret
021107  56                 push si
021108  57                 push di
021109  FC                 cld
02110a  B90600             mov cx,0x6
02110d  F3A5               rep movsw
02110f  5F                 pop di
021110  5E                 pop si
021111  87F7               xchg si,di
021113  8D7408             lea si,[si+0x8]
021116  813C01C0           cmp word [si],0xc001
02111a  7E0F               jng 0x2112b
02111c  813C0140           cmp word [si],0x4001
021120  7D0A               jnl 0x2112c
021122  FF0C               dec word [si]
021124  E81CFF             call 0x21043
021127  C7040100           mov word [si],0x1
02112b  C3                 ret
02112c  C70401C0           mov word [si],0xc001
021130  C745080D00         mov word [di+0x8],0xd
021135  C6450780           mov byte [di+0x7],0x80
021139  EBF0               jmp short 0x112b
02113b  55                 push bp
02113c  8BEC               mov bp,sp
02113e  56                 push si
02113f  57                 push di
021140  8B4C08             mov cx,[si+0x8]
021143  83F90F             cmp cx,byte +0xf
021146  7F08               jg 0x21150
021148  0BC9               or cx,cx
02114a  7F0E               jg 0x2115a
02114c  2BC0               sub ax,ax
02114e  EB1C               jmp short 0x116c
021150  B508               mov ch,0x8
021152  E8A81B             call 0x22cfd
021155  B8FF7F             mov ax,0x7fff
021158  EB0A               jmp short 0x1164
02115a  8B4406             mov ax,[si+0x6]
02115d  F6D9               neg cl
02115f  80C110             add cl,0x10
021162  D3E8               shr ax,cl
021164  807C0A01           cmp byte [si+0xa],0x1
021168  7502               jnz 0x2116c
02116a  F7D8               neg ax
02116c  8B4D08             mov cx,[di+0x8]
02116f  81F901C0           cmp cx,0xc001
021173  7E15               jng 0x2118a
021175  81F90140           cmp cx,0x4001
021179  7D0F               jnl 0x2118a
02117b  03C1               add ax,cx
02117d  3D01C0             cmp ax,0xc001
021180  7E16               jng 0x21198
021182  3D0140             cmp ax,0x4001
021185  7D07               jnl 0x2118e
021187  894508             mov [di+0x8],ax
02118a  5F                 pop di
02118b  5E                 pop si
02118c  5D                 pop bp
02118d  C3                 ret
02118e  B508               mov ch,0x8
021190  E86A1B             call 0x22cfd
021193  B80140             mov ax,0x4001
021196  EB08               jmp short 0x11a0
021198  B510               mov ch,0x10
02119a  E8601B             call 0x22cfd
02119d  B801C0             mov ax,0xc001
0211a0  E8F6FD             call 0x20f99
0211a3  EBE5               jmp short 0x118a
0211a5  268B1C             mov bx,[es:si]
0211a8  268B5402           mov dx,[es:si+0x2]
0211ac  2BC0               sub ax,ax
0211ae  B90000             mov cx,0x0
0211b1  0BD2               or dx,dx
0211b3  7909               jns 0x211be
0211b5  F7D2               not dx
0211b7  F7DB               neg bx
0211b9  83DAFF             sbb dx,byte -0x1
0211bc  B101               mov cl,0x1
0211be  894D0A             mov [di+0xa],cx
0211c1  B91000             mov cx,0x10
0211c4  0BD2               or dx,dx
0211c6  7504               jnz 0x211cc
0211c8  87DA               xchg bx,dx
0211ca  B100               mov cl,0x0
0211cc  0BD2               or dx,dx
0211ce  740C               jz 0x211dc
0211d0  41                 inc cx
0211d1  D1EA               shr dx,1
0211d3  D1DB               rcr bx,1
0211d5  D1D8               rcr ax,1
0211d7  EBF3               jmp short 0x11cc
0211d9  B901C0             mov cx,0xc001
0211dc  E3FB               jcxz 0x211d9
0211de  894D08             mov [di+0x8],cx
0211e1  895D06             mov [di+0x6],bx
0211e4  894504             mov [di+0x4],ax
0211e7  895502             mov [di+0x2],dx
0211ea  8915               mov [di],dx
0211ec  C3                 ret
0211ed  8B4C08             mov cx,[si+0x8]
0211f0  83F920             cmp cx,byte +0x20
0211f3  7F33               jg 0x21228
0211f5  0BC9               or cx,cx
0211f7  7D3C               jnl 0x21235
0211f9  81F901C0           cmp cx,0xc001
0211fd  7E13               jng 0x21212
0211ff  B30C               mov bl,0xc
021201  221ED700           and bl,[0xd7]
021205  025C0A             add bl,[si+0xa]
021208  80FB05             cmp bl,0x5
02120b  740B               jz 0x21218
02120d  80FB08             cmp bl,0x8
021210  7406               jz 0x21218
021212  2BD2               sub dx,dx
021214  8BC2               mov ax,dx
021216  EB1A               jmp short 0x1232
021218  2BD2               sub dx,dx
02121a  B80100             mov ax,0x1
02121d  80FB05             cmp bl,0x5
021220  7510               jnz 0x21232
021222  F7D8               neg ax
021224  F7D2               not dx
021226  EB0A               jmp short 0x1232
021228  B508               mov ch,0x8
02122a  E8D01A             call 0x22cfd
02122d  BA0080             mov dx,0x8000
021230  2BC0               sub ax,ax
021232  E9AD00             jmp 0x212e2
021235  8B5C02             mov bx,[si+0x2]
021238  0A1C               or bl,[si]
02123a  0A5C01             or bl,[si+0x1]
02123d  8B4404             mov ax,[si+0x4]
021240  8B5406             mov dx,[si+0x6]
021243  80E910             sub cl,0x10
021246  7710               ja 0x21258
021248  0AC3               or al,bl
02124a  0AC7               or al,bh
02124c  93                 xchg ax,bx
02124d  92                 xchg ax,dx
02124e  2BD2               sub dx,dx
021250  80C110             add cl,0x10
021253  7EF3               jng 0x21248
021255  80E10F             and cl,0xf
021258  E31D               jcxz 0x21277
02125a  56                 push si
02125b  BEFFFF             mov si,0xffff
02125e  D3C2               rol dx,cl
021260  D3C0               rol ax,cl
021262  D3E6               shl si,cl
021264  8BCE               mov cx,si
021266  23C8               and cx,ax
021268  33C1               xor ax,cx
02126a  23F2               and si,dx
02126c  33D6               xor dx,si
02126e  0BC6               or ax,si
021270  0ADF               or bl,bh
021272  0AD9               or bl,cl
021274  8AFD               mov bh,ch
021276  5E                 pop si
021277  B10C               mov cl,0xc
021279  220ED700           and cl,[0xd7]
02127d  80F90C             cmp cl,0xc
021280  7450               jz 0x212d2
021282  80F900             cmp cl,0x0
021285  7413               jz 0x2129a
021287  024C0A             add cl,[si+0xa]
02128a  80F904             cmp cl,0x4
02128d  7443               jz 0x212d2
02128f  80F909             cmp cl,0x9
021292  743E               jz 0x212d2
021294  F7DB               neg bx
021296  720C               jc 0x212a4
021298  EB0A               jmp short 0x12a4
02129a  B101               mov cl,0x1
02129c  22C8               and cl,al
02129e  0AD9               or bl,cl
0212a0  81C3FF7F           add bx,0x7fff
0212a4  150000             adc ax,0x0
0212a7  83D200             adc dx,byte +0x0
0212aa  7929               jns 0x212d5
0212ac  807C0A01           cmp byte [si+0xa],0x1
0212b0  750E               jnz 0x212c0
0212b2  81FA0080           cmp dx,0x8000
0212b6  7508               jnz 0x212c0
0212b8  3D0000             cmp ax,0x0
0212bb  7503               jnz 0x212c0
0212bd  EB16               jmp short 0x12d5
0212bf  90                 nop
0212c0  E965FF             jmp 0x21228
0212c3  8ACE               mov cl,dh
0212c5  D0C1               rol cl,1
0212c7  324C0A             xor cl,[si+0xa]
0212ca  F6C101             test cl,0x1
0212cd  7406               jz 0x212d5
0212cf  E956FF             jmp 0x21228
0212d2  F8                 clc
0212d3  EBCF               jmp short 0x12a4
0212d5  807C0A01           cmp byte [si+0xa],0x1
0212d9  7507               jnz 0x212e2
0212db  F7D2               not dx
0212dd  F7D8               neg ax
0212df  83DAFF             sbb dx,byte -0x1
0212e2  268905             mov [es:di],ax
0212e5  26895502           mov [es:di+0x2],dx
0212e9  C3                 ret
0212ea  55                 push bp
0212eb  56                 push si
0212ec  268B04             mov ax,[es:si]
0212ef  268B5C02           mov bx,[es:si+0x2]
0212f3  268B4C04           mov cx,[es:si+0x4]
0212f7  268B5406           mov dx,[es:si+0x6]
0212fb  BD0000             mov bp,0x0
0212fe  0BD2               or dx,dx
021300  7C13               jl 0x21315
021302  7F26               jg 0x2132a
021304  0BC9               or cx,cx
021306  7522               jnz 0x2132a
021308  0BDB               or bx,bx
02130a  751E               jnz 0x2132a
02130c  0BC0               or ax,ax
02130e  751A               jnz 0x2132a
021310  BE01C0             mov si,0xc001
021313  EB33               jmp short 0x1348
021315  F7D2               not dx
021317  F7D1               not cx
021319  F7D3               not bx
02131b  F7D8               neg ax
02131d  F5                 cmc
02131e  83D300             adc bx,byte +0x0
021321  83D100             adc cx,byte +0x0
021324  83D200             adc dx,byte +0x0
021327  BD0100             mov bp,0x1
02132a  BE4000             mov si,0x40
02132d  0BD2               or dx,dx
02132f  750A               jnz 0x2133b
021331  87D1               xchg dx,cx
021333  87CB               xchg cx,bx
021335  93                 xchg ax,bx
021336  83EE10             sub si,byte +0x10
021339  EBF2               jmp short 0x132d
02133b  780B               js 0x21348
02133d  4E                 dec si
02133e  03C0               add ax,ax
021340  13DB               adc bx,bx
021342  13C9               adc cx,cx
021344  13D2               adc dx,dx
021346  79F5               jns 0x2133d
021348  896D0A             mov [di+0xa],bp
02134b  897508             mov [di+0x8],si
02134e  895506             mov [di+0x6],dx
021351  894D04             mov [di+0x4],cx
021354  895D02             mov [di+0x2],bx
021357  8905               mov [di],ax
021359  5E                 pop si
02135a  5D                 pop bp
02135b  C3                 ret
02135c  55                 push bp
02135d  57                 push di
02135e  8B4C08             mov cx,[si+0x8]
021361  83F93F             cmp cx,byte +0x3f
021364  7F39               jg 0x2139f
021366  0BC9               or cx,cx
021368  7D46               jnl 0x213b0
02136a  81F901C0           cmp cx,0xc001
02136e  7E13               jng 0x21383
021370  B30C               mov bl,0xc
021372  221ED700           and bl,[0xd7]
021376  025C0A             add bl,[si+0xa]
021379  80FB05             cmp bl,0x5
02137c  7409               jz 0x21387
02137e  80FB08             cmp bl,0x8
021381  7404               jz 0x21387
021383  2BED               sub bp,bp
021385  EB20               jmp short 0x13a7
021387  2BED               sub bp,bp
021389  8BD5               mov dx,bp
02138b  B80100             mov ax,0x1
02138e  80FB05             cmp bl,0x5
021391  8BDD               mov bx,bp
021393  7518               jnz 0x213ad
021395  F7D8               neg ax
021397  F7D3               not bx
021399  F7D2               not dx
02139b  F7D5               not bp
02139d  EB0E               jmp short 0x13ad
02139f  B508               mov ch,0x8
0213a1  E85919             call 0x22cfd
0213a4  BD0080             mov bp,0x8000
0213a7  2BD2               sub dx,dx
0213a9  8BDA               mov bx,dx
0213ab  8BC3               mov ax,bx
0213ad  E99100             jmp 0x21441
0213b0  8B6C06             mov bp,[si+0x6]
0213b3  8B5404             mov dx,[si+0x4]
0213b6  8B5C02             mov bx,[si+0x2]
0213b9  8B3C               mov di,[si]
0213bb  2BC0               sub ax,ax
0213bd  80E930             sub cl,0x30
0213c0  7716               ja 0x213d8
0213c2  0AC4               or al,ah
0213c4  B400               mov ah,0x0
0213c6  0BC7               or ax,di
0213c8  8BFB               mov di,bx
0213ca  8BDA               mov bx,dx
0213cc  8BD5               mov dx,bp
0213ce  2BED               sub bp,bp
0213d0  80C110             add cl,0x10
0213d3  7EED               jng 0x213c2
0213d5  80E10F             and cl,0xf
0213d8  F6D9               neg cl
0213da  7411               jz 0x213ed
0213dc  80C110             add cl,0x10
0213df  0AC4               or al,ah
0213e1  D1ED               shr bp,1
0213e3  D1DA               rcr dx,1
0213e5  D1DB               rcr bx,1
0213e7  D1DF               rcr di,1
0213e9  D0DC               rcr ah,1
0213eb  E2F2               loop 0x13df
0213ed  B10C               mov cl,0xc
0213ef  220ED700           and cl,[0xd7]
0213f3  80F90C             cmp cl,0xc
0213f6  7430               jz 0x21428
0213f8  80F900             cmp cl,0x0
0213fb  7415               jz 0x21412
0213fd  024C0A             add cl,[si+0xa]
021400  80F904             cmp cl,0x4
021403  7423               jz 0x21428
021405  80F909             cmp cl,0x9
021408  741E               jz 0x21428
02140a  F7D8               neg ax
02140c  720D               jc 0x2141b
02140e  EB18               jmp short 0x1428
021410  EB8D               jmp short 0x139f
021412  B101               mov cl,0x1
021414  23CF               and cx,di
021416  0AC1               or al,cl
021418  05FF7F             add ax,0x7fff
02141b  B90000             mov cx,0x0
02141e  13F9               adc di,cx
021420  13D9               adc bx,cx
021422  13D1               adc dx,cx
021424  13E9               adc bp,cx
021426  78E8               js 0x21410
021428  97                 xchg ax,di
021429  807C0A01           cmp byte [si+0xa],0x1
02142d  7512               jnz 0x21441
02142f  F7D5               not bp
021431  F7D2               not dx
021433  F7D3               not bx
021435  F7D8               neg ax
021437  F5                 cmc
021438  83D300             adc bx,byte +0x0
02143b  83D200             adc dx,byte +0x0
02143e  83D500             adc bp,byte +0x0
021441  5F                 pop di
021442  AB                 stosw
021443  93                 xchg ax,bx
021444  AB                 stosw
021445  92                 xchg ax,dx
021446  AB                 stosw
021447  95                 xchg ax,bp
021448  AB                 stosw
021449  83EF08             sub di,byte +0x8
02144c  5D                 pop bp
02144d  C3                 ret
02144e  55                 push bp
02144f  56                 push si
021450  57                 push di
021451  87EE               xchg bp,si
021453  8B4E08             mov cx,[bp+0x8]
021456  83F940             cmp cx,byte +0x40
021459  7D2C               jnl 0x21487
02145b  0BC9               or cx,cx
02145d  7D45               jnl 0x214a4
02145f  81F901C0           cmp cx,0xc001
021463  7E13               jng 0x21478
021465  B10C               mov cl,0xc
021467  220ED700           and cl,[0xd7]
02146b  024E0A             add cl,[bp+0xa]
02146e  80F905             cmp cl,0x5
021471  740C               jz 0x2147f
021473  80F908             cmp cl,0x8
021476  7407               jz 0x2147f
021478  2BDB               sub bx,bx
02147a  BE01C0             mov si,0xc001
02147d  EB11               jmp short 0x1490
02147f  BE0100             mov si,0x1
021482  BB0080             mov bx,0x8000
021485  EB09               jmp short 0x1490
021487  7418               jz 0x214a1
021489  B520               mov ch,0x20
02148b  E86F18             call 0x22cfd
02148e  EB11               jmp short 0x14a1
021490  2BC0               sub ax,ax
021492  894600             mov [bp+0x0],ax
021495  894602             mov [bp+0x2],ax
021498  894604             mov [bp+0x4],ax
02149b  895E06             mov [bp+0x6],bx
02149e  897608             mov [bp+0x8],si
0214a1  E9B000             jmp 0x21554
0214a4  BE3800             mov si,0x38
0214a7  23F1               and si,cx
0214a9  33CE               xor cx,si
0214ab  D1EE               shr si,1
0214ad  D1EE               shr si,1
0214af  D1EE               shr si,1
0214b1  F7DE               neg si
0214b3  83C607             add si,byte +0x7
0214b6  83FE07             cmp si,byte +0x7
0214b9  7506               jnz 0x214c1
0214bb  B400               mov ah,0x0
0214bd  8A02               mov al,[bp+si]
0214bf  EB02               jmp short 0x14c3
0214c1  8B02               mov ax,[bp+si]
0214c3  2BDB               sub bx,bx
0214c5  8BFE               mov di,si
0214c7  4F                 dec di
0214c8  7C06               jl 0x214d0
0214ca  0A1B               or bl,[bp+di]
0214cc  883B               mov [bp+di],bh
0214ce  EBF7               jmp short 0x14c7
0214d0  BAFF00             mov dx,0xff
0214d3  80E107             and cl,0x7
0214d6  D3EA               shr dx,cl
0214d8  8BFA               mov di,dx
0214da  47                 inc di
0214db  23D0               and dx,ax
0214dd  7504               jnz 0x214e3
0214df  0ADB               or bl,bl
0214e1  7471               jz 0x21554
0214e3  B520               mov ch,0x20
0214e5  E81518             call 0x22cfd
0214e8  33C2               xor ax,dx
0214ea  B10C               mov cl,0xc
0214ec  220ED700           and cl,[0xd7]
0214f0  80F90C             cmp cl,0xc
0214f3  7418               jz 0x2150d
0214f5  80F900             cmp cl,0x0
0214f8  741E               jz 0x21518
0214fa  024E0A             add cl,[bp+0xa]
0214fd  80F904             cmp cl,0x4
021500  740B               jz 0x2150d
021502  80F909             cmp cl,0x9
021505  7406               jz 0x2150d
021507  0ADA               or bl,dl
021509  7523               jnz 0x2152e
02150b  EB47               jmp short 0x1554
02150d  8802               mov [bp+si],al
02150f  807E0700           cmp byte [bp+0x7],0x0
021513  753F               jnz 0x21554
021515  E960FF             jmp 0x21478
021518  0ADB               or bl,bl
02151a  750C               jnz 0x21528
02151c  85C7               test di,ax
02151e  7508               jnz 0x21528
021520  03D2               add dx,dx
021522  3BD7               cmp dx,di
021524  76E7               jna 0x2150d
021526  EB06               jmp short 0x152e
021528  03D2               add dx,dx
02152a  3BD7               cmp dx,di
02152c  72DF               jc 0x2150d
02152e  83EE07             sub si,byte +0x7
021531  7C09               jl 0x2153c
021533  03C7               add ax,di
021535  884207             mov [bp+si+0x7],al
021538  F6DC               neg ah
02153a  EB0F               jmp short 0x154b
02153c  03C7               add ax,di
02153e  894207             mov [bp+si+0x7],ax
021541  46                 inc si
021542  46                 inc si
021543  7F06               jg 0x2154b
021545  80520700           adc byte [bp+si+0x7],0x0
021549  72F7               jc 0x21542
02154b  7307               jnc 0x21554
02154d  F9                 stc
02154e  D15E06             rcr word [bp+0x6],1
021551  FF4608             inc word [bp+0x8]
021554  5F                 pop di
021555  5E                 pop si
021556  5D                 pop bp
021557  C3                 ret
021558  8B4404             mov ax,[si+0x4]
02155b  8B5406             mov dx,[si+0x6]
02155e  8B5C08             mov bx,[si+0x8]
021561  8A4C0A             mov cl,[si+0xa]
021564  833C00             cmp word [si],byte +0x0
021567  750F               jnz 0x21578
021569  837C0200           cmp word [si+0x2],byte +0x0
02156d  7509               jnz 0x21578
02156f  A87F               test al,0x7f
021571  7505               jnz 0x21578
021573  F6C401             test ah,0x1
021576  740F               jz 0x21587
021578  02C0               add al,al
02157a  80D400             adc ah,0x0
02157d  83D200             adc dx,byte +0x0
021580  7305               jnc 0x21587
021582  D1DA               rcr dx,1
021584  D1D8               rcr ax,1
021586  43                 inc bx
021587  83C37E             add bx,byte +0x7e
02158a  7E32               jng 0x215be
02158c  81FBFF00           cmp bx,0xff
021590  7D17               jnl 0x215a9
021592  D1E2               shl dx,1
021594  D0E9               shr cl,1
021596  D0DB               rcr bl,1
021598  D1DA               rcr dx,1
02159a  8AC4               mov al,ah
02159c  8AE2               mov ah,dl
02159e  8AD6               mov dl,dh
0215a0  8AF3               mov dh,bl
0215a2  AB                 stosw
0215a3  92                 xchg ax,dx
0215a4  AB                 stosw
0215a5  83EF04             sub di,byte +0x4
0215a8  C3                 ret
0215a9  817C080140         cmp word [si+0x8],0x4001
0215ae  7D09               jnl 0x215b9
0215b0  B508               mov ch,0x8
0215b2  E84817             call 0x22cfd
0215b5  2BD2               sub dx,dx
0215b7  2BC0               sub ax,ax
0215b9  BBFF00             mov bx,0xff
0215bc  EBD4               jmp short 0x1592
0215be  817C0801C0         cmp word [si+0x8],0xc001
0215c3  7E05               jng 0x215ca
0215c5  B510               mov ch,0x10
0215c7  E83317             call 0x22cfd
0215ca  2BDB               sub bx,bx
0215cc  8BD3               mov dx,bx
0215ce  8BC3               mov ax,bx
0215d0  EBC0               jmp short 0x1592
0215d2  56                 push si
0215d3  57                 push di
0215d4  06                 push es
0215d5  FC                 cld
0215d6  268B04             mov ax,[es:si]
0215d9  268B5402           mov dx,[es:si+0x2]
0215dd  2BF6               sub si,si
0215df  D1E2               shl dx,1
0215e1  D1D6               rcl si,1
0215e3  2BDB               sub bx,bx
0215e5  02DE               add bl,dh
0215e7  7430               jz 0x21619
0215e9  80FEFF             cmp dh,0xff
0215ec  7420               jz 0x2160e
0215ee  83EB7E             sub bx,byte +0x7e
0215f1  F9                 stc
0215f2  D0DA               rcr dl,1
0215f4  8AF2               mov dh,dl
0215f6  8AD4               mov dl,ah
0215f8  8AE8               mov ch,al
0215fa  B100               mov cl,0x0
0215fc  1E                 push ds
0215fd  07                 pop es
0215fe  2BC0               sub ax,ax
021600  AB                 stosw
021601  AB                 stosw
021602  91                 xchg ax,cx
021603  AB                 stosw
021604  92                 xchg ax,dx
021605  AB                 stosw
021606  93                 xchg ax,bx
021607  AB                 stosw
021608  96                 xchg ax,si
021609  AB                 stosw
02160a  07                 pop es
02160b  5F                 pop di
02160c  5E                 pop si
02160d  C3                 ret
02160e  8BD8               mov bx,ax
021610  0ADA               or bl,dl
021612  F7DB               neg bx
021614  BB0140             mov bx,0x4001
021617  EBD8               jmp short 0x15f1
021619  8BCA               mov cx,dx
02161b  0BC8               or cx,ax
02161d  740E               jz 0x2162d
02161f  83EB7E             sub bx,byte +0x7e
021622  D0EA               shr dl,1
021624  03C0               add ax,ax
021626  13D2               adc dx,dx
021628  78CA               js 0x215f4
02162a  4B                 dec bx
02162b  EBF7               jmp short 0x1624
02162d  BB01C0             mov bx,0xc001
021630  EBC2               jmp short 0x15f4
021632  57                 push di
021633  8B4401             mov ax,[si+0x1]
021636  8B7C03             mov di,[si+0x3]
021639  8B4C05             mov cx,[si+0x5]
02163c  8A5407             mov dl,[si+0x7]
02163f  8B5C08             mov bx,[si+0x8]
021642  B603               mov dh,0x3
021644  22F0               and dh,al
021646  0A34               or dh,[si]
021648  7504               jnz 0x2164e
02164a  A808               test al,0x8
02164c  7411               jz 0x2165f
02164e  050400             add ax,0x4
021651  83D700             adc di,byte +0x0
021654  83D100             adc cx,byte +0x0
021657  80D200             adc dl,0x0
02165a  7303               jnc 0x2165f
02165c  D0DA               rcr dl,1
02165e  43                 inc bx
02165f  81C3FE03           add bx,0x3fe
021663  7E42               jng 0x216a7
021665  81FBFF07           cmp bx,0x7ff
021669  7D4A               jnl 0x216b5
02166b  24F8               and al,0xf8
02166d  D0E2               shl dl,1
02166f  D1EB               shr bx,1
021671  D0DA               rcr dl,1
021673  0AC7               or al,bh
021675  8AF3               mov dh,bl
021677  8BDF               mov bx,di
021679  D1EF               shr di,1
02167b  D1D8               rcr ax,1
02167d  D1DA               rcr dx,1
02167f  D1D9               rcr cx,1
021681  D1DB               rcr bx,1
021683  D1EF               shr di,1
021685  D1D8               rcr ax,1
021687  D1DA               rcr dx,1
021689  D1D9               rcr cx,1
02168b  D1DB               rcr bx,1
02168d  0A440A             or al,[si+0xa]
021690  D1EF               shr di,1
021692  D1D8               rcr ax,1
021694  D1DA               rcr dx,1
021696  D1D9               rcr cx,1
021698  D1DB               rcr bx,1
02169a  5F                 pop di
02169b  FC                 cld
02169c  AB                 stosw
02169d  93                 xchg ax,bx
02169e  AB                 stosw
02169f  91                 xchg ax,cx
0216a0  AB                 stosw
0216a1  92                 xchg ax,dx
0216a2  AB                 stosw
0216a3  83EF08             sub di,byte +0x8
0216a6  C3                 ret
0216a7  BA0000             mov dx,0x0
0216aa  817C0801C0         cmp word [si+0x8],0xc001
0216af  7E13               jng 0x216c4
0216b1  B510               mov ch,0x10
0216b3  EB0C               jmp short 0x16c1
0216b5  817C080140         cmp word [si+0x8],0x4001
0216ba  7D15               jnl 0x216d1
0216bc  BAE0FF             mov dx,0xffe0
0216bf  B508               mov ch,0x8
0216c1  E83916             call 0x22cfd
0216c4  0A540A             or dl,[si+0xa]
0216c7  D1CA               ror dx,1
0216c9  2BC9               sub cx,cx
0216cb  8BD9               mov bx,cx
0216cd  8BC1               mov ax,cx
0216cf  EBC9               jmp short 0x169a
0216d1  BBFF07             mov bx,0x7ff
0216d4  EB95               jmp short 0x166b
0216d6  57                 push di
0216d7  8CD8               mov ax,ds
0216d9  8CC3               mov bx,es
0216db  8EDB               mov ds,bx
0216dd  8EC0               mov es,ax
0216df  8B5406             mov dx,[si+0x6]
0216e2  2BC0               sub ax,ax
0216e4  D1E2               shl dx,1
0216e6  D1D0               rcl ax,1
0216e8  FD                 std
0216e9  8D7D0A             lea di,[di+0xa]
0216ec  AB                 stosw
0216ed  B105               mov cl,0x5
0216ef  D3EA               shr dx,cl
0216f1  7460               jz 0x21753
0216f3  81FAFF07           cmp dx,0x7ff
0216f7  7444               jz 0x2173d
0216f9  B310               mov bl,0x10
0216fb  81EAFE03           sub dx,0x3fe
0216ff  92                 xchg ax,dx
021700  AB                 stosw
021701  8B5405             mov dx,[si+0x5]
021704  80E60F             and dh,0xf
021707  0AF3               or dh,bl
021709  8B4C03             mov cx,[si+0x3]
02170c  8B5C01             mov bx,[si+0x1]
02170f  8A24               mov ah,[si]
021711  B000               mov al,0x0
021713  D1E0               shl ax,1
021715  D1D3               rcl bx,1
021717  D1D1               rcl cx,1
021719  D1D2               rcl dx,1
02171b  D1E0               shl ax,1
02171d  D1D3               rcl bx,1
02171f  D1D1               rcl cx,1
021721  D1D2               rcl dx,1
021723  D1E0               shl ax,1
021725  D1D3               rcl bx,1
021727  D1D1               rcl cx,1
021729  D1D2               rcl dx,1
02172b  92                 xchg ax,dx
02172c  AB                 stosw
02172d  91                 xchg ax,cx
02172e  AB                 stosw
02172f  93                 xchg ax,bx
021730  AB                 stosw
021731  92                 xchg ax,dx
021732  AB                 stosw
021733  8CD8               mov ax,ds
021735  8CC3               mov bx,es
021737  8EDB               mov ds,bx
021739  8EC0               mov es,ax
02173b  5F                 pop di
02173c  C3                 ret
02173d  8A5C06             mov bl,[si+0x6]
021740  83E30F             and bx,byte +0xf
021743  0B5C04             or bx,[si+0x4]
021746  0B5C02             or bx,[si+0x2]
021749  0B1C               or bx,[si]
02174b  BA0140             mov dx,0x4001
02174e  80CB10             or bl,0x10
021751  EBAC               jmp short 0x16ff
021753  8A5C06             mov bl,[si+0x6]
021756  83E30F             and bx,byte +0xf
021759  0B5C04             or bx,[si+0x4]
02175c  0B5C02             or bx,[si+0x2]
02175f  0B1C               or bx,[si]
021761  7505               jnz 0x21768
021763  BA01C0             mov dx,0xc001
021766  EB97               jmp short 0x16ff
021768  8B5405             mov dx,[si+0x5]
02176b  80E60F             and dh,0xf
02176e  8B4C03             mov cx,[si+0x3]
021771  8B5C01             mov bx,[si+0x1]
021774  8A24               mov ah,[si]
021776  B004               mov al,0x4
021778  FEC8               dec al
02177a  D0E4               shl ah,1
02177c  D1D3               rcl bx,1
02177e  D1D1               rcl cx,1
021780  13D2               adc dx,dx
021782  79F4               jns 0x21778
021784  50                 push ax
021785  B400               mov ah,0x0
021787  2DFE03             sub ax,0x3fe
02178a  AB                 stosw
02178b  58                 pop ax
02178c  B000               mov al,0x0
02178e  EB9B               jmp short 0x172b
021790  56                 push si
021791  57                 push di
021792  FC                 cld
021793  A5                 movsw
021794  A5                 movsw
021795  A5                 movsw
021796  A5                 movsw
021797  AD                 lodsw
021798  8B0C               mov cx,[si]
02179a  3D0140             cmp ax,0x4001
02179d  7D0F               jnl 0x217ae
02179f  05FE3F             add ax,0x3ffe
0217a2  7C0F               jl 0x217b3
0217a4  D1E0               shl ax,1
0217a6  D1E9               shr cx,1
0217a8  D1D8               rcr ax,1
0217aa  AB                 stosw
0217ab  5F                 pop di
0217ac  5E                 pop si
0217ad  C3                 ret
0217ae  B8FF7F             mov ax,0x7fff
0217b1  EBF1               jmp short 0x17a4
0217b3  2BC0               sub ax,ax
0217b5  EBED               jmp short 0x17a4
0217b7  56                 push si
0217b8  57                 push di
0217b9  1E                 push ds
0217ba  06                 push es
0217bb  8CD8               mov ax,ds
0217bd  8CC3               mov bx,es
0217bf  8EC0               mov es,ax
0217c1  8EDB               mov ds,bx
0217c3  FD                 std
0217c4  8D7408             lea si,[si+0x8]
0217c7  8D7D0A             lea di,[di+0xa]
0217ca  AD                 lodsw
0217cb  93                 xchg ax,bx
0217cc  2BC0               sub ax,ax
0217ce  D1E3               shl bx,1
0217d0  D1D0               rcl ax,1
0217d2  AB                 stosw
0217d3  D1EB               shr bx,1
0217d5  7410               jz 0x217e7
0217d7  81EBFE3F           sub bx,0x3ffe
0217db  93                 xchg ax,bx
0217dc  AB                 stosw
0217dd  A5                 movsw
0217de  A5                 movsw
0217df  A5                 movsw
0217e0  A5                 movsw
0217e1  FC                 cld
0217e2  07                 pop es
0217e3  1F                 pop ds
0217e4  5F                 pop di
0217e5  5E                 pop si
0217e6  C3                 ret
0217e7  B801C0             mov ax,0xc001
0217ea  AB                 stosw
0217eb  2BC0               sub ax,ax
0217ed  AB                 stosw
0217ee  AB                 stosw
0217ef  AB                 stosw
0217f0  AB                 stosw
0217f1  EBEE               jmp short 0x17e1
0217f3  52                 push dx
0217f4  56                 push si
0217f5  8B5406             mov dx,[si+0x6]
0217f8  81E2FF7F           and dx,0x7fff
0217fc  0B14               or dx,[si]
0217fe  0B5402             or dx,[si+0x2]
021801  0B5404             or dx,[si+0x4]
021804  7521               jnz 0x21827
021806  83FBFF             cmp bx,byte -0x1
021809  7418               jz 0x21823
02180b  817F080140         cmp word [bx+0x8],0x4001
021810  7C11               jl 0x21823
021812  8B5706             mov dx,[bx+0x6]
021815  81E2FF7F           and dx,0x7fff
021819  0B17               or dx,[bx]
02181b  0B5702             or dx,[bx+0x2]
02181e  0B5704             or dx,[bx+0x4]
021821  7545               jnz 0x21868
021823  F8                 clc
021824  5E                 pop si
021825  5A                 pop dx
021826  C3                 ret
021827  83FBFF             cmp bx,byte -0x1
02182a  743E               jz 0x2186a
02182c  817F080140         cmp word [bx+0x8],0x4001
021831  7C37               jl 0x2186a
021833  8B5706             mov dx,[bx+0x6]
021836  81E2FF7F           and dx,0x7fff
02183a  0B17               or dx,[bx]
02183c  0B5702             or dx,[bx+0x2]
02183f  0B5704             or dx,[bx+0x4]
021842  7426               jz 0x2186a
021844  8B5406             mov dx,[si+0x6]
021847  3B5706             cmp dx,[bx+0x6]
02184a  771E               ja 0x2186a
02184c  721A               jc 0x21868
02184e  8B5404             mov dx,[si+0x4]
021851  3B5704             cmp dx,[bx+0x4]
021854  7714               ja 0x2186a
021856  7210               jc 0x21868
021858  8B5402             mov dx,[si+0x2]
02185b  3B5702             cmp dx,[bx+0x2]
02185e  770A               ja 0x2186a
021860  7206               jc 0x21868
021862  8B14               mov dx,[si]
021864  3B17               cmp dx,[bx]
021866  7702               ja 0x2186a
021868  8BF3               mov si,bx
02186a  57                 push di
02186b  B501               mov ch,0x1
02186d  E88D14             call 0x22cfd
021870  B90600             mov cx,0x6
021873  FC                 cld
021874  F3A5               rep movsw
021876  F9                 stc
021877  5F                 pop di
021878  EBAA               jmp short 0x1824
02187a  B101               mov cl,0x1
02187c  EB02               jmp short 0x1880
02187e  B100               mov cl,0x0
021880  55                 push bp
021881  8BEC               mov bp,sp
021883  8D66FA             lea sp,[bp-0x6]
021886  56                 push si
021887  57                 push di
021888  8B7608             mov si,[bp+0x8]
02188b  8B7E06             mov di,[bp+0x6]
02188e  8AC1               mov al,cl
021890  32450A             xor al,[di+0xa]
021893  32440A             xor al,[si+0xa]
021896  8846FA             mov [bp-0x6],al
021899  8B4408             mov ax,[si+0x8]
02189c  8B5D08             mov bx,[di+0x8]
02189f  3D0140             cmp ax,0x4001
0218a2  7D39               jnl 0x218dd
0218a4  81FB0140           cmp bx,0x4001
0218a8  7D50               jnl 0x218fa
0218aa  3BC3               cmp ax,bx
0218ac  7D08               jnl 0x218b6
0218ae  324D0A             xor cl,[di+0xa]
0218b1  93                 xchg ax,bx
0218b2  87F7               xchg si,di
0218b4  EB03               jmp short 0x18b9
0218b6  8A4C0A             mov cl,[si+0xa]
0218b9  884EFB             mov [bp-0x5],cl
0218bc  8B4C08             mov cx,[si+0x8]
0218bf  894EFC             mov [bp-0x4],cx
0218c2  81FB01C0           cmp bx,0xc001
0218c6  7E07               jng 0x218cf
0218c8  2BC3               sub ax,bx
0218ca  3D4000             cmp ax,0x40
0218cd  7E55               jng 0x21924
0218cf  8B04               mov ax,[si]
0218d1  8B5C02             mov bx,[si+0x2]
0218d4  8B4C04             mov cx,[si+0x4]
0218d7  8B5406             mov dx,[si+0x6]
0218da  E92A01             jmp 0x21a07
0218dd  53                 push bx
0218de  57                 push di
0218df  8BDF               mov bx,di
0218e1  8B7E04             mov di,[bp+0x4]
0218e4  E80CFF             call 0x217f3
0218e7  5F                 pop di
0218e8  5B                 pop bx
0218e9  7236               jc 0x21921
0218eb  81FB0140           cmp bx,0x4001
0218ef  7C1D               jl 0x2190e
0218f1  8A46FA             mov al,[bp-0x6]
0218f4  0AC0               or al,al
0218f6  7523               jnz 0x2191b
0218f8  EB14               jmp short 0x190e
0218fa  BBFFFF             mov bx,0xffff
0218fd  8A450A             mov al,[di+0xa]
021900  32C1               xor al,cl
021902  8BF7               mov si,di
021904  8B7E04             mov di,[bp+0x4]
021907  E8E9FE             call 0x217f3
02190a  7215               jc 0x21921
02190c  EB03               jmp short 0x1911
02190e  8A440A             mov al,[si+0xa]
021911  8846FB             mov [bp-0x5],al
021914  C746FC0140         mov word [bp-0x4],0x4001
021919  EBB4               jmp short 0x18cf
02191b  8B7E04             mov di,[bp+0x4]
02191e  E88AF6             call 0x20fab
021921  E9F600             jmp 0x21a1a
021924  8846FF             mov [bp-0x1],al
021927  8B05               mov ax,[di]
021929  8B5D02             mov bx,[di+0x2]
02192c  8B4D04             mov cx,[di+0x4]
02192f  8B5506             mov dx,[di+0x6]
021932  C646FE00           mov byte [bp-0x2],0x0
021936  806EFF08           sub byte [bp-0x1],0x8
02193a  7C19               jl 0x21955
02193c  8846FE             mov [bp-0x2],al
02193f  8AC4               mov al,ah
021941  8AE3               mov ah,bl
021943  8ADF               mov bl,bh
021945  8AF9               mov bh,cl
021947  8ACD               mov cl,ch
021949  8AEA               mov ch,dl
02194b  8AD6               mov dl,dh
02194d  B600               mov dh,0x0
02194f  806EFF08           sub byte [bp-0x1],0x8
021953  7DE7               jnl 0x2193c
021955  8066FF07           and byte [bp-0x1],0x7
021959  7410               jz 0x2196b
02195b  D1EA               shr dx,1
02195d  D1D9               rcr cx,1
02195f  D1DB               rcr bx,1
021961  D1D8               rcr ax,1
021963  D05EFE             rcr byte [bp-0x2],1
021966  FE4EFF             dec byte [bp-0x1]
021969  75F0               jnz 0x2195b
02196b  2BFF               sub di,di
02196d  807EFA00           cmp byte [bp-0x6],0x0
021971  751D               jnz 0x21990
021973  0304               add ax,[si]
021975  135C02             adc bx,[si+0x2]
021978  134C04             adc cx,[si+0x4]
02197b  135406             adc dx,[si+0x6]
02197e  7367               jnc 0x219e7
021980  D1DA               rcr dx,1
021982  D1D9               rcr cx,1
021984  D1DB               rcr bx,1
021986  D1D8               rcr ax,1
021988  D05EFE             rcr byte [bp-0x2],1
02198b  FF46FC             inc word [bp-0x4]
02198e  EB57               jmp short 0x19e7
021990  8076FB01           xor byte [bp-0x5],0x1
021994  2B04               sub ax,[si]
021996  1B5C02             sbb bx,[si+0x2]
021999  1B4C04             sbb cx,[si+0x4]
02199c  1B5406             sbb dx,[si+0x6]
02199f  7318               jnc 0x219b9
0219a1  8076FB01           xor byte [bp-0x5],0x1
0219a5  F7D2               not dx
0219a7  F7D1               not cx
0219a9  F7D3               not bx
0219ab  F7D0               not ax
0219ad  F65EFE             neg byte [bp-0x2]
0219b0  F5                 cmc
0219b1  13C7               adc ax,di
0219b3  13DF               adc bx,di
0219b5  13CF               adc cx,di
0219b7  13D7               adc dx,di
0219b9  BE4000             mov si,0x40
0219bc  0AF6               or dh,dh
0219be  7827               js 0x219e7
0219c0  4E                 dec si
0219c1  7415               jz 0x219d8
0219c3  D066FE             shl byte [bp-0x2],1
0219c6  D1D0               rcl ax,1
0219c8  D1D3               rcl bx,1
0219ca  D1D1               rcl cx,1
0219cc  13D2               adc dx,dx
0219ce  79F0               jns 0x219c0
0219d0  83EE40             sub si,byte +0x40
0219d3  0176FC             add [bp-0x4],si
0219d6  EB0F               jmp short 0x19e7
0219d8  0BD2               or dx,dx
0219da  75E7               jnz 0x219c3
0219dc  C746FC01C0         mov word [bp-0x4],0xc001
0219e1  C646FB00           mov byte [bp-0x5],0x0
0219e5  EB20               jmp short 0x1a07
0219e7  D066FE             shl byte [bp-0x2],1
0219ea  13C7               adc ax,di
0219ec  13DF               adc bx,di
0219ee  13CF               adc cx,di
0219f0  13D7               adc dx,di
0219f2  7305               jnc 0x219f9
0219f4  D1DA               rcr dx,1
0219f6  FF46FC             inc word [bp-0x4]
0219f9  817EFC0140         cmp word [bp-0x4],0x4001
0219fe  7D22               jnl 0x21a22
021a00  817EFC01C0         cmp word [bp-0x4],0xc001
021a05  7E24               jng 0x21a2b
021a07  FC                 cld
021a08  8B7E04             mov di,[bp+0x4]
021a0b  AB                 stosw
021a0c  93                 xchg ax,bx
021a0d  AB                 stosw
021a0e  91                 xchg ax,cx
021a0f  AB                 stosw
021a10  92                 xchg ax,dx
021a11  AB                 stosw
021a12  8B46FC             mov ax,[bp-0x4]
021a15  AB                 stosw
021a16  8A46FB             mov al,[bp-0x5]
021a19  AA                 stosb
021a1a  5F                 pop di
021a1b  5E                 pop si
021a1c  8BE5               mov sp,bp
021a1e  5D                 pop bp
021a1f  C20600             ret 0x6
021a22  B508               mov ch,0x8
021a24  C746FC0140         mov word [bp-0x4],0x4001
021a29  EB07               jmp short 0x1a32
021a2b  B510               mov ch,0x10
021a2d  C746FC01C0         mov word [bp-0x4],0xc001
021a32  E8C812             call 0x22cfd
021a35  C646FB00           mov byte [bp-0x5],0x0
021a39  2BC0               sub ax,ax
021a3b  8BD8               mov bx,ax
021a3d  8BC8               mov cx,ax
021a3f  8BD0               mov dx,ax
021a41  EBC4               jmp short 0x1a07
021a43  55                 push bp
021a44  8BEC               mov bp,sp
021a46  8D66FE             lea sp,[bp-0x2]
021a49  56                 push si
021a4a  57                 push di
021a4b  FC                 cld
021a4c  8B7608             mov si,[bp+0x8]
021a4f  8B7E06             mov di,[bp+0x6]
021a52  8A4C0A             mov cl,[si+0xa]
021a55  324D0A             xor cl,[di+0xa]
021a58  884EFE             mov [bp-0x2],cl
021a5b  8B5D08             mov bx,[di+0x8]
021a5e  8B4408             mov ax,[si+0x8]
021a61  3D0140             cmp ax,0x4001
021a64  7D28               jnl 0x21a8e
021a66  81FB0140           cmp bx,0x4001
021a6a  7D37               jnl 0x21aa3
021a6c  3BC3               cmp ax,bx
021a6e  7C01               jl 0x21a71
021a70  93                 xchg ax,bx
021a71  3D01C0             cmp ax,0xc001
021a74  7E13               jng 0x21a89
021a76  03C3               add ax,bx
021a78  48                 dec ax
021a79  3D0140             cmp ax,0x4001
021a7c  7D43               jnl 0x21ac1
021a7e  40                 inc ax
021a7f  3D01C0             cmp ax,0xc001
021a82  7F50               jg 0x21ad4
021a84  B510               mov ch,0x10
021a86  E87412             call 0x22cfd
021a89  B801C0             mov ax,0xc001
021a8c  EB3B               jmp short 0x1ac9
021a8e  57                 push di
021a8f  8BDF               mov bx,di
021a91  8B7E04             mov di,[bp+0x4]
021a94  E85CFD             call 0x217f3
021a97  5F                 pop di
021a98  7238               jc 0x21ad2
021a9a  817D0801C0         cmp word [di+0x8],0xc001
021a9f  7E18               jng 0x21ab9
021aa1  EB23               jmp short 0x1ac6
021aa3  56                 push si
021aa4  BBFFFF             mov bx,0xffff
021aa7  8BF7               mov si,di
021aa9  8B7E04             mov di,[bp+0x4]
021aac  E844FD             call 0x217f3
021aaf  5E                 pop si
021ab0  7220               jc 0x21ad2
021ab2  817C0801C0         cmp word [si+0x8],0xc001
021ab7  7F0D               jg 0x21ac6
021ab9  8B7E04             mov di,[bp+0x4]
021abc  E8ECF4             call 0x20fab
021abf  EB63               jmp short 0x1b24
021ac1  B508               mov ch,0x8
021ac3  E83712             call 0x22cfd
021ac6  B80140             mov ax,0x4001
021ac9  8B7E04             mov di,[bp+0x4]
021acc  8A4EFE             mov cl,[bp-0x2]
021acf  E8C7F4             call 0x20f99
021ad2  EB50               jmp short 0x1b24
021ad4  50                 push ax
021ad5  E8ECF4             call 0x20fc4
021ad8  87F7               xchg si,di
021ada  E8E7F4             call 0x20fc4
021add  E84C00             call 0x21b2c
021ae0  8306D80018         add word [0xd8],byte +0x18
021ae5  5F                 pop di
021ae6  0BD2               or dx,dx
021ae8  780B               js 0x21af5
021aea  4F                 dec di
021aeb  D1E6               shl si,1
021aed  D1D0               rcl ax,1
021aef  D1D3               rcl bx,1
021af1  D1D1               rcl cx,1
021af3  D1D2               rcl dx,1
021af5  D1E6               shl si,1
021af7  150000             adc ax,0x0
021afa  83D300             adc bx,byte +0x0
021afd  83D100             adc cx,byte +0x0
021b00  83D200             adc dx,byte +0x0
021b03  7303               jnc 0x21b08
021b05  D1DA               rcr dx,1
021b07  47                 inc di
021b08  81FF0140           cmp di,0x4001
021b0c  7C02               jl 0x21b10
021b0e  EBB1               jmp short 0x1ac1
021b10  8BF7               mov si,di
021b12  8B7E04             mov di,[bp+0x4]
021b15  AB                 stosw
021b16  93                 xchg ax,bx
021b17  AB                 stosw
021b18  91                 xchg ax,cx
021b19  AB                 stosw
021b1a  92                 xchg ax,dx
021b1b  AB                 stosw
021b1c  96                 xchg ax,si
021b1d  AB                 stosw
021b1e  8A46FE             mov al,[bp-0x2]
021b21  B400               mov ah,0x0
021b23  AB                 stosw
021b24  5F                 pop di
021b25  5E                 pop si
021b26  8BE5               mov sp,bp
021b28  5D                 pop bp
021b29  C20600             ret 0x6
021b2c  55                 push bp
021b2d  57                 push di
021b2e  8B2ED800           mov bp,[0xd8]
021b32  2BFF               sub di,di
021b34  8BCF               mov cx,di
021b36  8BF7               mov si,di
021b38  F6460F80           test byte [bp+0xf],0x80
021b3c  7406               jz 0x21b44
021b3e  8B4E00             mov cx,[bp+0x0]
021b41  8B7602             mov si,[bp+0x2]
021b44  F6460380           test byte [bp+0x3],0x80
021b48  740F               jz 0x21b59
021b4a  034E0C             add cx,[bp+0xc]
021b4d  13760E             adc si,[bp+0xe]
021b50  13FF               adc di,di
021b52  F6460F80           test byte [bp+0xf],0x80
021b56  7401               jz 0x21b59
021b58  4F                 dec di
021b59  2BDB               sub bx,bx
021b5b  8B460C             mov ax,[bp+0xc]
021b5e  F76604             mul word [bp+0x4]
021b61  03C8               add cx,ax
021b63  13F2               adc si,dx
021b65  83D700             adc di,byte +0x0
021b68  8B4610             mov ax,[bp+0x10]
021b6b  0BC0               or ax,ax
021b6d  7417               jz 0x21b86
021b6f  F76600             mul word [bp+0x0]
021b72  03C8               add cx,ax
021b74  13F2               adc si,dx
021b76  83D700             adc di,byte +0x0
021b79  8B4610             mov ax,[bp+0x10]
021b7c  F76602             mul word [bp+0x2]
021b7f  03F0               add si,ax
021b81  13FA               adc di,dx
021b83  83D300             adc bx,byte +0x0
021b86  8B460C             mov ax,[bp+0xc]
021b89  F76606             mul word [bp+0x6]
021b8c  03F0               add si,ax
021b8e  13FA               adc di,dx
021b90  83D300             adc bx,byte +0x0
021b93  8B460E             mov ax,[bp+0xe]
021b96  F76604             mul word [bp+0x4]
021b99  03F0               add si,ax
021b9b  13FA               adc di,dx
021b9d  83D300             adc bx,byte +0x0
021ba0  8B4612             mov ax,[bp+0x12]
021ba3  0BC0               or ax,ax
021ba5  740A               jz 0x21bb1
021ba7  F76600             mul word [bp+0x0]
021baa  03F0               add si,ax
021bac  13FA               adc di,dx
021bae  83D300             adc bx,byte +0x0
021bb1  2BC9               sub cx,cx
021bb3  56                 push si
021bb4  8BF1               mov si,cx
021bb6  8B460E             mov ax,[bp+0xe]
021bb9  F76606             mul word [bp+0x6]
021bbc  03F8               add di,ax
021bbe  13DA               adc bx,dx
021bc0  83D100             adc cx,byte +0x0
021bc3  8B4610             mov ax,[bp+0x10]
021bc6  0BC0               or ax,ax
021bc8  7417               jz 0x21be1
021bca  F76604             mul word [bp+0x4]
021bcd  03F8               add di,ax
021bcf  13DA               adc bx,dx
021bd1  83D100             adc cx,byte +0x0
021bd4  8B4610             mov ax,[bp+0x10]
021bd7  F76606             mul word [bp+0x6]
021bda  03D8               add bx,ax
021bdc  13CA               adc cx,dx
021bde  83D600             adc si,byte +0x0
021be1  8B4612             mov ax,[bp+0x12]
021be4  0BC0               or ax,ax
021be6  7424               jz 0x21c0c
021be8  F76602             mul word [bp+0x2]
021beb  03F8               add di,ax
021bed  13DA               adc bx,dx
021bef  83D100             adc cx,byte +0x0
021bf2  83D600             adc si,byte +0x0
021bf5  8B4612             mov ax,[bp+0x12]
021bf8  F76604             mul word [bp+0x4]
021bfb  03D8               add bx,ax
021bfd  13CA               adc cx,dx
021bff  83D600             adc si,byte +0x0
021c02  8B4612             mov ax,[bp+0x12]
021c05  F76606             mul word [bp+0x6]
021c08  03C8               add cx,ax
021c0a  13F2               adc si,dx
021c0c  8BD6               mov dx,si
021c0e  97                 xchg ax,di
021c0f  5E                 pop si
021c10  5F                 pop di
021c11  5D                 pop bp
021c12  C3                 ret
021c13  55                 push bp
021c14  8BEC               mov bp,sp
021c16  8D66F8             lea sp,[bp-0x8]
021c19  8B5E08             mov bx,[bp+0x8]
021c1c  FF7706             push word [bx+0x6]
021c1f  FF7704             push word [bx+0x4]
021c22  FF7702             push word [bx+0x2]
021c25  FF37               push word [bx]
021c27  2BC0               sub ax,ax
021c29  50                 push ax
021c2a  56                 push si
021c2b  57                 push di
021c2c  FC                 cld
021c2d  8B7E06             mov di,[bp+0x6]
021c30  8A470A             mov al,[bx+0xa]
021c33  32450A             xor al,[di+0xa]
021c36  8846FD             mov [bp-0x3],al
021c39  8B7508             mov si,[di+0x8]
021c3c  8B4708             mov ax,[bx+0x8]
021c3f  81FE0140           cmp si,0x4001
021c43  7D3E               jnl 0x21c83
021c45  3D0140             cmp ax,0x4001
021c48  7D4F               jnl 0x21c99
021c4a  81FE01C0           cmp si,0xc001
021c4e  7E1F               jng 0x21c6f
021c50  3D01C0             cmp ax,0xc001
021c53  7E11               jng 0x21c66
021c55  2BC6               sub ax,si
021c57  3D0140             cmp ax,0x4001
021c5a  7D0F               jnl 0x21c6b
021c5c  3D01C0             cmp ax,0xc001
021c5f  7F47               jg 0x21ca8
021c61  B510               mov ch,0x10
021c63  E89710             call 0x22cfd
021c66  B801C0             mov ax,0xc001
021c69  EB0C               jmp short 0x1c77
021c6b  B508               mov ch,0x8
021c6d  EB02               jmp short 0x1c71
021c6f  B504               mov ch,0x4
021c71  E88910             call 0x22cfd
021c74  B80140             mov ax,0x4001
021c77  8A4EFD             mov cl,[bp-0x3]
021c7a  8B7E04             mov di,[bp+0x4]
021c7d  E819F3             call 0x20f99
021c80  E9D501             jmp 0x21e58
021c83  8BF7               mov si,di
021c85  8B7E04             mov di,[bp+0x4]
021c88  E868FB             call 0x217f3
021c8b  72F3               jc 0x21c80
021c8d  817F080140         cmp word [bx+0x8],0x4001
021c92  7CD2               jl 0x21c66
021c94  E814F3             call 0x20fab
021c97  EBE7               jmp short 0x1c80
021c99  8BF3               mov si,bx
021c9b  BBFFFF             mov bx,0xffff
021c9e  8B7E04             mov di,[bp+0x4]
021ca1  E84FFB             call 0x217f3
021ca4  72DA               jc 0x21c80
021ca6  EBCC               jmp short 0x1c74
021ca8  8946FE             mov [bp-0x2],ax
021cab  2BC9               sub cx,cx
021cad  8B56F6             mov dx,[bp-0xa]
021cb0  8B7506             mov si,[di+0x6]
021cb3  3BF2               cmp si,dx
021cb5  7703               ja 0x21cba
021cb7  2BD6               sub dx,si
021cb9  41                 inc cx
021cba  8B46F4             mov ax,[bp-0xc]
021cbd  F7F6               div si
021cbf  150100             adc ax,0x1
021cc2  12CD               adc cl,ch
021cc4  884EFC             mov [bp-0x4],cl
021cc7  8946FA             mov [bp-0x6],ax
021cca  50                 push ax
021ccb  8B05               mov ax,[di]
021ccd  8B5D02             mov bx,[di+0x2]
021cd0  E311               jcxz 0x21ce3
021cd2  8B5504             mov dx,[di+0x4]
021cd5  2946F0             sub [bp-0x10],ax
021cd8  195EF2             sbb [bp-0xe],bx
021cdb  1956F4             sbb [bp-0xc],dx
021cde  1976F6             sbb [bp-0xa],si
021ce1  E2F2               loop 0x1cd5
021ce3  5E                 pop si
021ce4  F7E6               mul si
021ce6  8946EE             mov [bp-0x12],ax
021ce9  92                 xchg ax,dx
021cea  93                 xchg ax,bx
021ceb  F7E6               mul si
021ced  03D8               add bx,ax
021cef  13CA               adc cx,dx
021cf1  8B4504             mov ax,[di+0x4]
021cf4  F7E6               mul si
021cf6  03C8               add cx,ax
021cf8  83D200             adc dx,byte +0x0
021cfb  92                 xchg ax,dx
021cfc  96                 xchg ax,si
021cfd  F76506             mul word [di+0x6]
021d00  03C6               add ax,si
021d02  83D200             adc dx,byte +0x0
021d05  2B5EF0             sub bx,[bp-0x10]
021d08  1B4EF2             sbb cx,[bp-0xe]
021d0b  1B46F4             sbb ax,[bp-0xc]
021d0e  1B56F6             sbb dx,[bp-0xa]
021d11  895EF0             mov [bp-0x10],bx
021d14  894EF2             mov [bp-0xe],cx
021d17  8946F4             mov [bp-0xc],ax
021d1a  8B7506             mov si,[di+0x6]
021d1d  F7F6               div si
021d1f  91                 xchg ax,cx
021d20  F7F6               div si
021d22  2BD2               sub dx,dx
021d24  F9                 stc
021d25  13C2               adc ax,dx
021d27  13CA               adc cx,dx
021d29  2BD0               sub dx,ax
021d2b  8956F8             mov [bp-0x8],dx
021d2e  194EFA             sbb [bp-0x6],cx
021d31  805EFC00           sbb byte [bp-0x4],0x0
021d35  50                 push ax
021d36  8B05               mov ax,[di]
021d38  8B5D02             mov bx,[di+0x2]
021d3b  E311               jcxz 0x21d4e
021d3d  8B5504             mov dx,[di+0x4]
021d40  2946EE             sub [bp-0x12],ax
021d43  195EF0             sbb [bp-0x10],bx
021d46  1956F2             sbb [bp-0xe],dx
021d49  1976F4             sbb [bp-0xc],si
021d4c  E2F2               loop 0x1d40
021d4e  5E                 pop si
021d4f  F7E6               mul si
021d51  92                 xchg ax,dx
021d52  93                 xchg ax,bx
021d53  F7E6               mul si
021d55  03D8               add bx,ax
021d57  13CA               adc cx,dx
021d59  8B4504             mov ax,[di+0x4]
021d5c  F7E6               mul si
021d5e  03C8               add cx,ax
021d60  83D200             adc dx,byte +0x0
021d63  92                 xchg ax,dx
021d64  96                 xchg ax,si
021d65  F76506             mul word [di+0x6]
021d68  03C6               add ax,si
021d6a  83D200             adc dx,byte +0x0
021d6d  2B5EEE             sub bx,[bp-0x12]
021d70  1B4EF0             sbb cx,[bp-0x10]
021d73  1B46F2             sbb ax,[bp-0xe]
021d76  1B56F4             sbb dx,[bp-0xc]
021d79  895EEE             mov [bp-0x12],bx
021d7c  894EF0             mov [bp-0x10],cx
021d7f  8946F2             mov [bp-0xe],ax
021d82  8B7506             mov si,[di+0x6]
021d85  F7F6               div si
021d87  91                 xchg ax,cx
021d88  F7F6               div si
021d8a  2BD2               sub dx,dx
021d8c  F9                 stc
021d8d  13C2               adc ax,dx
021d8f  13CA               adc cx,dx
021d91  8946F6             mov [bp-0xa],ax
021d94  014EF8             add [bp-0x8],cx
021d97  1156FA             adc [bp-0x6],dx
021d9a  1056FC             adc [bp-0x4],dl
021d9d  96                 xchg ax,si
021d9e  8B5502             mov dx,[di+0x2]
021da1  92                 xchg ax,dx
021da2  8B5D04             mov bx,[di+0x4]
021da5  E30B               jcxz 0x21db2
021da7  2946EE             sub [bp-0x12],ax
021daa  195EF0             sbb [bp-0x10],bx
021dad  1956F2             sbb [bp-0xe],dx
021db0  E2F5               loop 0x1da7
021db2  F7E6               mul si
021db4  92                 xchg ax,dx
021db5  93                 xchg ax,bx
021db6  F7E6               mul si
021db8  03D8               add bx,ax
021dba  13CA               adc cx,dx
021dbc  8B4506             mov ax,[di+0x6]
021dbf  F7E6               mul si
021dc1  03C1               add ax,cx
021dc3  83D200             adc dx,byte +0x0
021dc6  2B5EEE             sub bx,[bp-0x12]
021dc9  1B46F0             sbb ax,[bp-0x10]
021dcc  1B56F2             sbb dx,[bp-0xe]
021dcf  895EEE             mov [bp-0x12],bx
021dd2  8946F0             mov [bp-0x10],ax
021dd5  8B7504             mov si,[di+0x4]
021dd8  03F6               add si,si
021dda  8B7506             mov si,[di+0x6]
021ddd  83D600             adc si,byte +0x0
021de0  7304               jnc 0x21de6
021de2  87DA               xchg bx,dx
021de4  EB11               jmp short 0x1df7
021de6  D1E3               shl bx,1
021de8  D1D0               rcl ax,1
021dea  D1D2               rcl dx,1
021dec  F7F6               div si
021dee  93                 xchg ax,bx
021def  F7F6               div si
021df1  D1EB               shr bx,1
021df3  D1D8               rcr ax,1
021df5  D0DE               rcr dh,1
021df7  B9FFFF             mov cx,0xffff
021dfa  8BF1               mov si,cx
021dfc  8AD1               mov dl,cl
021dfe  F7D3               not bx
021e00  F7D0               not ax
021e02  F6DE               neg dh
021e04  F5                 cmc
021e05  150000             adc ax,0x0
021e08  135EF6             adc bx,[bp-0xa]
021e0b  134EF8             adc cx,[bp-0x8]
021e0e  1376FA             adc si,[bp-0x6]
021e11  1256FC             adc dl,[bp-0x4]
021e14  D0EA               shr dl,1
021e16  730D               jnc 0x21e25
021e18  D1DE               rcr si,1
021e1a  D1D9               rcr cx,1
021e1c  D1DB               rcr bx,1
021e1e  D1D8               rcr ax,1
021e20  D0DE               rcr dh,1
021e22  FF46FE             inc word [bp-0x2]
021e25  2BFF               sub di,di
021e27  02F6               add dh,dh
021e29  13C7               adc ax,di
021e2b  13DF               adc bx,di
021e2d  13CF               adc cx,di
021e2f  13F7               adc si,di
021e31  80D200             adc dl,0x0
021e34  8B56FE             mov dx,[bp-0x2]
021e37  7404               jz 0x21e3d
021e39  BE0080             mov si,0x8000
021e3c  42                 inc dx
021e3d  81FA0140           cmp dx,0x4001
021e41  7C03               jl 0x21e46
021e43  E92EFE             jmp 0x21c74
021e46  8B7E04             mov di,[bp+0x4]
021e49  FC                 cld
021e4a  AB                 stosw
021e4b  93                 xchg ax,bx
021e4c  AB                 stosw
021e4d  91                 xchg ax,cx
021e4e  AB                 stosw
021e4f  96                 xchg ax,si
021e50  AB                 stosw
021e51  92                 xchg ax,dx
021e52  AB                 stosw
021e53  8A46FD             mov al,[bp-0x3]
021e56  98                 cbw
021e57  AB                 stosw
021e58  5F                 pop di
021e59  5E                 pop si
021e5a  8BE5               mov sp,bp
021e5c  5D                 pop bp
021e5d  C20600             ret 0x6
021e60  55                 push bp
021e61  8BEC               mov bp,sp
021e63  56                 push si
021e64  57                 push di
021e65  8B4408             mov ax,[si+0x8]
021e68  3D01C0             cmp ax,0xc001
021e6b  7E29               jng 0x21e96
021e6d  3D0140             cmp ax,0x4001
021e70  7D28               jnl 0x21e9a
021e72  807C0A00           cmp byte [si+0xa],0x0
021e76  752C               jnz 0x21ea4
021e78  E849F1             call 0x20fc4
021e7b  E83700             call 0x21eb5
021e7e  8B3ED800           mov di,[0xd8]
021e82  56                 push si
021e83  57                 push di
021e84  56                 push si
021e85  E88BFD             call 0x21c13
021e88  57                 push di
021e89  56                 push si
021e8a  56                 push si
021e8b  E8F0F9             call 0x2187e
021e8e  FF4C08             dec word [si+0x8]
021e91  8306D8000C         add word [0xd8],byte +0xc
021e96  5F                 pop di
021e97  5E                 pop si
021e98  5D                 pop bp
021e99  C3                 ret
021e9a  BBFFFF             mov bx,0xffff
021e9d  8BFE               mov di,si
021e9f  E851F9             call 0x217f3
021ea2  EBF2               jmp short 0x1e96
021ea4  B501               mov ch,0x1
021ea6  E8540E             call 0x22cfd
021ea9  8BFE               mov di,si
021eab  E8D6F0             call 0x20f84
021eae  C745080140         mov word [di+0x8],0x4001
021eb3  EBE1               jmp short 0x1e96
021eb5  56                 push si
021eb6  57                 push di
021eb7  8B3ED800           mov di,[0xd8]
021ebb  8B5D08             mov bx,[di+0x8]
021ebe  8B5506             mov dx,[di+0x6]
021ec1  8B4504             mov ax,[di+0x4]
021ec4  8B4D02             mov cx,[di+0x2]
021ec7  D1FB               sar bx,1
021ec9  7307               jnc 0x21ed2
021ecb  43                 inc bx
021ecc  D1EA               shr dx,1
021ece  D1D8               rcr ax,1
021ed0  D1D9               rcr cx,1
021ed2  83FAFE             cmp dx,byte -0x2
021ed5  731D               jnc 0x21ef4
021ed7  53                 push bx
021ed8  51                 push cx
021ed9  8BCA               mov cx,dx
021edb  8BD8               mov bx,ax
021edd  8BF2               mov si,dx
021edf  F9                 stc
021ee0  D1DE               rcr si,1
021ee2  F7F6               div si
021ee4  4E                 dec si
021ee5  3BF0               cmp si,ax
021ee7  7612               jna 0x21efb
021ee9  46                 inc si
021eea  03F0               add si,ax
021eec  D1DE               rcr si,1
021eee  8BD1               mov dx,cx
021ef0  8BC3               mov ax,bx
021ef2  EBEE               jmp short 0x1ee2
021ef4  F9                 stc
021ef5  D1DA               rcr dx,1
021ef7  D1D8               rcr ax,1
021ef9  EB17               jmp short 0x1f12
021efb  46                 inc si
021efc  3BF0               cmp si,ax
021efe  7301               jnc 0x21f01
021f00  96                 xchg ax,si
021f01  59                 pop cx
021f02  5B                 pop bx
021f03  91                 xchg ax,cx
021f04  F7F6               div si
021f06  2BD2               sub dx,dx
021f08  03F1               add si,cx
021f0a  D1DE               rcr si,1
021f0c  D1D8               rcr ax,1
021f0e  13C2               adc ax,dx
021f10  13D6               adc dx,si
021f12  FC                 cld
021f13  2BC9               sub cx,cx
021f15  91                 xchg ax,cx
021f16  AB                 stosw
021f17  AB                 stosw
021f18  91                 xchg ax,cx
021f19  AB                 stosw
021f1a  92                 xchg ax,dx
021f1b  AB                 stosw
021f1c  93                 xchg ax,bx
021f1d  AB                 stosw
021f1e  B80000             mov ax,0x0
021f21  AB                 stosw
021f22  5F                 pop di
021f23  5E                 pop si
021f24  C3                 ret
021f25  0002               add [bp+si],al
021f27  40                 inc ax
021f28  42                 inc dx
021f29  0103               add [bp+di],ax
021f2b  41                 inc cx
021f2c  43                 inc bx
021f2d  55                 push bp
021f2e  8BEC               mov bp,sp
021f30  FF750A             push word [di+0xa]
021f33  8D66FA             lea sp,[bp-0x6]
021f36  56                 push si
021f37  57                 push di
021f38  8B05               mov ax,[di]
021f3a  8B5D02             mov bx,[di+0x2]
021f3d  8B4D04             mov cx,[di+0x4]
021f40  8B5506             mov dx,[di+0x6]
021f43  C746FC0000         mov word [bp-0x4],0x0
021f48  8B7D08             mov di,[di+0x8]
021f4b  2B7C08             sub di,[si+0x8]
021f4e  7D18               jnl 0x21f68
021f50  EB52               jmp short 0x1fa4
021f52  90                 nop
021f53  47                 inc di
021f54  EB3D               jmp short 0x1f93
021f56  4F                 dec di
021f57  7CFA               jl 0x21f53
021f59  D166FC             shl word [bp-0x4],1
021f5c  D1E0               shl ax,1
021f5e  D1D3               rcl bx,1
021f60  D1D1               rcl cx,1
021f62  13D2               adc dx,dx
021f64  721B               jc 0x21f81
021f66  79EE               jns 0x21f56
021f68  3B5406             cmp dx,[si+0x6]
021f6b  7714               ja 0x21f81
021f6d  72E7               jc 0x21f56
021f6f  3B4C04             cmp cx,[si+0x4]
021f72  770D               ja 0x21f81
021f74  72E0               jc 0x21f56
021f76  3B5C02             cmp bx,[si+0x2]
021f79  7706               ja 0x21f81
021f7b  72D9               jc 0x21f56
021f7d  3B04               cmp ax,[si]
021f7f  72D5               jc 0x21f56
021f81  FF46FC             inc word [bp-0x4]
021f84  2B04               sub ax,[si]
021f86  1B5C02             sbb bx,[si+0x2]
021f89  1B4C04             sbb cx,[si+0x4]
021f8c  1B5406             sbb dx,[si+0x6]
021f8f  0BFF               or di,di
021f91  7FC3               jg 0x21f56
021f93  0BD2               or dx,dx
021f95  780D               js 0x21fa4
021f97  7444               jz 0x21fdd
021f99  4F                 dec di
021f9a  D1E0               shl ax,1
021f9c  D1D3               rcl bx,1
021f9e  D1D1               rcl cx,1
021fa0  13D2               adc dx,dx
021fa2  79F5               jns 0x21f99
021fa4  037C08             add di,[si+0x8]
021fa7  57                 push di
021fa8  8B7EF6             mov di,[bp-0xa]
021fab  AB                 stosw
021fac  93                 xchg ax,bx
021fad  AB                 stosw
021fae  91                 xchg ax,cx
021faf  AB                 stosw
021fb0  92                 xchg ax,dx
021fb1  AB                 stosw
021fb2  58                 pop ax
021fb3  AB                 stosw
021fb4  8A46FE             mov al,[bp-0x2]
021fb7  98                 cbw
021fb8  AB                 stosw
021fb9  8026D500BC         and byte [0xd5],0xbc
021fbe  BF0700             mov di,0x7
021fc1  8B46FC             mov ax,[bp-0x4]
021fc4  807EFE01           cmp byte [bp-0x2],0x1
021fc8  7502               jnz 0x21fcc
021fca  F7D8               neg ax
021fcc  23F8               and di,ax
021fce  2E8A952510         mov dl,[cs:di+0x1025]
021fd3  0816D500           or [0xd5],dl
021fd7  5F                 pop di
021fd8  5E                 pop si
021fd9  8BE5               mov sp,bp
021fdb  5D                 pop bp
021fdc  C3                 ret
021fdd  87D1               xchg dx,cx
021fdf  87CB               xchg cx,bx
021fe1  93                 xchg ax,bx
021fe2  83EF10             sub di,byte +0x10
021fe5  0BD2               or dx,dx
021fe7  75AA               jnz 0x21f93
021fe9  87D1               xchg dx,cx
021feb  87CB               xchg cx,bx
021fed  83EF10             sub di,byte +0x10
021ff0  87D1               xchg dx,cx
021ff2  83EF10             sub di,byte +0x10
021ff5  0BD2               or dx,dx
021ff7  759A               jnz 0x21f93
021ff9  BF01C0             mov di,0xc001
021ffc  2BD2               sub dx,dx
021ffe  2BC9               sub cx,cx
022000  2BDB               sub bx,bx
022002  2BC0               sub ax,ax
022004  EBA1               jmp short 0x1fa7
022006  8B5406             mov dx,[si+0x6]
022009  81E2FF7F           and dx,0x7fff
02200d  0B14               or dx,[si]
02200f  0B5402             or dx,[si+0x2]
022012  0B5404             or dx,[si+0x4]
022015  7434               jz 0x2204b
022017  B501               mov ch,0x1
022019  E8E10C             call 0x22cfd
02201c  B80045             mov ax,0x4500
02201f  E99100             jmp 0x220b3
022022  8B5506             mov dx,[di+0x6]
022025  81E2FF7F           and dx,0x7fff
022029  0B15               or dx,[di]
02202b  0B5502             or dx,[di+0x2]
02202e  0B5504             or dx,[di+0x4]
022031  75E4               jnz 0x22017
022033  EB1C               jmp short 0x2051
022035  55                 push bp
022036  8BEC               mov bp,sp
022038  56                 push si
022039  57                 push di
02203a  8B7606             mov si,[bp+0x6]
02203d  8B7E04             mov di,[bp+0x4]
022040  8B4408             mov ax,[si+0x8]
022043  8B5D08             mov bx,[di+0x8]
022046  3D0140             cmp ax,0x4001
022049  7DBB               jnl 0x22006
02204b  81FB0140           cmp bx,0x4001
02204f  7DD1               jnl 0x22022
022051  8BD0               mov dx,ax
022053  3BC3               cmp ax,bx
022055  7F02               jg 0x22059
022057  8BD3               mov dx,bx
022059  81FA01C0           cmp dx,0xc001
02205d  7E3B               jng 0x2209a
02205f  8A4C0A             mov cl,[si+0xa]
022062  3A4D0A             cmp cl,[di+0xa]
022065  7C49               jl 0x220b0
022067  7F3D               jg 0x220a6
022069  3BC3               cmp ax,bx
02206b  7C34               jl 0x220a1
02206d  7F3C               jg 0x220ab
02206f  8B4406             mov ax,[si+0x6]
022072  3B4506             cmp ax,[di+0x6]
022075  7528               jnz 0x2209f
022077  B503               mov ch,0x3
022079  222ED700           and ch,[0xd7]
02207d  743E               jz 0x220bd
02207f  8B4404             mov ax,[si+0x4]
022082  3B4504             cmp ax,[di+0x4]
022085  7518               jnz 0x2209f
022087  8B4402             mov ax,[si+0x2]
02208a  3B4502             cmp ax,[di+0x2]
02208d  7510               jnz 0x2209f
02208f  80FD02             cmp ch,0x2
022092  744B               jz 0x220df
022094  8B04               mov ax,[si]
022096  3B05               cmp ax,[di]
022098  7505               jnz 0x2209f
02209a  B80040             mov ax,0x4000
02209d  EB14               jmp short 0x20b3
02209f  770A               ja 0x220ab
0220a1  80F900             cmp cl,0x0
0220a4  750A               jnz 0x220b0
0220a6  B80001             mov ax,0x100
0220a9  EB08               jmp short 0x20b3
0220ab  80F900             cmp cl,0x0
0220ae  75F6               jnz 0x220a6
0220b0  B80000             mov ax,0x0
0220b3  8826D500           mov [0xd5],ah
0220b7  5F                 pop di
0220b8  5E                 pop si
0220b9  5D                 pop bp
0220ba  C20400             ret 0x4
0220bd  8B1C               mov bx,[si]
0220bf  2B1D               sub bx,[di]
0220c1  8B5C02             mov bx,[si+0x2]
0220c4  1B5D02             sbb bx,[di+0x2]
0220c7  8B5C04             mov bx,[si+0x4]
0220ca  1B5D04             sbb bx,[di+0x4]
0220cd  7709               ja 0x220d8
0220cf  F7DB               neg bx
0220d1  83E380             and bx,byte -0x80
0220d4  74C4               jz 0x2209a
0220d6  EBC9               jmp short 0x20a1
0220d8  83E380             and bx,byte -0x80
0220db  74BD               jz 0x2209a
0220dd  EBCC               jmp short 0x20ab
0220df  8B1C               mov bx,[si]
0220e1  2B1D               sub bx,[di]
0220e3  7709               ja 0x220ee
0220e5  F7DB               neg bx
0220e7  80E7FC             and bh,0xfc
0220ea  74AE               jz 0x2209a
0220ec  EBB3               jmp short 0x20a1
0220ee  80E7FC             and bh,0xfc
0220f1  74A7               jz 0x2209a
0220f3  EBB6               jmp short 0x20ab
0220f5  B80040             mov ax,0x4000
0220f8  817C0801C0         cmp word [si+0x8],0xc001
0220fd  7E13               jng 0x22112
0220ff  817C080140         cmp word [si+0x8],0x4001
022104  7D11               jnl 0x22117
022106  B80001             mov ax,0x100
022109  807C0A01           cmp byte [si+0xa],0x1
02210d  7403               jz 0x22112
02210f  B80000             mov ax,0x0
022112  8826D500           mov [0xd5],ah
022116  C3                 ret
022117  8B5406             mov dx,[si+0x6]
02211a  81E2FF7F           and dx,0x7fff
02211e  0B14               or dx,[si]
022120  0B5402             or dx,[si+0x2]
022123  0B5404             or dx,[si+0x4]
022126  74DE               jz 0x22106
022128  B501               mov ch,0x1
02212a  E8D00B             call 0x22cfd
02212d  B80045             mov ax,0x4500
022130  EBE0               jmp short 0x2112
022132  B80040             mov ax,0x4000
022135  817C0801C0         cmp word [si+0x8],0xc001
02213a  7E13               jng 0x2214f
02213c  817C080140         cmp word [si+0x8],0x4001
022141  7D11               jnl 0x22154
022143  B80004             mov ax,0x400
022146  807C0A01           cmp byte [si+0xa],0x1
02214a  7503               jnz 0x2214f
02214c  0D0002             or ax,0x200
02214f  8826D500           mov [0xd5],ah
022153  C3                 ret
022154  B80005             mov ax,0x500
022157  8B5406             mov dx,[si+0x6]
02215a  81E2FF7F           and dx,0x7fff
02215e  0B14               or dx,[si]
022160  0B5402             or dx,[si+0x2]
022163  0B5404             or dx,[si+0x4]
022166  74DE               jz 0x22146
022168  B80001             mov ax,0x100
02216b  EBD9               jmp short 0x2146
02216d  55                 push bp
02216e  56                 push si
02216f  57                 push di
022170  8B2ED800           mov bp,[0xd8]
022174  8B4600             mov ax,[bp+0x0]
022177  8B5E02             mov bx,[bp+0x2]
02217a  8B4E04             mov cx,[bp+0x4]
02217d  8B5606             mov dx,[bp+0x6]
022180  2BFF               sub di,di
022182  8B7608             mov si,[bp+0x8]
022185  81FE01C0           cmp si,0xc001
022189  7421               jz 0x221ac
02218b  83FEF0             cmp si,byte -0x10
02218e  7F0D               jg 0x2219d
022190  8BF8               mov di,ax
022192  8BC3               mov ax,bx
022194  8BD9               mov bx,cx
022196  8BCA               mov cx,dx
022198  2BD2               sub dx,dx
02219a  83C610             add si,byte +0x10
02219d  46                 inc si
02219e  7F0C               jg 0x221ac
0221a0  D1EA               shr dx,1
0221a2  D1D9               rcr cx,1
0221a4  D1DB               rcr bx,1
0221a6  D1D8               rcr ax,1
0221a8  D1DF               rcr di,1
0221aa  EBF1               jmp short 0x219d
0221ac  D1E7               shl di,1
0221ae  BF0000             mov di,0x0
0221b1  13C7               adc ax,di
0221b3  13DF               adc bx,di
0221b5  13CF               adc cx,di
0221b7  13D7               adc dx,di
0221b9  894600             mov [bp+0x0],ax
0221bc  895E02             mov [bp+0x2],bx
0221bf  894E04             mov [bp+0x4],cx
0221c2  895606             mov [bp+0x6],dx
0221c5  8BDF               mov bx,di
0221c7  8BCF               mov cx,di
0221c9  8BF7               mov si,di
0221cb  F6460380           test byte [bp+0x3],0x80
0221cf  740A               jz 0x221db
0221d1  8B5E00             mov bx,[bp+0x0]
0221d4  8B4E02             mov cx,[bp+0x2]
0221d7  D1E3               shl bx,1
0221d9  D1D1               rcl cx,1
0221db  8B4600             mov ax,[bp+0x0]
0221de  F76604             mul word [bp+0x4]
0221e1  03D8               add bx,ax
0221e3  13CA               adc cx,dx
0221e5  13F7               adc si,di
0221e7  03D8               add bx,ax
0221e9  13CA               adc cx,dx
0221eb  13F7               adc si,di
0221ed  8BD9               mov bx,cx
0221ef  8BCE               mov cx,si
0221f1  2BF6               sub si,si
0221f3  8B4602             mov ax,[bp+0x2]
0221f6  F76604             mul word [bp+0x4]
0221f9  03D8               add bx,ax
0221fb  13CA               adc cx,dx
0221fd  13F7               adc si,di
0221ff  03D8               add bx,ax
022201  13CA               adc cx,dx
022203  13F7               adc si,di
022205  8B4600             mov ax,[bp+0x0]
022208  F76606             mul word [bp+0x6]
02220b  03D8               add bx,ax
02220d  13CA               adc cx,dx
02220f  13F7               adc si,di
022211  03D8               add bx,ax
022213  13CA               adc cx,dx
022215  13F7               adc si,di
022217  D1E3               shl bx,1
022219  13CF               adc cx,di
02221b  13F7               adc si,di
02221d  8BD9               mov bx,cx
02221f  8BCE               mov cx,si
022221  2BF6               sub si,si
022223  8B4604             mov ax,[bp+0x4]
022226  F7E0               mul ax
022228  03D8               add bx,ax
02222a  13CA               adc cx,dx
02222c  13F7               adc si,di
02222e  8B4606             mov ax,[bp+0x6]
022231  F76602             mul word [bp+0x2]
022234  03D8               add bx,ax
022236  13CA               adc cx,dx
022238  13F7               adc si,di
02223a  03D8               add bx,ax
02223c  13CA               adc cx,dx
02223e  13F7               adc si,di
022240  8B4606             mov ax,[bp+0x6]
022243  F76604             mul word [bp+0x4]
022246  03C8               add cx,ax
022248  13F2               adc si,dx
02224a  13FF               adc di,di
02224c  03C8               add cx,ax
02224e  13F2               adc si,dx
022250  83D700             adc di,byte +0x0
022253  8B4606             mov ax,[bp+0x6]
022256  F7E0               mul ax
022258  03F0               add si,ax
02225a  13FA               adc di,dx
02225c  895E00             mov [bp+0x0],bx
02225f  894E02             mov [bp+0x2],cx
022262  897604             mov [bp+0x4],si
022265  897E06             mov [bp+0x6],di
022268  C6460A00           mov byte [bp+0xa],0x0
02226c  C746080000         mov word [bp+0x8],0x0
022271  5F                 pop di
022272  5E                 pop si
022273  5D                 pop bp
022274  C3                 ret
022275  55                 push bp
022276  8BEC               mov bp,sp
022278  56                 push si
022279  57                 push di
02227a  1E                 push ds
02227b  06                 push es
02227c  B00C               mov al,0xc
02227e  F66606             mul byte [bp+0x6]
022281  2D0C00             sub ax,0xc
022284  96                 xchg ax,si
022285  037604             add si,[bp+0x4]
022288  E853ED             call 0x20fde
02228b  8BFE               mov di,si
02228d  FE4E06             dec byte [bp+0x6]
022290  7E7E               jng 0x22310
022292  57                 push di
022293  8B3ED800           mov di,[0xd8]
022297  8A4516             mov al,[di+0x16]
02229a  30450A             xor [di+0xa],al
02229d  E88CF8             call 0x21b2c
0222a0  8905               mov [di],ax
0222a2  895D02             mov [di+0x2],bx
0222a5  894D04             mov [di+0x4],cx
0222a8  895506             mov [di+0x6],dx
0222ab  5F                 pop di
0222ac  83EF0C             sub di,byte +0xc
0222af  55                 push bp
0222b0  8B2ED800           mov bp,[0xd8]
0222b4  2E8B1D             mov bx,[cs:di]
0222b7  2E8B4D02           mov cx,[cs:di+0x2]
0222bb  2E8B5504           mov dx,[cs:di+0x4]
0222bf  2E8B7506           mov si,[cs:di+0x6]
0222c3  2E8A450A           mov al,[cs:di+0xa]
0222c7  3A460A             cmp al,[bp+0xa]
0222ca  7434               jz 0x22300
0222cc  2B5E00             sub bx,[bp+0x0]
0222cf  1B4E02             sbb cx,[bp+0x2]
0222d2  1B5604             sbb dx,[bp+0x4]
0222d5  1B7606             sbb si,[bp+0x6]
0222d8  7314               jnc 0x222ee
0222da  F7D6               not si
0222dc  F7D2               not dx
0222de  F7D1               not cx
0222e0  F7DB               neg bx
0222e2  F5                 cmc
0222e3  83D100             adc cx,byte +0x0
0222e6  83D200             adc dx,byte +0x0
0222e9  83D600             adc si,byte +0x0
0222ec  3401               xor al,0x1
0222ee  895E00             mov [bp+0x0],bx
0222f1  894E02             mov [bp+0x2],cx
0222f4  895604             mov [bp+0x4],dx
0222f7  897606             mov [bp+0x6],si
0222fa  88460A             mov [bp+0xa],al
0222fd  5D                 pop bp
0222fe  EB8D               jmp short 0x228d
022300  015E00             add [bp+0x0],bx
022303  114E02             adc [bp+0x2],cx
022306  115604             adc [bp+0x4],dx
022309  117606             adc [bp+0x6],si
02230c  5D                 pop bp
02230d  E97DFF             jmp 0x2228d
022310  8B36D800           mov si,[0xd8]
022314  FC                 cld
022315  AD                 lodsw
022316  93                 xchg ax,bx
022317  AD                 lodsw
022318  91                 xchg ax,cx
022319  AD                 lodsw
02231a  92                 xchg ax,dx
02231b  AD                 lodsw
02231c  97                 xchg ax,di
02231d  AD                 lodsw
02231e  AD                 lodsw
02231f  8936D800           mov [0xd8],si
022323  87F7               xchg si,di
022325  2BFF               sub di,di
022327  3C01               cmp al,0x1
022329  7511               jnz 0x2233c
02232b  F7D6               not si
02232d  F7D2               not dx
02232f  F7D1               not cx
022331  F7DB               neg bx
022333  F5                 cmc
022334  13CF               adc cx,di
022336  13D7               adc dx,di
022338  13F7               adc si,di
02233a  EB12               jmp short 0x234e
02233c  F9                 stc
02233d  D1DE               rcr si,1
02233f  D1DA               rcr dx,1
022341  D1D9               rcr cx,1
022343  D1DB               rcr bx,1
022345  13DF               adc bx,di
022347  13CF               adc cx,di
022349  13D7               adc dx,di
02234b  13F7               adc si,di
02234d  47                 inc di
02234e  A1D800             mov ax,[0xd8]
022351  97                 xchg ax,di
022352  93                 xchg ax,bx
022353  AB                 stosw
022354  91                 xchg ax,cx
022355  AB                 stosw
022356  92                 xchg ax,dx
022357  AB                 stosw
022358  96                 xchg ax,si
022359  AB                 stosw
02235a  93                 xchg ax,bx
02235b  AB                 stosw
02235c  B80000             mov ax,0x0
02235f  AB                 stosw
022360  07                 pop es
022361  1F                 pop ds
022362  5F                 pop di
022363  5E                 pop si
022364  5D                 pop bp
022365  C20400             ret 0x4
022368  0800               or [bx+si],al
02236a  0000               add [bx+si],al
02236c  0000               add [bx+si],al
02236e  0000               add [bx+si],al
022370  0000               add [bx+si],al
022372  0000               add [bx+si],al
022374  0000               add [bx+si],al
022376  B6AA               mov dh,0xaa
022378  AA                 stosb
022379  AA                 stosb
02237a  AA                 stosb
02237b  AA                 stosb
02237c  AA                 stosb
02237d  2A00               sub al,[bx+si]
02237f  0001               add [bx+di],al
022381  0003               add [bp+di],al
022383  2422               and al,0x22
022385  2222               and ah,[bp+si]
022387  2222               and ah,[bp+si]
022389  0200               add al,[bx+si]
02238b  0000               add [bx+si],al
02238d  00B3E400           add [bp+di+0xe4],dh
022391  0DD000             or ax,0xd0
022394  0D0000             or ax,0x0
022397  0001               add [bx+di],al
022399  006E08             add [bp+0x8],ch
02239c  4B                 dec bx
02239d  C7                 db 0xc7
02239e  3B2E0000           cmp bp,[0x0]
0223a2  0000               add [bx+si],al
0223a4  0000               add [bx+si],al
0223a6  C6401699           mov byte [bx+si+0x16],0x99
0223aa  6B0000             imul ax,[bx+si],byte +0x0
0223ad  0000               add [bx+si],al
0223af  0001               add [bx+di],al
0223b1  000C               add [si],cl
0223b3  45                 inc bp
0223b4  92                 xchg ax,dx
0223b5  B000               mov al,0x0
0223b7  0000               add [bx+si],al
0223b9  0000               add [bx+si],al
0223bb  0000               add [bx+si],al
0223bd  00D5               add ch,dl
0223bf  45                 inc bp
0223c0  D6                 salc
0223c1  0000               add [bx+si],al
0223c3  0000               add [bx+si],al
0223c5  0000               add [bx+si],al
0223c7  0001               add [bx+di],al
0223c9  0008               add [bx+si],cl
0223cb  0000               add [bx+si],al
0223cd  0000               add [bx+si],al
0223cf  0000               add [bx+si],al
0223d1  0000               add [bx+si],al
0223d3  0000               add [bx+si],al
0223d5  0000               add [bx+si],al
0223d7  0088FFFF           add [bx+si-0x1],cl
0223db  FF                 db 0xff
0223dc  FF                 db 0xff
0223dd  FF                 db 0xff
0223de  FF                 db 0xff
0223df  7F00               jg 0x223e1
0223e1  0001               add [bx+di],al
0223e3  00A69AAA           add [bp-0x5566],ah
0223e7  AA                 stosb
0223e8  AA                 stosb
0223e9  AA                 stosb
0223ea  AA                 stosb
0223eb  0A00               or al,[bx+si]
0223ed  0000               add [bx+si],al
0223ef  007FE6             add [bx-0x1a],bh
0223f2  045B               add al,0x5b
0223f4  B005               mov al,0x5
0223f6  5B                 pop bx
0223f7  0000               add [bx+si],al
0223f9  0001               add [bx+di],al
0223fb  00EF               add bh,ch
0223fd  269B011A           wait add [es:bp+si],bx
022401  A00100             mov al,[0x1]
022404  0000               add [bx+si],al
022406  0000               add [bx+si],al
022408  1DCEDC             sbb ax,0xdcce
02240b  93                 xchg ax,bx
02240c  9F                 lahf
02240d  0400               add al,0x0
02240f  0000               add [bx+si],al
022411  0001               add [bx+di],al
022413  000F               add [bx],cl
022415  B14B               mov cl,0x4b
022417  F7                 db 0xf7
022418  0800               or [bx+si],al
02241a  0000               add [bx+si],al
02241c  0000               add [bx+si],al
02241e  0000               add [bx+si],al
022420  03D8               add bx,ax
022422  7B0C               jpo 0x22430
022424  0000               add [bx+si],al
022426  0000               add [bx+si],al
022428  0000               add [bx+si],al
02242a  0100               add [bx+si],ax
02242c  E895EB             call 0x20fc4
02242f  E83BFD             call 0x2216d
022432  2EFF366814         push word [cs:0x1468]
022437  B86A14             mov ax,0x146a
02243a  50                 push ax
02243b  E837FE             call 0x22275
02243e  FF36D800           push word [0xd8]
022442  56                 push si
022443  56                 push si
022444  E8FCF5             call 0x21a43
022447  8306D8000C         add word [0xd8],byte +0xc
02244c  C3                 ret
02244d  E81DFD             call 0x2216d
022450  2EFF36CA14         push word [cs:0x14ca]
022455  B8CC14             mov ax,0x14cc
022458  50                 push ax
022459  E819FE             call 0x22275
02245c  C3                 ret
02245d  E864EB             call 0x20fc4
022460  E80AFD             call 0x2216d
022463  E8A9EB             call 0x2100f
022466  E8C9FF             call 0x22432
022469  E8E4FF             call 0x22450
02246c  C3                 ret
02246d  35C268             xor ax,0x68c2
022470  21A2DA0F           and [bp+si+0xfda],sp
022474  C9                 leave
022475  0100               add [bx+si],ax
022477  0000               add [bx+si],al
022479  0800               or [bx+si],al
02247b  0000               add [bx+si],al
02247d  0000               add [bx+si],al
02247f  0000               add [bx+si],al
022481  0000               add [bx+si],al
022483  0000               add [bx+si],al
022485  0000               add [bx+si],al
022487  57                 push di
022488  55                 push bp
022489  55                 push bp
02248a  55                 push bp
02248b  55                 push bp
02248c  55                 push bp
02248d  55                 push bp
02248e  0100               add [bx+si],ax
022490  0001               add [bx+di],al
022492  00BE3233           add [bp+0x3332],bh
022496  3333               xor si,[bp+di]
022498  3303               xor ax,[bp+di]
02249a  0000               add [bx+si],al
02249c  0000               add [bx+si],al
02249e  007D1E             add [di+0x1e],bh
0224a1  49                 dec cx
0224a2  92                 xchg ax,dx
0224a3  2409               and al,0x9
0224a5  0000               add [bx+si],al
0224a7  0000               add [bx+si],al
0224a9  0100               add [bx+si],ax
0224ab  BCFEC6             mov sp,0xc6fe
0224ae  711C               jno 0x224cc
0224b0  0000               add [bx+si],al
0224b2  0000               add [bx+si],al
0224b4  0000               add [bx+si],al
0224b6  005CFF             add [si-0x1],bl
0224b9  16                 push ss
0224ba  5D                 pop bp
0224bb  0000               add [bx+si],al
0224bd  0000               add [bx+si],al
0224bf  0000               add [bx+si],al
0224c1  0100               add [bx+si],ax
0224c3  D8BB3A01           fdivr dword [bp+di+0x13a]
0224c7  0000               add [bx+si],al
0224c9  0000               add [bx+si],al
0224cb  0000               add [bx+si],al
0224cd  0000               add [bx+si],al
0224cf  0A0C               or cl,[si]
0224d1  0400               add al,0x0
0224d3  0000               add [bx+si],al
0224d5  0000               add [bx+si],al
0224d7  0000               add [bx+si],al
0224d9  0100               add [bx+si],ax
0224db  0000               add [bx+si],al
0224dd  0000               add [bx+si],al
0224df  0000               add [bx+si],al
0224e1  00E7               add bh,ah
0224e3  FD                 std
0224e4  FF00               inc word [bx+si]
0224e6  00BDA4D6           add [di-0x295c],bh
0224ea  7BEE               jpo 0x224da
0224ec  645C               fs pop sp
0224ee  B3FF               mov bl,0xff
0224f0  FF00               inc word [bx+si]
0224f2  00B58547           add [di+0x4785],dh
0224f6  FC                 cld
0224f7  7430               jz 0x22529
0224f9  11A10000           adc [bx+di+0x0],sp
0224fd  0000               add [bx+si],al
0224ff  0000               add [bx+si],al
022501  0000               add [bx+si],al
022503  0000               add [bx+si],al
022505  00800100           add [bx+si+0x1],al
022509  0000               add [bx+si],al
02250b  9C                 pushf
02250c  FA                 cli
02250d  64B0B2             fs mov al,0xb2
022510  1D07E6             sbb ax,0xe607
022513  FE                 db 0xfe
022514  FF00               inc word [bx+si]
022516  009CFA64           add [si+0x64fa],bl
02251a  B0B2               mov al,0xb2
02251c  1D07E6             sbb ax,0xe607
02251f  FF                 db 0xff
022520  FF00               inc word [bx+si]
022522  00F5               add ch,dh
022524  BB4B04             mov bx,0x44b
022527  46                 inc si
022528  56                 push si
022529  85AC0000           test [si+0x0],bp
02252d  0000               add [bx+si],al
02252f  E66E               out 0x6e,al
022531  D91F               fstp dword [bx]
022533  BD09FA             mov bp,0xfa09
022536  E9FEFF             jmp 0x22537
022539  0000               add [bx+si],al
02253b  8D7B35             lea di,[bp+di+0x35]
02253e  BD5B84             mov bp,0x845b
022541  DD                 db 0xdd
022542  F6FF               idiv bh
022544  FF00               inc word [bx+si]
022546  007FD5             add [bx-0x2b],bh
022549  3502DB             xor ax,0xdb02
02254c  8073CC00           xor byte [bp+di-0x34],0x0
022550  0000               add [bx+si],al
022552  00558B             add [di-0x75],dl
022555  EC                 in al,dx
022556  8D66FE             lea sp,[bp-0x2]
022559  56                 push si
02255a  57                 push di
02255b  56                 push si
02255c  57                 push di
02255d  56                 push si
02255e  E8B2F6             call 0x21c13
022561  C746FE0000         mov word [bp-0x2],0x0
022566  BFDB15             mov di,0x15db
022569  837EFE03           cmp word [bp-0x2],byte +0x3
02256d  7321               jnc 0x22590
02256f  87F7               xchg si,di
022571  E86AEA             call 0x20fde
022574  87FE               xchg di,si
022576  56                 push si
022577  FF36D800           push word [0xd8]
02257b  E8B7FA             call 0x22035
02257e  8306D8000C         add word [0xd8],byte +0xc
022583  3D0000             cmp ax,0x0
022586  7508               jnz 0x22590
022588  FF46FE             inc word [bp-0x2]
02258b  83C70C             add di,byte +0xc
02258e  EBD9               jmp short 0x2569
022590  837EFE00           cmp word [bp-0x2],byte +0x0
022594  7505               jnz 0x2259b
022596  E86D00             call 0x22606
022599  EB65               jmp short 0x2600
02259b  8B5EFE             mov bx,[bp-0x2]
02259e  4B                 dec bx
02259f  2E8A9F0200         mov bl,[cs:bx+0x2]
0225a4  895EFE             mov [bp-0x2],bx
0225a7  81C32F16           add bx,0x162f
0225ab  8BFB               mov di,bx
0225ad  87F7               xchg si,di
0225af  E82CEA             call 0x20fde
0225b2  87FE               xchg di,si
0225b4  56                 push si
0225b5  8B3ED800           mov di,[0xd8]
0225b9  57                 push di
0225ba  8D45F4             lea ax,[di-0xc]
0225bd  A3D800             mov [0xd8],ax
0225c0  50                 push ax
0225c1  E8B6F2             call 0x2187a
0225c4  56                 push si
0225c5  57                 push di
0225c6  56                 push si
0225c7  E879F4             call 0x21a43
0225ca  E851E9             call 0x20f1e
0225cd  57                 push di
0225ce  56                 push si
0225cf  56                 push si
0225d0  E8ABF2             call 0x2187e
0225d3  FF36D800           push word [0xd8]
0225d7  56                 push si
0225d8  56                 push si
0225d9  E837F6             call 0x21c13
0225dc  8306D80018         add word [0xd8],byte +0x18
0225e1  E82200             call 0x22606
0225e4  8B7EFE             mov di,[bp-0x2]
0225e7  81C70B16           add di,0x160b
0225eb  87F7               xchg si,di
0225ed  E8EEE9             call 0x20fde
0225f0  87FE               xchg di,si
0225f2  FF36D800           push word [0xd8]
0225f6  56                 push si
0225f7  56                 push si
0225f8  E883F2             call 0x2187e
0225fb  8306D8000C         add word [0xd8],byte +0xc
022600  5F                 pop di
022601  5E                 pop si
022602  8BE5               mov sp,bp
022604  5D                 pop bp
022605  C3                 ret
022606  56                 push si
022607  57                 push di
022608  E8B9E9             call 0x20fc4
02260b  837C08E0           cmp word [si+0x8],byte -0x20
02260f  7F07               jg 0x22618
022611  8BFE               mov di,si
022613  E8E6E9             call 0x20ffc
022616  EB22               jmp short 0x263a
022618  8B3ED800           mov di,[0xd8]
02261c  83450803           add word [di+0x8],byte +0x3
022620  E84AFB             call 0x2216d
022623  2EFF367915         push word [cs:0x1579]
022628  B87B15             mov ax,0x157b
02262b  50                 push ax
02262c  E846FC             call 0x22275
02262f  57                 push di
022630  56                 push si
022631  56                 push si
022632  E80EF4             call 0x21a43
022635  8306D8000C         add word [0xd8],byte +0xc
02263a  5F                 pop di
02263b  5E                 pop si
02263c  C3                 ret
02263d  0D0000             or ax,0x0
022640  0000               add [bx+si],al
022642  0000               add [bx+si],al
022644  0000               add [bx+si],al
022646  0000               add [bx+si],al
022648  0000               add [bx+si],al
02264a  0003               add [bp+di],al
02264c  0000               add [bx+si],al
02264e  0000               add [bx+si],al
022650  0000               add [bx+si],al
022652  40                 inc ax
022653  0000               add [bx+si],al
022655  0000               add [bx+si],al
022657  A9AAAA             test ax,0xaaaa
02265a  AA                 stosb
02265b  AA                 stosb
02265c  AA                 stosb
02265d  AA                 stosb
02265e  0A00               or al,[bx+si]
022660  0000               add [bx+si],al
022662  007855             add [bx+si+0x55],bh
022665  55                 push bp
022666  55                 push bp
022667  55                 push bp
022668  55                 push bp
022669  55                 push bp
02266a  0100               add [bx+si],ax
02266c  0000               add [bx+si],al
02266e  00262322           add [0x2223],ah
022672  2222               and ah,[bp+si]
022674  2222               and ah,[bp+si]
022676  0000               add [bx+si],al
022678  0000               add [bx+si],al
02267a  001C               add [si],bl
02267c  2BD8               sub bx,ax
02267e  82                 db 0x82
02267f  2DD802             sub ax,0x2d8
022682  0000               add [bx+si],al
022684  0000               add [bx+si],al
022686  00FC               add ah,bh
022688  F9                 stc
022689  334003             xor ax,[bx+si+0x3]
02268c  3400               xor al,0x0
02268e  0000               add [bx+si],al
022690  0000               add [bx+si],al
022692  0014               add [si],dl
022694  52                 push dx
022695  0334               add si,[si]
022697  40                 inc ax
022698  0300               add ax,[bx+si]
02269a  0000               add [bx+si],al
02269c  0000               add [bx+si],al
02269e  001E6CC7           add [0xc76c],bl
0226a2  3B2E0000           cmp bp,[0x0]
0226a6  0000               add [bx+si],al
0226a8  0000               add [bx+si],al
0226aa  004CB0             add [si-0x50],cl
0226ad  C9                 leave
0226ae  4F                 dec di
0226af  0200               add al,[bx+si]
0226b1  0000               add [bx+si],al
0226b3  0000               add [bx+si],al
0226b5  0000               add [bx+si],al
0226b7  91                 xchg ax,cx
0226b8  0E                 push cs
0226b9  E61A               out 0x1a,al
0226bb  0000               add [bx+si],al
0226bd  0000               add [bx+si],al
0226bf  0000               add [bx+si],al
0226c1  0000               add [bx+si],al
0226c3  51                 push cx
0226c4  761F               jna 0x226e5
0226c6  0100               add [bx+si],ax
0226c8  0000               add [bx+si],al
0226ca  0000               add [bx+si],al
0226cc  0000               add [bx+si],al
0226ce  00C5               add ch,al
0226d0  2C0B               sub al,0xb
0226d2  0000               add [bx+si],al
0226d4  0000               add [bx+si],al
0226d6  0000               add [bx+si],al
0226d8  0000               add [bx+si],al
0226da  005556             add [di+0x56],dl
0226dd  57                 push di
0226de  8B2ED800           mov bp,[0xd8]
0226e2  8D7EF4             lea di,[bp-0xc]
0226e5  893ED800           mov [0xd8],di
0226e9  E887E8             call 0x20f73
0226ec  57                 push di
0226ed  56                 push si
0226ee  56                 push si
0226ef  E851F3             call 0x21a43
0226f2  892ED800           mov [0xd8],bp
0226f6  8B7C08             mov di,[si+0x8]
0226f9  83FFE0             cmp di,byte -0x20
0226fc  7E57               jng 0x22755
0226fe  8B04               mov ax,[si]
022700  8B5C02             mov bx,[si+0x2]
022703  8B4C04             mov cx,[si+0x4]
022706  8B5406             mov dx,[si+0x6]
022709  47                 inc di
02270a  7D17               jnl 0x22723
02270c  D1EA               shr dx,1
02270e  D1D9               rcr cx,1
022710  D1DB               rcr bx,1
022712  D1D8               rcr ax,1
022714  47                 inc di
022715  7CF5               jl 0x2270c
022717  150000             adc ax,0x0
02271a  83D300             adc bx,byte +0x0
02271d  83D100             adc cx,byte +0x0
022720  83D200             adc dx,byte +0x0
022723  832ED8000C         sub word [0xd8],byte +0xc
022728  FC                 cld
022729  8B3ED800           mov di,[0xd8]
02272d  AB                 stosw
02272e  93                 xchg ax,bx
02272f  AB                 stosw
022730  91                 xchg ax,cx
022731  AB                 stosw
022732  92                 xchg ax,dx
022733  AB                 stosw
022734  2BC0               sub ax,ax
022736  AB                 stosw
022737  AB                 stosw
022738  83EF0C             sub di,byte +0xc
02273b  2EFF363D17         push word [cs:0x173d]
022740  B83F17             mov ax,0x173f
022743  50                 push ax
022744  E82EFB             call 0x22275
022747  A1D800             mov ax,[0xd8]
02274a  50                 push ax
02274b  56                 push si
02274c  56                 push si
02274d  E8F3F2             call 0x21a43
022750  8306D8000C         add word [0xd8],byte +0xc
022755  5F                 pop di
022756  5E                 pop si
022757  5D                 pop bp
022758  C3                 ret
022759  BBF017             mov bx,0x17f0
02275c  5C                 pop sp
02275d  293B               sub [bp+di],di
02275f  AA                 stosb
022760  B80100             mov ax,0x1
022763  0000               add [bx+si],al
022765  0900               or [bx+si],ax
022767  0000               add [bx+si],al
022769  0000               add [bx+si],al
02276b  0000               add [bx+si],al
02276d  0000               add [bx+si],al
02276f  0000               add [bx+si],al
022771  0000               add [bx+si],al
022773  685555             push word 0x5555
022776  55                 push bp
022777  55                 push bp
022778  55                 push bp
022779  55                 push bp
02277a  050000             add ax,0x0
02277d  0000               add [bx+si],al
02277f  BA3433             mov dx,0x3334
022782  3333               xor si,[bp+di]
022784  3333               xor si,[bp+di]
022786  0000               add [bx+si],al
022788  0000               add [bx+si],al
02278a  00A7C348           add [bx+0x48c3],ah
02278e  92                 xchg ax,dx
02278f  2449               and al,0x49
022791  0200               add al,[bx+si]
022793  0000               add [bx+si],al
022795  0000               add [bx+si],al
022797  4D                 dec bp
022798  5D                 pop bp
022799  22C7               and al,bh
02279b  711C               jno 0x227b9
02279d  0000               add [bx+si],al
02279f  0000               add [bx+si],al
0227a1  0000               add [bx+si],al
0227a3  2456               and al,0x56
0227a5  EB5C               jmp short 0x2803
0227a7  7401               jz 0x227aa
0227a9  0000               add [bx+si],al
0227ab  0000               add [bx+si],al
0227ad  0000               add [bx+si],al
0227af  39ADECB1           cmp [di-0x4e14],bp
0227b3  1300               adc ax,[bx+si]
0227b5  0000               add [bx+si],al
0227b7  0000               add [bx+si],al
0227b9  0000               add [bx+si],al
0227bb  FD                 std
0227bc  D6                 salc
0227bd  800F01             or byte [bx],0x1
0227c0  0000               add [bx+si],al
0227c2  0000               add [bx+si],al
0227c4  0000               add [bx+si],al
0227c6  00B57AE4           add [di-0x1b86],dh
0227ca  1000               adc [bx+si],al
0227cc  0000               add [bx+si],al
0227ce  0000               add [bx+si],al
0227d0  0000               add [bx+si],al
0227d2  00558B             add [di-0x75],dl
0227d5  EC                 in al,dx
0227d6  FF7508             push word [di+0x8]
0227d9  56                 push si
0227da  57                 push di
0227db  8B05               mov ax,[di]
0227dd  8B5D02             mov bx,[di+0x2]
0227e0  8B4D04             mov cx,[di+0x4]
0227e3  8B5506             mov dx,[di+0x6]
0227e6  81FA05B5           cmp dx,0xb505
0227ea  7710               ja 0x227fc
0227ec  D1E0               shl ax,1
0227ee  D1D3               rcl bx,1
0227f0  D1D1               rcl cx,1
0227f2  D1D2               rcl dx,1
0227f4  BE0000             mov si,0x0
0227f7  FF4EFE             dec word [bp-0x2]
0227fa  EB15               jmp short 0x2811
0227fc  F7D2               not dx
0227fe  F7D1               not cx
022800  F7D3               not bx
022802  F7D8               neg ax
022804  F5                 cmc
022805  83D300             adc bx,byte +0x0
022808  83D100             adc cx,byte +0x0
02280b  83D200             adc dx,byte +0x0
02280e  BE0100             mov si,0x1
022811  2BFF               sub di,di
022813  0BD2               or dx,dx
022815  7519               jnz 0x22830
022817  93                 xchg ax,bx
022818  91                 xchg ax,cx
022819  92                 xchg ax,dx
02281a  83EF10             sub di,byte +0x10
02281d  83FFC0             cmp di,byte -0x40
022820  7FF1               jg 0x22813
022822  832ED8000C         sub word [0xd8],byte +0xc
022827  8B3ED800           mov di,[0xd8]
02282b  E856E7             call 0x20f84
02282e  EB2D               jmp short 0x285d
022830  780B               js 0x2283d
022832  4F                 dec di
022833  D1E0               shl ax,1
022835  D1D3               rcl bx,1
022837  D1D1               rcl cx,1
022839  13D2               adc dx,dx
02283b  79F5               jns 0x22832
02283d  56                 push si
02283e  57                 push di
02283f  52                 push dx
022840  51                 push cx
022841  53                 push bx
022842  50                 push ax
022843  8BF4               mov si,sp
022845  E87B00             call 0x228c3
022848  BE5918             mov si,0x1859
02284b  E890E7             call 0x20fde
02284e  8B36D800           mov si,[0xd8]
022852  8BC4               mov ax,sp
022854  56                 push si
022855  50                 push ax
022856  56                 push si
022857  E8E9F1             call 0x21a43
02285a  83C40C             add sp,byte +0xc
02285d  8D76FE             lea si,[bp-0x2]
022860  832ED8000C         sub word [0xd8],byte +0xc
022865  8B3ED800           mov di,[0xd8]
022869  E8D7E7             call 0x21043
02286c  8D750C             lea si,[di+0xc]
02286f  56                 push si
022870  57                 push di
022871  57                 push di
022872  E809F0             call 0x2187e
022875  57                 push di
022876  FF76FC             push word [bp-0x4]
022879  FF76FC             push word [bp-0x4]
02287c  E8C4F1             call 0x21a43
02287f  8306D80018         add word [0xd8],byte +0x18
022884  5F                 pop di
022885  5E                 pop si
022886  8BE5               mov sp,bp
022888  5D                 pop bp
022889  C3                 ret
02288a  55                 push bp
02288b  8BEC               mov bp,sp
02288d  56                 push si
02288e  57                 push di
02288f  8BF7               mov si,di
022891  E830E7             call 0x20fc4
022894  8B36D800           mov si,[0xd8]
022898  E82800             call 0x228c3
02289b  BE5918             mov si,0x1859
02289e  E83DE7             call 0x20fde
0228a1  8B36D800           mov si,[0xd8]
0228a5  56                 push si
0228a6  8D740C             lea si,[si+0xc]
0228a9  56                 push si
0228aa  56                 push si
0228ab  E895F1             call 0x21a43
0228ae  56                 push si
0228af  FF76FE             push word [bp-0x2]
0228b2  FF76FE             push word [bp-0x2]
0228b5  E88BF1             call 0x21a43
0228b8  8306D80018         add word [0xd8],byte +0x18
0228bd  5F                 pop di
0228be  5E                 pop si
0228bf  8BE5               mov sp,bp
0228c1  5D                 pop bp
0228c2  C3                 ret
0228c3  55                 push bp
0228c4  8BEC               mov bp,sp
0228c6  56                 push si
0228c7  57                 push di
0228c8  837C08C0           cmp word [si+0x8],byte -0x40
0228cc  7E46               jng 0x22914
0228ce  832ED8000C         sub word [0xd8],byte +0xc
0228d3  8B3ED800           mov di,[0xd8]
0228d7  E844E6             call 0x20f1e
0228da  FF4508             inc word [di+0x8]
0228dd  56                 push si
0228de  57                 push di
0228df  57                 push di
0228e0  E89BEF             call 0x2187e
0228e3  56                 push si
0228e4  57                 push di
0228e5  57                 push di
0228e6  E82AF3             call 0x21c13
0228e9  E823E7             call 0x2100f
0228ec  8B1ED800           mov bx,[0xd8]
0228f0  83470802           add word [bx+0x8],byte +0x2
0228f4  E876F8             call 0x2216d
0228f7  2EFF366518         push word [cs:0x1865]
0228fc  B86718             mov ax,0x1867
0228ff  50                 push ax
022900  E872F9             call 0x22275
022903  FF36D800           push word [0xd8]
022907  57                 push di
022908  56                 push si
022909  E837F1             call 0x21a43
02290c  FF4408             inc word [si+0x8]
02290f  8306D80018         add word [0xd8],byte +0x18
022914  5F                 pop di
022915  5E                 pop si
022916  8BE5               mov sp,bp
022918  5D                 pop bp
022919  C3                 ret
02291a  B100               mov cl,0x0
02291c  EB06               jmp short 0x2924
02291e  B102               mov cl,0x2
022920  EB02               jmp short 0x2924
022922  B104               mov cl,0x4
022924  8EC7               mov es,di
022926  8BEC               mov bp,sp
022928  8B3ED800           mov di,[0xd8]
02292c  8A6D0A             mov ch,[di+0xa]
02292f  51                 push cx
022930  50                 push ax
022931  837D08E0           cmp word [di+0x8],byte -0x20
022935  7F0B               jg 0x22942
022937  80F902             cmp cl,0x2
02293a  7503               jnz 0x2293f
02293c  E8DFE5             call 0x20f1e
02293f  E9BA00             jmp 0x229fc
022942  837D0840           cmp word [di+0x8],byte +0x40
022946  7E0B               jng 0x22953
022948  E860E6             call 0x20fab
02294b  C745062100         mov word [di+0x6],0x21
022950  E9A900             jmp 0x229fc
022953  C6450A00           mov byte [di+0xa],0x0
022957  8D75F4             lea si,[di-0xc]
02295a  8936D800           mov [0xd8],si
02295e  87FE               xchg di,si
022960  E8EEE5             call 0x20f51
022963  87FE               xchg di,si
022965  836C0802           sub word [si+0x8],byte +0x2
022969  E8C1F5             call 0x21f2d
02296c  2407               and al,0x7
02296e  8846FC             mov [bp-0x4],al
022971  8A5EFE             mov bl,[bp-0x2]
022974  80FB04             cmp bl,0x4
022977  743B               jz 0x229b4
022979  025EFC             add bl,[bp-0x4]
02297c  80E307             and bl,0x7
02297f  885EFC             mov [bp-0x4],bl
022982  D1EB               shr bx,1
022984  7311               jnc 0x22997
022986  87FE               xchg di,si
022988  E8C6E5             call 0x20f51
02298b  87FE               xchg di,si
02298d  836C0802           sub word [si+0x8],byte +0x2
022991  56                 push si
022992  57                 push di
022993  57                 push di
022994  E8E3EE             call 0x2187a
022997  893ED800           mov [0xd8],di
02299b  8BF7               mov si,di
02299d  F646FC03           test byte [bp-0x4],0x3
0229a1  7A05               jpe 0x229a8
0229a3  E8A7FA             call 0x2244d
0229a6  EB03               jmp short 0x29ab
0229a8  E881FA             call 0x2242c
0229ab  8A5EFC             mov bl,[bp-0x4]
0229ae  D0EB               shr bl,1
0229b0  D0EB               shr bl,1
0229b2  EB3C               jmp short 0x29f0
0229b4  F646FC01           test byte [bp-0x4],0x1
0229b8  7411               jz 0x229cb
0229ba  87F7               xchg si,di
0229bc  E892E5             call 0x20f51
0229bf  87F7               xchg si,di
0229c1  836C0802           sub word [si+0x8],byte +0x2
0229c5  56                 push si
0229c6  57                 push di
0229c7  57                 push di
0229c8  E8AFEE             call 0x2187a
0229cb  893ED800           mov [0xd8],di
0229cf  8BF7               mov si,di
0229d1  E889FA             call 0x2245d
0229d4  8D7CF4             lea di,[si-0xc]
0229d7  8BC6               mov ax,si
0229d9  F646FC03           test byte [bp-0x4],0x3
0229dd  7A02               jpe 0x229e1
0229df  87F7               xchg si,di
0229e1  97                 xchg ax,di
0229e2  56                 push si
0229e3  50                 push ax
0229e4  57                 push di
0229e5  E82BF2             call 0x21c13
0229e8  8A5EFC             mov bl,[bp-0x4]
0229eb  D0EB               shr bl,1
0229ed  80E301             and bl,0x1
0229f0  807EFE02           cmp byte [bp-0x2],0x2
0229f4  7403               jz 0x229f9
0229f6  325EFF             xor bl,[bp-0x1]
0229f9  885D0A             mov [di+0xa],bl
0229fc  893ED800           mov [0xd8],di
022a00  8BE5               mov sp,bp
022a02  C3                 ret
022a03  8EC7               mov es,di
022a05  8B36D800           mov si,[0xd8]
022a09  8D7CF4             lea di,[si-0xc]
022a0c  893ED800           mov [0xd8],di
022a10  E80BE5             call 0x20f1e
022a13  8B4408             mov ax,[si+0x8]
022a16  3D0140             cmp ax,0x4001
022a19  7D38               jnl 0x22a53
022a1b  3D01C0             cmp ax,0xc001
022a1e  7E2E               jng 0x22a4e
022a20  B100               mov cl,0x0
022a22  8BDE               mov bx,si
022a24  48                 dec ax
022a25  7C07               jl 0x22a2e
022a27  E8FFE5             call 0x21029
022a2a  8BDF               mov bx,di
022a2c  B101               mov cl,0x1
022a2e  B500               mov ch,0x0
022a30  866F0A             xchg ch,[bx+0xa]
022a33  51                 push cx
022a34  E81CFB             call 0x22553
022a37  59                 pop cx
022a38  80F901             cmp cl,0x1
022a3b  750E               jnz 0x22a4b
022a3d  51                 push cx
022a3e  E810E5             call 0x20f51
022a41  FF4D08             dec word [di+0x8]
022a44  57                 push di
022a45  56                 push si
022a46  56                 push si
022a47  E830EE             call 0x2187a
022a4a  59                 pop cx
022a4b  886C0A             mov [si+0xa],ch
022a4e  8936D800           mov [0xd8],si
022a52  C3                 ret
022a53  8BFE               mov di,si
022a55  FF740A             push word [si+0xa]
022a58  E8F6E4             call 0x20f51
022a5b  8F440A             pop word [si+0xa]
022a5e  FF4C08             dec word [si+0x8]
022a61  EBEB               jmp short 0x2a4e
022a63  8EC7               mov es,di
022a65  8B36D800           mov si,[0xd8]
022a69  8D7CF4             lea di,[si-0xc]
022a6c  893ED800           mov [0xd8],di
022a70  E800E5             call 0x20f73
022a73  EB22               jmp short 0x2a97
022a75  8EC7               mov es,di
022a77  8B36D800           mov si,[0xd8]
022a7b  8D7CF4             lea di,[si-0xc]
022a7e  893ED800           mov [0xd8],di
022a82  E899E4             call 0x20f1e
022a85  EB10               jmp short 0x2a97
022a87  8EC7               mov es,di
022a89  8B36D800           mov si,[0xd8]
022a8d  8D7CF4             lea di,[si-0xc]
022a90  893ED800           mov [0xd8],di
022a94  E8CBE4             call 0x20f62
022a97  E88FE5             call 0x21029
022a9a  807D0A00           cmp byte [di+0xa],0x0
022a9e  7519               jnz 0x22ab9
022aa0  8B4508             mov ax,[di+0x8]
022aa3  3D01C0             cmp ax,0xc001
022aa6  7E0D               jng 0x22ab5
022aa8  3D0140             cmp ax,0x4001
022aab  7D0C               jnl 0x22ab9
022aad  E823FD             call 0x227d3
022ab0  8936D800           mov [0xd8],si
022ab4  C3                 ret
022ab5  B504               mov ch,0x4
022ab7  EB02               jmp short 0x2abb
022ab9  B501               mov ch,0x1
022abb  E83F02             call 0x22cfd
022abe  B80140             mov ax,0x4001
022ac1  8BFE               mov di,si
022ac3  B100               mov cl,0x0
022ac5  E8D1E4             call 0x20f99
022ac8  EBE6               jmp short 0x2ab0
022aca  B84000             mov ax,0x40
022acd  EB0E               jmp short 0x2add
022acf  8EC7               mov es,di
022ad1  8B36D800           mov si,[0xd8]
022ad5  8D7CF4             lea di,[si-0xc]
022ad8  EB1C               jmp short 0x2af6
022ada  B82F00             mov ax,0x2f
022add  8EC7               mov es,di
022adf  8B36D800           mov si,[0xd8]
022ae3  8D7CF4             lea di,[si-0xc]
022ae6  893ED800           mov [0xd8],di
022aea  FFD0               call ax
022aec  56                 push si
022aed  57                 push di
022aee  56                 push si
022aef  E851EF             call 0x21a43
022af2  8936D800           mov [0xd8],si
022af6  8BEC               mov bp,sp
022af8  B80000             mov ax,0x0
022afb  50                 push ax
022afc  8B4408             mov ax,[si+0x8]
022aff  3D0C00             cmp ax,0xc
022b02  7F4E               jg 0x22b52
022b04  3DC0FF             cmp ax,0xffc0
022b07  7E5A               jng 0x22b63
022b09  E803E5             call 0x2100f
022b0c  FF4508             inc word [di+0x8]
022b0f  FF36D600           push word [0xd6]
022b13  8026D700F3         and byte [0xd7],0xf3
022b18  800ED70004         or byte [0xd7],0x4
022b1d  8BF7               mov si,di
022b1f  E82CE9             call 0x2144e
022b22  8F06D600           pop word [0xd6]
022b26  50                 push ax
022b27  8BFC               mov di,sp
022b29  E84CE5             call 0x21078
022b2c  FF4C08             dec word [si+0x8]
022b2f  8D7C0C             lea di,[si+0xc]
022b32  57                 push di
022b33  56                 push si
022b34  57                 push di
022b35  E842ED             call 0x2187a
022b38  58                 pop ax
022b39  D1F8               sar ax,1
022b3b  732D               jnc 0x22b6a
022b3d  C7048564           mov word [si],0x6485
022b41  C74402DEF9         mov word [si+0x2],0xf9de
022b46  C7440433F3         mov word [si+0x4],0xf333
022b4b  C7440604B5         mov word [si+0x6],0xb504
022b50  EB2B               jmp short 0x2b7d
022b52  8BFE               mov di,si
022b54  B508               mov ch,0x8
022b56  E8A401             call 0x22cfd
022b59  B80140             mov ax,0x4001
022b5c  B100               mov cl,0x0
022b5e  E838E4             call 0x20f99
022b61  EB40               jmp short 0x2ba3
022b63  8BFE               mov di,si
022b65  E8B6E3             call 0x20f1e
022b68  EB39               jmp short 0x2ba3
022b6a  C7040000           mov word [si],0x0
022b6e  C744020000         mov word [si+0x2],0x0
022b73  C744040000         mov word [si+0x4],0x0
022b78  C744060080         mov word [si+0x6],0x8000
022b7d  40                 inc ax
022b7e  894408             mov [si+0x8],ax
022b81  C6440A00           mov byte [si+0xa],0x0
022b85  8BFE               mov di,si
022b87  8D750C             lea si,[di+0xc]
022b8a  E84EFB             call 0x226db
022b8d  56                 push si
022b8e  57                 push di
022b8f  56                 push si
022b90  E8B0EE             call 0x21a43
022b93  56                 push si
022b94  57                 push di
022b95  56                 push si
022b96  E8E5EC             call 0x2187e
022b99  807EFE01           cmp byte [bp-0x2],0x1
022b9d  7504               jnz 0x22ba3
022b9f  80740A01           xor byte [si+0xa],0x1
022ba3  8936D800           mov [0xd8],si
022ba7  8BE5               mov sp,bp
022ba9  C3                 ret
022baa  8EC7               mov es,di
022bac  8D7E18             lea di,[bp+0x18]
022baf  B500               mov ch,0x0
022bb1  8BE9               mov bp,cx
022bb3  B00A               mov al,0xa
022bb5  F6E1               mul cl
022bb7  03F8               add di,ax
022bb9  BEC000             mov si,0xc0
022bbc  83EE0C             sub si,byte +0xc
022bbf  83EF0A             sub di,byte +0xa
022bc2  E8CBEB             call 0x21790
022bc5  4D                 dec bp
022bc6  7FF4               jg 0x22bbc
022bc8  8BCE               mov cx,si
022bca  2B0ED800           sub cx,[0xd8]
022bce  83EE02             sub si,byte +0x2
022bd1  BFBE00             mov di,0xbe
022bd4  FD                 std
022bd5  D1E9               shr cx,1
022bd7  7402               jz 0x22bdb
022bd9  F3A5               rep movsw
022bdb  47                 inc di
022bdc  47                 inc di
022bdd  893ED800           mov [0xd8],di
022be1  C3                 ret
022be2  8EC7               mov es,di
022be4  B500               mov ch,0x0
022be6  8BE9               mov bp,cx
022be8  8AD9               mov bl,cl
022bea  B700               mov bh,0x0
022bec  2E8A9F0200         mov bl,[cs:bx+0x2]
022bf1  8B36D800           mov si,[0xd8]
022bf5  8BFE               mov di,si
022bf7  2BFB               sub di,bx
022bf9  893ED800           mov [0xd8],di
022bfd  B9C000             mov cx,0xc0
022c00  2BCE               sub cx,si
022c02  7405               jz 0x22c09
022c04  FC                 cld
022c05  D1E9               shr cx,1
022c07  F3A5               rep movsw
022c09  8D7618             lea si,[bp+0x18]
022c0c  E8A8EB             call 0x217b7
022c0f  83C70C             add di,byte +0xc
022c12  83C60A             add si,byte +0xa
022c15  4D                 dec bp
022c16  7FF4               jg 0x22c0c
022c18  C3                 ret
022c19  8B1ED800           mov bx,[0xd8]
022c1d  53                 push bx
022c1e  8D770C             lea si,[bx+0xc]
022c21  56                 push si
022c22  83C60C             add si,byte +0xc
022c25  EB14               jmp short 0x2c3b
022c27  8B1ED800           mov bx,[0xd8]
022c2b  53                 push bx
022c2c  8D770C             lea si,[bx+0xc]
022c2f  56                 push si
022c30  EB09               jmp short 0x2c3b
022c32  8B36D800           mov si,[0xd8]
022c36  56                 push si
022c37  8D5C0C             lea bx,[si+0xc]
022c3a  53                 push bx
022c3b  8EC7               mov es,di
022c3d  E8F5F3             call 0x22035
022c40  8936D800           mov [0xd8],si
022c44  886616             mov [bp+0x16],ah
022c47  C3                 ret
022c48  8026D700FC         and byte [0xd7],0xfc
022c4d  EB05               jmp short 0x2c54
022c4f  8026D700FE         and byte [0xd7],0xfe
022c54  8EC7               mov es,di
022c56  8B1ED800           mov bx,[0xd8]
022c5a  53                 push bx
022c5b  8D770C             lea si,[bx+0xc]
022c5e  56                 push si
022c5f  E8D3F3             call 0x22035
022c62  800ED70003         or byte [0xd7],0x3
022c67  83C60C             add si,byte +0xc
022c6a  8936D800           mov [0xd8],si
022c6e  886616             mov [bp+0x16],ah
022c71  C3                 ret
022c72  8EC7               mov es,di
022c74  8B36D800           mov si,[0xd8]
022c78  E87AF4             call 0x220f5
022c7b  886616             mov [bp+0x16],ah
022c7e  C3                 ret
022c7f  8EC7               mov es,di
022c81  8B36D800           mov si,[0xd8]
022c85  E8AAF4             call 0x22132
022c88  89460E             mov [bp+0xe],ax
022c8b  C3                 ret
022c8c  AA                 stosb
022c8d  1CE2               sbb al,0xe2
022c8f  1C48               sbb al,0x48
022c91  1D4F1D             sbb ax,0x1d4f
022c94  191D               sbb [di],bx
022c96  27                 daa
022c97  1D721D             sbb ax,0x1d72
022c9a  7F1D               jg 0x22cb9
022c9c  1A1A               sbb bl,[bp+si]
022c9e  1E                 push ds
022c9f  1A22               sbb ah,[bp+si]
022ca1  1A03               sbb al,[bp+di]
022ca3  1B631B             sbb sp,[bp+di+0x1b]
022ca6  751B               jnz 0x22cc3
022ca8  871B               xchg bx,[bp+di]
022caa  CA1BCF             retf 0xcf1b
022cad  1BDA               sbb bx,dx
022caf  1BFB               sbb di,bx
022cb1  FC                 cld
022cb2  52                 push dx
022cb3  50                 push ax
022cb4  53                 push bx
022cb5  55                 push bp
022cb6  56                 push si
022cb7  57                 push di
022cb8  06                 push es
022cb9  51                 push cx
022cba  1E                 push ds
022cbb  8BEC               mov bp,sp
022cbd  36892EDE00         mov [ss:0xde],bp
022cc2  C57612             lds si,[bp+0x12]
022cc5  AD                 lodsw
022cc6  897612             mov [bp+0x12],si
022cc9  8CD7               mov di,ss
022ccb  8EDF               mov ds,di
022ccd  8ACC               mov cl,ah
022ccf  98                 cbw
022cd0  93                 xchg ax,bx
022cd1  80FBDC             cmp bl,0xdc
022cd4  721D               jc 0x22cf3
022cd6  2EFF97B01D         call [cs:bx+0x1db0]
022cdb  36813ED800C000     cmp word [ss:0xd8],0xc0
022ce2  7716               ja 0x22cfa
022ce4  368B26DE00         mov sp,[ss:0xde]
022ce9  1F                 pop ds
022cea  59                 pop cx
022ceb  07                 pop es
022cec  5F                 pop di
022ced  5E                 pop si
022cee  5D                 pop bp
022cef  5B                 pop bx
022cf0  58                 pop ax
022cf1  5A                 pop dx
022cf2  CF                 iret
022cf3  B501               mov ch,0x1
022cf5  E80500             call 0x22cfd
022cf8  EBEA               jmp short 0x2ce4
022cfa  CC                 int3
022cfb  EBE7               jmp short 0x2ce4
022cfd  50                 push ax
022cfe  51                 push cx
022cff  1E                 push ds
022d00  16                 push ss
022d01  1F                 pop ds
022d02  A0D400             mov al,[0xd4]
022d05  8A0ED600           mov cl,[0xd6]
022d09  80E13F             and cl,0x3f
022d0c  80F13F             xor cl,0x3f
022d0f  0AC5               or al,ch
022d11  8AE0               mov ah,al
022d13  22E1               and ah,cl
022d15  32E0               xor ah,al
022d17  F6C408             test ah,0x8
022d1a  7402               jz 0x22d1e
022d1c  0C20               or al,0x20
022d1e  84C1               test cl,al
022d20  740F               jz 0x22d31
022d22  0C80               or al,0x80
022d24  A2D400             mov [0xd4],al
022d27  22C1               and al,cl
022d29  3C20               cmp al,0x20
022d2b  750D               jnz 0x22d3a
022d2d  1F                 pop ds
022d2e  59                 pop cx
022d2f  58                 pop ax
022d30  C3                 ret
022d31  247F               and al,0x7f
022d33  A2D400             mov [0xd4],al
022d36  1F                 pop ds
022d37  59                 pop cx
022d38  58                 pop ax
022d39  C3                 ret
022d3a  B80235             mov ax,0x3502
022d3d  CD21               int 0x21
022d3f  36891ED000         mov [ss:0xd0],bx
022d44  368C06D200         mov [ss:0xd2],es
022d49  368B26DE00         mov sp,[ss:0xde]
022d4e  1F                 pop ds
022d4f  59                 pop cx
022d50  07                 pop es
022d51  5F                 pop di
022d52  5E                 pop si
022d53  5D                 pop bp
022d54  5B                 pop bx
022d55  58                 pop ax
022d56  5A                 pop dx
022d57  36FF2ED000         jmp far [ss:0xd0]
022d5c  53                 push bx
022d5d  51                 push cx
022d5e  52                 push dx
022d5f  B104               mov cl,0x4
022d61  B50A               mov ch,0xa
022d63  268B1C             mov bx,[es:si]
022d66  8AC7               mov al,bh
022d68  D2E8               shr al,cl
022d6a  F6E5               mul ch
022d6c  B20F               mov dl,0xf
022d6e  22D7               and dl,bh
022d70  02C2               add al,dl
022d72  F6E5               mul ch
022d74  BAF000             mov dx,0xf0
022d77  22D3               and dl,bl
022d79  D3EA               shr dx,cl
022d7b  03C2               add ax,dx
022d7d  B90A00             mov cx,0xa
022d80  F7E1               mul cx
022d82  83E30F             and bx,byte +0xf
022d85  03C3               add ax,bx
022d87  5A                 pop dx
022d88  59                 pop cx
022d89  5B                 pop bx
022d8a  C3                 ret
022d8b  55                 push bp
022d8c  8BEC               mov bp,sp
022d8e  56                 push si
022d8f  57                 push di
022d90  268A4409           mov al,[es:si+0x9]
022d94  258000             and ax,0x80
022d97  D0C0               rol al,1
022d99  89450A             mov [di+0xa],ax
022d9c  B104               mov cl,0x4
022d9e  268A4408           mov al,[es:si+0x8]
022da2  D3E0               shl ax,cl
022da4  D2E8               shr al,cl
022da6  D50A               aad
022da8  BF1027             mov di,0x2710
022dab  F7E7               mul di
022dad  93                 xchg ax,bx
022dae  8D7406             lea si,[si+0x6]
022db1  E8A8FF             call 0x22d5c
022db4  03C3               add ax,bx
022db6  12D6               adc dl,dh
022db8  8BDA               mov bx,dx
022dba  F7E7               mul di
022dbc  93                 xchg ax,bx
022dbd  8BCA               mov cx,dx
022dbf  F7E7               mul di
022dc1  03C8               add cx,ax
022dc3  12D6               adc dl,dh
022dc5  83EE02             sub si,byte +0x2
022dc8  E891FF             call 0x22d5c
022dcb  03C3               add ax,bx
022dcd  83D100             adc cx,byte +0x0
022dd0  12D6               adc dl,dh
022dd2  56                 push si
022dd3  8BDA               mov bx,dx
022dd5  F7E7               mul di
022dd7  91                 xchg ax,cx
022dd8  8BF2               mov si,dx
022dda  F7E7               mul di
022ddc  93                 xchg ax,bx
022ddd  87FA               xchg di,dx
022ddf  F7E2               mul dx
022de1  03DE               add bx,si
022de3  13F8               adc di,ax
022de5  5E                 pop si
022de6  83EE02             sub si,byte +0x2
022de9  E870FF             call 0x22d5c
022dec  03C1               add ax,cx
022dee  13DA               adc bx,dx
022df0  13FA               adc di,dx
022df2  BE1027             mov si,0x2710
022df5  F7E6               mul si
022df7  93                 xchg ax,bx
022df8  8BCA               mov cx,dx
022dfa  F7E6               mul si
022dfc  96                 xchg ax,si
022dfd  87FA               xchg di,dx
022dff  F7E2               mul dx
022e01  03CE               add cx,si
022e03  13F8               adc di,ax
022e05  83D200             adc dx,byte +0x0
022e08  8B76FE             mov si,[bp-0x2]
022e0b  E84EFF             call 0x22d5c
022e0e  03D8               add bx,ax
022e10  83D100             adc cx,byte +0x0
022e13  83D700             adc di,byte +0x0
022e16  83D200             adc dx,byte +0x0
022e19  B84000             mov ax,0x40
022e1c  0BD2               or dx,dx
022e1e  750D               jnz 0x22e2d
022e20  2D1000             sub ax,0x10
022e23  742C               jz 0x22e51
022e25  87D7               xchg dx,di
022e27  87F9               xchg di,cx
022e29  87CB               xchg cx,bx
022e2b  EBEF               jmp short 0x2e1c
022e2d  780B               js 0x22e3a
022e2f  48                 dec ax
022e30  D1E3               shl bx,1
022e32  D1D1               rcl cx,1
022e34  D1D7               rcl di,1
022e36  13D2               adc dx,dx
022e38  79F5               jns 0x22e2f
022e3a  8B76FC             mov si,[bp-0x4]
022e3d  891C               mov [si],bx
022e3f  894C02             mov [si+0x2],cx
022e42  897C04             mov [si+0x4],di
022e45  895406             mov [si+0x6],dx
022e48  894408             mov [si+0x8],ax
022e4b  5F                 pop di
022e4c  5E                 pop si
022e4d  8BE5               mov sp,bp
022e4f  5D                 pop bp
022e50  C3                 ret
022e51  B801C0             mov ax,0xc001
022e54  EBE4               jmp short 0x2e3a
022e56  50                 push ax
022e57  51                 push cx
022e58  B064               mov al,0x64
022e5a  B104               mov cl,0x4
022e5c  92                 xchg ax,dx
022e5d  F6F2               div dl
022e5f  8AD4               mov dl,ah
022e61  D40A               aam
022e63  D2E4               shl ah,cl
022e65  0AE0               or ah,al
022e67  92                 xchg ax,dx
022e68  D40A               aam
022e6a  D2E4               shl ah,cl
022e6c  0AC4               or al,ah
022e6e  8AE6               mov ah,dh
022e70  AB                 stosw
022e71  59                 pop cx
022e72  58                 pop ax
022e73  C3                 ret
022e74  55                 push bp
022e75  8BEC               mov bp,sp
022e77  56                 push si
022e78  57                 push di
022e79  FC                 cld
022e7a  8B4408             mov ax,[si+0x8]
022e7d  8B1C               mov bx,[si]
022e7f  8B4C02             mov cx,[si+0x2]
022e82  8B5406             mov dx,[si+0x6]
022e85  8B7404             mov si,[si+0x4]
022e88  3D0000             cmp ax,0x0
022e8b  7C38               jl 0x22ec5
022e8d  2D3C00             sub ax,0x3c
022e90  7C1F               jl 0x22eb1
022e92  7F33               jg 0x22ec7
022e94  81FA0BDE           cmp dx,0xde0b
022e98  7217               jc 0x22eb1
022e9a  772B               ja 0x22ec7
022e9c  81FE3A6B           cmp si,0x6b3a
022ea0  720F               jc 0x22eb1
022ea2  7723               ja 0x22ec7
022ea4  81F93F76           cmp cx,0x763f
022ea8  7207               jc 0x22eb1
022eaa  771B               ja 0x22ec7
022eac  83FBF0             cmp bx,byte -0x10
022eaf  7716               ja 0x22ec7
022eb1  B400               mov ah,0x0
022eb3  2C04               sub al,0x4
022eb5  0410               add al,0x10
022eb7  7F10               jg 0x22ec9
022eb9  8AE7               mov ah,bh
022ebb  8BD9               mov bx,cx
022ebd  8BCE               mov cx,si
022ebf  8BF2               mov si,dx
022ec1  2BD2               sub dx,dx
022ec3  EBF0               jmp short 0x2eb5
022ec5  EB67               jmp short 0x2f2e
022ec7  EB6E               jmp short 0x2f37
022ec9  2C10               sub al,0x10
022ecb  7D0E               jnl 0x22edb
022ecd  D1EA               shr dx,1
022ecf  D1DE               rcr si,1
022ed1  D1D9               rcr cx,1
022ed3  D1DB               rcr bx,1
022ed5  D0DC               rcr ah,1
022ed7  FEC0               inc al
022ed9  7CF2               jl 0x22ecd
022edb  02E4               add ah,ah
022edd  83D300             adc bx,byte +0x0
022ee0  83D100             adc cx,byte +0x0
022ee3  83D600             adc si,byte +0x0
022ee6  83D200             adc dx,byte +0x0
022ee9  96                 xchg ax,si
022eea  BE1027             mov si,0x2710
022eed  F7F6               div si
022eef  91                 xchg ax,cx
022ef0  F7F6               div si
022ef2  93                 xchg ax,bx
022ef3  F7F6               div si
022ef5  E85EFF             call 0x22e56
022ef8  2BD2               sub dx,dx
022efa  91                 xchg ax,cx
022efb  F7F6               div si
022efd  93                 xchg ax,bx
022efe  F7F6               div si
022f00  91                 xchg ax,cx
022f01  F7F6               div si
022f03  E850FF             call 0x22e56
022f06  8BD3               mov dx,bx
022f08  91                 xchg ax,cx
022f09  F7F6               div si
022f0b  91                 xchg ax,cx
022f0c  F7F6               div si
022f0e  E845FF             call 0x22e56
022f11  8BD1               mov dx,cx
022f13  F7F6               div si
022f15  E83EFF             call 0x22e56
022f18  D40A               aam
022f1a  B104               mov cl,0x4
022f1c  D2E4               shl ah,cl
022f1e  0AC4               or al,ah
022f20  AA                 stosb
022f21  8B76FE             mov si,[bp-0x2]
022f24  8A440A             mov al,[si+0xa]
022f27  D0C8               ror al,1
022f29  AA                 stosb
022f2a  5F                 pop di
022f2b  5E                 pop si
022f2c  5D                 pop bp
022f2d  C3                 ret
022f2e  B000               mov al,0x0
022f30  B90900             mov cx,0x9
022f33  F3AA               rep stosb
022f35  EBEA               jmp short 0x2f21
022f37  B508               mov ch,0x8
022f39  E8C1FD             call 0x22cfd
022f3c  B099               mov al,0x99
022f3e  EBF0               jmp short 0x2f30
022f40  37                 aaa
022f41  214121             and [bx+di+0x21],ax
022f44  4B                 dec bx
022f45  215521             and [di+0x21],dx
022f48  5F                 pop di
022f49  216621             and [bp+0x21],sp
022f4c  8421               test [bx+di],ah
022f4e  6D                 insw
022f4f  210A               and [bp+si],cx
022f51  257F25             and ax,0x257f
022f54  E525               in ax,0x25
022f56  E725               out 0x25,ax
022f58  D206A502           rol byte [0x2a5],cl
022f5c  D6                 salc
022f5d  07                 pop es
022f5e  43                 inc bx
022f5f  0115               add [di],dx
022f61  221C               and bl,[si]
022f63  22262223           and ah,[0x2322]
022f67  222D               and ch,[di]
022f69  222C               and ch,[si]
022f6b  2235               and dh,[di]
022f6d  2234               and dh,[si]
022f6f  22D2               and dl,dl
022f71  06                 push es
022f72  A5                 movsw
022f73  02D6               add dl,dh
022f75  07                 pop es
022f76  43                 inc bx
022f77  015806             add [bx+si+0x6],bx
022f7a  ED                 in ax,dx
022f7b  0232               add dh,[bp+si]
022f7d  07                 pop es
022f7e  7801               js 0x22f81
022f80  AD                 lodsw
022f81  22A72244           and ah,[bx+0x4422]
022f85  23D1               and dx,cx
022f87  22B622E1           and dh,[bp-0x1ede]
022f8b  22A722C1           and ah,[bx-0x3ede]
022f8f  22F1               and dh,cl
022f91  22A72212           and ah,[bx+0x1222]
022f95  23A8237A           and bp,[bx+si+0x7a23]
022f99  23B5237F           and si,[di+0x7f23]
022f9d  239B23B5           and bx,[bp+di-0x4add]
022fa1  01E8               add ax,bp
022fa3  58                 pop ax
022fa4  FD                 std
022fa5  E96D05             jmp 0x23515
022fa8  7724               ja 0x22fce
022faa  F6C420             test ah,0x20
022fad  75F1               jnz 0x22fa0
022faf  42                 inc dx
022fb0  8AC4               mov al,ah
022fb2  8CDF               mov di,ds
022fb4  24C0               and al,0xc0
022fb6  740E               jz 0x22fc6
022fb8  3C80               cmp al,0x80
022fba  8CD7               mov di,ss
022fbc  7208               jc 0x22fc6
022fbe  8B7E04             mov di,[bp+0x4]
022fc1  7703               ja 0x22fc6
022fc3  8B7E14             mov di,[bp+0x14]
022fc6  26AC               es lodsb
022fc8  86E0               xchg ah,al
022fca  2407               and al,0x7
022fcc  EB32               jmp short 0x3000
022fce  3C09               cmp al,0x9
022fd0  7509               jnz 0x22fdb
022fd2  26C744FD89E4       mov word [es:si-0x3],0xe489
022fd8  E93A05             jmp 0x23515
022fdb  E95CFD             jmp 0x22d3a
022fde  E000               loopne 0x2fe0
022fe0  FB                 sti
022fe1  FC                 cld
022fe2  52                 push dx
022fe3  50                 push ax
022fe4  53                 push bx
022fe5  55                 push bp
022fe6  56                 push si
022fe7  57                 push di
022fe8  06                 push es
022fe9  51                 push cx
022fea  1E                 push ds
022feb  8BEC               mov bp,sp
022fed  36892EDE00         mov [ss:0xde],bp
022ff2  C47612             les si,[bp+0x12]
022ff5  4E                 dec si
022ff6  B200               mov dl,0x0
022ff8  26AD               es lodsw
022ffa  2C34               sub al,0x34
022ffc  3C08               cmp al,0x8
022ffe  73A8               jnc 0x22fa8
023000  BB07C0             mov bx,0xc007
023003  22DC               and bl,ah
023005  22FC               and bh,ah
023007  91                 xchg ax,cx
023008  80FFC0             cmp bh,0xc0
02300b  7367               jnc 0x23074
02300d  80FF40             cmp bh,0x40
023010  7712               ja 0x23024
023012  7414               jz 0x23028
023014  2BC0               sub ax,ax
023016  80FB06             cmp bl,0x6
023019  7510               jnz 0x2302b
02301b  26AD               es lodsw
02301d  897612             mov [bp+0x12],si
023020  8CDE               mov si,ds
023022  EB65               jmp short 0x3089
023024  26AD               es lodsw
023026  EB03               jmp short 0x302b
023028  26AC               es lodsb
02302a  98                 cbw
02302b  897612             mov [bp+0x12],si
02302e  B700               mov bh,0x0
023030  D1E3               shl bx,1
023032  2EFFA74020         jmp [cs:bx+0x2040]
023037  03460C             add ax,[bp+0xc]
02303a  034608             add ax,[bp+0x8]
02303d  8CDE               mov si,ds
02303f  EB48               jmp short 0x3089
023041  03460C             add ax,[bp+0xc]
023044  034606             add ax,[bp+0x6]
023047  8CDE               mov si,ds
023049  EB3E               jmp short 0x3089
02304b  03460A             add ax,[bp+0xa]
02304e  034608             add ax,[bp+0x8]
023051  8CD6               mov si,ss
023053  EB34               jmp short 0x3089
023055  03460A             add ax,[bp+0xa]
023058  034606             add ax,[bp+0x6]
02305b  8CD6               mov si,ss
02305d  EB2A               jmp short 0x3089
02305f  034608             add ax,[bp+0x8]
023062  8CDE               mov si,ds
023064  EB23               jmp short 0x3089
023066  034606             add ax,[bp+0x6]
023069  8CDE               mov si,ds
02306b  EB1C               jmp short 0x3089
02306d  03460C             add ax,[bp+0xc]
023070  8CDE               mov si,ds
023072  EB15               jmp short 0x3089
023074  897612             mov [bp+0x12],si
023077  8CD0               mov ax,ss
023079  8ED8               mov ds,ax
02307b  8EC0               mov es,ax
02307d  F6C101             test cl,0x1
023080  7433               jz 0x230b5
023082  EB17               jmp short 0x309b
023084  03460A             add ax,[bp+0xa]
023087  8CD6               mov si,ss
023089  96                 xchg ax,si
02308a  80FA01             cmp dl,0x1
02308d  7501               jnz 0x23090
02308f  97                 xchg ax,di
023090  8EC0               mov es,ax
023092  8CD0               mov ax,ss
023094  8ED8               mov ds,ax
023096  F6C101             test cl,0x1
023099  741A               jz 0x230b5
02309b  80FDC0             cmp ch,0xc0
02309e  7303               jnc 0x230a3
0230a0  E99900             jmp 0x2313c
0230a3  F6C520             test ch,0x20
0230a6  7503               jnz 0x230ab
0230a8  E93702             jmp 0x232e2
0230ab  BB0600             mov bx,0x6
0230ae  22D9               and bl,cl
0230b0  2EFFA75020         jmp [cs:bx+0x2050]
0230b5  B83800             mov ax,0x38
0230b8  22C5               and al,ch
0230ba  D1E8               shr ax,1
0230bc  D1E8               shr ax,1
0230be  95                 xchg ax,bp
0230bf  80FDC0             cmp ch,0xc0
0230c2  732A               jnc 0x230ee
0230c4  8B3ED800           mov di,[0xd8]
0230c8  83EF0C             sub di,byte +0xc
0230cb  893ED800           mov [0xd8],di
0230cf  BB0600             mov bx,0x6
0230d2  22D9               and bl,cl
0230d4  2EFF975820         call [cs:bx+0x2058]
0230d9  8CD1               mov cx,ss
0230db  8EC1               mov es,cx
0230dd  BE0C00             mov si,0xc
0230e0  8BDF               mov bx,di
0230e2  8D00               lea ax,[bx+si]
0230e4  8BD0               mov dx,ax
0230e6  B91026             mov cx,0x2610
0230e9  2EFFA66020         jmp [cs:bp+0x2060]
0230ee  B700               mov bh,0x0
0230f0  2E8A9F0200         mov bl,[cs:bx+0x2]
0230f5  A1D800             mov ax,[0xd8]
0230f8  03D8               add bx,ax
0230fa  F6C104             test cl,0x4
0230fd  8BD0               mov dx,ax
0230ff  7402               jz 0x23103
023101  8BD3               mov dx,bx
023103  2BF6               sub si,si
023105  F6C102             test cl,0x2
023108  7403               jz 0x2310d
02310a  BE0C00             mov si,0xc
02310d  B91026             mov cx,0x2610
023110  2EFFA66020         jmp [cs:bp+0x2060]
023115  50                 push ax
023116  53                 push bx
023117  52                 push dx
023118  51                 push cx
023119  E962E7             jmp 0x2187e
02311c  50                 push ax
02311d  53                 push bx
02311e  52                 push dx
02311f  51                 push cx
023120  E920E9             jmp 0x21a43
023123  83C60C             add si,byte +0xc
023126  50                 push ax
023127  53                 push bx
023128  51                 push cx
023129  E909EF             jmp 0x22035
02312c  93                 xchg ax,bx
02312d  50                 push ax
02312e  53                 push bx
02312f  52                 push dx
023130  51                 push cx
023131  E946E7             jmp 0x2187a
023134  93                 xchg ax,bx
023135  50                 push ax
023136  53                 push bx
023137  52                 push dx
023138  51                 push cx
023139  E9D7EA             jmp 0x21c13
02313c  BD0600             mov bp,0x6
02313f  23E9               and bp,cx
023141  F6C520             test ch,0x20
023144  7542               jnz 0x23188
023146  F6C510             test ch,0x10
023149  751A               jnz 0x23165
02314b  F6C508             test ch,0x8
02314e  7554               jnz 0x231a4
023150  8B3ED800           mov di,[0xd8]
023154  B8F4FF             mov ax,0xfff4
023157  03F8               add di,ax
023159  A3DA00             mov [0xda],ax
02315c  B80B26             mov ax,0x260b
02315f  50                 push ax
023160  2EFFA67020         jmp [cs:bp+0x2070]
023165  8B3ED800           mov di,[0xd8]
023169  87F7               xchg si,di
02316b  F6C508             test ch,0x8
02316e  7509               jnz 0x23179
023170  B81526             mov ax,0x2615
023173  50                 push ax
023174  2EFFA67820         jmp [cs:bp+0x2078]
023179  C706DA000C00       mov word [0xda],0xc
02317f  B80B26             mov ax,0x260b
023182  50                 push ax
023183  2EFFA67820         jmp [cs:bp+0x2078]
023188  B80800             mov ax,0x8
02318b  22C5               and al,ch
02318d  0BE8               or bp,ax
02318f  B81526             mov ax,0x2615
023192  50                 push ax
023193  F6C510             test ch,0x10
023196  7505               jnz 0x2319d
023198  2EFFA68020         jmp [cs:bp+0x2080]
02319d  87F7               xchg si,di
02319f  2EFFA69020         jmp [cs:bp+0x2090]
0231a4  E96E03             jmp 0x23515
0231a7  B501               mov ch,0x1
0231a9  E851FB             call 0x22cfd
0231ac  C3                 ret
0231ad  B104               mov cl,0x4
0231af  268B4402           mov ax,[es:si+0x2]
0231b3  A3D400             mov [0xd4],ax
0231b6  268B04             mov ax,[es:si]
0231b9  A3D600             mov [0xd6],ax
0231bc  B500               mov ch,0x0
0231be  E93CFB             jmp 0x22cfd
0231c1  8B3ED800           mov di,[0xd8]
0231c5  83EF0C             sub di,byte +0xc
0231c8  E81FE1             call 0x212ea
0231cb  832ED8000C         sub word [0xd8],byte +0xc
0231d0  C3                 ret
0231d1  8B3ED800           mov di,[0xd8]
0231d5  83EF0C             sub di,byte +0xc
0231d8  E8B0FB             call 0x22d8b
0231db  832ED8000C         sub word [0xd8],byte +0xc
0231e0  C3                 ret
0231e1  8B3ED800           mov di,[0xd8]
0231e5  83EF0C             sub di,byte +0xc
0231e8  E8CCE5             call 0x217b7
0231eb  832ED8000C         sub word [0xd8],byte +0xc
0231f0  C3                 ret
0231f1  E88600             call 0x2327a
0231f4  E88800             call 0x2327f
0231f7  B8C000             mov ax,0xc0
0231fa  2B06D800           sub ax,[0xd8]
0231fe  B20C               mov dl,0xc
023200  F6F2               div dl
023202  B9FFFF             mov cx,0xffff
023205  91                 xchg ax,cx
023206  03C9               add cx,cx
023208  D3E8               shr ax,cl
02320a  AB                 stosw
02320b  2BC0               sub ax,ax
02320d  AB                 stosw
02320e  AB                 stosw
02320f  AB                 stosw
023210  AB                 stosw
023211  C3                 ret
023212  E8DCFF             call 0x231f1
023215  8B36D800           mov si,[0xd8]
023219  268B6DF6           mov bp,[es:di-0xa]
02321d  81CD5555           or bp,0x5555
023221  EB0F               jmp short 0x3232
023223  E86AE5             call 0x21790
023226  83C60C             add si,byte +0xc
023229  83C70A             add di,byte +0xa
02322c  D1E5               shl bp,1
02322e  D1E5               shl bp,1
023230  7411               jz 0x23243
023232  79EF               jns 0x23223
023234  EB0B               jmp short 0x3241
023236  2BC0               sub ax,ax
023238  B90500             mov cx,0x5
02323b  F3AB               rep stosw
02323d  D1E5               shl bp,1
02323f  D1E5               shl bp,1
023241  75F3               jnz 0x23236
023243  C3                 ret
023244  BFC000             mov di,0xc0
023247  268B6C04           mov bp,[es:si+0x4]
02324b  83C654             add si,byte +0x54
02324e  81CD5555           or bp,0x5555
023252  D1ED               shr bp,1
023254  D1ED               shr bp,1
023256  730B               jnc 0x23263
023258  83EE0A             sub si,byte +0xa
02325b  0BED               or bp,bp
02325d  75F3               jnz 0x23252
02325f  EB0F               jmp short 0x3270
023261  D1ED               shr bp,1
023263  83EF0C             sub di,byte +0xc
023266  E84EE5             call 0x217b7
023269  83EE0A             sub si,byte +0xa
02326c  D1ED               shr bp,1
02326e  72F1               jc 0x23261
023270  893ED800           mov [0xd8],di
023274  83C6FC             add si,byte -0x4
023277  E933FF             jmp 0x231ad
02327a  A1D600             mov ax,[0xd6]
02327d  AB                 stosw
02327e  C3                 ret
02327f  A1D800             mov ax,[0xd8]
023282  2DC000             sub ax,0xc0
023285  B10C               mov cl,0xc
023287  F6F9               idiv cl
023289  2407               and al,0x7
02328b  B103               mov cl,0x3
02328d  D2E0               shl al,cl
02328f  8B0ED400           mov cx,[0xd4]
023293  80E5C7             and ch,0xc7
023296  0AE8               or ch,al
023298  91                 xchg ax,cx
023299  AB                 stosw
02329a  C3                 ret
02329b  8B36D800           mov si,[0xd8]
02329f  E8BAE0             call 0x2135c
0232a2  8306D8000C         add word [0xd8],byte +0xc
0232a7  C3                 ret
0232a8  8B36D800           mov si,[0xd8]
0232ac  E8C5FB             call 0x22e74
0232af  8306D8000C         add word [0xd8],byte +0xc
0232b4  C3                 ret
0232b5  8B36D800           mov si,[0xd8]
0232b9  E8D4E4             call 0x21790
0232bc  8306D8000C         add word [0xd8],byte +0xc
0232c1  C3                 ret
0232c2  0124               add [si],sp
0232c4  54                 push sp
0232c5  2415               and al,0x15
0232c7  240F               and al,0xf
0232c9  245B               and al,0x5b
0232cb  2454               and al,0x54
0232cd  245B               and al,0x5b
0232cf  245B               and al,0x5b
0232d1  244F               and al,0x4f
0232d3  2454               and al,0x54
0232d5  246C               and al,0x6c
0232d7  2477               and al,0x77
0232d9  2477               and al,0x77
0232db  2454               and al,0x54
0232dd  2477               and al,0x77
0232df  2477               and al,0x77
0232e1  24B7               and al,0xb7
0232e3  002E8A9F           add [0x9f8a],ch
0232e7  0200               add al,[bx+si]
0232e9  8B36D800           mov si,[0xd8]
0232ed  03F3               add si,bx
0232ef  B318               mov bl,0x18
0232f1  22DD               and bl,ch
0232f3  80E106             and cl,0x6
0232f6  0AD9               or bl,cl
0232f8  FC                 cld
0232f9  B90600             mov cx,0x6
0232fc  2EFFA7C223         jmp [cs:bx+0x23c2]
023301  832ED8000C         sub word [0xd8],byte +0xc
023306  8B3ED800           mov di,[0xd8]
02330a  F3A5               rep movsw
02330c  E90602             jmp 0x23515
02330f  BF0C00             mov di,0xc
023312  EB04               jmp short 0x3318
023314  90                 nop
023315  BF0000             mov di,0x0
023318  81FEB400           cmp si,0xb4
02331c  7410               jz 0x2332e
02331e  87FE               xchg di,si
023320  B80140             mov ax,0x4001
023323  B100               mov cl,0x0
023325  E871DC             call 0x20f99
023328  0136D800           add [0xd8],si
02332c  EB55               jmp short 0x3383
02332e  83C70C             add di,byte +0xc
023331  8BD7               mov dx,di
023333  8BCE               mov cx,si
023335  2B0ED800           sub cx,[0xd8]
023339  740E               jz 0x23349
02333b  16                 push ss
02333c  07                 pop es
02333d  83EE02             sub si,byte +0x2
023340  BFBE00             mov di,0xbe
023343  FD                 std
023344  D1E9               shr cx,1
023346  F3A5               rep movsw
023348  FC                 cld
023349  0116D800           add [0xd8],dx
02334d  EB34               jmp short 0x3383
02334f  F6C507             test ch,0x7
023352  742F               jz 0x23383
023354  B501               mov ch,0x1
023356  E8A4F9             call 0x22cfd
023359  EB28               jmp short 0x3383
02335b  8B3ED800           mov di,[0xd8]
02335f  8B05               mov ax,[di]
023361  8704               xchg ax,[si]
023363  AB                 stosw
023364  83C602             add si,byte +0x2
023367  E2F6               loop 0x335f
023369  E9A901             jmp 0x23515
02336c  8BFE               mov di,si
02336e  8B36D800           mov si,[0xd8]
023372  F3A5               rep movsw
023374  E99E01             jmp 0x23515
023377  8BFE               mov di,si
023379  8B36D800           mov si,[0xd8]
02337d  F3A5               rep movsw
02337f  8936D800           mov [0xd8],si
023383  E98F01             jmp 0x23515
023386  0404               add al,0x4
023388  0404               add al,0x4
02338a  0404               add al,0x4
02338c  0404               add al,0x4
02338e  0000               add [bx+si],al
023390  0000               add [bx+si],al
023392  0000               add [bx+si],al
023394  0004               add [si],al
023396  0408               add al,0x8
023398  06                 push es
023399  08060402           or [0x204],al
02339d  000A               add [bp+si],cl
02339f  0804               or [si],al
0233a1  0404               add al,0x4
0233a3  0A04               or al,[si]
0233a5  04E6               add al,0xe6
0233a7  24EB               and al,0xeb
0233a9  24F8               and al,0xf8
0233ab  24F8               and al,0xf8
0233ad  24F5               and al,0xf5
0233af  1132               adc [bp+si],si
0233b1  12F8               adc bh,al
0233b3  24F8               and al,0xf8
0233b5  241E               and al,0x1e
0233b7  002F               add [bx],ch
0233b9  004000             add [bx+si+0x0],al
0233bc  51                 push cx
0233bd  006200             add [bp+si+0x0],ah
0233c0  7300               jnc 0x233c2
0233c2  8400               test [bx+si],al
0233c4  F8                 clc
0233c5  24DB               and al,0xdb
0233c7  17                 pop ss
0233c8  D318               rcr word [bx+si],cl
0233ca  5D                 pop bp
0233cb  155316             adc ax,0x1653
0233ce  F024F8             lock and al,0xf8
0233d1  24F8               and al,0xf8
0233d3  24F8               and al,0xf8
0233d5  242D               and al,0x2d
0233d7  108A1960           adc [bp+si+0x6019],cl
0233db  0FF824             psubb mm4,[si]
0233de  4E                 dec si
0233df  053B02             add ax,0x23b
0233e2  F8                 clc
0233e3  24F8               and al,0xf8
0233e5  2480               and al,0x80
0233e7  740A               jz 0x233f3
0233e9  01C3               add bx,ax
0233eb  C6440A00           mov byte [si+0xa],0x0
0233ef  C3                 ret
0233f0  56                 push si
0233f1  57                 push di
0233f2  E812DD             call 0x21107
0233f5  5F                 pop di
0233f6  5E                 pop si
0233f7  C3                 ret
0233f8  B501               mov ch,0x1
0233fa  E900F9             jmp 0x22cfd
0233fd  C3                 ret
0233fe  1D2554             sbb ax,0x5425
023401  253025             and ax,0x2530
023404  3F                 aas
023405  255C25             and ax,0x255c
023408  6F                 outsw
023409  25BB1F             and ax,0x1fbb
02340c  0022               add [bp+si],ah
02340e  DD                 db 0xdd
02340f  2E8A878624         mov al,[cs:bx+0x2486]
023414  98                 cbw
023415  97                 xchg ax,di
023416  D1E3               shl bx,1
023418  2EFFA5FE24         jmp [cs:di+0x24fe]
02341d  8B3ED800           mov di,[0xd8]
023421  83EF0C             sub di,byte +0xc
023424  2EFF97A624         call [cs:bx+0x24a6]
023429  893ED800           mov [0xd8],di
02342d  E9E500             jmp 0x23515
023430  8B36D800           mov si,[0xd8]
023434  8BFE               mov di,si
023436  B81526             mov ax,0x2615
023439  50                 push ax
02343a  2EFFA7A624         jmp [cs:bx+0x24a6]
02343f  8B36D800           mov si,[0xd8]
023443  8BFE               mov di,si
023445  83EF0C             sub di,byte +0xc
023448  2EFF97A624         call [cs:bx+0x24a6]
02344d  893ED800           mov [0xd8],di
023451  E9C100             jmp 0x23515
023454  8306D8000C         add word [0xd8],byte +0xc
023459  E9B900             jmp 0x23515
02345c  8B3ED800           mov di,[0xd8]
023460  8D750C             lea si,[di+0xc]
023463  2EFF97A624         call [cs:bx+0x24a6]
023468  8936D800           mov [0xd8],si
02346c  E9A600             jmp 0x23515
02346f  8B3ED800           mov di,[0xd8]
023473  8D750C             lea si,[di+0xc]
023476  B81526             mov ax,0x2615
023479  50                 push ax
02347a  2EFFA7A624         jmp [cs:bx+0x24a6]
02347f  80E51F             and ch,0x1f
023482  80FD03             cmp ch,0x3
023485  754A               jnz 0x234d1
023487  BFC000             mov di,0xc0
02348a  893ED800           mov [0xd8],di
02348e  B80140             mov ax,0x4001
023491  B100               mov cl,0x0
023493  E803DB             call 0x20f99
023496  8D750A             lea si,[di+0xa]
023499  83EF02             sub di,byte +0x2
02349c  FD                 std
02349d  83EC60             sub sp,byte +0x60
0234a0  B93000             mov cx,0x30
0234a3  F3A5               rep movsw
0234a5  C706D4000041       mov word [0xd4],0x4100
0234ab  C706D6003F03       mov word [0xd6],0x33f
0234b1  C706DA000000       mov word [0xda],0x0
0234b7  C706D800C000       mov word [0xd8],0xc0
0234bd  C706E000656D       mov word [0xe0],0x6d65
0234c3  C706E2007587       mov word [0xe2],0x8775
0234c9  C706E4000100       mov word [0xe4],0x1
0234cf  EB11               jmp short 0x34e2
0234d1  80FD02             cmp ch,0x2
0234d4  7507               jnz 0x234dd
0234d6  C606D40000         mov byte [0xd4],0x0
0234db  EB05               jmp short 0x34e2
0234dd  B501               mov ch,0x1
0234df  E81BF8             call 0x22cfd
0234e2  EB31               jmp short 0x3515
0234e4  90                 nop
0234e5  EBF6               jmp short 0x34dd
0234e7  F6C51F             test ch,0x1f
0234ea  75F1               jnz 0x234dd
0234ec  A1D800             mov ax,[0xd8]
0234ef  2DC000             sub ax,0xc0
0234f2  B10C               mov cl,0xc
0234f4  F6F9               idiv cl
0234f6  2407               and al,0x7
0234f8  B103               mov cl,0x3
0234fa  D2E0               shl al,cl
0234fc  8B0ED400           mov cx,[0xd4]
023500  80E5C7             and ch,0xc7
023503  0AE8               or ch,al
023505  894E0E             mov [bp+0xe],cx
023508  EB0B               jmp short 0x3515
02350a  90                 nop
02350b  368B36DA00         mov si,[ss:0xda]
023510  360136D800         add [ss:0xd8],si
023515  36813ED800C000     cmp word [ss:0xd8],0xc0
02351c  770F               ja 0x2352d
02351e  368B26DE00         mov sp,[ss:0xde]
023523  1F                 pop ds
023524  59                 pop cx
023525  07                 pop es
023526  5F                 pop di
023527  5E                 pop si
023528  5D                 pop bp
023529  5B                 pop bx
02352a  58                 pop ax
02352b  5A                 pop dx
02352c  CF                 iret
02352d  CC                 int3
02352e  EBEE               jmp short 0x351e
023530  35C268             xor ax,0x68c2
023533  21A2DA0F           and [bp+si+0xfda],sp
023537  C9                 leave
023538  FE                 db 0xfe
023539  3F                 aas
02353a  35C268             xor ax,0x68c2
02353d  21A2DA0F           and [bp+si+0xfda],sp
023541  C9                 leave
023542  FF                 db 0xff
023543  3F                 aas
023544  0042C0             add [bp+si-0x40],al
023547  FF00               inc word [bx+si]
023549  48                 dec ax
02354a  C0FF00             sar bh,byte 0x0
02354d  4A                 dec dx
02354e  C0FF00             sar bh,byte 0x0
023551  0000               add [bx+si],al
023553  3F                 aas
023554  8564DE             test [si-0x22],sp
023557  F9                 stc
023558  33F3               xor si,bx
02355a  04B5               add al,0xb5
02355c  FF                 db 0xff
02355d  3F                 aas
02355e  0000               add [bx+si],al
023560  807FB100           cmp byte [bx-0x4f],0x0
023564  EB06               jmp short 0x356c
023566  B102               mov cl,0x2
023568  EB02               jmp short 0x356c
02356a  B104               mov cl,0x4
02356c  9BD9E5             wait fxam
02356f  55                 push bp
023570  8BEC               mov bp,sp
023572  8D66FE             lea sp,[bp-0x2]
023575  9BDD7EFE           fstsw [bp-0x2]
023579  9B8A66FF           wait mov ah,[bp-0x1]
02357d  9E                 sahf
02357e  720F               jc 0x2358f
023580  752E               jnz 0x235b0
023582  80F902             cmp cl,0x2
023585  7506               jnz 0x2358d
023587  9BDDD8             wait fstp st0
02358a  9BD9E8             wait fld1
02358d  EB1E               jmp short 0x35ad
02358f  740E               jz 0x2359f
023591  7B0C               jpo 0x2359f
023593  9BDDD8             wait fstp st0
023596  9B2ED9061400       wait fld dword [cs:0x14]
02359c  9BD9E4             wait ftst
02359f  EB0C               jmp short 0x35ad
0235a1  9BDED9             wait fcompp
0235a4  9B2ED9061400       wait fld dword [cs:0x14]
0235aa  9BD9E4             wait ftst
0235ad  E9A700             jmp 0x23657
0235b0  9BD9E1             wait fabs
0235b3  9B2EDB2E0000       wait fld tword [cs:0x0]
0235b9  9BD9C9             wait fxch st1
0235bc  9BD9F8             wait fprem
0235bf  B502               mov ch,0x2
0235c1  22EC               and ch,ah
0235c3  D0ED               shr ch,1
0235c5  9BDD7EFE           fstsw [bp-0x2]
0235c9  9B8A66FF           wait mov ah,[bp-0x1]
0235cd  9E                 sahf
0235ce  7AD1               jpe 0x235a1
0235d0  B003               mov al,0x3
0235d2  22C4               and al,ah
0235d4  D0E4               shl ah,1
0235d6  D0E4               shl ah,1
0235d8  D0D0               rcl al,1
0235da  04FC               add al,0xfc
0235dc  D0D0               rcl al,1
0235de  80F902             cmp cl,0x2
0235e1  7504               jnz 0x235e7
0235e3  02C1               add al,cl
0235e5  B500               mov ch,0x0
0235e7  2407               and al,0x7
0235e9  A801               test al,0x1
0235eb  7405               jz 0x235f2
0235ed  9BDEE9             wait fsubp st1
0235f0  EB03               jmp short 0x35f5
0235f2  9BDDD9             wait fstp st1
0235f5  9BD9F2             wait fptan
0235f8  80F904             cmp cl,0x4
0235fb  7429               jz 0x23626
0235fd  A803               test al,0x3
0235ff  7A03               jpe 0x23604
023601  9BD9C9             wait fxch st1
023604  9BD9C1             wait fld st1
023607  9BD8C8             wait fmul st0
02360a  9BD9C9             wait fxch st1
02360d  9BD8C8             wait fmul st0
023610  9BDEC1             wait faddp st1
023613  9BD9FA             wait fsqrt
023616  D0E8               shr al,1
023618  D0E8               shr al,1
02361a  32C5               xor al,ch
02361c  7403               jz 0x23621
02361e  9BD9E0             wait fchs
023621  9BDEF9             wait fdivp st1
023624  EB31               jmp short 0x3657
023626  8AE0               mov ah,al
023628  D0EC               shr ah,1
02362a  80E401             and ah,0x1
02362d  32E5               xor ah,ch
02362f  7403               jz 0x23634
023631  9BD9E0             wait fchs
023634  A803               test al,0x3
023636  7A1C               jpe 0x23654
023638  9BD9C9             wait fxch st1
02363b  9BD9E4             wait ftst
02363e  9BDD7EFE           fstsw [bp-0x2]
023642  9BF646FF40         wait test byte [bp-0x1],0x40
023647  740B               jz 0x23654
023649  9BDED9             wait fcompp
02364c  9B2ED9062E00       wait fld dword [cs:0x2e]
023652  EB03               jmp short 0x3657
023654  9BDEF9             wait fdivp st1
023657  8BE5               mov sp,bp
023659  5D                 pop bp
02365a  C3                 ret
02365b  9BD9E5             wait fxam
02365e  55                 push bp
02365f  8BEC               mov bp,sp
023661  8D66FE             lea sp,[bp-0x2]
023664  9BDD7EFE           fstsw [bp-0x2]
023668  9B8A66FF           wait mov ah,[bp-0x1]
02366c  9E                 sahf
02366d  91                 xchg ax,cx
02366e  7204               jc 0x23674
023670  751C               jnz 0x2368e
023672  EB4C               jmp short 0x36c0
023674  744A               jz 0x236c0
023676  7B48               jpo 0x236c0
023678  9BDDD8             wait fstp st0
02367b  9B2EDB2E0A00       wait fld tword [cs:0xa]
023681  EB35               jmp short 0x36b8
023683  9BDED9             wait fcompp
023686  9B2EDB2E0000       wait fld tword [cs:0x0]
02368c  EB2A               jmp short 0x36b8
02368e  9BD9E1             wait fabs
023691  9BD9E8             wait fld1
023694  9BD8D1             wait fcom st1
023697  9BDD7EFE           fstsw [bp-0x2]
02369b  9B8A66FF           wait mov ah,[bp-0x1]
02369f  9E                 sahf
0236a0  74E1               jz 0x23683
0236a2  7303               jnc 0x236a7
0236a4  9BD9C9             wait fxch st1
0236a7  9BD9F3             wait fpatan
0236aa  730C               jnc 0x236b8
0236ac  9B2EDB2E0A00       wait fld tword [cs:0xa]
0236b2  9BDEE9             wait fsubp st1
0236b5  80F502             xor ch,0x2
0236b8  F6C502             test ch,0x2
0236bb  7403               jz 0x236c0
0236bd  9BD9E0             wait fchs
0236c0  8BE5               mov sp,bp
0236c2  5D                 pop bp
0236c3  C3                 ret
0236c4  9BD9E8             wait fld1
0236c7  EB08               jmp short 0x36d1
0236c9  9BD9EC             wait fldlg2
0236cc  EB03               jmp short 0x36d1
0236ce  9BD9ED             wait fldln2
0236d1  9BD9C9             wait fxch st1
0236d4  55                 push bp
0236d5  8BEC               mov bp,sp
0236d7  9BD9E5             wait fxam
0236da  8D66F6             lea sp,[bp-0xa]
0236dd  9BDD7EF6           fstsw [bp-0xa]
0236e1  9B8A66F7           wait mov ah,[bp-0x9]
0236e5  9E                 sahf
0236e6  720C               jc 0x236f4
0236e8  7405               jz 0x236ef
0236ea  F6C402             test ah,0x2
0236ed  7417               jz 0x23706
0236ef  9BDDD8             wait fstp st0
0236f2  EB04               jmp short 0x36f8
0236f4  740B               jz 0x23701
0236f6  7B09               jpo 0x23701
0236f8  9BDDD8             wait fstp st0
0236fb  9B2ED9061800       wait fld dword [cs:0x18]
023701  9BD9E4             wait ftst
023704  EB24               jmp short 0x372a
023706  9BD9C0             wait fld st0
023709  9BDB7EF6           wait fstp tword [bp-0xa]
02370d  9B817EFEFF3F       wait cmp word [bp-0x2],0x3fff
023713  7512               jnz 0x23727
023715  817EFC0080         cmp word [bp-0x4],0x8000
02371a  750B               jnz 0x23727
02371c  9BD9E8             wait fld1
02371f  9BDEE9             wait fsubp st1
023722  9BD9F9             wait fyl2xp1
023725  EB03               jmp short 0x372a
023727  9BD9F1             wait fyl2x
02372a  8BE5               mov sp,bp
02372c  5D                 pop bp
02372d  C3                 ret
02372e  9BD9EA             wait fldl2e
023731  B101               mov cl,0x1
023733  EB0B               jmp short 0x3740
023735  2BC9               sub cx,cx
023737  EB07               jmp short 0x3740
023739  9BD9E9             wait fldl2t
02373c  B101               mov cl,0x1
02373e  EB00               jmp short 0x3740
023740  E303               jcxz 0x23745
023742  9BD9C9             wait fxch st1
023745  9BD9E5             wait fxam
023748  55                 push bp
023749  8BEC               mov bp,sp
02374b  8D66FA             lea sp,[bp-0x6]
02374e  9BDD7EFA           fstsw [bp-0x6]
023752  E303               jcxz 0x23757
023754  9BD9C9             wait fxch st1
023757  9B8A66FB           wait mov ah,[bp-0x5]
02375b  9E                 sahf
02375c  93                 xchg ax,bx
02375d  7210               jc 0x2376f
02375f  7526               jnz 0x23787
023761  9BDDD8             wait fstp st0
023764  E303               jcxz 0x23769
023766  9BDDD8             wait fstp st0
023769  9BD9E8             wait fld1
02376c  E9A700             jmp 0x23816
02376f  E303               jcxz 0x23774
023771  9BDDD8             wait fstp st0
023774  740B               jz 0x23781
023776  7B09               jpo 0x23781
023778  9BDDD8             wait fstp st0
02377b  9B2ED9061C00       wait fld dword [cs:0x1c]
023781  9BD9E4             wait ftst
023784  E98F00             jmp 0x23816
023787  E303               jcxz 0x2378c
023789  9BDEC9             wait fmulp st1
02378c  9BD9E1             wait fabs
02378f  9B2ED8162000       wait fcom dword [cs:0x20]
023795  9BDD7EFA           fstsw [bp-0x6]
023799  9BF646FB41         wait test byte [bp-0x5],0x41
02379e  740B               jz 0x237ab
0237a0  9BD9F0             wait f2xm1
0237a3  9BD9E8             wait fld1
0237a6  9BDEC1             wait faddp st1
0237a9  EB60               jmp short 0x380b
0237ab  9BD9E8             wait fld1
0237ae  9BD9C1             wait fld st1
0237b1  9BD97EFA           fstcw [bp-0x6]
0237b5  9BD9FD             wait fscale
0237b8  804EFB0F           or byte [bp-0x5],0xf
0237bc  9BD96EFA           wait fldcw [bp-0x6]
0237c0  9BD9FC             wait frndint
0237c3  8066FBF3           and byte [bp-0x5],0xf3
0237c7  9BD96EFA           wait fldcw [bp-0x6]
0237cb  9BDB56FC           wait fist dword [bp-0x4]
0237cf  9BD9C9             wait fxch st1
0237d2  9BD9E0             wait fchs
0237d5  9BD9C9             wait fxch st1
0237d8  9BD9FD             wait fscale
0237db  9BDDD9             wait fstp st1
0237de  9BDEE9             wait fsubp st1
0237e1  837EFE00           cmp word [bp-0x2],byte +0x0
0237e5  7F91               jg 0x23778
0237e7  9BD9F0             wait f2xm1
0237ea  9BD9E8             wait fld1
0237ed  9BDEC1             wait faddp st1
0237f0  D16EFC             shr word [bp-0x4],1
0237f3  7309               jnc 0x237fe
0237f5  9B2EDB2E2400       wait fld tword [cs:0x24]
0237fb  9BDEC9             wait fmulp st1
0237fe  9BDF46FC           wait fild word [bp-0x4]
023802  9BD9C9             wait fxch st1
023805  9BD9FD             wait fscale
023808  9BDDD9             wait fstp st1
02380b  F6C702             test bh,0x2
02380e  7406               jz 0x23816
023810  9BD9E8             wait fld1
023813  9BDEF1             wait fdivrp st1
023816  8BE5               mov sp,bp
023818  5D                 pop bp
023819  C3                 ret
02381a  55                 push bp
02381b  8BEC               mov bp,sp
02381d  50                 push ax
02381e  56                 push si
02381f  1E                 push ds
023820  F6460702           test byte [bp+0x7],0x2
023824  7401               jz 0x23827
023826  FB                 sti
023827  C57602             lds si,[bp+0x2]
02382a  8B44FF             mov ax,[si-0x1]
02382d  2C34               sub al,0x34
02382f  3C08               cmp al,0x8
023831  730C               jnc 0x2383f
023833  83EE02             sub si,byte +0x2
023836  8104CEA3           add word [si],0xa3ce
02383a  897602             mov [bp+0x2],si
02383d  EB23               jmp short 0x3862
02383f  7726               ja 0x23867
023841  F6C420             test ah,0x20
023844  752E               jnz 0x23874
023846  83EE02             sub si,byte +0x2
023849  897602             mov [bp+0x2],si
02384c  C6049B             mov byte [si],0x9b
02384f  46                 inc si
023850  8AC4               mov al,ah
023852  25C007             and ax,0x7c0
023855  D0E8               shr al,1
023857  D0E8               shr al,1
023859  D0E8               shr al,1
02385b  3418               xor al,0x18
02385d  0526D8             add ax,0xd826
023860  8904               mov [si],ax
023862  1F                 pop ds
023863  5E                 pop si
023864  58                 pop ax
023865  5D                 pop bp
023866  CF                 iret
023867  3C09               cmp al,0x9
023869  7709               ja 0x23874
02386b  83EE02             sub si,byte +0x2
02386e  C704909B           mov word [si],0x9b90
023872  EBC6               jmp short 0x383a
023874  EBEC               jmp short 0x3862
023876  8C03               mov [bp+di],es
023878  A003B1             mov al,[0xb103]
02387b  03B603ED           add si,[bp-0x12fd]
02387f  03FF               add di,di
023881  0309               add cx,[bx+di]
023883  040E               add al,0xe
023885  0432               add al,0x32
023887  0036003A           add [0x3a00],dh
02388b  002B               add [bp+di],ch
02388d  019E0194           add [bp-0x6bff],bx
023891  019901FE           add [bx+di-0x1ff],bx
023895  0105               add [di],ax
023897  0209               add cl,[bx+di]
023899  02FB               add bh,bl
02389b  FC                 cld
02389c  50                 push ax
02389d  56                 push si
02389e  06                 push es
02389f  55                 push bp
0238a0  8BEC               mov bp,sp
0238a2  C47608             les si,[bp+0x8]
0238a5  26AD               es lodsw
0238a7  897608             mov [bp+0x8],si
0238aa  3CDC               cmp al,0xdc
0238ac  7209               jc 0x238b7
0238ae  8BF0               mov si,ax
0238b0  98                 cbw
0238b1  96                 xchg ax,si
0238b2  2EFF946A03         call [cs:si+0x36a]
0238b7  5D                 pop bp
0238b8  07                 pop es
0238b9  5E                 pop si
0238ba  58                 pop ax
0238bb  CF                 iret
0238bc  FECC               dec ah
0238be  7C0E               jl 0x238ce
0238c0  B00A               mov al,0xa
0238c2  F6E4               mul ah
0238c4  96                 xchg ax,si
0238c5  9BDB7A0E           wait fstp tword [bp+si+0xe]
0238c9  83EE0A             sub si,byte +0xa
0238cc  7DF7               jnl 0x238c5
0238ce  9BC3               wait ret
0238d0  2BF6               sub si,si
0238d2  FECC               dec ah
0238d4  7C09               jl 0x238df
0238d6  9BDB6A0E           wait fld tword [bp+si+0xe]
0238da  83C60A             add si,byte +0xa
0238dd  EBF3               jmp short 0x38d2
0238df  9BC3               wait ret
0238e1  B000               mov al,0x0
0238e3  EB03               jmp short 0x38e8
0238e5  90                 nop
0238e6  B001               mov al,0x1
0238e8  55                 push bp
0238e9  50                 push ax
0238ea  8BEC               mov bp,sp
0238ec  9BD97E00           fstcw [bp+0x0]
0238f0  9B8B7600           wait mov si,[bp+0x0]
0238f4  806601FC           and byte [bp+0x1],0xfc
0238f8  084601             or [bp+0x1],al
0238fb  9BD96E00           wait fldcw [bp+0x0]
0238ff  9BD9EE             wait fldz
023902  9BDCEA             wait fsub to st2
023905  9BDEC1             wait faddp st1
023908  897600             mov [bp+0x0],si
02390b  9BD96E00           wait fldcw [bp+0x0]
02390f  9BDED9             wait fcompp
023912  9BDD7E00           fstsw [bp+0x0]
023916  9B58               wait pop ax
023918  5D                 pop bp
023919  88660C             mov [bp+0xc],ah
02391c  C3                 ret
02391d  9BDED9             wait fcompp
023920  8A660D             mov ah,[bp+0xd]
023923  9BDD7E0C           fstsw [bp+0xc]
023927  9B8A460D           wait mov al,[bp+0xd]
02392b  89460C             mov [bp+0xc],ax
02392e  C3                 ret
02392f  9BD8D9             wait fcomp st1
023932  EBEC               jmp short 0x3920
023934  9BD8D1             wait fcom st1
023937  EBE7               jmp short 0x3920
023939  9BD9E4             wait ftst
02393c  EBE2               jmp short 0x3920
02393e  9B                 wait
02393f  D9                 db 0xd9
