018a80  55                 push bp
018a81  8BEC               mov bp,sp
018a83  83EC02             sub sp,byte +0x2
018a86  1E                 push ds
018a87  06                 push es
018a88  56                 push si
018a89  57                 push di
018a8a  B83427             mov ax,0x2734
018a8d  8ED8               mov ds,ax
018a8f  8B4608             mov ax,[bp+0x8]
018a92  8ED8               mov ds,ax
018a94  8B7606             mov si,[bp+0x6]
018a97  8A04               mov al,[si]
018a99  3C0A               cmp al,0xa
018a9b  7407               jz 0x18aa4
018a9d  C746FEFBFF         mov word [bp-0x2],0xfffb
018aa2  EB05               jmp short 0x8aa9
018aa4  C746FE0000         mov word [bp-0x2],0x0
018aa9  8B46FE             mov ax,[bp-0x2]
018aac  5F                 pop di
018aad  5E                 pop si
018aae  07                 pop es
018aaf  1F                 pop ds
018ab0  8BE5               mov sp,bp
018ab2  5D                 pop bp
018ab3  CA0400             retf 0x4
018ab6  55                 push bp
018ab7  8BEC               mov bp,sp
018ab9  83EC02             sub sp,byte +0x2
018abc  1E                 push ds
018abd  06                 push es
018abe  56                 push si
018abf  57                 push di
018ac0  B83427             mov ax,0x2734
018ac3  8ED8               mov ds,ax
018ac5  8B460C             mov ax,[bp+0xc]
018ac8  50                 push ax
018ac9  8B460A             mov ax,[bp+0xa]
018acc  50                 push ax
018acd  9A0000A818         call 0x18a8:0x0
018ad2  3D0000             cmp ax,0x0
018ad5  7407               jz 0x18ade
018ad7  C746FEFBFF         mov word [bp-0x2],0xfffb
018adc  EB1A               jmp short 0x8af8
018ade  8B460C             mov ax,[bp+0xc]
018ae1  8ED8               mov ds,ax
018ae3  8B760A             mov si,[bp+0xa]
018ae6  8B4608             mov ax,[bp+0x8]
018ae9  8EC0               mov es,ax
018aeb  8B7E06             mov di,[bp+0x6]
018aee  B98000             mov cx,0x80
018af1  F3A4               rep movsb
018af3  C746FE0000         mov word [bp-0x2],0x0
018af8  8B46FE             mov ax,[bp-0x2]
018afb  5F                 pop di
018afc  5E                 pop si
018afd  07                 pop es
018afe  1F                 pop ds
018aff  8BE5               mov sp,bp
018b01  5D                 pop bp
018b02  CA0800             retf 0x8
018b05  55                 push bp
018b06  8BEC               mov bp,sp
018b08  83EC02             sub sp,byte +0x2
018b0b  1E                 push ds
018b0c  06                 push es
018b0d  56                 push si
018b0e  57                 push di
018b0f  B83427             mov ax,0x2734
018b12  8ED8               mov ds,ax
018b14  8B4608             mov ax,[bp+0x8]
018b17  50                 push ax
018b18  8B4606             mov ax,[bp+0x6]
018b1b  50                 push ax
018b1c  9A0000A818         call 0x18a8:0x0
018b21  3D0000             cmp ax,0x0
018b24  7407               jz 0x18b2d
018b26  C746FEFBFF         mov word [bp-0x2],0xfffb
018b2b  EB1A               jmp short 0x8b47
018b2d  8B4608             mov ax,[bp+0x8]
018b30  8ED8               mov ds,ax
018b32  8B7606             mov si,[bp+0x6]
018b35  8B460C             mov ax,[bp+0xc]
018b38  8EC0               mov es,ax
018b3a  8B7E0A             mov di,[bp+0xa]
018b3d  B98000             mov cx,0x80
018b40  F3A4               rep movsb
018b42  C746FE0000         mov word [bp-0x2],0x0
018b47  8B46FE             mov ax,[bp-0x2]
018b4a  5F                 pop di
018b4b  5E                 pop si
018b4c  07                 pop es
018b4d  1F                 pop ds
018b4e  8BE5               mov sp,bp
018b50  5D                 pop bp
018b51  CA0800             retf 0x8
018b54  55                 push bp
018b55  8BEC               mov bp,sp
018b57  83EC0C             sub sp,byte +0xc
018b5a  1E                 push ds
018b5b  06                 push es
018b5c  56                 push si
018b5d  57                 push di
018b5e  B83427             mov ax,0x2734
018b61  8ED8               mov ds,ax
018b63  C746F60100         mov word [bp-0xa],0x1
018b68  8B4608             mov ax,[bp+0x8]
018b6b  50                 push ax
018b6c  8B4606             mov ax,[bp+0x6]
018b6f  50                 push ax
018b70  9A0000A818         call 0x18a8:0x0
018b75  3D0000             cmp ax,0x0
018b78  7408               jz 0x18b82
018b7a  C746FEFBFF         mov word [bp-0x2],0xfffb
018b7f  E93E02             jmp 0x18dc0
018b82  9A6B02A819         call 0x19a8:0x26b
018b87  8946F4             mov [bp-0xc],ax
018b8a  8B4608             mov ax,[bp+0x8]
018b8d  8ED8               mov ds,ax
018b8f  8B7606             mov si,[bp+0x6]
018b92  8B440C             mov ax,[si+0xc]
018b95  8946FC             mov [bp-0x4],ax
018b98  8B440E             mov ax,[si+0xe]
018b9b  8946FA             mov [bp-0x6],ax
018b9e  8A4441             mov al,[si+0x41]
018ba1  32E4               xor ah,ah
018ba3  8946F8             mov [bp-0x8],ax
018ba6  837EF803           cmp word [bp-0x8],byte +0x3
018baa  7503               jnz 0x18baf
018bac  FF46F8             inc word [bp-0x8]
018baf  817EFC4001         cmp word [bp-0x4],0x140
018bb4  752D               jnz 0x18be3
018bb6  807C0302           cmp byte [si+0x3],0x2
018bba  7508               jnz 0x18bc4
018bbc  C746FE0000         mov word [bp-0x2],0x0
018bc1  E9FC01             jmp 0x18dc0
018bc4  837EF804           cmp word [bp-0x8],byte +0x4
018bc8  7508               jnz 0x18bd2
018bca  C746FE0200         mov word [bp-0x2],0x2
018bcf  E9EE01             jmp 0x18dc0
018bd2  807C0308           cmp byte [si+0x3],0x8
018bd6  7403               jz 0x18bdb
018bd8  E9BE01             jmp 0x18d99
018bdb  C746FE0800         mov word [bp-0x2],0x8
018be0  E9DD01             jmp 0x18dc0
018be3  817EFC8002         cmp word [bp-0x4],0x280
018be8  7403               jz 0x18bed
018bea  E90401             jmp 0x18cf1
018bed  817EFAC800         cmp word [bp-0x6],0xc8
018bf2  751F               jnz 0x18c13
018bf4  837EF801           cmp word [bp-0x8],byte +0x1
018bf8  7508               jnz 0x18c02
018bfa  C746FE0100         mov word [bp-0x2],0x1
018bff  E9BE01             jmp 0x18dc0
018c02  837EF804           cmp word [bp-0x8],byte +0x4
018c06  7403               jz 0x18c0b
018c08  E98E01             jmp 0x18d99
018c0b  C746FE0300         mov word [bp-0x2],0x3
018c10  E9AD01             jmp 0x18dc0
018c13  817EFA5E01         cmp word [bp-0x6],0x15e
018c18  754F               jnz 0x18c69
018c1a  837EF801           cmp word [bp-0x8],byte +0x1
018c1e  750E               jnz 0x18c2e
018c20  807C0301           cmp byte [si+0x3],0x1
018c24  7508               jnz 0x18c2e
018c26  C746FE0400         mov word [bp-0x2],0x4
018c2b  E99201             jmp 0x18dc0
018c2e  837EF804           cmp word [bp-0x8],byte +0x4
018c32  7508               jnz 0x18c3c
018c34  C746FE0500         mov word [bp-0x2],0x5
018c39  E98401             jmp 0x18dc0
018c3c  807C0308           cmp byte [si+0x3],0x8
018c40  7403               jz 0x18c45
018c42  E95401             jmp 0x18d99
018c45  837EF403           cmp word [bp-0xc],byte +0x3
018c49  7508               jnz 0x18c53
018c4b  C746FE1400         mov word [bp-0x2],0x14
018c50  E96D01             jmp 0x18dc0
018c53  837EF402           cmp word [bp-0xc],byte +0x2
018c57  7508               jnz 0x18c61
018c59  C746FE1100         mov word [bp-0x2],0x11
018c5e  E95F01             jmp 0x18dc0
018c61  C746FE0B00         mov word [bp-0x2],0xb
018c66  E95701             jmp 0x18dc0
018c69  817EFA9001         cmp word [bp-0x6],0x190
018c6e  7528               jnz 0x18c98
018c70  837EF801           cmp word [bp-0x8],byte +0x1
018c74  752C               jnz 0x18ca2
018c76  807C0308           cmp byte [si+0x3],0x8
018c7a  7526               jnz 0x18ca2
018c7c  837EF403           cmp word [bp-0xc],byte +0x3
018c80  7508               jnz 0x18c8a
018c82  C746FE1300         mov word [bp-0x2],0x13
018c87  E93601             jmp 0x18dc0
018c8a  837EF402           cmp word [bp-0xc],byte +0x2
018c8e  7512               jnz 0x18ca2
018c90  C746FE1000         mov word [bp-0x2],0x10
018c95  E92801             jmp 0x18dc0
018c98  817EFAE001         cmp word [bp-0x6],0x1e0
018c9d  7403               jz 0x18ca2
018c9f  E9F700             jmp 0x18d99
018ca2  837EF801           cmp word [bp-0x8],byte +0x1
018ca6  750E               jnz 0x18cb6
018ca8  807C0301           cmp byte [si+0x3],0x1
018cac  7508               jnz 0x18cb6
018cae  C746FE0600         mov word [bp-0x2],0x6
018cb3  E90A01             jmp 0x18dc0
018cb6  837EF804           cmp word [bp-0x8],byte +0x4
018cba  7508               jnz 0x18cc4
018cbc  C746FE0700         mov word [bp-0x2],0x7
018cc1  E9FC00             jmp 0x18dc0
018cc4  807C0308           cmp byte [si+0x3],0x8
018cc8  7403               jz 0x18ccd
018cca  E9CC00             jmp 0x18d99
018ccd  837EF403           cmp word [bp-0xc],byte +0x3
018cd1  7508               jnz 0x18cdb
018cd3  C746FE1400         mov word [bp-0x2],0x14
018cd8  E9E500             jmp 0x18dc0
018cdb  837EF402           cmp word [bp-0xc],byte +0x2
018cdf  7508               jnz 0x18ce9
018ce1  C746FE1100         mov word [bp-0x2],0x11
018ce6  E9D700             jmp 0x18dc0
018ce9  C746FE0C00         mov word [bp-0x2],0xc
018cee  E9CF00             jmp 0x18dc0
018cf1  817EFCD002         cmp word [bp-0x4],0x2d0
018cf6  7512               jnz 0x18d0a
018cf8  817EFA5C01         cmp word [bp-0x6],0x15c
018cfd  7403               jz 0x18d02
018cff  E99700             jmp 0x18d99
018d02  C746FE0900         mov word [bp-0x2],0x9
018d07  E9B600             jmp 0x18dc0
018d0a  817EFC2003         cmp word [bp-0x4],0x320
018d0f  7403               jz 0x18d14
018d11  E98500             jmp 0x18d99
018d14  817EFA5802         cmp word [bp-0x6],0x258
018d19  7402               jz 0x18d1d
018d1b  EB7C               jmp short 0x8d99
018d1d  837EF801           cmp word [bp-0x8],byte +0x1
018d21  7528               jnz 0x18d4b
018d23  807C0301           cmp byte [si+0x3],0x1
018d27  7522               jnz 0x18d4b
018d29  837EF403           cmp word [bp-0xc],byte +0x3
018d2d  7508               jnz 0x18d37
018d2f  C746FE1200         mov word [bp-0x2],0x12
018d34  E98900             jmp 0x18dc0
018d37  837EF402           cmp word [bp-0xc],byte +0x2
018d3b  7507               jnz 0x18d44
018d3d  C746FE0F00         mov word [bp-0x2],0xf
018d42  EB7C               jmp short 0x8dc0
018d44  C746FE0A00         mov word [bp-0x2],0xa
018d49  EB75               jmp short 0x8dc0
018d4b  837EF804           cmp word [bp-0x8],byte +0x4
018d4f  7521               jnz 0x18d72
018d51  837EF403           cmp word [bp-0xc],byte +0x3
018d55  7507               jnz 0x18d5e
018d57  C746FE1200         mov word [bp-0x2],0x12
018d5c  EB62               jmp short 0x8dc0
018d5e  837EF402           cmp word [bp-0xc],byte +0x2
018d62  7507               jnz 0x18d6b
018d64  C746FE0E00         mov word [bp-0x2],0xe
018d69  EB55               jmp short 0x8dc0
018d6b  C746FE0A00         mov word [bp-0x2],0xa
018d70  EB4E               jmp short 0x8dc0
018d72  807C0308           cmp byte [si+0x3],0x8
018d76  7521               jnz 0x18d99
018d78  837EF403           cmp word [bp-0xc],byte +0x3
018d7c  7507               jnz 0x18d85
018d7e  C746FE1500         mov word [bp-0x2],0x15
018d83  EB3B               jmp short 0x8dc0
018d85  837EF402           cmp word [bp-0xc],byte +0x2
018d89  7507               jnz 0x18d92
018d8b  C746FE1100         mov word [bp-0x2],0x11
018d90  EB2E               jmp short 0x8dc0
018d92  C746FE0D00         mov word [bp-0x2],0xd
018d97  EB27               jmp short 0x8dc0
018d99  837EF602           cmp word [bp-0xa],byte +0x2
018d9d  741C               jz 0x18dbb
018d9f  8B4408             mov ax,[si+0x8]
018da2  2B4404             sub ax,[si+0x4]
018da5  40                 inc ax
018da6  8946FC             mov [bp-0x4],ax
018da9  8B440A             mov ax,[si+0xa]
018dac  2B4406             sub ax,[si+0x6]
018daf  40                 inc ax
018db0  8946FA             mov [bp-0x6],ax
018db3  C746F60200         mov word [bp-0xa],0x2
018db8  E9F4FD             jmp 0x18baf
018dbb  C746FEFAFF         mov word [bp-0x2],0xfffa
