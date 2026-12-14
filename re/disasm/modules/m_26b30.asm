026b30  C3                 ret
026b31  8EDA               mov ds,dx
026b33  EB00               jmp short 0x6b35
026b35  5F                 pop di
026b36  5E                 pop si
026b37  5D                 pop bp
026b38  CB                 retf
026b39  55                 push bp
026b3a  8BEC               mov bp,sp
026b3c  56                 push si
026b3d  57                 push di
026b3e  FC                 cld
026b3f  C47E0A             les di,[bp+0xa]
026b42  8BF7               mov si,di
026b44  32C0               xor al,al
026b46  8B5E0E             mov bx,[bp+0xe]
026b49  8BCB               mov cx,bx
026b4b  F2AE               repne scasb
026b4d  2BD9               sub bx,cx
026b4f  1E                 push ds
026b50  8CC7               mov di,es
026b52  8EDF               mov ds,di
026b54  C47E06             les di,[bp+0x6]
026b57  87CB               xchg cx,bx
026b59  F3A4               rep movsb
026b5b  8BCB               mov cx,bx
026b5d  F3AA               rep stosb
026b5f  1F                 pop ds
