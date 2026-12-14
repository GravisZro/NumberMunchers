026a90  FC                 cld
026a91  EB00               jmp short 0x6a93
026a93  8BE5               mov sp,bp
026a95  5D                 pop bp
026a96  CB                 retf
026a97  55                 push bp
026a98  8BEC               mov bp,sp
026a9a  56                 push si
026a9b  57                 push di
026a9c  8CDA               mov dx,ds
026a9e  FC                 cld
026a9f  C57606             lds si,[bp+0x6]
026aa2  C47E0A             les di,[bp+0xa]
026aa5  33C0               xor ax,ax
026aa7  8BD8               mov bx,ax
026aa9  B97A61             mov cx,0x617a
026aac  AC                 lodsb
026aad  268A1D             mov bl,[es:di]
026ab0  0AC0               or al,al
026ab2  741C               jz 0x26ad0
026ab4  AE                 scasb
026ab5  74F5               jz 0x26aac
026ab7  3AC5               cmp al,ch
026ab9  7206               jc 0x26ac1
026abb  3AC1               cmp al,cl
026abd  7702               ja 0x26ac1
026abf  2C20               sub al,0x20
026ac1  3ADD               cmp bl,ch
026ac3  7207               jc 0x26acc
026ac5  3AD9               cmp bl,cl
026ac7  7703               ja 0x26acc
026ac9  80EB20             sub bl,0x20
026acc  3AC3               cmp al,bl
026ace  74DC               jz 0x26aac
