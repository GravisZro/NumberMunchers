01eaf0  5E                 pop si
01eaf1  07                 pop es
01eaf2  1F                 pop ds
01eaf3  8BE5               mov sp,bp
01eaf5  5D                 pop bp
01eaf6  CA0600             retf 0x6
01eaf9  005352             add [bp+di+0x52],dl
01eafc  8A7EEC             mov bh,[bp-0x14]
01eaff  80C705             add bh,0x5
01eb02  887EEC             mov [bp-0x14],bh
01eb05  B009               mov al,0x9
01eb07  8AE7               mov ah,bh
01eb09  BACE03             mov dx,0x3ce
01eb0c  EF                 out dx,ax
01eb0d  5A                 pop dx
01eb0e  5B                 pop bx
01eb0f  8B7E08             mov di,[bp+0x8]
01eb12  CB                 retf
01eb13  268B4518           mov ax,[es:di+0x18]
01eb17  8946F0             mov [bp-0x10],ax
01eb1a  8B4606             mov ax,[bp+0x6]
01eb1d  8BD8               mov bx,ax
01eb1f  B105               mov cl,0x5
01eb21  D3EB               shr bx,cl
01eb23  885EEC             mov [bp-0x14],bl
01eb26  D3E3               shl bx,cl
01eb28  2BC3               sub ax,bx
01eb2a  86E0               xchg ah,al
01eb2c  D1E0               shl ax,1
01eb2e  8BD0               mov dx,ax
01eb30  D1E8               shr ax,1
01eb32  D1E8               shr ax,1
01eb34  03D0               add dx,ax
01eb36  8B4608             mov ax,[bp+0x8]
01eb39  03D0               add dx,ax
01eb3b  8B46DC             mov ax,[bp-0x24]
01eb3e  8BD8               mov bx,ax
01eb40  B103               mov cl,0x3
01eb42  D3E8               shr ax,cl
01eb44  8946F2             mov [bp-0xe],ax
01eb47  D3E0               shl ax,cl
01eb49  3BC3               cmp ax,bx
01eb4b  7403               jz 0x1eb50
01eb4d  FF46F2             inc word [bp-0xe]
01eb50  8B4452             mov ax,[si+0x52]
01eb53  8946F4             mov [bp-0xc],ax
01eb56  268B451E           mov ax,[es:di+0x1e]
01eb5a  8EC0               mov es,ax
01eb5c  8BFA               mov di,dx
01eb5e  B00F               mov al,0xf
01eb60  B405               mov ah,0x5
01eb62  BACE03             mov dx,0x3ce
01eb65  EF                 out dx,ax
01eb66  8A46EC             mov al,[bp-0x14]
01eb69  8AE0               mov ah,al
01eb6b  D0E0               shl al,1
01eb6d  D0E0               shl al,1
01eb6f  02C4               add al,ah
01eb71  8846EC             mov [bp-0x14],al
01eb74  B009               mov al,0x9
01eb76  8A66EC             mov ah,[bp-0x14]
01eb79  BACE03             mov dx,0x3ce
01eb7c  EF                 out dx,ax
01eb7d  8B5EF0             mov bx,[bp-0x10]
01eb80  2B5EDC             sub bx,[bp-0x24]
01eb83  8B5450             mov dx,[si+0x50]
01eb86  2B56F2             sub dx,[bp-0xe]
01eb89  8B444E             mov ax,[si+0x4e]
01eb8c  8ED8               mov ds,ax
01eb8e  8B76DE             mov si,[bp-0x22]
01eb91  FC                 cld
01eb92  8B46D6             mov ax,[bp-0x2a]
01eb95  3D0000             cmp ax,0x0
01eb98  7410               jz 0x1ebaa
01eb9a  3D0300             cmp ax,0x3
01eb9d  7453               jz 0x1ebf2
01eb9f  3D0100             cmp ax,0x1
01eba2  7503               jnz 0x1eba7
01eba4  E99500             jmp 0x1ec3c
01eba7  E9DB00             jmp 0x1ec85
01ebaa  8B4EDC             mov cx,[bp-0x24]
01ebad  51                 push cx
01ebae  83F908             cmp cx,byte +0x8
01ebb1  7603               jna 0x1ebb6
01ebb3  B90800             mov cx,0x8
01ebb6  AC                 lodsb
01ebb7  8AE0               mov ah,al
01ebb9  8A46D4             mov al,[bp-0x2c]
01ebbc  D0E4               shl ah,1
01ebbe  720D               jc 0x1ebcd
01ebc0  F746D02000         test word [bp-0x30],0x20
01ebc5  7403               jz 0x1ebca
01ebc7  47                 inc di
01ebc8  EB04               jmp short 0xebce
01ebca  8A46D2             mov al,[bp-0x2e]
01ebcd  AA                 stosb
01ebce  E2E9               loop 0xebb9
01ebd0  59                 pop cx
01ebd1  83F908             cmp cx,byte +0x8
01ebd4  7605               jna 0x1ebdb
01ebd6  83E908             sub cx,byte +0x8
01ebd9  EBD2               jmp short 0xebad
01ebdb  03F2               add si,dx
01ebdd  03FB               add di,bx
01ebdf  81FF0050           cmp di,0x5000
01ebe3  7205               jc 0x1ebea
01ebe5  9A0A00AF1E         call 0x1eaf:0xa
01ebea  FF4EF4             dec word [bp-0xc]
01ebed  75BB               jnz 0x1ebaa
01ebef  E9DA00             jmp 0x1eccc
01ebf2  8B4EDC             mov cx,[bp-0x24]
01ebf5  51                 push cx
01ebf6  83F908             cmp cx,byte +0x8
01ebf9  7603               jna 0x1ebfe
01ebfb  B90800             mov cx,0x8
01ebfe  AC                 lodsb
01ebff  8AE0               mov ah,al
01ec01  8A46D4             mov al,[bp-0x2c]
01ec04  D0E4               shl ah,1
01ec06  720C               jc 0x1ec14
01ec08  F746D02000         test word [bp-0x30],0x20
01ec0d  7502               jnz 0x1ec11
01ec0f  EB06               jmp short 0xec17
01ec11  8A46D2             mov al,[bp-0x2e]
01ec14  263005             xor [es:di],al
01ec17  47                 inc di
01ec18  E2E7               loop 0xec01
01ec1a  59                 pop cx
01ec1b  83F908             cmp cx,byte +0x8
01ec1e  7605               jna 0x1ec25
01ec20  83E908             sub cx,byte +0x8
01ec23  EBD0               jmp short 0xebf5
01ec25  03F2               add si,dx
01ec27  03FB               add di,bx
01ec29  81FF0050           cmp di,0x5000
01ec2d  7205               jc 0x1ec34
01ec2f  9A0A00AF1E         call 0x1eaf:0xa
01ec34  FF4EF4             dec word [bp-0xc]
01ec37  75B9               jnz 0x1ebf2
01ec39  E99000             jmp 0x1eccc
01ec3c  8B4EDC             mov cx,[bp-0x24]
01ec3f  51                 push cx
01ec40  83F908             cmp cx,byte +0x8
01ec43  7603               jna 0x1ec48
01ec45  B90800             mov cx,0x8
01ec48  AC                 lodsb
01ec49  8AE0               mov ah,al
01ec4b  8A46D4             mov al,[bp-0x2c]
01ec4e  D0E4               shl ah,1
01ec50  720C               jc 0x1ec5e
01ec52  F746D02000         test word [bp-0x30],0x20
01ec57  7502               jnz 0x1ec5b
01ec59  EB06               jmp short 0xec61
01ec5b  8A46D2             mov al,[bp-0x2e]
01ec5e  262005             and [es:di],al
01ec61  47                 inc di
01ec62  E2E7               loop 0xec4b
01ec64  59                 pop cx
01ec65  83F908             cmp cx,byte +0x8
01ec68  7605               jna 0x1ec6f
01ec6a  83E908             sub cx,byte +0x8
01ec6d  EBD0               jmp short 0xec3f
01ec6f  03F2               add si,dx
01ec71  03FB               add di,bx
01ec73  81FF0050           cmp di,0x5000
01ec77  7205               jc 0x1ec7e
01ec79  9A0A00AF1E         call 0x1eaf:0xa
01ec7e  FF4EF4             dec word [bp-0xc]
01ec81  75B9               jnz 0x1ec3c
01ec83  EB47               jmp short 0xeccc
01ec85  8B4EDC             mov cx,[bp-0x24]
01ec88  51                 push cx
01ec89  83F908             cmp cx,byte +0x8
01ec8c  7603               jna 0x1ec91
01ec8e  B90800             mov cx,0x8
01ec91  AC                 lodsb
01ec92  8AE0               mov ah,al
01ec94  8A46D4             mov al,[bp-0x2c]
01ec97  D0E4               shl ah,1
01ec99  720C               jc 0x1eca7
01ec9b  F746D02000         test word [bp-0x30],0x20
01eca0  7502               jnz 0x1eca4
01eca2  EB06               jmp short 0xecaa
01eca4  8A46D2             mov al,[bp-0x2e]
01eca7  260805             or [es:di],al
01ecaa  47                 inc di
01ecab  E2E7               loop 0xec94
01ecad  59                 pop cx
01ecae  83F908             cmp cx,byte +0x8
01ecb1  7605               jna 0x1ecb8
01ecb3  83E908             sub cx,byte +0x8
01ecb6  EBD0               jmp short 0xec88
01ecb8  03F2               add si,dx
01ecba  03FB               add di,bx
01ecbc  81FF0050           cmp di,0x5000
01ecc0  7205               jc 0x1ecc7
01ecc2  9A0A00AF1E         call 0x1eaf:0xa
01ecc7  FF4EF4             dec word [bp-0xc]
01ecca  75B9               jnz 0x1ec85
01eccc  F746D00500         test word [bp-0x30],0x5
01ecd1  7502               jnz 0x1ecd5
01ecd3  EB7A               jmp short 0xed4f
01ecd5  8B46D8             mov ax,[bp-0x28]
01ecd8  50                 push ax
01ecd9  9A9A01651C         call 0x1c65:0x19a
01ecde  8BF3               mov si,bx
01ece0  8BC2               mov ax,dx
01ece2  8ED8               mov ds,ax
01ece4  F746D00400         test word [bp-0x30],0x4
01ece9  7440               jz 0x1ed2b
01eceb  8B4606             mov ax,[bp+0x6]
01ecee  0346CE             add ax,[bp-0x32]
01ecf1  8BD8               mov bx,ax
01ecf3  B105               mov cl,0x5
01ecf5  D3EB               shr bx,cl
01ecf7  53                 push bx
01ecf8  8AFB               mov bh,bl
01ecfa  D0E3               shl bl,1
01ecfc  D0E3               shl bl,1
01ecfe  02DF               add bl,bh
01ed00  885EEC             mov [bp-0x14],bl
01ed03  5B                 pop bx
01ed04  D3E3               shl bx,cl
01ed06  2BC3               sub ax,bx
01ed08  86E0               xchg ah,al
01ed0a  D1E0               shl ax,1
01ed0c  8BF8               mov di,ax
01ed0e  D1E8               shr ax,1
01ed10  D1E8               shr ax,1
01ed12  03F8               add di,ax
01ed14  8B4608             mov ax,[bp+0x8]
01ed17  03F8               add di,ax
01ed19  B009               mov al,0x9
01ed1b  8A66EC             mov ah,[bp-0x14]
01ed1e  BACE03             mov dx,0x3ce
01ed21  EF                 out dx,ax
01ed22  8B4EDC             mov cx,[bp-0x24]
01ed25  8A46D4             mov al,[bp-0x2c]
01ed28  AA                 stosb
01ed29  E2FD               loop 0xed28
01ed2b  F746D00100         test word [bp-0x30],0x1
01ed30  741D               jz 0x1ed4f
01ed32  C7440E2000         mov word [si+0xe],0x20
01ed37  8B460A             mov ax,[bp+0xa]
01ed3a  50                 push ax
01ed3b  8B4608             mov ax,[bp+0x8]
01ed3e  40                 inc ax
01ed3f  50                 push ax
01ed40  8B4606             mov ax,[bp+0x6]
01ed43  50                 push ax
01ed44  9A0600821F         call 0x1f82:0x6
01ed49  8B46D0             mov ax,[bp-0x30]
01ed4c  89440E             mov [si+0xe],ax
01ed4f  C746FE0000         mov word [bp-0x2],0x0
01ed54  B009               mov al,0x9
01ed56  B400               mov ah,0x0
01ed58  BACE03             mov dx,0x3ce
01ed5b  EF                 out dx,ax
01ed5c  B00F               mov al,0xf
01ed5e  B400               mov ah,0x0
01ed60  BACE03             mov dx,0x3ce
01ed63  EF                 out dx,ax
01ed64  8B46FE             mov ax,[bp-0x2]
01ed67  5F                 pop di
01ed68  5E                 pop si
01ed69  07                 pop es
01ed6a  1F                 pop ds
01ed6b  8BE5               mov sp,bp
01ed6d  5D                 pop bp
01ed6e  CA0600             retf 0x6
01ed71  00268B45           add [0x458b],ah
01ed75  188946F0           sbb [bx+di-0xfba],cl
01ed79  8B46F0             mov ax,[bp-0x10]
01ed7c  8B5E06             mov bx,[bp+0x6]
01ed7f  F7E3               mul bx
01ed81  8B5E08             mov bx,[bp+0x8]
01ed84  03C3               add ax,bx
01ed86  83D200             adc dx,byte +0x0
01ed89  8856EC             mov [bp-0x14],dl
01ed8c  8BD0               mov dx,ax
01ed8e  8B46DC             mov ax,[bp-0x24]
01ed91  8BD8               mov bx,ax
01ed93  B103               mov cl,0x3
01ed95  D3E8               shr ax,cl
01ed97  8946F2             mov [bp-0xe],ax
01ed9a  D3E0               shl ax,cl
01ed9c  3BC3               cmp ax,bx
01ed9e  7403               jz 0x1eda3
01eda0  FF46F2             inc word [bp-0xe]
01eda3  8B4452             mov ax,[si+0x52]
01eda6  8946F4             mov [bp-0xc],ax
01eda9  268B451E           mov ax,[es:di+0x1e]
01edad  8EC0               mov es,ax
01edaf  8BFA               mov di,dx
01edb1  50                 push ax
01edb2  8A46EC             mov al,[bp-0x14]
01edb5  8AE0               mov ah,al
01edb7  D0E4               shl ah,1
01edb9  D0E4               shl ah,1
01edbb  D0E4               shl ah,1
01edbd  0AC4               or al,ah
01edbf  0C40               or al,0x40
01edc1  BACD03             mov dx,0x3cd
01edc4  EE                 out dx,al
01edc5  58                 pop ax
01edc6  8B5EF0             mov bx,[bp-0x10]
01edc9  2B5EDC             sub bx,[bp-0x24]
01edcc  8B5450             mov dx,[si+0x50]
01edcf  2B56F2             sub dx,[bp-0xe]
01edd2  8B444E             mov ax,[si+0x4e]
01edd5  8ED8               mov ds,ax
01edd7  8B76DE             mov si,[bp-0x22]
01edda  FC                 cld
01eddb  8B46D6             mov ax,[bp-0x2a]
01edde  3D0000             cmp ax,0x0
01ede1  7413               jz 0x1edf6
01ede3  3D0300             cmp ax,0x3
01ede6  7503               jnz 0x1edeb
01ede8  E98000             jmp 0x1ee6b
01edeb  3D0100             cmp ax,0x1
01edee  7503               jnz 0x1edf3
01edf0  E9ED00             jmp 0x1eee0
01edf3  E95E01             jmp 0x1ef54
01edf6  8B4EDC             mov cx,[bp-0x24]
01edf9  51                 push cx
01edfa  83F908             cmp cx,byte +0x8
01edfd  7603               jna 0x1ee02
01edff  B90800             mov cx,0x8
01ee02  AC                 lodsb
01ee03  8AE0               mov ah,al
01ee05  8A46D4             mov al,[bp-0x2c]
01ee08  D0E4               shl ah,1
01ee0a  720A               jc 0x1ee16
01ee0c  F746D02000         test word [bp-0x30],0x20
01ee11  7506               jnz 0x1ee19
01ee13  8A46D2             mov al,[bp-0x2e]
01ee16  268805             mov [es:di],al
01ee19  47                 inc di
01ee1a  751A               jnz 0x1ee36
01ee1c  FE46EC             inc byte [bp-0x14]
01ee1f  52                 push dx
01ee20  50                 push ax
01ee21  8A46EC             mov al,[bp-0x14]
01ee24  8AE0               mov ah,al
01ee26  D0E4               shl ah,1
01ee28  D0E4               shl ah,1
01ee2a  D0E4               shl ah,1
01ee2c  0AC4               or al,ah
01ee2e  0C40               or al,0x40
01ee30  BACD03             mov dx,0x3cd
01ee33  EE                 out dx,al
01ee34  58                 pop ax
01ee35  5A                 pop dx
01ee36  E2CD               loop 0xee05
01ee38  59                 pop cx
01ee39  83F908             cmp cx,byte +0x8
01ee3c  7605               jna 0x1ee43
01ee3e  83E908             sub cx,byte +0x8
01ee41  EBB6               jmp short 0xedf9
01ee43  03F2               add si,dx
01ee45  03FB               add di,bx
01ee47  731A               jnc 0x1ee63
01ee49  FE46EC             inc byte [bp-0x14]
01ee4c  52                 push dx
01ee4d  50                 push ax
01ee4e  8A46EC             mov al,[bp-0x14]
01ee51  8AE0               mov ah,al
01ee53  D0E4               shl ah,1
01ee55  D0E4               shl ah,1
01ee57  D0E4               shl ah,1
01ee59  0AC4               or al,ah
01ee5b  0C40               or al,0x40
01ee5d  BACD03             mov dx,0x3cd
01ee60  EE                 out dx,al
01ee61  58                 pop ax
01ee62  5A                 pop dx
01ee63  FF4EF4             dec word [bp-0xc]
01ee66  758E               jnz 0x1edf6
01ee68  E95B01             jmp 0x1efc6
01ee6b  8B4EDC             mov cx,[bp-0x24]
01ee6e  51                 push cx
01ee6f  83F908             cmp cx,byte +0x8
01ee72  7603               jna 0x1ee77
01ee74  B90800             mov cx,0x8
01ee77  AC                 lodsb
01ee78  8AE0               mov ah,al
01ee7a  8A46D4             mov al,[bp-0x2c]
01ee7d  D0E4               shl ah,1
01ee7f  720A               jc 0x1ee8b
01ee81  F746D02000         test word [bp-0x30],0x20
01ee86  7506               jnz 0x1ee8e
01ee88  8A46D2             mov al,[bp-0x2e]
01ee8b  263005             xor [es:di],al
01ee8e  47                 inc di
01ee8f  751A               jnz 0x1eeab
01ee91  FE46EC             inc byte [bp-0x14]
01ee94  52                 push dx
01ee95  50                 push ax
01ee96  8A46EC             mov al,[bp-0x14]
01ee99  8AE0               mov ah,al
01ee9b  D0E4               shl ah,1
01ee9d  D0E4               shl ah,1
01ee9f  D0E4               shl ah,1
01eea1  0AC4               or al,ah
01eea3  0C40               or al,0x40
01eea5  BACD03             mov dx,0x3cd
01eea8  EE                 out dx,al
01eea9  58                 pop ax
01eeaa  5A                 pop dx
01eeab  E2CD               loop 0xee7a
01eead  59                 pop cx
01eeae  83F908             cmp cx,byte +0x8
01eeb1  7605               jna 0x1eeb8
01eeb3  83E908             sub cx,byte +0x8
01eeb6  EBB6               jmp short 0xee6e
01eeb8  03F2               add si,dx
01eeba  03FB               add di,bx
01eebc  731A               jnc 0x1eed8
01eebe  FE46EC             inc byte [bp-0x14]
01eec1  52                 push dx
01eec2  50                 push ax
01eec3  8A46EC             mov al,[bp-0x14]
01eec6  8AE0               mov ah,al
01eec8  D0E4               shl ah,1
01eeca  D0E4               shl ah,1
01eecc  D0E4               shl ah,1
01eece  0AC4               or al,ah
01eed0  0C40               or al,0x40
01eed2  BACD03             mov dx,0x3cd
01eed5  EE                 out dx,al
01eed6  58                 pop ax
01eed7  5A                 pop dx
01eed8  FF4EF4             dec word [bp-0xc]
01eedb  758E               jnz 0x1ee6b
01eedd  E9E600             jmp 0x1efc6
01eee0  8B4EDC             mov cx,[bp-0x24]
01eee3  51                 push cx
01eee4  83F908             cmp cx,byte +0x8
01eee7  7603               jna 0x1eeec
01eee9  B90800             mov cx,0x8
01eeec  AC                 lodsb
01eeed  8AE0               mov ah,al
01eeef  8A46D4             mov al,[bp-0x2c]
01eef2  D0E4               shl ah,1
01eef4  720A               jc 0x1ef00
01eef6  F746D02000         test word [bp-0x30],0x20
01eefb  7506               jnz 0x1ef03
01eefd  8A46D2             mov al,[bp-0x2e]
01ef00  262005             and [es:di],al
01ef03  47                 inc di
01ef04  751A               jnz 0x1ef20
01ef06  FE46EC             inc byte [bp-0x14]
01ef09  52                 push dx
01ef0a  50                 push ax
01ef0b  8A46EC             mov al,[bp-0x14]
01ef0e  8AE0               mov ah,al
01ef10  D0E4               shl ah,1
01ef12  D0E4               shl ah,1
01ef14  D0E4               shl ah,1
01ef16  0AC4               or al,ah
01ef18  0C40               or al,0x40
01ef1a  BACD03             mov dx,0x3cd
01ef1d  EE                 out dx,al
01ef1e  58                 pop ax
01ef1f  5A                 pop dx
01ef20  E2CD               loop 0xeeef
01ef22  59                 pop cx
01ef23  83F908             cmp cx,byte +0x8
01ef26  7605               jna 0x1ef2d
01ef28  83E908             sub cx,byte +0x8
01ef2b  EBB6               jmp short 0xeee3
01ef2d  03F2               add si,dx
01ef2f  03FB               add di,bx
01ef31  731A               jnc 0x1ef4d
01ef33  FE46EC             inc byte [bp-0x14]
01ef36  52                 push dx
01ef37  50                 push ax
01ef38  8A46EC             mov al,[bp-0x14]
01ef3b  8AE0               mov ah,al
01ef3d  D0E4               shl ah,1
01ef3f  D0E4               shl ah,1
01ef41  D0E4               shl ah,1
01ef43  0AC4               or al,ah
01ef45  0C40               or al,0x40
01ef47  BACD03             mov dx,0x3cd
01ef4a  EE                 out dx,al
01ef4b  58                 pop ax
01ef4c  5A                 pop dx
01ef4d  FF4EF4             dec word [bp-0xc]
01ef50  758E               jnz 0x1eee0
01ef52  EB72               jmp short 0xefc6
01ef54  8B4EDC             mov cx,[bp-0x24]
01ef57  51                 push cx
01ef58  83F908             cmp cx,byte +0x8
01ef5b  7603               jna 0x1ef60
01ef5d  B90800             mov cx,0x8
01ef60  AC                 lodsb
01ef61  8AE0               mov ah,al
01ef63  8A46D4             mov al,[bp-0x2c]
01ef66  D0E4               shl ah,1
01ef68  720A               jc 0x1ef74
01ef6a  F746D02000         test word [bp-0x30],0x20
01ef6f  7506               jnz 0x1ef77
01ef71  8A46D2             mov al,[bp-0x2e]
01ef74  260805             or [es:di],al
01ef77  47                 inc di
01ef78  731A               jnc 0x1ef94
01ef7a  FE46EC             inc byte [bp-0x14]
01ef7d  52                 push dx
01ef7e  50                 push ax
01ef7f  8A46EC             mov al,[bp-0x14]
01ef82  8AE0               mov ah,al
01ef84  D0E4               shl ah,1
01ef86  D0E4               shl ah,1
01ef88  D0E4               shl ah,1
01ef8a  0AC4               or al,ah
01ef8c  0C40               or al,0x40
01ef8e  BACD03             mov dx,0x3cd
01ef91  EE                 out dx,al
01ef92  58                 pop ax
01ef93  5A                 pop dx
01ef94  E2CD               loop 0xef63
01ef96  59                 pop cx
01ef97  83F908             cmp cx,byte +0x8
01ef9a  7605               jna 0x1efa1
01ef9c  83E908             sub cx,byte +0x8
01ef9f  EBB6               jmp short 0xef57
01efa1  03F2               add si,dx
01efa3  03FB               add di,bx
01efa5  731A               jnc 0x1efc1
01efa7  FE46EC             inc byte [bp-0x14]
01efaa  52                 push dx
01efab  50                 push ax
01efac  8A46EC             mov al,[bp-0x14]
01efaf  8AE0               mov ah,al
01efb1  D0E4               shl ah,1
01efb3  D0E4               shl ah,1
01efb5  D0E4               shl ah,1
01efb7  0AC4               or al,ah
01efb9  0C40               or al,0x40
01efbb  BACD03             mov dx,0x3cd
01efbe  EE                 out dx,al
01efbf  58                 pop ax
01efc0  5A                 pop dx
01efc1  FF4EF4             dec word [bp-0xc]
01efc4  758E               jnz 0x1ef54
01efc6  F746D00500         test word [bp-0x30],0x5
01efcb  7503               jnz 0x1efd0
01efcd  E98F00             jmp 0x1f05f
01efd0  8B46D8             mov ax,[bp-0x28]
01efd3  50                 push ax
01efd4  9A9A01651C         call 0x1c65:0x19a
01efd9  8BF3               mov si,bx
01efdb  8BC2               mov ax,dx
01efdd  8ED8               mov ds,ax
01efdf  F746D00400         test word [bp-0x30],0x4
01efe4  7455               jz 0x1f03b
01efe6  8B46F0             mov ax,[bp-0x10]
01efe9  8B5E06             mov bx,[bp+0x6]
01efec  035ECE             add bx,[bp-0x32]
01efef  F7E3               mul bx
01eff1  8B5E08             mov bx,[bp+0x8]
01eff4  03C3               add ax,bx
01eff6  83D200             adc dx,byte +0x0
01eff9  8856EC             mov [bp-0x14],dl
01effc  8BF8               mov di,ax
01effe  50                 push ax
01efff  8A46EC             mov al,[bp-0x14]
01f002  8AE0               mov ah,al
01f004  D0E4               shl ah,1
01f006  D0E4               shl ah,1
01f008  D0E4               shl ah,1
01f00a  0AC4               or al,ah
01f00c  0C40               or al,0x40
01f00e  BACD03             mov dx,0x3cd
01f011  EE                 out dx,al
01f012  58                 pop ax
01f013  8B4EDC             mov cx,[bp-0x24]
01f016  8A46D4             mov al,[bp-0x2c]
01f019  268805             mov [es:di],al
01f01c  47                 inc di
01f01d  731A               jnc 0x1f039
01f01f  FE46EC             inc byte [bp-0x14]
01f022  52                 push dx
01f023  50                 push ax
01f024  8A46EC             mov al,[bp-0x14]
01f027  8AE0               mov ah,al
01f029  D0E4               shl ah,1
01f02b  D0E4               shl ah,1
01f02d  D0E4               shl ah,1
01f02f  0AC4               or al,ah
01f031  0C40               or al,0x40
01f033  BACD03             mov dx,0x3cd
01f036  EE                 out dx,al
01f037  58                 pop ax
01f038  5A                 pop dx
01f039  E2DE               loop 0xf019
01f03b  F746D00100         test word [bp-0x30],0x1
01f040  741D               jz 0x1f05f
01f042  C7440E2000         mov word [si+0xe],0x20
01f047  8B460A             mov ax,[bp+0xa]
01f04a  50                 push ax
01f04b  8B4608             mov ax,[bp+0x8]
01f04e  40                 inc ax
01f04f  50                 push ax
01f050  8B4606             mov ax,[bp+0x6]
01f053  50                 push ax
01f054  9A0600821F         call 0x1f82:0x6
01f059  8B46D0             mov ax,[bp-0x30]
01f05c  89440E             mov [si+0xe],ax
01f05f  50                 push ax
01f060  B000               mov al,0x0
01f062  8AE0               mov ah,al
01f064  D0E4               shl ah,1
01f066  D0E4               shl ah,1
01f068  D0E4               shl ah,1
01f06a  0AC4               or al,ah
01f06c  0C40               or al,0x40
01f06e  BACD03             mov dx,0x3cd
01f071  EE                 out dx,al
01f072  58                 pop ax
01f073  C746FE0000         mov word [bp-0x2],0x0
01f078  8B46FE             mov ax,[bp-0x2]
01f07b  5F                 pop di
01f07c  5E                 pop si
01f07d  07                 pop es
01f07e  1F                 pop ds
01f07f  8B                 db 0x8b
