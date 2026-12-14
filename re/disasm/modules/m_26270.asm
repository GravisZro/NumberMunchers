026270  025DCB             add bl,[di-0x35]
026273  55                 push bp
026274  8BEC               mov bp,sp
026276  83EC04             sub sp,byte +0x4
026279  56                 push si
02627a  57                 push di
02627b  C47E06             les di,[bp+0x6]
02627e  8CC0               mov ax,es
026280  0BC7               or ax,di
026282  7420               jz 0x262a4
026284  B000               mov al,0x0
026286  268A25             mov ah,[es:di]
026289  B9FFFF             mov cx,0xffff
02628c  FC                 cld
02628d  F2AE               repne scasb
02628f  F7D1               not cx
026291  49                 dec cx
026292  7410               jz 0x262a4
026294  C43E7100           les di,[0x71]
026298  8C46FE             mov [bp-0x2],es
02629b  8CC3               mov bx,es
02629d  0BDF               or bx,di
02629f  897EFC             mov [bp-0x4],di
0262a2  750E               jnz 0x262b2
0262a4  33D2               xor dx,dx
0262a6  33C0               xor ax,ax
0262a8  EB36               jmp short 0x62e0
0262aa  90                 nop
0262ab  8346FC04           add word [bp-0x4],byte +0x4
0262af  C47EFC             les di,[bp-0x4]
0262b2  26C43D             les di,[es:di]
0262b5  8CC3               mov bx,es
0262b7  0BDF               or bx,di
0262b9  74E9               jz 0x262a4
0262bb  268A05             mov al,[es:di]
0262be  0AC0               or al,al
0262c0  74E2               jz 0x262a4
0262c2  3AE0               cmp ah,al
0262c4  75E5               jnz 0x262ab
0262c6  8BD9               mov bx,cx
0262c8  2680393D           cmp byte [es:bx+di],0x3d
0262cc  75DD               jnz 0x262ab
0262ce  1E                 push ds
0262cf  C57606             lds si,[bp+0x6]
0262d2  F3A6               repe cmpsb
0262d4  1F                 pop ds
0262d5  87CB               xchg cx,bx
0262d7  75D2               jnz 0x262ab
0262d9  47                 inc di
0262da  8BC7               mov ax,di
0262dc  8CC2               mov dx,es
0262de  EB00               jmp short 0x62e0
