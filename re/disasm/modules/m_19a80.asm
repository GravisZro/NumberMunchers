019a80  E55D               in ax,0x5d
019a82  CA0E00             retf 0xe
019a85  00558B             add [di-0x75],dl
019a88  EC                 in al,dx
019a89  83EC0A             sub sp,byte +0xa
019a8c  1E                 push ds
019a8d  06                 push es
019a8e  56                 push si
019a8f  57                 push di
019a90  B83427             mov ax,0x2734
019a93  8ED8               mov ds,ax
019a95  8B4608             mov ax,[bp+0x8]
019a98  8EC0               mov es,ax
019a9a  8B7E06             mov di,[bp+0x6]
019a9d  26C7050000         mov word [es:di],0x0
019aa2  26C745020000       mov word [es:di+0x2],0x0
019aa8  C646FC01           mov byte [bp-0x4],0x1
019aac  C646FA01           mov byte [bp-0x6],0x1
019ab0  C646F801           mov byte [bp-0x8],0x1
019ab4  C646F601           mov byte [bp-0xa],0x1
019ab8  807EFC01           cmp byte [bp-0x4],0x1
019abc  7505               jnz 0x19ac3
019abe  9A7B00A819         call 0x19a8:0x7b
019ac3  807EFA01           cmp byte [bp-0x6],0x1
019ac7  7505               jnz 0x19ace
019ac9  9A6101A819         call 0x19a8:0x161
019ace  807EF801           cmp byte [bp-0x8],0x1
019ad2  7505               jnz 0x19ad9
019ad4  9AB101A819         call 0x19a8:0x1b1
019ad9  807EF601           cmp byte [bp-0xa],0x1
019add  7505               jnz 0x19ae4
019adf  9AC501A819         call 0x19a8:0x1c5
019ae4  9A2002A819         call 0x19a8:0x220
019ae9  C746FE0000         mov word [bp-0x2],0x0
019aee  8B46FE             mov ax,[bp-0x2]
019af1  5F                 pop di
019af2  5E                 pop si
019af3  07                 pop es
019af4  1F                 pop ds
019af5  8BE5               mov sp,bp
019af7  5D                 pop bp
019af8  CA0400             retf 0x4
019afb  B000               mov al,0x0
019afd  55                 push bp
019afe  B41A               mov ah,0x1a
019b00  CD10               int 0x10
019b02  5D                 pop bp
019b03  3C1A               cmp al,0x1a
019b05  7403               jz 0x19b0a
019b07  E9D600             jmp 0x19be0
019b0a  B90200             mov cx,0x2
019b0d  80FB00             cmp bl,0x0
019b10  750C               jnz 0x19b1e
019b12  26C60500           mov byte [es:di],0x0
019b16  26C6450100         mov byte [es:di+0x1],0x0
019b1b  E98E00             jmp 0x19bac
019b1e  80FB01             cmp bl,0x1
019b21  750B               jnz 0x19b2e
019b23  26C60501           mov byte [es:di],0x1
019b27  26C6450101         mov byte [es:di+0x1],0x1
019b2c  EB7E               jmp short 0x9bac
019b2e  80FB02             cmp bl,0x2
019b31  750B               jnz 0x19b3e
019b33  26C60502           mov byte [es:di],0x2
019b37  26C6450102         mov byte [es:di+0x1],0x2
019b3c  EB6E               jmp short 0x9bac
019b3e  80FB04             cmp bl,0x4
019b41  750B               jnz 0x19b4e
019b43  26C60503           mov byte [es:di],0x3
019b47  26C6450103         mov byte [es:di+0x1],0x3
019b4c  EB5E               jmp short 0x9bac
019b4e  80FB05             cmp bl,0x5
019b51  750B               jnz 0x19b5e
019b53  26C60503           mov byte [es:di],0x3
019b57  26C6450101         mov byte [es:di+0x1],0x1
019b5c  EB4E               jmp short 0x9bac
019b5e  80FB07             cmp bl,0x7
019b61  750B               jnz 0x19b6e
019b63  26C60504           mov byte [es:di],0x4
019b67  26C6450105         mov byte [es:di+0x1],0x5
019b6c  EB3E               jmp short 0x9bac
019b6e  80FB08             cmp bl,0x8
019b71  750B               jnz 0x19b7e
019b73  26C60505           mov byte [es:di],0x5
019b77  26C6450105         mov byte [es:di+0x1],0x5
019b7c  EB2E               jmp short 0x9bac
019b7e  80FB0A             cmp bl,0xa
019b81  750B               jnz 0x19b8e
019b83  26C60504           mov byte [es:di],0x4
019b87  26C6450103         mov byte [es:di+0x1],0x3
019b8c  EB1E               jmp short 0x9bac
019b8e  80FB0B             cmp bl,0xb
019b91  750B               jnz 0x19b9e
019b93  26C60504           mov byte [es:di],0x4
019b97  26C6450104         mov byte [es:di+0x1],0x4
019b9c  EB0E               jmp short 0x9bac
019b9e  80FB0C             cmp bl,0xc
019ba1  7509               jnz 0x19bac
019ba3  26C60504           mov byte [es:di],0x4
019ba7  26C6450105         mov byte [es:di+0x1],0x5
019bac  49                 dec cx
019bad  7408               jz 0x19bb7
019baf  8ADF               mov bl,bh
019bb1  83C702             add di,byte +0x2
019bb4  E956FF             jmp 0x19b0d
019bb7  83EF02             sub di,byte +0x2
019bba  C646FA00           mov byte [bp-0x6],0x0
019bbe  C646F800           mov byte [bp-0x8],0x0
019bc2  C646F600           mov byte [bp-0xa],0x0
019bc6  57                 push di
019bc7  26803D01           cmp byte [es:di],0x1
019bcb  7409               jz 0x19bd6
019bcd  83C702             add di,byte +0x2
019bd0  26803D01           cmp byte [es:di],0x1
019bd4  7509               jnz 0x19bdf
019bd6  C646F601           mov byte [bp-0xa],0x1
019bda  26C7050000         mov word [es:di],0x0
019bdf  5F                 pop di
019be0  CB                 retf
019be1  B310               mov bl,0x10
019be3  55                 push bp
019be4  B412               mov ah,0x12
019be6  CD10               int 0x10
019be8  5D                 pop bp
019be9  80FB10             cmp bl,0x10
019bec  7442               jz 0x19c30
019bee  8AC1               mov al,cl
019bf0  3C01               cmp al,0x1
019bf2  7704               ja 0x19bf8
019bf4  B402               mov ah,0x2
019bf6  EB22               jmp short 0x9c1a
019bf8  3C03               cmp al,0x3
019bfa  7704               ja 0x19c00
019bfc  B403               mov ah,0x3
019bfe  EB1A               jmp short 0x9c1a
019c00  3C05               cmp al,0x5
019c02  7704               ja 0x19c08
019c04  B401               mov ah,0x1
019c06  EB12               jmp short 0x9c1a
019c08  3C07               cmp al,0x7
019c0a  7704               ja 0x19c10
019c0c  B402               mov ah,0x2
019c0e  EB0A               jmp short 0x9c1a
019c10  3C09               cmp al,0x9
019c12  7704               ja 0x19c18
019c14  B403               mov ah,0x3
019c16  EB02               jmp short 0x9c1a
019c18  B401               mov ah,0x1
019c1a  B003               mov al,0x3
019c1c  9A5B02A819         call 0x19a8:0x25b
019c21  80FC01             cmp ah,0x1
019c24  7406               jz 0x19c2c
019c26  C646F800           mov byte [bp-0x8],0x0
019c2a  EB04               jmp short 0x9c30
019c2c  C646F600           mov byte [bp-0xa],0x0
019c30  CB                 retf
019c31  BAD403             mov dx,0x3d4
019c34  9A0602A819         call 0x19a8:0x206
019c39  7209               jc 0x19c44
019c3b  B002               mov al,0x2
019c3d  B402               mov ah,0x2
019c3f  9A5B02A819         call 0x19a8:0x25b
019c44  CB                 retf
019c45  BAB403             mov dx,0x3b4
019c48  9A0602A819         call 0x19a8:0x206
019c4d  7236               jc 0x19c85
019c4f  BABA03             mov dx,0x3ba
019c52  EC                 in al,dx
019c53  2480               and al,0x80
019c55  8AE0               mov ah,al
019c57  B90080             mov cx,0x8000
019c5a  EC                 in al,dx
019c5b  2480               and al,0x80
019c5d  3AE0               cmp ah,al
019c5f  E1F9               loope 0x9c5a
019c61  7506               jnz 0x19c69
019c63  B001               mov al,0x1
019c65  B401               mov ah,0x1
019c67  EB17               jmp short 0x9c80
019c69  EC                 in al,dx
019c6a  8AD0               mov dl,al
019c6c  B401               mov ah,0x1
019c6e  B080               mov al,0x80
019c70  80E270             and dl,0x70
019c73  740B               jz 0x19c80
019c75  B081               mov al,0x81
019c77  80FA10             cmp dl,0x10
019c7a  7404               jz 0x19c80
019c7c  B082               mov al,0x82
019c7e  B403               mov ah,0x3
019c80  9A5B02A819         call 0x19a8:0x25b
019c85  CB                 retf
019c86  B00F               mov al,0xf
019c88  EE                 out dx,al
019c89  42                 inc dx
019c8a  EC                 in al,dx
019c8b  8AE0               mov ah,al
019c8d  B066               mov al,0x66
019c8f  EE                 out dx,al
019c90  B90001             mov cx,0x100
019c93  E2FE               loop 0x9c93
019c95  EC                 in al,dx
019c96  86E0               xchg ah,al
019c98  EE                 out dx,al
019c99  80FC66             cmp ah,0x66
019c9c  7401               jz 0x19c9f
019c9e  F9                 stc
019c9f  CB                 retf
019ca0  26807D0200         cmp byte [es:di+0x2],0x0
019ca5  7433               jz 0x19cda
019ca7  26803D04           cmp byte [es:di],0x4
019cab  7D2D               jnl 0x19cda
019cad  26807D0204         cmp byte [es:di+0x2],0x4
019cb2  7D26               jnl 0x19cda
019cb4  55                 push bp
019cb5  B40F               mov ah,0xf
019cb7  CD10               int 0x10
019cb9  5D                 pop bp
019cba  2407               and al,0x7
019cbc  3C07               cmp al,0x7
019cbe  7409               jz 0x19cc9
019cc0  26807D0101         cmp byte [es:di+0x1],0x1
019cc5  7513               jnz 0x19cda
019cc7  EB07               jmp short 0x9cd0
019cc9  26807D0101         cmp byte [es:di+0x1],0x1
019cce  740A               jz 0x19cda
019cd0  268B05             mov ax,[es:di]
019cd3  26874502           xchg ax,[es:di+0x2]
019cd7  268905             mov [es:di],ax
019cda  CB                 retf
019cdb  26803D00           cmp byte [es:di],0x0
019cdf  7505               jnz 0x19ce6
019ce1  268905             mov [es:di],ax
019ce4  EB04               jmp short 0x9cea
019ce6  26894502           mov [es:di+0x2],ax
019cea  CB                 retf
019ceb  55                 push bp
019cec  8BEC               mov bp,sp
019cee  83EC02             sub sp,byte +0x2
019cf1  1E                 push ds
019cf2  06                 push es
019cf3  56                 push si
019cf4  57                 push di
019cf5  B83427             mov ax,0x2734
019cf8  8ED8               mov ds,ax
019cfa  B000               mov al,0x0
019cfc  55                 push bp
019cfd  B46F               mov ah,0x6f
019cff  CD10               int 0x10
019d01  5D                 pop bp
019d02  32C0               xor al,al
019d04  81FB3756           cmp bx,0x5637
019d08  7508               jnz 0x19d12
019d0a  C746FE0300         mov word [bp-0x2],0x3
019d0f  E98000             jmp 0x19d92
019d12  B800C0             mov ax,0xc000
019d15  8EC0               mov es,ax
019d17  BF0000             mov di,0x0
019d1a  B9F401             mov cx,0x1f4
019d1d  B050               mov al,0x50
019d1f  F2AE               repne scasb
019d21  E337               jcxz 0x19d5a
019d23  26803D41           cmp byte [es:di],0x41
019d27  75F6               jnz 0x19d1f
019d29  26807D0152         cmp byte [es:di+0x1],0x52
019d2e  75EF               jnz 0x19d1f
019d30  26807D0241         cmp byte [es:di+0x2],0x41
019d35  75E8               jnz 0x19d1f
019d37  26807D0344         cmp byte [es:di+0x3],0x44
019d3c  75E1               jnz 0x19d1f
019d3e  26807D0449         cmp byte [es:di+0x4],0x49
019d43  75DA               jnz 0x19d1f
019d45  26807D0553         cmp byte [es:di+0x5],0x53
019d4a  75D3               jnz 0x19d1f
019d4c  26807D0645         cmp byte [es:di+0x6],0x45
019d51  75CC               jnz 0x19d1f
019d53  C746FE0200         mov word [bp-0x2],0x2
019d58  EB38               jmp short 0x9d92
019d5a  B800C0             mov ax,0xc000
019d5d  8EC0               mov es,ax
019d5f  BF0000             mov di,0x0
019d62  B9F401             mov cx,0x1f4
019d65  B054               mov al,0x54
019d67  F2AE               repne scasb
019d69  E322               jcxz 0x19d8d
019d6b  26803D73           cmp byte [es:di],0x73
019d6f  75F6               jnz 0x19d67
019d71  26807D0165         cmp byte [es:di+0x1],0x65
019d76  75EF               jnz 0x19d67
019d78  26807D026E         cmp byte [es:di+0x2],0x6e
019d7d  75E8               jnz 0x19d67
019d7f  26807D0367         cmp byte [es:di+0x3],0x67
019d84  75E1               jnz 0x19d67
019d86  C746FE0100         mov word [bp-0x2],0x1
019d8b  EB05               jmp short 0x9d92
019d8d  C7                 db 0xc7
019d8e  46                 inc si
019d8f  FE                 db 0xfe
