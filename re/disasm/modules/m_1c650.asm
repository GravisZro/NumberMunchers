01c650  1F                 pop ds
01c651  8BE5               mov sp,bp
01c653  5D                 pop bp
01c654  CA0E00             retf 0xe
01c657  00558B             add [di-0x75],dl
01c65a  EC                 in al,dx
01c65b  83EC02             sub sp,byte +0x2
01c65e  1E                 push ds
01c65f  06                 push es
01c660  56                 push si
01c661  57                 push di
01c662  B83427             mov ax,0x2734
01c665  8ED8               mov ds,ax
01c667  8B4606             mov ax,[bp+0x6]
01c66a  3D0000             cmp ax,0x0
01c66d  7205               jc 0x1c674
01c66f  3D1500             cmp ax,0x15
01c672  7607               jna 0x1c67b
01c674  C746FEFAFF         mov word [bp-0x2],0xfffa
01c679  EB08               jmp short 0xc683
01c67b  A35240             mov [0x4052],ax
01c67e  C746FE0000         mov word [bp-0x2],0x0
01c683  8B46FE             mov ax,[bp-0x2]
01c686  5F                 pop di
01c687  5E                 pop si
01c688  07                 pop es
01c689  1F                 pop ds
01c68a  8BE5               mov sp,bp
01c68c  5D                 pop bp
01c68d  CA0200             retf 0x2
01c690  55                 push bp
01c691  8BEC               mov bp,sp
01c693  83EC02             sub sp,byte +0x2
01c696  1E                 push ds
01c697  06                 push es
01c698  56                 push si
01c699  57                 push di
01c69a  B83427             mov ax,0x2734
01c69d  8ED8               mov ds,ax
01c69f  A15240             mov ax,[0x4052]
01c6a2  8946FE             mov [bp-0x2],ax
01c6a5  3D0000             cmp ax,0x0
01c6a8  7C05               jl 0x1c6af
01c6aa  3D1500             cmp ax,0x15
01c6ad  7E05               jng 0x1c6b4
01c6af  C746FEFAFF         mov word [bp-0x2],0xfffa
01c6b4  8B46FE             mov ax,[bp-0x2]
01c6b7  5F                 pop di
01c6b8  5E                 pop si
01c6b9  07                 pop es
01c6ba  1F                 pop ds
01c6bb  8BE5               mov sp,bp
01c6bd  5D                 pop bp
01c6be  CB                 retf
01c6bf  55                 push bp
01c6c0  8BEC               mov bp,sp
01c6c2  83EC02             sub sp,byte +0x2
01c6c5  1E                 push ds
01c6c6  06                 push es
01c6c7  56                 push si
01c6c8  57                 push di
01c6c9  B83427             mov ax,0x2734
01c6cc  8ED8               mov ds,ax
01c6ce  C746FE0000         mov word [bp-0x2],0x0
01c6d3  A15240             mov ax,[0x4052]
01c6d6  50                 push ax
01c6d7  9A0701651C         call 0x1c65:0x107
01c6dc  3D0000             cmp ax,0x0
01c6df  7305               jnc 0x1c6e6
01c6e1  8946FE             mov [bp-0x2],ax
01c6e4  EB64               jmp short 0xc74a
01c6e6  8BF8               mov di,ax
01c6e8  8BC2               mov ax,dx
01c6ea  8EC0               mov es,ax
01c6ec  8B5E06             mov bx,[bp+0x6]
01c6ef  83FB01             cmp bx,byte +0x1
01c6f2  752E               jnz 0x1c722
01c6f4  891E5440           mov [0x4054],bx
01c6f8  26803D09           cmp byte [es:di],0x9
01c6fc  741A               jz 0x1c718
01c6fe  53                 push bx
01c6ff  55                 push bp
01c700  B40F               mov ah,0xf
01c702  CD10               int 0x10
01c704  5D                 pop bp
01c705  5B                 pop bx
01c706  263A4516           cmp al,[es:di+0x16]
01c70a  743E               jz 0x1c74a
01c70c  268A4516           mov al,[es:di+0x16]
01c710  55                 push bp
01c711  B400               mov ah,0x0
01c713  CD10               int 0x10
01c715  5D                 pop bp
01c716  EB32               jmp short 0xc74a
01c718  B80200             mov ax,0x2
01c71b  9A1F09651C         call 0x1c65:0x91f
01c720  EB28               jmp short 0xc74a
01c722  83FB00             cmp bx,byte +0x0
01c725  751E               jnz 0x1c745
01c727  891E5440           mov [0x4054],bx
01c72b  26803D09           cmp byte [es:di],0x9
01c72f  740A               jz 0x1c73b
01c731  B003               mov al,0x3
01c733  55                 push bp
01c734  B400               mov ah,0x0
01c736  CD10               int 0x10
01c738  5D                 pop bp
01c739  EB0F               jmp short 0xc74a
01c73b  B82000             mov ax,0x20
01c73e  9A1F09651C         call 0x1c65:0x91f
01c743  EB05               jmp short 0xc74a
01c745  C746FEF9FF         mov word [bp-0x2],0xfff9
01c74a  8B46FE             mov ax,[bp-0x2]
01c74d  5F                 pop di
01c74e  5E                 pop si
01c74f  07                 pop es
01c750  1F                 pop ds
01c751  8BE5               mov sp,bp
01c753  5D                 pop bp
01c754  CA0200             retf 0x2
01c757  55                 push bp
01c758  8BEC               mov bp,sp
01c75a  83EC02             sub sp,byte +0x2
01c75d  1E                 push ds
01c75e  06                 push es
01c75f  56                 push si
01c760  57                 push di
01c761  B83427             mov ax,0x2734
01c764  8ED8               mov ds,ax
01c766  8B4606             mov ax,[bp+0x6]
01c769  3D0000             cmp ax,0x0
01c76c  7205               jc 0x1c773
01c76e  3D1500             cmp ax,0x15
01c771  7607               jna 0x1c77a
01c773  C746FEFAFF         mov word [bp-0x2],0xfffa
01c778  EB28               jmp short 0xc7a2
01c77a  BF3545             mov di,0x4535
01c77d  B82800             mov ax,0x28
01c780  8B4E06             mov cx,[bp+0x6]
01c783  F7E1               mul cx
01c785  03F8               add di,ax
01c787  B83427             mov ax,0x2734
01c78a  8EC0               mov es,ax
01c78c  8BC7               mov ax,di
01c78e  8CC2               mov dx,es
01c790  268A1D             mov bl,[es:di]
01c793  3A5E06             cmp bl,[bp+0x6]
01c796  7407               jz 0x1c79f
01c798  C746FE19FC         mov word [bp-0x2],0xfc19
01c79d  EB03               jmp short 0xc7a2
01c79f  8946FE             mov [bp-0x2],ax
01c7a2  8B46FE             mov ax,[bp-0x2]
01c7a5  5F                 pop di
01c7a6  5E                 pop si
01c7a7  07                 pop es
01c7a8  1F                 pop ds
01c7a9  8BE5               mov sp,bp
01c7ab  5D                 pop bp
01c7ac  CA0200             retf 0x2
01c7af  55                 push bp
01c7b0  8BEC               mov bp,sp
01c7b2  83EC02             sub sp,byte +0x2
01c7b5  1E                 push ds
01c7b6  06                 push es
01c7b7  56                 push si
01c7b8  57                 push di
01c7b9  B83427             mov ax,0x2734
01c7bc  8ED8               mov ds,ax
01c7be  8B4608             mov ax,[bp+0x8]
01c7c1  8EC0               mov es,ax
01c7c3  8B7E06             mov di,[bp+0x6]
01c7c6  B83427             mov ax,0x2734
01c7c9  8ED8               mov ds,ax
01c7cb  BEEE3B             mov si,0x3bee
01c7ce  B90400             mov cx,0x4
01c7d1  FC                 cld
01c7d2  F3A4               rep movsb
01c7d4  26C60500           mov byte [es:di],0x0
01c7d8  C746FE0000         mov word [bp-0x2],0x0
01c7dd  8B46FE             mov ax,[bp-0x2]
01c7e0  5F                 pop di
01c7e1  5E                 pop si
01c7e2  07                 pop es
01c7e3  1F                 pop ds
01c7e4  8BE5               mov sp,bp
01c7e6  5D                 pop bp
01c7e7  CA0400             retf 0x4
01c7ea  55                 push bp
01c7eb  8BEC               mov bp,sp
01c7ed  83EC02             sub sp,byte +0x2
01c7f0  1E                 push ds
01c7f1  06                 push es
01c7f2  56                 push si
01c7f3  57                 push di
01c7f4  B83427             mov ax,0x2734
01c7f7  8ED8               mov ds,ax
01c7f9  8B4606             mov ax,[bp+0x6]
01c7fc  3D0000             cmp ax,0x0
01c7ff  7205               jc 0x1c806
01c801  3D3200             cmp ax,0x32
01c804  7607               jna 0x1c80d
01c806  C746FE2FF8         mov word [bp-0x2],0xf82f
01c80b  EB1B               jmp short 0xc828
01c80d  BF6D40             mov di,0x406d
01c810  B81800             mov ax,0x18
01c813  8B4E06             mov cx,[bp+0x6]
01c816  F7E1               mul cx
01c818  03F8               add di,ax
01c81a  B83427             mov ax,0x2734
01c81d  8EC0               mov es,ax
01c81f  8BDF               mov bx,di
01c821  8CC2               mov dx,es
01c823  C746FE0000         mov word [bp-0x2],0x0
01c828  8B46FE             mov ax,[bp-0x2]
01c82b  5F                 pop di
01c82c  5E                 pop si
01c82d  07                 pop es
01c82e  1F                 pop ds
01c82f  8BE5               mov sp,bp
01c831  5D                 pop bp
01c832  CA0200             retf 0x2
01c835  55                 push bp
01c836  8BEC               mov bp,sp
01c838  83EC02             sub sp,byte +0x2
01c83b  1E                 push ds
01c83c  06                 push es
01c83d  56                 push si
01c83e  57                 push di
01c83f  B83427             mov ax,0x2734
01c842  8ED8               mov ds,ax
01c844  A15240             mov ax,[0x4052]
01c847  50                 push ax
01c848  9A0701651C         call 0x1c65:0x107
01c84d  3D0000             cmp ax,0x0
01c850  7305               jnc 0x1c857
01c852  8946FE             mov [bp-0x2],ax
01c855  EB20               jmp short 0xc877
01c857  8BF8               mov di,ax
01c859  8BC2               mov ax,dx
01c85b  8EC0               mov es,ax
01c85d  8B4606             mov ax,[bp+0x6]
01c860  32E4               xor ah,ah
01c862  263A451D           cmp al,[es:di+0x1d]
01c866  7607               jna 0x1c86f
01c868  C746FEF8FF         mov word [bp-0x2],0xfff8
01c86d  EB08               jmp short 0xc877
01c86f  A35640             mov [0x4056],ax
01c872  C746FE0000         mov word [bp-0x2],0x0
01c877  8B46FE             mov ax,[bp-0x2]
01c87a  5F                 pop di
01c87b  5E                 pop si
01c87c  07                 pop es
01c87d  1F                 pop ds
01c87e  8BE5               mov sp,bp
01c880  5D                 pop bp
01c881  CA0200             retf 0x2
01c884  55                 push bp
01c885  8BEC               mov bp,sp
01c887  83EC02             sub sp,byte +0x2
01c88a  1E                 push ds
01c88b  06                 push es
01c88c  56                 push si
01c88d  57                 push di
01c88e  B83427             mov ax,0x2734
01c891  8ED8               mov ds,ax
01c893  C746FE0000         mov word [bp-0x2],0x0
01c898  C7065240FFFF       mov word [0x4052],0xffff
01c89e  C7065440FFFF       mov word [0x4054],0xffff
01c8a4  C70656400000       mov word [0x4056],0x0
01c8aa  C7066B40FFFF       mov word [0x406b],0xffff
01c8b0  BE6D40             mov si,0x406d
01c8b3  C7040000           mov word [si],0x0
01c8b7  C744060201         mov word [si+0x6],0x102
01c8bc  C744080F00         mov word [si+0x8],0xf
01c8c1  C7440A0000         mov word [si+0xa],0x0
01c8c6  C7440C0400         mov word [si+0xc],0x4
01c8cb  C7440E0000         mov word [si+0xe],0x0
01c8d0  C744100000         mov word [si+0x10],0x0
01c8d5  C744120000         mov word [si+0x12],0x0
01c8da  C744140000         mov word [si+0x14],0x0
01c8df  C744160000         mov word [si+0x16],0x0
01c8e4  B93200             mov cx,0x32
01c8e7  83C618             add si,byte +0x18
01c8ea  C704FFFF           mov word [si],0xffff
01c8ee  E2F7               loop 0xc8e7
01c8f0  C70661400100       mov word [0x4061],0x1
01c8f6  C70663400100       mov word [0x4063],0x1
01c8fc  C70665400000       mov word [0x4065],0x0
01c902  C606604000         mov byte [0x4060],0x0
01c907  BE6740             mov si,0x4067
01c90a  C60400             mov byte [si],0x0
01c90d  C6440155           mov byte [si+0x1],0x55
01c911  C64402AA           mov byte [si+0x2],0xaa
01c915  C64403FF           mov byte [si+0x3],0xff
01c919  BB3545             mov bx,0x4535
01c91c  B82800             mov ax,0x28
01c91f  B90000             mov cx,0x0
01c922  F7E1               mul cx
01c924  03D8               add bx,ax
01c926  C60700             mov byte [bx],0x0
01c929  C6471604           mov byte [bx+0x16],0x4
01c92d  C6471702           mov byte [bx+0x17],0x2
01c931  C747184001         mov word [bx+0x18],0x140
01c936  C7471AC800         mov word [bx+0x1a],0xc8
01c93b  C6471C01           mov byte [bx+0x1c],0x1
01c93f  C6471D01           mov byte [bx+0x1d],0x1
01c943  C7471E00B8         mov word [bx+0x1e],0xb800
01c948  C747200000         mov word [bx+0x20],0x0
01c94d  C747220100         mov word [bx+0x22],0x1
01c952  C747240000         mov word [bx+0x24],0x0
01c957  C747260000         mov word [bx+0x26],0x0
01c95c  BB3545             mov bx,0x4535
01c95f  B82800             mov ax,0x28
01c962  B90100             mov cx,0x1
01c965  F7E1               mul cx
01c967  03D8               add bx,ax
01c969  C60701             mov byte [bx],0x1
01c96c  C6471606           mov byte [bx+0x16],0x6
01c970  C6471701           mov byte [bx+0x17],0x1
01c974  C747188002         mov word [bx+0x18],0x280
01c979  C7471AC800         mov word [bx+0x1a],0xc8
01c97e  C6471C01           mov byte [bx+0x1c],0x1
01c982  C6471D01           mov byte [bx+0x1d],0x1
01c986  C7471E00B8         mov word [bx+0x1e],0xb800
01c98b  C747200000         mov word [bx+0x20],0x0
01c990  C747220200         mov word [bx+0x22],0x2
01c995  C747240000         mov word [bx+0x24],0x0
01c99a  C747260000         mov word [bx+0x26],0x0
01c99f  BB3545             mov bx,0x4535
01c9a2  B82800             mov ax,0x28
01c9a5  B90200             mov cx,0x2
01c9a8  F7E1               mul cx
01c9aa  03D8               add bx,ax
01c9ac  C60702             mov byte [bx],0x2
01c9af  C647160D           mov byte [bx+0x16],0xd
01c9b3  C6471701           mov byte [bx+0x17],0x1
01c9b7  C747184001         mov word [bx+0x18],0x140
01c9bc  C7471AC800         mov word [bx+0x1a],0xc8
01c9c1  C6471C04           mov byte [bx+0x1c],0x4
01c9c5  C6471D08           mov byte [bx+0x1d],0x8
01c9c9  C7471E00A0         mov word [bx+0x1e],0xa000
01c9ce  C747200020         mov word [bx+0x20],0x2000
01c9d3  C747220300         mov word [bx+0x22],0x3
01c9d8  C747240000         mov word [bx+0x24],0x0
01c9dd  C747260000         mov word [bx+0x26],0x0
01c9e2  BB3545             mov bx,0x4535
01c9e5  B82800             mov ax,0x28
01c9e8  B90300             mov cx,0x3
01c9eb  F7E1               mul cx
01c9ed  03D8               add bx,ax
01c9ef  C60703             mov byte [bx],0x3
01c9f2  C647160E           mov byte [bx+0x16],0xe
01c9f6  C6471701           mov byte [bx+0x17],0x1
01c9fa  C747188002         mov word [bx+0x18],0x280
01c9ff  C7471AC800         mov word [bx+0x1a],0xc8
01ca04  C6471C04           mov byte [bx+0x1c],0x4
01ca08  C6471D04           mov byte [bx+0x1d],0x4
01ca0c  C7471E00A0         mov word [bx+0x1e],0xa000
01ca11  C747200040         mov word [bx+0x20],0x4000
01ca16  C747220300         mov word [bx+0x22],0x3
01ca1b  C747240000         mov word [bx+0x24],0x0
01ca20  C747260000         mov word [bx+0x26],0x0
01ca25  BB3545             mov bx,0x4535
01ca28  B82800             mov ax,0x28
01ca2b  B90400             mov cx,0x4
01ca2e  F7E1               mul cx
01ca30  03D8               add bx,ax
01ca32  C60704             mov byte [bx],0x4
01ca35  C647160F           mov byte [bx+0x16],0xf
01ca39  C6471701           mov byte [bx+0x17],0x1
01ca3d  C747188002         mov word [bx+0x18],0x280
01ca42  C7471A5E01         mov word [bx+0x1a],0x15e
01ca47  C6471C01           mov byte [bx+0x1c],0x1
01ca4b  C6471D02           mov byte [bx+0x1d],0x2
01ca4f  C7471E00A0         mov word [bx+0x1e],0xa000
01ca54  C747200080         mov word [bx+0x20],0x8000
01ca59  C747220000         mov word [bx+0x22],0x0
01ca5e  C747240000         mov word [bx+0x24],0x0
01ca63  C747260000         mov word [bx+0x26],0x0
01ca68  BB3545             mov bx,0x4535
01ca6b  B82800             mov ax,0x28
01ca6e  B90500             mov cx,0x5
01ca71  F7E1               mul cx
01ca73  03D8               add bx,ax
01ca75  C60705             mov byte [bx],0x5
01ca78  C6471610           mov byte [bx+0x16],0x10
01ca7c  C6471701           mov byte [bx+0x17],0x1
01ca80  C747188002         mov word [bx+0x18],0x280
01ca85  C7471A5E01         mov word [bx+0x1a],0x15e
01ca8a  C6471C04           mov byte [bx+0x1c],0x4
01ca8e  C6471D02           mov byte [bx+0x1d],0x2
01ca92  C7471E00A0         mov word [bx+0x1e],0xa000
01ca97  C747200080         mov word [bx+0x20],0x8000
01ca9c  C747220300         mov word [bx+0x22],0x3
01caa1  C747240000         mov word [bx+0x24],0x0
01caa6  C747260000         mov word [bx+0x26],0x0
01caab  BB3545             mov bx,0x4535
01caae  B82800             mov ax,0x28
01cab1  B90600             mov cx,0x6
01cab4  F7E1               mul cx
01cab6  03D8               add bx,ax
01cab8  C60706             mov byte [bx],0x6
01cabb  C6471611           mov byte [bx+0x16],0x11
01cabf  C6471701           mov byte [bx+0x17],0x1
01cac3  C747188002         mov word [bx+0x18],0x280
01cac8  C7471AE001         mov word [bx+0x1a],0x1e0
01cacd  C6471C01           mov byte [bx+0x1c],0x1
01cad1  C6471D01           mov byte [bx+0x1d],0x1
01cad5  C7471E00A0         mov word [bx+0x1e],0xa000
01cada  C747200000         mov word [bx+0x20],0x0
01cadf  C747220000         mov word [bx+0x22],0x0
01cae4  C747240000         mov word [bx+0x24],0x0
01cae9  C747260000         mov word [bx+0x26],0x0
01caee  BB3545             mov bx,0x4535
01caf1  B82800             mov ax,0x28
01caf4  B90700             mov cx,0x7
01caf7  F7E1               mul cx
01caf9  03D8               add bx,ax
01cafb  C60707             mov byte [bx],0x7
01cafe  C6471612           mov byte [bx+0x16],0x12
01cb02  C6471701           mov byte [bx+0x17],0x1
01cb06  C747188002         mov word [bx+0x18],0x280
01cb0b  C7471AE001         mov word [bx+0x1a],0x1e0
01cb10  C6471C04           mov byte [bx+0x1c],0x4
01cb14  C6471D01           mov byte [bx+0x1d],0x1
01cb18  C7471E00A0         mov word [bx+0x1e],0xa000
01cb1d  C747200000         mov word [bx+0x20],0x0
01cb22  C747220400         mov word [bx+0x22],0x4
01cb27  C747240000         mov word [bx+0x24],0x0
01cb2c  C747260000         mov word [bx+0x26],0x0
01cb31  BB3545             mov bx,0x4535
01cb34  B82800             mov ax,0x28
01cb37  B90800             mov cx,0x8
01cb3a  F7E1               mul cx
01cb3c  03D8               add bx,ax
01cb3e  C60708             mov byte [bx],0x8
01cb41  C6471613           mov byte [bx+0x16],0x13
01cb45  C6471708           mov byte [bx+0x17],0x8
01cb49  C747184001         mov word [bx+0x18],0x140
01cb4e  C7471AC800         mov word [bx+0x1a],0xc8
01cb53  C6471C01           mov byte [bx+0x1c],0x1
01cb57  C6471D01           mov byte [bx+0x1d],0x1
01cb5b  C7471E00A0         mov word [bx+0x1e],0xa000
01cb60  C747200000         mov word [bx+0x20],0x0
01cb65  C747220500         mov word [bx+0x22],0x5
01cb6a  C747240000         mov word [bx+0x24],0x0
01cb6f  C747260000         mov word [bx+0x26],0x0
01cb74  BB3545             mov bx,0x4535
01cb77  B82800             mov ax,0x28
01cb7a  B90900             mov cx,0x9
01cb7d  F7E1               mul cx
01cb7f  03D8               add bx,ax
01cb81  C60709             mov byte [bx],0x9
01cb84  C6471600           mov byte [bx+0x16],0x0
01cb88  C6471701           mov byte [bx+0x17],0x1
01cb8c  C74718D002         mov word [bx+0x18],0x2d0
01cb91  C7471A5C01         mov word [bx+0x1a],0x15c
01cb96  C6471C01           mov byte [bx+0x1c],0x1
01cb9a  C6471D02           mov byte [bx+0x1d],0x2
01cb9e  C7471E00B0         mov word [bx+0x1e],0xb000
01cba3  C747200080         mov word [bx+0x20],0x8000
01cba8  C747220000         mov word [bx+0x22],0x0
01cbad  C747240000         mov word [bx+0x24],0x0
01cbb2  C747260000         mov word [bx+0x26],0x0
01cbb7  BB3545             mov bx,0x4535
01cbba  B82800             mov ax,0x28
01cbbd  B90A00             mov cx,0xa
01cbc0  F7E1               mul cx
01cbc2  03D8               add bx,ax
01cbc4  C6070A             mov byte [bx],0xa
01cbc7  C6471629           mov byte [bx+0x16],0x29
01cbcb  C6471701           mov byte [bx+0x17],0x1
01cbcf  C747182003         mov word [bx+0x18],0x320
01cbd4  C7471A5802         mov word [bx+0x1a],0x258
01cbd9  C6471C04           mov byte [bx+0x1c],0x4
01cbdd  C6471D01           mov byte [bx+0x1d],0x1
01cbe1  C7471E00A0         mov word [bx+0x1e],0xa000
01cbe6  C747200000         mov word [bx+0x20],0x0
01cbeb  C747220400         mov word [bx+0x22],0x4
01cbf0  C747240000         mov word [bx+0x24],0x0
01cbf5  C747260000         mov word [bx+0x26],0x0
01cbfa  BB3545             mov bx,0x4535
01cbfd  B82800             mov ax,0x28
01cc00  B90B00             mov cx,0xb
01cc03  F7E1               mul cx
01cc05  03D8               add bx,ax
01cc07  C6070B             mov byte [bx],0xb
01cc0a  C647162D           mov byte [bx+0x16],0x2d
01cc0e  C6471708           mov byte [bx+0x17],0x8
01cc12  C747188002         mov word [bx+0x18],0x280
01cc17  C7471A5E01         mov word [bx+0x1a],0x15e
01cc1c  C6471C01           mov byte [bx+0x1c],0x1
01cc20  C6471D01           mov byte [bx+0x1d],0x1
01cc24  C7471E00A0         mov word [bx+0x1e],0xa000
01cc29  C747200000         mov word [bx+0x20],0x0
01cc2e  C747220500         mov word [bx+0x22],0x5
01cc33  C747240000         mov word [bx+0x24],0x0
01cc38  C747260000         mov word [bx+0x26],0x0
01cc3d  BB3545             mov bx,0x4535
01cc40  B82800             mov ax,0x28
01cc43  B90C00             mov cx,0xc
01cc46  F7E1               mul cx
01cc48  03D8               add bx,ax
01cc4a  C6070C             mov byte [bx],0xc
01cc4d  C647162E           mov byte [bx+0x16],0x2e
01cc51  C6471708           mov byte [bx+0x17],0x8
01cc55  C747188002         mov word [bx+0x18],0x280
01cc5a  C7471AE001         mov word [bx+0x1a],0x1e0
01cc5f  C6471C01           mov byte [bx+0x1c],0x1
01cc63  C6471D01           mov byte [bx+0x1d],0x1
01cc67  C7471E00A0         mov word [bx+0x1e],0xa000
01cc6c  C747200000         mov word [bx+0x20],0x0
01cc71  C747220500         mov word [bx+0x22],0x5
01cc76  C747240000         mov word [bx+0x24],0x0
01cc7b  C747260000         mov word [bx+0x26],0x0
01cc80  BB3545             mov bx,0x4535
01cc83  B82800             mov ax,0x28
01cc86  B90D00             mov cx,0xd
01cc89  F7E1               mul cx
01cc8b  03D8               add bx,ax
01cc8d  C6070D             mov byte [bx],0xd
01cc90  C6471630           mov byte [bx+0x16],0x30
01cc94  C6471708           mov byte [bx+0x17],0x8
01cc98  C747182003         mov word [bx+0x18],0x320
01cc9d  C7471A5802         mov word [bx+0x1a],0x258
01cca2  C6471C01           mov byte [bx+0x1c],0x1
01cca6  C6471D01           mov byte [bx+0x1d],0x1
01ccaa  C7471E00A0         mov word [bx+0x1e],0xa000
01ccaf  C747200000         mov word [bx+0x20],0x0
01ccb4  C747220500         mov word [bx+0x22],0x5
01ccb9  C747240000         mov word [bx+0x24],0x0
01ccbe  C747260000         mov word [bx+0x26],0x0
01ccc3  BB3545             mov bx,0x4535
01ccc6  B82800             mov ax,0x28
01ccc9  B90E00             mov cx,0xe
01cccc  F7E1               mul cx
01ccce  03D8               add bx,ax
01ccd0  C6070E             mov byte [bx],0xe
01ccd3  C6471658           mov byte [bx+0x16],0x58
01ccd7  C6471701           mov byte [bx+0x17],0x1
01ccdb  C747182003         mov word [bx+0x18],0x320
01cce0  C7471A5802         mov word [bx+0x1a],0x258
01cce5  C6471C04           mov byte [bx+0x1c],0x4
01cce9  C6471D01           mov byte [bx+0x1d],0x1
01cced  C7471E00A0         mov word [bx+0x1e],0xa000
01ccf2  C747200000         mov word [bx+0x20],0x0
01ccf7  C747220400         mov word [bx+0x22],0x4
01ccfc  C747240000         mov word [bx+0x24],0x0
01cd01  C747260000         mov word [bx+0x26],0x0
01cd06  BB3545             mov bx,0x4535
01cd09  B82800             mov ax,0x28
01cd0c  B90F00             mov cx,0xf
01cd0f  F7E1               mul cx
01cd11  03D8               add bx,ax
01cd13  C6070F             mov byte [bx],0xf
01cd16  C6471659           mov byte [bx+0x16],0x59
01cd1a  C6471701           mov byte [bx+0x17],0x1
01cd1e  C747182003         mov word [bx+0x18],0x320
01cd23  C7471A5802         mov word [bx+0x1a],0x258
01cd28  C6471C01           mov byte [bx+0x1c],0x1
01cd2c  C6471D01           mov byte [bx+0x1d],0x1
01cd30  C7471E00A0         mov word [bx+0x1e],0xa000
01cd35  C747200000         mov word [bx+0x20],0x0
01cd3a  C747220000         mov word [bx+0x22],0x0
01cd3f  C747240000         mov word [bx+0x24],0x0
01cd44  C747260000         mov word [bx+0x26],0x0
01cd49  BB3545             mov bx,0x4535
01cd4c  B82800             mov ax,0x28
01cd4f  B91000             mov cx,0x10
01cd52  F7E1               mul cx
01cd54  03D8               add bx,ax
01cd56  C60710             mov byte [bx],0x10
01cd59  C647165E           mov byte [bx+0x16],0x5e
01cd5d  C6471708           mov byte [bx+0x17],0x8
01cd61  C747188002         mov word [bx+0x18],0x280
01cd66  C7471A9001         mov word [bx+0x1a],0x190
01cd6b  C6471C01           mov byte [bx+0x1c],0x1
01cd6f  C6471D01           mov byte [bx+0x1d],0x1
01cd73  C7471E00A0         mov word [bx+0x1e],0xa000
01cd78  C747200000         mov word [bx+0x20],0x0
01cd7d  C747220500         mov word [bx+0x22],0x5
01cd82  C747240000         mov word [bx+0x24],0x0
01cd87  C747260000         mov word [bx+0x26],0x0
01cd8c  BB3545             mov bx,0x4535
01cd8f  B82800             mov ax,0x28
01cd92  B91100             mov cx,0x11
01cd95  F7E1               mul cx
01cd97  03D8               add bx,ax
01cd99  C60711             mov byte [bx],0x11
01cd9c  C647165F           mov byte [bx+0x16],0x5f
01cda0  C6471708           mov byte [bx+0x17],0x8
01cda4  C747188002         mov word [bx+0x18],0x280
01cda9  C7471AE001         mov word [bx+0x1a],0x1e0
01cdae  C6471C01           mov byte [bx+0x1c],0x1
01cdb2  C6471D01           mov byte [bx+0x1d],0x1
01cdb6  C7471E00A0         mov word [bx+0x1e],0xa000
01cdbb  C747200000         mov word [bx+0x20],0x0
01cdc0  C747220500         mov word [bx+0x22],0x5
01cdc5  C747240000         mov word [bx+0x24],0x0
01cdca  C747260000         mov word [bx+0x26],0x0
01cdcf  BB3545             mov bx,0x4535
01cdd2  B82800             mov ax,0x28
01cdd5  B91200             mov cx,0x12
01cdd8  F7E1               mul cx
01cdda  03D8               add bx,ax
01cddc  C60712             mov byte [bx],0x12
01cddf  C6471616           mov byte [bx+0x16],0x16
01cde3  C6471701           mov byte [bx+0x17],0x1
01cde7  C747182003         mov word [bx+0x18],0x320
01cdec  C7471A5802         mov word [bx+0x1a],0x258
01cdf1  C6471C04           mov byte [bx+0x1c],0x4
01cdf5  C6471D01           mov byte [bx+0x1d],0x1
01cdf9  C7471E00A0         mov word [bx+0x1e],0xa000
01cdfe  C747200000         mov word [bx+0x20],0x0
01ce03  C747220400         mov word [bx+0x22],0x4
01ce08  C747240000         mov word [bx+0x24],0x0
01ce0d  C747260000         mov word [bx+0x26],0x0
01ce12  BB3545             mov bx,0x4535
01ce15  B82800             mov ax,0x28
01ce18  B91300             mov cx,0x13
01ce1b  F7E1               mul cx
01ce1d  03D8               add bx,ax
01ce1f  C60713             mov byte [bx],0x13
01ce22  C647161A           mov byte [bx+0x16],0x1a
01ce26  C6471708           mov byte [bx+0x17],0x8
01ce2a  C747188002         mov word [bx+0x18],0x280
01ce2f  C7471A9001         mov word [bx+0x1a],0x190
01ce34  C6471C01           mov byte [bx+0x1c],0x1
01ce38  C6471D01           mov byte [bx+0x1d],0x1
01ce3c  C7471E00A0         mov word [bx+0x1e],0xa000
01ce41  C747200000         mov word [bx+0x20],0x0
01ce46  C747220500         mov word [bx+0x22],0x5
01ce4b  C747240000         mov word [bx+0x24],0x0
01ce50  C747260000         mov word [bx+0x26],0x0
01ce55  BB3545             mov bx,0x4535
01ce58  B82800             mov ax,0x28
01ce5b  B91400             mov cx,0x14
01ce5e  F7E1               mul cx
01ce60  03D8               add bx,ax
01ce62  C60714             mov byte [bx],0x14
01ce65  C647161B           mov byte [bx+0x16],0x1b
01ce69  C6471708           mov byte [bx+0x17],0x8
01ce6d  C747188002         mov word [bx+0x18],0x280
01ce72  C7471AE001         mov word [bx+0x1a],0x1e0
01ce77  C6471C01           mov byte [bx+0x1c],0x1
01ce7b  C6471D01           mov byte [bx+0x1d],0x1
01ce7f  C7471E00A0         mov word [bx+0x1e],0xa000
01ce84  C747200000         mov word [bx+0x20],0x0
01ce89  C747220500         mov word [bx+0x22],0x5
01ce8e  C747240000         mov word [bx+0x24],0x0
01ce93  C747260000         mov word [bx+0x26],0x0
01ce98  BB3545             mov bx,0x4535
01ce9b  B82800             mov ax,0x28
01ce9e  B91500             mov cx,0x15
01cea1  F7E1               mul cx
01cea3  03D8               add bx,ax
01cea5  C60715             mov byte [bx],0x15
01cea8  C647161D           mov byte [bx+0x16],0x1d
01ceac  C6471708           mov byte [bx+0x17],0x8
01ceb0  C747182003         mov word [bx+0x18],0x320
01ceb5  C7471A5802         mov word [bx+0x1a],0x258
01ceba  C6471C01           mov byte [bx+0x1c],0x1
01cebe  C6471D01           mov byte [bx+0x1d],0x1
01cec2  C7471E00A0         mov word [bx+0x1e],0xa000
01cec7  C747200000         mov word [bx+0x20],0x0
01cecc  C747220500         mov word [bx+0x22],0x5
01ced1  C747240000         mov word [bx+0x24],0x0
01ced6  C747260000         mov word [bx+0x26],0x0
01cedb  BE5840             mov si,0x4058
01cede  C60445             mov byte [si],0x45
01cee1  46                 inc si
01cee2  C6044D             mov byte [si],0x4d
01cee5  46                 inc si
01cee6  C6044D             mov byte [si],0x4d
01cee9  46                 inc si
01ceea  C60458             mov byte [si],0x58
01ceed  46                 inc si
01ceee  C60458             mov byte [si],0x58
01cef1  46                 inc si
01cef2  C60458             mov byte [si],0x58
01cef5  46                 inc si
01cef6  C60458             mov byte [si],0x58
01cef9  46                 inc si
01cefa  C60400             mov byte [si],0x0
01cefd  46                 inc si
01cefe  BEA548             mov si,0x48a5
01cf01  C60435             mov byte [si],0x35
01cf04  46                 inc si
01cf05  C6042D             mov byte [si],0x2d
01cf08  46                 inc si
01cf09  C6042E             mov byte [si],0x2e
01cf0c  46                 inc si
01cf0d  C60407             mov byte [si],0x7
01cf10  46                 inc si
01cf11  C6045B             mov byte [si],0x5b
01cf14  46                 inc si
01cf15  C60402             mov byte [si],0x2
01cf18  46                 inc si
01cf19  C60457             mov byte [si],0x57
01cf1c  46                 inc si
01cf1d  C60457             mov byte [si],0x57
01cf20  46                 inc si
01cf21  C60402             mov byte [si],0x2
01cf24  46                 inc si
01cf25  C60403             mov byte [si],0x3
01cf28  46                 inc si
01cf29  C60400             mov byte [si],0x0
01cf2c  46                 inc si
01cf2d  C60400             mov byte [si],0x0
01cf30  46                 inc si
01cf31  BEB148             mov si,0x48b1
01cf34  C60461             mov byte [si],0x61
01cf37  46                 inc si
01cf38  C60450             mov byte [si],0x50
01cf3b  46                 inc si
01cf3c  C60452             mov byte [si],0x52
01cf3f  46                 inc si
01cf40  C6040F             mov byte [si],0xf
01cf43  46                 inc si
01cf44  C60419             mov byte [si],0x19
01cf47  46                 inc si
01cf48  C60406             mov byte [si],0x6
01cf4b  46                 inc si
01cf4c  C60419             mov byte [si],0x19
01cf4f  46                 inc si
01cf50  C60419             mov byte [si],0x19
01cf53  46                 inc si
01cf54  C60402             mov byte [si],0x2
01cf57  46                 inc si
01cf58  C6040D             mov byte [si],0xd
01cf5b  46                 inc si
01cf5c  C6040B             mov byte [si],0xb
01cf5f  46                 inc si
01cf60  C6040C             mov byte [si],0xc
01cf63  46                 inc si
01cf64  8B46FE             mov ax,[bp-0x2]
01cf67  5F                 pop di
01cf68  5E                 pop si
01cf69  07                 pop es
01cf6a  1F                 pop ds
01cf6b  8BE5               mov sp,bp
01cf6d  5D                 pop bp
01cf6e  CB                 retf
01cf6f  50                 push ax
01cf70  3C02               cmp al,0x2
01cf72  740D               jz 0x1cf81
01cf74  BEB148             mov si,0x48b1
01cf77  BB2007             mov bx,0x720
01cf7a  53                 push bx
01cf7b  BBD007             mov bx,0x7d0
01cf7e  53                 push bx
01cf7f  EB0B               jmp short 0xcf8c
01cf81  BEA548             mov si,0x48a5
01cf84  BB0000             mov bx,0x0
01cf87  53                 push bx
01cf88  BB0040             mov bx,0x4000
01cf8b  53                 push bx
01cf8c  8AE0               mov ah,al
01cf8e  8AC4               mov al,ah
01cf90  BAB803             mov dx,0x3b8
01cf93  EE                 out dx,al
01cf94  B90C00             mov cx,0xc
01cf97  32E4               xor ah,ah
01cf99  FC                 cld
01cf9a  8AC4               mov al,ah
01cf9c  BAB403             mov dx,0x3b4
01cf9f  EE                 out dx,al
01cfa0  AC                 lodsb
01cfa1  8AD8               mov bl,al
01cfa3  8AC3               mov al,bl
01cfa5  BAB503             mov dx,0x3b5
01cfa8  EE                 out dx,al
01cfa9  FEC4               inc ah
01cfab  E2ED               loop 0xcf9a
01cfad  59                 pop cx
01cfae  B800B0             mov ax,0xb000
01cfb1  8EC0               mov es,ax
01cfb3  33FF               xor di,di
01cfb5  58                 pop ax
01cfb6  F3AB               rep stosw
01cfb8  5B                 pop bx
01cfb9  80C308             add bl,0x8
01cfbc  8AC3               mov al,bl
01cfbe  BAB803             mov dx,0x3b8
01cfc1  EE                 out dx,al
01cfc2  CB                 retf
01cfc3  55                 push bp
01cfc4  8BEC               mov bp,sp
01cfc6  83EC02             sub sp,byte +0x2
01cfc9  1E                 push ds
01cfca  06                 push es
01cfcb  56                 push si
01cfcc  57                 push di
01cfcd  B83427             mov ax,0x2734
01cfd0  8ED8               mov ds,ax
01cfd2  8B4606             mov ax,[bp+0x6]
01cfd5  3D0300             cmp ax,0x3
01cfd8  7408               jz 0x1cfe2
01cfda  3D0100             cmp ax,0x1
01cfdd  7403               jz 0x1cfe2
01cfdf  B80100             mov ax,0x1
01cfe2  BABF03             mov dx,0x3bf
01cfe5  EE                 out dx,al
01cfe6  C746FE0000         mov word [bp-0x2],0x0
01cfeb  8B46FE             mov ax,[bp-0x2]
01cfee  5F                 pop di
01cfef  5E                 pop si
