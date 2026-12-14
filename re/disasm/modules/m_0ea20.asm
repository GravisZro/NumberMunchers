00ea20  CB                 retf
00ea21  55                 push bp
00ea22  8BEC               mov bp,sp
00ea24  83EC1A             sub sp,byte +0x1a
00ea27  C646F600           mov byte [bp-0xa],0x0
00ea2b  C646F700           mov byte [bp-0x9],0x0
00ea2f  C646FD00           mov byte [bp-0x3],0x0
00ea33  9A50077E0A         call 0xa7e:0x750
00ea38  8946FE             mov [bp-0x2],ax
00ea3b  1E                 push ds
00ea3c  B88A59             mov ax,0x598a
00ea3f  50                 push ax
00ea40  1E                 push ds
00ea41  B8200E             mov ax,0xe20
00ea44  50                 push ax
00ea45  9A0900FE24         call 0x24fe:0x9
00ea4a  83C408             add sp,byte +0x8
00ea4d  1E                 push ds
00ea4e  B89410             mov ax,0x1094
00ea51  50                 push ax
00ea52  9AE30A7E0A         call 0xa7e:0xae3
00ea57  83C404             add sp,byte +0x4
00ea5a  1E                 push ds
00ea5b  B8BE0F             mov ax,0xfbe
00ea5e  50                 push ax
00ea5f  9A58067E0A         call 0xa7e:0x658
00ea64  83C404             add sp,byte +0x4
00ea67  B82000             mov ax,0x20
00ea6a  50                 push ax
00ea6b  B80500             mov ax,0x5
00ea6e  50                 push ax
00ea6f  9A85360000         call 0x0:0x3685
00ea74  83C404             add sp,byte +0x4
00ea77  1E                 push ds
00ea78  B8A110             mov ax,0x10a1
00ea7b  50                 push ax
00ea7c  9ADF008B13         call 0x138b:0xdf
00ea81  83C404             add sp,byte +0x4
00ea84  8B46FE             mov ax,[bp-0x2]
00ea87  D1E0               shl ax,1
00ea89  052000             add ax,0x20
00ea8c  8946E6             mov [bp-0x1a],ax
00ea8f  FF36AC5A           push word [0x5aac]
00ea93  B80A00             mov ax,0xa
00ea96  50                 push ax
00ea97  16                 push ss
00ea98  8D46F8             lea ax,[bp-0x8]
00ea9b  50                 push ax
00ea9c  B80100             mov ax,0x1
00ea9f  50                 push ax
00eaa0  16                 push ss
00eaa1  8D46E6             lea ax,[bp-0x1a]
00eaa4  50                 push ax
00eaa5  9AE3027E0A         call 0xa7e:0x2e3
00eaaa  83C40E             add sp,byte +0xe
00eaad  8B46E8             mov ax,[bp-0x18]
00eab0  A37C0F             mov [0xf7c],ax
00eab3  8B46E6             mov ax,[bp-0x1a]
00eab6  A37E0F             mov [0xf7e],ax
00eab9  8B46FE             mov ax,[bp-0x2]
00eabc  BA0500             mov dx,0x5
00eabf  F7E2               mul dx
00eac1  052000             add ax,0x20
00eac4  50                 push ax
00eac5  B80500             mov ax,0x5
00eac8  50                 push ax
00eac9  9A85360000         call 0x0:0x3685
00eace  83C404             add sp,byte +0x4
00ead1  1E                 push ds
00ead2  B8B710             mov ax,0x10b7
00ead5  50                 push ax
00ead6  9ADF008B13         call 0x138b:0xdf
00eadb  83C404             add sp,byte +0x4
00eade  8B46FE             mov ax,[bp-0x2]
00eae1  BA0700             mov dx,0x7
00eae4  F7E2               mul dx
00eae6  052000             add ax,0x20
00eae9  8946EE             mov [bp-0x12],ax
00eaec  FF36B05A           push word [0x5ab0]
00eaf0  B83200             mov ax,0x32
00eaf3  50                 push ax
00eaf4  16                 push ss
00eaf5  8D46FA             lea ax,[bp-0x6]
00eaf8  50                 push ax
00eaf9  B80100             mov ax,0x1
00eafc  50                 push ax
00eafd  16                 push ss
00eafe  8D46EE             lea ax,[bp-0x12]
00eb01  50                 push ax
00eb02  9AE3027E0A         call 0xa7e:0x2e3
00eb07  83C40E             add sp,byte +0xe
00eb0a  8B46F0             mov ax,[bp-0x10]
00eb0d  A3A80F             mov [0xfa8],ax
00eb10  8B46EE             mov ax,[bp-0x12]
00eb13  A3AA0F             mov [0xfaa],ax
00eb16  FF76EE             push word [bp-0x12]
00eb19  FF76F0             push word [bp-0x10]
00eb1c  9A85360000         call 0x0:0x3685
00eb21  83C404             add sp,byte +0x4
00eb24  FF36B05A           push word [0x5ab0]
00eb28  9A0800FF1C         call 0x1cff:0x8
00eb2d  1E                 push ds
00eb2e  B82B0E             mov ax,0xe2b
00eb31  50                 push ax
00eb32  9ADF008B13         call 0x138b:0xdf
00eb37  83C404             add sp,byte +0x4
00eb3a  FF36AC5A           push word [0x5aac]
00eb3e  9A0800FF1C         call 0x1cff:0x8
00eb43  EB1F               jmp short 0xeb64
00eb45  1E                 push ds
00eb46  B87C0F             mov ax,0xf7c
00eb49  50                 push ax
00eb4a  9A6202C813         call 0x13c8:0x262
00eb4f  83C404             add sp,byte +0x4
00eb52  3C1B               cmp al,0x1b
00eb54  740A               jz 0xeb60
00eb56  C646FD01           mov byte [bp-0x3],0x1
00eb5a  C646F701           mov byte [bp-0x9],0x1
00eb5e  EB04               jmp short 0xeb64
00eb60  C646F601           mov byte [bp-0xa],0x1
00eb64  807EF700           cmp byte [bp-0x9],0x0
00eb68  7506               jnz 0xeb70
00eb6a  807EF600           cmp byte [bp-0xa],0x0
00eb6e  74D5               jz 0xeb45
00eb70  1E                 push ds
00eb71  B8200E             mov ax,0xe20
00eb74  50                 push ax
00eb75  9A0C00F924         call 0x24f9:0xc
00eb7a  83C404             add sp,byte +0x4
00eb7d  0BC0               or ax,ax
00eb7f  7507               jnz 0xeb88
00eb81  C6062B0E00         mov byte [0xe2b],0x0
00eb86  EB43               jmp short 0xebcb
00eb88  C646F700           mov byte [bp-0x9],0x0
00eb8c  FF36B05A           push word [0x5ab0]
00eb90  9A0800FF1C         call 0x1cff:0x8
00eb95  EB1F               jmp short 0xebb6
00eb97  1E                 push ds
00eb98  B8A80F             mov ax,0xfa8
00eb9b  50                 push ax
00eb9c  9A6202C813         call 0x13c8:0x262
00eba1  83C404             add sp,byte +0x4
00eba4  3C1B               cmp al,0x1b
00eba6  740A               jz 0xebb2
00eba8  C646FD01           mov byte [bp-0x3],0x1
00ebac  C646F701           mov byte [bp-0x9],0x1
00ebb0  EB04               jmp short 0xebb6
00ebb2  C646F601           mov byte [bp-0xa],0x1
00ebb6  807EF700           cmp byte [bp-0x9],0x0
00ebba  7506               jnz 0xebc2
00ebbc  807EF600           cmp byte [bp-0xa],0x0
00ebc0  74D5               jz 0xeb97
00ebc2  FF36AC5A           push word [0x5aac]
00ebc6  9A0800FF1C         call 0x1cff:0x8
00ebcb  807EF600           cmp byte [bp-0xa],0x0
00ebcf  7526               jnz 0xebf7
00ebd1  1E                 push ds
00ebd2  B8200E             mov ax,0xe20
00ebd5  50                 push ax
00ebd6  1E                 push ds
00ebd7  B88A59             mov ax,0x598a
00ebda  50                 push ax
00ebdb  9A0900FE24         call 0x24fe:0x9
00ebe0  83C408             add sp,byte +0x8
00ebe3  1E                 push ds
00ebe4  B82B0E             mov ax,0xe2b
00ebe7  50                 push ax
00ebe8  1E                 push ds
00ebe9  B86457             mov ax,0x5764
00ebec  50                 push ax
00ebed  9A0900FE24         call 0x24fe:0x9
00ebf2  83C408             add sp,byte +0x8
00ebf5  EB24               jmp short 0xec1b
00ebf7  1E                 push ds
00ebf8  B86457             mov ax,0x5764
00ebfb  50                 push ax
00ebfc  1E                 push ds
00ebfd  B82B0E             mov ax,0xe2b
00ec00  50                 push ax
00ec01  9A0900FE24         call 0x24fe:0x9
00ec06  83C408             add sp,byte +0x8
00ec09  1E                 push ds
00ec0a  B88A59             mov ax,0x598a
00ec0d  50                 push ax
00ec0e  1E                 push ds
00ec0f  B8200E             mov ax,0xe20
00ec12  50                 push ax
00ec13  9A0900FE24         call 0x24fe:0x9
00ec18  83C408             add sp,byte +0x8
00ec1b  FF76FA             push word [bp-0x6]
00ec1e  9A80087E0A         call 0xa7e:0x880
00ec23  44                 inc sp
00ec24  44                 inc sp
00ec25  FF76F8             push word [bp-0x8]
00ec28  9A80087E0A         call 0xa7e:0x880
00ec2d  44                 inc sp
00ec2e  44                 inc sp
00ec2f  8A46FD             mov al,[bp-0x3]
00ec32  EB00               jmp short 0xec34
00ec34  8BE5               mov sp,bp
00ec36  5D                 pop bp
00ec37  CB                 retf
00ec38  55                 push bp
00ec39  8BEC               mov bp,sp
00ec3b  83EC04             sub sp,byte +0x4
00ec3e  C746FC0000         mov word [bp-0x4],0x0
00ec43  C646FF01           mov byte [bp-0x1],0x1
00ec47  8B5EFC             mov bx,[bp-0x4]
00ec4a  8A878A59           mov al,[bx+0x598a]
00ec4e  98                 cbw
00ec4f  50                 push ax
00ec50  9A0700F526         call 0x26f5:0x7
00ec55  44                 inc sp
00ec56  44                 inc sp
00ec57  50                 push ax
00ec58  C45E06             les bx,[bp+0x6]
00ec5b  035EFC             add bx,[bp-0x4]
00ec5e  268A07             mov al,[es:bx]
00ec61  98                 cbw
00ec62  50                 push ax
00ec63  9A0700F526         call 0x26f5:0x7
00ec68  44                 inc sp
00ec69  44                 inc sp
00ec6a  5A                 pop dx
00ec6b  3BD0               cmp dx,ax
00ec6d  7404               jz 0xec73
00ec6f  C646FF00           mov byte [bp-0x1],0x0
00ec73  FF46FC             inc word [bp-0x4]
00ec76  807EFF01           cmp byte [bp-0x1],0x1
00ec7a  750A               jnz 0xec86
00ec7c  8B5EFC             mov bx,[bp-0x4]
00ec7f  80BF895900         cmp byte [bx+0x5989],0x0
00ec84  75C1               jnz 0xec47
00ec86  8A46FF             mov al,[bp-0x1]
00ec89  EB00               jmp short 0xec8b
00ec8b  8BE5               mov sp,bp
00ec8d  5D                 pop bp
00ec8e  CB                 retf
00ec8f  9A0A02C90B         call 0xbc9:0x20a
00ec94  9A2C1A1E14         call 0x141e:0x1a2c
00ec99  1E                 push ds
00ec9a  B88A59             mov ax,0x598a
00ec9d  50                 push ax
00ec9e  1E                 push ds
00ec9f  B8200E             mov ax,0xe20
00eca2  50                 push ax
00eca3  9A0900FE24         call 0x24fe:0x9
00eca8  83C408             add sp,byte +0x8
00ecab  1E                 push ds
00ecac  B86457             mov ax,0x5764
00ecaf  50                 push ax
00ecb0  1E                 push ds
00ecb1  B82B0E             mov ax,0xe2b
00ecb4  50                 push ax
00ecb5  9A0900FE24         call 0x24fe:0x9
00ecba  83C408             add sp,byte +0x8
00ecbd  A1AE5A             mov ax,[0x5aae]
00ecc0  A35E5F             mov [0x5f5e],ax
00ecc3  CB                 retf
00ecc4  55                 push bp
00ecc5  8BEC               mov bp,sp
00ecc7  83EC18             sub sp,byte +0x18
00ecca  C646E800           mov byte [bp-0x18],0x0
00ecce  C646E900           mov byte [bp-0x17],0x0
00ecd2  803E8A5900         cmp byte [0x598a],0x0
00ecd7  7507               jnz 0xece0
00ecd9  C646E801           mov byte [bp-0x18],0x1
00ecdd  E90801             jmp 0xede8
00ece0  1E                 push ds
00ece1  B86B0F             mov ax,0xf6b
00ece4  50                 push ax
00ece5  9AE30A7E0A         call 0xa7e:0xae3
00ecea  83C404             add sp,byte +0x4
00eced  FF36B05A           push word [0x5ab0]
00ecf1  9A0800FF1C         call 0x1cff:0x8
00ecf6  1E                 push ds
00ecf7  B86457             mov ax,0x5764
00ecfa  50                 push ax
00ecfb  B87300             mov ax,0x73
00ecfe  50                 push ax
00ecff  B84000             mov ax,0x40
00ed02  50                 push ax
00ed03  9ADB077E0A         call 0xa7e:0x7db
00ed08  83C408             add sp,byte +0x8
00ed0b  C746EA5000         mov word [bp-0x16],0x50
00ed10  FF36AC5A           push word [0x5aac]
00ed14  9A0800FF1C         call 0x1cff:0x8
00ed19  FF36AC5A           push word [0x5aac]
00ed1d  B80A00             mov ax,0xa
00ed20  50                 push ax
00ed21  16                 push ss
00ed22  8D46FE             lea ax,[bp-0x2]
00ed25  50                 push ax
00ed26  B80100             mov ax,0x1
00ed29  50                 push ax
00ed2a  16                 push ss
00ed2b  8D46EA             lea ax,[bp-0x16]
00ed2e  50                 push ax
00ed2f  9AE3027E0A         call 0xa7e:0x2e3
00ed34  83C40E             add sp,byte +0xe
00ed37  8B46EC             mov ax,[bp-0x14]
00ed3a  A3920F             mov [0xf92],ax
00ed3d  8B46EA             mov ax,[bp-0x16]
00ed40  A3940F             mov [0xf94],ax
00ed43  8CD3               mov bx,ss
00ed45  8EC3               mov es,bx
00ed47  8D5EF2             lea bx,[bp-0xe]
00ed4a  8C06A40F           mov [0xfa4],es
00ed4e  891EA20F           mov [0xfa2],bx
00ed52  E97A00             jmp 0xedcf
00ed55  B82000             mov ax,0x20
00ed58  50                 push ax
00ed59  B80500             mov ax,0x5
00ed5c  50                 push ax
00ed5d  9A85360000         call 0x0:0x3685
00ed62  83C404             add sp,byte +0x4
00ed65  1E                 push ds
00ed66  B82610             mov ax,0x1026
00ed69  50                 push ax
00ed6a  9ADF008B13         call 0x138b:0xdf
00ed6f  83C404             add sp,byte +0x4
00ed72  1E                 push ds
00ed73  B83A10             mov ax,0x103a
00ed76  50                 push ax
00ed77  9A58067E0A         call 0xa7e:0x658
00ed7c  83C404             add sp,byte +0x4
00ed7f  B000               mov al,0x0
00ed81  50                 push ax
00ed82  B80B00             mov ax,0xb
00ed85  50                 push ax
00ed86  16                 push ss
00ed87  8D46F2             lea ax,[bp-0xe]
00ed8a  50                 push ax
00ed8b  9A08000325         call 0x2503:0x8
00ed90  83C408             add sp,byte +0x8
00ed93  1E                 push ds
00ed94  B8920F             mov ax,0xf92
00ed97  50                 push ax
00ed98  9A6202C813         call 0x13c8:0x262
00ed9d  83C404             add sp,byte +0x4
00eda0  3C1B               cmp al,0x1b
00eda2  7427               jz 0xedcb
00eda4  16                 push ss
00eda5  8D46F2             lea ax,[bp-0xe]
00eda8  50                 push ax
00eda9  0E                 push cs
00edaa  E88BFE             call 0xec38
00edad  83C404             add sp,byte +0x4
00edb0  8846E8             mov [bp-0x18],al
00edb3  807EE800           cmp byte [bp-0x18],0x0
00edb7  7510               jnz 0xedc9
00edb9  B001               mov al,0x1
00edbb  50                 push ax
00edbc  1E                 push ds
00edbd  B8F20F             mov ax,0xff2
00edc0  50                 push ax
00edc1  9A8A077E0A         call 0xa7e:0x78a
00edc6  83C406             add sp,byte +0x6
00edc9  EB04               jmp short 0xedcf
00edcb  C646E901           mov byte [bp-0x17],0x1
00edcf  807EE800           cmp byte [bp-0x18],0x0
00edd3  7509               jnz 0xedde
00edd5  807EE900           cmp byte [bp-0x17],0x0
00edd9  7503               jnz 0xedde
00eddb  E977FF             jmp 0xed55
00edde  FF76FE             push word [bp-0x2]
00ede1  9A80087E0A         call 0xa7e:0x880
00ede6  44                 inc sp
00ede7  44                 inc sp
00ede8  8A46E8             mov al,[bp-0x18]
00edeb  EB00               jmp short 0xeded
00eded  8BE5               mov sp,bp
00edef  5D                 pop bp
00edf0  CB                 retf
00edf1  55                 push bp
00edf2  8BEC               mov bp,sp
00edf4  81ECAE00           sub sp,0xae
00edf8  C78656FF0100       mov word [bp-0xaa],0x1
00edfe  C68659FF00         mov byte [bp-0xa7],0x0
00ee03  16                 push ss
00ee04  8D865AFF           lea ax,[bp-0xa6]
00ee08  50                 push ax
00ee09  1E                 push ds
00ee0a  B86A10             mov ax,0x106a
00ee0d  50                 push ax
00ee0e  B90100             mov cx,0x1
00ee11  9A40260000         call 0x0:0x2640
00ee16  16                 push ss
00ee17  8D865CFF           lea ax,[bp-0xa4]
00ee1b  50                 push ax
00ee1c  1E                 push ds
00ee1d  B86C10             mov ax,0x106c
00ee20  50                 push ax
00ee21  B92000             mov cx,0x20
00ee24  9A40260000         call 0x0:0x2640
00ee29  C7867CFF8000       mov word [bp-0x84],0x80
00ee2f  C6867FFF01         mov byte [bp-0x81],0x1
00ee34  9A29007E0A         call 0xa7e:0x29
00ee39  0E                 push cs
00ee3a  E852FE             call 0xec8f
00ee3d  1E                 push ds
00ee3e  B82A0F             mov ax,0xf2a
00ee41  50                 push ax
00ee42  16                 push ss
00ee43  8D4680             lea ax,[bp-0x80]
00ee46  50                 push ax
00ee47  9A0900FE24         call 0x24fe:0x9
00ee4c  83C408             add sp,byte +0x8
00ee4f  1E                 push ds
00ee50  B83911             mov ax,0x1139
00ee53  50                 push ax
00ee54  16                 push ss
00ee55  8D4680             lea ax,[bp-0x80]
00ee58  50                 push ax
00ee59  9A0A00F524         call 0x24f5:0xa
00ee5e  83C408             add sp,byte +0x8
00ee61  A0BE61             mov al,[0x61be]
00ee64  B400               mov ah,0x0
00ee66  8BD8               mov bx,ax
00ee68  8A878204           mov al,[bx+0x482]
00ee6c  98                 cbw
00ee6d  50                 push ax
00ee6e  33C0               xor ax,ax
00ee70  50                 push ax
00ee71  9A0C00791D         call 0x1d79:0xc
00ee76  0E                 push cs
00ee77  E84AFE             call 0xecc4
00ee7a  3C01               cmp al,0x1
00ee7c  7403               jz 0xee81
00ee7e  E9EF01             jmp 0xf070
00ee81  9A29007E0A         call 0xa7e:0x29
00ee86  B82000             mov ax,0x20
00ee89  50                 push ax
00ee8a  9AE300791D         call 0x1d79:0xe3
00ee8f  E9D401             jmp 0xf066
00ee92  80BE7FFF00         cmp byte [bp-0x81],0x0
00ee97  7457               jz 0xeef0
00ee99  FF36AC5A           push word [0x5aac]
00ee9d  9A0800FF1C         call 0x1cff:0x8
00eea2  1E                 push ds
00eea3  B86B0F             mov ax,0xf6b
00eea6  50                 push ax
00eea7  9AE30A7E0A         call 0xa7e:0xae3
00eeac  83C404             add sp,byte +0x4
00eeaf  A0BE61             mov al,[0x61be]
00eeb2  B400               mov ah,0x0
00eeb4  8BD8               mov bx,ax
00eeb6  8A878204           mov al,[bx+0x482]
00eeba  98                 cbw
00eebb  50                 push ax
00eebc  33C0               xor ax,ax
00eebe  50                 push ax
00eebf  9A0C00791D         call 0x1d79:0xc
00eec4  B82000             mov ax,0x20
00eec7  50                 push ax
00eec8  B80500             mov ax,0x5
00eecb  50                 push ax
00eecc  9A85360000         call 0x0:0x3685
00eed1  83C404             add sp,byte +0x4
00eed4  1E                 push ds
00eed5  B8590F             mov ax,0xf59
00eed8  50                 push ax
00eed9  9ADF008B13         call 0x138b:0xdf
00eede  83C404             add sp,byte +0x4
00eee1  16                 push ss
00eee2  8D4680             lea ax,[bp-0x80]
00eee5  50                 push ax
00eee6  9A58067E0A         call 0xa7e:0x658
00eeeb  83C404             add sp,byte +0x4
00eeee  EB05               jmp short 0xeef5
00eef0  C6867FFF01         mov byte [bp-0x81],0x1
00eef5  F606AA5A01         test byte [0x5aaa],0x1
00eefa  741C               jz 0xef18
00eefc  1E                 push ds
00eefd  B84411             mov ax,0x1144
00ef00  50                 push ax
00ef01  8B9672FF           mov dx,[bp-0x8e]
00ef05  8B8670FF           mov ax,[bp-0x90]
00ef09  051000             add ax,0x10
00ef0c  52                 push dx
00ef0d  50                 push ax
00ef0e  9A0900FE24         call 0x24fe:0x9
00ef13  83C408             add sp,byte +0x8
00ef16  EB1A               jmp short 0xef32
00ef18  1E                 push ds
00ef19  B84811             mov ax,0x1148
00ef1c  50                 push ax
00ef1d  8B9672FF           mov dx,[bp-0x8e]
00ef21  8B8670FF           mov ax,[bp-0x90]
00ef25  051000             add ax,0x10
00ef28  52                 push dx
00ef29  50                 push ax
00ef2a  9A0900FE24         call 0x24fe:0x9
00ef2f  83C408             add sp,byte +0x8
00ef32  FFB656FF           push word [bp-0xaa]
00ef36  1E                 push ds
00ef37  B88C10             mov ax,0x108c
00ef3a  50                 push ax
00ef3b  16                 push ss
00ef3c  8D8653FF           lea ax,[bp-0xad]
00ef40  50                 push ax
00ef41  FFB67CFF           push word [bp-0x84]
00ef45  16                 push ss
00ef46  8D865CFF           lea ax,[bp-0xa4]
00ef4a  50                 push ax
00ef4b  16                 push ss
00ef4c  8D865AFF           lea ax,[bp-0xa6]
00ef50  50                 push ax
00ef51  9ADB0B430D         call 0xd43:0xbdb
00ef56  83C414             add sp,byte +0x14
00ef59  898654FF           mov [bp-0xac],ax
00ef5d  83BE54FF00         cmp word [bp-0xac],byte +0x0
00ef62  7408               jz 0xef6c
00ef64  8B8654FF           mov ax,[bp-0xac]
00ef68  898656FF           mov [bp-0xaa],ax
00ef6c  80BE53FF1B         cmp byte [bp-0xad],0x1b
00ef71  7506               jnz 0xef79
00ef73  C78654FF0700       mov word [bp-0xac],0x7
00ef79  8B8654FF           mov ax,[bp-0xac]
00ef7d  48                 dec ax
00ef7e  3D0600             cmp ax,0x6
00ef81  7603               jna 0xef86
00ef83  E9DE00             jmp 0xf064
00ef86  8BD8               mov bx,ax
00ef88  D1E3               shl bx,1
00ef8a  2EFFA76F05         jmp [cs:bx+0x56f]
00ef8f  7D05               jnl 0xef96
00ef91  95                 xchg ax,bp
00ef92  05A705             add ax,0x5a7
00ef95  B905DA             mov cx,0xda05
00ef98  052C06             add ax,0x62c
00ef9b  38069A29           cmp [0x299a],al
00ef9f  007E0A             add [bp+0xa],bh
00efa2  FF365E5F           push word [0x5f5e]
00efa6  9AA3141E14         call 0x141e:0x14a3
00efab  44                 inc sp
00efac  44                 inc sp
00efad  9A29007E0A         call 0xa7e:0x29
00efb2  E9B100             jmp 0xf066
00efb5  9A29007E0A         call 0xa7e:0x29
00efba  9ABC061E14         call 0x141e:0x6bc
00efbf  9A29007E0A         call 0xa7e:0x29
00efc4  E99F00             jmp 0xf066
00efc7  9A29007E0A         call 0xa7e:0x29
00efcc  9A0E161E14         call 0x141e:0x160e
00efd1  9A29007E0A         call 0xa7e:0x29
00efd6  E98D00             jmp 0xf066
00efd9  9A29007E0A         call 0xa7e:0x29
00efde  0E                 push cs
00efdf  E83FFA             call 0xea21
00efe2  3C01               cmp al,0x1
00efe4  750D               jnz 0xeff3
00efe6  1E                 push ds
00efe7  B86C58             mov ax,0x586c
00efea  50                 push ax
00efeb  9A5406A20E         call 0xea2:0x654
00eff0  83C404             add sp,byte +0x4
00eff3  9A29007E0A         call 0xa7e:0x29
00eff8  EB6C               jmp short 0xf066
00effa  F606AA5A01         test byte [0x5aaa],0x1
00efff  740F               jz 0xf010
00f001  8026AA5AFE         and byte [0x5aaa],0xfe
00f006  9A2F035F0B         call 0xb5f:0x32f
00f00b  A29608             mov [0x896],al
00f00e  EB14               jmp short 0xf024
00f010  800EAA5A01         or byte [0x5aaa],0x1
00f015  9A06035F0B         call 0xb5f:0x306
00f01a  9A0C025F0B         call 0xb5f:0x20c
00f01f  C606960800         mov byte [0x896],0x0
00f024  1E                 push ds
00f025  B86C58             mov ax,0x586c
00f028  50                 push ax
00f029  9A5406A20E         call 0xea2:0x654
00f02e  83C404             add sp,byte +0x4
00f031  1E                 push ds
00f032  B84B11             mov ax,0x114b
00f035  50                 push ax
00f036  FF368C10           push word [0x108c]
00f03a  33C0               xor ax,ax
00f03c  50                 push ax
00f03d  9ADB077E0A         call 0xa7e:0x7db
00f042  83C408             add sp,byte +0x8
00f045  C6867FFF00         mov byte [bp-0x81],0x0
00f04a  EB1A               jmp short 0xf066
00f04c  9A29007E0A         call 0xa7e:0x29
00f051  9A0D000513         call 0x1305:0xd
00f056  EB0E               jmp short 0xf066
00f058  9A29007E0A         call 0xa7e:0x29
00f05d  C68659FF01         mov byte [bp-0xa7],0x1
00f062  EB02               jmp short 0xf066
00f064  EB00               jmp short 0xf066
00f066  80BE59FF00         cmp byte [bp-0xa7],0x0
00f06b  7503               jnz 0xf070
00f06d  E922FE             jmp 0xee92
00f070  8BE5               mov sp,bp
00f072  5D                 pop bp
00f073  CB                 retf
00f074  55                 push bp
00f075  8BEC               mov bp,sp
00f077  83EC02             sub sp,byte +0x2
00f07a  C646FF01           mov byte [bp-0x1],0x1
00f07e  9A98131E14         call 0x141e:0x1398
00f083  1E                 push ds
00f084  B8200E             mov ax,0xe20
00f087  50                 push ax
00f088  1E                 push ds
00f089  B88A59             mov ax,0x598a
00f08c  50                 push ax
00f08d  9A0900FE24         call 0x24fe:0x9
00f092  83C408             add sp,byte +0x8
00f095  1E                 push ds
00f096  B82B0E             mov ax,0xe2b
00f099  50                 push ax
00f09a  1E                 push ds
00f09b  B86457             mov ax,0x5764
00f09e  50                 push ax
00f09f  9A0900FE24         call 0x24fe:0x9
00f0a4  83C408             add sp,byte +0x8
00f0a7  A15E5F             mov ax,[0x5f5e]
00f0aa  A3AE5A             mov [0x5aae],ax
00f0ad  FF7608             push word [bp+0x8]
00f0b0  FF7606             push word [bp+0x6]
00f0b3  1E                 push ds
00f0b4  B86C58             mov ax,0x586c
00f0b7  50                 push ax
00f0b8  9A0900FE24         call 0x24fe:0x9
00f0bd  83C408             add sp,byte +0x8
00f0c0  9A1D02C90B         call 0xbc9:0x21d
00f0c5  0AC0               or al,al
00f0c7  7525               jnz 0xf0ee
00f0c9  1E                 push ds
00f0ca  B87003             mov ax,0x370
00f0cd  50                 push ax
00f0ce  1E                 push ds
00f0cf  B88D11             mov ax,0x118d
00f0d2  50                 push ax
00f0d3  1E                 push ds
00f0d4  B87A11             mov ax,0x117a
00f0d7  50                 push ax
00f0d8  1E                 push ds
00f0d9  B86411             mov ax,0x1164
00f0dc  50                 push ax
00f0dd  1E                 push ds
00f0de  B85111             mov ax,0x1151
00f0e1  50                 push ax
00f0e2  9A0100A907         call 0x7a9:0x1
00f0e7  83C414             add sp,byte +0x14
00f0ea  C646FF00           mov byte [bp-0x1],0x0
00f0ee  9AA904C90B         call 0xbc9:0x4a9
00f0f3  9A5F02C90B         call 0xbc9:0x25f
00f0f8  8A46FF             mov al,[bp-0x1]
00f0fb  EB00               jmp short 0xf0fd
00f0fd  8BE5               mov sp,bp
00f0ff  5D                 pop bp
