010fb0  807EFF00           cmp byte [bp-0x1],0x0
010fb4  74B3               jz 0x20f69
010fb6  9ADB025216         call 0x1652:0x2db
010fbb  8BE5               mov sp,bp
010fbd  5D                 pop bp
010fbe  CB                 retf
010fbf  FF36F85D           push word [0x5df8]
010fc3  9ADA00AF1F         call 0x1faf:0xda
010fc8  B80A00             mov ax,0xa
010fcb  50                 push ax
010fcc  9A8200AF1F         call 0x1faf:0x82
010fd1  CB                 retf
010fd2  55                 push bp
010fd3  8BEC               mov bp,sp
010fd5  83EC08             sub sp,byte +0x8
010fd8  B80600             mov ax,0x6
010fdb  50                 push ax
010fdc  9A0C00AF1F         call 0x1faf:0xc
010fe1  837E0602           cmp word [bp+0x6],byte +0x2
010fe5  7515               jnz 0x10ffc
010fe7  803EBE6100         cmp byte [0x61be],0x0
010fec  7407               jz 0x10ff5
010fee  C746F8A317         mov word [bp-0x8],0x17a3
010ff3  EB05               jmp short 0xffa
010ff5  C746F8A217         mov word [bp-0x8],0x17a2
010ffa  EB13               jmp short 0x100f
010ffc  803EBE6100         cmp byte [0x61be],0x0
011001  7407               jz 0x1100a
011003  C746F8A517         mov word [bp-0x8],0x17a5
011008  EB05               jmp short 0x100f
01100a  C746F8A417         mov word [bp-0x8],0x17a4
01100f  FF76F8             push word [bp-0x8]
011012  9AAD05D215         call 0x15d2:0x5ad
011017  44                 inc sp
011018  44                 inc sp
011019  8956FC             mov [bp-0x4],dx
01101c  8946FA             mov [bp-0x6],ax
01101f  9A06035F0B         call 0xb5f:0x306
011024  8846FF             mov [bp-0x1],al
011027  C45EFA             les bx,[bp-0x6]
01102a  26FF7702           push word [es:bx+0x2]
01102e  26FF37             push word [es:bx]
011031  33C0               xor ax,ax
011033  50                 push ax
011034  33C0               xor ax,ax
011036  50                 push ax
011037  FF7606             push word [bp+0x6]
01103a  9A0800CE1F         call 0x1fce:0x8
01103f  807EFF00           cmp byte [bp-0x1],0x0
011043  7405               jz 0x1104a
011045  9A85065F0B         call 0xb5f:0x685
01104a  FF76F8             push word [bp-0x8]
01104d  9A                 db 0x9a
01104e  D6                 salc
01104f  06                 push es
