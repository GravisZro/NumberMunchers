025f00  CB                 retf
025f01  55                 push bp
025f02  8BEC               mov bp,sp
025f04  83EC08             sub sp,byte +0x8
025f07  C646FD00           mov byte [bp-0x3],0x0
025f0b  9A09002E27         call 0x272e:0x9
025f10  B400               mov ah,0x0
025f12  8946F8             mov [bp-0x8],ax
025f15  9A09002E27         call 0x272e:0x9
025f1a  B108               mov cl,0x8
025f1c  D3E8               shr ax,cl
025f1e  B400               mov ah,0x0
025f20  8946FA             mov [bp-0x6],ax
025f23  E9F400             jmp 0x2601a
025f26  C45E0C             les bx,[bp+0xc]
025f29  FF460C             inc word [bp+0xc]
025f2c  268A07             mov al,[es:bx]
025f2f  8846FD             mov [bp-0x3],al
025f32  B400               mov ah,0x0
025f34  2D0700             sub ax,0x7
025f37  3D0600             cmp ax,0x6
025f3a  7741               ja 0x25f7d
025f3c  8BD8               mov bx,ax
025f3e  D1E3               shl bx,1
025f40  2EFFA74500         jmp [cs:bx+0x45]
025f45  53                 push bx
025f46  005F00             add [bx+0x0],bl
025f49  7D00               jnl 0x25f4b
025f4b  7800               js 0x25f4d
025f4d  7D00               jnl 0x25f4f
025f4f  7D00               jnl 0x25f51
025f51  6E                 outsb
025f52  00B40EB0           add [si-0x4ff2],dh
025f56  07                 pop es
025f57  9A8C240000         call 0x0:0x248c
025f5c  E97E00             jmp 0x25fdd
025f5f  A05C50             mov al,[0x505c]
025f62  B400               mov ah,0x0
025f64  3B46F8             cmp ax,[bp-0x8]
025f67  7D03               jnl 0x25f6c
025f69  FF4EF8             dec word [bp-0x8]
025f6c  EB6F               jmp short 0x5fdd
025f6e  A05C50             mov al,[0x505c]
025f71  B400               mov ah,0x0
025f73  8946F8             mov [bp-0x8],ax
025f76  EB65               jmp short 0x5fdd
025f78  FF46FA             inc word [bp-0x6]
025f7b  EB60               jmp short 0x5fdd
025f7d  803E655000         cmp byte [0x5065],0x0
025f82  7532               jnz 0x25fb6
025f84  833E6B5000         cmp word [0x506b],byte +0x0
025f89  742B               jz 0x25fb6
025f8b  8A266050           mov ah,[0x5060]
025f8f  8A46FD             mov al,[bp-0x3]
025f92  8946FE             mov [bp-0x2],ax
025f95  8B46F8             mov ax,[bp-0x8]
025f98  40                 inc ax
025f99  50                 push ax
025f9a  8B46FA             mov ax,[bp-0x6]
025f9d  40                 inc ax
025f9e  50                 push ax
025f9f  9A07002427         call 0x2724:0x7
025fa4  52                 push dx
025fa5  50                 push ax
025fa6  16                 push ss
025fa7  8D46FE             lea ax,[bp-0x2]
025faa  50                 push ax
025fab  B80100             mov ax,0x1
025fae  50                 push ax
025faf  9A2C002427         call 0x2724:0x2c
025fb4  EB22               jmp short 0x5fd8
025fb6  8A56F8             mov dl,[bp-0x8]
025fb9  8A76FA             mov dh,[bp-0x6]
025fbc  B402               mov ah,0x2
025fbe  B700               mov bh,0x0
025fc0  9A8C240000         call 0x0:0x248c
025fc5  8A1E6050           mov bl,[0x5060]
025fc9  8A46FD             mov al,[bp-0x3]
025fcc  B409               mov ah,0x9
025fce  B700               mov bh,0x0
025fd0  B90100             mov cx,0x1
025fd3  9A8C240000         call 0x0:0x248c
025fd8  FF46F8             inc word [bp-0x8]
025fdb  EB00               jmp short 0x5fdd
025fdd  A05E50             mov al,[0x505e]
025fe0  B400               mov ah,0x0
025fe2  3B46F8             cmp ax,[bp-0x8]
025fe5  7D0B               jnl 0x25ff2
025fe7  A05C50             mov al,[0x505c]
025fea  B400               mov ah,0x0
025fec  8946F8             mov [bp-0x8],ax
025fef  FF46FA             inc word [bp-0x6]
025ff2  A05F50             mov al,[0x505f]
025ff5  B400               mov ah,0x0
025ff7  3B46FA             cmp ax,[bp-0x6]
025ffa  7D1E               jnl 0x2601a
025ffc  B006               mov al,0x6
025ffe  50                 push ax
025fff  FF365C50           push word [0x505c]
026003  FF365D50           push word [0x505d]
026007  FF365E50           push word [0x505e]
02600b  FF365F50           push word [0x505f]
02600f  B001               mov al,0x1
026011  50                 push ax
026012  9A24005626         call 0x2656:0x24
026017  FF4EFA             dec word [bp-0x6]
02601a  8B460A             mov ax,[bp+0xa]
02601d  FF4E0A             dec word [bp+0xa]
026020  0BC0               or ax,ax
026022  7403               jz 0x26027
026024  E9FFFE             jmp 0x25f26
026027  8A56F8             mov dl,[bp-0x8]
02602a  8A76FA             mov dh,[bp-0x6]
02602d  B402               mov ah,0x2
02602f  B700               mov bh,0x0
026031  9A8C240000         call 0x0:0x248c
026036  8A46FD             mov al,[bp-0x3]
026039  B400               mov ah,0x0
02603b  EB00               jmp short 0x603d
02603d  8BE5               mov sp,bp
02603f  5D                 pop bp
026040  CA0A00             retf 0xa
026043  55                 push bp
026044  8BEC               mov bp,sp
026046  0E                 push cs
026047  B80100             mov ax,0x1
02604a  50                 push ax
02604b  33C0               xor ax,ax
02604d  50                 push ax
02604e  50                 push ax
02604f  FF7608             push word [bp+0x8]
026052  FF7606             push word [bp+0x6]
026055  16                 push ss
026056  8D460A             lea ax,[bp+0xa]
026059  50                 push ax
02605a  9A2F004725         call 0x2547:0x2f
02605f  EB                 db 0xeb
