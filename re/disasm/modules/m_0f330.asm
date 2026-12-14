00f330  803E845F00         cmp byte [0x5f84],0x0
00f335  7405               jz 0xf33c
00f337  9A85065F0B         call 0xb5f:0x685
00f33c  CB                 retf
00f33d  55                 push bp
00f33e  8BEC               mov bp,sp
00f340  9A0000D210         call 0x10d2:0x0
00f345  8BE5               mov sp,bp
00f347  B80F00             mov ax,0xf
00f34a  50                 push ax
00f34b  9A2302D210         call 0x10d2:0x223
00f350  8BE5               mov sp,bp
00f352  8B5E06             mov bx,[bp+0x6]
00f355  8A87A411           mov al,[bx+0x11a4]
00f359  98                 cbw
00f35a  50                 push ax
00f35b  0E                 push cs
00f35c  E85401             call 0xf4b3
00f35f  8BE5               mov sp,bp
00f361  A0AA5A             mov al,[0x5aaa]
00f364  B400               mov ah,0x0
00f366  A3865F             mov [0x5f86],ax
00f369  800EAA5A0C         or byte [0x5aaa],0xc
00f36e  8B4606             mov ax,[bp+0x6]
00f371  3D0500             cmp ax,0x5
00f374  773D               ja 0xf3b3
00f376  8BD8               mov bx,ax
00f378  D1E3               shl bx,1
00f37a  2EFFA74F00         jmp [cs:bx+0x4f]
00f37f  5B                 pop bx
00f380  006300             add [bp+di+0x0],ah
00f383  6B0073             imul ax,[bx+si],byte +0x73
00f386  007B00             add [bp+di+0x0],bh
00f389  7B00               jpo 0xf38b
00f38b  0E                 push cs
00f38c  E8B101             call 0xf540
00f38f  8BE5               mov sp,bp
00f391  EB20               jmp short 0xf3b3
00f393  0E                 push cs
00f394  E8EF01             call 0xf586
00f397  8BE5               mov sp,bp
00f399  EB18               jmp short 0xf3b3
00f39b  0E                 push cs
00f39c  E82D02             call 0xf5cc
00f39f  8BE5               mov sp,bp
00f3a1  EB10               jmp short 0xf3b3
00f3a3  0E                 push cs
00f3a4  E86B02             call 0xf612
00f3a7  8BE5               mov sp,bp
00f3a9  EB08               jmp short 0xf3b3
00f3ab  0E                 push cs
00f3ac  E8A902             call 0xf658
00f3af  8BE5               mov sp,bp
00f3b1  EB00               jmp short 0xf3b3
00f3b3  5D                 pop bp
00f3b4  CB                 retf
00f3b5  55                 push bp
00f3b6  8BEC               mov bp,sp
00f3b8  83EC12             sub sp,byte +0x12
00f3bb  A0865F             mov al,[0x5f86]
00f3be  A2AA5A             mov [0x5aaa],al
00f3c1  8B4606             mov ax,[bp+0x6]
00f3c4  3D0500             cmp ax,0x5
00f3c7  7603               jna 0xf3cc
00f3c9  E99700             jmp 0xf463
00f3cc  8BD8               mov bx,ax
00f3ce  D1E3               shl bx,1
00f3d0  2EFFA7A500         jmp [cs:bx+0xa5]
00f3d5  B100               mov cl,0x0
00f3d7  CB                 retf
00f3d8  00E5               add ch,ah
00f3da  00FF               add bh,bh
00f3dc  0019               add [bx+di],bl
00f3de  0119               add [bx+di],bx
00f3e0  01803EBE           add [bx+si-0x41c2],ax
00f3e4  61                 popa
00f3e5  007407             add [si+0x7],dh
00f3e8  C746EEDD07         mov word [bp-0x12],0x7dd
00f3ed  EB05               jmp short 0xf3f4
00f3ef  C746EEDC07         mov word [bp-0x12],0x7dc
00f3f4  C746F0DC07         mov word [bp-0x10],0x7dc
00f3f9  EB68               jmp short 0xf463
00f3fb  803EBE6100         cmp byte [0x61be],0x0
00f400  7407               jz 0xf409
00f402  C746EEDF07         mov word [bp-0x12],0x7df
00f407  EB05               jmp short 0xf40e
00f409  C746EEDE07         mov word [bp-0x12],0x7de
00f40e  C746F0DE07         mov word [bp-0x10],0x7de
00f413  EB4E               jmp short 0xf463
00f415  803EBE6100         cmp byte [0x61be],0x0
00f41a  7407               jz 0xf423
00f41c  C746EEE107         mov word [bp-0x12],0x7e1
00f421  EB05               jmp short 0xf428
00f423  C746EEE007         mov word [bp-0x12],0x7e0
00f428  C746F0E007         mov word [bp-0x10],0x7e0
00f42d  EB34               jmp short 0xf463
00f42f  803EBE6100         cmp byte [0x61be],0x0
00f434  7407               jz 0xf43d
00f436  C746EEE307         mov word [bp-0x12],0x7e3
00f43b  EB05               jmp short 0xf442
00f43d  C746EEE207         mov word [bp-0x12],0x7e2
00f442  C746F0E207         mov word [bp-0x10],0x7e2
00f447  EB1A               jmp short 0xf463
00f449  803EBE6100         cmp byte [0x61be],0x0
00f44e  7407               jz 0xf457
00f450  C746EEE507         mov word [bp-0x12],0x7e5
00f455  EB05               jmp short 0xf45c
00f457  C746EEE407         mov word [bp-0x12],0x7e4
00f45c  C746F0E407         mov word [bp-0x10],0x7e4
00f461  EB00               jmp short 0xf463
00f463  FF76F0             push word [bp-0x10]
00f466  B80300             mov ax,0x3
00f469  50                 push ax
00f46a  9A6F06D215         call 0x15d2:0x66f
00f46f  83C404             add sp,byte +0x4
00f472  FF76EE             push word [bp-0x12]
00f475  9AD606D215         call 0x15d2:0x6d6
00f47a  44                 inc sp
00f47b  44                 inc sp
00f47c  16                 push ss
00f47d  8D46F2             lea ax,[bp-0xe]
00f480  50                 push ax
00f481  33D2               xor dx,dx
00f483  B83200             mov ax,0x32
00f486  52                 push dx
00f487  50                 push ax
00f488  9A45097E0A         call 0xa7e:0x945
00f48d  83C408             add sp,byte +0x8
00f490  9A0000D210         call 0x10d2:0x0
00f495  B80F00             mov ax,0xf
00f498  50                 push ax
00f499  9A2302D210         call 0x10d2:0x223
00f49e  44                 inc sp
00f49f  44                 inc sp
00f4a0  8B5E06             mov bx,[bp+0x6]
00f4a3  8A87A411           mov al,[bx+0x11a4]
00f4a7  98                 cbw
00f4a8  50                 push ax
00f4a9  0E                 push cs
00f4aa  E85000             call 0xf4fd
00f4ad  44                 inc sp
00f4ae  44                 inc sp
00f4af  8BE5               mov sp,bp
00f4b1  5D                 pop bp
00f4b2  CB                 retf
00f4b3  55                 push bp
00f4b4  8BEC               mov bp,sp
00f4b6  803E881300         cmp byte [0x1388],0x0
00f4bb  7414               jz 0xf4d1
00f4bd  C606881300         mov byte [0x1388],0x0
00f4c2  B80C00             mov ax,0xc
00f4c5  50                 push ax
00f4c6  B80400             mov ax,0x4
00f4c9  50                 push ax
00f4ca  9A6F06D215         call 0x15d2:0x66f
00f4cf  8BE5               mov sp,bp
00f4d1  803EB66100         cmp byte [0x61b6],0x0
00f4d6  7410               jz 0xf4e8
00f4d8  FF7606             push word [bp+0x6]
00f4db  B80500             mov ax,0x5
00f4de  50                 push ax
00f4df  9AF902D215         call 0x15d2:0x2f9
00f4e4  8BE5               mov sp,bp
00f4e6  EB0E               jmp short 0xf4f6
00f4e8  FF7606             push word [bp+0x6]
00f4eb  B80600             mov ax,0x6
00f4ee  50                 push ax
00f4ef  9AF902D215         call 0x15d2:0x2f9
00f4f4  8BE5               mov sp,bp
00f4f6  C6068A1301         mov byte [0x138a],0x1
00f4fb  5D                 pop bp
00f4fc  CB                 retf
00f4fd  55                 push bp
00f4fe  8BEC               mov bp,sp
00f500  803EB66100         cmp byte [0x61b6],0x0
00f505  7410               jz 0xf517
00f507  FF7606             push word [bp+0x6]
00f50a  B80500             mov ax,0x5
00f50d  50                 push ax
00f50e  9A6F06D215         call 0x15d2:0x66f
00f513  8BE5               mov sp,bp
00f515  EB0E               jmp short 0xf525
00f517  FF7606             push word [bp+0x6]
00f51a  B80600             mov ax,0x6
00f51d  50                 push ax
00f51e  9A6F06D215         call 0x15d2:0x66f
00f523  8BE5               mov sp,bp
00f525  C6068A1300         mov byte [0x138a],0x0
00f52a  B80C00             mov ax,0xc
00f52d  50                 push ax
00f52e  B80400             mov ax,0x4
00f531  50                 push ax
00f532  9AF902D215         call 0x15d2:0x2f9
00f537  8BE5               mov sp,bp
00f539  C606881301         mov byte [0x1388],0x1
00f53e  5D                 pop bp
00f53f  CB                 retf
00f540  55                 push bp
00f541  8BEC               mov bp,sp
00f543  83EC1C             sub sp,byte +0x1c
00f546  16                 push ss
00f547  8D46E6             lea ax,[bp-0x1a]
00f54a  50                 push ax
00f54b  1E                 push ds
00f54c  B8AA11             mov ax,0x11aa
00f54f  50                 push ax
00f550  B91A00             mov cx,0x1a
00f553  9A40260000         call 0x0:0x2640
00f558  803EBE6100         cmp byte [0x61be],0x0
00f55d  7407               jz 0xf566
00f55f  C746E4DD07         mov word [bp-0x1c],0x7dd
00f564  EB05               jmp short 0xf56b
00f566  C746E4DC07         mov word [bp-0x1c],0x7dc
00f56b  16                 push ss
00f56c  8D46E6             lea ax,[bp-0x1a]
00f56f  50                 push ax
00f570  B82500             mov ax,0x25
00f573  50                 push ax
00f574  B8DC07             mov ax,0x7dc
00f577  50                 push ax
00f578  FF76E4             push word [bp-0x1c]
00f57b  0E                 push cs
00f57c  E81F01             call 0xf69e
00f57f  83C40A             add sp,byte +0xa
00f582  8BE5               mov sp,bp
00f584  5D                 pop bp
00f585  CB                 retf
00f586  55                 push bp
00f587  8BEC               mov bp,sp
00f589  83EC18             sub sp,byte +0x18
00f58c  16                 push ss
00f58d  8D46EA             lea ax,[bp-0x16]
00f590  50                 push ax
00f591  1E                 push ds
00f592  B8C411             mov ax,0x11c4
00f595  50                 push ax
00f596  B91600             mov cx,0x16
00f599  9A40260000         call 0x0:0x2640
00f59e  803EBE6100         cmp byte [0x61be],0x0
00f5a3  7407               jz 0xf5ac
00f5a5  C746E8DF07         mov word [bp-0x18],0x7df
00f5aa  EB05               jmp short 0xf5b1
00f5ac  C746E8DE07         mov word [bp-0x18],0x7de
00f5b1  16                 push ss
00f5b2  8D46EA             lea ax,[bp-0x16]
00f5b5  50                 push ax
00f5b6  B82900             mov ax,0x29
00f5b9  50                 push ax
00f5ba  B8DE07             mov ax,0x7de
00f5bd  50                 push ax
00f5be  FF76E8             push word [bp-0x18]
00f5c1  0E                 push cs
00f5c2  E8D900             call 0xf69e
00f5c5  83C40A             add sp,byte +0xa
00f5c8  8BE5               mov sp,bp
00f5ca  5D                 pop bp
00f5cb  CB                 retf
00f5cc  55                 push bp
00f5cd  8BEC               mov bp,sp
00f5cf  83EC16             sub sp,byte +0x16
00f5d2  16                 push ss
00f5d3  8D46EC             lea ax,[bp-0x14]
00f5d6  50                 push ax
00f5d7  1E                 push ds
00f5d8  B8DA11             mov ax,0x11da
00f5db  50                 push ax
00f5dc  B91400             mov cx,0x14
00f5df  9A40260000         call 0x0:0x2640
00f5e4  803EBE6100         cmp byte [0x61be],0x0
00f5e9  7407               jz 0xf5f2
00f5eb  C746EAE107         mov word [bp-0x16],0x7e1
00f5f0  EB05               jmp short 0xf5f7
00f5f2  C746EAE007         mov word [bp-0x16],0x7e0
00f5f7  16                 push ss
00f5f8  8D46EC             lea ax,[bp-0x14]
00f5fb  50                 push ax
00f5fc  B81C00             mov ax,0x1c
00f5ff  50                 push ax
00f600  B8E007             mov ax,0x7e0
00f603  50                 push ax
00f604  FF76EA             push word [bp-0x16]
00f607  0E                 push cs
00f608  E89300             call 0xf69e
00f60b  83C40A             add sp,byte +0xa
00f60e  8BE5               mov sp,bp
00f610  5D                 pop bp
00f611  CB                 retf
00f612  55                 push bp
00f613  8BEC               mov bp,sp
00f615  83EC16             sub sp,byte +0x16
00f618  16                 push ss
00f619  8D46EC             lea ax,[bp-0x14]
00f61c  50                 push ax
00f61d  1E                 push ds
00f61e  B8EE11             mov ax,0x11ee
00f621  50                 push ax
00f622  B91400             mov cx,0x14
00f625  9A40260000         call 0x0:0x2640
00f62a  803EBE6100         cmp byte [0x61be],0x0
00f62f  7407               jz 0xf638
00f631  C746EAE307         mov word [bp-0x16],0x7e3
00f636  EB05               jmp short 0xf63d
00f638  C746EAE207         mov word [bp-0x16],0x7e2
00f63d  16                 push ss
00f63e  8D46EC             lea ax,[bp-0x14]
00f641  50                 push ax
00f642  B82100             mov ax,0x21
00f645  50                 push ax
00f646  B8E207             mov ax,0x7e2
00f649  50                 push ax
00f64a  FF76EA             push word [bp-0x16]
00f64d  0E                 push cs
00f64e  E84D00             call 0xf69e
00f651  83C40A             add sp,byte +0xa
00f654  8BE5               mov sp,bp
00f656  5D                 pop bp
00f657  CB                 retf
00f658  55                 push bp
00f659  8BEC               mov bp,sp
00f65b  83EC12             sub sp,byte +0x12
00f65e  16                 push ss
00f65f  8D46F0             lea ax,[bp-0x10]
00f662  50                 push ax
00f663  1E                 push ds
00f664  B80212             mov ax,0x1202
00f667  50                 push ax
00f668  B91000             mov cx,0x10
00f66b  9A40260000         call 0x0:0x2640
00f670  803EBE6100         cmp byte [0x61be],0x0
00f675  7407               jz 0xf67e
00f677  C746EEE507         mov word [bp-0x12],0x7e5
00f67c  EB05               jmp short 0xf683
00f67e  C746EEE407         mov word [bp-0x12],0x7e4
00f683  16                 push ss
00f684  8D46F0             lea ax,[bp-0x10]
00f687  50                 push ax
00f688  B82700             mov ax,0x27
00f68b  50                 push ax
00f68c  B8E407             mov ax,0x7e4
00f68f  50                 push ax
00f690  FF76EE             push word [bp-0x12]
00f693  0E                 push cs
00f694  E80700             call 0xf69e
00f697  83C40A             add sp,byte +0xa
00f69a  8BE5               mov sp,bp
00f69c  5D                 pop bp
00f69d  CB                 retf
00f69e  55                 push bp
00f69f  8BEC               mov bp,sp
00f6a1  83EC06             sub sp,byte +0x6
00f6a4  FF7606             push word [bp+0x6]
00f6a7  9AAD05D215         call 0x15d2:0x5ad
00f6ac  44                 inc sp
00f6ad  44                 inc sp
00f6ae  8916785F           mov [0x5f78],dx
00f6b2  A3765F             mov [0x5f76],ax
00f6b5  FF7608             push word [bp+0x8]
00f6b8  B80300             mov ax,0x3
00f6bb  50                 push ax
00f6bc  9AF902D215         call 0x15d2:0x2f9
00f6c1  83C404             add sp,byte +0x4
00f6c4  8956FC             mov [bp-0x4],dx
00f6c7  8946FA             mov [bp-0x6],ax
00f6ca  C746FE0000         mov word [bp-0x2],0x0
00f6cf  EB35               jmp short 0xf706
00f6d1  33C0               xor ax,ax
00f6d3  50                 push ax
00f6d4  FF760A             push word [bp+0xa]
00f6d7  33C0               xor ax,ax
00f6d9  50                 push ax
00f6da  50                 push ax
00f6db  FF36785F           push word [0x5f78]
00f6df  FF36765F           push word [0x5f76]
00f6e3  8B46FE             mov ax,[bp-0x2]
00f6e6  D1E0               shl ax,1
00f6e8  C45E0C             les bx,[bp+0xc]
00f6eb  03D8               add bx,ax
00f6ed  26FF37             push word [es:bx]
00f6f0  FF76FC             push word [bp-0x4]
00f6f3  FF76FA             push word [bp-0x6]
00f6f6  1E                 push ds
00f6f7  B8605F             mov ax,0x5f60
00f6fa  50                 push ax
00f6fb  9A67052606         call 0x626:0x567
00f700  83C416             add sp,byte +0x16
00f703  FF46FE             inc word [bp-0x2]
00f706  8B46FE             mov ax,[bp-0x2]
00f709  D1E0               shl ax,1
00f70b  C45E0C             les bx,[bp+0xc]
00f70e  03D8               add bx,ax
