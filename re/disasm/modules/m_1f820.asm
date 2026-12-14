01f820  E55D               in ax,0x5d
01f822  CA0200             retf 0x2
01f825  00558B             add [di-0x75],dl
01f828  EC                 in al,dx
01f829  83EC36             sub sp,byte +0x36
01f82c  1E                 push ds
01f82d  06                 push es
01f82e  56                 push si
01f82f  57                 push di
01f830  B83427             mov ax,0x2734
01f833  8ED8               mov ds,ax
01f835  803E604001         cmp byte [0x4060],0x1
01f83a  7405               jz 0x1f841
01f83c  9A0801821F         call 0x1f82:0x108
01f841  9A5400FF1C         call 0x1cff:0x54
01f846  3D0000             cmp ax,0x0
01f849  7706               ja 0x1f851
01f84b  8946FE             mov [bp-0x2],ax
01f84e  E9CA00             jmp 0x1f91b
01f851  8946D8             mov [bp-0x28],ax
01f854  8B1E5640           mov bx,[0x4056]
01f858  895ECA             mov [bp-0x36],bx
01f85b  50                 push ax
01f85c  9A9A01651C         call 0x1c65:0x19a
01f861  8BFB               mov di,bx
01f863  8BC2               mov ax,dx
01f865  8EC0               mov es,ax
01f867  268B4504           mov ax,[es:di+0x4]
01f86b  50                 push ax
01f86c  268B4502           mov ax,[es:di+0x2]
01f870  50                 push ax
01f871  9ABD02231D         call 0x1d23:0x2bd
01f876  3D0000             cmp ax,0x0
01f879  7406               jz 0x1f881
01f87b  8946FE             mov [bp-0x2],ax
01f87e  E99A00             jmp 0x1f91b
01f881  8BC2               mov ax,dx
01f883  8ED8               mov ds,ax
01f885  8BF3               mov si,bx
01f887  8B5E0A             mov bx,[bp+0xa]
01f88a  32FF               xor bh,bh
01f88c  895E0A             mov [bp+0xa],bx
01f88f  3B5C24             cmp bx,[si+0x24]
01f892  7205               jc 0x1f899
01f894  3B5C26             cmp bx,[si+0x26]
01f897  7607               jna 0x1f8a0
01f899  C746FE2DF8         mov word [bp-0x2],0xf82d
01f89e  EB7B               jmp short 0xf91b
01f8a0  2B5C24             sub bx,[si+0x24]
01f8a3  D1E3               shl bx,1
01f8a5  53                 push bx
01f8a6  035C44             add bx,[si+0x44]
01f8a9  8B07               mov ax,[bx]
01f8ab  8946DC             mov [bp-0x24],ax
01f8ae  5B                 pop bx
01f8af  035C48             add bx,[si+0x48]
01f8b2  8B444C             mov ax,[si+0x4c]
01f8b5  0307               add ax,[bx]
01f8b7  8946DE             mov [bp-0x22],ax
01f8ba  837EDC00           cmp word [bp-0x24],byte +0x0
01f8be  7F07               jg 0x1f8c7
01f8c0  C746FE2DF8         mov word [bp-0x2],0xf82d
01f8c5  EB54               jmp short 0xf91b
01f8c7  268B4508           mov ax,[es:di+0x8]
01f8cb  8946D4             mov [bp-0x2c],ax
01f8ce  268B450A           mov ax,[es:di+0xa]
01f8d2  8946D2             mov [bp-0x2e],ax
01f8d5  268B450E           mov ax,[es:di+0xe]
01f8d9  8946D0             mov [bp-0x30],ax
01f8dc  268B4510           mov ax,[es:di+0x10]
01f8e0  8946D6             mov [bp-0x2a],ax
01f8e3  8B4452             mov ax,[si+0x52]
01f8e6  2B442E             sub ax,[si+0x2e]
01f8e9  26034512           add ax,[es:di+0x12]
01f8ed  8946CE             mov [bp-0x32],ax
01f8f0  9A4000651C         call 0x1c65:0x40
01f8f5  3D0000             cmp ax,0x0
01f8f8  7D05               jnl 0x1f8ff
01f8fa  8946FE             mov [bp-0x2],ax
01f8fd  EB1C               jmp short 0xf91b
01f8ff  50                 push ax
01f900  9A0701651C         call 0x1c65:0x107
01f905  3D0000             cmp ax,0x0
01f908  7307               jnc 0x1f911
01f90a  C746FE19FC         mov word [bp-0x2],0xfc19
01f90f  EB0A               jmp short 0xf91b
01f911  8BF8               mov di,ax
01f913  8BC2               mov ax,dx
01f915  8EC0               mov es,ax
01f917  26FF6D24           jmp far [es:di+0x24]
01f91b  8B46FE             mov ax,[bp-0x2]
01f91e  5F                 pop di
01f91f  5E                 pop si
01f920  07                 pop es
01f921  1F                 pop ds
01f922  8BE5               mov sp,bp
01f924  5D                 pop bp
01f925  CA0600             retf 0x6
01f928  B80000             mov ax,0x0
01f92b  50                 push ax
01f92c  9A0701651C         call 0x1c65:0x107
01f931  8BD8               mov bx,ax
01f933  C747240A00         mov word [bx+0x24],0xa
01f938  C74726D11D         mov word [bx+0x26],0x1dd1
01f93d  B80100             mov ax,0x1
01f940  50                 push ax
01f941  9A0701651C         call 0x1c65:0x107
01f946  8BD8               mov bx,ax
01f948  C74724CA03         mov word [bx+0x24],0x3ca
01f94d  C74726D11D         mov word [bx+0x26],0x1dd1
01f952  B80200             mov ax,0x2
01f955  50                 push ax
01f956  9A0701651C         call 0x1c65:0x107
01f95b  8BD8               mov bx,ax
01f95d  C747240800         mov word [bx+0x24],0x8
01f962  C74726371E         mov word [bx+0x26],0x1e37
01f967  B80300             mov ax,0x3
01f96a  50                 push ax
01f96b  9A0701651C         call 0x1c65:0x107
01f970  8BD8               mov bx,ax
01f972  C747240800         mov word [bx+0x24],0x8
01f977  C74726371E         mov word [bx+0x26],0x1e37
01f97c  B80400             mov ax,0x4
01f97f  50                 push ax
01f980  9A0701651C         call 0x1c65:0x107
01f985  8BD8               mov bx,ax
01f987  C747240800         mov word [bx+0x24],0x8
01f98c  C74726371E         mov word [bx+0x26],0x1e37
01f991  B80500             mov ax,0x5
01f994  50                 push ax
01f995  9A0701651C         call 0x1c65:0x107
01f99a  8BD8               mov bx,ax
01f99c  C747240800         mov word [bx+0x24],0x8
01f9a1  C74726371E         mov word [bx+0x26],0x1e37
01f9a6  B80600             mov ax,0x6
01f9a9  50                 push ax
01f9aa  9A0701651C         call 0x1c65:0x107
01f9af  8BD8               mov bx,ax
01f9b1  C747240800         mov word [bx+0x24],0x8
01f9b6  C74726371E         mov word [bx+0x26],0x1e37
01f9bb  B80700             mov ax,0x7
01f9be  50                 push ax
01f9bf  9A0701651C         call 0x1c65:0x107
01f9c4  8BD8               mov bx,ax
01f9c6  C747240800         mov word [bx+0x24],0x8
01f9cb  C74726371E         mov word [bx+0x26],0x1e37
01f9d0  B80800             mov ax,0x8
01f9d3  50                 push ax
01f9d4  9A0701651C         call 0x1c65:0x107
01f9d9  8BD8               mov bx,ax
01f9db  C747240A00         mov word [bx+0x24],0xa
01f9e0  C74726641E         mov word [bx+0x26],0x1e64
01f9e5  B80900             mov ax,0x9
01f9e8  50                 push ax
01f9e9  9A0701651C         call 0x1c65:0x107
01f9ee  8BD8               mov bx,ax
01f9f0  C747240200         mov word [bx+0x24],0x2
01f9f5  C74726811E         mov word [bx+0x26],0x1e81
01f9fa  B80A00             mov ax,0xa
01f9fd  50                 push ax
01f9fe  9A0701651C         call 0x1c65:0x107
01fa03  8BD8               mov bx,ax
01fa05  C747240800         mov word [bx+0x24],0x8
01fa0a  C74726371E         mov word [bx+0x26],0x1e37
01fa0f  B80B00             mov ax,0xb
01fa12  50                 push ax
01fa13  9A0701651C         call 0x1c65:0x107
01fa18  8BD8               mov bx,ax
01fa1a  C747240200         mov word [bx+0x24],0x2
01fa1f  C74726D71E         mov word [bx+0x26],0x1ed7
01fa24  B80C00             mov ax,0xc
01fa27  50                 push ax
01fa28  9A0701651C         call 0x1c65:0x107
01fa2d  8BD8               mov bx,ax
01fa2f  C747240200         mov word [bx+0x24],0x2
01fa34  C74726D71E         mov word [bx+0x26],0x1ed7
01fa39  B80D00             mov ax,0xd
01fa3c  50                 push ax
01fa3d  9A0701651C         call 0x1c65:0x107
01fa42  8BD8               mov bx,ax
01fa44  C747240200         mov word [bx+0x24],0x2
01fa49  C74726D71E         mov word [bx+0x26],0x1ed7
01fa4e  B80E00             mov ax,0xe
01fa51  50                 push ax
01fa52  9A0701651C         call 0x1c65:0x107
01fa57  8BD8               mov bx,ax
01fa59  C747240800         mov word [bx+0x24],0x8
01fa5e  C74726371E         mov word [bx+0x26],0x1e37
01fa63  B80F00             mov ax,0xf
01fa66  50                 push ax
01fa67  9A0701651C         call 0x1c65:0x107
01fa6c  8BD8               mov bx,ax
01fa6e  C747240800         mov word [bx+0x24],0x8
01fa73  C74726371E         mov word [bx+0x26],0x1e37
01fa78  B81000             mov ax,0x10
01fa7b  50                 push ax
01fa7c  9A0701651C         call 0x1c65:0x107
01fa81  8BD8               mov bx,ax
01fa83  C747242300         mov word [bx+0x24],0x23
01fa88  C74726AF1E         mov word [bx+0x26],0x1eaf
01fa8d  B81100             mov ax,0x11
01fa90  50                 push ax
01fa91  9A0701651C         call 0x1c65:0x107
01fa96  8BD8               mov bx,ax
01fa98  C747242300         mov word [bx+0x24],0x23
01fa9d  C74726AF1E         mov word [bx+0x26],0x1eaf
01faa2  B81200             mov ax,0x12
01faa5  50                 push ax
01faa6  9A0701651C         call 0x1c65:0x107
01faab  8BD8               mov bx,ax
01faad  C747240800         mov word [bx+0x24],0x8
01fab2  C74726371E         mov word [bx+0x26],0x1e37
01fab7  B81300             mov ax,0x13
01faba  50                 push ax
01fabb  9A0701651C         call 0x1c65:0x107
01fac0  8BD8               mov bx,ax
01fac2  C747245600         mov word [bx+0x24],0x56
01fac7  C74726081F         mov word [bx+0x26],0x1f08
01facc  B81400             mov ax,0x14
01facf  50                 push ax
01fad0  9A0701651C         call 0x1c65:0x107
01fad5  8BD8               mov bx,ax
01fad7  C747245600         mov word [bx+0x24],0x56
01fadc  C74726081F         mov word [bx+0x26],0x1f08
01fae1  B81500             mov ax,0x15
01fae4  50                 push ax
01fae5  9A0701651C         call 0x1c65:0x107
01faea  8BD8               mov bx,ax
01faec  C7                 db 0xc7
01faed  47                 inc di
01faee  2456               and al,0x56
