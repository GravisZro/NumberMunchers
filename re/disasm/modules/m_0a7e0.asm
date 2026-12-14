00a7e0  EB05               jmp short 0xa7e7
00a7e2  B8FFFF             mov ax,0xffff
00a7e5  EB00               jmp short 0xa7e7
00a7e7  8BE5               mov sp,bp
00a7e9  5D                 pop bp
00a7ea  CB                 retf
00a7eb  55                 push bp
00a7ec  8BEC               mov bp,sp
00a7ee  83EC04             sub sp,byte +0x4
00a7f1  16                 push ss
00a7f2  8D46FC             lea ax,[bp-0x4]
00a7f5  50                 push ax
00a7f6  16                 push ss
00a7f7  8D46FE             lea ax,[bp-0x2]
00a7fa  50                 push ax
00a7fb  9A80029C1D         call 0x1d9c:0x280
00a800  8B46FC             mov ax,[bp-0x4]
00a803  EB00               jmp short 0xa805
00a805  8BE5               mov sp,bp
00a807  5D                 pop bp
00a808  CB                 retf
00a809  55                 push bp
00a80a  8BEC               mov bp,sp
00a80c  83EC02             sub sp,byte +0x2
00a80f  9A06035F0B         call 0xb5f:0x306
00a814  8846FF             mov [bp-0x1],al
00a817  9A5C350000         call 0x0:0x355c
00a81c  807EFF00           cmp byte [bp-0x1],0x0
00a820  7405               jz 0xa827
00a822  9A85065F0B         call 0xb5f:0x685
00a827  8BE5               mov sp,bp
00a829  5D                 pop bp
00a82a  CB                 retf
00a82b  55                 push bp
00a82c  8BEC               mov bp,sp
00a82e  83EC02             sub sp,byte +0x2
00a831  FF760C             push word [bp+0xc]
00a834  FF760A             push word [bp+0xa]
00a837  FF7608             push word [bp+0x8]
00a83a  FF7606             push word [bp+0x6]
00a83d  9AAC015F0B         call 0xb5f:0x1ac
00a842  83C408             add sp,byte +0x8
00a845  8846FF             mov [bp-0x1],al
00a848  33C0               xor ax,ax
00a84a  50                 push ax
00a84b  B80100             mov ax,0x1
00a84e  50                 push ax
00a84f  9A70380000         call 0x0:0x3870
00a854  83C404             add sp,byte +0x4
00a857  9AE0360000         call 0x0:0x36e0
00a85c  3B460A             cmp ax,[bp+0xa]
00a85f  7D08               jnl 0xa869
00a861  9AE0360000         call 0x0:0x36e0
00a866  89460A             mov [bp+0xa],ax
00a869  9AEF360000         call 0x0:0x36ef
00a86e  3B460C             cmp ax,[bp+0xc]
00a871  7D08               jnl 0xa87b
00a873  9AEF360000         call 0x0:0x36ef
00a878  89460C             mov [bp+0xc],ax
00a87b  FF760C             push word [bp+0xc]
00a87e  FF760A             push word [bp+0xa]
00a881  FF7608             push word [bp+0x8]
00a884  FF7606             push word [bp+0x6]
00a887  9A97420000         call 0x0:0x4297
00a88c  83C408             add sp,byte +0x8
00a88f  807EFF00           cmp byte [bp-0x1],0x0
00a893  7405               jz 0xa89a
00a895  9A85065F0B         call 0xb5f:0x685
00a89a  8BE5               mov sp,bp
00a89c  5D                 pop bp
00a89d  CB                 retf
00a89e  55                 push bp
00a89f  8BEC               mov bp,sp
00a8a1  83EC02             sub sp,byte +0x2
00a8a4  FF760C             push word [bp+0xc]
00a8a7  FF760A             push word [bp+0xa]
00a8aa  FF7608             push word [bp+0x8]
00a8ad  FF7606             push word [bp+0x6]
00a8b0  9AAC015F0B         call 0xb5f:0x1ac
00a8b5  83C408             add sp,byte +0x8
00a8b8  8846FF             mov [bp-0x1],al
00a8bb  FF760C             push word [bp+0xc]
00a8be  FF760A             push word [bp+0xa]
00a8c1  FF7608             push word [bp+0x8]
00a8c4  FF7606             push word [bp+0x6]
00a8c7  9AFD370000         call 0x0:0x37fd
00a8cc  83C408             add sp,byte +0x8
00a8cf  807EFF00           cmp byte [bp-0x1],0x0
00a8d3  7405               jz 0xa8da
00a8d5  9A85065F0B         call 0xb5f:0x685
00a8da  8BE5               mov sp,bp
00a8dc  5D                 pop bp
00a8dd  CB                 retf
00a8de  55                 push bp
00a8df  8BEC               mov bp,sp
00a8e1  83EC02             sub sp,byte +0x2
00a8e4  9A06035F0B         call 0xb5f:0x306
00a8e9  8846FF             mov [bp-0x1],al
00a8ec  A0BE61             mov al,[0x61be]
00a8ef  B400               mov ah,0x0
00a8f1  8BD8               mov bx,ax
00a8f3  8A877A04           mov al,[bx+0x47a]
00a8f7  98                 cbw
00a8f8  50                 push ax
00a8f9  9AC1430000         call 0x0:0x43c1
00a8fe  44                 inc sp
00a8ff  44                 inc sp
00a900  F746060400         test word [bp+0x6],0x4
00a905  7464               jz 0xa96b
00a907  C45E08             les bx,[bp+0x8]
00a90a  268B07             mov ax,[es:bx]
00a90d  05FBFF             add ax,0xfffb
00a910  50                 push ax
00a911  C45E08             les bx,[bp+0x8]
00a914  268B4706           mov ax,[es:bx+0x6]
00a918  050500             add ax,0x5
00a91b  50                 push ax
00a91c  C45E08             les bx,[bp+0x8]
00a91f  268B07             mov ax,[es:bx]
00a922  05FBFF             add ax,0xfffb
00a925  50                 push ax
00a926  C45E08             les bx,[bp+0x8]
00a929  268B4702           mov ax,[es:bx+0x2]
00a92d  05FBFF             add ax,0xfffb
00a930  50                 push ax
00a931  9A34420000         call 0x0:0x4234
00a936  83C408             add sp,byte +0x8
00a939  C45E08             les bx,[bp+0x8]
00a93c  268B07             mov ax,[es:bx]
00a93f  05FDFF             add ax,0xfffd
00a942  50                 push ax
00a943  C45E08             les bx,[bp+0x8]
00a946  268B4706           mov ax,[es:bx+0x6]
00a94a  050300             add ax,0x3
00a94d  50                 push ax
00a94e  C45E08             les bx,[bp+0x8]
00a951  268B07             mov ax,[es:bx]
00a954  05FDFF             add ax,0xfffd
00a957  50                 push ax
00a958  C45E08             les bx,[bp+0x8]
00a95b  268B4702           mov ax,[es:bx+0x2]
00a95f  05FDFF             add ax,0xfffd
00a962  50                 push ax
00a963  9A34420000         call 0x0:0x4234
00a968  83C408             add sp,byte +0x8
00a96b  F746060800         test word [bp+0x6],0x8
00a970  7468               jz 0xa9da
00a972  C45E08             les bx,[bp+0x8]
00a975  268B4704           mov ax,[es:bx+0x4]
00a979  050500             add ax,0x5
00a97c  50                 push ax
00a97d  C45E08             les bx,[bp+0x8]
00a980  268B4706           mov ax,[es:bx+0x6]
00a984  050500             add ax,0x5
00a987  50                 push ax
00a988  C45E08             les bx,[bp+0x8]
00a98b  268B4704           mov ax,[es:bx+0x4]
00a98f  050500             add ax,0x5
00a992  50                 push ax
00a993  C45E08             les bx,[bp+0x8]
00a996  268B4702           mov ax,[es:bx+0x2]
00a99a  05FBFF             add ax,0xfffb
00a99d  50                 push ax
00a99e  9A34420000         call 0x0:0x4234
00a9a3  83C408             add sp,byte +0x8
00a9a6  C45E08             les bx,[bp+0x8]
00a9a9  268B4704           mov ax,[es:bx+0x4]
00a9ad  050300             add ax,0x3
00a9b0  50                 push ax
00a9b1  C45E08             les bx,[bp+0x8]
00a9b4  268B4706           mov ax,[es:bx+0x6]
00a9b8  050300             add ax,0x3
00a9bb  50                 push ax
00a9bc  C45E08             les bx,[bp+0x8]
00a9bf  268B4704           mov ax,[es:bx+0x4]
00a9c3  050300             add ax,0x3
00a9c6  50                 push ax
00a9c7  C45E08             les bx,[bp+0x8]
00a9ca  268B4702           mov ax,[es:bx+0x2]
00a9ce  05FDFF             add ax,0xfffd
00a9d1  50                 push ax
00a9d2  9A34420000         call 0x0:0x4234
00a9d7  83C408             add sp,byte +0x8
00a9da  F746061000         test word [bp+0x6],0x10
00a9df  7466               jz 0xaa47
00a9e1  C45E08             les bx,[bp+0x8]
00a9e4  268B4704           mov ax,[es:bx+0x4]
00a9e8  050500             add ax,0x5
00a9eb  50                 push ax
00a9ec  C45E08             les bx,[bp+0x8]
00a9ef  268B4702           mov ax,[es:bx+0x2]
00a9f3  05FBFF             add ax,0xfffb
00a9f6  50                 push ax
00a9f7  C45E08             les bx,[bp+0x8]
00a9fa  268B07             mov ax,[es:bx]
00a9fd  05FBFF             add ax,0xfffb
00aa00  50                 push ax
00aa01  C45E08             les bx,[bp+0x8]
00aa04  268B4702           mov ax,[es:bx+0x2]
00aa08  05FBFF             add ax,0xfffb
00aa0b  50                 push ax
00aa0c  9A34420000         call 0x0:0x4234
00aa11  83C408             add sp,byte +0x8
00aa14  C45E08             les bx,[bp+0x8]
00aa17  268B4704           mov ax,[es:bx+0x4]
00aa1b  050300             add ax,0x3
00aa1e  50                 push ax
00aa1f  C45E08             les bx,[bp+0x8]
00aa22  268B4702           mov ax,[es:bx+0x2]
00aa26  05FDFF             add ax,0xfffd
00aa29  50                 push ax
00aa2a  C45E08             les bx,[bp+0x8]
00aa2d  268B07             mov ax,[es:bx]
00aa30  05FDFF             add ax,0xfffd
00aa33  50                 push ax
00aa34  C45E08             les bx,[bp+0x8]
00aa37  268B4702           mov ax,[es:bx+0x2]
00aa3b  05FDFF             add ax,0xfffd
00aa3e  50                 push ax
00aa3f  9A34420000         call 0x0:0x4234
00aa44  83C408             add sp,byte +0x8
00aa47  F746062000         test word [bp+0x6],0x20
00aa4c  7466               jz 0xaab4
00aa4e  C45E08             les bx,[bp+0x8]
00aa51  268B4704           mov ax,[es:bx+0x4]
00aa55  050500             add ax,0x5
00aa58  50                 push ax
00aa59  C45E08             les bx,[bp+0x8]
00aa5c  268B4706           mov ax,[es:bx+0x6]
00aa60  050500             add ax,0x5
00aa63  50                 push ax
00aa64  C45E08             les bx,[bp+0x8]
00aa67  268B07             mov ax,[es:bx]
00aa6a  05FBFF             add ax,0xfffb
00aa6d  50                 push ax
00aa6e  C45E08             les bx,[bp+0x8]
00aa71  268B4706           mov ax,[es:bx+0x6]
00aa75  050500             add ax,0x5
00aa78  50                 push ax
00aa79  9A34420000         call 0x0:0x4234
00aa7e  83C408             add sp,byte +0x8
00aa81  C45E08             les bx,[bp+0x8]
00aa84  268B4704           mov ax,[es:bx+0x4]
00aa88  050300             add ax,0x3
00aa8b  50                 push ax
00aa8c  C45E08             les bx,[bp+0x8]
00aa8f  268B4706           mov ax,[es:bx+0x6]
00aa93  050300             add ax,0x3
00aa96  50                 push ax
00aa97  C45E08             les bx,[bp+0x8]
00aa9a  268B07             mov ax,[es:bx]
00aa9d  05FDFF             add ax,0xfffd
00aaa0  50                 push ax
00aaa1  C45E08             les bx,[bp+0x8]
00aaa4  268B4706           mov ax,[es:bx+0x6]
00aaa8  050300             add ax,0x3
00aaab  50                 push ax
00aaac  9A34420000         call 0x0:0x4234
00aab1  83C408             add sp,byte +0x8
00aab4  807EFF00           cmp byte [bp-0x1],0x0
00aab8  7405               jz 0xaabf
00aaba  9A85065F0B         call 0xb5f:0x685
00aabf  8BE5               mov sp,bp
00aac1  5D                 pop bp
00aac2  CB                 retf
00aac3  55                 push bp
00aac4  8BEC               mov bp,sp
00aac6  83EC02             sub sp,byte +0x2
00aac9  FF7612             push word [bp+0x12]
00aacc  9A0800FF1C         call 0x1cff:0x8
00aad1  1E                 push ds
00aad2  B87408             mov ax,0x874
00aad5  50                 push ax
00aad6  9A240C7E0A         call 0xa7e:0xc24
00aadb  83C404             add sp,byte +0x4
00aade  8946FE             mov [bp-0x2],ax
00aae1  8B46FE             mov ax,[bp-0x2]
00aae4  F76610             mul word [bp+0x10]
00aae7  0146FE             add [bp-0x2],ax
00aaea  F7460A0100         test word [bp+0xa],0x1
00aaef  7422               jz 0xab13
00aaf1  9AE0360000         call 0x0:0x36e0
00aaf6  BB0200             mov bx,0x2
00aaf9  99                 cwd
00aafa  F7FB               idiv bx
00aafc  50                 push ax
00aafd  8B46FE             mov ax,[bp-0x2]
00ab00  BB0200             mov bx,0x2
00ab03  99                 cwd
00ab04  F7FB               idiv bx
00ab06  5A                 pop dx
00ab07  2BD0               sub dx,ax
00ab09  83C2FB             add dx,byte -0x5
00ab0c  C45E06             les bx,[bp+0x6]
00ab0f  26895702           mov [es:bx+0x2],dx
00ab13  F7460A0200         test word [bp+0xa],0x2
00ab18  7423               jz 0xab3d
00ab1a  9AEF360000         call 0x0:0x36ef
00ab1f  BB0200             mov bx,0x2
00ab22  99                 cwd
00ab23  F7FB               idiv bx
00ab25  50                 push ax
00ab26  9A50077E0A         call 0xa7e:0x750
00ab2b  BB0200             mov bx,0x2
00ab2e  99                 cwd
00ab2f  F7FB               idiv bx
00ab31  5A                 pop dx
00ab32  2BD0               sub dx,ax
00ab34  83C2FB             add dx,byte -0x5
00ab37  C45E06             les bx,[bp+0x6]
00ab3a  268917             mov [es:bx],dx
00ab3d  C45E06             les bx,[bp+0x6]
00ab40  268B4702           mov ax,[es:bx+0x2]
00ab44  0346FE             add ax,[bp-0x2]
00ab47  050A00             add ax,0xa
00ab4a  C45E06             les bx,[bp+0x6]
00ab4d  26894706           mov [es:bx+0x6],ax
00ab51  9A50077E0A         call 0xa7e:0x750
00ab56  C45E06             les bx,[bp+0x6]
00ab59  260307             add ax,[es:bx]
00ab5c  050A00             add ax,0xa
00ab5f  C45E06             les bx,[bp+0x6]
00ab62  26894704           mov [es:bx+0x4],ax
00ab66  FF760E             push word [bp+0xe]
00ab69  FF760C             push word [bp+0xc]
00ab6c  FF7608             push word [bp+0x8]
00ab6f  FF7606             push word [bp+0x6]
00ab72  9A360C7E0A         call 0xa7e:0xc36
00ab77  83C408             add sp,byte +0x8
00ab7a  A0BE61             mov al,[0x61be]
00ab7d  B400               mov ah,0x0
00ab7f  8BD8               mov bx,ax
00ab81  8A878204           mov al,[bx+0x482]
00ab85  98                 cbw
00ab86  50                 push ax
00ab87  9AC1430000         call 0x0:0x43c1
00ab8c  44                 inc sp
00ab8d  44                 inc sp
00ab8e  C45E06             les bx,[bp+0x6]
00ab91  26FF7704           push word [es:bx+0x4]
00ab95  C45E06             les bx,[bp+0x6]
00ab98  26FF7706           push word [es:bx+0x6]
00ab9c  C45E06             les bx,[bp+0x6]
00ab9f  26FF37             push word [es:bx]
00aba2  C45E06             les bx,[bp+0x6]
00aba5  26FF7702           push word [es:bx+0x2]
00aba9  0E                 push cs
00abaa  E87EFC             call 0xa82b
00abad  83C408             add sp,byte +0x8
00abb0  C45E06             les bx,[bp+0x6]
00abb3  26FF7704           push word [es:bx+0x4]
00abb7  C45E06             les bx,[bp+0x6]
00abba  26FF7706           push word [es:bx+0x6]
00abbe  C45E06             les bx,[bp+0x6]
00abc1  26FF37             push word [es:bx]
00abc4  C45E06             les bx,[bp+0x6]
00abc7  26FF7702           push word [es:bx+0x2]
00abcb  0E                 push cs
00abcc  E8CFFC             call 0xa89e
00abcf  83C408             add sp,byte +0x8
00abd2  C45E06             les bx,[bp+0x6]
00abd5  2683470205         add word [es:bx+0x2],byte +0x5
00abda  C45E06             les bx,[bp+0x6]
00abdd  26830705           add word [es:bx],byte +0x5
00abe1  C45E06             les bx,[bp+0x6]
00abe4  26836F0605         sub word [es:bx+0x6],byte +0x5
00abe9  C45E06             les bx,[bp+0x6]
00abec  26836F0405         sub word [es:bx+0x4],byte +0x5
00abf1  8BE5               mov sp,bp
00abf3  5D                 pop bp
00abf4  CB                 retf
00abf5  55                 push bp
00abf6  8BEC               mov bp,sp
00abf8  83EC68             sub sp,byte +0x68
00abfb  C746F40100         mov word [bp-0xc],0x1
00ac00  FF760C             push word [bp+0xc]
00ac03  FF760A             push word [bp+0xa]
00ac06  9A0C00F924         call 0x24f9:0xc
00ac0b  83C404             add sp,byte +0x4
00ac0e  0BC0               or ax,ax
00ac10  7506               jnz 0xac18
00ac12  B8FFFF             mov ax,0xffff
00ac15  E91C02             jmp 0xae34
00ac18  C45E06             les bx,[bp+0x6]
00ac1b  26F7070100         test word [es:bx],0x1
00ac20  7408               jz 0xac2a
00ac22  C45E06             les bx,[bp+0x6]
00ac25  26810F3C00         or word [es:bx],0x3c
00ac2a  C45E06             les bx,[bp+0x6]
00ac2d  26FF7708           push word [es:bx+0x8]
00ac31  9AE300791D         call 0x1d79:0xe3
00ac36  C45E06             les bx,[bp+0x6]
00ac39  26FF7704           push word [es:bx+0x4]
00ac3d  C45E06             les bx,[bp+0x6]
00ac40  26FF7706           push word [es:bx+0x6]
00ac44  9A0C00791D         call 0x1d79:0xc
00ac49  C45E06             les bx,[bp+0x6]
00ac4c  26FF770A           push word [es:bx+0xa]
00ac50  9AC1430000         call 0x0:0x43c1
00ac55  44                 inc sp
00ac56  44                 inc sp
00ac57  C746FA0000         mov word [bp-0x6],0x0
00ac5c  EB12               jmp short 0xac70
00ac5e  C45E0A             les bx,[bp+0xa]
00ac61  035EFA             add bx,[bp-0x6]
00ac64  26803F0A           cmp byte [es:bx],0xa
00ac68  7503               jnz 0xac6d
00ac6a  FF46F4             inc word [bp-0xc]
00ac6d  FF46FA             inc word [bp-0x6]
00ac70  C45E0A             les bx,[bp+0xa]
00ac73  035EFA             add bx,[bp-0x6]
00ac76  26803F00           cmp byte [es:bx],0x0
00ac7a  75E2               jnz 0xac5e
00ac7c  C7469A0000         mov word [bp-0x66],0x0
00ac81  9A50077E0A         call 0xa7e:0x750
00ac86  F766F4             mul word [bp-0xc]
00ac89  050A00             add ax,0xa
00ac8c  8946A0             mov [bp-0x60],ax
00ac8f  C45E06             les bx,[bp+0x6]
00ac92  26F7078000         test word [es:bx],0x80
00ac97  741D               jz 0xacb6
00ac99  9AEF360000         call 0x0:0x36ef
00ac9e  BB0200             mov bx,0x2
00aca1  99                 cwd
00aca2  F7FB               idiv bx
00aca4  50                 push ax
00aca5  8B46A0             mov ax,[bp-0x60]
00aca8  BB0200             mov bx,0x2
00acab  99                 cwd
00acac  F7FB               idiv bx
00acae  5A                 pop dx
00acaf  2BD0               sub dx,ax
00acb1  895698             mov [bp-0x68],dx
00acb4  EB1E               jmp short 0xacd4
00acb6  9AEF360000         call 0x0:0x36ef
00acbb  2B46A0             sub ax,[bp-0x60]
00acbe  894698             mov [bp-0x68],ax
00acc1  C45E06             les bx,[bp+0x6]
00acc4  263B4702           cmp ax,[es:bx+0x2]
00acc8  7E0A               jng 0xacd4
00acca  C45E06             les bx,[bp+0x6]
00accd  268B4702           mov ax,[es:bx+0x2]
00acd1  894698             mov [bp-0x68],ax
00acd4  9AE0360000         call 0x0:0x36e0
00acd9  8946FE             mov [bp-0x2],ax
00acdc  89469E             mov [bp-0x62],ax
00acdf  8B4698             mov ax,[bp-0x68]
00ace2  0346A0             add ax,[bp-0x60]
00ace5  89469C             mov [bp-0x64],ax
00ace8  C45E06             les bx,[bp+0x6]
00aceb  26F7070200         test word [es:bx],0x2
00acf0  7414               jz 0xad06
00acf2  16                 push ss
00acf3  8D46A2             lea ax,[bp-0x5e]
00acf6  50                 push ax
00acf7  16                 push ss
00acf8  8D4698             lea ax,[bp-0x68]
00acfb  50                 push ax
00acfc  9A360C7E0A         call 0xa7e:0xc36
00ad01  83C408             add sp,byte +0x8
00ad04  EB05               jmp short 0xad0b
00ad06  C746A2FFFF         mov word [bp-0x5e],0xffff
00ad0b  C45E06             les bx,[bp+0x6]
00ad0e  268B07             mov ax,[es:bx]
00ad11  250001             and ax,0x100
00ad14  3D0001             cmp ax,0x100
00ad17  7413               jz 0xad2c
00ad19  FF769C             push word [bp-0x64]
00ad1c  FF769E             push word [bp-0x62]
00ad1f  FF7698             push word [bp-0x68]
00ad22  FF769A             push word [bp-0x66]
00ad25  0E                 push cs
00ad26  E802FB             call 0xa82b
00ad29  83C408             add sp,byte +0x8
00ad2c  83469A05           add word [bp-0x66],byte +0x5
00ad30  83469805           add word [bp-0x68],byte +0x5
00ad34  836E9E05           sub word [bp-0x62],byte +0x5
00ad38  836E9C05           sub word [bp-0x64],byte +0x5
00ad3c  16                 push ss
00ad3d  8D4698             lea ax,[bp-0x68]
00ad40  50                 push ax
00ad41  C45E06             les bx,[bp+0x6]
00ad44  26FF37             push word [es:bx]
00ad47  0E                 push cs
00ad48  E893FB             call 0xa8de
00ad4b  83C406             add sp,byte +0x6
00ad4e  C746F60000         mov word [bp-0xa],0x0
00ad53  C746FA0000         mov word [bp-0x6],0x0
00ad58  E9C900             jmp 0xae24
00ad5b  C746F80000         mov word [bp-0x8],0x0
00ad60  EB18               jmp short 0xad7a
00ad62  C45E0A             les bx,[bp+0xa]
00ad65  035EFA             add bx,[bp-0x6]
00ad68  268A07             mov al,[es:bx]
00ad6b  8D5EA4             lea bx,[bp-0x5c]
00ad6e  035EF8             add bx,[bp-0x8]
00ad71  368807             mov [ss:bx],al
00ad74  FF46FA             inc word [bp-0x6]
00ad77  FF46F8             inc word [bp-0x8]
00ad7a  C45E0A             les bx,[bp+0xa]
00ad7d  035EFA             add bx,[bp-0x6]
00ad80  26803F0A           cmp byte [es:bx],0xa
00ad84  740C               jz 0xad92
00ad86  C45E0A             les bx,[bp+0xa]
00ad89  035EFA             add bx,[bp-0x6]
00ad8c  26803F00           cmp byte [es:bx],0x0
00ad90  75D0               jnz 0xad62
00ad92  8D5EA4             lea bx,[bp-0x5c]
00ad95  035EF8             add bx,[bp-0x8]
00ad98  36C60700           mov byte [ss:bx],0x0
00ad9c  FF46FA             inc word [bp-0x6]
00ad9f  16                 push ss
00ada0  8D46A4             lea ax,[bp-0x5c]
00ada3  50                 push ax
00ada4  9A240C7E0A         call 0xa7e:0xc24
00ada9  83C404             add sp,byte +0x4
00adac  8946FC             mov [bp-0x4],ax
00adaf  C45E06             les bx,[bp+0x6]
00adb2  26F7074000         test word [es:bx],0x40
00adb7  742C               jz 0xade5
00adb9  837EFC00           cmp word [bp-0x4],byte +0x0
00adbd  7E26               jng 0xade5
00adbf  8B46FE             mov ax,[bp-0x2]
00adc2  05F6FF             add ax,0xfff6
00adc5  3B46FC             cmp ax,[bp-0x4]
00adc8  7E1B               jng 0xade5
00adca  8B46FE             mov ax,[bp-0x2]
00adcd  BB0200             mov bx,0x2
00add0  99                 cwd
00add1  F7FB               idiv bx
00add3  50                 push ax
00add4  8B46FC             mov ax,[bp-0x4]
00add7  BB0200             mov bx,0x2
00adda  99                 cwd
00addb  F7FB               idiv bx
00addd  5A                 pop dx
00adde  2BD0               sub dx,ax
00ade0  89569A             mov [bp-0x66],dx
00ade3  EB20               jmp short 0xae05
00ade5  C45E06             les bx,[bp+0x6]
00ade8  26F7070000         test word [es:bx],0x0
00aded  7411               jz 0xae00
00adef  C45E06             les bx,[bp+0x6]
00adf2  26F7071000         test word [es:bx],0x10
00adf7  7407               jz 0xae00
00adf9  C7469A0500         mov word [bp-0x66],0x5
00adfe  EB05               jmp short 0xae05
00ae00  C7469A0000         mov word [bp-0x66],0x0
00ae05  9A50077E0A         call 0xa7e:0x750
00ae0a  F766F6             mul word [bp-0xa]
00ae0d  034698             add ax,[bp-0x68]
00ae10  50                 push ax
00ae11  FF769A             push word [bp-0x66]
00ae14  16                 push ss
00ae15  8D46A4             lea ax,[bp-0x5c]
00ae18  50                 push ax
00ae19  9A1D087E0A         call 0xa7e:0x81d
00ae1e  83C408             add sp,byte +0x8
00ae21  FF46F6             inc word [bp-0xa]
00ae24  8B46F6             mov ax,[bp-0xa]
00ae27  3B46F4             cmp ax,[bp-0xc]
00ae2a  7D03               jnl 0xae2f
00ae2c  E92CFF             jmp 0xad5b
00ae2f  8B46A2             mov ax,[bp-0x5e]
00ae32  EB00               jmp short 0xae34
00ae34  8BE5               mov sp,bp
00ae36  5D                 pop bp
00ae37  CB                 retf
00ae38  55                 push bp
00ae39  8BEC               mov bp,sp
00ae3b  FF7608             push word [bp+0x8]
00ae3e  FF7606             push word [bp+0x6]
00ae41  9AEF360000         call 0x0:0x36ef
00ae46  50                 push ax
00ae47  9A50077E0A         call 0xa7e:0x750
00ae4c  BA0300             mov dx,0x3
00ae4f  F7E2               mul dx
00ae51  5A                 pop dx
00ae52  2BD0               sub dx,ax
00ae54  52                 push dx
00ae55  B80400             mov ax,0x4
00ae58  50                 push ax
00ae59  9ADB077E0A         call 0xa7e:0x7db
00ae5e  8BE5               mov sp,bp
00ae60  5D                 pop bp
00ae61  CB                 retf
00ae62  55                 push bp
00ae63  8BEC               mov bp,sp
00ae65  FF760A             push word [bp+0xa]
00ae68  FF7608             push word [bp+0x8]
00ae6b  8B4606             mov ax,[bp+0x6]
00ae6e  99                 cwd
00ae6f  52                 push dx
00ae70  50                 push ax
00ae71  9AA2067E0A         call 0xa7e:0x6a2
00ae76  8BE5               mov sp,bp
00ae78  8B560A             mov dx,[bp+0xa]
00ae7b  8B4608             mov ax,[bp+0x8]
00ae7e  EB00               jmp short 0xae80
00ae80  5D                 pop bp
00ae81  CB                 retf
00ae82  55                 push bp
00ae83  8BEC               mov bp,sp
00ae85  83EC1A             sub sp,byte +0x1a
00ae88  C646F900           mov byte [bp-0x7],0x0
00ae8c  C746FE1200         mov word [bp-0x2],0x12
00ae91  8B4606             mov ax,[bp+0x6]
00ae94  0B4608             or ax,[bp+0x8]
00ae97  7463               jz 0xaefc
00ae99  EB51               jmp short 0xaeec
00ae9b  33D2               xor dx,dx
00ae9d  B80A00             mov ax,0xa
00aea0  52                 push dx
00aea1  50                 push ax
00aea2  FF7608             push word [bp+0x8]
00aea5  FF7606             push word [bp+0x6]
00aea8  9A81250000         call 0x0:0x2581
00aead  8956FC             mov [bp-0x4],dx
00aeb0  8946FA             mov [bp-0x6],ax
00aeb3  33D2               xor dx,dx
00aeb5  B80A00             mov ax,0xa
00aeb8  52                 push dx
00aeb9  50                 push ax
00aeba  FF7608             push word [bp+0x8]
00aebd  FF7606             push word [bp+0x6]
00aec0  9A78250000         call 0x0:0x2578
00aec5  895608             mov [bp+0x8],dx
00aec8  894606             mov [bp+0x6],ax
00aecb  8B4606             mov ax,[bp+0x6]
00aece  0B4608             or ax,[bp+0x8]
00aed1  7508               jnz 0xaedb
00aed3  8B46FA             mov ax,[bp-0x6]
00aed6  0B46FC             or ax,[bp-0x4]
00aed9  7411               jz 0xaeec
00aedb  8A46FA             mov al,[bp-0x6]
00aede  0430               add al,0x30
00aee0  8D5EE6             lea bx,[bp-0x1a]
00aee3  035EFE             add bx,[bp-0x2]
00aee6  368807             mov [ss:bx],al
00aee9  FF4EFE             dec word [bp-0x2]
00aeec  837EFE00           cmp word [bp-0x2],byte +0x0
00aef0  7408               jz 0xaefa
00aef2  8B4606             mov ax,[bp+0x6]
00aef5  0B4608             or ax,[bp+0x8]
00aef8  75A1               jnz 0xae9b
00aefa  EB0D               jmp short 0xaf09
00aefc  8D5EE6             lea bx,[bp-0x1a]
00aeff  035EFE             add bx,[bp-0x2]
00af02  36C60730           mov byte [ss:bx],0x30
00af06  FF4EFE             dec word [bp-0x2]
00af09  16                 push ss
00af0a  FF46FE             inc word [bp-0x2]
00af0d  8B46FE             mov ax,[bp-0x2]
00af10  8D56E6             lea dx,[bp-0x1a]
00af13  03C2               add ax,dx
00af15  50                 push ax
00af16  FF760C             push word [bp+0xc]
00af19  FF760A             push word [bp+0xa]
00af1c  9A0900FE24         call 0x24fe:0x9
00af21  83C408             add sp,byte +0x8
00af24  8B560C             mov dx,[bp+0xc]
00af27  8B460A             mov ax,[bp+0xa]
00af2a  EB00               jmp short 0xaf2c
00af2c  8BE5               mov sp,bp
00af2e  5D                 pop bp
00af2f  CB                 retf
00af30  55                 push bp
00af31  8BEC               mov bp,sp
00af33  83EC04             sub sp,byte +0x4
00af36  16                 push ss
00af37  8D46FE             lea ax,[bp-0x2]
00af3a  50                 push ax
00af3b  16                 push ss
00af3c  8D46FC             lea ax,[bp-0x4]
00af3f  50                 push ax
00af40  9AED029C1D         call 0x1d9c:0x2ed
00af45  8B46FC             mov ax,[bp-0x4]
00af48  40                 inc ax
00af49  EB00               jmp short 0xaf4b
00af4b  8BE5               mov sp,bp
00af4d  5D                 pop bp
00af4e  CB                 retf
00af4f  55                 push bp
00af50  8BEC               mov bp,sp
00af52  807E0630           cmp byte [bp+0x6],0x30
00af56  7206               jc 0xaf5e
00af58  807E0639           cmp byte [bp+0x6],0x39
00af5c  7606               jna 0xaf64
00af5e  B000               mov al,0x0
00af60  EB06               jmp short 0xaf68
00af62  EB04               jmp short 0xaf68
00af64  B001               mov al,0x1
00af66  EB00               jmp short 0xaf68
00af68  5D                 pop bp
00af69  CB                 retf
00af6a  55                 push bp
00af6b  8BEC               mov bp,sp
00af6d  83EC04             sub sp,byte +0x4
00af70  FF7608             push word [bp+0x8]
00af73  FF7606             push word [bp+0x6]
00af76  33C0               xor ax,ax
00af78  50                 push ax
00af79  B8C300             mov ax,0xc3
00af7c  50                 push ax
00af7d  9ADB077E0A         call 0xa7e:0x7db
00af82  83C408             add sp,byte +0x8
00af85  8946FC             mov [bp-0x4],ax
00af88  807E0A00           cmp byte [bp+0xa],0x0
00af8c  740A               jz 0xaf98
00af8e  9A06097E0A         call 0xa7e:0x906
00af93  8846FF             mov [bp-0x1],al
00af96  EB10               jmp short 0xafa8
00af98  1E                 push ds
00af99  B86408             mov ax,0x864
00af9c  50                 push ax
00af9d  9AA90B7E0A         call 0xa7e:0xba9
00afa2  83C404             add sp,byte +0x4
00afa5  8846FF             mov [bp-0x1],al
00afa8  FF76FC             push word [bp-0x4]
00afab  9A80087E0A         call 0xa7e:0x880
00afb0  44                 inc sp
00afb1  44                 inc sp
00afb2  8A46FF             mov al,[bp-0x1]
00afb5  EB00               jmp short 0xafb7
00afb7  8BE5               mov sp,bp
00afb9  5D                 pop bp
00afba  CB                 retf
00afbb  55                 push bp
00afbc  8BEC               mov bp,sp
00afbe  A0BE61             mov al,[0x61be]
00afc1  B400               mov ah,0x0
00afc3  8BD8               mov bx,ax
00afc5  8A878204           mov al,[bx+0x482]
00afc9  98                 cbw
00afca  A36C08             mov [0x86c],ax
00afcd  8B4606             mov ax,[bp+0x6]
00afd0  A36808             mov [0x868],ax
00afd3  8B4608             mov ax,[bp+0x8]
00afd6  A36A08             mov [0x86a],ax
00afd9  A0BE61             mov al,[0x61be]
00afdc  B400               mov ah,0x0
00afde  8BD8               mov bx,ax
00afe0  8A878204           mov al,[bx+0x482]
00afe4  98                 cbw
00afe5  A37208             mov [0x872],ax
00afe8  FF760C             push word [bp+0xc]
00afeb  FF760A             push word [bp+0xa]
00afee  1E                 push ds
00afef  B86808             mov ax,0x868
00aff2  50                 push ax
00aff3  0E                 push cs
00aff4  E8FEFB             call 0xabf5
00aff7  8BE5               mov sp,bp
00aff9  EB00               jmp short 0xaffb
00affb  5D                 pop bp
00affc  CB                 retf
00affd  55                 push bp
00affe  8BEC               mov bp,sp
00b000  FF760C             push word [bp+0xc]
00b003  FF760A             push word [bp+0xa]
00b006  9A85360000         call 0x0:0x3685
00b00b  8BE5               mov sp,bp
00b00d  FF7608             push word [bp+0x8]
00b010  FF7606             push word [bp+0x6]
00b013  9ADF008B13         call 0x138b:0xdf
00b018  8BE5               mov sp,bp
00b01a  8B5608             mov dx,[bp+0x8]
00b01d  8B4606             mov ax,[bp+0x6]
00b020  EB00               jmp short 0xb022
00b022  5D                 pop bp
00b023  CB                 retf
00b024  55                 push bp
00b025  8BEC               mov bp,sp
00b027  83EC04             sub sp,byte +0x4
00b02a  8B4608             mov ax,[bp+0x8]
00b02d  2B4606             sub ax,[bp+0x6]
00b030  99                 cwd
00b031  8956FE             mov [bp-0x2],dx
00b034  8946FC             mov [bp-0x4],ax
00b037  FF76FE             push word [bp-0x2]
00b03a  FF76FC             push word [bp-0x4]
00b03d  9A18005226         call 0x2652:0x18
00b042  99                 cwd
00b043  52                 push dx
00b044  50                 push ax
00b045  9A86250000         call 0x0:0x2586
00b04a  52                 push dx
00b04b  50                 push ax
00b04c  8B4606             mov ax,[bp+0x6]
00b04f  99                 cwd
00b050  8BD8               mov bx,ax
00b052  8BCA               mov cx,dx
00b054  58                 pop ax
00b055  5A                 pop dx
00b056  03C3               add ax,bx
00b058  13D1               adc dx,cx
00b05a  EB00               jmp short 0xb05c
00b05c  8BE5               mov sp,bp
00b05e  5D                 pop bp
00b05f  CB                 retf
00b060  55                 push bp
00b061  8BEC               mov bp,sp
00b063  16                 push ss
00b064  8D4606             lea ax,[bp+0x6]
00b067  50                 push ax
00b068  33C0               xor ax,ax
00b06a  50                 push ax
00b06b  50                 push ax
00b06c  9A360C7E0A         call 0xa7e:0xc36
00b071  8BE5               mov sp,bp
00b073  5D                 pop bp
00b074  CB                 retf
00b075  55                 push bp
00b076  8BEC               mov bp,sp
00b078  83EC54             sub sp,byte +0x54
00b07b  FF4E0A             dec word [bp+0xa]
00b07e  FF7608             push word [bp+0x8]
00b081  FF7606             push word [bp+0x6]
00b084  16                 push ss
00b085  8D46AC             lea ax,[bp-0x54]
00b088  50                 push ax
00b089  9A0900FE24         call 0x24fe:0x9
00b08e  83C408             add sp,byte +0x8
00b091  C746FC0000         mov word [bp-0x4],0x0
00b096  EB0D               jmp short 0xb0a5
00b098  C45E06             les bx,[bp+0x6]
00b09b  035EFC             add bx,[bp-0x4]
00b09e  26C60720           mov byte [es:bx],0x20
00b0a2  FF46FC             inc word [bp-0x4]
00b0a5  8B46FC             mov ax,[bp-0x4]
00b0a8  3B460A             cmp ax,[bp+0xa]
00b0ab  7CEB               jl 0xb098
00b0ad  16                 push ss
00b0ae  8D46AC             lea ax,[bp-0x54]
00b0b1  50                 push ax
00b0b2  9A0C00F924         call 0x24f9:0xc
00b0b7  83C404             add sp,byte +0x4
00b0ba  8B560A             mov dx,[bp+0xa]
00b0bd  2BD0               sub dx,ax
00b0bf  8956FE             mov [bp-0x2],dx
00b0c2  16                 push ss
00b0c3  8D46AC             lea ax,[bp-0x54]
00b0c6  50                 push ax
00b0c7  8B5608             mov dx,[bp+0x8]
00b0ca  8B4606             mov ax,[bp+0x6]
00b0cd  0346FE             add ax,[bp-0x2]
00b0d0  52                 push dx
00b0d1  50                 push ax
00b0d2  9A0900FE24         call 0x24fe:0x9
00b0d7  83C408             add sp,byte +0x8
00b0da  8B5608             mov dx,[bp+0x8]
00b0dd  8B4606             mov ax,[bp+0x6]
00b0e0  EB00               jmp short 0xb0e2
00b0e2  8BE5               mov sp,bp
00b0e4  5D                 pop bp
00b0e5  CB                 retf
00b0e6  55                 push bp
00b0e7  8BEC               mov bp,sp
00b0e9  83EC04             sub sp,byte +0x4
00b0ec  1E                 push ds
00b0ed  B87608             mov ax,0x876
00b0f0  50                 push ax
00b0f1  B8FF0F             mov ax,0xfff
00b0f4  50                 push ax
00b0f5  B84600             mov ax,0x46
00b0f8  50                 push ax
00b0f9  0E                 push cs
00b0fa  E8BEFE             call 0xafbb
00b0fd  83C408             add sp,byte +0x8
00b100  8946FC             mov [bp-0x4],ax
00b103  1E                 push ds
00b104  B86408             mov ax,0x864
00b107  50                 push ax
00b108  9AA90B7E0A         call 0xa7e:0xba9
00b10d  83C404             add sp,byte +0x4
00b110  8846FF             mov [bp-0x1],al
00b113  FF76FC             push word [bp-0x4]
00b116  0E                 push cs
00b117  E846FF             call 0xb060
00b11a  44                 inc sp
00b11b  44                 inc sp
00b11c  8A46FF             mov al,[bp-0x1]
00b11f  EB00               jmp short 0xb121
00b121  8BE5               mov sp,bp
00b123  5D                 pop bp
00b124  CB                 retf
00b125  55                 push bp
00b126  8BEC               mov bp,sp
00b128  83EC0A             sub sp,byte +0xa
00b12b  C646F700           mov byte [bp-0x9],0x0
00b12f  C45E0A             les bx,[bp+0xa]
00b132  26C747020000       mov word [es:bx+0x2],0x0
00b138  9A7C080000         call 0x0:0x87c
00b13d  8956FA             mov [bp-0x6],dx
00b140  8946F8             mov [bp-0x8],ax
00b143  034606             add ax,[bp+0x6]
00b146  135608             adc dx,[bp+0x8]
00b149  8956FE             mov [bp-0x2],dx
00b14c  8946FC             mov [bp-0x4],ax
00b14f  E95B01             jmp 0xb2ad
00b152  8B4606             mov ax,[bp+0x6]
00b155  0B4608             or ax,[bp+0x8]
00b158  742A               jz 0xb184
00b15a  8B56FE             mov dx,[bp-0x2]
00b15d  8B46FC             mov ax,[bp-0x4]
00b160  2B4606             sub ax,[bp+0x6]
00b163  1B5608             sbb dx,[bp+0x8]
00b166  3B56FA             cmp dx,[bp-0x6]
00b169  7219               jc 0xb184
00b16b  7705               ja 0xb172
00b16d  3B46F8             cmp ax,[bp-0x8]
00b170  7612               jna 0xb184
00b172  8B56FA             mov dx,[bp-0x6]
00b175  8B46F8             mov ax,[bp-0x8]
00b178  034606             add ax,[bp+0x6]
00b17b  135608             adc dx,[bp+0x8]
00b17e  8956FE             mov [bp-0x2],dx
00b181  8946FC             mov [bp-0x4],ax
00b184  FF760C             push word [bp+0xc]
00b187  FF760A             push word [bp+0xa]
00b18a  B8FFFF             mov ax,0xffff
00b18d  50                 push ax
00b18e  9A9B025F0B         call 0xb5f:0x29b
00b193  83C406             add sp,byte +0x6
00b196  C45E0A             les bx,[bp+0xa]
00b199  268B07             mov ax,[es:bx]
00b19c  0BC0               or ax,ax
00b19e  7408               jz 0xb1a8
00b1a0  3D0300             cmp ax,0x3
00b1a3  7432               jz 0xb1d7
00b1a5  E9FF00             jmp 0xb2a7
00b1a8  8B4606             mov ax,[bp+0x6]
00b1ab  0B4608             or ax,[bp+0x8]
00b1ae  7424               jz 0xb1d4
00b1b0  9A7C080000         call 0x0:0x87c
00b1b5  8956FA             mov [bp-0x6],dx
00b1b8  8946F8             mov [bp-0x8],ax
00b1bb  3B56FE             cmp dx,[bp-0x2]
00b1be  7214               jc 0xb1d4
00b1c0  7705               ja 0xb1c7
00b1c2  3B46FC             cmp ax,[bp-0x4]
00b1c5  760D               jna 0xb1d4
00b1c7  C45E0A             les bx,[bp+0xa]
00b1ca  26C74702FF00       mov word [es:bx+0x2],0xff
00b1d0  C646F701           mov byte [bp-0x9],0x1
00b1d4  E9D600             jmp 0xb2ad
00b1d7  C45E0A             les bx,[bp+0xa]
00b1da  26FF7702           push word [es:bx+0x2]
00b1de  9ABB035F0B         call 0xb5f:0x3bb
00b1e3  44                 inc sp
00b1e4  44                 inc sp
00b1e5  B400               mov ah,0x0
00b1e7  3D9F00             cmp ax,0x9f
00b1ea  7419               jz 0xb205
00b1ec  7F0C               jg 0xb1fa
00b1ee  0BC0               or ax,ax
00b1f0  7410               jz 0xb202
00b1f2  3D9900             cmp ax,0x99
00b1f5  7452               jz 0xb249
00b1f7  E9A500             jmp 0xb29f
00b1fa  3DB200             cmp ax,0xb2
00b1fd  7414               jz 0xb213
00b1ff  E99D00             jmp 0xb29f
00b202  E9A000             jmp 0xb2a5
00b205  B8E803             mov ax,0x3e8
00b208  50                 push ax
00b209  9A0B00D210         call 0x10d2:0xb
00b20e  44                 inc sp
00b20f  44                 inc sp
00b210  E99200             jmp 0xb2a5
00b213  B8E903             mov ax,0x3e9
00b216  50                 push ax
00b217  9A0B00D210         call 0x10d2:0xb
00b21c  44                 inc sp
00b21d  44                 inc sp
00b21e  A08813             mov al,[0x1388]
00b221  50                 push ax
00b222  9A86080000         call 0x0:0x886
00b227  5A                 pop dx
00b228  84C2               test dl,al
00b22a  741B               jz 0xb247
00b22c  B86400             mov ax,0x64
00b22f  50                 push ax
00b230  9ABD035216         call 0x1652:0x3bd
00b235  44                 inc sp
00b236  44                 inc sp
00b237  3D0200             cmp ax,0x2
00b23a  750B               jnz 0xb247
00b23c  B89000             mov ax,0x90
00b23f  50                 push ax
00b240  9A0B00D210         call 0x10d2:0xb
00b245  44                 inc sp
00b246  44                 inc sp
00b247  EB5C               jmp short 0xb2a5
00b249  803EBA6100         cmp byte [0x61ba],0x0
00b24e  744D               jz 0xb29d
00b250  9A86080000         call 0x0:0x886
00b255  0AC0               or al,al
00b257  7418               jz 0xb271
00b259  B003               mov al,0x3
00b25b  50                 push ax
00b25c  9A24080000         call 0x0:0x824
00b261  44                 inc sp
00b262  44                 inc sp
00b263  803E881300         cmp byte [0x1388],0x0
00b268  7405               jz 0xb26f
00b26a  9A0000D210         call 0x10d2:0x0
00b26f  EB2C               jmp short 0xb29d
00b271  B004               mov al,0x4
00b273  50                 push ax
00b274  9A24080000         call 0x0:0x824
00b279  44                 inc sp
00b27a  44                 inc sp
00b27b  803E881300         cmp byte [0x1388],0x0
00b280  741B               jz 0xb29d
00b282  B86400             mov ax,0x64
00b285  50                 push ax
00b286  9ABD035216         call 0x1652:0x3bd
00b28b  44                 inc sp
00b28c  44                 inc sp
00b28d  3D0200             cmp ax,0x2
00b290  750B               jnz 0xb29d
00b292  B89000             mov ax,0x90
00b295  50                 push ax
00b296  9A0B00D210         call 0x10d2:0xb
00b29b  44                 inc sp
00b29c  44                 inc sp
00b29d  EB06               jmp short 0xb2a5
00b29f  C646F701           mov byte [bp-0x9],0x1
00b2a3  EB00               jmp short 0xb2a5
00b2a5  EB06               jmp short 0xb2ad
00b2a7  C646F701           mov byte [bp-0x9],0x1
00b2ab  EB00               jmp short 0xb2ad
00b2ad  807EF700           cmp byte [bp-0x9],0x0
00b2b1  7503               jnz 0xb2b6
00b2b3  E99CFE             jmp 0xb152
00b2b6  C45E0A             les bx,[bp+0xa]
00b2b9  268B4702           mov ax,[es:bx+0x2]
00b2bd  EB00               jmp short 0xb2bf
00b2bf  8BE5               mov sp,bp
00b2c1  5D                 pop bp
00b2c2  CB                 retf
00b2c3  55                 push bp
00b2c4  8BEC               mov bp,sp
00b2c6  FF36AC5A           push word [0x5aac]
00b2ca  9A0800FF1C         call 0x1cff:0x8
00b2cf  FF7608             push word [bp+0x8]
00b2d2  FF7606             push word [bp+0x6]
00b2d5  33C0               xor ax,ax
00b2d7  50                 push ax
00b2d8  B84800             mov ax,0x48
00b2db  50                 push ax
00b2dc  0E                 push cs
00b2dd  E8DBFC             call 0xafbb
00b2e0  8BE5               mov sp,bp
00b2e2  5D                 pop bp
00b2e3  CB                 retf
00b2e4  55                 push bp
00b2e5  8BEC               mov bp,sp
00b2e7  83EC0A             sub sp,byte +0xa
00b2ea  8B4606             mov ax,[bp+0x6]
00b2ed  03460C             add ax,[bp+0xc]
00b2f0  8946FC             mov [bp-0x4],ax
00b2f3  8B4608             mov ax,[bp+0x8]
00b2f6  03460A             add ax,[bp+0xa]
00b2f9  8946FE             mov [bp-0x2],ax
00b2fc  FF76FE             push word [bp-0x2]
00b2ff  FF76FC             push word [bp-0x4]
00b302  FF7608             push word [bp+0x8]
00b305  FF7606             push word [bp+0x6]
00b308  9A4A3B0000         call 0x0:0x3b4a
00b30d  83C408             add sp,byte +0x8
00b310  33D2               xor dx,dx
00b312  52                 push dx
00b313  50                 push ax
00b314  9A03024524         call 0x2445:0x203
00b319  83C404             add sp,byte +0x4
00b31c  8956FA             mov [bp-0x6],dx
00b31f  8946F8             mov [bp-0x8],ax
00b322  9A06035F0B         call 0xb5f:0x306
00b327  8846F7             mov [bp-0x9],al
00b32a  8B46FC             mov ax,[bp-0x4]
00b32d  3B4606             cmp ax,[bp+0x6]
00b330  7E3A               jng 0xb36c
00b332  8B46FE             mov ax,[bp-0x2]
00b335  3B4608             cmp ax,[bp+0x8]
00b338  7E32               jng 0xb36c
00b33a  FF76FA             push word [bp-0x6]
00b33d  FF76F8             push word [bp-0x8]
00b340  FF76FE             push word [bp-0x2]
00b343  FF76FC             push word [bp-0x4]
00b346  FF7608             push word [bp+0x8]
00b349  FF7606             push word [bp+0x6]
00b34c  9ACB460000         call 0x0:0x46cb
00b351  83C40C             add sp,byte +0xc
00b354  B80400             mov ax,0x4
00b357  50                 push ax
00b358  FF76FA             push word [bp-0x6]
00b35b  FF76F8             push word [bp-0x8]
00b35e  FF7608             push word [bp+0x8]
00b361  FF7606             push word [bp+0x6]
00b364  9A7B3B0000         call 0x0:0x3b7b
00b369  83C40A             add sp,byte +0xa
00b36c  807EF700           cmp byte [bp-0x9],0x0
00b370  7405               jz 0xb377
00b372  9A85065F0B         call 0xb5f:0x685
00b377  FF76FA             push word [bp-0x6]
00b37a  FF76F8             push word [bp-0x8]
00b37d  9ADB02AC25         call 0x25ac:0x2db
00b382  83C404             add sp,byte +0x4
00b385  8BE5               mov sp,bp
00b387  5D                 pop bp
00b388  CB                 retf
00b389  55                 push bp
00b38a  8BEC               mov bp,sp
00b38c  83EC12             sub sp,byte +0x12
00b38f  EB00               jmp short 0xb391
00b391  16                 push ss
00b392  8D46F0             lea ax,[bp-0x10]
00b395  50                 push ax
00b396  B8FFFF             mov ax,0xffff
00b399  50                 push ax
00b39a  9A9B025F0B         call 0xb5f:0x29b
00b39f  83C406             add sp,byte +0x6
00b3a2  0AC0               or al,al
00b3a4  75EB               jnz 0xb391
00b3a6  16                 push ss
00b3a7  8D46F0             lea ax,[bp-0x10]
00b3aa  50                 push ax
00b3ab  33C0               xor ax,ax
00b3ad  50                 push ax
00b3ae  50                 push ax
00b3af  0E                 push cs
00b3b0  E872FD             call 0xb125
00b3b3  83C408             add sp,byte +0x8
00b3b6  50                 push ax
00b3b7  9ABB035F0B         call 0xb5f:0x3bb
00b3bc  44                 inc sp
00b3bd  44                 inc sp
00b3be  8846FF             mov [bp-0x1],al
00b3c1  837EF002           cmp word [bp-0x10],byte +0x2
00b3c5  7504               jnz 0xb3cb
00b3c7  C646FF20           mov byte [bp-0x1],0x20
00b3cb  C746EE0000         mov word [bp-0x12],0x0
00b3d0  EB03               jmp short 0xb3d5
00b3d2  FF46EE             inc word [bp-0x12]
00b3d5  C45E06             les bx,[bp+0x6]
00b3d8  035EEE             add bx,[bp-0x12]
00b3db  26803F00           cmp byte [es:bx],0x0
00b3df  740E               jz 0xb3ef
00b3e1  C45E06             les bx,[bp+0x6]
00b3e4  035EEE             add bx,[bp-0x12]
00b3e7  268A07             mov al,[es:bx]
00b3ea  3A46FF             cmp al,[bp-0x1]
00b3ed  75E3               jnz 0xb3d2
00b3ef  C45E06             les bx,[bp+0x6]
00b3f2  035EEE             add bx,[bp-0x12]
00b3f5  26803F00           cmp byte [es:bx],0x0
00b3f9  74AB               jz 0xb3a6
00b3fb  8A46FF             mov al,[bp-0x1]
00b3fe  EB00               jmp short 0xb400
00b400  8BE5               mov sp,bp
00b402  5D                 pop bp
00b403  CB                 retf
00b404  55                 push bp
00b405  8BEC               mov bp,sp
00b407  FF7608             push word [bp+0x8]
00b40a  FF7606             push word [bp+0x6]
00b40d  9A8C00611F         call 0x1f61:0x8c
00b412  EB00               jmp short 0xb414
00b414  5D                 pop bp
00b415  CB                 retf
00b416  55                 push bp
00b417  8BEC               mov bp,sp
00b419  83EC04             sub sp,byte +0x4
00b41c  9A06035F0B         call 0xb5f:0x306
00b421  8846FF             mov [bp-0x1],al
00b424  8B4606             mov ax,[bp+0x6]
00b427  0B4608             or ax,[bp+0x8]
00b42a  7503               jnz 0xb42f
00b42c  E91D01             jmp 0xb54c
00b42f  C45E0A             les bx,[bp+0xa]
00b432  26C7070000         mov word [es:bx],0x0
00b437  EB06               jmp short 0xb43f
00b439  C45E0A             les bx,[bp+0xa]
00b43c  26FF07             inc word [es:bx]
00b43f  C45E0A             les bx,[bp+0xa]
00b442  26833F08           cmp word [es:bx],byte +0x8
00b446  7D1E               jnl 0xb466
00b448  C45E0A             les bx,[bp+0xa]
00b44b  268B1F             mov bx,[es:bx]
00b44e  D1E3               shl bx,1
00b450  D1E3               shl bx,1
00b452  D1E3               shl bx,1
00b454  81C3B85A           add bx,0x5ab8
00b458  8CD8               mov ax,ds
00b45a  8EC0               mov es,ax
00b45c  268B4704           mov ax,[es:bx+0x4]
00b460  260B4706           or ax,[es:bx+0x6]
00b464  75D3               jnz 0xb439
00b466  803EBE6100         cmp byte [0x61be],0x0
00b46b  7407               jz 0xb474
00b46d  C746FC0800         mov word [bp-0x4],0x8
00b472  EB05               jmp short 0xb479
00b474  C746FC0000         mov word [bp-0x4],0x0
00b479  C45E06             les bx,[bp+0x6]
00b47c  268B4704           mov ax,[es:bx+0x4]
00b480  C45E06             les bx,[bp+0x6]
00b483  262B07             sub ax,[es:bx]
00b486  50                 push ax
00b487  C45E06             les bx,[bp+0x6]
00b48a  268B4706           mov ax,[es:bx+0x6]
00b48e  C45E06             les bx,[bp+0x6]
00b491  262B4702           sub ax,[es:bx+0x2]
00b495  50                 push ax
00b496  FF76FC             push word [bp-0x4]
00b499  C45E0A             les bx,[bp+0xa]
00b49c  268B07             mov ax,[es:bx]
00b49f  D1E0               shl ax,1
00b4a1  D1E0               shl ax,1
00b4a3  D1E0               shl ax,1
00b4a5  05B85A             add ax,0x5ab8
00b4a8  8CDA               mov dx,ds
00b4aa  050400             add ax,0x4
00b4ad  52                 push dx
00b4ae  50                 push ax
00b4af  B80100             mov ax,0x1
00b4b2  50                 push ax
00b4b3  9A0A008B13         call 0x138b:0xa
00b4b8  83C40C             add sp,byte +0xc
00b4bb  0BC0               or ax,ax
00b4bd  740B               jz 0xb4ca
00b4bf  B80100             mov ax,0x1
00b4c2  50                 push ax
00b4c3  9A2F06C90B         call 0xbc9:0x62f
00b4c8  44                 inc sp
00b4c9  44                 inc sp
00b4ca  C45E06             les bx,[bp+0x6]
00b4cd  268B4702           mov ax,[es:bx+0x2]
00b4d1  C45E0A             les bx,[bp+0xa]
00b4d4  268B1F             mov bx,[es:bx]
00b4d7  D1E3               shl bx,1
00b4d9  D1E3               shl bx,1
00b4db  D1E3               shl bx,1
00b4dd  81C3B85A           add bx,0x5ab8
00b4e1  50                 push ax
00b4e2  8CD8               mov ax,ds
00b4e4  8EC0               mov es,ax
00b4e6  58                 pop ax
00b4e7  268907             mov [es:bx],ax
00b4ea  C45E06             les bx,[bp+0x6]
00b4ed  268B07             mov ax,[es:bx]
00b4f0  C45E0A             les bx,[bp+0xa]
00b4f3  268B1F             mov bx,[es:bx]
00b4f6  D1E3               shl bx,1
00b4f8  D1E3               shl bx,1
00b4fa  D1E3               shl bx,1
00b4fc  81C3B85A           add bx,0x5ab8
00b500  50                 push ax
00b501  8CD8               mov ax,ds
00b503  8EC0               mov es,ax
00b505  58                 pop ax
00b506  26894702           mov [es:bx+0x2],ax
00b50a  C45E0A             les bx,[bp+0xa]
00b50d  268B1F             mov bx,[es:bx]
00b510  D1E3               shl bx,1
00b512  D1E3               shl bx,1
00b514  D1E3               shl bx,1
00b516  81C3B85A           add bx,0x5ab8
00b51a  8CD8               mov ax,ds
00b51c  8EC0               mov es,ax
00b51e  26FF7706           push word [es:bx+0x6]
00b522  26FF7704           push word [es:bx+0x4]
00b526  C45E06             les bx,[bp+0x6]
00b529  26FF7702           push word [es:bx+0x2]
00b52d  C45E06             les bx,[bp+0x6]
00b530  26FF37             push word [es:bx]
00b533  C45E06             les bx,[bp+0x6]
00b536  26FF7706           push word [es:bx+0x6]
00b53a  C45E06             les bx,[bp+0x6]
00b53d  26FF7704           push word [es:bx+0x4]
00b541  33C0               xor ax,ax
00b543  50                 push ax
00b544  9A0800CE1B         call 0x1bce:0x8
00b549  E99A00             jmp 0xb5e6
00b54c  C45E0A             les bx,[bp+0xa]
00b54f  268B1F             mov bx,[es:bx]
00b552  D1E3               shl bx,1
00b554  D1E3               shl bx,1
00b556  D1E3               shl bx,1
00b558  81C3B85A           add bx,0x5ab8
00b55c  8CD8               mov ax,ds
00b55e  8EC0               mov es,ax
00b560  26FF7706           push word [es:bx+0x6]
00b564  26FF7704           push word [es:bx+0x4]
00b568  33C0               xor ax,ax
00b56a  50                 push ax
00b56b  C45E0A             les bx,[bp+0xa]
00b56e  268B1F             mov bx,[es:bx]
00b571  D1E3               shl bx,1
00b573  D1E3               shl bx,1
00b575  D1E3               shl bx,1
00b577  81C3B85A           add bx,0x5ab8
00b57b  8CD8               mov ax,ds
00b57d  8EC0               mov es,ax
00b57f  26FF37             push word [es:bx]
00b582  C45E0A             les bx,[bp+0xa]
00b585  268B1F             mov bx,[es:bx]
00b588  D1E3               shl bx,1
00b58a  D1E3               shl bx,1
00b58c  D1E3               shl bx,1
00b58e  81C3B85A           add bx,0x5ab8
00b592  8CD8               mov ax,ds
00b594  8EC0               mov es,ax
00b596  26FF7702           push word [es:bx+0x2]
00b59a  33C0               xor ax,ax
00b59c  50                 push ax
00b59d  9A0A00E11A         call 0x1ae1:0xa
00b5a2  C45E0A             les bx,[bp+0xa]
00b5a5  268B1F             mov bx,[es:bx]
00b5a8  D1E3               shl bx,1
00b5aa  D1E3               shl bx,1
00b5ac  D1E3               shl bx,1
00b5ae  81C3B85A           add bx,0x5ab8
00b5b2  8CD8               mov ax,ds
00b5b4  8EC0               mov es,ax
00b5b6  26FF7706           push word [es:bx+0x6]
00b5ba  26FF7704           push word [es:bx+0x4]
00b5be  9A6B008B13         call 0x138b:0x6b
00b5c3  83C404             add sp,byte +0x4
00b5c6  C45E0A             les bx,[bp+0xa]
00b5c9  268B1F             mov bx,[es:bx]
00b5cc  D1E3               shl bx,1
00b5ce  D1E3               shl bx,1
00b5d0  D1E3               shl bx,1
00b5d2  81C3B85A           add bx,0x5ab8
00b5d6  8CD8               mov ax,ds
00b5d8  8EC0               mov es,ax
00b5da  26C747060000       mov word [es:bx+0x6],0x0
00b5e0  26C747040000       mov word [es:bx+0x4],0x0
00b5e6  807EFF00           cmp byte [bp-0x1],0x0
00b5ea  7405               jz 0xb5f1
00b5ec  9A                 db 0x9a
00b5ed  85                 db 0x85
00b5ee  06                 push es
00b5ef  5F                 pop di
