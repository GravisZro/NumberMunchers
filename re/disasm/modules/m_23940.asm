023940  E59B               in ax,0x9b
023942  DD7E06             fnstsw [bp+0x6]
023945  9BC3               wait ret
023947  55                 push bp
023948  8BEC               mov bp,sp
02394a  83EC04             sub sp,byte +0x4
02394d  A1AA63             mov ax,[0x63aa]
023950  0B06AC63           or ax,[0x63ac]
023954  7467               jz 0x239bd
023956  33C0               xor ax,ax
023958  50                 push ax
023959  50                 push ax
02395a  B80800             mov ax,0x8
02395d  50                 push ax
02395e  FF1EAA63           call far [0x63aa]
023962  83C406             add sp,byte +0x6
023965  8956FE             mov [bp-0x2],dx
023968  8946FC             mov [bp-0x4],ax
02396b  52                 push dx
02396c  50                 push ax
02396d  B80800             mov ax,0x8
023970  50                 push ax
023971  FF1EAA63           call far [0x63aa]
023975  83C406             add sp,byte +0x6
023978  837EFE00           cmp word [bp-0x2],byte +0x0
02397c  7506               jnz 0x23984
02397e  837EFC01           cmp word [bp-0x4],byte +0x1
023982  7476               jz 0x239fa
023984  8B46FC             mov ax,[bp-0x4]
023987  0B46FE             or ax,[bp-0x2]
02398a  7431               jz 0x239bd
02398c  33C0               xor ax,ax
02398e  50                 push ax
02398f  50                 push ax
023990  B80800             mov ax,0x8
023993  50                 push ax
023994  FF1EAA63           call far [0x63aa]
023998  83C406             add sp,byte +0x6
02399b  C45E06             les bx,[bp+0x6]
02399e  268B07             mov ax,[es:bx]
0239a1  48                 dec ax
0239a2  BA0600             mov dx,0x6
0239a5  F7E2               mul dx
0239a7  8BD8               mov bx,ax
0239a9  81C3C44A           add bx,0x4ac4
0239ad  1E                 push ds
0239ae  07                 pop es
0239af  26FF37             push word [es:bx]
0239b2  B80800             mov ax,0x8
0239b5  50                 push ax
0239b6  FF5EFC             call far [bp-0x4]
0239b9  59                 pop cx
0239ba  59                 pop cx
0239bb  EB3D               jmp short 0x39fa
0239bd  C45E06             les bx,[bp+0x6]
0239c0  268B07             mov ax,[es:bx]
0239c3  48                 dec ax
0239c4  BA0600             mov dx,0x6
0239c7  F7E2               mul dx
0239c9  8BD8               mov bx,ax
0239cb  81C3C44A           add bx,0x4ac4
0239cf  1E                 push ds
0239d0  07                 pop es
0239d1  26FF7704           push word [es:bx+0x4]
0239d5  26FF7702           push word [es:bx+0x2]
0239d9  1E                 push ds
0239da  B8314B             mov ax,0x4b31
0239dd  50                 push ax
0239de  1E                 push ds
0239df  B81C4E             mov ax,0x4e1c
0239e2  50                 push ax
0239e3  9A0F00EA25         call 0x25ea:0xf
0239e8  83C40C             add sp,byte +0xc
0239eb  9A0E009F23         call 0x239f:0xe
