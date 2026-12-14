025470  005E5D             add [bp+0x5d],bl
025473  CB                 retf
025474  55                 push bp
025475  8BEC               mov bp,sp
025477  8B5604             mov dx,[bp+0x4]
02547a  B9040F             mov cx,0xf04
02547d  BBEB4F             mov bx,0x4feb
025480  FC                 cld
025481  8AC6               mov al,dh
025483  D2E8               shr al,cl
025485  D7                 xlatb
025486  AA                 stosb
025487  8AC6               mov al,dh
025489  22C5               and al,ch
02548b  D7                 xlatb
02548c  AA                 stosb
02548d  8AC2               mov al,dl
02548f  D2E8               shr al,cl
025491  D7                 xlatb
025492  AA                 stosb
025493  8AC2               mov al,dl
025495  22C5               and al,ch
025497  D7                 xlatb
025498  AA                 stosb
025499  EB00               jmp short 0x549b
02549b  5D                 pop bp
02549c  C20200             ret 0x2
02549f  55                 push bp
0254a0  8BEC               mov bp,sp
0254a2  81EC9800           sub sp,0x98
0254a6  56                 push si
0254a7  57                 push di
0254a8  C746A80000         mov word [bp-0x58],0x0
0254ad  C646AB50           mov byte [bp-0x55],0x50
0254b1  C746FE0000         mov word [bp-0x2],0x0
0254b6  EB46               jmp short 0x54fe
0254b8  57                 push di
0254b9  B9FFFF             mov cx,0xffff
0254bc  32C0               xor al,al
0254be  F2AE               repne scasb
0254c0  F7D1               not cx
0254c2  49                 dec cx
0254c3  5F                 pop di
0254c4  C3                 ret
0254c5  368805             mov [ss:di],al
0254c8  47                 inc di
0254c9  FE4EAB             dec byte [bp-0x55]
0254cc  7E2F               jng 0x254fd
0254ce  53                 push bx
0254cf  51                 push cx
0254d0  52                 push dx
0254d1  06                 push es
0254d2  8D46AC             lea ax,[bp-0x54]
0254d5  2BF8               sub di,ax
0254d7  16                 push ss
0254d8  8D46AC             lea ax,[bp-0x54]
0254db  50                 push ax
0254dc  57                 push di
0254dd  FF7610             push word [bp+0x10]
0254e0  FF760E             push word [bp+0xe]
0254e3  FF5E12             call far [bp+0x12]
0254e6  0BC0               or ax,ax
0254e8  7505               jnz 0x254ef
0254ea  C746FE0100         mov word [bp-0x2],0x1
0254ef  C646AB50           mov byte [bp-0x55],0x50
0254f3  017EA8             add [bp-0x58],di
0254f6  8D7EAC             lea di,[bp-0x54]
0254f9  07                 pop es
0254fa  5A                 pop dx
0254fb  59                 pop cx
0254fc  5B                 pop bx
0254fd  C3                 ret
0254fe  06                 push es
0254ff  FC                 cld
025500  8D7EAC             lea di,[bp-0x54]
025503  89BE6AFF           mov [bp-0x96],di
025507  8BBE6AFF           mov di,[bp-0x96]
02550b  C4760A             les si,[bp+0xa]
02550e  26AC               es lodsb
025510  0AC0               or al,al
025512  7412               jz 0x25526
025514  3C25               cmp al,0x25
025516  7411               jz 0x25529
025518  368805             mov [ss:di],al
02551b  47                 inc di
02551c  FE4EAB             dec byte [bp-0x55]
02551f  7FED               jg 0x2550e
025521  E8AAFF             call 0x254ce
025524  EBE8               jmp short 0x550e
025526  E99B04             jmp 0x259c4
025529  89B676FF           mov [bp-0x8a],si
02552d  26AC               es lodsb
02552f  3C25               cmp al,0x25
025531  74E5               jz 0x25518
025533  89BE6AFF           mov [bp-0x96],di
025537  33C9               xor cx,cx
025539  898E74FF           mov [bp-0x8c],cx
02553d  C78668FF2000       mov word [bp-0x98],0x20
025543  888E73FF           mov [bp-0x8d],cl
025547  C7866EFFFFFF       mov word [bp-0x92],0xffff
02554d  C78670FFFFFF       mov word [bp-0x90],0xffff
025553  EB02               jmp short 0x5557
025555  26AC               es lodsb
025557  32E4               xor ah,ah
025559  8BD0               mov dx,ax
02555b  8BD8               mov bx,ax
02555d  80EB20             sub bl,0x20
025560  80FB60             cmp bl,0x60
025563  7347               jnc 0x255ac
025565  8A9FFB4F           mov bl,[bx+0x4ffb]
025569  8BC3               mov ax,bx
02556b  3D1700             cmp ax,0x17
02556e  7603               jna 0x25573
025570  E93B04             jmp 0x259ae
025573  8BD8               mov bx,ax
025575  D1E3               shl bx,1
025577  2EFFA70C01         jmp [cs:bx+0x10c]
02557c  57                 push di
02557d  013F               add [bx],di
02557f  0198014B           add [bx+si+0x4b01],bx
025583  01C0               add ax,ax
025585  01CA               add dx,cx
025587  010C               add [si],cx
025589  02160226           add dl,[0x2602]
02558d  027E01             add bh,[bp+0x1]
025590  5C                 pop sp
025591  0236023A           add dh,[0x3a02]
025595  023E02E6           add bh,[0xe602]
025599  029F033C           add bl,[bx+0x3c03]
02559d  035E03             add bx,[bp+0x3]
0255a0  0F05               syscall
0255a2  3E053E05           ds add ax,0x53e
0255a6  3E056A01           ds add ax,0x16a
0255aa  7401               jz 0x255ad
0255ac  E9FF03             jmp 0x259ae
0255af  80FD00             cmp ch,0x0
0255b2  77F8               ja 0x255ac
0255b4  838E68FF01         or word [bp-0x98],byte +0x1
0255b9  EB9A               jmp short 0x5555
0255bb  80FD00             cmp ch,0x0
0255be  77EC               ja 0x255ac
0255c0  838E68FF02         or word [bp-0x98],byte +0x2
0255c5  EB8E               jmp short 0x5555
0255c7  80FD00             cmp ch,0x0
0255ca  77E0               ja 0x255ac
0255cc  80BE73FF2B         cmp byte [bp-0x8d],0x2b
0255d1  7404               jz 0x255d7
0255d3  889673FF           mov [bp-0x8d],dl
0255d7  E97BFF             jmp 0x25555
0255da  83A668FFDF         and word [bp-0x98],byte -0x21
0255df  B505               mov ch,0x5
0255e1  E971FF             jmp 0x25555
0255e4  838E68FF20         or word [bp-0x98],byte +0x20
0255e9  B505               mov ch,0x5
0255eb  E967FF             jmp 0x25555
0255ee  80FD00             cmp ch,0x0
0255f1  7747               ja 0x2563a
0255f3  F78668FF0200       test word [bp-0x98],0x2
0255f9  7524               jnz 0x2561f
0255fb  838E68FF08         or word [bp-0x98],byte +0x8
025600  B501               mov ch,0x1
025602  E950FF             jmp 0x25555
025605  E9A603             jmp 0x259ae
025608  06                 push es
025609  C47E06             les di,[bp+0x6]
02560c  268B05             mov ax,[es:di]
02560f  83460602           add word [bp+0x6],byte +0x2
025613  07                 pop es
025614  80FD02             cmp ch,0x2
025617  7309               jnc 0x25622
025619  89866EFF           mov [bp-0x92],ax
02561d  B503               mov ch,0x3
02561f  E933FF             jmp 0x25555
025622  80FD04             cmp ch,0x4
025625  75DE               jnz 0x25605
025627  898670FF           mov [bp-0x90],ax
02562b  FEC5               inc ch
02562d  E925FF             jmp 0x25555
025630  80FD04             cmp ch,0x4
025633  73D0               jnc 0x25605
025635  B504               mov ch,0x4
025637  E91BFF             jmp 0x25555
02563a  92                 xchg ax,dx
02563b  2C30               sub al,0x30
02563d  98                 cbw
02563e  80FD02             cmp ch,0x2
025641  771B               ja 0x2565e
025643  B502               mov ch,0x2
025645  87866EFF           xchg ax,[bp-0x92]
025649  0BC0               or ax,ax
02564b  7CD2               jl 0x2561f
02564d  D1E0               shl ax,1
02564f  8BD0               mov dx,ax
025651  D1E0               shl ax,1
025653  D1E0               shl ax,1
025655  03C2               add ax,dx
025657  01866EFF           add [bp-0x92],ax
02565b  E9F7FE             jmp 0x25555
02565e  80FD04             cmp ch,0x4
025661  75A2               jnz 0x25605
025663  878670FF           xchg ax,[bp-0x90]
025667  0BC0               or ax,ax
025669  7CB4               jl 0x2561f
02566b  D1E0               shl ax,1
02566d  8BD0               mov dx,ax
02566f  D1E0               shl ax,1
025671  D1E0               shl ax,1
025673  03C2               add ax,dx
025675  018670FF           add [bp-0x90],ax
025679  E9D9FE             jmp 0x25555
02567c  838E68FF10         or word [bp-0x98],byte +0x10
025681  B505               mov ch,0x5
025683  E9CFFE             jmp 0x25555
025686  818E68FF0001       or word [bp-0x98],0x100
02568c  83A668FFEF         and word [bp-0x98],byte -0x11
025691  B505               mov ch,0x5
025693  E9BFFE             jmp 0x25555
025696  83A668FFEF         and word [bp-0x98],byte -0x11
02569b  818E68FF8000       or word [bp-0x98],0x80
0256a1  B505               mov ch,0x5
0256a3  E9AFFE             jmp 0x25555
0256a6  B708               mov bh,0x8
0256a8  EB0A               jmp short 0x56b4
0256aa  B70A               mov bh,0xa
0256ac  EB0B               jmp short 0x56b9
0256ae  B710               mov bh,0x10
0256b0  B3E9               mov bl,0xe9
0256b2  02DA               add bl,dl
0256b4  C68673FF00         mov byte [bp-0x8d],0x0
0256b9  C6866DFF00         mov byte [bp-0x93],0x0
0256be  88966CFF           mov [bp-0x94],dl
0256c2  C47E06             les di,[bp+0x6]
0256c5  268B05             mov ax,[es:di]
0256c8  33D2               xor dx,dx
0256ca  EB12               jmp short 0x56de
0256cc  B70A               mov bh,0xa
0256ce  C6866DFF01         mov byte [bp-0x93],0x1
0256d3  88966CFF           mov [bp-0x94],dl
0256d7  C47E06             les di,[bp+0x6]
0256da  268B05             mov ax,[es:di]
0256dd  99                 cwd
0256de  47                 inc di
0256df  47                 inc di
0256e0  89760A             mov [bp+0xa],si
0256e3  F78668FF1000       test word [bp-0x98],0x10
0256e9  7405               jz 0x256f0
0256eb  268B15             mov dx,[es:di]
0256ee  47                 inc di
0256ef  47                 inc di
0256f0  897E06             mov [bp+0x6],di
0256f3  8DBE79FF           lea di,[bp-0x87]
0256f7  0BC0               or ax,ax
0256f9  7533               jnz 0x2572e
0256fb  0BD2               or dx,dx
0256fd  752F               jnz 0x2572e
0256ff  83BE70FF00         cmp word [bp-0x90],byte +0x0
025704  752D               jnz 0x25733
025706  8BBE6AFF           mov di,[bp-0x96]
02570a  8B8E6EFF           mov cx,[bp-0x92]
02570e  E31B               jcxz 0x2572b
025710  83F9FF             cmp cx,byte -0x1
025713  7416               jz 0x2572b
025715  8B8668FF           mov ax,[bp-0x98]
025719  250800             and ax,0x8
02571c  7404               jz 0x25722
02571e  B230               mov dl,0x30
025720  EB02               jmp short 0x5724
025722  B220               mov dl,0x20
025724  8AC2               mov al,dl
025726  E89CFD             call 0x254c5
025729  E2F9               loop 0x5724
02572b  E9DDFD             jmp 0x2550b
02572e  838E68FF04         or word [bp-0x98],byte +0x4
025733  52                 push dx
025734  50                 push ax
025735  16                 push ss
025736  57                 push di
025737  8AC7               mov al,bh
025739  98                 cbw
02573a  50                 push ax
02573b  8A866DFF           mov al,[bp-0x93]
02573f  50                 push ax
025740  53                 push bx
025741  9A0E00E524         call 0x24e5:0xe
025746  16                 push ss
025747  07                 pop es
025748  8B9670FF           mov dx,[bp-0x90]
02574c  0BD2               or dx,dx
02574e  7F03               jg 0x25753
025750  E91F01             jmp 0x25872
025753  E92C01             jmp 0x25882
025756  88966CFF           mov [bp-0x94],dl
02575a  89760A             mov [bp+0xa],si
02575d  8DBE78FF           lea di,[bp-0x88]
025761  C45E06             les bx,[bp+0x6]
025764  26FF37             push word [es:bx]
025767  43                 inc bx
025768  43                 inc bx
025769  895E06             mov [bp+0x6],bx
02576c  F78668FF2000       test word [bp-0x98],0x20
025772  7410               jz 0x25784
025774  26FF37             push word [es:bx]
025777  43                 inc bx
025778  43                 inc bx
025779  895E06             mov [bp+0x6],bx
02577c  16                 push ss
02577d  07                 pop es
02577e  E8F3FC             call 0x25474
025781  B03A               mov al,0x3a
025783  AA                 stosb
025784  16                 push ss
025785  07                 pop es
025786  E8EBFC             call 0x25474
025789  36C60500           mov byte [ss:di],0x0
02578d  C6866DFF00         mov byte [bp-0x93],0x0
025792  83A668FFFB         and word [bp-0x98],byte -0x5
025797  8D8E78FF           lea cx,[bp-0x88]
02579b  2BF9               sub di,cx
02579d  87CF               xchg cx,di
02579f  8B9670FF           mov dx,[bp-0x90]
0257a3  3BD1               cmp dx,cx
0257a5  7F02               jg 0x257a9
0257a7  8BD1               mov dx,cx
0257a9  E9C600             jmp 0x25872
0257ac  89760A             mov [bp+0xa],si
0257af  88966CFF           mov [bp-0x94],dl
0257b3  C47E06             les di,[bp+0x6]
0257b6  268B05             mov ax,[es:di]
0257b9  83460602           add word [bp+0x6],byte +0x2
0257bd  16                 push ss
0257be  07                 pop es
0257bf  8DBE79FF           lea di,[bp-0x87]
0257c3  32E4               xor ah,ah
0257c5  268905             mov [es:di],ax
0257c8  B90100             mov cx,0x1
0257cb  E9E500             jmp 0x258b3
0257ce  89760A             mov [bp+0xa],si
0257d1  88966CFF           mov [bp-0x94],dl
0257d5  C47E06             les di,[bp+0x6]
0257d8  F78668FF2000       test word [bp-0x98],0x20
0257de  750D               jnz 0x257ed
0257e0  268B3D             mov di,[es:di]
0257e3  83460602           add word [bp+0x6],byte +0x2
0257e7  1E                 push ds
0257e8  07                 pop es
0257e9  0BFF               or di,di
0257eb  EB0B               jmp short 0x57f8
0257ed  26C43D             les di,[es:di]
0257f0  83460604           add word [bp+0x6],byte +0x4
0257f4  8CC0               mov ax,es
0257f6  0BC7               or ax,di
0257f8  7505               jnz 0x257ff
0257fa  1E                 push ds
0257fb  07                 pop es
0257fc  BFE44F             mov di,0x4fe4
0257ff  E8B6FC             call 0x254b8
025802  3B8E70FF           cmp cx,[bp-0x90]
025806  7604               jna 0x2580c
025808  8B8E70FF           mov cx,[bp-0x90]
02580c  E9A400             jmp 0x258b3
02580f  89760A             mov [bp+0xa],si
025812  88966CFF           mov [bp-0x94],dl
025816  C47E06             les di,[bp+0x6]
025819  8B8E70FF           mov cx,[bp-0x90]
02581d  0BC9               or cx,cx
02581f  7D03               jnl 0x25824
025821  B90600             mov cx,0x6
025824  06                 push es
025825  57                 push di
025826  51                 push cx
025827  16                 push ss
025828  8D9E79FF           lea bx,[bp-0x87]
02582c  53                 push bx
02582d  52                 push dx
02582e  B80100             mov ax,0x1
025831  238668FF           and ax,[bp-0x98]
025835  50                 push ax
025836  8B8668FF           mov ax,[bp-0x98]
02583a  A98000             test ax,0x80
02583d  740A               jz 0x25849
02583f  B80200             mov ax,0x2
025842  C746FC0400         mov word [bp-0x4],0x4
025847  EB17               jmp short 0x5860
025849  A90001             test ax,0x100
02584c  740A               jz 0x25858
02584e  B80800             mov ax,0x8
025851  C746FC0A00         mov word [bp-0x4],0xa
025856  EB08               jmp short 0x5860
025858  C746FC0800         mov word [bp-0x4],0x8
02585d  B80600             mov ax,0x6
025860  50                 push ax
025861  9A44240000         call 0x0:0x2444
025866  8B46FC             mov ax,[bp-0x4]
025869  014606             add [bp+0x6],ax
02586c  16                 push ss
02586d  07                 pop es
02586e  8DBE79FF           lea di,[bp-0x87]
025872  F78668FF0800       test word [bp-0x98],0x8
025878  741A               jz 0x25894
02587a  8B966EFF           mov dx,[bp-0x92]
02587e  0BD2               or dx,dx
025880  7E12               jng 0x25894
025882  E833FC             call 0x254b8
025885  26803D2D           cmp byte [es:di],0x2d
025889  7501               jnz 0x2588c
02588b  49                 dec cx
02588c  2BD1               sub dx,cx
02588e  7E04               jng 0x25894
025890  899674FF           mov [bp-0x8c],dx
025894  8A8673FF           mov al,[bp-0x8d]
025898  0AC0               or al,al
02589a  7414               jz 0x258b0
02589c  26803D2D           cmp byte [es:di],0x2d
0258a0  740E               jz 0x258b0
0258a2  83AE74FF01         sub word [bp-0x8c],byte +0x1
0258a7  839674FF00         adc word [bp-0x8c],byte +0x0
0258ac  4F                 dec di
0258ad  268805             mov [es:di],al
0258b0  E805FC             call 0x254b8
0258b3  8BF7               mov si,di
0258b5  8BBE6AFF           mov di,[bp-0x96]
0258b9  8B9E6EFF           mov bx,[bp-0x92]
0258bd  B80500             mov ax,0x5
0258c0  238668FF           and ax,[bp-0x98]
0258c4  3D0500             cmp ax,0x5
0258c7  7516               jnz 0x258df
0258c9  8AA66CFF           mov ah,[bp-0x94]
0258cd  80FC6F             cmp ah,0x6f
0258d0  7510               jnz 0x258e2
0258d2  83BE74FF00         cmp word [bp-0x8c],byte +0x0
0258d7  7F06               jg 0x258df
0258d9  C78674FF0100       mov word [bp-0x8c],0x1
0258df  EB1F               jmp short 0x5900
0258e1  90                 nop
0258e2  80FC78             cmp ah,0x78
0258e5  7405               jz 0x258ec
0258e7  80FC58             cmp ah,0x58
0258ea  7514               jnz 0x25900
0258ec  838E68FF40         or word [bp-0x98],byte +0x40
0258f1  4B                 dec bx
0258f2  4B                 dec bx
0258f3  83AE74FF02         sub word [bp-0x8c],byte +0x2
0258f8  7D06               jnl 0x25900
0258fa  C78674FF0000       mov word [bp-0x8c],0x0
025900  038E74FF           add cx,[bp-0x8c]
025904  F78668FF0200       test word [bp-0x98],0x2
02590a  750C               jnz 0x25918
02590c  EB06               jmp short 0x5914
02590e  B020               mov al,0x20
025910  E8B2FB             call 0x254c5
025913  4B                 dec bx
025914  3BD9               cmp bx,cx
025916  7FF6               jg 0x2590e
025918  F78668FF4000       test word [bp-0x98],0x40
02591e  740C               jz 0x2592c
025920  B030               mov al,0x30
025922  E8A0FB             call 0x254c5
025925  8A866CFF           mov al,[bp-0x94]
025929  E899FB             call 0x254c5
02592c  8B9674FF           mov dx,[bp-0x8c]
025930  0BD2               or dx,dx
025932  7E27               jng 0x2595b
025934  2BCA               sub cx,dx
025936  2BDA               sub bx,dx
025938  268A04             mov al,[es:si]
02593b  3C2D               cmp al,0x2d
02593d  7408               jz 0x25947
02593f  3C20               cmp al,0x20
025941  7404               jz 0x25947
025943  3C2B               cmp al,0x2b
025945  7507               jnz 0x2594e
025947  26AC               es lodsb
025949  E879FB             call 0x254c5
02594c  49                 dec cx
02594d  4B                 dec bx
02594e  87CA               xchg cx,dx
025950  E307               jcxz 0x25959
025952  B030               mov al,0x30
025954  E86EFB             call 0x254c5
025957  E2F9               loop 0x5952
025959  87CA               xchg cx,dx
02595b  E312               jcxz 0x2596f
02595d  2BD9               sub bx,cx
02595f  26AC               es lodsb
025961  368805             mov [ss:di],al
025964  47                 inc di
025965  FE4EAB             dec byte [bp-0x55]
025968  7F03               jg 0x2596d
02596a  E861FB             call 0x254ce
02596d  E2F0               loop 0x595f
02596f  0BDB               or bx,bx
025971  7E09               jng 0x2597c
025973  8BCB               mov cx,bx
025975  B020               mov al,0x20
025977  E84BFB             call 0x254c5
02597a  E2F9               loop 0x5975
02597c  E98CFB             jmp 0x2550b
02597f  89760A             mov [bp+0xa],si
025982  C47E06             les di,[bp+0x6]
025985  F78668FF2000       test word [bp-0x98],0x20
02598b  750B               jnz 0x25998
02598d  268B3D             mov di,[es:di]
025990  83460602           add word [bp+0x6],byte +0x2
025994  1E                 push ds
025995  07                 pop es
025996  EB07               jmp short 0x599f
025998  26C43D             les di,[es:di]
02599b  83460604           add word [bp+0x6],byte +0x4
02599f  B85000             mov ax,0x50
0259a2  2A46AB             sub al,[bp-0x55]
0259a5  0346A8             add ax,[bp-0x58]
0259a8  268905             mov [es:di],ax
0259ab  E959FB             jmp 0x25507
0259ae  8BB676FF           mov si,[bp-0x8a]
0259b2  8E460C             mov es,[bp+0xc]
0259b5  8BBE6AFF           mov di,[bp-0x96]
0259b9  B025               mov al,0x25
0259bb  E807FB             call 0x254c5
0259be  26AC               es lodsb
0259c0  0AC0               or al,al
0259c2  75F7               jnz 0x259bb
0259c4  807EAB50           cmp byte [bp-0x55],0x50
0259c8  7D03               jnl 0x259cd
0259ca  E801FB             call 0x254ce
0259cd  07                 pop es
0259ce  837EFE00           cmp word [bp-0x2],byte +0x0
0259d2  7407               jz 0x259db
0259d4  B8FFFF             mov ax,0xffff
0259d7  EB07               jmp short 0x59e0
0259d9  EB05               jmp short 0x59e0
0259db  8B46A8             mov ax,[bp-0x58]
0259de  EB00               jmp short 0x59e0
