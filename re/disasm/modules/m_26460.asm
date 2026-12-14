026460  98                 cbw
026461  CB                 retf
026462  55                 push bp
026463  8BEC               mov bp,sp
026465  83EC06             sub sp,byte +0x6
026468  56                 push si
026469  57                 push di
02646a  8B7608             mov si,[bp+0x8]
02646d  FF7606             push word [bp+0x6]
026470  56                 push si
026471  FF760A             push word [bp+0xa]
026474  FF760C             push word [bp+0xc]
026477  9A87017026         call 0x2670:0x187
02647c  0BC0               or ax,ax
02647e  7422               jz 0x264a2
026480  FF760E             push word [bp+0xe]
026483  FF7610             push word [bp+0x10]
026486  8B460A             mov ax,[bp+0xa]
026489  2B4606             sub ax,[bp+0x6]
02648c  03460E             add ax,[bp+0xe]
02648f  50                 push ax
026490  8B460C             mov ax,[bp+0xc]
026493  2BC6               sub ax,si
026495  034610             add ax,[bp+0x10]
026498  50                 push ax
026499  9A87017026         call 0x2670:0x187
02649e  0BC0               or ax,ax
0264a0  7504               jnz 0x264a6
0264a2  33C0               xor ax,ax
0264a4  EB62               jmp short 0x6508
0264a6  8976FA             mov [bp-0x6],si
0264a9  8B460C             mov ax,[bp+0xc]
0264ac  8946FC             mov [bp-0x4],ax
0264af  C746FE0100         mov word [bp-0x2],0x1
0264b4  3B7610             cmp si,[bp+0x10]
0264b7  7D0E               jnl 0x264c7
0264b9  8B460C             mov ax,[bp+0xc]
0264bc  8946FA             mov [bp-0x6],ax
0264bf  8976FC             mov [bp-0x4],si
0264c2  C746FEFFFF         mov word [bp-0x2],0xffff
0264c7  8B7EFA             mov di,[bp-0x6]
0264ca  EB2D               jmp short 0x64f9
0264cc  FF760E             push word [bp+0xe]
0264cf  8BC7               mov ax,di
0264d1  2BC6               sub ax,si
0264d3  034610             add ax,[bp+0x10]
0264d6  50                 push ax
0264d7  9A07002427         call 0x2724:0x7
0264dc  52                 push dx
0264dd  50                 push ax
0264de  FF7606             push word [bp+0x6]
0264e1  57                 push di
0264e2  9A07002427         call 0x2724:0x7
0264e7  52                 push dx
0264e8  50                 push ax
0264e9  8B460A             mov ax,[bp+0xa]
0264ec  2B4606             sub ax,[bp+0x6]
0264ef  40                 inc ax
0264f0  50                 push ax
0264f1  9A4A017026         call 0x2670:0x14a
0264f6  037EFE             add di,[bp-0x2]
0264f9  8B46FC             mov ax,[bp-0x4]
0264fc  0346FE             add ax,[bp-0x2]
0264ff  3B                 db 0x3b
