01a250  5D                 pop bp
01a251  CA0800             retf 0x8
01a254  55                 push bp
01a255  8BEC               mov bp,sp
01a257  83EC26             sub sp,byte +0x26
01a25a  1E                 push ds
01a25b  06                 push es
01a25c  56                 push si
01a25d  57                 push di
01a25e  B83427             mov ax,0x2734
01a261  8ED8               mov ds,ax
01a263  803EE43601         cmp byte [0x36e4],0x1
01a268  7405               jz 0x1a26f
01a26a  9A0801251A         call 0x1a25:0x108
01a26f  A12C2E             mov ax,[0x2e2c]
01a272  8946FC             mov [bp-0x4],ax
01a275  8B4616             mov ax,[bp+0x16]
01a278  3D0000             cmp ax,0x0
01a27b  7402               jz 0x1a27f
01a27d  EB61               jmp short 0xa2e0
01a27f  8B5614             mov dx,[bp+0x14]
01a282  8956DE             mov [bp-0x22],dx
01a285  B44C               mov ah,0x4c
01a287  CD67               int 0x67
01a289  0AE4               or ah,ah
01a28b  7408               jz 0x1a295
01a28d  C746FEEAFF         mov word [bp-0x2],0xffea
01a292  E9B600             jmp 0x1a34b
01a295  895EDC             mov [bp-0x24],bx
01a298  33C0               xor ax,ax
01a29a  8946DA             mov [bp-0x26],ax
01a29d  8B4EDC             mov cx,[bp-0x24]
01a2a0  B8FFFF             mov ax,0xffff
01a2a3  83F904             cmp cx,byte +0x4
01a2a6  7603               jna 0x1a2ab
01a2a8  B90400             mov cx,0x4
01a2ab  8B56DE             mov dx,[bp-0x22]
01a2ae  8B5EDA             mov bx,[bp-0x26]
01a2b1  FF46DA             inc word [bp-0x26]
01a2b4  40                 inc ax
01a2b5  50                 push ax
01a2b6  B444               mov ah,0x44
01a2b8  CD67               int 0x67
01a2ba  0AE4               or ah,ah
01a2bc  58                 pop ax
01a2bd  E1EC               loope 0xa2ab
01a2bf  7408               jz 0x1a2c9
01a2c1  C746FEEAFF         mov word [bp-0x2],0xffea
01a2c6  E98200             jmp 0x1a34b
01a2c9  B441               mov ah,0x41
01a2cb  CD67               int 0x67
01a2cd  0AE4               or ah,ah
01a2cf  7407               jz 0x1a2d8
01a2d1  C746FEEAFF         mov word [bp-0x2],0xffea
01a2d6  EB73               jmp short 0xa34b
01a2d8  8BC3               mov ax,bx
01a2da  8ED8               mov ds,ax
01a2dc  33F6               xor si,si
01a2de  EB08               jmp short 0xa2e8
01a2e0  8B4616             mov ax,[bp+0x16]
01a2e3  8ED8               mov ds,ax
01a2e5  8B7614             mov si,[bp+0x14]
01a2e8  8A04               mov al,[si]
01a2ea  3C0A               cmp al,0xa
01a2ec  7407               jz 0x1a2f5
01a2ee  C746FEFBFF         mov word [bp-0x2],0xfffb
01a2f3  EB56               jmp short 0xa34b
01a2f5  9ADE00C916         call 0x16c9:0xde
01a2fa  3D0000             cmp ax,0x0
01a2fd  7D05               jnl 0x1a304
01a2ff  8946FE             mov [bp-0x2],ax
01a302  EB47               jmp short 0xa34b
01a304  50                 push ax
01a305  9A9F01C916         call 0x16c9:0x19f
01a30a  3D0000             cmp ax,0x0
01a30d  7307               jnc 0x1a316
01a30f  C746FE19FC         mov word [bp-0x2],0xfc19
01a314  EB35               jmp short 0xa34b
01a316  8BF8               mov di,ax
01a318  8BC2               mov ax,dx
01a31a  8EC0               mov es,ax
01a31c  837EFC01           cmp word [bp-0x4],byte +0x1
01a320  7519               jnz 0x1a33b
01a322  26803D09           cmp byte [es:di],0x9
01a326  7413               jz 0x1a33b
01a328  55                 push bp
01a329  B40F               mov ah,0xf
01a32b  CD10               int 0x10
01a32d  5D                 pop bp
01a32e  263A4516           cmp al,[es:di+0x16]
01a332  7407               jz 0x1a33b
01a334  C746FEF9FF         mov word [bp-0x2],0xfff9
01a339  EB10               jmp short 0xa34b
01a33b  8A4441             mov al,[si+0x41]
01a33e  8846E8             mov [bp-0x18],al
01a341  8B4442             mov ax,[si+0x42]
01a344  8946EA             mov [bp-0x16],ax
01a347  26FF6D2C           jmp far [es:di+0x2c]
01a34b  8B46FE             mov ax,[bp-0x2]
01a34e  5F                 pop di
01a34f  5E                 pop si
01a350  07                 pop es
01a351  1F                 pop ds
01a352  8BE5               mov sp,bp
01a354  5D                 pop bp
01a355  CA1200             retf 0x12
01a358  B80000             mov ax,0x0
01a35b  50                 push ax
01a35c  9A9F01C916         call 0x16c9:0x19f
01a361  8BD8               mov bx,ax
01a363  C7472C6A03         mov word [bx+0x2c],0x36a
01a368  C7472E251A         mov word [bx+0x2e],0x1a25
01a36d  B80100             mov ax,0x1
01a370  50                 push ax
01a371  9A9F01C916         call 0x16c9:0x19f
01a376  8BD8               mov bx,ax
01a378  C7472C6A03         mov word [bx+0x2c],0x36a
01a37d  C7472E251A         mov word [bx+0x2e],0x1a25
01a382  B80200             mov ax,0x2
01a385  50                 push ax
01a386  9A9F01C916         call 0x16c9:0x19f
01a38b  8BD8               mov bx,ax
01a38d  C7472C5C04         mov word [bx+0x2c],0x45c
01a392  C7472E251A         mov word [bx+0x2e],0x1a25
01a397  B80300             mov ax,0x3
01a39a  50                 push ax
01a39b  9A9F01C916         call 0x16c9:0x19f
01a3a0  8BD8               mov bx,ax
01a3a2  C7472C5C04         mov word [bx+0x2c],0x45c
01a3a7  C7472E251A         mov word [bx+0x2e],0x1a25
01a3ac  B80400             mov ax,0x4
01a3af  50                 push ax
01a3b0  9A9F01C916         call 0x16c9:0x19f
01a3b5  8BD8               mov bx,ax
01a3b7  C7472C5C04         mov word [bx+0x2c],0x45c
01a3bc  C7472E251A         mov word [bx+0x2e],0x1a25
01a3c1  B80500             mov ax,0x5
01a3c4  50                 push ax
01a3c5  9A9F01C916         call 0x16c9:0x19f
01a3ca  8BD8               mov bx,ax
01a3cc  C7472C5C04         mov word [bx+0x2c],0x45c
01a3d1  C7472E251A         mov word [bx+0x2e],0x1a25
01a3d6  B80600             mov ax,0x6
01a3d9  50                 push ax
01a3da  9A9F01C916         call 0x16c9:0x19f
01a3df  8BD8               mov bx,ax
01a3e1  C7472C5C04         mov word [bx+0x2c],0x45c
01a3e6  C7472E251A         mov word [bx+0x2e],0x1a25
01a3eb  B80700             mov ax,0x7
01a3ee  50                 push ax
01a3ef  9A9F01C916         call 0x16c9:0x19f
01a3f4  8BD8               mov bx,ax
01a3f6  C7472C5C04         mov word [bx+0x2c],0x45c
01a3fb  C7472E251A         mov word [bx+0x2e],0x1a25
01a400  B80800             mov ax,0x8
01a403  50                 push ax
01a404  9A9F01C916         call 0x16c9:0x19f
01a409  8BD8               mov bx,ax
01a40b  C7472CE405         mov word [bx+0x2c],0x5e4
01a410  C7472E251A         mov word [bx+0x2e],0x1a25
01a415  B80900             mov ax,0x9
01a418  50                 push ax
01a419  9A9F01C916         call 0x16c9:0x19f
01a41e  8BD8               mov bx,ax
01a420  C7472C9806         mov word [bx+0x2c],0x698
01a425  C7472E251A         mov word [bx+0x2e],0x1a25
01a42a  B80A00             mov ax,0xa
01a42d  50                 push ax
01a42e  9A9F01C916         call 0x16c9:0x19f
01a433  8BD8               mov bx,ax
01a435  C7472C5C04         mov word [bx+0x2c],0x45c
01a43a  C7472E251A         mov word [bx+0x2e],0x1a25
01a43f  B80B00             mov ax,0xb
01a442  50                 push ax
01a443  9A9F01C916         call 0x16c9:0x19f
01a448  8BD8               mov bx,ax
01a44a  C7472C9D08         mov word [bx+0x2c],0x89d
01a44f  C7472E251A         mov word [bx+0x2e],0x1a25
01a454  B80C00             mov ax,0xc
01a457  50                 push ax
01a458  9A9F01C916         call 0x16c9:0x19f
01a45d  8BD8               mov bx,ax
01a45f  C7472C9D08         mov word [bx+0x2c],0x89d
01a464  C7472E251A         mov word [bx+0x2e],0x1a25
01a469  B80D00             mov ax,0xd
01a46c  50                 push ax
01a46d  9A9F01C916         call 0x16c9:0x19f
01a472  8BD8               mov bx,ax
01a474  C7472C9D08         mov word [bx+0x2c],0x89d
01a479  C7472E251A         mov word [bx+0x2e],0x1a25
01a47e  B80E00             mov ax,0xe
01a481  50                 push ax
01a482  9A9F01C916         call 0x16c9:0x19f
01a487  8BD8               mov bx,ax
01a489  C7472C5C04         mov word [bx+0x2c],0x45c
01a48e  C7472E251A         mov word [bx+0x2e],0x1a25
01a493  B80F00             mov ax,0xf
01a496  50                 push ax
01a497  9A9F01C916         call 0x16c9:0x19f
01a49c  8BD8               mov bx,ax
01a49e  C7472C5C04         mov word [bx+0x2c],0x45c
01a4a3  C7472E251A         mov word [bx+0x2e],0x1a25
01a4a8  B81000             mov ax,0x10
01a4ab  50                 push ax
01a4ac  9A9F01C916         call 0x16c9:0x19f
01a4b1  8BD8               mov bx,ax
01a4b3  C7472C8507         mov word [bx+0x2c],0x785
01a4b8  C7472E251A         mov word [bx+0x2e],0x1a25
01a4bd  B81100             mov ax,0x11
01a4c0  50                 push ax
01a4c1  9A9F01C916         call 0x16c9:0x19f
01a4c6  8BD8               mov bx,ax
01a4c8  C7472C8507         mov word [bx+0x2c],0x785
01a4cd  C7472E251A         mov word [bx+0x2e],0x1a25
01a4d2  B81200             mov ax,0x12
01a4d5  50                 push ax
01a4d6  9A9F01C916         call 0x16c9:0x19f
01a4db  8BD8               mov bx,ax
01a4dd  C7472C5C04         mov word [bx+0x2c],0x45c
01a4e2  C7472E251A         mov word [bx+0x2e],0x1a25
01a4e7  B81300             mov ax,0x13
01a4ea  50                 push ax
01a4eb  9A9F01C916         call 0x16c9:0x19f
01a4f0  8BD8               mov bx,ax
01a4f2  C7472CB909         mov word [bx+0x2c],0x9b9
01a4f7  C7472E251A         mov word [bx+0x2e],0x1a25
01a4fc  B81400             mov ax,0x14
01a4ff  50                 push ax
01a500  9A9F01C916         call 0x16c9:0x19f
01a505  8BD8               mov bx,ax
01a507  C7472CB909         mov word [bx+0x2c],0x9b9
01a50c  C7472E251A         mov word [bx+0x2e],0x1a25
01a511  B81500             mov ax,0x15
01a514  50                 push ax
01a515  9A9F01C916         call 0x16c9:0x19f
01a51a  8BD8               mov bx,ax
01a51c  C7472CB909         mov word [bx+0x2c],0x9b9
01a521  C7472E251A         mov word [bx+0x2e],0x1a25
01a526  C606E43601         mov byte [0x36e4],0x1
01a52b  CB                 retf
01a52c  837E1600           cmp word [bp+0x16],byte +0x0
01a530  740C               jz 0x1a53e
01a532  50                 push ax
01a533  8CD8               mov ax,ds
01a535  050010             add ax,0x1000
01a538  8ED8               mov ds,ax
01a53a  58                 pop ax
01a53b  F8                 clc
01a53c  EB44               jmp short 0xa582
01a53e  50                 push ax
01a53f  53                 push bx
01a540  51                 push cx
01a541  52                 push dx
01a542  8B4EDC             mov cx,[bp-0x24]
01a545  2B4EDA             sub cx,[bp-0x26]
01a548  83F900             cmp cx,byte +0x0
01a54b  7707               ja 0x1a554
01a54d  C746FEFEFF         mov word [bp-0x2],0xfffe
01a552  EB24               jmp short 0xa578
01a554  B8FFFF             mov ax,0xffff
01a557  83F904             cmp cx,byte +0x4
01a55a  7603               jna 0x1a55f
01a55c  B90400             mov cx,0x4
01a55f  8B56DE             mov dx,[bp-0x22]
01a562  8B5EDA             mov bx,[bp-0x26]
01a565  FF46DA             inc word [bp-0x26]
01a568  40                 inc ax
01a569  50                 push ax
01a56a  B444               mov ah,0x44
01a56c  CD67               int 0x67
01a56e  0AE4               or ah,ah
01a570  58                 pop ax
01a571  E1EC               loope 0xa55f
01a573  7503               jnz 0x1a578
01a575  F8                 clc
01a576  EB06               jmp short 0xa57e
01a578  C746FEEAFF         mov word [bp-0x2],0xffea
01a57d  F9                 stc
01a57e  5A                 pop dx
01a57f  59                 pop cx
01a580  5B                 pop bx
01a581  58                 pop ax
01a582  CB                 retf
01a583  058000             add ax,0x80
01a586  83D200             adc dx,byte +0x0
01a589  837E1600           cmp word [bp+0x16],byte +0x0
01a58d  7402               jz 0x1a591
01a58f  EB14               jmp short 0xa5a5
01a591  83FA00             cmp dx,byte +0x0
01a594  741C               jz 0x1a5b2
01a596  8BCA               mov cx,dx
01a598  9ADC02251A         call 0x1a25:0x2dc
01a59d  721A               jc 0x1a5b9
01a59f  E2F7               loop 0xa598
01a5a1  33D2               xor dx,dx
01a5a3  EB0D               jmp short 0xa5b2
01a5a5  B90C00             mov cx,0xc
01a5a8  D1E0               shl ax,1
01a5aa  D1D2               rcl dx,1
01a5ac  E2FA               loop 0xa5a8
01a5ae  B10C               mov cl,0xc
01a5b0  D3E8               shr ax,cl
01a5b2  8946F2             mov [bp-0xe],ax
01a5b5  8956F4             mov [bp-0xc],dx
01a5b8  F8                 clc
01a5b9  CB                 retf
01a5ba  8B46EA             mov ax,[bp-0x16]
01a5bd  F76610             mul word [bp+0x10]
01a5c0  8B5E12             mov bx,[bp+0x12]
01a5c3  B104               mov cl,0x4
01a5c5  262A4D17           sub cl,[es:di+0x17]
01a5c9  D3EB               shr bx,cl
01a5cb  03C3               add ax,bx
01a5cd  83D200             adc dx,byte +0x0
01a5d0  9A3303251A         call 0x1a25:0x333
01a5d5  7303               jnc 0x1a5da
01a5d7  E9C500             jmp 0x1a69f
01a5da  8B560E             mov dx,[bp+0xe]
01a5dd  B104               mov cl,0x4
01a5df  262A4D17           sub cl,[es:di+0x17]
01a5e3  D3EA               shr dx,cl
01a5e5  8B460C             mov ax,[bp+0xc]
01a5e8  D1E8               shr ax,1
01a5ea  B104               mov cl,0x4
01a5ec  D3E0               shl ax,cl
01a5ee  03D0               add dx,ax
01a5f0  D1E0               shl ax,1
01a5f2  D1E0               shl ax,1
01a5f4  03D0               add dx,ax
01a5f6  8B460C             mov ax,[bp+0xc]
01a5f9  2401               and al,0x1
01a5fb  8846FA             mov [bp-0x6],al
01a5fe  3C01               cmp al,0x1
01a600  7504               jnz 0x1a606
01a602  81C20020           add dx,0x2000
01a606  8B460A             mov ax,[bp+0xa]
01a609  2B460E             sub ax,[bp+0xe]
01a60c  40                 inc ax
01a60d  B104               mov cl,0x4
01a60f  262A4D17           sub cl,[es:di+0x17]
01a613  D3E8               shr ax,cl
01a615  8946EE             mov [bp-0x12],ax
01a618  8B4608             mov ax,[bp+0x8]
01a61b  2B460C             sub ax,[bp+0xc]
01a61e  40                 inc ax
01a61f  8946F0             mov [bp-0x10],ax
01a622  268B451E           mov ax,[es:di+0x1e]
01a626  8EC0               mov es,ax
01a628  8BFA               mov di,dx
01a62a  8B46EE             mov ax,[bp-0x12]
01a62d  2946EA             sub [bp-0x16],ax
01a630  B80020             mov ax,0x2000
01a633  2B46EE             sub ax,[bp-0x12]
01a636  8946FC             mov [bp-0x4],ax
01a639  8CD8               mov ax,ds
01a63b  0346F4             add ax,[bp-0xc]
01a63e  8ED8               mov ds,ax
01a640  0376F2             add si,[bp-0xe]
01a643  BB5000             mov bx,0x50
01a646  2B5EEE             sub bx,[bp-0x12]
01a649  FC                 cld
01a64a  8B4EEE             mov cx,[bp-0x12]
01a64d  81FE00FC           cmp si,0xfc00
01a651  7614               jna 0x1a667
01a653  A4                 movsb
01a654  83FE00             cmp si,byte +0x0
01a657  7509               jnz 0x1a662
01a659  9ADC02251A         call 0x1a25:0x2dc
01a65e  7302               jnc 0x1a662
01a660  EB3D               jmp short 0xa69f
01a662  49                 dec cx
01a663  75EE               jnz 0x1a653
01a665  EB08               jmp short 0xa66f
01a667  D1E9               shr cx,1
01a669  F3A5               rep movsw
01a66b  D1D1               rcl cx,1
01a66d  F3A4               rep movsb
01a66f  0376EA             add si,[bp-0x16]
01a672  7309               jnc 0x1a67d
01a674  9ADC02251A         call 0x1a25:0x2dc
01a679  7302               jnc 0x1a67d
01a67b  EB22               jmp short 0xa69f
01a67d  FF4EF0             dec word [bp-0x10]
01a680  7418               jz 0x1a69a
01a682  8076FA01           xor byte [bp-0x6],0x1
01a686  807EFA01           cmp byte [bp-0x6],0x1
01a68a  7505               jnz 0x1a691
01a68c  037EFC             add di,[bp-0x4]
01a68f  EB07               jmp short 0xa698
01a691  81EFB01F           sub di,0x1fb0
01a695  2B7EEE             sub di,[bp-0x12]
01a698  EBB0               jmp short 0xa64a
01a69a  C746FE0000         mov word [bp-0x2],0x0
01a69f  8B46FE             mov ax,[bp-0x2]
01a6a2  5F                 pop di
01a6a3  5E                 pop si
01a6a4  07                 pop es
01a6a5  1F                 pop ds
01a6a6  8BE5               mov sp,bp
01a6a8  5D                 pop bp
01a6a9  CA1200             retf 0x12
01a6ac  268B4518           mov ax,[es:di+0x18]
01a6b0  B103               mov cl,0x3
01a6b2  D3E8               shr ax,cl
01a6b4  8946EC             mov [bp-0x14],ax
01a6b7  8B46EA             mov ax,[bp-0x16]
01a6ba  8B5E10             mov bx,[bp+0x10]
01a6bd  807EE801           cmp byte [bp-0x18],0x1
01a6c1  7404               jz 0x1a6c7
01a6c3  D1E3               shl bx,1
01a6c5  D1E3               shl bx,1
01a6c7  F7E3               mul bx
01a6c9  8B5E12             mov bx,[bp+0x12]
01a6cc  B103               mov cl,0x3
01a6ce  D3EB               shr bx,cl
01a6d0  03C3               add ax,bx
01a6d2  83D200             adc dx,byte +0x0
01a6d5  9A3303251A         call 0x1a25:0x333
01a6da  7303               jnc 0x1a6df
01a6dc  E94801             jmp 0x1a827
01a6df  B005               mov al,0x5
01a6e1  BACE03             mov dx,0x3ce
01a6e4  EE                 out dx,al
01a6e5  42                 inc dx
01a6e6  B000               mov al,0x0
01a6e8  EE                 out dx,al
01a6e9  C646E60F           mov byte [bp-0x1a],0xf
01a6ed  B002               mov al,0x2
01a6ef  BAC403             mov dx,0x3c4
01a6f2  EE                 out dx,al
01a6f3  42                 inc dx
01a6f4  8A46E6             mov al,[bp-0x1a]
01a6f7  EE                 out dx,al
01a6f8  B008               mov al,0x8
01a6fa  BACE03             mov dx,0x3ce
01a6fd  EE                 out dx,al
01a6fe  42                 inc dx
01a6ff  B0FF               mov al,0xff
01a701  EE                 out dx,al
01a702  807EE801           cmp byte [bp-0x18],0x1
01a706  7424               jz 0x1a72c
01a708  C646E601           mov byte [bp-0x1a],0x1
01a70c  B002               mov al,0x2
01a70e  BAC403             mov dx,0x3c4
01a711  EE                 out dx,al
01a712  42                 inc dx
01a713  8A46E6             mov al,[bp-0x1a]
01a716  EE                 out dx,al
01a717  C746E20100         mov word [bp-0x1e],0x1
01a71c  C746E40800         mov word [bp-0x1c],0x8
01a721  807EE803           cmp byte [bp-0x18],0x3
01a725  7505               jnz 0x1a72c
01a727  C746E40400         mov word [bp-0x1c],0x4
01a72c  268B4520           mov ax,[es:di+0x20]
01a730  8B5E06             mov bx,[bp+0x6]
01a733  F7E3               mul bx
01a735  8BD0               mov dx,ax
01a737  8B460E             mov ax,[bp+0xe]
01a73a  B103               mov cl,0x3
01a73c  D3E8               shr ax,cl
01a73e  03D0               add dx,ax
01a740  8B460C             mov ax,[bp+0xc]
01a743  837EEC50           cmp word [bp-0x14],byte +0x50
01a747  7414               jz 0x1a75d
01a749  837EEC64           cmp word [bp-0x14],byte +0x64
01a74d  741C               jz 0x1a76b
01a74f  B103               mov cl,0x3
01a751  D3E0               shl ax,cl
01a753  03D0               add dx,ax
01a755  D1E0               shl ax,1
01a757  D1E0               shl ax,1
01a759  03D0               add dx,ax
01a75b  EB20               jmp short 0xa77d
01a75d  B104               mov cl,0x4
01a75f  D3E0               shl ax,cl
01a761  03D0               add dx,ax
01a763  D1E0               shl ax,1
01a765  D1E0               shl ax,1
01a767  03D0               add dx,ax
01a769  EB12               jmp short 0xa77d
01a76b  D1E0               shl ax,1
01a76d  D1E0               shl ax,1
01a76f  03D0               add dx,ax
01a771  D1E0               shl ax,1
01a773  D1E0               shl ax,1
01a775  D1E0               shl ax,1
01a777  03D0               add dx,ax
01a779  D1E0               shl ax,1
01a77b  03D0               add dx,ax
01a77d  8B460A             mov ax,[bp+0xa]
01a780  2B460E             sub ax,[bp+0xe]
01a783  40                 inc ax
01a784  B103               mov cl,0x3
01a786  D3E8               shr ax,cl
01a788  8946EE             mov [bp-0x12],ax
01a78b  8B4608             mov ax,[bp+0x8]
01a78e  2B460C             sub ax,[bp+0xc]
01a791  40                 inc ax
01a792  8946F0             mov [bp-0x10],ax
01a795  268B451E           mov ax,[es:di+0x1e]
01a799  8EC0               mov es,ax
01a79b  8BFA               mov di,dx
01a79d  8B46EE             mov ax,[bp-0x12]
01a7a0  2946EA             sub [bp-0x16],ax
01a7a3  8CD8               mov ax,ds
01a7a5  0346F4             add ax,[bp-0xc]
01a7a8  8ED8               mov ds,ax
01a7aa  0376F2             add si,[bp-0xe]
01a7ad  8B5EEC             mov bx,[bp-0x14]
01a7b0  2B5EEE             sub bx,[bp-0x12]
01a7b3  FC                 cld
01a7b4  8B4EEE             mov cx,[bp-0x12]
01a7b7  81FE00FC           cmp si,0xfc00
01a7bb  7614               jna 0x1a7d1
01a7bd  A4                 movsb
01a7be  83FE00             cmp si,byte +0x0
01a7c1  7509               jnz 0x1a7cc
01a7c3  9ADC02251A         call 0x1a25:0x2dc
01a7c8  7302               jnc 0x1a7cc
01a7ca  EB5B               jmp short 0xa827
01a7cc  49                 dec cx
01a7cd  75EE               jnz 0x1a7bd
01a7cf  EB08               jmp short 0xa7d9
01a7d1  D1E9               shr cx,1
01a7d3  F3A5               rep movsw
01a7d5  D1D1               rcl cx,1
01a7d7  F3A4               rep movsb
01a7d9  0376EA             add si,[bp-0x16]
01a7dc  7309               jnc 0x1a7e7
01a7de  9ADC02251A         call 0x1a25:0x2dc
01a7e3  7302               jnc 0x1a7e7
01a7e5  EB40               jmp short 0xa827
01a7e7  03FB               add di,bx
01a7e9  807EE801           cmp byte [bp-0x18],0x1
01a7ed  7417               jz 0x1a806
01a7ef  2B7EEC             sub di,[bp-0x14]
01a7f2  8B56E4             mov dx,[bp-0x1c]
01a7f5  D066E6             shl byte [bp-0x1a],1
01a7f8  3856E6             cmp [bp-0x1a],dl
01a7fb  760E               jna 0x1a80b
01a7fd  8B56E2             mov dx,[bp-0x1e]
01a800  8856E6             mov [bp-0x1a],dl
01a803  037EEC             add di,[bp-0x14]
01a806  FF4EF0             dec word [bp-0x10]
01a809  740D               jz 0x1a818
01a80b  B002               mov al,0x2
01a80d  BAC403             mov dx,0x3c4
01a810  EE                 out dx,al
01a811  42                 inc dx
01a812  8A46E6             mov al,[bp-0x1a]
01a815  EE                 out dx,al
01a816  EB9C               jmp short 0xa7b4
01a818  B002               mov al,0x2
01a81a  BAC403             mov dx,0x3c4
01a81d  EE                 out dx,al
01a81e  42                 inc dx
01a81f  B00F               mov al,0xf
01a821  EE                 out dx,al
01a822  C746FE0000         mov word [bp-0x2],0x0
01a827  8B46FE             mov ax,[bp-0x2]
01a82a  5F                 pop di
01a82b  5E                 pop si
01a82c  07                 pop es
01a82d  1F                 pop ds
01a82e  8BE5               mov sp,bp
01a830  5D                 pop bp
01a831  CA1200             retf 0x12
01a834  268B4518           mov ax,[es:di+0x18]
01a838  8946EC             mov [bp-0x14],ax
01a83b  8B46EA             mov ax,[bp-0x16]
01a83e  8B5E10             mov bx,[bp+0x10]
01a841  F7E3               mul bx
01a843  8B5E12             mov bx,[bp+0x12]
01a846  03C3               add ax,bx
01a848  83D200             adc dx,byte +0x0
01a84b  9A3303251A         call 0x1a25:0x333
01a850  7303               jnc 0x1a855
01a852  E98600             jmp 0x1a8db
01a855  8B460C             mov ax,[bp+0xc]
01a858  86E0               xchg ah,al
01a85a  8BD0               mov dx,ax
01a85c  D1E8               shr ax,1
01a85e  D1E8               shr ax,1
01a860  03D0               add dx,ax
01a862  8B460E             mov ax,[bp+0xe]
01a865  03D0               add dx,ax
01a867  8B460A             mov ax,[bp+0xa]
01a86a  2B460E             sub ax,[bp+0xe]
01a86d  40                 inc ax
01a86e  8946EE             mov [bp-0x12],ax
01a871  8B4608             mov ax,[bp+0x8]
01a874  2B460C             sub ax,[bp+0xc]
01a877  40                 inc ax
01a878  8946F0             mov [bp-0x10],ax
01a87b  268B451E           mov ax,[es:di+0x1e]
01a87f  8EC0               mov es,ax
01a881  8BFA               mov di,dx
01a883  8B46EE             mov ax,[bp-0x12]
01a886  2946EA             sub [bp-0x16],ax
01a889  8CD8               mov ax,ds
01a88b  0346F4             add ax,[bp-0xc]
01a88e  8ED8               mov ds,ax
01a890  0376F2             add si,[bp-0xe]
01a893  8B5EEC             mov bx,[bp-0x14]
01a896  2B5EEE             sub bx,[bp-0x12]
01a899  FC                 cld
01a89a  8B4EEE             mov cx,[bp-0x12]
01a89d  81FE00FC           cmp si,0xfc00
01a8a1  7614               jna 0x1a8b7
01a8a3  A4                 movsb
01a8a4  83FE00             cmp si,byte +0x0
01a8a7  7509               jnz 0x1a8b2
01a8a9  9ADC02251A         call 0x1a25:0x2dc
01a8ae  7302               jnc 0x1a8b2
01a8b0  EB29               jmp short 0xa8db
01a8b2  49                 dec cx
01a8b3  75EE               jnz 0x1a8a3
01a8b5  EB08               jmp short 0xa8bf
01a8b7  D1E9               shr cx,1
01a8b9  F3A5               rep movsw
01a8bb  D1D1               rcl cx,1
01a8bd  F3A4               rep movsb
01a8bf  0376EA             add si,[bp-0x16]
01a8c2  7309               jnc 0x1a8cd
01a8c4  9ADC02251A         call 0x1a25:0x2dc
01a8c9  7302               jnc 0x1a8cd
01a8cb  EB0E               jmp short 0xa8db
01a8cd  03FB               add di,bx
01a8cf  FF4EF0             dec word [bp-0x10]
01a8d2  7402               jz 0x1a8d6
01a8d4  EBC4               jmp short 0xa89a
01a8d6  C746FE0000         mov word [bp-0x2],0x0
01a8db  8B46FE             mov ax,[bp-0x2]
01a8de  5F                 pop di
01a8df  5E                 pop si
01a8e0  07                 pop es
01a8e1  1F                 pop ds
01a8e2  8BE5               mov sp,bp
01a8e4  5D                 pop bp
01a8e5  CA1200             retf 0x12
01a8e8  268B4518           mov ax,[es:di+0x18]
01a8ec  B103               mov cl,0x3
01a8ee  D3E8               shr ax,cl
01a8f0  8946EC             mov [bp-0x14],ax
01a8f3  8B46EA             mov ax,[bp-0x16]
01a8f6  F76610             mul word [bp+0x10]
01a8f9  8B5E12             mov bx,[bp+0x12]
01a8fc  B103               mov cl,0x3
01a8fe  D3EB               shr bx,cl
01a900  03C3               add ax,bx
01a902  83D200             adc dx,byte +0x0
01a905  9A3303251A         call 0x1a25:0x333
01a90a  7303               jnc 0x1a90f
01a90c  E9B900             jmp 0x1a9c8
01a90f  8B460C             mov ax,[bp+0xc]
01a912  32E4               xor ah,ah
01a914  2403               and al,0x3
01a916  8846FA             mov [bp-0x6],al
01a919  268B4520           mov ax,[es:di+0x20]
01a91d  8B5E06             mov bx,[bp+0x6]
01a920  F7E3               mul bx
01a922  8BC8               mov cx,ax
01a924  8B460C             mov ax,[bp+0xc]
01a927  8B5E0E             mov bx,[bp+0xe]
01a92a  D1E8               shr ax,1
01a92c  D1DB               rcr bx,1
01a92e  D1E8               shr ax,1
01a930  D1DB               rcr bx,1
01a932  D1EB               shr bx,1
01a934  B45A               mov ah,0x5a
01a936  F6E4               mul ah
01a938  03D8               add bx,ax
01a93a  03CB               add cx,bx
01a93c  8BD1               mov dx,cx
01a93e  8B460A             mov ax,[bp+0xa]
01a941  2B460E             sub ax,[bp+0xe]
01a944  40                 inc ax
01a945  B103               mov cl,0x3
01a947  D3E8               shr ax,cl
01a949  8946EE             mov [bp-0x12],ax
01a94c  8B4608             mov ax,[bp+0x8]
01a94f  2B460C             sub ax,[bp+0xc]
01a952  40                 inc ax
01a953  8946F0             mov [bp-0x10],ax
01a956  268B451E           mov ax,[es:di+0x1e]
01a95a  8EC0               mov es,ax
01a95c  8BFA               mov di,dx
01a95e  8B46EE             mov ax,[bp-0x12]
01a961  2946EA             sub [bp-0x16],ax
01a964  8CD8               mov ax,ds
01a966  0346F4             add ax,[bp-0xc]
01a969  8ED8               mov ds,ax
01a96b  0376F2             add si,[bp-0xe]
01a96e  FC                 cld
01a96f  8B4EEE             mov cx,[bp-0x12]
01a972  81FE00FC           cmp si,0xfc00
01a976  7614               jna 0x1a98c
01a978  A4                 movsb
01a979  83FE00             cmp si,byte +0x0
01a97c  7509               jnz 0x1a987
01a97e  9ADC02251A         call 0x1a25:0x2dc
01a983  7302               jnc 0x1a987
01a985  EB41               jmp short 0xa9c8
01a987  49                 dec cx
01a988  75EE               jnz 0x1a978
01a98a  EB08               jmp short 0xa994
01a98c  D1E9               shr cx,1
01a98e  F3A5               rep movsw
01a990  D1D1               rcl cx,1
01a992  F3A4               rep movsb
01a994  0376EA             add si,[bp-0x16]
01a997  7309               jnc 0x1a9a2
01a999  9ADC02251A         call 0x1a25:0x2dc
01a99e  7302               jnc 0x1a9a2
01a9a0  EB26               jmp short 0xa9c8
01a9a2  2B7EEE             sub di,[bp-0x12]
01a9a5  FE46FA             inc byte [bp-0x6]
01a9a8  807EFA04           cmp byte [bp-0x6],0x4
01a9ac  720A               jc 0x1a9b8
01a9ae  81EFA65F           sub di,0x5fa6
01a9b2  C646FA00           mov byte [bp-0x6],0x0
01a9b6  EB04               jmp short 0xa9bc
01a9b8  81C70020           add di,0x2000
01a9bc  FF4EF0             dec word [bp-0x10]
01a9bf  7402               jz 0x1a9c3
01a9c1  EBAC               jmp short 0xa96f
01a9c3  C746FE0000         mov word [bp-0x2],0x0
01a9c8  8B46FE             mov ax,[bp-0x2]
01a9cb  5F                 pop di
01a9cc  5E                 pop si
01a9cd  07                 pop es
01a9ce  1F                 pop ds
01a9cf  8BE5               mov sp,bp
01a9d1  5D                 pop bp
01a9d2  CA1200             retf 0x12
01a9d5  268B4518           mov ax,[es:di+0x18]
01a9d9  8946EC             mov [bp-0x14],ax
01a9dc  8B46EA             mov ax,[bp-0x16]
01a9df  8B5E10             mov bx,[bp+0x10]
01a9e2  F7E3               mul bx
01a9e4  8B5E12             mov bx,[bp+0x12]
01a9e7  03C3               add ax,bx
01a9e9  83D200             adc dx,byte +0x0
01a9ec  9A3303251A         call 0x1a25:0x333
01a9f1  7303               jnc 0x1a9f6
01a9f3  E9D600             jmp 0x1aacc
01a9f6  8B460C             mov ax,[bp+0xc]
01a9f9  8BD8               mov bx,ax
01a9fb  B105               mov cl,0x5
01a9fd  D3EB               shr bx,cl
01a9ff  885EE0             mov [bp-0x20],bl
01aa02  D3E3               shl bx,cl
01aa04  2BC3               sub ax,bx
01aa06  86E0               xchg ah,al
01aa08  D1E0               shl ax,1
01aa0a  8BD0               mov dx,ax
01aa0c  D1E8               shr ax,1
01aa0e  D1E8               shr ax,1
01aa10  03D0               add dx,ax
01aa12  8B460E             mov ax,[bp+0xe]
01aa15  03D0               add dx,ax
01aa17  8B460A             mov ax,[bp+0xa]
01aa1a  2B460E             sub ax,[bp+0xe]
01aa1d  40                 inc ax
01aa1e  8946EE             mov [bp-0x12],ax
01aa21  8B4608             mov ax,[bp+0x8]
01aa24  2B460C             sub ax,[bp+0xc]
01aa27  40                 inc ax
01aa28  8946F0             mov [bp-0x10],ax
01aa2b  268B451E           mov ax,[es:di+0x1e]
01aa2f  8EC0               mov es,ax
01aa31  8BFA               mov di,dx
01aa33  8B46EE             mov ax,[bp-0x12]
01aa36  2946EA             sub [bp-0x16],ax
01aa39  8CD8               mov ax,ds
01aa3b  0346F4             add ax,[bp-0xc]
01aa3e  8ED8               mov ds,ax
01aa40  0376F2             add si,[bp-0xe]
01aa43  8B5EEC             mov bx,[bp-0x14]
01aa46  2B5EEE             sub bx,[bp-0x12]
01aa49  FC                 cld
01aa4a  B00F               mov al,0xf
01aa4c  BACE03             mov dx,0x3ce
01aa4f  EE                 out dx,al
01aa50  42                 inc dx
01aa51  B005               mov al,0x5
01aa53  EE                 out dx,al
01aa54  8A46E0             mov al,[bp-0x20]
01aa57  8AE0               mov ah,al
01aa59  D0E0               shl al,1
01aa5b  D0E0               shl al,1
01aa5d  02C4               add al,ah
01aa5f  8846E0             mov [bp-0x20],al
01aa62  B009               mov al,0x9
01aa64  BACE03             mov dx,0x3ce
01aa67  EE                 out dx,al
01aa68  42                 inc dx
01aa69  8A46E0             mov al,[bp-0x20]
01aa6c  EE                 out dx,al
01aa6d  8B4EEE             mov cx,[bp-0x12]
01aa70  81FE00FC           cmp si,0xfc00
01aa74  7614               jna 0x1aa8a
01aa76  A4                 movsb
01aa77  83FE00             cmp si,byte +0x0
01aa7a  7509               jnz 0x1aa85
01aa7c  9ADC02251A         call 0x1a25:0x2dc
01aa81  7302               jnc 0x1aa85
01aa83  EB47               jmp short 0xaacc
01aa85  49                 dec cx
01aa86  75EE               jnz 0x1aa76
01aa88  EB08               jmp short 0xaa92
01aa8a  D1E9               shr cx,1
01aa8c  F3A5               rep movsw
01aa8e  D1D1               rcl cx,1
01aa90  F3A4               rep movsb
01aa92  0376EA             add si,[bp-0x16]
01aa95  7309               jnc 0x1aaa0
01aa97  9ADC02251A         call 0x1a25:0x2dc
01aa9c  7302               jnc 0x1aaa0
01aa9e  EB2C               jmp short 0xaacc
01aaa0  03FB               add di,bx
01aaa2  81FF0050           cmp di,0x5000
01aaa6  7218               jc 0x1aac0
01aaa8  53                 push bx
01aaa9  8A7EE0             mov bh,[bp-0x20]
01aaac  80C705             add bh,0x5
01aaaf  887EE0             mov [bp-0x20],bh
01aab2  B009               mov al,0x9
01aab4  BACE03             mov dx,0x3ce
01aab7  EE                 out dx,al
01aab8  42                 inc dx
01aab9  8AC7               mov al,bh
01aabb  EE                 out dx,al
01aabc  5B                 pop bx
01aabd  8B7E0E             mov di,[bp+0xe]
01aac0  FF4EF0             dec word [bp-0x10]
01aac3  7402               jz 0x1aac7
01aac5  EBA6               jmp short 0xaa6d
01aac7  C746FE0000         mov word [bp-0x2],0x0
01aacc  B009               mov al,0x9
01aace  BACE03             mov dx,0x3ce
01aad1  EE                 out dx,al
01aad2  42                 inc dx
01aad3  B000               mov al,0x0
01aad5  EE                 out dx,al
01aad6  B00F               mov al,0xf
01aad8  BACE03             mov dx,0x3ce
01aadb  EE                 out dx,al
01aadc  42                 inc dx
01aadd  B000               mov al,0x0
01aadf  EE                 out dx,al
01aae0  8B46FE             mov ax,[bp-0x2]
01aae3  5F                 pop di
01aae4  5E                 pop si
01aae5  07                 pop es
01aae6  1F                 pop ds
01aae7  8BE5               mov sp,bp
01aae9  5D                 pop bp
01aaea  CA1200             retf 0x12
01aaed  268B4518           mov ax,[es:di+0x18]
01aaf1  8946EC             mov [bp-0x14],ax
01aaf4  8B46EA             mov ax,[bp-0x16]
01aaf7  8B5E10             mov bx,[bp+0x10]
01aafa  F7E3               mul bx
01aafc  8B5E12             mov bx,[bp+0x12]
01aaff  03C3               add ax,bx
01ab01  83D200             adc dx,byte +0x0
01ab04  9A3303251A         call 0x1a25:0x333
01ab09  7303               jnc 0x1ab0e
01ab0b  E9EE00             jmp 0x1abfc
01ab0e  8B46EC             mov ax,[bp-0x14]
01ab11  8B5E0C             mov bx,[bp+0xc]
01ab14  F7E3               mul bx
01ab16  8B5E0E             mov bx,[bp+0xe]
01ab19  03C3               add ax,bx
01ab1b  83D200             adc dx,byte +0x0
01ab1e  8856E0             mov [bp-0x20],dl
01ab21  8BD0               mov dx,ax
01ab23  8B460A             mov ax,[bp+0xa]
01ab26  2B460E             sub ax,[bp+0xe]
01ab29  40                 inc ax
01ab2a  8946EE             mov [bp-0x12],ax
01ab2d  8B4608             mov ax,[bp+0x8]
01ab30  2B460C             sub ax,[bp+0xc]
01ab33  40                 inc ax
01ab34  8946F0             mov [bp-0x10],ax
01ab37  268B451E           mov ax,[es:di+0x1e]
01ab3b  8EC0               mov es,ax
01ab3d  8BFA               mov di,dx
01ab3f  50                 push ax
01ab40  8A46E0             mov al,[bp-0x20]
01ab43  8AE0               mov ah,al
01ab45  D0E4               shl ah,1
01ab47  D0E4               shl ah,1
01ab49  D0E4               shl ah,1
01ab4b  0AC4               or al,ah
01ab4d  0C40               or al,0x40
01ab4f  BACD03             mov dx,0x3cd
01ab52  EE                 out dx,al
01ab53  58                 pop ax
01ab54  8B46EE             mov ax,[bp-0x12]
01ab57  2946EA             sub [bp-0x16],ax
01ab5a  8CD8               mov ax,ds
01ab5c  0346F4             add ax,[bp-0xc]
01ab5f  8ED8               mov ds,ax
01ab61  0376F2             add si,[bp-0xe]
01ab64  8B5EEC             mov bx,[bp-0x14]
01ab67  2B5EEE             sub bx,[bp-0x12]
01ab6a  FC                 cld
01ab6b  8B4EEE             mov cx,[bp-0x12]
01ab6e  81FE00FC           cmp si,0xfc00
01ab72  7706               ja 0x1ab7a
01ab74  81FF00FC           cmp di,0xfc00
01ab78  7630               jna 0x1abaa
01ab7a  A4                 movsb
01ab7b  83FE00             cmp si,byte +0x0
01ab7e  7509               jnz 0x1ab89
01ab80  9ADC02251A         call 0x1a25:0x2dc
01ab85  7302               jnc 0x1ab89
01ab87  EB73               jmp short 0xabfc
01ab89  83FF00             cmp di,byte +0x0
01ab8c  7518               jnz 0x1aba6
01ab8e  FE46E0             inc byte [bp-0x20]
01ab91  50                 push ax
01ab92  8A46E0             mov al,[bp-0x20]
01ab95  8AE0               mov ah,al
01ab97  D0E4               shl ah,1
01ab99  D0E4               shl ah,1
01ab9b  D0E4               shl ah,1
01ab9d  0AC4               or al,ah
01ab9f  0C40               or al,0x40
01aba1  BACD03             mov dx,0x3cd
01aba4  EE                 out dx,al
01aba5  58                 pop ax
01aba6  E2D2               loop 0xab7a
01aba8  EB08               jmp short 0xabb2
01abaa  D1E9               shr cx,1
01abac  F3A5               rep movsw
01abae  D1D1               rcl cx,1
01abb0  F3A4               rep movsb
01abb2  0376EA             add si,[bp-0x16]
01abb5  7309               jnc 0x1abc0
01abb7  9ADC02251A         call 0x1a25:0x2dc
01abbc  7302               jnc 0x1abc0
01abbe  EB3C               jmp short 0xabfc
01abc0  03FB               add di,bx
01abc2  7318               jnc 0x1abdc
01abc4  FE46E0             inc byte [bp-0x20]
01abc7  50                 push ax
01abc8  8A46E0             mov al,[bp-0x20]
01abcb  8AE0               mov ah,al
01abcd  D0E4               shl ah,1
01abcf  D0E4               shl ah,1
01abd1  D0E4               shl ah,1
01abd3  0AC4               or al,ah
01abd5  0C40               or al,0x40
01abd7  BACD03             mov dx,0x3cd
01abda  EE                 out dx,al
01abdb  58                 pop ax
01abdc  FF4EF0             dec word [bp-0x10]
01abdf  7402               jz 0x1abe3
01abe1  EB88               jmp short 0xab6b
01abe3  50                 push ax
01abe4  B000               mov al,0x0
01abe6  8AE0               mov ah,al
01abe8  D0E4               shl ah,1
01abea  D0E4               shl ah,1
01abec  D0E4               shl ah,1
01abee  0AC4               or al,ah
01abf0  0C40               or al,0x40
01abf2  BACD03             mov dx,0x3cd
01abf5  EE                 out dx,al
01abf6  58                 pop ax
01abf7  C746FE0000         mov word [bp-0x2],0x0
01abfc  8B46FE             mov ax,[bp-0x2]
01abff  5F                 pop di
01ac00  5E                 pop si
01ac01  07                 pop es
01ac02  1F                 pop ds
01ac03  8BE5               mov sp,bp
01ac05  5D                 pop bp
01ac06  CA1200             retf 0x12
01ac09  268B4518           mov ax,[es:di+0x18]
01ac0d  8946EC             mov [bp-0x14],ax
01ac10  8B46EA             mov ax,[bp-0x16]
01ac13  8B5E10             mov bx,[bp+0x10]
01ac16  F7E3               mul bx
01ac18  8B5E12             mov bx,[bp+0x12]
01ac1b  03C3               add ax,bx
01ac1d  83D200             adc dx,byte +0x0
01ac20  9A3303251A         call 0x1a25:0x333
01ac25  7303               jnc 0x1ac2a
01ac27  E9E201             jmp 0x1ae0c
01ac2a  8B46EC             mov ax,[bp-0x14]
01ac2d  8B5E0C             mov bx,[bp+0xc]
01ac30  F7E3               mul bx
01ac32  8B5E0E             mov bx,[bp+0xe]
01ac35  03C3               add ax,bx
01ac37  83D200             adc dx,byte +0x0
01ac3a  8856E0             mov [bp-0x20],dl
01ac3d  8BD0               mov dx,ax
01ac3f  8B460A             mov ax,[bp+0xa]
01ac42  2B460E             sub ax,[bp+0xe]
01ac45  40                 inc ax
01ac46  8946EE             mov [bp-0x12],ax
01ac49  8B4608             mov ax,[bp+0x8]
01ac4c  2B460C             sub ax,[bp+0xc]
01ac4f  40                 inc ax
01ac50  8946F0             mov [bp-0x10],ax
01ac53  268B451E           mov ax,[es:di+0x1e]
01ac57  8EC0               mov es,ax
01ac59  8BFA               mov di,dx
01ac5b  B006               mov al,0x6
01ac5d  BAC403             mov dx,0x3c4
01ac60  EE                 out dx,al
01ac61  42                 inc dx
01ac62  B0EA               mov al,0xea
01ac64  EE                 out dx,al
01ac65  50                 push ax
01ac66  53                 push bx
01ac67  8A7EE0             mov bh,[bp-0x20]
01ac6a  8ADF               mov bl,bh
01ac6c  80E301             and bl,0x1
01ac6f  B0F9               mov al,0xf9
01ac71  BAC403             mov dx,0x3c4
01ac74  EE                 out dx,al
01ac75  42                 inc dx
01ac76  8AC3               mov al,bl
01ac78  EE                 out dx,al
01ac79  8ADF               mov bl,bh
01ac7b  80E302             and bl,0x2
01ac7e  D0E3               shl bl,1
01ac80  D0E3               shl bl,1
01ac82  D0E3               shl bl,1
01ac84  D0E3               shl bl,1
01ac86  BACC03             mov dx,0x3cc
01ac89  EC                 in al,dx
01ac8a  24DF               and al,0xdf
01ac8c  0AD8               or bl,al
01ac8e  8AC3               mov al,bl
01ac90  BAC203             mov dx,0x3c2
01ac93  EE                 out dx,al
01ac94  B0F6               mov al,0xf6
01ac96  BAC403             mov dx,0x3c4
01ac99  EE                 out dx,al
01ac9a  42                 inc dx
01ac9b  EC                 in al,dx
01ac9c  8ADF               mov bl,bh
01ac9e  D0EB               shr bl,1
01aca0  D0EB               shr bl,1
01aca2  80C307             add bl,0x7
01aca5  F6D3               not bl
01aca7  80E305             and bl,0x5
01acaa  24F0               and al,0xf0
01acac  0AC3               or al,bl
01acae  EE                 out dx,al
01acaf  5B                 pop bx
01acb0  58                 pop ax
01acb1  8B46EE             mov ax,[bp-0x12]
01acb4  2946EA             sub [bp-0x16],ax
01acb7  8CD8               mov ax,ds
01acb9  0346F4             add ax,[bp-0xc]
01acbc  8ED8               mov ds,ax
01acbe  0376F2             add si,[bp-0xe]
01acc1  8B5EEC             mov bx,[bp-0x14]
01acc4  2B5EEE             sub bx,[bp-0x12]
01acc7  FC                 cld
01acc8  8B4EEE             mov cx,[bp-0x12]
01accb  81FE00FC           cmp si,0xfc00
01accf  7706               ja 0x1acd7
01acd1  81FF00FC           cmp di,0xfc00
01acd5  7669               jna 0x1ad40
01acd7  A4                 movsb
01acd8  83FE00             cmp si,byte +0x0
01acdb  750A               jnz 0x1ace7
01acdd  9ADC02251A         call 0x1a25:0x2dc
01ace2  7303               jnc 0x1ace7
01ace4  E92501             jmp 0x1ae0c
01ace7  83FF00             cmp di,byte +0x0
01acea  754F               jnz 0x1ad3b
01acec  FE46E0             inc byte [bp-0x20]
01acef  50                 push ax
01acf0  53                 push bx
01acf1  8A7EE0             mov bh,[bp-0x20]
01acf4  8ADF               mov bl,bh
01acf6  80E301             and bl,0x1
01acf9  B0F9               mov al,0xf9
01acfb  BAC403             mov dx,0x3c4
01acfe  EE                 out dx,al
01acff  42                 inc dx
01ad00  8AC3               mov al,bl
01ad02  EE                 out dx,al
01ad03  8ADF               mov bl,bh
01ad05  80E302             and bl,0x2
01ad08  D0E3               shl bl,1
01ad0a  D0E3               shl bl,1
01ad0c  D0E3               shl bl,1
01ad0e  D0E3               shl bl,1
01ad10  BACC03             mov dx,0x3cc
01ad13  EC                 in al,dx
01ad14  24DF               and al,0xdf
01ad16  0AD8               or bl,al
01ad18  8AC3               mov al,bl
01ad1a  BAC203             mov dx,0x3c2
01ad1d  EE                 out dx,al
01ad1e  B0F6               mov al,0xf6
01ad20  BAC403             mov dx,0x3c4
01ad23  EE                 out dx,al
01ad24  42                 inc dx
01ad25  EC                 in al,dx
01ad26  8ADF               mov bl,bh
01ad28  D0EB               shr bl,1
01ad2a  D0EB               shr bl,1
01ad2c  80C307             add bl,0x7
01ad2f  F6D3               not bl
01ad31  80E305             and bl,0x5
01ad34  24F0               and al,0xf0
01ad36  0AC3               or al,bl
01ad38  EE                 out dx,al
01ad39  5B                 pop bx
01ad3a  58                 pop ax
01ad3b  49                 dec cx
01ad3c  7599               jnz 0x1acd7
01ad3e  EB08               jmp short 0xad48
01ad40  D1E9               shr cx,1
01ad42  F3A5               rep movsw
01ad44  D1D1               rcl cx,1
01ad46  F3A4               rep movsb
01ad48  0376EA             add si,[bp-0x16]
01ad4b  730A               jnc 0x1ad57
01ad4d  9ADC02251A         call 0x1a25:0x2dc
01ad52  7303               jnc 0x1ad57
01ad54  E9B500             jmp 0x1ae0c
01ad57  03FB               add di,bx
01ad59  734F               jnc 0x1adaa
01ad5b  FE46E0             inc byte [bp-0x20]
01ad5e  50                 push ax
01ad5f  53                 push bx
01ad60  8A7EE0             mov bh,[bp-0x20]
01ad63  8ADF               mov bl,bh
01ad65  80E301             and bl,0x1
01ad68  B0F9               mov al,0xf9
01ad6a  BAC403             mov dx,0x3c4
01ad6d  EE                 out dx,al
01ad6e  42                 inc dx
01ad6f  8AC3               mov al,bl
01ad71  EE                 out dx,al
01ad72  8ADF               mov bl,bh
01ad74  80E302             and bl,0x2
01ad77  D0E3               shl bl,1
01ad79  D0E3               shl bl,1
01ad7b  D0E3               shl bl,1
01ad7d  D0E3               shl bl,1
01ad7f  BACC03             mov dx,0x3cc
01ad82  EC                 in al,dx
01ad83  24DF               and al,0xdf
01ad85  0AD8               or bl,al
01ad87  8AC3               mov al,bl
01ad89  BAC203             mov dx,0x3c2
01ad8c  EE                 out dx,al
01ad8d  B0F6               mov al,0xf6
01ad8f  BAC403             mov dx,0x3c4
01ad92  EE                 out dx,al
01ad93  42                 inc dx
01ad94  EC                 in al,dx
01ad95  8ADF               mov bl,bh
01ad97  D0EB               shr bl,1
01ad99  D0EB               shr bl,1
01ad9b  80C307             add bl,0x7
01ad9e  F6D3               not bl
01ada0  80E305             and bl,0x5
01ada3  24F0               and al,0xf0
01ada5  0AC3               or al,bl
01ada7  EE                 out dx,al
01ada8  5B                 pop bx
01ada9  58                 pop ax
01adaa  FF4EF0             dec word [bp-0x10]
01adad  7403               jz 0x1adb2
01adaf  E916FF             jmp 0x1acc8
01adb2  50                 push ax
01adb3  53                 push bx
01adb4  B700               mov bh,0x0
01adb6  8ADF               mov bl,bh
01adb8  80E301             and bl,0x1
01adbb  B0F9               mov al,0xf9
01adbd  BAC403             mov dx,0x3c4
01adc0  EE                 out dx,al
01adc1  42                 inc dx
01adc2  8AC3               mov al,bl
01adc4  EE                 out dx,al
01adc5  8ADF               mov bl,bh
01adc7  80E302             and bl,0x2
01adca  D0E3               shl bl,1
01adcc  D0E3               shl bl,1
01adce  D0E3               shl bl,1
01add0  D0E3               shl bl,1
01add2  BACC03             mov dx,0x3cc
01add5  EC                 in al,dx
01add6  24DF               and al,0xdf
01add8  0AD8               or bl,al
01adda  8AC3               mov al,bl
01addc  BAC203             mov dx,0x3c2
01addf  EE                 out dx,al
01ade0  B0F6               mov al,0xf6
01ade2  BAC403             mov dx,0x3c4
01ade5  EE                 out dx,al
01ade6  42                 inc dx
01ade7  EC                 in al,dx
01ade8  8ADF               mov bl,bh
01adea  D0EB               shr bl,1
01adec  D0EB               shr bl,1
01adee  80C307             add bl,0x7
01adf1  F6D3               not bl
01adf3  80E305             and bl,0x5
01adf6  24F0               and al,0xf0
01adf8  0AC3               or al,bl
01adfa  EE                 out dx,al
01adfb  5B                 pop bx
01adfc  58                 pop ax
01adfd  B006               mov al,0x6
01adff  BAC403             mov dx,0x3c4
01ae02  EE                 out dx,al
01ae03  42                 inc dx
01ae04  B0AE               mov al,0xae
01ae06  EE                 out dx,al
01ae07  C746FE0000         mov word [bp-0x2],0x0
01ae0c  8B46FE             mov ax,[bp-0x2]
01ae0f  5F                 pop di
