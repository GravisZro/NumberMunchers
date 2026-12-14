0242f0  5F                 pop di
0242f1  5E                 pop si
0242f2  8BE5               mov sp,bp
0242f4  5D                 pop bp
0242f5  CA1000             retf 0x10
0242f8  55                 push bp
0242f9  8BEC               mov bp,sp
0242fb  83EC1E             sub sp,byte +0x1e
0242fe  8B4606             mov ax,[bp+0x6]
024301  8946E2             mov [bp-0x1e],ax
024304  C45E08             les bx,[bp+0x8]
024307  8C46E6             mov [bp-0x1a],es
02430a  895EE4             mov [bp-0x1c],bx
02430d  8B460C             mov ax,[bp+0xc]
024310  0B460E             or ax,[bp+0xe]
024313  7507               jnz 0x2431c
024315  CD39               int 0x39
024317  06                 push es
024318  714C               jno 0x24366
02431a  EB07               jmp short 0x4323
02431c  C45E0C             les bx,[bp+0xc]
02431f  CD3C               int 0x3c
024321  DD07               fld qword [bx]
024323  CD39               int 0x39
024325  5E                 pop si
024326  E8CD3D             call 0x280f6
024329  8B460C             mov ax,[bp+0xc]
02432c  0B460E             or ax,[bp+0xe]
02432f  7507               jnz 0x24338
024331  CD39               int 0x39
024333  06                 push es
024334  704C               jo 0x24382
024336  EB07               jmp short 0x433f
024338  C45E10             les bx,[bp+0x10]
02433b  CD3C               int 0x3c
02433d  DD07               fld qword [bx]
02433f  CD39               int 0x39
024341  5E                 pop si
024342  F0CD3D             lock int 0x3d
024345  8B461A             mov ax,[bp+0x1a]
024348  8946FE             mov [bp-0x2],ax
02434b  8B4618             mov ax,[bp+0x18]
02434e  8946FC             mov [bp-0x4],ax
024351  8B4616             mov ax,[bp+0x16]
024354  8946FA             mov [bp-0x6],ax
024357  8B4614             mov ax,[bp+0x14]
02435a  8946F8             mov [bp-0x8],ax
02435d  16                 push ss
02435e  8D46E2             lea ax,[bp-0x1e]
024361  50                 push ax
024362  9A0F00A923         call 0x23a9:0xf
024367  59                 pop cx
024368  59                 pop cx
024369  0BC0               or ax,ax
02436b  753F               jnz 0x243ac
02436d  8B5E06             mov bx,[bp+0x6]
024370  4B                 dec bx
024371  D1E3               shl bx,1
024373  D1E3               shl bx,1
024375  FFB7224C           push word [bx+0x4c22]
024379  FFB7204C           push word [bx+0x4c20]
02437d  FF760A             push word [bp+0xa]
024380  FF7608             push word [bp+0x8]
024383  1E                 push ds
024384  B8634C             mov ax,0x4c63
024387  50                 push ax
024388  1E                 push ds
024389  B81C4E             mov ax,0x4e1c
02438c  50                 push ax
02438d  9A0F00EA25         call 0x25ea:0xf
024392  83C410             add sp,byte +0x10
024395  837E0603           cmp word [bp+0x6],byte +0x3
024399  7406               jz 0x243a1
02439b  837E0604           cmp word [bp+0x6],byte +0x4
02439f  7505               jnz 0x243a6
0243a1  B82200             mov ax,0x22
0243a4  EB03               jmp short 0x43a9
0243a6  B82100             mov ax,0x21
0243a9  A37F00             mov [0x7f],ax
0243ac  CD39               int 0x39
0243ae  46                 inc si
0243af  F8                 clc
