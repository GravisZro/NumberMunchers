027240  005F5E             add [bx+0x5e],bl
027243  5D                 pop bp
027244  CA0800             retf 0x8
027247  55                 push bp
027248  8BEC               mov bp,sp
02724a  8B4606             mov ax,[bp+0x6]
02724d  48                 dec ax
02724e  8A166450           mov dl,[0x5064]
027252  B600               mov dh,0x0
027254  F7E2               mul dx
027256  03066750           add ax,[0x5067]
02725a  8B5608             mov dx,[bp+0x8]
02725d  4A                 dec dx
02725e  03C2               add ax,dx
027260  D1E0               shl ax,1
027262  8B166950           mov dx,[0x5069]
027266  EB00               jmp short 0x7268
027268  5D                 pop bp
027269  CA0400             retf 0x4
02726c  55                 push bp
02726d  8BEC               mov bp,sp
02726f  83EC02             sub sp,byte +0x2
027272  56                 push si
027273  57                 push di
027274  A06650             mov al,[0x5066]
027277  B400               mov ah,0x0
027279  8946FE             mov [bp-0x2],ax
02727c  1E                 push ds
02727d  8B4E06             mov cx,[bp+0x6]
027280  E35B               jcxz 0x272dd
027282  C47E0C             les di,[bp+0xc]
027285  C57608             lds si,[bp+0x8]
027288  FC                 cld
027289  3BF7               cmp si,di
02728b  730A               jnc 0x27297
02728d  8BC1               mov ax,cx
02728f  48                 dec ax
027290  D1E0               shl ax,1
027292  03F0               add si,ax
027294  03F8               add di,ax
027296  FD                 std
027297  837EFE00           cmp word [bp-0x2],byte +0x0
02729b  7504               jnz 0x272a1
02729d  F3A5               rep movsw
02729f  EB3C               jmp short 0x72dd
0272a1  BADA03             mov dx,0x3da
0272a4  8CC0               mov ax,es
0272a6  8CDB               mov bx,ds
0272a8  3BC3               cmp ax,bx
0272aa  7411               jz 0x272bd
0272ac  FA                 cli
0272ad  EC                 in al,dx
0272ae  D0C8               ror al,1
0272b0  72FB               jc 0x272ad
0272b2  EC                 in al,dx
0272b3  D0C8               ror al,1
0272b5  73FB               jnc 0x272b2
0272b7  A5                 movsw
0272b8  FB                 sti
0272b9  E2F1               loop 0x72ac
0272bb  EB20               jmp short 0x72dd
0272bd  FA                 cli
0272be  EC                 in al,dx
0272bf  D0C8               ror al,1
0272c1  72FB               jc 0x272be
0272c3  EC                 in al,dx
0272c4  D0C8               ror al,1
0272c6  73FB               jnc 0x272c3
0272c8  AD                 lodsw
0272c9  FB                 sti
0272ca  8BD8               mov bx,ax
0272cc  FA                 cli
0272cd  EC                 in al,dx
0272ce  D0C8               ror al,1
0272d0  72FB               jc 0x272cd
0272d2  EC                 in al,dx
0272d3  D0C8               ror al,1
0272d5  73FB               jnc 0x272d2
0272d7  8BC3               mov ax,bx
0272d9  AB                 stosw
0272da  FB                 sti
0272db  E2E0               loop 0x72bd
0272dd  FC                 cld
0272de  1F                 pop ds
0272df  EB                 db 0xeb
