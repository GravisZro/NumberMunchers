027340  0000               add [bx+si],al
027342  0000               add [bx+si],al
027344  54                 push sp
027345  7572               jnz 0x273b9
027347  626F2D             bound bp,[bx+0x2d]
02734a  43                 inc bx
02734b  202D               and [di],ch
02734d  20436F             and [bp+di+0x6f],al
027350  7079               jo 0x273cb
027352  7269               jc 0x273bd
027354  67687420           push word 0x2074
027358  286329             sub [bp+di+0x29],ah
02735b  2031               and [bx+di],dh
02735d  3938               cmp [bx+si],di
02735f  3820               cmp [bx+si],ah
027361  42                 inc dx
027362  6F                 outsw
027363  726C               jc 0x273d1
027365  61                 popa
027366  6E                 outsb
027367  6420496E           and [fs:bx+di+0x6e],cl
02736b  746C               jz 0x273d9
02736d  2E004469           add [cs:si+0x69],al
027371  7669               jna 0x273dc
027373  6465206572         and [gs:di+0x72],ah
027378  726F               jc 0x273e9
02737a  720D               jc 0x27389
02737c  0A4162             or al,[bx+di+0x62]
02737f  6E                 outsb
027380  6F                 outsw
027381  726D               jc 0x273f0
027383  61                 popa
027384  6C                 insb
027385  207072             and [bx+si+0x72],dh
027388  6F                 outsw
027389  677261             jc 0x273ed
02738c  6D                 insw
02738d  207465             and [si+0x65],dh
027390  726D               jc 0x273ff
027392  696E617469         imul bp,[bp+0x61],word 0x6974
027397  6F                 outsw
027398  6E                 outsb
027399  0D0A00             or ax,0xa
02739c  0000               add [bx+si],al
02739e  0000               add [bx+si],al
0273a0  0000               add [bx+si],al
0273a2  0000               add [bx+si],al
0273a4  0000               add [bx+si],al
0273a6  0000               add [bx+si],al
0273a8  0000               add [bx+si],al
0273aa  0000               add [bx+si],al
0273ac  0000               add [bx+si],al
0273ae  0000               add [bx+si],al
0273b0  0000               add [bx+si],al
0273b2  0000               add [bx+si],al
0273b4  0000               add [bx+si],al
0273b6  0000               add [bx+si],al
0273b8  0000               add [bx+si],al
0273ba  0000               add [bx+si],al
0273bc  0000               add [bx+si],al
0273be  0000               add [bx+si],al
0273c0  0000               add [bx+si],al
0273c2  0000               add [bx+si],al
0273c4  0000               add [bx+si],al
0273c6  0000               add [bx+si],al
0273c8  0000               add [bx+si],al
0273ca  0000               add [bx+si],al
0273cc  0000               add [bx+si],al
0273ce  0000               add [bx+si],al
0273d0  0000               add [bx+si],al
0273d2  0000               add [bx+si],al
0273d4  0000               add [bx+si],al
0273d6  0000               add [bx+si],al
0273d8  0000               add [bx+si],al
0273da  0000               add [bx+si],al
0273dc  7072               jo 0x27450
0273de  6F                 outsw
0273df  647563             fs jnz 0x7445
0273e2  742E               jz 0x27412
0273e4  7066               jo 0x2744c
0273e6  000A               add [bp+si],cl
0273e8  0A0A               or cl,[bp+si]
0273ea  257300             and ax,0x73
0273ed  54                 push sp
0273ee  686973             push word 0x7369
0273f1  206469             and [si+0x69],ah
0273f4  736B               jnc 0x27461
0273f6  206170             and [bx+di+0x70],ah
0273f9  7065               jo 0x27460
0273fb  61                 popa
0273fc  7273               jc 0x27471
0273fe  20746F             and [si+0x6f],dh
027401  206265             and [bp+si+0x65],ah
027404  206461             and [si+0x61],ah
027407  6D                 insw
027408  61                 popa
027409  676564206F72       and [fs:edi+0x72],ch
02740f  20736F             and [bp+di+0x6f],dh
027412  6D                 insw
027413  65000A             add [gs:bp+si],cl
027416  257300             and ax,0x73
027419  66696C6573206172   imul ebp,[si+0x65],dword 0x72612073
027421  65206D69           and [gs:di+0x69],ch
027425  7373               jnc 0x2749a
027427  696E672E00         imul bp,[bp+0x67],word 0x2e
02742c  0A0A               or cl,[bp+si]
02742e  257300             and ax,0x73
027431  50                 push ax
027432  6C                 insb
027433  6561               gs popa
027435  7365               jnc 0x2749c
027437  206368             and [bp+di+0x68],ah
02743a  65636B20           arpl [gs:bp+di+0x20],bp
02743e  796F               jns 0x274af
027440  7572               jnz 0x274b4
027442  206469             and [si+0x69],ah
027445  736B               jnc 0x274b2
027447  2C20               sub al,0x20
027449  7573               jnz 0x274be
02744b  6520796F           and [gs:bx+di+0x6f],bh
02744f  7572               jnz 0x274c3
027451  206261             and [bp+si+0x61],ah
027454  636B75             arpl [bp+di+0x75],bp
027457  7000               jo 0x27459
027459  0A25               or ah,[di]
02745b  730A               jnc 0x27467
02745d  0A00               or al,[bx+si]
02745f  6F                 outsw
027460  7220               jc 0x27482
027462  636F6E             arpl [bx+0x6e],bp
027465  7461               jz 0x274c8
027467  637420             arpl [si+0x20],si
02746a  4D                 dec bp
02746b  45                 inc bp
02746c  43                 inc bx
02746d  43                 inc bx
02746e  2E000A             add [cs:bp+si],cl
027471  0A0A               or cl,[bp+si]
027473  54                 push sp
027474  686973             push word 0x7369
027477  206973             and [bx+di+0x73],ch
02747a  206120             and [bx+di+0x20],ah
02747d  4D                 dec bp
02747e  45                 inc bp
02747f  43                 inc bx
027480  43                 inc bx
027481  204D65             and [di+0x65],cl
027484  6D                 insw
027485  626572             bound sp,[di+0x72]
027488  7368               jnc 0x274f2
02748a  6970207072         imul si,[bx+si+0x20],word 0x7270
02748f  6F                 outsw
027490  647563             fs jnz 0x74f6
027493  7420               jz 0x274b5
027495  636F70             arpl [bx+0x70],bp
027498  7920               jns 0x274ba
02749a  7468               jz 0x27504
02749c  61                 popa
02749d  740A               jz 0x274a9
02749f  006861             add [bx+si+0x61],ch
0274a2  7320               jnc 0x274c4
0274a4  6E                 outsb
0274a5  6F                 outsw
0274a6  7420               jz 0x274c8
0274a8  626565             bound sp,[di+0x65]
0274ab  6E                 outsb
0274ac  207072             and [bx+si+0x72],dh
0274af  6F                 outsw
0274b0  7065               jo 0x27517
0274b2  726C               jc 0x27520
0274b4  7920               jns 0x274d6
0274b6  647570             fs jnz 0x7529
0274b9  6C                 insb
0274ba  6963617465         imul sp,[bp+di+0x61],word 0x6574
0274bf  6420616E           and [fs:bx+di+0x6e],ah
0274c3  64207265           and [fs:bp+si+0x65],dh
0274c7  676973746572       imul si,[ebx+0x74],word 0x7265
0274cd  65642E0A0A         or cl,[cs:bp+si]
0274d2  00506C             add [bx+si+0x6c],dl
0274d5  6561               gs popa
0274d7  7365               jnc 0x2753e
0274d9  207573             and [di+0x73],dh
0274dc  65207468           and [gs:si+0x68],dh
0274e0  65204D45           and [gs:di+0x45],cl
0274e4  43                 inc bx
0274e5  43                 inc bx
0274e6  206475             and [si+0x75],ah
0274e9  706C               jo 0x27557
0274eb  6963617469         imul sp,[bp+di+0x61],word 0x6974
0274f0  6F                 outsw
0274f1  6E                 outsb
0274f2  207072             and [bx+si+0x72],dh
0274f5  6F                 outsw
0274f6  677261             jc 0x2755a
0274f9  6D                 insw
0274fa  0A00               or al,[bx+si]
0274fc  746F               jz 0x2756d
0274fe  206D61             and [di+0x61],ch
027501  6B652077           imul sp,[di+0x20],byte +0x77
027505  6F                 outsw
027506  726B               jc 0x27573
027508  696E672063         imul bp,[bp+0x67],word 0x6320
02750d  6F                 outsw
02750e  7069               jo 0x27579
027510  65732E             gs jnc 0x7541
027513  0A0A               or cl,[bp+si]
027515  000A               add [bp+si],cl
027517  0A0A               or cl,[bp+si]
027519  54                 push sp
02751a  686973             push word 0x7369
02751d  206973             and [bx+di+0x73],ch
027520  206120             and [bx+di+0x20],ah
027523  4D                 dec bp
027524  45                 inc bp
027525  43                 inc bx
027526  43                 inc bx
027527  204465             and [si+0x65],al
02752a  6D                 insw
02752b  6F                 outsw
02752c  207072             and [bx+si+0x72],dh
02752f  6F                 outsw
027530  647563             fs jnz 0x7596
027533  7420               jz 0x27555
027535  7768               ja 0x2759f
027537  6F                 outsw
027538  7365               jnc 0x2759f
02753a  207469             and [si+0x69],dh
02753d  6D                 insw
02753e  65000A             add [gs:bp+si],cl
027541  686173             push word 0x7361
027544  207275             and [bp+si+0x75],dh
027547  6E                 outsb
027548  206F75             and [bx+0x75],ch
02754b  742E               jz 0x2757b
02754d  000A               add [bp+si],cl
02754f  0A506C             or dl,[bx+si+0x6c]
027552  6561               gs popa
027554  7365               jnc 0x275bb
027556  206361             and [bp+di+0x61],ah
027559  6C                 insb
02755a  6C                 insb
02755b  204D45             and [di+0x45],cl
02755e  43                 inc bx
02755f  43                 inc bx
027560  20746F             and [si+0x6f],dh
027563  206F62             and [bx+0x62],ch
027566  7461               jz 0x275c9
027568  696E000A61         imul bp,[bp+0x0],word 0x610a
02756d  206C65             and [si+0x65],ch
027570  6761               a32 popa
027572  6C                 insb
027573  20636F             and [bp+di+0x6f],ah
027576  7079               jo 0x275f1
027578  2E0A0A             or cl,[cs:bp+si]
02757b  000A               add [bp+si],cl
02757d  0A5052             or dl,[bx+si+0x52]
027580  4F                 dec di
027581  47                 inc di
027582  52                 push dx
027583  41                 inc cx
027584  4D                 dec bp
027585  204953             and [bx+di+0x53],cl
027588  204E4F             and [bp+0x4f],cl
02758b  54                 push sp
02758c  204156             and [bx+di+0x56],al
02758f  41                 inc cx
027590  49                 dec cx
027591  4C                 dec sp
027592  41                 inc cx
027593  42                 inc dx
027594  4C                 dec sp
027595  45                 inc bp
027596  0A0A               or cl,[bp+si]
027598  005468             add [si+0x68],dl
02759b  6973207072         imul si,[bp+di+0x20],word 0x7270
0275a0  6F                 outsw
0275a1  647563             fs jnz 0x7607
0275a4  7420               jz 0x275c6
0275a6  6973206C69         imul si,[bp+di+0x20],word 0x696c
0275ab  63656E             arpl [di+0x6e],sp
0275ae  7365               jnc 0x27615
0275b0  6420666F           and [fs:bp+0x6f],ah
0275b4  7220               jc 0x275d6
0275b6  7573               jnz 0x2762b
0275b8  65206279           and [gs:bp+si+0x79],ah
0275bc  206120             and [bx+di+0x20],ah
0275bf  7369               jnc 0x2762a
0275c1  6E                 outsb
0275c2  676C               a32 insb
0275c4  6520636F           and [gs:bp+di+0x6f],ah
0275c8  6D                 insw
0275c9  7075               jo 0x27640
0275cb  7465               jz 0x27632
0275cd  720A               jc 0x275d9
0275cf  006174             add [bx+di+0x74],ah
0275d2  206120             and [bx+di+0x20],ah
0275d5  7469               jz 0x27640
0275d7  6D                 insw
0275d8  652E2020           and [cs:bx+si],ah
0275dc  49                 dec cx
0275dd  7420               jz 0x275ff
0275df  6973206375         imul si,[bp+di+0x20],word 0x7563
0275e4  7272               jc 0x27658
0275e6  656E               gs outsb
0275e8  746C               jz 0x27656
0275ea  7920               jns 0x2760c
0275ec  626569             bound sp,[di+0x69]
0275ef  6E                 outsb
0275f0  67207573           and [ebp+0x73],dh
0275f4  6564206279         and [fs:bp+si+0x79],ah
0275f9  20736F             and [bp+di+0x6f],dh
0275fc  6D                 insw
0275fd  656F               gs outsw
0275ff  6E                 outsb
027600  6520656C           and [gs:di+0x6c],ah
027604  7365               jnc 0x2766b
027606  0A00               or al,[bx+si]
027608  6F                 outsw
027609  6E                 outsb
02760a  207468             and [si+0x68],dh
02760d  65206E65           and [gs:bp+0x65],ch
027611  7477               jz 0x2768a
027613  6F                 outsw
027614  726B               jc 0x27681
027616  2E0A0A             or cl,[cs:bp+si]
027619  00506C             add [bx+si+0x6c],dl
02761c  6561               gs popa
02761e  7365               jnc 0x27685
027620  207472             and [si+0x72],dh
027623  7920               jns 0x27645
027625  61                 popa
027626  6761               a32 popa
027628  696E206C61         imul bp,[bp+0x20],word 0x616c
02762d  7465               jz 0x27694
02762f  722E               jc 0x2765f
027631  0A0A               or cl,[bp+si]
027633  005468             add [si+0x68],dl
027636  65206E65           and [gs:bp+0x65],ch
02763a  7477               jz 0x276b3
02763c  6F                 outsw
02763d  726B               jc 0x276aa
02763f  207665             and [bp+0x65],dh
027642  7273               jc 0x276b7
027644  696F6E206F         imul bp,[bx+0x6e],word 0x6f20
027649  66207468           o32 and [si+0x68],dh
02764d  6973207072         imul si,[bp+di+0x20],word 0x7270
027652  6F                 outsw
027653  677261             jc 0x276b7
027656  6D                 insw
027657  206D61             and [di+0x61],ch
02765a  7920               jns 0x2767c
02765c  626520             bound sp,[di+0x20]
02765f  6C                 insb
027660  6963656E73         imul sp,[bp+di+0x65],word 0x736e
027665  65640A00           or al,[fs:bx+si]
027669  66726F             o32 jc 0x76db
02766c  6D                 insw
02766d  204D45             and [di+0x45],cl
027670  43                 inc bx
027671  43                 inc bx
027672  2E2020             and [cs:bx+si],ah
027675  50                 push ax
027676  6C                 insb
027677  6561               gs popa
027679  7365               jnc 0x276e0
02767b  206361             and [bp+di+0x61],ah
02767e  6C                 insb
02767f  6C                 insb
027680  204D45             and [di+0x45],cl
027683  43                 inc bx
027684  43                 inc bx
027685  206174             and [bx+di+0x74],ah
027688  2025               and [di],ah
02768a  7320               jnc 0x276ac
02768c  666F               outsd
02768e  720A               jc 0x2769a
027690  006465             add [si+0x65],ah
027693  7461               jz 0x276f6
027695  696C732E0A         imul bp,[si+0x73],word 0xa2e
02769a  0A00               or al,[bx+si]
02769c  2D2D20             sub ax,0x202d
02769f  50                 push ax
0276a0  7265               jc 0x27707
0276a2  7373               jnc 0x27717
0276a4  20616E             and [bx+di+0x6e],ah
0276a7  7920               jns 0x276c9
0276a9  6B657920           imul sp,[di+0x79],byte +0x20
0276ad  2D2D00             sub ax,0x2d
0276b0  2020               and [bx+si],ah
0276b2  2020               and [bx+si],ah
0276b4  50                 push ax
0276b5  7265               jc 0x2771c
0276b7  7373               jnc 0x2772c
0276b9  20616E             and [bx+di+0x6e],ah
0276bc  7920               jns 0x276de
0276be  6B65792E           imul sp,[di+0x79],byte +0x2e
0276c2  004E6F             add [bp+0x6f],cl
0276c5  7420               jz 0x276e7
0276c7  656E               gs outsb
0276c9  6F                 outsw
0276ca  7567               jnz 0x27733
0276cc  682066             push word 0x6620
0276cf  7265               jc 0x27736
0276d1  65206D65           and [gs:di+0x65],ch
0276d5  6D                 insw
0276d6  6F                 outsw
0276d7  7279               jc 0x27752
0276d9  2E004572           add [cs:di+0x72],al
0276dd  726F               jc 0x2774e
0276df  723A               jc 0x2771b
0276e1  206D69             and [di+0x69],ch
0276e4  7373               jnc 0x27759
0276e6  696E672066         imul bp,[bp+0x67],word 0x6620
0276eb  696C650000         imul bp,[si+0x65],word 0x0
0276f0  0000               add [bx+si],al
0276f2  2020               and [bx+si],ah
0276f4  2020               and [bx+si],ah
0276f6  50                 push ax
0276f7  7265               jc 0x2775e
0276f9  7373               jnc 0x2776e
0276fb  20616E             and [bx+di+0x6e],ah
0276fe  7920               jns 0x27720
027700  6B65792E           imul sp,[di+0x79],byte +0x2e
027704  0000               add [bx+si],al
027706  2020               and [bx+si],ah
027708  2020               and [bx+si],ah
02770a  50                 push ax
02770b  6C                 insb
02770c  6561               gs popa
02770e  7365               jnc 0x27775
027710  207265             and [bp+si+0x65],dh
027713  6D                 insw
027714  6F                 outsw
027715  7665               jna 0x2777c
027717  0020               add [bx+si],ah
027719  2020               and [bx+si],ah
02771b  7772               ja 0x2778f
02771d  6974652D70         imul si,[si+0x65],word 0x702d
027722  726F               jc 0x27793
027724  7465               jz 0x2778b
027726  637469             arpl [si+0x69],si
027729  6F                 outsw
02772a  6E                 outsb
02772b  0020               add [bx+si],ah
02772d  2020               and [bx+si],ah
02772f  206672             and [bp+0x72],ah
027732  6F                 outsw
027733  6D                 insw
027734  207468             and [si+0x68],dh
027737  65206469           and [gs:si+0x69],ah
02773b  736B               jnc 0x277a8
02773d  2E00506C           add [cs:bx+si+0x6c],dl
027741  6561               gs popa
027743  7365               jnc 0x277aa
027745  20696E             and [bx+di+0x6e],ch
027748  7365               jnc 0x277af
02774a  7274               jc 0x277c0
02774c  207468             and [si+0x68],dh
02774f  65206469           and [gs:si+0x69],ah
027753  736B               jnc 0x277c0
027755  2E0020             add [cs:bx+si],ah
027758  205468             and [si+0x68],dl
02775b  65207072           and [gs:bx+si+0x72],dh
02775f  696E746572         imul bp,[bp+0x74],word 0x7265
027764  206973             and [bx+di+0x73],ch
027767  206F75             and [bx+0x75],ch
02776a  7400               jz 0x2776c
02776c  2020               and [bx+si],ah
02776e  2020               and [bx+si],ah
027770  2020               and [bx+si],ah
027772  6F                 outsw
027773  66207061           o32 and [bx+si+0x61],dh
027777  7065               jo 0x277de
027779  722E               jc 0x277a9
02777b  0020               add [bx+si],ah
02777d  2020               and [bx+si],ah
02777f  2020               and [bx+si],ah
027781  44                 inc sp
027782  69736B2065         imul si,[bp+di+0x6b],word 0x6520
027787  7272               jc 0x277fb
027789  6F                 outsw
02778a  722E               jc 0x277ba
02778c  0020               add [bx+si],ah
02778e  2020               and [bx+si],ah
027790  43                 inc bx
027791  7269               jc 0x277fc
027793  7469               jz 0x277fe
027795  63616C             arpl [bx+di+0x6c],sp
027798  206572             and [di+0x72],ah
02779b  726F               jc 0x2780c
02779d  7220               jc 0x277bf
02779f  25642E             and ax,0x2e64
0277a2  0000               add [bx+si],al
0277a4  0000               add [bx+si],al
0277a6  010B               add [bp+di],cx
0277a8  010D               add [di],cx
0277aa  010F               add [bx],cx
0277ac  0204               add al,[si]
0277ae  0205               add al,[di]
0277b0  02060307           add al,[0x703]
0277b4  0008               add [bx+si],cl
0277b6  0109               add [bx+di],cx
0277b8  010A               add [bp+si],cx
0277ba  0101               add [bx+di],ax
0277bc  020C               add cl,[si]
0277be  0202               add al,[bp+si]
0277c0  030E0303           add cx,[0x303]
0277c4  0020               add [bx+si],ah
0277c6  4D                 dec bp
0277c7  756C               jnz 0x27835
0277c9  7469               jz 0x27834
0277cb  706C               jo 0x27839
0277cd  657320             gs jnc 0x77f0
0277d0  0000               add [bx+si],al
0277d2  204661             and [bp+0x61],al
0277d5  63746F             arpl [si+0x6f],si
0277d8  7273               jc 0x2784d
0277da  2000               and [bx+si],al
0277dc  0020               add [bx+si],ah
0277de  50                 push ax
0277df  7269               jc 0x2784a
0277e1  6D                 insw
0277e2  657320             gs jnc 0x7805
0277e5  0000               add [bx+si],al
0277e7  204571             and [di+0x71],al
0277ea  7561               jnz 0x2784d
0277ec  6C                 insb
0277ed  6974792000         imul si,[si+0x79],word 0x20
0277f2  0020               add [bx+si],ah
0277f4  49                 dec cx
0277f5  6E                 outsb
0277f6  657175             gs jno 0x786e
0277f9  61                 popa
0277fa  6C                 insb
0277fb  6974792000         imul si,[si+0x79],word 0x20
027800  0020               add [bx+si],ah
027802  43                 inc bx
027803  68616C             push word 0x6c61
027806  6C                 insb
027807  656E               gs outsb
027809  67652000           and [gs:eax],al
02780d  0000               add [bx+si],al
02780f  00850434           add [di+0x3404],al
027813  27                 daa
027814  92                 xchg ax,dx
027815  0434               add al,0x34
027817  27                 daa
027818  9D                 popf
027819  0434               add al,0x34
02781b  27                 daa
02781c  A7                 cmpsw
02781d  0434               add al,0x34
02781f  27                 daa
027820  B304               mov bl,0x4
027822  3427               xor al,0x27
027824  C10434             rol word [si],byte 0x34
027827  27                 daa
027828  8404               test [si],al
02782a  3427               xor al,0x27
02782c  8504               test [si],ax
02782e  3427               xor al,0x27
027830  92                 xchg ax,dx
027831  0434               add al,0x34
027833  27                 daa
027834  9D                 popf
027835  0434               add al,0x34
027837  27                 daa
027838  A7                 cmpsw
027839  0434               add al,0x34
02783b  27                 daa
02783c  B304               mov bl,0x4
02783e  3427               xor al,0x27
027840  C10434             rol word [si],byte 0x34
027843  27                 daa
027844  CE                 into
027845  0434               add al,0x34
027847  27                 daa
027848  CE                 into
027849  0434               add al,0x34
02784b  27                 daa
02784c  0000               add [bx+si],al
02784e  0000               add [bx+si],al
027850  0000               add [bx+si],al
027852  0000               add [bx+si],al
027854  0000               add [bx+si],al
027856  0000               add [bx+si],al
027858  0000               add [bx+si],al
02785a  0000               add [bx+si],al
02785c  0000               add [bx+si],al
02785e  0000               add [bx+si],al
027860  0000               add [bx+si],al
027862  0000               add [bx+si],al
027864  0000               add [bx+si],al
027866  0000               add [bx+si],al
027868  0000               add [bx+si],al
02786a  0000               add [bx+si],al
02786c  0000               add [bx+si],al
02786e  0000               add [bx+si],al
027870  0000               add [bx+si],al
027872  0000               add [bx+si],al
027874  4D                 dec bp
027875  45                 inc bp
027876  43                 inc bx
027877  43                 inc bx
027878  387838             cmp [bx+si+0x38],bh
02787b  2E67667400         cs o32 jz 0x7880
027880  4D                 dec bp
027881  45                 inc bp
027882  43                 inc bx
027883  43                 inc bx
027884  357838             xor ax,0x3878
027887  2E67667400         cs o32 jz 0x788c
02788c  00C8               add al,cl
02788e  CD00               int 0x0
027890  D000               rol byte [bx+si],1
027892  0000               add [bx+si],al
027894  CB                 retf
027895  0000               add [bx+si],al
027897  0000               add [bx+si],al
027899  0000               add [bx+si],al
02789b  000D               add [di],cl
02789d  0D0D0D             or ax,0xd0d
0278a0  0D0D0D             or ax,0xd0d
0278a3  0D0D0D             or ax,0xd0d
0278a6  0D0D0D             or ax,0xd0d
0278a9  0D0D0D             or ax,0xd0d
0278ac  2020               and [bx+si],ah
0278ae  2020               and [bx+si],ah
0278b0  2020               and [bx+si],ah
0278b2  2020               and [bx+si],ah
0278b4  2020               and [bx+si],ah
0278b6  2020               and [bx+si],ah
0278b8  2020               and [bx+si],ah
0278ba  2020               and [bx+si],ah
0278bc  2020               and [bx+si],ah
0278be  2020               and [bx+si],ah
0278c0  2020               and [bx+si],ah
0278c2  2020               and [bx+si],ah
0278c4  2020               and [bx+si],ah
0278c6  2020               and [bx+si],ah
0278c8  2020               and [bx+si],ah
0278ca  2020               and [bx+si],ah
0278cc  0000               add [bx+si],al
0278ce  0100               add [bx+si],ax
0278d0  0100               add [bx+si],ax
0278d2  0100               add [bx+si],ax
0278d4  0200               add al,[bx+si]
0278d6  0200               add al,[bx+si]
0278d8  0200               add al,[bx+si]
0278da  0200               add al,[bx+si]
0278dc  0300               add ax,[bx+si]
0278de  0300               add ax,[bx+si]
0278e0  0300               add ax,[bx+si]
0278e2  0300               add ax,[bx+si]
0278e4  0300               add ax,[bx+si]
0278e6  2C01               sub al,0x1
0278e8  2C01               sub al,0x1
0278ea  0E                 push cs
0278eb  010E01F0           add [0xf001],cx
0278ef  00D2               add dl,dl
0278f1  00B40096           add [si-0x6a00],dh
0278f5  007800             add [bx+si+0x0],bh
0278f8  5A                 pop dx
0278f9  003C               add [si],bh
0278fb  001E0064           add [0x6400],bl
0278ff  0000               add [bx+si],al
027901  0000               add [bx+si],al
027903  0000               add [bx+si],al
027905  0000               add [bx+si],al
027907  005A00             add [bp+si+0x0],bl
02790a  0000               add [bx+si],al
02790c  0A00               or al,[bx+si]
02790e  0000               add [bx+si],al
027910  0000               add [bx+si],al
027912  50                 push ax
027913  0000               add [bx+si],al
027915  000A               add [bp+si],cl
027917  000A               add [bp+si],cl
027919  0000               add [bx+si],al
02791b  004600             add [bp+0x0],al
02791e  0A00               or al,[bx+si]
027920  0A00               or al,[bx+si]
027922  0A00               or al,[bx+si]
027924  0000               add [bx+si],al
027926  3C00               cmp al,0x0
027928  0A00               or al,[bx+si]
02792a  0A00               or al,[bx+si]
02792c  0A00               or al,[bx+si]
02792e  0A00               or al,[bx+si]
027930  3200               xor al,[bx+si]
027932  0F000A             str [bp+si]
027935  000F               add [bx],cl
027937  000A               add [bp+si],cl
027939  002D               add [di],ch
02793b  000F               add [bx],cl
02793d  000F               add [bx],cl
02793f  000F               add [bx],cl
027941  000A               add [bp+si],cl
027943  0028               add [bx+si],ch
027945  000F               add [bx],cl
027947  000F               add [bx],cl
027949  000F               add [bx],cl
02794b  000F               add [bx],cl
02794d  0023               add [bp+di],ah
02794f  000F               add [bx],cl
027951  0014               add [si],dl
027953  000F               add [bx],cl
027955  000F               add [bx],cl
027957  001E000F           add [0xf00],bl
02795b  0014               add [si],dl
02795d  0014               add [si],dl
02795f  000F               add [bx],cl
027961  0019               add [bx+di],bl
027963  0014               add [si],dl
027965  0014               add [si],dl
027967  0014               add [si],dl
027969  000F               add [bx],cl
02796b  0014               add [si],dl
02796d  0014               add [si],dl
02796f  0014               add [si],dl
027971  0014               add [si],dl
027973  0014               add [si],dl
027975  0003               add [bp+di],al
027977  0003               add [bp+di],al
027979  0003               add [bp+di],al
02797b  0003               add [bp+di],al
02797d  0002               add [bp+si],al
02797f  0002               add [bp+si],al
027981  0002               add [bp+si],al
027983  0002               add [bp+si],al
027985  0001               add [bx+di],al
027987  0001               add [bx+di],al
027989  0001               add [bx+di],al
02798b  0001               add [bx+di],al
02798d  0000               add [bx+si],al
02798f  0000               add [bx+si],al
027991  0000               add [bx+si],al
027993  0005               add [di],al
027995  0005               add [di],al
027997  0005               add [di],al
027999  000A               add [bp+si],cl
02799b  000F               add [bx],cl
02799d  0014               add [si],dl
02799f  0019               add [bx+di],bl
0279a1  001E0023           add [0x2300],bl
0279a5  0028               add [bx+si],ch
0279a7  002D               add [di],ch
0279a9  0032               add [bp+si],dh
0279ab  0037               add [bx],dh
0279ad  003C               add [si],bh
0279af  004100             add [bx+di+0x0],al
0279b2  46                 inc si
0279b3  0004               add [si],al
0279b5  0002               add [bp+si],al
0279b7  0002               add [bp+si],al
0279b9  0002               add [bp+si],al
0279bb  0001               add [bx+di],al
0279bd  0000               add [bx+si],al
0279bf  0001               add [bx+di],al
0279c1  0000               add [bx+si],al
0279c3  0000               add [bx+si],al
0279c5  0000               add [bx+si],al
0279c7  0000               add [bx+si],al
0279c9  00060000           add [0x0],al
0279cd  0002               add [bp+si],al
0279cf  0000               add [bx+si],al
0279d1  0000               add [bx+si],al
0279d3  0000               add [bx+si],al
0279d5  0000               add [bx+si],al
0279d7  0000               add [bx+si],al
0279d9  0000               add [bx+si],al
0279db  0002               add [bp+si],al
0279dd  0002               add [bp+si],al
0279df  0002               add [bp+si],al
0279e1  0002               add [bp+si],al
0279e3  0002               add [bp+si],al
0279e5  0002               add [bp+si],al
0279e7  0002               add [bp+si],al
0279e9  0001               add [bx+di],al
0279eb  0001               add [bx+di],al
0279ed  0001               add [bx+di],al
0279ef  0001               add [bx+di],al
0279f1  0001               add [bx+di],al
0279f3  0001               add [bx+di],al
0279f5  0001               add [bx+di],al
0279f7  0001               add [bx+di],al
0279f9  0000               add [bx+si],al
0279fb  0000               add [bx+si],al
0279fd  0000               add [bx+si],al
0279ff  0000               add [bx+si],al
027a01  0000               add [bx+si],al
027a03  0000               add [bx+si],al
027a05  0000               add [bx+si],al
027a07  0000               add [bx+si],al
027a09  0000               add [bx+si],al
027a0b  0000               add [bx+si],al
027a0d  0001               add [bx+di],al
027a0f  0001               add [bx+di],al
027a11  0002               add [bp+si],al
027a13  0000               add [bx+si],al
027a15  0000               add [bx+si],al
027a17  0000               add [bx+si],al
027a19  0000               add [bx+si],al
027a1b  0000               add [bx+si],al
027a1d  0000               add [bx+si],al
027a1f  0008               add [bx+si],cl
027a21  0007               add [bx],al
027a23  0000               add [bx+si],al
027a25  0001               add [bx+di],al
027a27  0003               add [bp+di],al
027a29  0000               add [bx+si],al
027a2b  0000               add [bx+si],al
027a2d  0000               add [bx+si],al
027a2f  0000               add [bx+si],al
027a31  0000               add [bx+si],al
027a33  0009               add [bx+di],cl
027a35  0008               add [bx+si],cl
027a37  0000               add [bx+si],al
027a39  0001               add [bx+di],al
027a3b  0004               add [si],al
027a3d  0000               add [bx+si],al
027a3f  0000               add [bx+si],al
027a41  0000               add [bx+si],al
027a43  0000               add [bx+si],al
027a45  0000               add [bx+si],al
027a47  000A               add [bp+si],cl
027a49  0009               add [bx+di],cl
027a4b  0000               add [bx+si],al
027a4d  0001               add [bx+di],al
027a4f  0005               add [di],al
027a51  0000               add [bx+si],al
027a53  0000               add [bx+si],al
027a55  0000               add [bx+si],al
027a57  0000               add [bx+si],al
027a59  0000               add [bx+si],al
027a5b  000B               add [bp+di],cl
027a5d  000A               add [bp+si],cl
027a5f  0000               add [bx+si],al
027a61  0001               add [bx+di],al
027a63  00060000           add [0x0],al
027a67  0000               add [bx+si],al
027a69  0000               add [bx+si],al
027a6b  0000               add [bx+si],al
027a6d  0000               add [bx+si],al
027a6f  0007               add [bx],al
027a71  0005               add [di],al
027a73  0000               add [bx+si],al
027a75  0002               add [bp+si],al
027a77  001E0000           add [0x0],bl
027a7b  001E0000           add [0x0],bl
027a7f  0000               add [bx+si],al
027a81  0000               add [bx+si],al
027a83  00060004           add [0x400],al
027a87  0000               add [bx+si],al
027a89  0002               add [bp+si],al
027a8b  003C               add [si],bh
027a8d  0000               add [bx+si],al
027a8f  003C               add [si],bh
027a91  0000               add [bx+si],al
027a93  0000               add [bx+si],al
027a95  0000               add [bx+si],al
027a97  0005               add [di],al
027a99  0003               add [bp+di],al
027a9b  0000               add [bx+si],al
027a9d  0002               add [bp+si],al
027a9f  005A00             add [bp+si+0x0],bl
027aa2  0000               add [bx+si],al
027aa4  5A                 pop dx
027aa5  0000               add [bx+si],al
027aa7  0000               add [bx+si],al
027aa9  0000               add [bx+si],al
027aab  000A               add [bp+si],cl
027aad  54                 push sp
027aae  686572             push word 0x7265
027ab1  65206172           and [gs:bx+di+0x72],ah
027ab5  65206375           and [gs:bp+di+0x75],ah
027ab9  7272               jc 0x27b2d
027abb  656E               gs outsb
027abd  746C               jz 0x27b2b
027abf  7920               jns 0x27ae1
027ac1  6E                 outsb
027ac2  6F                 outsw
027ac3  20656E             and [di+0x6e],ah
027ac6  7472               jz 0x27b3a
027ac8  6965732069         imul sp,[di+0x73],word 0x6920
027acd  6E                 outsb
027ace  207468             and [si+0x68],dh
027ad1  650A4861           or cl,[gs:bx+si+0x61]
027ad5  6C                 insb
027ad6  6C                 insb
027ad7  206F66             and [bx+0x66],ch
027ada  204661             and [bp+0x61],al
027add  6D                 insw
027ade  652E0A00           or al,[cs:bx+si]
027ae2  55                 push bp
027ae3  7365               jnc 0x27b4a
027ae5  206172             and [bx+di+0x72],ah
027ae8  726F               jc 0x27b59
027aea  7773               ja 0x27b5f
027aec  20746F             and [si+0x6f],dh
027aef  206D6F             and [di+0x6f],ch
027af2  7665               jna 0x27b59
027af4  2C20               sub al,0x20
027af6  53                 push bx
027af7  7061               jo 0x27b5a
027af9  636520             arpl [di+0x20],sp
027afc  42                 inc dx
027afd  61                 popa
027afe  7220               jc 0x27b20
027b00  746F               jz 0x27b71
027b02  206465             and [si+0x65],ah
027b05  6C                 insb
027b06  657465             gs jz 0x7b6e
027b09  2E0A5072           or dl,[cs:bx+si+0x72]
027b0d  657373             gs jnc 0x7b83
027b10  20456E             and [di+0x6e],al
027b13  7465               jz 0x27b7a
027b15  7220               jc 0x27b37
027b17  746F               jz 0x27b88
027b19  206163             and [bx+di+0x63],ah
027b1c  636570             arpl [di+0x70],sp
027b1f  7420               jz 0x27b41
027b21  636861             arpl [bx+si+0x61],bp
027b24  6E                 outsb
027b25  6765732E           gs jnc 0x7b57
027b29  0A4573             or al,[di+0x73]
027b2c  636170             arpl [bx+di+0x70],sp
027b2f  653A20             cmp ah,[gs:bx+si]
027b32  43                 inc bx
027b33  61                 popa
027b34  6E                 outsb
027b35  63656C             arpl [di+0x6c],sp
027b38  206368             and [bp+di+0x68],ah
027b3b  61                 popa
027b3c  6E                 outsb
027b3d  67657300           gs jnc 0x7b41
027b41  FD                 std
027b42  0D1B00             or ax,0x1b
027b45  20FB               and bl,bh
027b47  00260028           add [0x2800],ah
027b4b  0000               add [bx+si],al
027b4d  0000               add [bx+si],al
027b4f  004572             add [di+0x72],al
027b52  61                 popa
027b53  7365               jnc 0x27bba
027b55  204861             and [bx+si+0x61],cl
027b58  6C                 insb
027b59  6C                 insb
027b5a  206F66             and [bx+0x66],ch
027b5d  204661             and [bp+0x61],al
027b60  6D                 insw
027b61  65003A             add [gs:bp+si],bh
027b64  000A               add [bp+si],cl
027b66  0A0A               or cl,[bp+si]
027b68  0A0A               or cl,[bp+si]
027b6a  0A0A               or cl,[bp+si]
027b6c  0A0A               or cl,[bp+si]
027b6e  0A00               or al,[bx+si]
027b70  54                 push sp
027b71  686572             push word 0x7265
027b74  65206172           and [gs:bx+di+0x72],ah
027b78  65206E6F           and [gs:bp+0x6f],ch
027b7c  206D6F             and [di+0x6f],ch
027b7f  7265               jc 0x27be6
027b81  20656E             and [di+0x6e],ah
027b84  7472               jz 0x27bf8
027b86  6965732069         imul sp,[di+0x73],word 0x6920
027b8b  6E                 outsb
027b8c  207468             and [si+0x68],dh
027b8f  650A4861           or cl,[gs:bx+si+0x61]
027b93  6C                 insb
027b94  6C                 insb
027b95  206F66             and [bx+0x66],ch
027b98  204661             and [bp+0x61],al
027b9b  6D                 insw
027b9c  652E0A00           or al,[cs:bx+si]
027ba0  0020               add [bx+si],ah
027ba2  0000               add [bx+si],al
027ba4  1B0D               sbb cx,[di]
027ba6  2000               and [bx+si],al
027ba8  0000               add [bx+si],al
027baa  0000               add [bx+si],al
027bac  0000               add [bx+si],al
027bae  0000               add [bx+si],al
027bb0  0000               add [bx+si],al
027bb2  0000               add [bx+si],al
027bb4  57                 push di
027bb5  000A               add [bp+si],cl
027bb7  50                 push ax
027bb8  7265               jc 0x27c1f
027bba  7373               jnc 0x27c2f
027bbc  205370             and [bp+di+0x70],dl
027bbf  61                 popa
027bc0  636520             arpl [di+0x20],sp
027bc3  42                 inc dx
027bc4  61                 popa
027bc5  7220               jc 0x27be7
027bc7  746F               jz 0x27c38
027bc9  20636F             and [bp+di+0x6f],ah
027bcc  6E                 outsb
027bcd  7469               jz 0x27c38
027bcf  6E                 outsb
027bd0  7565               jnz 0x27c37
027bd2  2E0A00             or al,[cs:bx+si]
027bd5  0000               add [bx+si],al
027bd7  0000               add [bx+si],al
027bd9  0001               add [bx+di],al
027bdb  0000               add [bx+si],al
027bdd  0000               add [bx+si],al
027bdf  0000               add [bx+si],al
027be1  0000               add [bx+si],al
027be3  0000               add [bx+si],al
027be5  00FF               add bh,bh
027be7  FF00               inc word [bx+si]
027be9  0000               add [bx+si],al
027beb  00FF               add bh,bh
027bed  FF00               inc word [bx+si]
027bef  0000               add [bx+si],al
027bf1  0001               add [bx+di],al
027bf3  002E4346           add [0x4643],ch
027bf7  47                 inc di
027bf8  000A               add [bp+si],cl
027bfa  2020               and [bx+si],ah
027bfc  2020               and [bx+si],ah
027bfe  54                 push sp
027bff  686520             push word 0x2065
027c02  7370               jnc 0x27c74
027c04  65636966           arpl [gs:bx+di+0x66],bp
027c08  6965642066         imul sp,[di+0x64],word 0x6620
027c0d  696C652069         imul bp,[si+0x65],word 0x6920
027c12  7320               jnc 0x27c34
027c14  6E                 outsb
027c15  6F                 outsw
027c16  7420               jz 0x27c38
027c18  696E204D45         imul bp,[bp+0x20],word 0x454d
027c1d  43                 inc bx
027c1e  43                 inc bx
027c1f  20636F             and [bp+di+0x6f],ah
027c22  6E                 outsb
027c23  6669677572617469   imul esp,[bx+0x75],dword 0x69746172
027c2b  6F                 outsw
027c2c  6E                 outsb
027c2d  20666F             and [bp+0x6f],ah
027c30  726D               jc 0x27c9f
027c32  61                 popa
027c33  742E               jz 0x27c63
027c35  000A               add [bp+si],cl
027c37  2020               and [bx+si],ah
027c39  2020               and [bx+si],ah
027c3b  4D                 dec bp
027c3c  45                 inc bp
027c3d  43                 inc bx
027c3e  43                 inc bx
027c3f  20636F             and [bp+di+0x6f],ah
027c42  6E                 outsb
027c43  6669677572617469   imul esp,[bx+0x75],dword 0x69746172
027c4b  6F                 outsw
027c4c  6E                 outsb
027c4d  206572             and [di+0x72],ah
027c50  726F               jc 0x27cc1
027c52  722E               jc 0x27c82
027c54  20436F             and [bp+di+0x6f],al
027c57  756C               jnz 0x27cc5
027c59  64206E6F           and [fs:bp+0x6f],ch
027c5d  7420               jz 0x27c7f
027c5f  6F                 outsw
027c60  7065               jo 0x27cc7
027c62  6E                 outsb
027c63  207468             and [si+0x68],dh
027c66  65207370           and [gs:bp+di+0x70],dh
027c6a  65636966           arpl [gs:bx+di+0x66],bp
027c6e  6965642066         imul sp,[di+0x64],word 0x6620
027c73  696C652E00         imul bp,[si+0x65],word 0x2e
027c78  43                 inc bx
027c79  6F                 outsw
027c7a  6E                 outsb
027c7b  6649               dec ecx
027c7d  6E                 outsb
027c7e  6974310063         imul si,[si+0x31],word 0x6300
027c83  6761               a32 popa
027c85  007667             add [bp+0x67],dh
027c88  61                 popa
027c89  006E6F             add [bp+0x6f],ch
027c8c  6D                 insw
027c8d  6F                 outsw
027c8e  7573               jnz 0x27d03
027c90  65002E006E         add [gs:0x6e00],ch
027c95  6D                 insw
027c96  2E636667           arpl [cs:bp+0x67],sp
027c9a  006E6D             add [bp+0x6d],ch
027c9d  2E636667           arpl [cs:bp+0x67],sp
027ca1  004D45             add [di+0x45],cl
027ca4  43                 inc bx
027ca5  43                 inc bx
027ca6  0000               add [bx+si],al
027ca8  0A0A               or cl,[bp+si]
027caa  44                 inc sp
027cab  6F                 outsw
027cac  20796F             and [bx+di+0x6f],bh
027caf  7520               jnz 0x27cd1
027cb1  7265               jc 0x27d18
027cb3  61                 popa
027cb4  6C                 insb
027cb5  6C                 insb
027cb6  7920               jns 0x27cd8
027cb8  7761               ja 0x27d1b
027cba  6E                 outsb
027cbb  7420               jz 0x27cdd
027cbd  746F               jz 0x27d2e
027cbf  207175             and [bx+di+0x75],dh
027cc2  69743F0A0A         imul si,[si+0x3f],word 0xa0a
027cc7  0A00               or al,[bx+si]
027cc9  006E00             add [bp+0x0],ch
027ccc  7300               jnc 0x27cce
027cce  6E                 outsb
027ccf  00A50000           add [di+0x0],ah
027cd3  0000               add [bx+si],al
027cd5  005468             add [si+0x68],dl
027cd8  6520556E           and [gs:di+0x6e],dl
027cdc  6B6E6F77           imul bp,[bp+0x6f],byte +0x77
027ce0  6E                 outsb
027ce1  204D75             and [di+0x75],cl
027ce4  6E                 outsb
027ce5  636865             arpl [bx+si+0x65],bp
027ce8  7200               jc 0x27cea
027cea  69007300           imul ax,[bx+si],word 0x73
027cee  6900A500           imul ax,[bx+si],word 0xa5
027cf2  0000               add [bx+si],al
027cf4  0000               add [bx+si],al
027cf6  0A436F             or al,[bp+di+0x6f]
027cf9  6E                 outsb
027cfa  677261             jc 0x27d5e
027cfd  7475               jz 0x27d74
027cff  6C                 insb
027d00  61                 popa
027d01  7469               jz 0x27d6c
027d03  6F                 outsw
027d04  6E                 outsb
027d05  7321               jnc 0x27d28
027d07  0A00               or al,[bx+si]
027d09  0000               add [bx+si],al
027d0b  0000               add [bx+si],al
027d0d  0000               add [bx+si],al
027d0f  0000               add [bx+si],al
027d11  0000               add [bx+si],al
027d13  0000               add [bx+si],al
027d15  0000               add [bx+si],al
027d17  0000               add [bx+si],al
027d19  0000               add [bx+si],al
027d1b  0000               add [bx+si],al
027d1d  0000               add [bx+si],al
027d1f  0000               add [bx+si],al
027d21  0000               add [bx+si],al
027d23  0000               add [bx+si],al
027d25  0000               add [bx+si],al
027d27  0000               add [bx+si],al
027d29  0000               add [bx+si],al
027d2b  0000               add [bx+si],al
027d2d  0000               add [bx+si],al
027d2f  0000               add [bx+si],al
027d31  0000               add [bx+si],al
027d33  0000               add [bx+si],al
027d35  0000               add [bx+si],al
027d37  0000               add [bx+si],al
027d39  0000               add [bx+si],al
027d3b  0000               add [bx+si],al
027d3d  0000               add [bx+si],al
027d3f  0000               add [bx+si],al
027d41  0000               add [bx+si],al
027d43  0000               add [bx+si],al
027d45  0000               add [bx+si],al
027d47  0000               add [bx+si],al
027d49  0000               add [bx+si],al
027d4b  0000               add [bx+si],al
027d4d  0000               add [bx+si],al
027d4f  0000               add [bx+si],al
027d51  0000               add [bx+si],al
027d53  0000               add [bx+si],al
027d55  0000               add [bx+si],al
027d57  0000               add [bx+si],al
027d59  0000               add [bx+si],al
027d5b  0000               add [bx+si],al
027d5d  0000               add [bx+si],al
027d5f  0000               add [bx+si],al
027d61  0000               add [bx+si],al
027d63  0000               add [bx+si],al
027d65  0000               add [bx+si],al
027d67  0000               add [bx+si],al
027d69  0000               add [bx+si],al
027d6b  0000               add [bx+si],al
027d6d  0000               add [bx+si],al
027d6f  0000               add [bx+si],al
027d71  0000               add [bx+si],al
027d73  0000               add [bx+si],al
027d75  00DE               add dh,bl
027d77  0A34               or dh,[si]
027d79  27                 daa
027d7a  DF0A               fisttp word [bp+si]
027d7c  3427               xor al,0x27
027d7e  120B               adc cl,[bp+di]
027d80  3427               xor al,0x27
027d82  48                 dec ax
027d83  0B34               or si,[si]
027d85  27                 daa
027d86  0020               add [bx+si],ah
027d88  2D7E00             sub ax,0x7e
027d8b  0000               add [bx+si],al
027d8d  0000               add [bx+si],al
027d8f  0019               add [bx+di],bl
027d91  0000               add [bx+si],al
027d93  00460A             add [bp+0xa],al
027d96  3427               xor al,0x27
027d98  47                 inc di
027d99  0A34               or dh,[si]
027d9b  27                 daa
027d9c  0000               add [bx+si],al
027d9e  0000               add [bx+si],al
027da0  FF00               inc word [bx+si]
027da2  0A0A               or cl,[bp+si]
027da4  0A0A               or cl,[bp+si]
027da6  0A0A               or cl,[bp+si]
027da8  54                 push sp
027da9  7970               jns 0x27e1b
027dab  6520796F           and [gs:bx+di+0x6f],bh
027daf  7572               jnz 0x27e23
027db1  206E61             and [bp+0x61],ch
027db4  6D                 insw
027db5  652C20             gs sub al,0x20
027db8  61                 popa
027db9  6E                 outsb
027dba  64207072           and [fs:bx+si+0x72],dh
027dbe  657373             gs jnc 0x7e34
027dc1  20456E             and [di+0x6e],al
027dc4  7465               jz 0x27e2b
027dc6  722E               jc 0x27df6
027dc8  0A00               or al,[bx+si]
027dca  44                 inc sp
027dcb  6F                 outsw
027dcc  20796F             and [bx+di+0x6f],bh
027dcf  7520               jnz 0x27df1
027dd1  7761               ja 0x27e34
027dd3  6E                 outsb
027dd4  7420               jz 0x27df6
027dd6  746F               jz 0x27e47
027dd8  20706C             and [bx+si+0x6c],dh
027ddb  61                 popa
027ddc  7920               jns 0x27dfe
027dde  004D75             add [di+0x75],cl
027de1  6C                 insb
027de2  7469               jz 0x27e4d
027de4  706C               jo 0x27e52
027de6  657300             gs jnc 0x7de9
027de9  46                 inc si
027dea  61                 popa
027deb  63746F             arpl [si+0x6f],si
027dee  7273               jc 0x27e63
027df0  005072             add [bx+si+0x72],dl
027df3  696D657300         imul bp,[di+0x65],word 0x73
027df8  45                 inc bp
027df9  7175               jno 0x27e70
027dfb  61                 popa
027dfc  6C                 insb
027dfd  6974790049         imul si,[si+0x79],word 0x4900
027e02  6E                 outsb
027e03  657175             gs jno 0x7e7b
027e06  61                 popa
027e07  6C                 insb
027e08  6974790043         imul si,[si+0x79],word 0x4300
027e0d  68616C             push word 0x6c61
027e10  6C                 insb
027e11  656E               gs outsb
027e13  67650020           add [gs:eax],ah
027e17  61                 popa
027e18  6761               a32 popa
027e1a  696E3F0000         imul bp,[bp+0x3f],word 0x0
027e1f  59                 pop cx
027e20  6F                 outsw
027e21  7520               jnz 0x27e43
027e23  6D                 insw
027e24  61                 popa
027e25  6465206974         and [gs:bx+di+0x74],ch
027e2a  20696E             and [bx+di+0x6e],ch
027e2d  746F               jz 0x27e9e
027e2f  207468             and [si+0x68],dh
027e32  650A4E75           or cl,[gs:bp+0x75]
027e36  6D                 insw
027e37  626572             bound sp,[di+0x72]
027e3a  204D75             and [di+0x75],cl
027e3d  6E                 outsb
027e3e  636865             arpl [bx+si+0x65],bp
027e41  7273               jc 0x27eb6
027e43  204861             and [bx+si+0x61],cl
027e46  6C                 insb
027e47  6C                 insb
027e48  206F66             and [bx+0x66],ch
027e4b  204661             and [bp+0x61],al
027e4e  6D                 insw
027e4f  652100             and [gs:bx+si],ax
027e52  59                 pop cx
027e53  6F                 outsw
027e54  7520               jnz 0x27e76
027e56  686176             push word 0x7661
027e59  65207468           and [gs:si+0x68],dh
027e5d  65204E75           and [gs:bp+0x75],cl
027e61  6D                 insw
027e62  626572             bound sp,[di+0x72]
027e65  204D75             and [di+0x75],cl
027e68  6E                 outsb
027e69  636865             arpl [bx+si+0x65],bp
027e6c  7273               jc 0x27ee1
027e6e  0A4861             or cl,[bx+si+0x61]
027e71  6C                 insb
027e72  6C                 insb
027e73  206F66             and [bx+0x66],ch
027e76  204661             and [bp+0x61],al
027e79  6D                 insw
027e7a  65206265           and [gs:bp+si+0x65],ah
027e7e  7374               jnc 0x27ef4
027e80  207363             and [bp+di+0x63],dh
027e83  6F                 outsw
027e84  7265               jc 0x27eeb
027e86  2100               and [bx+si],ax
027e88  41                 inc cx
027e89  204E75             and [bp+0x75],cl
027e8c  6D                 insw
027e8d  626572             bound sp,[di+0x72]
027e90  204D75             and [di+0x75],cl
027e93  6E                 outsb
027e94  636865             arpl [bx+si+0x65],bp
027e97  7273               jc 0x27f0c
027e99  204861             and [bx+si+0x61],cl
027e9c  6C                 insb
027e9d  6C                 insb
027e9e  206F66             and [bx+0x66],ch
027ea1  204661             and [bp+0x61],al
027ea4  6D                 insw
027ea5  650A7065           or dh,[gs:bx+si+0x65]
027ea9  7266               jc 0x27f11
027eab  65637420           arpl [gs:si+0x20],si
027eaf  7363               jnc 0x27f14
027eb1  6F                 outsw
027eb2  7265               jc 0x27f19
027eb4  2121               and [bx+di],sp
027eb6  2100               and [bx+si],ax
027eb8  6C                 insb
027eb9  6F                 outsw
027eba  676F               a32 outsw
027ebc  2E3030             xor [cs:bx+si],dh
027ebf  3400               xor al,0x0
027ec1  6C                 insb
027ec2  6F                 outsw
027ec3  676F               a32 outsw
027ec5  2E3235             xor dh,[cs:di]
027ec8  36004001           add [ss:bx+si+0x1],al
027ecc  2800               sub [bx+si],al
027ece  0000               add [bx+si],al
027ed0  0000               add [bx+si],al
027ed2  2000               and [bx+si],al
027ed4  0000               add [bx+si],al
027ed6  43                 inc bx
027ed7  47                 inc di
027ed8  41                 inc cx
027ed9  2E42               cs inc dx
027edb  47                 inc di
027edc  49                 dec cx
027edd  00556E             add [di+0x6e],dl
027ee0  61                 popa
027ee1  626C65             bound bp,[si+0x65]
027ee4  20746F             and [si+0x6f],dh
027ee7  206669             and [bp+0x69],ah
027eea  6E                 outsb
027eeb  64206E65           and [fs:bp+0x65],ch
027eef  636573             arpl [di+0x73],sp
027ef2  7361               jnc 0x27f55
027ef4  7279               jc 0x27f6f
027ef6  206669             and [bp+0x69],ah
027ef9  6C                 insb
027efa  65732E             gs jnc 0x7f2b
027efd  0A00               or al,[bx+si]
027eff  50                 push ax
027f00  6C                 insb
027f01  6561               gs popa
027f03  7365               jnc 0x27f6a
027f05  207374             and [bp+di+0x74],dh
027f08  61                 popa
027f09  7274               jc 0x27f7f
027f0b  207468             and [si+0x68],dh
027f0e  65207072           and [gs:bx+si+0x72],dh
027f12  6F                 outsw
027f13  677261             jc 0x27f77
027f16  6D                 insw
027f17  206672             and [bp+0x72],ah
027f1a  6F                 outsw
027f1b  6D                 insw
027f1c  207468             and [si+0x68],dh
027f1f  650A00             or al,[gs:bx+si]
027f22  4E                 dec si
027f23  756D               jnz 0x27f92
027f25  626572             bound sp,[di+0x72]
027f28  204D75             and [di+0x75],cl
027f2b  6E                 outsb
027f2c  636865             arpl [bx+si+0x65],bp
027f2f  7273               jc 0x27fa4
027f31  206469             and [si+0x69],ah
027f34  7265               jc 0x27f9b
027f36  63746F             arpl [si+0x6f],si
027f39  7279               jc 0x27fb4
027f3b  2E0A0A             or cl,[cs:bp+si]
027f3e  004772             add [bx+0x72],al
027f41  61                 popa
027f42  664F               dec edi
027f44  7065               jo 0x27fab
027f46  6E                 outsb
027f47  0000               add [bx+si],al
027f49  45                 inc bp
027f4a  7272               jc 0x27fbe
027f4c  6F                 outsw
027f4d  7220               jc 0x27f6f
027f4f  6C                 insb
027f50  6F                 outsw
027f51  61                 popa
027f52  64696E672070       imul bp,[fs:bp+0x67],word 0x7020
027f58  7269               jc 0x27fc3
027f5a  6D                 insw
027f5b  657300             gs jnc 0x7f5e
027f5e  7265               jc 0x27fc5
027f60  736F               jnc 0x27fd1
027f62  7572               jnz 0x27fd6
027f64  63652E             arpl [di+0x2e],sp
027f67  0000               add [bx+si],al
027f69  43                 inc bx
027f6a  61                 popa
027f6b  6E                 outsb
027f6c  6E                 outsb
027f6d  6F                 outsw
027f6e  7420               jz 0x27f90
027f70  7275               jc 0x27fe7
027f72  6E                 outsb
027f73  207072             and [bx+si+0x72],dh
027f76  6F                 outsw
027f77  677261             jc 0x27fdb
027f7a  6D                 insw
027f7b  2E0A4E6F           or cl,[cs:bp+0x6f]
027f7f  206772             and [bx+0x72],ah
027f82  61                 popa
027f83  7068               jo 0x27fed
027f85  6963732068         imul sp,[bp+di+0x73],word 0x6820
027f8a  61                 popa
027f8b  7264               jc 0x27ff1
027f8d  7761               ja 0x27ff0
027f8f  7265               jc 0x27ff6
027f91  206465             and [si+0x65],ah
027f94  7465               jz 0x27ffb
027f96  637465             arpl [si+0x65],si
027f99  642E0A00           or al,[cs:bx+si]
027f9d  56                 push si
027f9e  47                 inc di
027f9f  41                 inc cx
027fa0  3235               xor dh,[di]
027fa2  360000             add [ss:bx+si],al
027fa5  55                 push bp
027fa6  6E                 outsb
027fa7  61                 popa
027fa8  626C65             bound bp,[si+0x65]
027fab  20746F             and [si+0x6f],dh
027fae  206669             and [bp+0x69],ah
027fb1  6E                 outsb
027fb2  64206E65           and [fs:bp+0x65],ch
027fb6  636573             arpl [di+0x73],sp
027fb9  7361               jnc 0x2801c
027fbb  7279               jc 0x28036
027fbd  206669             and [bp+0x69],ah
027fc0  6C                 insb
027fc1  65732E             gs jnc 0x7ff2
027fc4  0A00               or al,[bx+si]
027fc6  50                 push ax
027fc7  6C                 insb
027fc8  6561               gs popa
027fca  7365               jnc 0x28031
027fcc  207374             and [bp+di+0x74],dh
027fcf  61                 popa
027fd0  7274               jc 0x28046
027fd2  207468             and [si+0x68],dh
027fd5  65207072           and [gs:bx+si+0x72],dh
027fd9  6F                 outsw
027fda  677261             jc 0x2803e
027fdd  6D                 insw
027fde  206672             and [bp+0x72],ah
027fe1  6F                 outsw
027fe2  6D                 insw
027fe3  207468             and [si+0x68],dh
027fe6  650A00             or al,[gs:bx+si]
027fe9  4E                 dec si
027fea  756D               jnz 0x28059
027fec  626572             bound sp,[di+0x72]
027fef  204D75             and [di+0x75],cl
027ff2  6E                 outsb
027ff3  636865             arpl [bx+si+0x65],bp
027ff6  7273               jc 0x2806b
027ff8  206469             and [si+0x69],ah
027ffb  7265               jc 0x28062
027ffd  63746F             arpl [si+0x6f],si
028000  7279               jc 0x2807b
028002  2E0A0A             or cl,[cs:bp+si]
028005  005665             add [bp+0x65],dl
028008  7273               jc 0x2807d
02800a  696F6E2000         imul bp,[bx+0x6e],word 0x20
02800f  2E004E65           add [cs:bp+0x65],cl
028013  7477               jz 0x2808c
028015  6F                 outsw
028016  726B               jc 0x28083
028018  207665             and [bp+0x65],dh
02801b  7273               jc 0x28090
02801d  696F6E2069         imul bp,[bx+0x6e],word 0x6920
028022  7320               jnc 0x28044
028024  6C                 insb
028025  6963656E73         imul sp,[bp+di+0x65],word 0x736e
02802a  656420746F         and [fs:si+0x6f],dh
02802f  3A00               cmp al,[bx+si]
028031  54                 push sp
028032  686973             push word 0x7369
028035  207072             and [bx+si+0x72],dh
028038  6F                 outsw
028039  647563             fs jnz 0x809f
02803c  7420               jz 0x2805e
02803e  6973206C69         imul si,[bp+di+0x20],word 0x696c
028043  63656E             arpl [di+0x6e],sp
028046  7365               jnc 0x280ad
028048  6420746F           and [fs:si+0x6f],dh
02804c  3A00               cmp al,[bx+si]
02804e  17                 pop ss
02804f  0400               add al,0x0
028051  006E6D             add [bp+0x6d],ch
028054  2E7265             cs jc 0x80bc
028057  7300               jnc 0x28059
028059  6E                 outsb
02805a  6D                 insw
02805b  636761             arpl [bx+0x61],sp
02805e  2E7265             cs jc 0x80c6
028061  7300               jnc 0x28063
028063  6E                 outsb
028064  636761             arpl [bx+0x61],sp
028067  2E7265             cs jc 0x80cf
02806a  7300               jnc 0x2806c
02806c  002D               add [di],ch
02806e  2D6D6F             sub ax,0x6f6d
028071  7265               jc 0x280d8
028073  2D2D00             sub ax,0x2d
028076  FF                 db 0xff
028077  FF                 db 0xff
028078  FF                 db 0xff
028079  FF                 db 0xff
02807a  FF                 db 0xff
02807b  FF                 db 0xff
02807c  FF                 db 0xff
02807d  FF5000             call [bx+si+0x0]
028080  50                 push ax
028081  0000               add [bx+si],al
028083  0000               add [bx+si],al
028085  00FF               add bh,bh
028087  00D8               add al,bl
028089  0D3427             or ax,0x2734
02808c  D9                 db 0xd9
02808d  0D3427             or ax,0x2734
028090  F00D3427           lock or ax,0x2734
028094  FF0D               dec word [di]
028096  3427               xor al,0x27
028098  0D0E34             or ax,0x340e
02809b  27                 daa
02809c  17                 pop ss
02809d  0E                 push cs
02809e  3427               xor al,0x27
0280a0  1E                 push ds
0280a1  0E                 push cs
0280a2  3427               xor al,0x27
0280a4  0000               add [bx+si],al
0280a6  0000               add [bx+si],al
0280a8  0000               add [bx+si],al
0280aa  0000               add [bx+si],al
0280ac  0000               add [bx+si],al
0280ae  0000               add [bx+si],al
0280b0  0000               add [bx+si],al
0280b2  0000               add [bx+si],al
0280b4  0000               add [bx+si],al
0280b6  0000               add [bx+si],al
0280b8  0000               add [bx+si],al
0280ba  0000               add [bx+si],al
0280bc  0000               add [bx+si],al
0280be  0000               add [bx+si],al
0280c0  0000               add [bx+si],al
0280c2  0000               add [bx+si],al
0280c4  0000               add [bx+si],al
0280c6  0000               add [bx+si],al
0280c8  0000               add [bx+si],al
0280ca  0000               add [bx+si],al
0280cc  0000               add [bx+si],al
0280ce  0000               add [bx+si],al
0280d0  0000               add [bx+si],al
0280d2  0000               add [bx+si],al
0280d4  0000               add [bx+si],al
0280d6  0000               add [bx+si],al
0280d8  0000               add [bx+si],al
0280da  0000               add [bx+si],al
0280dc  0000               add [bx+si],al
0280de  0000               add [bx+si],al
0280e0  0000               add [bx+si],al
0280e2  0000               add [bx+si],al
0280e4  0000               add [bx+si],al
0280e6  0000               add [bx+si],al
0280e8  5B                 pop bx
0280e9  0031               add [bx+di],dh
0280eb  0000               add [bx+si],al
0280ed  0000               add [bx+si],al
0280ef  005573             add [di+0x73],dl
0280f2  65204172           and [gs:bx+di+0x72],al
0280f6  726F               jc 0x28167
0280f8  7773               ja 0x2816d
0280fa  20746F             and [si+0x6f],dh
0280fd  206D6F             and [di+0x6f],ch
028100  7665               jna 0x28167
028102  2C20               sub al,0x20
028104  7468               jz 0x2816e
028106  656E               gs outsb
028108  207072             and [bx+si+0x72],dh
02810b  657373             gs jnc 0x8181
02810e  20456E             and [di+0x6e],al
028111  7465               jz 0x28178
028113  722E               jc 0x28143
028115  0000               add [bx+si],al
028117  0000               add [bx+si],al
028119  20506C             and [bx+si+0x6c],dl
02811c  61                 popa
02811d  7920               jns 0x2813f
02811f  4E                 dec si
028120  756D               jnz 0x2818f
028122  626572             bound sp,[di+0x72]
028125  204D75             and [di+0x75],cl
028128  6E                 outsb
028129  636865             arpl [bx+si+0x65],bp
02812c  7273               jc 0x281a1
02812e  2000               and [bx+si],al
028130  204861             and [bx+si+0x61],cl
028133  6C                 insb
028134  6C                 insb
028135  206F66             and [bx+0x66],ch
028138  204661             and [bp+0x61],al
02813b  6D                 insw
02813c  652000             and [gs:bx+si],al
02813f  20496E             and [bx+di+0x6e],cl
028142  666F               outsd
028144  726D               jc 0x281b3
028146  61                 popa
028147  7469               jz 0x281b2
028149  6F                 outsw
02814a  6E                 outsb
02814b  2000               and [bx+si],al
02814d  204F70             and [bx+0x70],cl
028150  7469               jz 0x281bb
028152  6F                 outsw
028153  6E                 outsb
028154  7320               jnc 0x28176
028156  0020               add [bx+si],ah
028158  51                 push cx
028159  7569               jnz 0x281c4
02815b  7420               jz 0x2817d
02815d  0000               add [bx+si],al
02815f  0000               add [bx+si],al
028161  0000               add [bx+si],al
028163  0000               add [bx+si],al
028165  0000               add [bx+si],al
028167  0000               add [bx+si],al
028169  0000               add [bx+si],al
02816b  0000               add [bx+si],al
02816d  0000               add [bx+si],al
02816f  0000               add [bx+si],al
028171  0000               add [bx+si],al
028173  0000               add [bx+si],al
028175  0000               add [bx+si],al
028177  0000               add [bx+si],al
028179  0000               add [bx+si],al
02817b  0000               add [bx+si],al
02817d  0000               add [bx+si],al
02817f  0000               add [bx+si],al
028181  0000               add [bx+si],al
028183  0000               add [bx+si],al
028185  0000               add [bx+si],al
028187  0000               add [bx+si],al
028189  0000               add [bx+si],al
02818b  0000               add [bx+si],al
02818d  0000               add [bx+si],al
02818f  0000               add [bx+si],al
028191  0000               add [bx+si],al
028193  0000               add [bx+si],al
028195  0000               add [bx+si],al
028197  0000               add [bx+si],al
028199  0000               add [bx+si],al
02819b  0000               add [bx+si],al
02819d  0000               add [bx+si],al
02819f  0000               add [bx+si],al
0281a1  0000               add [bx+si],al
0281a3  0000               add [bx+si],al
0281a5  0000               add [bx+si],al
0281a7  0000               add [bx+si],al
0281a9  0000               add [bx+si],al
0281ab  0000               add [bx+si],al
0281ad  0000               add [bx+si],al
0281af  0000               add [bx+si],al
0281b1  0000               add [bx+si],al
0281b3  0000               add [bx+si],al
0281b5  0000               add [bx+si],al
0281b7  0000               add [bx+si],al
0281b9  0000               add [bx+si],al
0281bb  0000               add [bx+si],al
0281bd  0000               add [bx+si],al
0281bf  0000               add [bx+si],al
0281c1  0000               add [bx+si],al
0281c3  0000               add [bx+si],al
0281c5  0000               add [bx+si],al
0281c7  0000               add [bx+si],al
0281c9  0000               add [bx+si],al
0281cb  0000               add [bx+si],al
0281cd  0000               add [bx+si],al
0281cf  0000               add [bx+si],al
0281d1  0000               add [bx+si],al
0281d3  0000               add [bx+si],al
0281d5  0000               add [bx+si],al
0281d7  0000               add [bx+si],al
0281d9  0000               add [bx+si],al
0281db  0000               add [bx+si],al
0281dd  0000               add [bx+si],al
0281df  0000               add [bx+si],al
0281e1  0000               add [bx+si],al
0281e3  0000               add [bx+si],al
0281e5  0000               add [bx+si],al
0281e7  0000               add [bx+si],al
0281e9  0000               add [bx+si],al
0281eb  0000               add [bx+si],al
0281ed  0000               add [bx+si],al
0281ef  0000               add [bx+si],al
0281f1  0000               add [bx+si],al
0281f3  0000               add [bx+si],al
0281f5  0000               add [bx+si],al
0281f7  0000               add [bx+si],al
0281f9  0000               add [bx+si],al
0281fb  0000               add [bx+si],al
0281fd  0000               add [bx+si],al
0281ff  0000               add [bx+si],al
028201  0000               add [bx+si],al
028203  0000               add [bx+si],al
028205  0000               add [bx+si],al
028207  0000               add [bx+si],al
028209  0000               add [bx+si],al
02820b  0000               add [bx+si],al
02820d  0000               add [bx+si],al
02820f  0000               add [bx+si],al
028211  0000               add [bx+si],al
028213  0000               add [bx+si],al
028215  0000               add [bx+si],al
028217  0000               add [bx+si],al
028219  0000               add [bx+si],al
02821b  0000               add [bx+si],al
02821d  0000               add [bx+si],al
02821f  0000               add [bx+si],al
028221  0000               add [bx+si],al
028223  0000               add [bx+si],al
028225  0000               add [bx+si],al
028227  0000               add [bx+si],al
028229  0000               add [bx+si],al
02822b  0000               add [bx+si],al
02822d  0000               add [bx+si],al
02822f  0000               add [bx+si],al
028231  0000               add [bx+si],al
028233  0000               add [bx+si],al
028235  0000               add [bx+si],al
028237  0000               add [bx+si],al
028239  0000               add [bx+si],al
02823b  0000               add [bx+si],al
02823d  0000               add [bx+si],al
02823f  0000               add [bx+si],al
028241  0000               add [bx+si],al
028243  0000               add [bx+si],al
028245  0000               add [bx+si],al
028247  0000               add [bx+si],al
028249  0000               add [bx+si],al
02824b  0000               add [bx+si],al
02824d  0000               add [bx+si],al
02824f  0000               add [bx+si],al
028251  0000               add [bx+si],al
028253  0000               add [bx+si],al
028255  0000               add [bx+si],al
028257  0000               add [bx+si],al
028259  0000               add [bx+si],al
02825b  0000               add [bx+si],al
02825d  0000               add [bx+si],al
02825f  0000               add [bx+si],al
028261  0000               add [bx+si],al
028263  0000               add [bx+si],al
028265  0000               add [bx+si],al
028267  0000               add [bx+si],al
028269  005573             add [di+0x73],dl
02826c  65204172           and [gs:bx+di+0x72],al
028270  726F               jc 0x282e1
028272  7773               ja 0x282e7
028274  20746F             and [si+0x6f],dh
028277  206D6F             and [di+0x6f],ch
02827a  7665               jna 0x282e1
02827c  2C20               sub al,0x20
02827e  7468               jz 0x282e8
028280  656E               gs outsb
028282  207072             and [bx+si+0x72],dh
028285  657373             gs jnc 0x82fb
028288  20456E             and [di+0x6e],al
02828b  7465               jz 0x282f2
02828d  722E               jc 0x282bd
02828f  0A4573             or al,[di+0x73]
028292  636170             arpl [bx+di+0x70],sp
028295  653A20             cmp ah,[gs:bx+si]
028298  004368             add [bp+di+0x68],al
02829b  6F                 outsw
02829c  6F                 outsw
02829d  7365               jnc 0x28304
02829f  20616E             and [bx+di+0x6e],ah
0282a2  206F70             and [bx+0x70],ch
0282a5  7469               jz 0x28310
0282a7  6F                 outsw
0282a8  6E                 outsb
0282a9  3A00               cmp al,[bx+si]
0282ab  4F                 dec di
0282ac  7074               jo 0x28322
0282ae  696F6E7300         imul bp,[bx+0x6e],word 0x73
0282b3  0021               add [bx+di],ah
0282b5  2D7E00             sub ax,0x7e
0282b8  202D               and [di],ch
0282ba  7E00               jng 0x282bc
0282bc  0000               add [bx+si],al
0282be  0A00               or al,[bx+si]
0282c0  0A00               or al,[bx+si]
0282c2  0000               add [bx+si],al
0282c4  730F               jnc 0x282d5
0282c6  3427               xor al,0x27
0282c8  740F               jz 0x282d9
0282ca  3427               xor al,0x27
0282cc  200E3427           and [0x2734],cl
0282d0  FF00               inc word [bx+si]
0282d2  0000               add [bx+si],al
0282d4  0A00               or al,[bx+si]
0282d6  0A00               or al,[bx+si]
0282d8  0000               add [bx+si],al
0282da  730F               jnc 0x282eb
0282dc  3427               xor al,0x27
0282de  740F               jz 0x282ef
0282e0  3427               xor al,0x27
0282e2  0000               add [bx+si],al
0282e4  0000               add [bx+si],al
0282e6  2A00               sub al,[bx+si]
0282e8  0000               add [bx+si],al
0282ea  0A00               or al,[bx+si]
0282ec  3200               xor al,[bx+si]
0282ee  0000               add [bx+si],al
0282f0  730F               jnc 0x28301
0282f2  3427               xor al,0x27
0282f4  780F               js 0x28305
0282f6  3427               xor al,0x27
0282f8  2B0E3427           sub cx,[0x2734]
0282fc  FF00               inc word [bx+si]
0282fe  54                 push sp
0282ff  7970               jns 0x28371
028301  6520656E           and [gs:di+0x6e],ah
028305  7472               jz 0x28379
028307  792C               jns 0x28335
028309  207468             and [si+0x68],dh
02830c  656E               gs outsb
02830e  207072             and [bx+si+0x72],dh
028311  657373             gs jnc 0x8387
028314  20456E             and [di+0x6e],al
028317  7465               jz 0x2837e
028319  722E               jc 0x28349
02831b  0A4573             or al,[di+0x73]
02831e  636170             arpl [bx+di+0x70],sp
028321  653A20             cmp ah,[gs:bx+si]
028324  4F                 dec di
028325  7074               jo 0x2839b
028327  696F6E7320         imul bp,[bx+0x6e],word 0x2073
02832c  4D                 dec bp
02832d  656E               gs outsb
02832f  750A               jnz 0x2833b
028331  000A               add [bp+si],cl
028333  54                 push sp
028334  686174             push word 0x7461
028337  207061             and [bx+si+0x61],dh
02833a  7373               jnc 0x283af
02833c  776F               ja 0x283ad
02833e  7264               jc 0x283a4
028340  206973             and [bx+di+0x73],ch
028343  206E6F             and [bp+0x6f],ch
028346  7420               jz 0x28368
028348  636F72             arpl [bx+0x72],bp
02834b  7265               jc 0x283b2
02834d  63742E             arpl [si+0x2e],si
028350  0A0A               or cl,[bp+si]
028352  50                 push ax
028353  6C                 insb
028354  6561               gs popa
028356  7365               jnc 0x283bd
028358  207472             and [si+0x72],dh
02835b  7920               jns 0x2837d
02835d  61                 popa
02835e  6761               a32 popa
028360  696E2E0A0A         imul bp,[bp+0x2e],word 0xa0a
028365  00456E             add [di+0x6e],al
028368  7465               jz 0x283cf
02836a  7220               jc 0x2838c
02836c  7468               jz 0x283d6
02836e  65207061           and [gs:bx+si+0x61],dh
028372  7373               jnc 0x283e7
028374  776F               ja 0x283e5
028376  7264               jc 0x283dc
028378  3A00               cmp al,[bx+si]
02837a  54                 push sp
02837b  7970               jns 0x283ed
02837d  6520656E           and [gs:di+0x6e],ah
028381  7472               jz 0x283f5
028383  792C               jns 0x283b1
028385  207468             and [si+0x68],dh
028388  656E               gs outsb
02838a  207072             and [bx+si+0x72],dh
02838d  657373             gs jnc 0x8403
028390  20456E             and [di+0x6e],al
028393  7465               jz 0x283fa
028395  722E               jc 0x283c5
028397  0A4573             or al,[di+0x73]
02839a  636170             arpl [bx+di+0x70],sp
02839d  653A20             cmp ah,[gs:bx+si]
0283a0  4D                 dec bp
0283a1  61                 popa
0283a2  696E204D65         imul bp,[bp+0x20],word 0x654d
0283a7  6E                 outsb
0283a8  7500               jnz 0x283aa
0283aa  0000               add [bx+si],al
0283ac  C510               lds dx,[bx+si]
0283ae  3427               xor al,0x27
0283b0  C6                 db 0xc6
0283b1  1034               adc [si],dh
0283b3  27                 daa
0283b4  DD10               fst qword [bx+si]
0283b6  3427               xor al,0x27
0283b8  EB10               jmp short 0x83ca
0283ba  3427               xor al,0x27
0283bc  0011               add [bx+di],dl
0283be  3427               xor al,0x27
0283c0  0F1134             movups oword [si],xmm6
0283c3  27                 daa
0283c4  2311               and dx,[bx+di]
0283c6  3427               xor al,0x27
0283c8  3811               cmp [bx+di],dl
0283ca  3427               xor al,0x27
0283cc  48                 dec ax
0283cd  0032               add [bp+si],dh
0283cf  0000               add [bx+si],al
0283d1  0000               add [bx+si],al
0283d3  005365             add [bp+di+0x65],dl
0283d6  7420               jz 0x283f8
0283d8  50                 push ax
0283d9  61                 popa
0283da  7373               jnc 0x2844f
0283dc  776F               ja 0x2844d
0283de  7264               jc 0x28444
0283e0  00456E             add [di+0x6e],al
0283e3  7465               jz 0x2844a
0283e5  7220               jc 0x28407
0283e7  61                 popa
0283e8  206E65             and [bp+0x65],ch
0283eb  7720               ja 0x2840d
0283ed  7061               jo 0x28450
0283ef  7373               jnc 0x28464
0283f1  776F               ja 0x28462
0283f3  7264               jc 0x28459
0283f5  3A00               cmp al,[bx+si]
0283f7  45                 inc bp
0283f8  6E                 outsb
0283f9  7465               jz 0x28460
0283fb  7220               jc 0x2841d
0283fd  61                 popa
0283fe  206869             and [bx+si+0x69],ch
028401  6E                 outsb
028402  743A               jz 0x2843e
028404  0000               add [bx+si],al
028406  205365             and [bp+di+0x65],dl
028409  7420               jz 0x2842b
02840b  44                 inc sp
02840c  6966666963         imul sp,[bp+0x66],word 0x6369
028411  756C               jnz 0x2847f
028413  7479               jz 0x2848e
028415  204C65             and [si+0x65],cl
028418  7665               jna 0x2847f
02841a  6C                 insb
02841b  2000               and [bx+si],al
02841d  205365             and [bp+di+0x65],dl
028420  7420               jz 0x28442
028422  43                 inc bx
028423  6F                 outsw
028424  6E                 outsb
028425  7465               jz 0x2848c
028427  6E                 outsb
028428  7420               jz 0x2844a
02842a  0020               add [bx+si],ah
02842c  45                 inc bp
02842d  7261               jc 0x28490
02842f  7365               jnc 0x28496
028431  204861             and [bx+si+0x61],cl
028434  6C                 insb
028435  6C                 insb
028436  206F66             and [bx+0x66],ch
028439  204661             and [bp+0x61],al
02843c  6D                 insw
02843d  652000             and [gs:bx+si],al
028440  205365             and [bp+di+0x65],dl
028443  7420               jz 0x28465
028445  50                 push ax
028446  61                 popa
028447  7373               jnc 0x284bc
028449  776F               ja 0x284ba
02844b  7264               jc 0x284b1
02844d  2000               and [bx+si],al
02844f  205475             and [si+0x75],dl
028452  726E               jc 0x284c2
028454  204A6F             and [bp+si+0x6f],cl
028457  7973               jns 0x284cc
028459  7469               jz 0x284c4
02845b  636B20             arpl [bp+di+0x20],bp
02845e  4F                 dec di
02845f  4E                 dec si
028460  2020               and [bx+si],ah
028462  0020               add [bx+si],ah
028464  43                 inc bx
028465  61                 popa
028466  6C                 insb
028467  6962726174         imul sp,[bp+si+0x72],word 0x7461
02846c  65204A6F           and [gs:bp+si+0x6f],cl
028470  7973               jns 0x284e5
028472  7469               jz 0x284dd
028474  636B20             arpl [bp+di+0x20],bp
028477  0000               add [bx+si],al
028479  4D                 dec bp
02847a  61                 popa
02847b  696E204D65         imul bp,[bp+0x20],word 0x654d
028480  6E                 outsb
028481  750A               jnz 0x2848d
028483  004646             add [bp+0x46],al
028486  2000               and [bx+si],al
028488  4E                 dec si
028489  2000               and [bx+si],al
02848b  0A0A               or cl,[bp+si]
02848d  0A0A               or cl,[bp+si]
02848f  0A00               or al,[bx+si]
028491  43                 inc bx
028492  6F                 outsw
028493  6E                 outsb
028494  6669677572617469   imul esp,[bx+0x75],dword 0x69746172
02849c  6F                 outsw
02849d  6E                 outsb
02849e  206669             and [bp+0x69],ah
0284a1  6C                 insb
0284a2  65006361           add [gs:bp+di+0x61],ah
0284a6  6E                 outsb
0284a7  6E                 outsb
0284a8  6F                 outsw
0284a9  7420               jz 0x284cb
0284ab  626520             bound sp,[di+0x20]
0284ae  7772               ja 0x28522
0284b0  697474656E         imul si,[si+0x74],word 0x6e65
0284b5  2C20               sub al,0x20
0284b7  6974006973         imul si,[si+0x0],word 0x7369
0284bc  207772             and [bx+0x72],dh
0284bf  6974652070         imul si,[si+0x65],word 0x7020
0284c4  726F               jc 0x28535
0284c6  7465               jz 0x2852d
0284c8  637465             arpl [si+0x65],si
0284cb  640000             add [fs:bx+si],al
0284ce  0000               add [bx+si],al
0284d0  6300               arpl [bx+si],ax
0284d2  0B00               or ax,[bx+si]
0284d4  0000               add [bx+si],al
0284d6  1000               adc [bx+si],al
0284d8  0000               add [bx+si],al
0284da  0000               add [bx+si],al
0284dc  0000               add [bx+si],al
0284de  0000               add [bx+si],al
0284e0  0000               add [bx+si],al
0284e2  0000               add [bx+si],al
0284e4  0B0C               or cx,[si]
0284e6  0D0E0F             or ax,0xf0e
0284e9  0008               add [bx+si],cl
0284eb  0005               add [di],al
0284ed  0007               add [bx],al
0284ef  00060009           add [0x900],al
0284f3  000A               add [bp+si],cl
0284f5  000B               add [bp+di],cl
0284f7  0000               add [bx+si],al
0284f9  0001               add [bx+di],al
0284fb  0002               add [bp+si],al
0284fd  0003               add [bp+di],al
0284ff  0004               add [si],al
028501  00FF               add bh,bh
028503  FF0B               dec word [bp+di]
028505  0004               add [si],al
028507  0005               add [di],al
028509  00060002           add [0x200],al
02850d  0001               add [bx+di],al
02850f  0003               add [bp+di],al
028511  0007               add [bx],al
028513  0008               add [bx+si],cl
028515  0009               add [bx+di],cl
028517  00FF               add bh,bh
028519  FF07               inc word [bx]
02851b  0009               add [bx+di],cl
02851d  000A               add [bp+si],cl
02851f  000C               add [si],cl
028521  0004               add [si],al
028523  0000               add [bx+si],al
028525  0005               add [di],al
028527  0001               add [bx+di],al
028529  000600FF           add [0xff00],al
02852d  FF0A               dec word [bp+si]
02852f  0009               add [bx+di],cl
028531  0004               add [si],al
028533  0005               add [di],al
028535  00060000           add [0x0],al
028539  0001               add [bx+di],al
02853b  0003               add [bp+di],al
02853d  0002               add [bp+si],al
02853f  00FF               add bh,bh
028541  FF08               dec word [bx+si]
028543  0007               add [bx],al
028545  0001               add [bx+di],al
028547  0002               add [bp+si],al
028549  0004               add [si],al
02854b  0003               add [bp+di],al
02854d  0000               add [bx+si],al
02854f  00FF               add bh,bh
028551  FF4412             inc word [si+0x12]
028554  3427               xor al,0x27
028556  46                 inc si
028557  1234               adc dh,[si]
028559  27                 daa
02855a  48                 dec ax
02855b  1234               adc dh,[si]
02855d  27                 daa
02855e  4A                 dec dx
02855f  1234               adc dh,[si]
028561  27                 daa
028562  4C                 dec sp
028563  1234               adc dh,[si]
028565  27                 daa
028566  57                 push di
028567  1234               adc dh,[si]
028569  27                 daa
02856a  6212               bound dx,[bp+si]
02856c  3427               xor al,0x27
02856e  0100               add [bx+si],ax
028570  0200               add al,[bx+si]
028572  0300               add ax,[bx+si]
028574  0400               add al,0x0
028576  0A00               or al,[bx+si]
028578  0000               add [bx+si],al
02857a  0100               add [bx+si],ax
02857c  0200               add al,[bx+si]
02857e  0300               add ax,[bx+si]
028580  0400               add al,0x0
028582  0A00               or al,[bx+si]
028584  0200               add al,[bx+si]
028586  0400               add al,0x0
028588  06                 push es
028589  0008               add [bx+si],cl
02858b  00706C             add [bx+si+0x6c],dh
02858e  657373             gs jnc 0x8604
028591  207468             and [si+0x68],dh
028594  61                 popa
028595  6E                 outsb
028596  00706E             add [bx+si+0x6e],dh
028599  6F                 outsw
02859a  7420               jz 0x285bc
02859c  657175             gs jno 0x8614
02859f  61                 popa
0285a0  6C                 insb
0285a1  007067             add [bx+si+0x67],dh
0285a4  7265               jc 0x2860b
0285a6  61                 popa
0285a7  7465               jz 0x2860e
0285a9  7220               jc 0x285cb
0285ab  7468               jz 0x28615
0285ad  61                 popa
0285ae  6E                 outsb
0285af  00B61234           add [bp+0x3412],dh
0285b3  27                 daa
0285b4  BC1234             mov sp,0x3412
0285b7  27                 daa
0285b8  C11234             rcl word [bp+si],byte 0x34
0285bb  27                 daa
0285bc  C7                 db 0xc7
0285bd  1234               adc dh,[si]
0285bf  27                 daa
0285c0  CE                 into
0285c1  1234               adc dh,[si]
0285c3  27                 daa
0285c4  D312               rcl word [bp+si],cl
0285c6  3427               xor al,0x27
0285c8  DC12               fcom qword [bp+si]
0285ca  3427               xor al,0x27
0285cc  E412               in al,0x12
0285ce  3427               xor al,0x27
0285d0  EC                 in al,dx
0285d1  1234               adc dh,[si]
0285d3  27                 daa
0285d4  F5                 cmc
0285d5  1234               adc dh,[si]
0285d7  27                 daa
0285d8  50                 push ax
0285d9  7265               jc 0x28640
0285db  7373               jnc 0x28650
0285dd  205350             and [bp+di+0x50],dl
0285e0  41                 inc cx
0285e1  43                 inc bx
0285e2  45                 inc bp
0285e3  204241             and [bp+si+0x41],al
0285e6  52                 push dx
0285e7  20746F             and [si+0x6f],dh
0285ea  20636F             and [bp+di+0x6f],ah
0285ed  6E                 outsb
0285ee  7469               jz 0x28659
0285f0  6E                 outsb
0285f1  7565               jnz 0x28658
0285f3  0022               add [bp+si],ah
0285f5  005969             add [bx+di+0x69],bl
0285f8  6B657300           imul sp,[di+0x73],byte +0x0
0285fc  4F                 dec di
0285fd  6F                 outsw
0285fe  7073               jo 0x28673
028600  004161             add [bx+di+0x61],al
028603  7267               jc 0x2866c
028605  68004F             push word 0x4f00
028608  682C20             push word 0x202c
02860b  4F                 dec di
02860c  680052             push word 0x5200
02860f  61                 popa
028610  7473               jz 0x28685
028612  006E6F             add [bp+0x6f],ch
028615  726D               jc 0x28684
028617  61                 popa
028618  6C                 insb
028619  7573               jnz 0x2868e
02861b  006C61             add [si+0x61],ch
02861e  626F72             bound bp,[bx+0x72]
028621  7573               jnz 0x28696
028623  007469             add [si+0x69],dh
028626  6D                 insw
028627  6964757300         imul sp,[si+0x75],word 0x73
02862c  61                 popa
02862d  7373               jnc 0x286a2
02862f  6973747573         imul si,[bp+di+0x74],word 0x7375
028634  00736D             add [bp+di+0x6d],dh
028637  61                 popa
028638  7274               jc 0x286ae
02863a  6963757300         imul sp,[bp+di+0x75],word 0x73
02863f  206973             and [bx+di+0x73],ch
028642  206E6F             and [bp+0x6f],ch
028645  7420               jz 0x28667
028647  61                 popa
028648  206D75             and [di+0x75],ch
02864b  6C                 insb
02864c  7469               jz 0x286b7
02864e  706C               jo 0x286bc
028650  65206F66           and [gs:bx+0x66],ch
028654  2000               and [bx+si],al
028656  206973             and [bx+di+0x73],ch
028659  206E6F             and [bp+0x6f],ch
02865c  7420               jz 0x2867e
02865e  61                 popa
02865f  206661             and [bp+0x61],ah
028662  63746F             arpl [si+0x6f],si
028665  7220               jc 0x28687
028667  6F                 outsw
028668  662000             o32 and [bx+si],al
02866b  222E0054           and ch,[0x5400]
02866f  686520             push word 0x2065
028672  6E                 outsb
028673  756D               jnz 0x286e2
028675  626572             bound sp,[di+0x72]
028678  2022               and [bp+si],ah
02867a  0022               add [bp+si],ah
02867c  206973             and [bx+di+0x73],ch
02867f  206E6F             and [bp+0x6f],ch
028682  7420               jz 0x286a4
028684  7072               jo 0x286f8
028686  696D652E00         imul bp,[di+0x65],word 0x2e
02868b  45                 inc bp
02868c  7861               js 0x286ef
02868e  6D                 insw
02868f  706C               jo 0x286fd
028691  653A20             cmp ah,[gs:bx+si]
028694  0006003D           add [0x3d00],al
028698  004F6F             add [bx+0x6f],cl
02869b  7073               jo 0x28710
02869d  2120               and [bx+si],sp
02869f  2022               and [bp+si],ah
0286a1  003D               add [di],bh
0286a3  0021               add [bx+di],ah
0286a5  20596F             and [bx+di+0x6f],bl
0286a8  7520               jnz 0x286ca
0286aa  7765               ja 0x28711
0286ac  7265               jc 0x28713
0286ae  206561             and [di+0x61],ah
0286b1  7465               jz 0x28718
0286b3  6E                 outsb
0286b4  206279             and [bp+si+0x79],ah
0286b7  206100             and [bx+di+0x0],ah
0286ba  54                 push sp
0286bb  726F               jc 0x2872c
0286bd  67676C             a32 insb
0286c0  7573               jnz 0x28735
0286c2  2000               and [bx+si],al
0286c4  2E0000             add [cs:bx+si],al
0286c7  0000               add [bx+si],al
0286c9  0000               add [bx+si],al
0286cb  001A               add [bp+si],bl
0286cd  0014               add [si],dl
0286cf  001A               add [bp+si],bl
0286d1  004400             add [si+0x0],al
0286d4  1A00               sbb al,[bx+si]
0286d6  7400               jz 0x286d8
0286d8  1A00               sbb al,[bx+si]
0286da  A4                 movsb
0286db  001A               add [bp+si],bl
0286dd  00D4               add ah,dl
0286df  001A               add [bp+si],bl
0286e1  0004               add [si],al
0286e3  0138               add [bx+si],di
0286e5  0014               add [si],dl
0286e7  0038               add [bx+si],bh
0286e9  004400             add [si+0x0],al
0286ec  3800               cmp [bx+si],al
0286ee  7400               jz 0x286f0
0286f0  3800               cmp [bx+si],al
0286f2  A4                 movsb
0286f3  0038               add [bx+si],bh
0286f5  00D4               add ah,dl
0286f7  0038               add [bx+si],bh
0286f9  0004               add [si],al
0286fb  015600             add [bp+0x0],dx
0286fe  1400               adc al,0x0
028700  56                 push si
028701  004400             add [si+0x0],al
028704  56                 push si
028705  007400             add [si+0x0],dh
028708  56                 push si
028709  00A40056           add [si+0x5600],ah
02870d  00D4               add ah,dl
02870f  005600             add [bp+0x0],dl
028712  0401               add al,0x1
028714  7400               jz 0x28716
028716  1400               adc al,0x0
028718  7400               jz 0x2871a
02871a  44                 inc sp
02871b  007400             add [si+0x0],dh
02871e  7400               jz 0x28720
028720  7400               jz 0x28722
028722  A4                 movsb
028723  007400             add [si+0x0],dh
028726  D400               aam 0x0
028728  7400               jz 0x2872a
02872a  0401               add al,0x1
02872c  92                 xchg ax,dx
02872d  0014               add [si],dl
02872f  00920044           add [bp+si+0x4400],dl
028733  00920074           add [bp+si+0x7400],dl
028737  009200A4           add [bp+si-0x5c00],dl
02873b  009200D4           add [bp+si-0x2c00],dl
02873f  00920004           add [bp+si+0x400],dl
028743  014614             add [bp+0x14],ax
028746  3427               xor al,0x27
028748  53                 push bx
028749  1434               adc al,0x34
02874b  27                 daa
02874c  5E                 pop si
02874d  1434               adc al,0x34
02874f  27                 daa
028750  6C                 insb
028751  1434               adc al,0x34
028753  27                 daa
028754  7314               jnc 0x2876a
028756  3427               xor al,0x27
028758  7D14               jnl 0x2876e
02875a  3427               xor al,0x27
02875c  8A14               mov dl,[si]
02875e  3427               xor al,0x27
028760  49                 dec cx
028761  6D                 insw
028762  7072               jo 0x287d6
028764  6F                 outsw
028765  7065               jo 0x287cc
028767  7220               jc 0x28789
028769  646961637269       imul sp,[fs:bx+di+0x63],word 0x6972
02876f  7469               jz 0x287da
028771  63616C             arpl [bx+di+0x6c],sp
028774  207479             and [si+0x79],dh
028777  7065               jo 0x287de
028779  2E0A00             or al,[cs:bx+si]
02877c  54                 push sp
02877d  726F               jc 0x287ee
02877f  6767006C6521       add [dword ebp+0x21],ch
028785  004D75             add [di+0x75],cl
028788  6C                 insb
028789  7469               jz 0x287f4
02878b  706C               jo 0x287f9
02878d  657320             gs jnc 0x87b0
028790  6F                 outsw
028791  66004661           o32 add [bp+0x61],al
028795  63746F             arpl [si+0x6f],si
028798  7273               jc 0x2880d
02879a  206F66             and [bx+0x66],ch
02879d  005072             add [bx+si+0x72],dl
0287a0  696D65204E         imul bp,[di+0x65],word 0x4e20
0287a5  756D               jnz 0x28814
0287a7  626572             bound sp,[di+0x72]
0287aa  7300               jnc 0x287ac
0287ac  45                 inc bp
0287ad  7175               jno 0x28824
0287af  61                 popa
0287b0  6C                 insb
0287b1  7300               jnc 0x287b3
0287b3  4C                 dec sp
0287b4  657373             gs jnc 0x882a
0287b7  205468             and [si+0x68],dl
0287ba  61                 popa
0287bb  6E                 outsb
0287bc  004E6F             add [bp+0x6f],cl
0287bf  7420               jz 0x287e1
0287c1  45                 inc bp
0287c2  7175               jno 0x28839
0287c4  61                 popa
0287c5  6C                 insb
0287c6  20746F             and [si+0x6f],dh
0287c9  004772             add [bx+0x72],al
0287cc  6561               gs popa
0287ce  7465               jz 0x28835
0287d0  7220               jc 0x287f2
0287d2  54                 push sp
0287d3  68616E             push word 0x6e61
0287d6  0020               add [bx+si],ah
0287d8  0020               add [bx+si],ah
0287da  005363             add [bp+di+0x63],dl
0287dd  6F                 outsw
0287de  7265               jc 0x28845
0287e0  3A20               cmp ah,[bx+si]
0287e2  005363             add [bp+di+0x63],dl
0287e5  6F                 outsw
0287e6  7265               jc 0x2884d
0287e8  3A20               cmp ah,[bx+si]
0287ea  005363             add [bp+di+0x63],dl
0287ed  6F                 outsw
0287ee  7265               jc 0x28855
0287f0  3A20               cmp ah,[bx+si]
0287f2  005072             add [bx+si+0x72],dl
0287f5  657373             gs jnc 0x886b
0287f8  206120             and [bx+di+0x20],ah
0287fb  6B657920           imul sp,[di+0x79],byte +0x20
0287ff  666F               outsd
028801  7220               jc 0x28823
028803  4D                 dec bp
028804  756E               jnz 0x28874
028806  636865             arpl [bx+si+0x65],bp
028809  7220               jc 0x2882b
02880b  4D                 dec bp
02880c  656E               gs outsb
02880e  7500               jnz 0x28810
028810  50                 push ax
028811  7265               jc 0x28878
028813  7373               jnc 0x28888
028815  206120             and [bx+di+0x20],ah
028818  6B657920           imul sp,[di+0x79],byte +0x20
02881c  666F               outsd
02881e  7220               jc 0x28840
028820  4D                 dec bp
028821  756E               jnz 0x28891
028823  636865             arpl [bx+si+0x65],bp
028826  7220               jc 0x28848
028828  4D                 dec bp
028829  656E               gs outsb
02882b  7500               jnz 0x2882d
02882d  53                 push bx
02882e  636F72             arpl [bx+0x72],bp
028831  653A20             cmp ah,[gs:bx+si]
028834  0030               add [bx+si],dh
028836  3030               xor [bx+si],dh
028838  3030               xor [bx+si],dh
02883a  3030               xor [bx+si],dh
02883c  0030               add [bx+si],dh
02883e  3030               xor [bx+si],dh
028840  3030               xor [bx+si],dh
028842  3030               xor [bx+si],dh
028844  005363             add [bp+di+0x63],dl
028847  6F                 outsw
028848  7265               jc 0x288af
02884a  3A20               cmp ah,[bx+si]
02884c  004C65             add [si+0x65],cl
02884f  7665               jna 0x288b6
028851  6C                 insb
028852  3A20               cmp ah,[bx+si]
028854  004465             add [si+0x65],al
028857  6D                 insw
028858  6F                 outsw
028859  005469             add [si+0x69],dl
02885c  6D                 insw
02885d  65206F75           and [gs:bx+0x75],ch
028861  7400               jz 0x28863
028863  0000               add [bx+si],al
028865  0000               add [bx+si],al
028867  0000               add [bx+si],al
028869  0000               add [bx+si],al
02886b  0000               add [bx+si],al
02886d  0000               add [bx+si],al
02886f  0000               add [bx+si],al
028871  0000               add [bx+si],al
028873  0000               add [bx+si],al
028875  156400             adc ax,0x64
028878  640001             add [fs:bx+di],al
02887b  0010               add [bx+si],dl
02887d  0000               add [bx+si],al
02887f  0000               add [bx+si],al
028881  0000               add [bx+si],al
028883  0000               add [bx+si],al
028885  0000               add [bx+si],al
028887  0000               add [bx+si],al
028889  00FF               add bh,bh
02888b  FF4001             inc word [bx+si+0x1]
02888e  0000               add [bx+si],al
028890  0000               add [bx+si],al
028892  0000               add [bx+si],al
028894  2000               and [bx+si],al
028896  0000               add [bx+si],al
028898  0C00               or al,0x0
02889a  0C00               or al,0x0
02889c  0000               add [bx+si],al
02889e  0200               add al,[bx+si]
0288a0  0000               add [bx+si],al
0288a2  0000               add [bx+si],al
0288a4  0000               add [bx+si],al
0288a6  0000               add [bx+si],al
0288a8  0000               add [bx+si],al
0288aa  0000               add [bx+si],al
0288ac  64006400           add [fs:si+0x0],ah
0288b0  0000               add [bx+si],al
0288b2  0100               add [bx+si],ax
0288b4  0200               add al,[bx+si]
0288b6  0000               add [bx+si],al
0288b8  0000               add [bx+si],al
0288ba  0000               add [bx+si],al
0288bc  0000               add [bx+si],al
0288be  0000               add [bx+si],al
0288c0  40                 inc ax
0288c1  01FF               add di,di
0288c3  0F0000             sldt [bx+si]
0288c6  0000               add [bx+si],al
0288c8  2000               and [bx+si],al
0288ca  0000               add [bx+si],al
0288cc  69007300           imul ax,[bx+si],word 0x73
0288d0  6900A500           imul ax,[bx+si],word 0xa5
0288d4  0000               add [bx+si],al
0288d6  0000               add [bx+si],al
0288d8  0000               add [bx+si],al
0288da  46                 inc si
0288db  005A00             add [bp+si+0x0],bl
0288de  0000               add [bx+si],al
0288e0  0000               add [bx+si],al
0288e2  2020               and [bx+si],ah
0288e4  57                 push di
0288e5  686963             push word 0x6369
0288e8  68204E             push word 0x4e20
0288eb  756D               jnz 0x2895a
0288ed  626572             bound sp,[di+0x72]
0288f0  204D75             and [di+0x75],cl
0288f3  6E                 outsb
0288f4  636865             arpl [bx+si+0x65],bp
0288f7  7273               jc 0x2896c
0288f9  206761             and [bx+0x61],ah
0288fc  6D                 insw
0288fd  6520776F           and [gs:bx+0x6f],dh
028901  756C               jnz 0x2896f
028903  640A20             or ah,[fs:bx+si]
028906  20796F             and [bx+di+0x6f],bh
028909  7520               jnz 0x2892b
02890b  6C                 insb
02890c  696B652074         imul bp,[bp+di+0x65],word 0x7420
028911  6F                 outsw
028912  20706C             and [bx+si+0x6c],dh
028915  61                 popa
028916  793F               jns 0x28957
028918  0000               add [bx+si],al
02891a  0000               add [bx+si],al
02891c  0000               add [bx+si],al
02891e  0000               add [bx+si],al
028920  0000               add [bx+si],al
028922  0000               add [bx+si],al
028924  0000               add [bx+si],al
028926  0000               add [bx+si],al
028928  0000               add [bx+si],al
02892a  2020               and [bx+si],ah
02892c  57                 push di
02892d  686963             push word 0x6369
028930  682048             push word 0x4820
028933  61                 popa
028934  6C                 insb
028935  6C                 insb
028936  206F66             and [bx+0x66],ch
028939  204661             and [bp+0x61],al
02893c  6D                 insw
02893d  6520776F           and [gs:bx+0x6f],dh
028941  756C               jnz 0x289af
028943  640A20             or ah,[fs:bx+si]
028946  20796F             and [bx+di+0x6f],bh
028949  7520               jnz 0x2896b
02894b  6C                 insb
02894c  696B652074         imul bp,[bp+di+0x65],word 0x7420
028951  6F                 outsw
028952  207365             and [bp+di+0x65],dh
028955  653F               gs aas
028957  0000               add [bx+si],al
028959  0000               add [bx+si],al
02895b  0000               add [bx+si],al
02895d  0000               add [bx+si],al
02895f  0000               add [bx+si],al
028961  0000               add [bx+si],al
028963  0000               add [bx+si],al
028965  0000               add [bx+si],al
028967  0000               add [bx+si],al
028969  0000               add [bx+si],al
02896b  0000               add [bx+si],al
02896d  0000               add [bx+si],al
02896f  0000               add [bx+si],al
028971  0000               add [bx+si],al
028973  010F               add [bx],cx
028975  0000               add [bx+si],al
028977  0000               add [bx+si],al
028979  0020               add [bx+si],ah
02897b  0000               add [bx+si],al
02897d  005573             add [di+0x73],dl
028980  65204172           and [gs:bx+di+0x72],al
028984  726F               jc 0x289f5
028986  7773               ja 0x289fb
028988  20746F             and [si+0x6f],dh
02898b  206D6F             and [di+0x6f],ch
02898e  7665               jna 0x289f5
028990  2C20               sub al,0x20
028992  7468               jz 0x289fc
028994  656E               gs outsb
028996  207072             and [bx+si+0x72],dh
028999  657373             gs jnc 0x8a0f
02899c  20456E             and [di+0x6e],al
02899f  7465               jz 0x28a06
0289a1  722E               jc 0x289d1
0289a3  00C8               add al,cl
0289a5  D0CB               ror bl,1
0289a7  CD79               int 0x79
0289a9  59                 pop cx
0289aa  6E                 outsb
0289ab  4E                 dec si
0289ac  0000               add [bx+si],al
0289ae  EE                 out dx,al
0289af  17                 pop ss
0289b0  3427               xor al,0x27
0289b2  EF                 out dx,ax
0289b3  17                 pop ss
0289b4  3427               xor al,0x27
0289b6  F5                 cmc
0289b7  17                 pop ss
0289b8  3427               xor al,0x27
0289ba  FA                 cli
0289bb  17                 pop ss
0289bc  3427               xor al,0x27
0289be  0000               add [bx+si],al
0289c0  0000               add [bx+si],al
0289c2  0000               add [bx+si],al
0289c4  0000               add [bx+si],al
0289c6  0000               add [bx+si],al
0289c8  0000               add [bx+si],al
0289ca  0000               add [bx+si],al
0289cc  0000               add [bx+si],al
0289ce  0000               add [bx+si],al
0289d0  0000               add [bx+si],al
0289d2  0000               add [bx+si],al
0289d4  0000               add [bx+si],al
0289d6  0000               add [bx+si],al
0289d8  0000               add [bx+si],al
0289da  0000               add [bx+si],al
0289dc  0000               add [bx+si],al
0289de  0000               add [bx+si],al
0289e0  0000               add [bx+si],al
0289e2  0000               add [bx+si],al
0289e4  0000               add [bx+si],al
0289e6  0000               add [bx+si],al
0289e8  0000               add [bx+si],al
0289ea  0000               add [bx+si],al
0289ec  0000               add [bx+si],al
0289ee  0000               add [bx+si],al
0289f0  0000               add [bx+si],al
0289f2  0000               add [bx+si],al
0289f4  0000               add [bx+si],al
0289f6  0000               add [bx+si],al
0289f8  0000               add [bx+si],al
0289fa  0000               add [bx+si],al
0289fc  0000               add [bx+si],al
0289fe  0000               add [bx+si],al
028a00  0000               add [bx+si],al
028a02  0000               add [bx+si],al
028a04  0000               add [bx+si],al
028a06  0000               add [bx+si],al
028a08  0000               add [bx+si],al
028a0a  0000               add [bx+si],al
028a0c  0000               add [bx+si],al
028a0e  4E                 dec si
028a0f  55                 push bp
028a10  4D                 dec bp
028a11  42                 inc dx
028a12  45                 inc bp
028a13  52                 push dx
028a14  204D55             and [di+0x55],cl
028a17  4E                 dec si
028a18  43                 inc bx
028a19  48                 dec ax
028a1a  45                 inc bp
028a1b  52                 push dx
028a1c  53                 push bx
028a1d  0A0A               or cl,[bp+si]
028a1f  0A4861             or cl,[bx+si+0x61]
028a22  6C                 insb
028a23  6C                 insb
028a24  206F66             and [bx+0x66],ch
028a27  204661             and [bp+0x61],al
028a2a  6D                 insw
028a2b  650A0A             or cl,[gs:bp+si]
028a2e  004D75             add [di+0x75],cl
028a31  6C                 insb
028a32  7469               jz 0x28a9d
028a34  706C               jo 0x28aa2
028a36  657300             gs jnc 0x8a39
028a39  46                 inc si
028a3a  61                 popa
028a3b  63746F             arpl [si+0x6f],si
028a3e  7273               jc 0x28ab3
028a40  005072             add [bx+si+0x72],dl
028a43  696D657300         imul bp,[di+0x65],word 0x73
028a48  45                 inc bp
028a49  7175               jno 0x28ac0
028a4b  61                 popa
028a4c  6C                 insb
028a4d  6974790049         imul si,[si+0x79],word 0x4900
028a52  6E                 outsb
028a53  657175             gs jno 0x8acb
028a56  61                 popa
028a57  6C                 insb
028a58  6974790043         imul si,[si+0x79],word 0x4300
028a5d  68616C             push word 0x6c61
028a60  6C                 insb
028a61  656E               gs outsb
028a63  6765000A           add [gs:edx],cl
028a67  0A5468             or dl,[si+0x68]
028a6a  657265             gs jc 0x8ad2
028a6d  206172             and [bx+di+0x72],ah
028a70  65206E6F           and [gs:bp+0x6f],ch
028a74  20656E             and [di+0x6e],ah
028a77  7472               jz 0x28aeb
028a79  6965730A69         imul sp,[di+0x73],word 0x690a
028a7e  6E                 outsb
028a7f  207468             and [si+0x68],dh
028a82  65204861           and [gs:bx+si+0x61],cl
028a86  6C                 insb
028a87  6C                 insb
028a88  206F66             and [bx+0x66],ch
028a8b  204661             and [bp+0x61],al
028a8e  6D                 insw
028a8f  652E002E2000       add [cs:0x20],ch
028a95  50                 push ax
028a96  657266             gs jc 0x8aff
028a99  65637400           arpl [gs:si+0x0],si
028a9d  205072             and [bx+si+0x72],dl
028aa0  657373             gs jnc 0x8b16
028aa3  205370             and [bp+di+0x70],dl
028aa6  61                 popa
028aa7  636520             arpl [di+0x20],sp
028aaa  42                 inc dx
028aab  61                 popa
028aac  7220               jc 0x28ace
028aae  746F               jz 0x28b1f
028ab0  20636F             and [bp+di+0x6f],ah
028ab3  6E                 outsb
028ab4  7469               jz 0x28b1f
028ab6  6E                 outsb
028ab7  7565               jnz 0x28b1e
028ab9  2E005072           add [cs:bx+si+0x72],dl
028abd  657373             gs jnc 0x8b33
028ac0  206120             and [bx+di+0x20],ah
028ac3  6B657920           imul sp,[di+0x79],byte +0x20
028ac7  666F               outsd
028ac9  7220               jc 0x28aeb
028acb  4D                 dec bp
028acc  756E               jnz 0x28b3c
028ace  636865             arpl [bx+si+0x65],bp
028ad1  7220               jc 0x28af3
028ad3  4D                 dec bp
028ad4  656E               gs outsb
028ad6  7500               jnz 0x28ad8
028ad8  50                 push ax
028ad9  7265               jc 0x28b40
028adb  7373               jnc 0x28b50
028add  206120             and [bx+di+0x20],ah
028ae0  6B657920           imul sp,[di+0x79],byte +0x20
028ae4  666F               outsd
028ae6  7220               jc 0x28b08
028ae8  4D                 dec bp
028ae9  756E               jnz 0x28b59
028aeb  636865             arpl [bx+si+0x65],bp
028aee  7220               jc 0x28b10
028af0  4D                 dec bp
028af1  656E               gs outsb
028af3  7500               jnz 0x28af5
028af5  44                 inc sp
028af6  6F                 outsw
028af7  20796F             and [bx+di+0x6f],bh
028afa  7520               jnz 0x28b1c
028afc  7761               ja 0x28b5f
028afe  6E                 outsb
028aff  7420               jz 0x28b21
028b01  696E737472         imul bp,[bp+0x73],word 0x7274
028b06  7563               jnz 0x28b6b
028b08  7469               jz 0x28b73
028b0a  6F                 outsw
028b0b  6E                 outsb
028b0c  733F               jnc 0x28b4d
028b0e  0000               add [bx+si],al
028b10  005072             add [bx+si+0x72],dl
028b13  657373             gs jnc 0x8b89
028b16  205370             and [bp+di+0x70],dl
028b19  61                 popa
028b1a  636520             arpl [di+0x20],sp
028b1d  42                 inc dx
028b1e  61                 popa
028b1f  7220               jc 0x28b41
028b21  746F               jz 0x28b92
028b23  20636F             and [bp+di+0x6f],ah
028b26  6E                 outsb
028b27  7469               jz 0x28b92
028b29  6E                 outsb
028b2a  7565               jnz 0x28b91
028b2c  2E0000             add [cs:bx+si],al
028b2f  205965             and [bx+di+0x65],bl
028b32  7320               jnc 0x28b54
028b34  0020               add [bx+si],ah
028b36  4E                 dec si
028b37  6F                 outsw
028b38  2000               and [bx+si],al
028b3a  0000               add [bx+si],al
028b3c  0400               add al,0x0
028b3e  0000               add [bx+si],al
028b40  0100               add [bx+si],ax
028b42  0000               add [bx+si],al
028b44  0A4174             or al,[bx+di+0x74]
028b47  7461               jz 0x28baa
028b49  636820             arpl [bx+si+0x20],bp
028b4c  6A6F               push byte +0x6f
028b4e  7973               jns 0x28bc3
028b50  7469               jz 0x28bbb
028b52  636B20             arpl [bp+di+0x20],bp
028b55  746F               jz 0x28bc6
028b57  20636F             and [bp+di+0x6f],ah
028b5a  6D                 insw
028b5b  7075               jo 0x28bd2
028b5d  7465               jz 0x28bc4
028b5f  722E               jc 0x28b8f
028b61  0A00               or al,[bx+si]
028b63  004318             add [bp+di+0x18],al
028b66  3427               xor al,0x27
028b68  5B                 pop bx
028b69  1834               sbb [si],dh
028b6b  27                 daa
028b6c  7A18               jpe 0x28b86
028b6e  3427               xor al,0x27
028b70  9A183427B7         call 0xb727:0x3418
028b75  1834               sbb [si],dh
028b77  27                 daa
028b78  D6                 salc
028b79  1834               sbb [si],dh
028b7b  27                 daa
028b7c  0100               add [bx+si],ax
028b7e  0000               add [bx+si],al
028b80  0100               add [bx+si],ax
028b82  000A               add [bp+si],cl
028b84  43                 inc bx
028b85  656E               gs outsb
028b87  7465               jz 0x28bee
028b89  7220               jc 0x28bab
028b8b  796F               jns 0x28bfc
028b8d  7572               jnz 0x28c01
028b8f  206A6F             and [bp+si+0x6f],ch
028b92  7973               jns 0x28c07
028b94  7469               jz 0x28bff
028b96  636B2E             arpl [bp+di+0x2e],bp
028b99  0A00               or al,[bx+si]
028b9b  0A506F             or dl,[bx+si+0x6f]
028b9e  7369               jnc 0x28c09
028ba0  7469               jz 0x28c0b
028ba2  6F                 outsw
028ba3  6E                 outsb
028ba4  20796F             and [bx+di+0x6f],bh
028ba7  7572               jnz 0x28c1b
028ba9  206A6F             and [bp+si+0x6f],ch
028bac  7973               jns 0x28c21
028bae  7469               jz 0x28c19
028bb0  636B3A             arpl [bp+di+0x3a],bp
028bb3  206C65             and [si+0x65],ch
028bb6  66740A             o32 jz 0x8bc3
028bb9  000A               add [bp+si],cl
028bbb  50                 push ax
028bbc  6F                 outsw
028bbd  7369               jnc 0x28c28
028bbf  7469               jz 0x28c2a
028bc1  6F                 outsw
028bc2  6E                 outsb
028bc3  20796F             and [bx+di+0x6f],bh
028bc6  7572               jnz 0x28c3a
028bc8  206A6F             and [bp+si+0x6f],ch
028bcb  7973               jns 0x28c40
028bcd  7469               jz 0x28c38
028bcf  636B3A             arpl [bp+di+0x3a],bp
028bd2  207269             and [bp+si+0x69],dh
028bd5  6768740A           push word 0xa74
028bd9  000A               add [bp+si],cl
028bdb  50                 push ax
028bdc  6F                 outsw
028bdd  7369               jnc 0x28c48
028bdf  7469               jz 0x28c4a
028be1  6F                 outsw
028be2  6E                 outsb
028be3  20796F             and [bx+di+0x6f],bh
028be6  7572               jnz 0x28c5a
028be8  206A6F             and [bp+si+0x6f],ch
028beb  7973               jns 0x28c60
028bed  7469               jz 0x28c58
028bef  636B3A             arpl [bp+di+0x3a],bp
028bf2  207570             and [di+0x70],dh
028bf5  0A00               or al,[bx+si]
028bf7  0A506F             or dl,[bx+si+0x6f]
028bfa  7369               jnc 0x28c65
028bfc  7469               jz 0x28c67
028bfe  6F                 outsw
028bff  6E                 outsb
028c00  20796F             and [bx+di+0x6f],bh
028c03  7572               jnz 0x28c77
028c05  206A6F             and [bp+si+0x6f],ch
028c08  7973               jns 0x28c7d
028c0a  7469               jz 0x28c75
028c0c  636B3A             arpl [bp+di+0x3a],bp
028c0f  20646F             and [si+0x6f],ah
028c12  776E               ja 0x28c82
028c14  0A00               or al,[bx+si]
028c16  0A596F             or bl,[bx+di+0x6f]
028c19  7572               jnz 0x28c8d
028c1b  206A6F             and [bp+si+0x6f],ch
028c1e  7973               jns 0x28c93
028c20  7469               jz 0x28c8b
028c22  636B20             arpl [bp+di+0x20],bp
028c25  6973207265         imul si,[bp+di+0x20],word 0x6572
028c2a  61                 popa
028c2b  647920             fs jns 0x8c4e
028c2e  666F               outsd
028c30  7220               jc 0x28c52
028c32  7573               jnz 0x28ca7
028c34  652E0A00           or al,[cs:bx+si]
028c38  43                 inc bx
028c39  61                 popa
028c3a  6C                 insb
028c3b  6962726174         imul sp,[bp+si+0x72],word 0x7461
028c40  65204A6F           and [gs:bp+si+0x6f],cl
028c44  7973               jns 0x28cb9
028c46  7469               jz 0x28cb1
028c48  636B00             arpl [bp+di+0x0],bp
028c4b  50                 push ax
028c4c  7265               jc 0x28cb3
028c4e  7373               jnc 0x28cc3
028c50  205370             and [bp+di+0x70],dl
028c53  61                 popa
028c54  636520             arpl [di+0x20],sp
028c57  42                 inc dx
028c58  61                 popa
028c59  7220               jc 0x28c7b
028c5b  746F               jz 0x28ccc
028c5d  20636F             and [bp+di+0x6f],ah
028c60  6E                 outsb
028c61  7469               jz 0x28ccc
028c63  6E                 outsb
028c64  7565               jnz 0x28ccb
028c66  2E0A4573           or al,[cs:di+0x73]
028c6a  636170             arpl [bx+di+0x70],sp
028c6d  653A20             cmp ah,[gs:bx+si]
028c70  4F                 dec di
028c71  7074               jo 0x28ce7
028c73  696F6E7320         imul bp,[bx+0x6e],word 0x2073
028c78  4D                 dec bp
028c79  656E               gs outsb
028c7b  7500               jnz 0x28c7d
028c7d  007043             add [bx+si+0x43],dh
028c80  61                 popa
028c81  6C                 insb
028c82  6C                 insb
028c83  4A                 dec dx
028c84  6F                 outsw
028c85  6200               bound ax,[bx+si]
028c87  7053               jo 0x28cdc
028c89  65714B             gs jno 0x8cd7
028c8c  657900             gs jns 0x8c8f
028c8f  7053               jo 0x28ce4
028c91  65716D             gs jno 0x8d01
028c94  6F                 outsw
028c95  7573               jnz 0x28d0a
028c97  650000             add [gs:bx+si],al
028c9a  B05A               mov al,0x5a
028c9c  3427               xor al,0x27
028c9e  40                 inc ax
028c9f  053427             add ax,0x2734
028ca2  0000               add [bx+si],al
028ca4  0000               add [bx+si],al
028ca6  AC                 lodsb
028ca7  5A                 pop dx
028ca8  3427               xor al,0x27
028caa  3405               xor al,0x5
028cac  3427               xor al,0x27
028cae  0000               add [bx+si],al
028cb0  0000               add [bx+si],al
028cb2  004C6F             add [si+0x6f],cl
028cb5  636174             arpl [bx+di+0x74],sp
028cb8  696F6E3A20         imul bp,[bx+0x6e],word 0x203a
028cbd  4C                 dec sp
028cbe  6F                 outsw
028cbf  61                 popa
028cc0  6446               fs inc si
028cc2  6F                 outsw
028cc3  6E                 outsb
028cc4  7400               jz 0x28cc6
028cc6  0000               add [bx+si],al
028cc8  0000               add [bx+si],al
028cca  43                 inc bx
028ccb  7572               jnz 0x28d3f
028ccd  736F               jnc 0x28d3e
028ccf  7220               jc 0x28cf1
028cd1  61                 popa
028cd2  6C                 insb
028cd3  6C                 insb
028cd4  6F                 outsw
028cd5  636174             arpl [bx+di+0x74],sp
028cd8  696F6E2066         imul bp,[bx+0x6e],word 0x6620
028cdd  61                 popa
028cde  696C65642E         imul bp,[si+0x65],word 0x2e64
028ce3  005700             add [bx+0x0],dl
028ce6  3C00               cmp al,0x0
028ce8  5D                 pop bp
028ce9  003C               add [si],bh
028ceb  007D00             add [di+0x0],bh
028cee  3C00               cmp al,0x0
028cf0  C1003C             rol word [bx+si],byte 0x3c
028cf3  0001               add [bx+di],al
028cf5  0100               add [bx+si],ax
028cf7  0000               add [bx+si],al
028cf9  004C00             add [si+0x0],cl
028cfc  5D                 pop bp
028cfd  004C00             add [si+0x0],cl
028d00  7D00               jnl 0x28d02
028d02  4C                 dec sp
028d03  00C1               add cl,al
028d05  004C00             add [si+0x0],cl
028d08  0101               add [bx+di],ax
028d0a  0000               add [bx+si],al
028d0c  0000               add [bx+si],al
028d0e  5C                 pop sp
028d0f  005D00             add [di+0x0],bl
028d12  5C                 pop sp
028d13  007D00             add [di+0x0],bh
028d16  5C                 pop sp
028d17  00C1               add cl,al
028d19  005C00             add [si+0x0],bl
028d1c  0101               add [bx+di],ax
028d1e  0000               add [bx+si],al
028d20  0000               add [bx+si],al
028d22  6C                 insb
028d23  005D00             add [di+0x0],bl
028d26  6C                 insb
028d27  007D00             add [di+0x0],bh
028d2a  6C                 insb
028d2b  00C1               add cl,al
028d2d  006C00             add [si+0x0],ch
028d30  0101               add [bx+di],ax
028d32  0000               add [bx+si],al
028d34  0000               add [bx+si],al
028d36  7C00               jl 0x28d38
028d38  5D                 pop bp
028d39  007C00             add [si+0x0],bh
028d3c  7D00               jnl 0x28d3e
028d3e  7C00               jl 0x28d40
028d40  C1007C             rol word [bx+si],byte 0x7c
028d43  0001               add [bx+di],al
028d45  0100               add [bx+si],ax
028d47  0000               add [bx+si],al
028d49  008C005D           add [si+0x5d00],cl
028d4d  008C007D           add [si+0x7d00],cl
028d51  008C00C1           add [si-0x3f00],cl
028d55  008C0001           add [si+0x100],cl
028d59  0100               add [bx+si],ax
028d5b  0000               add [bx+si],al
028d5d  0031               add [bx+di],dh
028d5f  00C8               add al,cl
028d61  004900             add [bx+di+0x0],cl
028d64  C8006100           enter 0x6100,0x0
028d68  C8007900           enter 0x7900,0x0
028d6c  C8000000           enter 0x0,0x0
028d70  0000               add [bx+si],al
028d72  0020               add [bx+si],ah
028d74  7965               jns 0x28ddb
028d76  7320               jnc 0x28d98
028d78  0020               add [bx+si],ah
028d7a  3030               xor [bx+si],dh
028d7c  3020               xor [bx+si],ah
028d7e  2D2030             sub ax,0x3020
028d81  3030               xor [bx+si],dh
028d83  2000               and [bx+si],al
028d85  20696E             and [bx+di+0x6e],ch
028d88  206F72             and [bx+0x72],ch
028d8b  64657220           gs jc 0x8daf
028d8f  0020               add [bx+si],ah
028d91  7570               jnz 0x28e03
028d93  20746F             and [si+0x6f],dh
028d96  2031               and [bx+di],dh
028d98  3020               xor [bx+si],ah
028d9a  0000               add [bx+si],al
028d9c  0020               add [bx+si],ah
028d9e  7965               jns 0x28e05
028da0  7320               jnc 0x28dc2
028da2  0020               add [bx+si],ah
028da4  3030               xor [bx+si],dh
028da6  3020               xor [bx+si],ah
028da8  2D2030             sub ax,0x3020
028dab  3030               xor [bx+si],dh
028dad  2000               and [bx+si],al
028daf  20696E             and [bx+di+0x6e],ch
028db2  206F72             and [bx+0x72],ch
028db5  64657220           gs jc 0x8dd9
028db9  0000               add [bx+si],al
028dbb  0000               add [bx+si],al
028dbd  0000               add [bx+si],al
028dbf  0000               add [bx+si],al
028dc1  0000               add [bx+si],al
028dc3  0000               add [bx+si],al
028dc5  0000               add [bx+si],al
028dc7  207965             and [bx+di+0x65],bh
028dca  7320               jnc 0x28dec
028dcc  0020               add [bx+si],ah
028dce  3030               xor [bx+si],dh
028dd0  3020               xor [bx+si],ah
028dd2  2D2030             sub ax,0x3020
028dd5  3030               xor [bx+si],dh
028dd7  0000               add [bx+si],al
028dd9  0000               add [bx+si],al
028ddb  0000               add [bx+si],al
028ddd  0000               add [bx+si],al
028ddf  0000               add [bx+si],al
028de1  0000               add [bx+si],al
028de3  0000               add [bx+si],al
028de5  0000               add [bx+si],al
028de7  0000               add [bx+si],al
028de9  0000               add [bx+si],al
028deb  0000               add [bx+si],al
028ded  0000               add [bx+si],al
028def  0000               add [bx+si],al
028df1  207965             and [bx+di+0x65],bh
028df4  7320               jnc 0x28e16
028df6  0020               add [bx+si],ah
028df8  3030               xor [bx+si],dh
028dfa  3020               xor [bx+si],ah
028dfc  2D2030             sub ax,0x3020
028dff  3030               xor [bx+si],dh
028e01  2000               and [bx+si],al
028e03  20696E             and [bx+di+0x6e],ch
028e06  206F72             and [bx+0x72],ch
028e09  64657220           gs jc 0x8e2d
028e0d  0020               add [bx+si],ah
028e0f  0220               add ah,[bx+si]
028e11  0420               add al,0x20
028e13  06                 push es
028e14  2008               and [bx+si],cl
028e16  2000               and [bx+si],al
028e18  0000               add [bx+si],al
028e1a  0020               add [bx+si],ah
028e1c  7965               jns 0x28e83
028e1e  7320               jnc 0x28e40
028e20  0020               add [bx+si],ah
028e22  3030               xor [bx+si],dh
028e24  3020               xor [bx+si],ah
028e26  2D2030             sub ax,0x3020
028e29  3030               xor [bx+si],dh
028e2b  2000               and [bx+si],al
028e2d  20696E             and [bx+di+0x6e],ch
028e30  206F72             and [bx+0x72],ch
028e33  64657220           gs jc 0x8e57
028e37  0020               add [bx+si],ah
028e39  0220               add ah,[bx+si]
028e3b  0420               add al,0x20
028e3d  06                 push es
028e3e  2008               and [bx+si],cl
028e40  2000               and [bx+si],al
028e42  0000               add [bx+si],al
028e44  0020               add [bx+si],ah
028e46  7965               jns 0x28ead
028e48  7320               jnc 0x28e6a
028e4a  0000               add [bx+si],al
028e4c  0000               add [bx+si],al
028e4e  0000               add [bx+si],al
028e50  0000               add [bx+si],al
028e52  0000               add [bx+si],al
028e54  0000               add [bx+si],al
028e56  0000               add [bx+si],al
028e58  0000               add [bx+si],al
028e5a  0000               add [bx+si],al
028e5c  0000               add [bx+si],al
028e5e  0000               add [bx+si],al
028e60  0000               add [bx+si],al
028e62  0000               add [bx+si],al
028e64  0000               add [bx+si],al
028e66  0000               add [bx+si],al
028e68  0000               add [bx+si],al
028e6a  0000               add [bx+si],al
028e6c  0000               add [bx+si],al
028e6e  321A               xor bl,[bp+si]
028e70  3427               xor al,0x27
028e72  331A               xor bx,[bp+si]
028e74  3427               xor al,0x27
028e76  391A               cmp [bp+si],bx
028e78  3427               xor al,0x27
028e7a  45                 inc bp
028e7b  1A34               sbb dh,[si]
028e7d  27                 daa
028e7e  50                 push ax
028e7f  1A34               sbb dh,[si]
028e81  27                 daa
028e82  321A               xor bl,[bp+si]
028e84  3427               xor al,0x27
028e86  0000               add [bx+si],al
028e88  0000               add [bx+si],al
028e8a  0000               add [bx+si],al
028e8c  0000               add [bx+si],al
028e8e  0000               add [bx+si],al
028e90  0000               add [bx+si],al
028e92  0000               add [bx+si],al
028e94  0000               add [bx+si],al
028e96  0000               add [bx+si],al
028e98  0000               add [bx+si],al
028e9a  0000               add [bx+si],al
028e9c  0000               add [bx+si],al
028e9e  0000               add [bx+si],al
028ea0  0000               add [bx+si],al
028ea2  0000               add [bx+si],al
028ea4  0000               add [bx+si],al
028ea6  0000               add [bx+si],al
028ea8  0000               add [bx+si],al
028eaa  0000               add [bx+si],al
028eac  0000               add [bx+si],al
028eae  0000               add [bx+si],al
028eb0  0000               add [bx+si],al
028eb2  0000               add [bx+si],al
028eb4  0000               add [bx+si],al
028eb6  0000               add [bx+si],al
028eb8  0000               add [bx+si],al
028eba  5C                 pop sp
028ebb  1A34               sbb dh,[si]
028ebd  27                 daa
028ebe  5D                 pop bp
028ebf  1A34               sbb dh,[si]
028ec1  27                 daa
028ec2  631A               arpl [bp+si],bx
028ec4  3427               xor al,0x27
028ec6  6F                 outsw
028ec7  1A34               sbb dh,[si]
028ec9  27                 daa
028eca  7A1A               jpe 0x28ee6
028ecc  3427               xor al,0x27
028ece  5C                 pop sp
028ecf  1A34               sbb dh,[si]
028ed1  27                 daa
028ed2  0000               add [bx+si],al
028ed4  0000               add [bx+si],al
028ed6  0000               add [bx+si],al
028ed8  0000               add [bx+si],al
028eda  0000               add [bx+si],al
028edc  0000               add [bx+si],al
028ede  0000               add [bx+si],al
028ee0  0000               add [bx+si],al
028ee2  0000               add [bx+si],al
028ee4  0000               add [bx+si],al
028ee6  0000               add [bx+si],al
028ee8  0000               add [bx+si],al
028eea  0000               add [bx+si],al
028eec  0000               add [bx+si],al
028eee  0000               add [bx+si],al
028ef0  0000               add [bx+si],al
028ef2  0000               add [bx+si],al
028ef4  0000               add [bx+si],al
028ef6  0000               add [bx+si],al
028ef8  0000               add [bx+si],al
028efa  0000               add [bx+si],al
028efc  0000               add [bx+si],al
028efe  0000               add [bx+si],al
028f00  0000               add [bx+si],al
028f02  0000               add [bx+si],al
028f04  0000               add [bx+si],al
028f06  861A               xchg bl,[bp+si]
028f08  3427               xor al,0x27
028f0a  871A               xchg bx,[bp+si]
028f0c  3427               xor al,0x27
028f0e  8D1A               lea bx,[bp+si]
028f10  3427               xor al,0x27
028f12  99                 cwd
028f13  1A34               sbb dh,[si]
028f15  27                 daa
028f16  A4                 movsb
028f17  1A34               sbb dh,[si]
028f19  27                 daa
028f1a  861A               xchg bl,[bp+si]
028f1c  3427               xor al,0x27
028f1e  0000               add [bx+si],al
028f20  0000               add [bx+si],al
028f22  0000               add [bx+si],al
028f24  0000               add [bx+si],al
028f26  0000               add [bx+si],al
028f28  0000               add [bx+si],al
028f2a  0000               add [bx+si],al
028f2c  0000               add [bx+si],al
028f2e  0000               add [bx+si],al
028f30  0000               add [bx+si],al
028f32  0000               add [bx+si],al
028f34  0000               add [bx+si],al
028f36  0000               add [bx+si],al
028f38  0000               add [bx+si],al
028f3a  0000               add [bx+si],al
028f3c  0000               add [bx+si],al
028f3e  0000               add [bx+si],al
028f40  0000               add [bx+si],al
028f42  0000               add [bx+si],al
028f44  0000               add [bx+si],al
028f46  0000               add [bx+si],al
028f48  0000               add [bx+si],al
028f4a  0000               add [bx+si],al
028f4c  0000               add [bx+si],al
028f4e  0000               add [bx+si],al
028f50  0000               add [bx+si],al
028f52  B01A               mov al,0x1a
028f54  3427               xor al,0x27
028f56  B11A               mov cl,0x1a
028f58  3427               xor al,0x27
028f5a  B71A               mov bh,0x1a
028f5c  3427               xor al,0x27
028f5e  C3                 ret
028f5f  1A34               sbb dh,[si]
028f61  27                 daa
028f62  CE                 into
028f63  1A34               sbb dh,[si]
028f65  27                 daa
028f66  B01A               mov al,0x1a
028f68  3427               xor al,0x27
028f6a  0000               add [bx+si],al
028f6c  0000               add [bx+si],al
028f6e  0000               add [bx+si],al
028f70  0000               add [bx+si],al
028f72  0000               add [bx+si],al
028f74  0000               add [bx+si],al
028f76  0000               add [bx+si],al
028f78  0000               add [bx+si],al
028f7a  0000               add [bx+si],al
028f7c  0000               add [bx+si],al
028f7e  0000               add [bx+si],al
028f80  0000               add [bx+si],al
028f82  0000               add [bx+si],al
028f84  0000               add [bx+si],al
028f86  0000               add [bx+si],al
028f88  0000               add [bx+si],al
028f8a  0000               add [bx+si],al
028f8c  0000               add [bx+si],al
028f8e  0000               add [bx+si],al
028f90  0000               add [bx+si],al
028f92  0000               add [bx+si],al
028f94  0000               add [bx+si],al
028f96  0000               add [bx+si],al
028f98  0000               add [bx+si],al
028f9a  0000               add [bx+si],al
028f9c  0000               add [bx+si],al
028f9e  DA1A               ficomp dword [bp+si]
028fa0  3427               xor al,0x27
028fa2  DB1A               fistp dword [bp+si]
028fa4  3427               xor al,0x27
028fa6  E11A               loope 0x8fc2
028fa8  3427               xor al,0x27
028faa  ED                 in ax,dx
028fab  1A34               sbb dh,[si]
028fad  27                 daa
028fae  F8                 clc
028faf  1A34               sbb dh,[si]
028fb1  27                 daa
028fb2  DA1A               ficomp dword [bp+si]
028fb4  3427               xor al,0x27
028fb6  0000               add [bx+si],al
028fb8  0000               add [bx+si],al
028fba  0000               add [bx+si],al
028fbc  0000               add [bx+si],al
028fbe  0000               add [bx+si],al
028fc0  0000               add [bx+si],al
028fc2  0000               add [bx+si],al
028fc4  0000               add [bx+si],al
028fc6  0000               add [bx+si],al
028fc8  0000               add [bx+si],al
028fca  0000               add [bx+si],al
028fcc  0000               add [bx+si],al
028fce  0000               add [bx+si],al
028fd0  0000               add [bx+si],al
028fd2  0000               add [bx+si],al
028fd4  0000               add [bx+si],al
028fd6  0000               add [bx+si],al
028fd8  0000               add [bx+si],al
028fda  0000               add [bx+si],al
028fdc  0000               add [bx+si],al
028fde  0000               add [bx+si],al
028fe0  0000               add [bx+si],al
028fe2  0000               add [bx+si],al
028fe4  0000               add [bx+si],al
028fe6  0000               add [bx+si],al
028fe8  0000               add [bx+si],al
028fea  041B               add al,0x1b
028fec  3427               xor al,0x27
028fee  051B34             add ax,0x341b
028ff1  27                 daa
028ff2  0B1B               or bx,[bp+di]
028ff4  3427               xor al,0x27
028ff6  17                 pop ss
028ff7  1B34               sbb si,[si]
028ff9  27                 daa
028ffa  221B               and bl,[bp+di]
028ffc  3427               xor al,0x27
028ffe  041B               add al,0x1b
029000  3427               xor al,0x27
029002  0000               add [bx+si],al
029004  0000               add [bx+si],al
029006  0000               add [bx+si],al
029008  0000               add [bx+si],al
02900a  0000               add [bx+si],al
02900c  0000               add [bx+si],al
02900e  0000               add [bx+si],al
029010  0000               add [bx+si],al
029012  0000               add [bx+si],al
029014  0000               add [bx+si],al
029016  0000               add [bx+si],al
029018  0000               add [bx+si],al
02901a  0000               add [bx+si],al
02901c  0000               add [bx+si],al
02901e  0000               add [bx+si],al
029020  0000               add [bx+si],al
029022  0000               add [bx+si],al
029024  0000               add [bx+si],al
029026  0000               add [bx+si],al
029028  0000               add [bx+si],al
02902a  0000               add [bx+si],al
02902c  0000               add [bx+si],al
02902e  0000               add [bx+si],al
029030  0000               add [bx+si],al
029032  0000               add [bx+si],al
029034  0000               add [bx+si],al
029036  0001               add [bx+di],al
029038  0101               add [bx+di],ax
02903a  0100               add [bx+si],ax
02903c  0001               add [bx+di],al
02903e  0101               add [bx+di],ax
029040  0000               add [bx+si],al
029042  0001               add [bx+di],al
029044  0100               add [bx+si],ax
029046  0000               add [bx+si],al
029048  0001               add [bx+di],al
02904a  0101               add [bx+di],ax
02904c  0100               add [bx+si],ax
02904e  0001               add [bx+di],al
029050  0101               add [bx+di],ax
029052  0100               add [bx+si],ax
029054  0001               add [bx+di],al
029056  0000               add [bx+si],al
029058  0000               add [bx+si],al
02905a  0000               add [bx+si],al
02905c  0200               add al,[bx+si]
02905e  050001             add ax,0x100
029061  0005               add [di],al
029063  0000               add [bx+si],al
029065  0003               add [bp+di],al
029067  0005               add [di],al
029069  0001               add [bx+di],al
02906b  0000               add [bx+si],al
02906d  0000               add [bx+si],al
02906f  0002               add [bp+si],al
029071  0019               add [bx+di],bl
029073  0000               add [bx+si],al
029075  0000               add [bx+si],al
029077  0001               add [bx+di],al
029079  0001               add [bx+di],al
02907b  0014               add [si],dl
02907d  0001               add [bx+di],al
02907f  000F               add [bx],cl
029081  0001               add [bx+di],al
029083  0001               add [bx+di],al
029085  000A               add [bp+si],cl
029087  0001               add [bx+di],al
029089  0003               add [bp+di],al
02908b  0001               add [bx+di],al
02908d  0000               add [bx+si],al
02908f  0000               add [bx+si],al
029091  0000               add [bx+si],al
029093  0000               add [bx+si],al
029095  0001               add [bx+di],al
029097  0002               add [bp+si],al
029099  0005               add [di],al
02909b  0001               add [bx+di],al
02909d  0005               add [di],al
02909f  0001               add [bx+di],al
0290a1  0003               add [bp+di],al
0290a3  0019               add [bx+di],bl
0290a5  0001               add [bx+di],al
0290a7  0000               add [bx+si],al
0290a9  0000               add [bx+si],al
0290ab  0002               add [bp+si],al
0290ad  0019               add [bx+di],bl
0290af  0000               add [bx+si],al
0290b1  0000               add [bx+si],al
0290b3  0001               add [bx+di],al
0290b5  0001               add [bx+di],al
0290b7  0014               add [si],dl
0290b9  0001               add [bx+di],al
0290bb  000F               add [bx],cl
0290bd  0001               add [bx+di],al
0290bf  0001               add [bx+di],al
0290c1  0014               add [si],dl
0290c3  0001               add [bx+di],al
0290c5  0003               add [bp+di],al
0290c7  0001               add [bx+di],al
0290c9  0000               add [bx+si],al
0290cb  0000               add [bx+si],al
0290cd  0000               add [bx+si],al
0290cf  0000               add [bx+si],al
0290d1  0001               add [bx+di],al
0290d3  0002               add [bp+si],al
0290d5  0009               add [bx+di],cl
0290d7  0001               add [bx+di],al
0290d9  0005               add [di],al
0290db  0001               add [bx+di],al
0290dd  0003               add [bp+di],al
0290df  0019               add [bx+di],bl
0290e1  0001               add [bx+di],al
0290e3  0000               add [bx+si],al
0290e5  0000               add [bx+si],al
0290e7  0002               add [bp+si],al
0290e9  0032               add [bp+si],dh
0290eb  0000               add [bx+si],al
0290ed  0000               add [bx+si],al
0290ef  0001               add [bx+di],al
0290f1  0001               add [bx+di],al
0290f3  0018               add [bx+si],bl
0290f5  0001               add [bx+di],al
0290f7  000F               add [bx],cl
0290f9  0001               add [bx+di],al
0290fb  0001               add [bx+di],al
0290fd  0014               add [si],dl
0290ff  0001               add [bx+di],al
029101  0003               add [bp+di],al
029103  0001               add [bx+di],al
029105  0000               add [bx+si],al
029107  0000               add [bx+si],al
029109  0000               add [bx+si],al
02910b  0000               add [bx+si],al
02910d  0001               add [bx+di],al
02910f  0002               add [bp+si],al
029111  0009               add [bx+di],cl
029113  0002               add [bp+si],al
029115  0009               add [bx+di],cl
029117  0001               add [bx+di],al
029119  0003               add [bp+di],al
02911b  004000             add [bx+si+0x0],al
02911e  0200               add al,[bx+si]
029120  0000               add [bx+si],al
029122  0000               add [bx+si],al
029124  0200               add al,[bx+si]
029126  3200               xor al,[bx+si]
029128  0000               add [bx+si],al
02912a  0000               add [bx+si],al
02912c  0100               add [bx+si],ax
02912e  0100               add [bx+si],ax
029130  1800               sbb [bx+si],al
029132  0200               add al,[bx+si]
029134  0F0001             sldt [bx+di]
029137  0001               add [bx+di],al
029139  0014               add [si],dl
02913b  0002               add [bp+si],al
02913d  0007               add [bx],al
02913f  0001               add [bx+di],al
029141  0000               add [bx+si],al
029143  0000               add [bx+si],al
029145  0000               add [bx+si],al
029147  0000               add [bx+si],al
029149  0001               add [bx+di],al
02914b  0002               add [bp+si],al
02914d  0009               add [bx+di],cl
02914f  0002               add [bp+si],al
029151  0009               add [bx+di],cl
029153  0001               add [bx+di],al
029155  0003               add [bp+di],al
029157  004000             add [bx+si+0x0],al
02915a  0200               add al,[bx+si]
02915c  0000               add [bx+si],al
02915e  0000               add [bx+si],al
029160  0200               add al,[bx+si]
029162  3200               xor al,[bx+si]
029164  0000               add [bx+si],al
029166  0000               add [bx+si],al
029168  0100               add [bx+si],ax
02916a  0100               add [bx+si],ax
02916c  1800               sbb [bx+si],al
02916e  0200               add al,[bx+si]
029170  0F0001             sldt [bx+di]
029173  0001               add [bx+di],al
029175  0018               add [bx+si],bl
029177  0002               add [bp+si],al
029179  000F               add [bx],cl
02917b  0001               add [bx+di],al
02917d  0000               add [bx+si],al
02917f  0000               add [bx+si],al
029181  0000               add [bx+si],al
029183  0000               add [bx+si],al
029185  0001               add [bx+di],al
029187  0002               add [bp+si],al
029189  000B               add [bp+di],cl
02918b  0002               add [bp+si],al
02918d  000D               add [di],cl
02918f  0001               add [bx+di],al
029191  0003               add [bp+di],al
029193  005100             add [bx+di+0x0],dl
029196  0200               add al,[bx+si]
029198  0000               add [bx+si],al
02919a  0100               add [bx+si],ax
02919c  0200               add al,[bx+si]
02919e  3200               xor al,[bx+si]
0291a0  0000               add [bx+si],al
0291a2  0000               add [bx+si],al
0291a4  0100               add [bx+si],ax
0291a6  0100               add [bx+si],ax
0291a8  3200               xor al,[bx+si]
0291aa  0200               add al,[bx+si]
0291ac  0F0001             sldt [bx+di]
0291af  0001               add [bx+di],al
0291b1  0018               add [bx+si],bl
0291b3  0002               add [bp+si],al
0291b5  000F               add [bx],cl
0291b7  0001               add [bx+di],al
0291b9  0000               add [bx+si],al
0291bb  0000               add [bx+si],al
0291bd  0000               add [bx+si],al
0291bf  0000               add [bx+si],al
0291c1  0001               add [bx+di],al
0291c3  0002               add [bp+si],al
0291c5  000B               add [bp+di],cl
0291c7  0002               add [bp+si],al
0291c9  000D               add [di],cl
0291cb  0001               add [bx+di],al
0291cd  0003               add [bp+di],al
0291cf  005100             add [bx+di+0x0],dl
0291d2  0200               add al,[bx+si]
0291d4  0000               add [bx+si],al
0291d6  0100               add [bx+si],ax
0291d8  0200               add al,[bx+si]
0291da  3200               xor al,[bx+si]
0291dc  0000               add [bx+si],al
0291de  0000               add [bx+si],al
0291e0  0100               add [bx+si],ax
0291e2  0100               add [bx+si],ax
0291e4  3200               xor al,[bx+si]
0291e6  0200               add al,[bx+si]
0291e8  0F0001             sldt [bx+di]
0291eb  0001               add [bx+di],al
0291ed  0032               add [bp+si],dh
0291ef  0002               add [bp+si],al
0291f1  000F               add [bx],cl
0291f3  0001               add [bx+di],al
0291f5  0000               add [bx+si],al
0291f7  0000               add [bx+si],al
0291f9  0000               add [bx+si],al
0291fb  0000               add [bx+si],al
0291fd  0001               add [bx+di],al
0291ff  0002               add [bp+si],al
029201  000C               add [si],cl
029203  0002               add [bp+si],al
029205  000D               add [di],cl
029207  0001               add [bx+di],al
029209  0003               add [bp+di],al
02920b  006300             add [bp+di+0x0],ah
02920e  0200               add al,[bx+si]
029210  0000               add [bx+si],al
029212  0100               add [bx+si],ax
029214  0200               add al,[bx+si]
029216  6300               arpl [bx+si],ax
029218  0000               add [bx+si],al
02921a  0000               add [bx+si],al
02921c  0100               add [bx+si],ax
02921e  0100               add [bx+si],ax
029220  3200               xor al,[bx+si]
029222  0200               add al,[bx+si]
029224  0F0001             sldt [bx+di]
029227  0001               add [bx+di],al
029229  0032               add [bp+si],dh
02922b  0002               add [bp+si],al
02922d  000F               add [bx],cl
02922f  0001               add [bx+di],al
029231  0000               add [bx+si],al
029233  0000               add [bx+si],al
029235  0000               add [bx+si],al
029237  0000               add [bx+si],al
029239  0001               add [bx+di],al
02923b  0002               add [bp+si],al
02923d  000C               add [si],cl
02923f  0002               add [bp+si],al
029241  0012               add [bp+si],dl
029243  0001               add [bx+di],al
029245  0003               add [bp+di],al
029247  006300             add [bp+di+0x0],ah
02924a  0200               add al,[bx+si]
02924c  0000               add [bx+si],al
02924e  0100               add [bx+si],ax
029250  0200               add al,[bx+si]
029252  6300               arpl [bx+si],ax
029254  0000               add [bx+si],al
029256  0000               add [bx+si],al
029258  0100               add [bx+si],ax
02925a  0100               add [bx+si],ax
02925c  3200               xor al,[bx+si]
02925e  0200               add al,[bx+si]
029260  0F0001             sldt [bx+di]
029263  0001               add [bx+di],al
029265  0032               add [bp+si],dh
029267  0002               add [bp+si],al
029269  000F               add [bx],cl
02926b  0001               add [bx+di],al
02926d  0000               add [bx+si],al
02926f  0000               add [bx+si],al
029271  0000               add [bx+si],al
029273  0000               add [bx+si],al
029275  0001               add [bx+di],al
029277  0002               add [bp+si],al
029279  0014               add [si],dl
02927b  0002               add [bp+si],al
02927d  0014               add [si],dl
02927f  0001               add [bx+di],al
029281  0003               add [bp+di],al
029283  006300             add [bp+di+0x0],ah
029286  0200               add al,[bx+si]
029288  0000               add [bx+si],al
02928a  0100               add [bx+si],ax
02928c  0200               add al,[bx+si]
02928e  C7000000           mov word [bx+si],0x0
029292  0000               add [bx+si],al
029294  0100               add [bx+si],ax
029296  0100               add [bx+si],ax
029298  3200               xor al,[bx+si]
02929a  0200               add al,[bx+si]
02929c  0F0001             sldt [bx+di]
02929f  0001               add [bx+di],al
0292a1  0032               add [bp+si],dh
0292a3  0002               add [bp+si],al
0292a5  000F               add [bx],cl
0292a7  0001               add [bx+di],al
0292a9  0000               add [bx+si],al
0292ab  0000               add [bx+si],al
0292ad  0000               add [bx+si],al
0292af  0000               add [bx+si],al
0292b1  0001               add [bx+di],al
0292b3  0002               add [bp+si],al
0292b5  0014               add [si],dl
0292b7  0002               add [bp+si],al
0292b9  0032               add [bp+si],dh
0292bb  0001               add [bx+di],al
0292bd  0003               add [bp+di],al
0292bf  006300             add [bp+di+0x0],ah
0292c2  0200               add al,[bx+si]
0292c4  0000               add [bx+si],al
0292c6  0100               add [bx+si],ax
0292c8  0200               add al,[bx+si]
0292ca  C7000000           mov word [bx+si],0x0
0292ce  0000               add [bx+si],al
0292d0  0100               add [bx+si],ax
0292d2  0100               add [bx+si],ax
0292d4  3200               xor al,[bx+si]
0292d6  0200               add al,[bx+si]
0292d8  0F0001             sldt [bx+di]
0292db  0001               add [bx+di],al
0292dd  0032               add [bp+si],dh
0292df  0002               add [bp+si],al
0292e1  000F               add [bx],cl
0292e3  0001               add [bx+di],al
0292e5  0000               add [bx+si],al
0292e7  0000               add [bx+si],al
0292e9  0000               add [bx+si],al
0292eb  0000               add [bx+si],al
0292ed  0000               add [bx+si],al
0292ef  0000               add [bx+si],al
0292f1  0000               add [bx+si],al
0292f3  0000               add [bx+si],al
0292f5  0000               add [bx+si],al
0292f7  0000               add [bx+si],al
0292f9  0000               add [bx+si],al
0292fb  0000               add [bx+si],al
0292fd  0000               add [bx+si],al
0292ff  0000               add [bx+si],al
029301  0000               add [bx+si],al
029303  0000               add [bx+si],al
029305  0000               add [bx+si],al
029307  0000               add [bx+si],al
029309  0000               add [bx+si],al
02930b  0000               add [bx+si],al
02930d  0000               add [bx+si],al
02930f  0000               add [bx+si],al
029311  0000               add [bx+si],al
029313  0000               add [bx+si],al
029315  0000               add [bx+si],al
029317  0000               add [bx+si],al
029319  0000               add [bx+si],al
02931b  0000               add [bx+si],al
02931d  0000               add [bx+si],al
02931f  0000               add [bx+si],al
029321  0000               add [bx+si],al
029323  0000               add [bx+si],al
029325  0000               add [bx+si],al
029327  0000               add [bx+si],al
029329  0001               add [bx+di],al
02932b  0003               add [bp+di],al
02932d  0032               add [bp+si],dh
02932f  0002               add [bp+si],al
029331  000A               add [bp+si],cl
029333  0001               add [bx+di],al
029335  0003               add [bp+di],al
029337  006300             add [bp+di+0x0],ah
02933a  0200               add al,[bx+si]
02933c  0000               add [bx+si],al
02933e  0100               add [bx+si],ax
029340  0200               add al,[bx+si]
029342  C7000000           mov word [bx+si],0x0
029346  0000               add [bx+si],al
029348  0100               add [bx+si],ax
02934a  0100               add [bx+si],ax
02934c  3200               xor al,[bx+si]
02934e  0200               add al,[bx+si]
029350  0F0001             sldt [bx+di]
029353  0001               add [bx+di],al
029355  0032               add [bp+si],dh
029357  0002               add [bp+si],al
029359  000F               add [bx],cl
02935b  0001               add [bx+di],al
02935d  0000               add [bx+si],al
02935f  0000               add [bx+si],al
029361  0000               add [bx+si],al
029363  0000               add [bx+si],al
029365  0002               add [bp+si],al
029367  0014               add [si],dl
029369  0003               add [bp+di],al
02936b  006300             add [bp+di+0x0],ah
02936e  0200               add al,[bx+si]
029370  C7000100           mov word [bx+si],0x1
029374  3200               xor al,[bx+si]
029376  0100               add [bx+si],ax
029378  3200               xor al,[bx+si]
02937a  0000               add [bx+si],al
02937c  0000               add [bx+si],al
02937e  FC                 cld
02937f  2234               and dh,[si]
029381  27                 daa
029382  FD                 std
029383  2234               and dh,[si]
029385  27                 daa
029386  0E                 push cs
029387  2334               and si,[si]
029389  27                 daa
02938a  2323               and sp,[bp+di]
02938c  3427               xor al,0x27
02938e  3423               xor al,0x23
029390  3427               xor al,0x27
029392  49                 dec cx
029393  2334               and si,[si]
029395  27                 daa
029396  5A                 pop dx
029397  2334               and si,[si]
029399  27                 daa
02939a  6F                 outsw
02939b  2334               and si,[si]
02939d  27                 daa
02939e  802334             and byte [bp+di],0x34
0293a1  27                 daa
0293a2  95                 xchg ax,bp
0293a3  2334               and si,[si]
0293a5  27                 daa
0293a6  A6                 cmpsb
0293a7  2334               and si,[si]
0293a9  27                 daa
0293aa  BB2334             mov bx,0x3423
0293ad  27                 daa
0293ae  D123               shl word [bp+di],1
0293b0  3427               xor al,0x27
0293b2  0031               add [bx+di],dh
0293b4  3233               xor dh,[bp+di]
0293b6  3435               xor al,0x35
0293b8  3637               ss aaa
0293ba  3839               cmp [bx+di],bh
0293bc  3000               xor [bx+si],al
0293be  55                 push bp
0293bf  7365               jnc 0x29426
0293c1  204172             and [bx+di+0x72],al
0293c4  726F               jc 0x29435
0293c6  7773               ja 0x2943b
0293c8  20746F             and [si+0x6f],dh
0293cb  206D6F             and [di+0x6f],ch
0293ce  7665               jna 0x29435
0293d0  2C20               sub al,0x20
0293d2  53                 push bx
0293d3  7061               jo 0x29436
0293d5  636520             arpl [di+0x20],sp
0293d8  42                 inc dx
0293d9  61                 popa
0293da  7220               jc 0x293fc
0293dc  746F               jz 0x2944d
0293de  206368             and [bp+di+0x68],ah
0293e1  61                 popa
0293e2  6E                 outsb
0293e3  67652E0A5072       or dl,[cs:eax+0x72]
0293e9  657373             gs jnc 0x945f
0293ec  20456E             and [di+0x6e],al
0293ef  7465               jz 0x29456
0293f1  7220               jc 0x29413
0293f3  746F               jz 0x29464
0293f5  206163             and [bx+di+0x63],ah
0293f8  636570             arpl [di+0x70],sp
0293fb  7420               jz 0x2941d
0293fd  636861             arpl [bx+si+0x61],bp
029400  6E                 outsb
029401  6765732E           gs jnc 0x9433
029405  0A4573             or al,[di+0x73]
029408  636170             arpl [bx+di+0x70],sp
02940b  653A20             cmp ah,[gs:bx+si]
02940e  43                 inc bx
02940f  61                 popa
029410  6E                 outsb
029411  63656C             arpl [di+0x6c],sp
029414  206368             and [bp+di+0x68],ah
029417  61                 popa
029418  6E                 outsb
029419  67657300           gs jnc 0x941d
02941d  54                 push sp
02941e  7970               jns 0x29490
029420  65206E75           and [gs:bp+0x75],ch
029424  6D                 insw
029425  626572             bound sp,[di+0x72]
029428  2C20               sub al,0x20
02942a  7468               jz 0x29494
02942c  656E               gs outsb
02942e  207072             and [bx+si+0x72],dh
029431  657373             gs jnc 0x94a7
029434  20456E             and [di+0x6e],al
029437  7465               jz 0x2949e
029439  722E               jc 0x29469
02943b  0A4573             or al,[di+0x73]
02943e  636170             arpl [bx+di+0x70],sp
029441  653A20             cmp ah,[gs:bx+si]
029444  43                 inc bx
029445  61                 popa
029446  6E                 outsb
029447  63656C             arpl [di+0x6c],sp
02944a  206368             and [bp+di+0x68],ah
02944d  61                 popa
02944e  6E                 outsb
02944f  6765730A           gs jnc 0x945d
029453  0000               add [bx+si],al
029455  000A               add [bp+si],cl
029457  0003               add [bp+di],al
029459  0001               add [bx+di],al
02945b  007220             add [bp+si+0x20],dh
02945e  3427               xor al,0x27
029460  7320               jnc 0x29482
029462  3427               xor al,0x27
029464  0000               add [bx+si],al
029466  0000               add [bx+si],al
029468  FF00               inc word [bx+si]
02946a  0A5468             or dl,[si+0x68]
02946d  65206C6F           and [gs:si+0x6f],ch
029471  7720               ja 0x29493
029473  6C                 insb
029474  696D697420         imul bp,[di+0x69],word 0x2074
029479  6D                 insw
02947a  7573               jnz 0x294ef
02947c  7420               jz 0x2949e
02947e  626520             bound sp,[di+0x20]
029481  657175             gs jno 0x94f9
029484  61                 popa
029485  6C                 insb
029486  20746F             and [si+0x6f],dh
029489  0A6F72             or ch,[bx+0x72]
02948c  206C65             and [si+0x65],ch
02948f  7373               jnc 0x29504
029491  207468             and [si+0x68],dh
029494  61                 popa
029495  6E                 outsb
029496  207468             and [si+0x68],dh
029499  65207570           and [gs:di+0x70],dh
02949d  7065               jo 0x29504
02949f  7220               jc 0x294c1
0294a1  6C                 insb
0294a2  696D69742E         imul bp,[di+0x69],word 0x2e74
0294a7  200A               and [bp+si],cl
0294a9  000A               add [bp+si],cl
0294ab  41                 inc cx
0294ac  7420               jz 0x294ce
0294ae  6C                 insb
0294af  6561               gs popa
0294b1  7374               jnc 0x29527
0294b3  206F6E             and [bx+0x6e],ch
0294b6  65206F70           and [gs:bx+0x70],ch
0294ba  657261             gs jc 0x951e
0294bd  7469               jz 0x29528
0294bf  6F                 outsw
0294c0  6E                 outsb
0294c1  206D75             and [di+0x75],ch
0294c4  7374               jnc 0x2953a
0294c6  206265             and [bp+si+0x65],ah
0294c9  0A7365             or dh,[bp+di+0x65]
0294cc  7420               jz 0x294ee
0294ce  746F               jz 0x2953f
0294d0  2022               and [bp+si],ah
0294d2  6F                 outsw
0294d3  6E                 outsb
0294d4  222E2020           and ch,[0x2020]
0294d8  2020               and [bx+si],ah
0294da  2020               and [bx+si],ah
0294dc  2020               and [bx+si],ah
0294de  2020               and [bx+si],ah
0294e0  2020               and [bx+si],ah
0294e2  2020               and [bx+si],ah
0294e4  2020               and [bx+si],ah
0294e6  2020               and [bx+si],ah
0294e8  0A00               or al,[bx+si]
0294ea  20FB               and bl,bh
0294ec  0000               add [bx+si],al
0294ee  4F                 dec di
0294ef  2434               and al,0x34
0294f1  27                 daa
0294f2  50                 push ax
0294f3  2434               and al,0x34
0294f5  27                 daa
0294f6  56                 push si
0294f7  2434               and al,0x34
0294f9  27                 daa
0294fa  5C                 pop sp
0294fb  2434               and al,0x34
0294fd  27                 daa
0294fe  6224               bound sp,[si]
029500  3427               xor al,0x27
029502  682434             push word 0x3424
029505  27                 daa
029506  46                 inc si
029507  313A               xor [bp+si],di
029509  204865             and [bx+si+0x65],cl
02950c  6C                 insb
02950d  7020               jo 0x2952f
02950f  000A               add [bp+si],cl
029511  59                 pop cx
029512  6F                 outsw
029513  7520               jnz 0x29535
029515  686176             push word 0x7661
029518  65207365           and [gs:bp+di+0x65],dh
02951c  6C                 insb
02951d  65637465           arpl [gs:si+0x65],si
029521  64206E6F           and [fs:bp+0x6f],ch
029525  206761             and [bx+0x61],ah
029528  6D                 insw
029529  65732E             gs jnc 0x955a
02952c  2020               and [bx+si],ah
02952e  2020               and [bx+si],ah
029530  200A               and [bp+si],cl
029532  50                 push ax
029533  6C                 insb
029534  6561               gs popa
029536  7365               jnc 0x2959d
029538  207365             and [bp+di+0x65],dh
02953b  6C                 insb
02953c  65637420           arpl [gs:si+0x20],si
029540  61                 popa
029541  7420               jz 0x29563
029543  6C                 insb
029544  6561               gs popa
029546  7374               jnc 0x295bc
029548  206F6E             and [bx+0x6e],ch
02954b  65206761           and [gs:bx+0x61],ah
02954f  6D                 insw
029550  652E0A00           or al,[cs:bx+si]
029554  0100               add [bx+si],ax
029556  0000               add [bx+si],al
029558  FC                 cld
029559  BB20C8             mov bx,0xc820
02955c  D000               rol byte [bx+si],1
02955e  59                 pop cx
02955f  6F                 outsw
029560  7520               jnz 0x29582
029562  61                 popa
029563  7265               jc 0x295ca
029565  206162             and [bx+di+0x62],ah
029568  6F                 outsw
029569  7574               jnz 0x295df
02956b  20746F             and [si+0x6f],dh
02956e  205045             and [bx+si+0x45],dl
029571  52                 push dx
029572  4D                 dec bp
029573  41                 inc cx
029574  4E                 dec si
029575  45                 inc bp
029576  4E                 dec si
029577  54                 push sp
029578  4C                 dec sp
029579  59                 pop cx
02957a  206465             and [si+0x65],ah
02957d  6C                 insb
02957e  657465             gs jz 0x95e6
029581  20414C             and [bx+di+0x4c],al
029584  4C                 dec sp
029585  0A6F66             or ch,[bx+0x66]
029588  207468             and [si+0x68],dh
02958b  6520656E           and [gs:di+0x6e],ah
02958f  7472               jz 0x29603
029591  6965732066         imul sp,[di+0x73],word 0x6620
029596  726F               jc 0x29607
029598  6D                 insw
029599  20414C             and [bx+di+0x4c],al
02959c  4C                 dec sp
02959d  206F66             and [bx+0x66],ch
0295a0  207468             and [si+0x68],dh
0295a3  65204861           and [gs:bx+si+0x61],cl
0295a7  6C                 insb
0295a8  6C                 insb
0295a9  206F66             and [bx+0x66],ch
0295ac  200A               and [bp+si],cl
0295ae  46                 inc si
0295af  61                 popa
0295b0  6D                 insw
0295b1  65206C69           and [gs:si+0x69],ch
0295b5  7374               jnc 0x2962b
0295b7  732E               jnc 0x295e7
0295b9  2020               and [bx+si],ah
0295bb  2020               and [bx+si],ah
0295bd  2020               and [bx+si],ah
0295bf  2020               and [bx+si],ah
0295c1  2020               and [bx+si],ah
0295c3  2020               and [bx+si],ah
0295c5  2020               and [bx+si],ah
0295c7  2020               and [bx+si],ah
0295c9  2020               and [bx+si],ah
0295cb  2020               and [bx+si],ah
0295cd  2020               and [bx+si],ah
0295cf  2020               and [bx+si],ah
0295d1  2020               and [bx+si],ah
0295d3  2020               and [bx+si],ah
0295d5  0A0A               or cl,[bp+si]
0295d7  44                 inc sp
0295d8  6F                 outsw
0295d9  20796F             and [bx+di+0x6f],bh
0295dc  7520               jnz 0x295fe
0295de  7265               jc 0x29645
0295e0  61                 popa
0295e1  6C                 insb
0295e2  6C                 insb
0295e3  7920               jns 0x29605
0295e5  7761               ja 0x29648
0295e7  6E                 outsb
0295e8  7420               jz 0x2960a
0295ea  746F               jz 0x2965b
0295ec  20646F             and [si+0x6f],ah
0295ef  207468             and [si+0x68],dh
0295f2  69733F2020         imul si,[bp+di+0x3f],word 0x2020
0295f7  2020               and [bx+si],ah
0295f9  2020               and [bx+si],ah
0295fb  2020               and [bx+si],ah
0295fd  200A               and [bp+si],cl
0295ff  0A0A               or cl,[bp+si]
029601  0A0A               or cl,[bp+si]
029603  007900             add [bx+di+0x0],bh
029606  69007900           imul ax,[bx+si],word 0x79
02960a  9B0000             wait add [bx+si],al
02960d  0000               add [bx+si],al
02960f  001B               add [bp+di],bl
029611  0DFD00             or ax,0xfd
029614  0000               add [bx+si],al
029616  0000               add [bx+si],al
029618  3200               xor al,[bx+si]
02961a  0000               add [bx+si],al
02961c  0000               add [bx+si],al
02961e  204572             and [di+0x72],al
029621  61                 popa
029622  7365               jnc 0x29689
029624  20414C             and [bx+di+0x4c],al
029627  4C                 dec sp
029628  204C69             and [si+0x69],cl
02962b  7374               jnc 0x296a1
02962d  7320               jnc 0x2964f
02962f  0001               add [bx+di],al
029631  0020               add [bx+si],ah
029633  004900             add [bx+di+0x0],cl
029636  50                 push ax
029637  0000               add [bx+si],al
029639  0000               add [bx+si],al
02963b  0000               add [bx+si],al
02963d  2033               and [bp+di],dh
02963f  7264               jc 0x296a5
029641  204772             and [bx+0x72],al
029644  61                 popa
029645  6465204561         and [gs:di+0x61],al
02964a  7379               jnc 0x296c5
02964c  2000               and [bx+si],al
02964e  2033               and [bp+di],dh
029650  7264               jc 0x296b6
029652  204772             and [bx+0x72],al
029655  61                 popa
029656  6465204164         and [gs:bx+di+0x64],al
02965b  7661               jna 0x296be
02965d  6E                 outsb
02965e  636564             arpl [di+0x64],sp
029661  2000               and [bx+si],al
029663  2034               and [si],dh
029665  7468               jz 0x296cf
029667  204772             and [bx+0x72],al
02966a  61                 popa
02966b  6465204561         and [gs:di+0x61],al
029670  7379               jnc 0x296eb
029672  2000               and [bx+si],al
029674  2034               and [si],dh
029676  7468               jz 0x296e0
029678  204772             and [bx+0x72],al
02967b  61                 popa
02967c  6465204164         and [gs:bx+di+0x64],al
029681  7661               jna 0x296e4
029683  6E                 outsb
029684  636564             arpl [di+0x64],sp
029687  2000               and [bx+si],al
029689  2035               and [di],dh
02968b  7468               jz 0x296f5
02968d  204772             and [bx+0x72],al
029690  61                 popa
029691  6465204561         and [gs:di+0x61],al
029696  7379               jnc 0x29711
029698  2000               and [bx+si],al
02969a  2035               and [di],dh
02969c  7468               jz 0x29706
02969e  204772             and [bx+0x72],al
0296a1  61                 popa
0296a2  6465204164         and [gs:bx+di+0x64],al
0296a7  7661               jna 0x2970a
0296a9  6E                 outsb
0296aa  636564             arpl [di+0x64],sp
0296ad  2000               and [bx+si],al
0296af  20367468           and [0x6874],dh
0296b3  204772             and [bx+0x72],al
0296b6  61                 popa
0296b7  6465204561         and [gs:di+0x61],al
0296bc  7379               jnc 0x29737
0296be  2000               and [bx+si],al
0296c0  20367468           and [0x6874],dh
0296c4  204772             and [bx+0x72],al
0296c7  61                 popa
0296c8  6465204164         and [gs:bx+di+0x64],al
0296cd  7661               jna 0x29730
0296cf  6E                 outsb
0296d0  636564             arpl [di+0x64],sp
0296d3  2000               and [bx+si],al
0296d5  2037               and [bx],dh
0296d7  7468               jz 0x29741
0296d9  204772             and [bx+0x72],al
0296dc  61                 popa
0296dd  6465204561         and [gs:di+0x61],al
0296e2  7379               jnc 0x2975d
0296e4  2000               and [bx+si],al
0296e6  2037               and [bx],dh
0296e8  7468               jz 0x29752
0296ea  204772             and [bx+0x72],al
0296ed  61                 popa
0296ee  6465204164         and [gs:bx+di+0x64],al
0296f3  7661               jna 0x29756
0296f5  6E                 outsb
0296f6  636564             arpl [di+0x64],sp
0296f9  2000               and [bx+si],al
0296fb  2038               and [bx+si],bh
0296fd  7468               jz 0x29767
0296ff  204772             and [bx+0x72],al
029702  61                 popa
029703  646520616E         and [gs:bx+di+0x6e],ah
029708  64204162           and [fs:bx+di+0x62],al
02970c  6F                 outsw
02970d  7665               jna 0x29774
02970f  2000               and [bx+si],al
029711  004D6F             add [di+0x6f],cl
029714  646966792052       imul sp,[fs:bp+0x79],word 0x5220
02971a  61                 popa
02971b  6E                 outsb
02971c  67653A00           cmp al,[gs:eax]
029720  41                 inc cx
029721  6C                 insb
029722  6C                 insb
029723  6F                 outsw
029724  7761               ja 0x29787
029726  626C65             bound bp,[si+0x65]
029729  207261             and [bp+si+0x61],dh
02972c  6E                 outsb
02972d  67653A20           cmp ah,[gs:eax]
029731  0020               add [bx+si],ah
029733  2D2000             sub ax,0x20
029736  43                 inc bx
029737  7572               jnz 0x297ab
029739  7265               jc 0x297a0
02973b  6E                 outsb
02973c  7420               jz 0x2975e
02973e  6C                 insb
02973f  6F                 outsw
029740  7765               ja 0x297a7
029742  7220               jc 0x29764
029744  6C                 insb
029745  696D69743A         imul bp,[di+0x69],word 0x3a74
02974a  00456E             add [di+0x6e],al
02974d  7465               jz 0x297b4
02974f  7220               jc 0x29771
029751  6E                 outsb
029752  657720             gs ja 0x9775
029755  6C                 insb
029756  6F                 outsw
029757  7765               ja 0x297be
029759  7220               jc 0x2977b
02975b  6C                 insb
02975c  696D69743A         imul bp,[di+0x69],word 0x3a74
029761  004375             add [bp+di+0x75],al
029764  7272               jc 0x297d8
029766  656E               gs outsb
029768  7420               jz 0x2978a
02976a  7570               jnz 0x297dc
02976c  7065               jo 0x297d3
02976e  7220               jc 0x29790
029770  6C                 insb
029771  696D69743A         imul bp,[di+0x69],word 0x3a74
029776  2000               and [bx+si],al
029778  45                 inc bp
029779  6E                 outsb
02977a  7465               jz 0x297e1
02977c  7220               jc 0x2979e
02977e  6E                 outsb
02977f  657720             gs ja 0x97a2
029782  7570               jnz 0x297f4
029784  7065               jo 0x297eb
029786  7220               jc 0x297a8
029788  6C                 insb
029789  696D69743A         imul bp,[di+0x69],word 0x3a74
02978e  0000               add [bx+si],al
029790  206F66             and [bx+0x66],ch
029793  662000             o32 and [bx+si],al
029796  206F66             and [bx+0x66],ch
029799  662000             o32 and [bx+si],al
02979c  206F66             and [bx+0x66],ch
02979f  662000             o32 and [bx+si],al
0297a2  206F66             and [bx+0x66],ch
0297a5  662000             o32 and [bx+si],al
0297a8  004D6F             add [di+0x6f],cl
0297ab  64696679204F       imul sp,[fs:bp+0x79],word 0x4f20
0297b1  7468               jz 0x2981b
0297b3  65723A             gs jc 0x97f0
0297b6  004F70             add [bx+0x70],cl
0297b9  657261             gs jc 0x981d
0297bc  7469               jz 0x29827
0297be  6F                 outsw
0297bf  6E                 outsb
0297c0  005573             add [di+0x73],dl
0297c3  65004164           add [gs:bx+di+0x64],al
0297c7  646974696F6E       imul si,[fs:si+0x69],word 0x6e6f
0297cd  2028               and [bx+si],ch
0297cf  2002               and [bp+si],al
0297d1  2029               and [bx+di],ch
0297d3  005375             add [bp+di+0x75],dl
0297d6  627472             bound si,[si+0x72]
0297d9  61                 popa
0297da  637469             arpl [si+0x69],si
0297dd  6F                 outsw
0297de  6E                 outsb
0297df  2028               and [bx+si],ch
0297e1  2004               and [si],al
0297e3  2029               and [bx+di],ch
0297e5  004D75             add [di+0x75],cl
0297e8  6C                 insb
0297e9  7469               jz 0x29854
0297eb  706C               jo 0x29859
0297ed  6963617469         imul sp,[bp+di+0x61],word 0x6974
0297f2  6F                 outsw
0297f3  6E                 outsb
0297f4  2028               and [bx+si],ch
0297f6  20062029           and [0x2920],al
0297fa  004469             add [si+0x69],al
0297fd  7669               jna 0x29868
0297ff  7369               jnc 0x2986a
029801  6F                 outsw
029802  6E                 outsb
029803  2028               and [bx+si],ch
029805  2008               and [bx+si],cl
029807  2029               and [bx+di],ch
029809  0020               add [bx+si],ah
02980b  6F                 outsw
02980c  6E                 outsb
02980d  2000               and [bx+si],al
02980f  206F66             and [bx+0x66],ch
029812  662000             o32 and [bx+si],al
029815  53                 push bx
029816  657420             gs jz 0x9839
029819  43                 inc bx
02981a  6F                 outsw
02981b  6E                 outsb
02981c  7465               jz 0x29883
02981e  6E                 outsb
02981f  7400               jz 0x29821
029821  43                 inc bx
029822  7572               jnz 0x29896
029824  7265               jc 0x2988b
029826  6E                 outsb
029827  7420               jz 0x29849
029829  44                 inc sp
02982a  6966666963         imul sp,[bp+0x66],word 0x6369
02982f  756C               jnz 0x2989d
029831  7479               jz 0x298ac
029833  3A00               cmp al,[bx+si]
029835  47                 inc di
029836  61                 popa
029837  6D                 insw
029838  65005573           add [gs:di+0x73],dl
02983c  652000             and [gs:bx+si],al
02983f  205261             and [bp+si+0x61],dl
029842  6E                 outsb
029843  67652000           and [gs:eax],al
029847  53                 push bx
029848  657175             gs jno 0x98c0
02984b  656E               gs outsb
02984d  636520             arpl [di+0x20],sp
029850  004F74             add [bx+0x74],cl
029853  686572             push word 0x7265
029856  004D75             add [di+0x75],cl
029859  6C                 insb
02985a  7469               jz 0x298c5
02985c  706C               jo 0x298ca
02985e  657300             gs jnc 0x9861
029861  46                 inc si
029862  61                 popa
029863  63746F             arpl [si+0x6f],si
029866  7273               jc 0x298db
029868  005072             add [bx+si+0x72],dl
02986b  696D657300         imul bp,[di+0x65],word 0x73
029870  45                 inc bp
029871  7175               jno 0x298e8
029873  61                 popa
029874  6C                 insb
029875  6974790049         imul si,[si+0x79],word 0x4900
02987a  6E                 outsb
02987b  657175             gs jno 0x98f3
02987e  61                 popa
02987f  6C                 insb
029880  6974790043         imul si,[si+0x79],word 0x4300
029885  68616C             push word 0x6c61
029888  6C                 insb
029889  656E               gs outsb
02988b  6765004572         add [gs:ebp+0x72],al
029890  61                 popa
029891  7365               jnc 0x298f8
029893  204861             and [bx+si+0x61],cl
029896  6C                 insb
029897  6C                 insb
029898  206F66             and [bx+0x66],ch
02989b  204661             and [bp+0x61],al
02989e  6D                 insw
02989f  653A20             cmp ah,[gs:bx+si]
0298a2  41                 inc cx
0298a3  4C                 dec sp
0298a4  4C                 dec sp
0298a5  206C69             and [si+0x69],ch
0298a8  7374               jnc 0x2991e
0298aa  7300               jnc 0x298ac
0298ac  55                 push bp
0298ad  7365               jnc 0x29914
0298af  204172             and [bx+di+0x72],al
0298b2  726F               jc 0x29923
0298b4  7773               ja 0x29929
0298b6  20746F             and [si+0x6f],dh
0298b9  206D6F             and [di+0x6f],ch
0298bc  7665               jna 0x29923
0298be  2C20               sub al,0x20
0298c0  7468               jz 0x2992a
0298c2  656E               gs outsb
0298c4  207072             and [bx+si+0x72],dh
0298c7  657373             gs jnc 0x993d
0298ca  20456E             and [di+0x6e],al
0298cd  7465               jz 0x29934
0298cf  722E               jc 0x298ff
0298d1  0A4573             or al,[di+0x73]
0298d4  636170             arpl [bx+di+0x70],sp
0298d7  653A20             cmp ah,[gs:bx+si]
0298da  43                 inc bx
0298db  61                 popa
0298dc  6E                 outsb
0298dd  63656C             arpl [di+0x6c],sp
0298e0  000A               add [bp+si],cl
0298e2  41                 inc cx
0298e3  6C                 insb
0298e4  6C                 insb
0298e5  6F                 outsw
0298e6  7761               ja 0x29949
0298e8  626C65             bound bp,[si+0x65]
0298eb  207261             and [bp+si+0x61],dh
0298ee  6E                 outsb
0298ef  67653A20           cmp ah,[gs:eax]
0298f3  0020               add [bx+si],ah
0298f5  2D2000             sub ax,0x20
0298f8  0A0A               or cl,[bp+si]
0298fa  54                 push sp
0298fb  686520             push word 0x2065
0298fe  7661               jna 0x29961
029900  6C                 insb
029901  7565               jnz 0x29968
029903  20656E             and [di+0x6e],ah
029906  7465               jz 0x2996d
029908  7265               jc 0x2996f
02990a  642020             and [fs:bx+si],ah
02990d  2020               and [bx+si],ah
02990f  2020               and [bx+si],ah
029911  0A6D75             or ch,[di+0x75]
029914  7374               jnc 0x2998a
029916  206265             and [bp+si+0x65],ah
029919  20696E             and [bx+di+0x6e],ch
02991c  207468             and [si+0x68],dh
02991f  6973207261         imul si,[bp+di+0x20],word 0x6172
029924  6E                 outsb
029925  67652E200A         and [cs:edx],cl
02992a  005365             add [bp+di+0x65],dl
02992d  7420               jz 0x2994f
02992f  43                 inc bx
029930  6F                 outsw
029931  6E                 outsb
029932  7465               jz 0x29999
029934  6E                 outsb
029935  7420               jz 0x29957
029937  48                 dec ax
029938  656C               gs insb
02993a  7000               jo 0x2993c
02993c  55                 push bp
02993d  7365               jnc 0x299a4
02993f  3A20               cmp ah,[bx+si]
029941  205468             and [si+0x68],dl
029944  65206761           and [gs:bx+0x61],ah
029948  6D                 insw
029949  657320             gs jnc 0x996c
02994c  6D                 insw
02994d  61                 popa
02994e  726B               jc 0x299bb
029950  65642022           and [fs:bp+si],ah
029954  7965               jns 0x299bb
029956  7322               jnc 0x2997a
029958  206172             and [bx+di+0x72],ah
02995b  652020             and [gs:bx+si],ah
02995e  2020               and [bx+si],ah
029960  2020               and [bx+si],ah
029962  200A               and [bp+si],cl
029964  637572             arpl [di+0x72],si
029967  7265               jc 0x299ce
029969  6E                 outsb
02996a  746C               jz 0x299d8
02996c  7920               jns 0x2998e
02996e  61                 popa
02996f  7661               jna 0x299d2
029971  696C61626C         imul bp,[si+0x61],word 0x6c62
029976  6520746F           and [gs:si+0x6f],dh
02997a  207573             and [di+0x73],dh
02997d  652E2020           and [cs:bx+si],ah
029981  49                 dec cx
029982  66206D6F           o32 and [di+0x6f],ch
029986  7265               jc 0x299ed
029988  2020               and [bx+si],ah
02998a  200A               and [bp+si],cl
02998c  7468               jz 0x299f6
02998e  61                 popa
02998f  6E                 outsb
029990  206F6E             and [bx+0x6e],ch
029993  65206761           and [gs:bx+0x61],ah
029997  6D                 insw
029998  65206973           and [gs:bx+di+0x73],ch
02999c  206176             and [bx+di+0x76],ah
02999f  61                 popa
0299a0  696C61626C         imul bp,[si+0x61],word 0x6c62
0299a5  652C20             gs sub al,0x20
0299a8  7468               jz 0x29a12
0299aa  6520706C           and [gs:bx+si+0x6c],dh
0299ae  61                 popa
0299af  7965               jns 0x29a16
0299b1  7220               jc 0x299d3
0299b3  0A6973             or ch,[bx+di+0x73]
0299b6  206769             and [bx+0x69],ah
0299b9  7665               jna 0x29a20
0299bb  6E                 outsb
0299bc  206120             and [bx+di+0x20],ah
0299bf  63686F             arpl [bx+si+0x6f],bp
0299c2  696365206F         imul sp,[bp+di+0x65],word 0x6f20
0299c7  66206761           o32 and [bx+0x61],ah
0299cb  6D                 insw
0299cc  657320             gs jnc 0x99ef
0299cf  746F               jz 0x29a40
0299d1  20706C             and [bx+si+0x6c],dh
0299d4  61                 popa
0299d5  792E               jns 0x29a05
0299d7  2020               and [bx+si],ah
0299d9  2020               and [bx+si],ah
0299db  0A0A               or cl,[bp+si]
0299dd  52                 push dx
0299de  61                 popa
0299df  6E                 outsb
0299e0  67653A20           cmp ah,[gs:eax]
0299e4  204368             and [bp+di+0x68],al
0299e7  61                 popa
0299e8  6E                 outsb
0299e9  67696E672074       imul bp,[esi+0x67],word 0x7420
0299ef  686573             push word 0x7365
0299f2  65207661           and [gs:bp+0x61],dh
0299f6  6C                 insb
0299f7  7565               jnz 0x29a5e
0299f9  7320               jnc 0x29a1b
0299fb  63616E             arpl [bx+di+0x6e],sp
0299fe  206C69             and [si+0x69],ch
029a01  6D                 insw
029a02  69740A6F72         imul si,[si+0xa],word 0x726f
029a07  206578             and [di+0x78],ah
029a0a  7061               jo 0x29a6d
029a0c  6E                 outsb
029a0d  64207468           and [fs:si+0x68],dh
029a11  65207661           and [gs:bp+0x61],dh
029a15  7269               jc 0x29a80
029a17  657479             gs jz 0x9a93
029a1a  206F66             and [bx+0x66],ch
029a1d  206E75             and [bp+0x75],ch
029a20  6D                 insw
029a21  626572             bound sp,[di+0x72]
029a24  7320               jnc 0x29a46
029a26  7468               jz 0x29a90
029a28  652020             and [gs:bx+si],ah
029a2b  200A               and [bp+si],cl
029a2d  706C               jo 0x29a9b
029a2f  61                 popa
029a30  7965               jns 0x29a97
029a32  7220               jc 0x29a54
029a34  7769               ja 0x29a9f
029a36  6C                 insb
029a37  6C                 insb
029a38  207365             and [bp+di+0x65],dh
029a3b  652E2020           and [cs:bx+si],ah
029a3f  2020               and [bx+si],ah
029a41  2020               and [bx+si],ah
029a43  2020               and [bx+si],ah
029a45  2020               and [bx+si],ah
029a47  2020               and [bx+si],ah
029a49  2020               and [bx+si],ah
029a4b  2020               and [bx+si],ah
029a4d  2020               and [bx+si],ah
029a4f  2020               and [bx+si],ah
029a51  2020               and [bx+si],ah
029a53  200A               and [bp+si],cl
029a55  005365             add [bp+di+0x65],dl
029a58  7175               jno 0x29acf
029a5a  656E               gs outsb
029a5c  63653A             arpl [di+0x3a],sp
029a5f  2020               and [bx+si],ah
029a61  57                 push di
029a62  68656E             push word 0x6e65
029a65  207365             and [bp+di+0x65],dh
029a68  7175               jno 0x29adf
029a6a  656E               gs outsb
029a6c  636520             arpl [di+0x20],sp
029a6f  6973202269         imul si,[bp+di+0x20],word 0x6922
029a74  6E                 outsb
029a75  206F72             and [bx+0x72],ch
029a78  6465722C           gs jc 0x9aa8
029a7c  220A               and cl,[bp+si]
029a7e  7468               jz 0x29ae8
029a80  65206B65           and [gs:bp+di+0x65],ch
029a84  7920               jns 0x29aa6
029a86  7661               jna 0x29ae9
029a88  6C                 insb
029a89  7565               jnz 0x29af0
029a8b  206469             and [si+0x69],ah
029a8e  7370               jnc 0x29b00
029a90  6C                 insb
029a91  61                 popa
029a92  7965               jns 0x29af9
029a94  64206174           and [fs:bx+di+0x74],ah
029a98  207468             and [si+0x68],dh
029a9b  6520746F           and [gs:si+0x6f],dh
029a9f  7020               jo 0x29ac1
029aa1  6F                 outsw
029aa2  662020             o32 and [bx+si],ah
029aa5  0A7468             or dh,[si+0x68]
029aa8  65206761           and [gs:bx+0x61],ah
029aac  6D                 insw
029aad  65207363           and [gs:bp+di+0x63],dh
029ab1  7265               jc 0x29b18
029ab3  656E               gs outsb
029ab5  207769             and [bx+0x69],dh
029ab8  6C                 insb
029ab9  6C                 insb
029aba  20696E             and [bx+di+0x6e],ch
029abd  637265             arpl [bp+si+0x65],si
029ac0  6D                 insw
029ac1  656E               gs outsb
029ac3  7420               jz 0x29ae5
029ac5  627920             bound di,[bx+di+0x20]
029ac8  6F                 outsw
029ac9  6E                 outsb
029aca  652020             and [gs:bx+si],ah
029acd  0A666F             or ah,[bp+0x6f]
029ad0  7220               jc 0x29af2
029ad2  6561               gs popa
029ad4  636820             arpl [bx+si+0x20],bp
029ad7  6E                 outsb
029ad8  657720             gs ja 0x9afb
029adb  6761               a32 popa
029add  6D                 insw
029ade  65207363           and [gs:bp+di+0x63],dh
029ae2  7265               jc 0x29b49
029ae4  656E               gs outsb
029ae6  2E2020             and [cs:bx+si],ah
029ae9  57                 push di
029aea  68656E             push word 0x6e65
029aed  207365             and [bp+di+0x65],dh
029af0  7420               jz 0x29b12
029af2  746F               jz 0x29b63
029af4  200A               and [bp+si],cl
029af6  227261             and dh,[bp+si+0x61]
029af9  6E                 outsb
029afa  646F               fs outsw
029afc  6D                 insw
029afd  2C22               sub al,0x22
029aff  206120             and [bx+di+0x20],ah
029b02  6E                 outsb
029b03  657720             gs ja 0x9b26
029b06  6B657920           imul sp,[di+0x79],byte +0x20
029b0a  7661               jna 0x29b6d
029b0c  6C                 insb
029b0d  7565               jnz 0x29b74
029b0f  206973             and [bx+di+0x73],ch
029b12  207261             and [bp+si+0x61],dh
029b15  6E                 outsb
029b16  646F               fs outsw
029b18  6D                 insw
029b19  6C                 insb
029b1a  7920               jns 0x29b3c
029b1c  200A               and [bp+si],cl
029b1e  7365               jnc 0x29b85
029b20  6C                 insb
029b21  65637465           arpl [gs:si+0x65],si
029b25  64207769           and [fs:bx+0x69],dh
029b29  7468               jz 0x29b93
029b2b  696E207468         imul bp,[bp+0x20],word 0x6874
029b30  65207461           and [gs:si+0x61],dh
029b34  7267               jc 0x29b9d
029b36  657420             gs jz 0x9b59
029b39  7261               jc 0x29b9c
029b3b  6E                 outsb
029b3c  67652E2020         and [cs:eax],ah
029b41  2020               and [bx+si],ah
029b43  2020               and [bx+si],ah
029b45  0A0A               or cl,[bp+si]
029b47  4F                 dec di
029b48  7468               jz 0x29bb2
029b4a  65723A             gs jc 0x9b87
029b4d  2020               and [bx+si],ah
029b4f  49                 dec cx
029b50  6E                 outsb
029b51  204D75             and [di+0x75],cl
029b54  6C                 insb
029b55  7469               jz 0x29bc0
029b57  706C               jo 0x29bc5
029b59  65732C             gs jnc 0x9b88
029b5c  207468             and [si+0x68],dh
029b5f  697320636F         imul si,[bp+di+0x20],word 0x6f63
029b64  6C                 insb
029b65  756D               jnz 0x29bd4
029b67  6E                 outsb
029b68  207368             and [bp+di+0x68],dh
029b6b  6F                 outsw
029b6c  7773               ja 0x29be1
029b6e  0A7768             or dh,[bx+0x68]
029b71  696368206D         imul sp,[bp+di+0x68],word 0x6d20
029b76  756C               jnz 0x29be4
029b78  7469               jz 0x29be3
029b7a  706C               jo 0x29be8
029b7c  657320             gs jnc 0x9b9f
029b7f  6F                 outsw
029b80  66207468           o32 and [si+0x68],dh
029b84  65206B65           and [gs:bp+di+0x65],ch
029b88  7920               jns 0x29baa
029b8a  7661               jna 0x29bed
029b8c  6C                 insb
029b8d  7565               jnz 0x29bf4
029b8f  206172             and [bx+di+0x72],ah
029b92  652020             and [gs:bx+si],ah
029b95  200A               and [bp+si],cl
029b97  7573               jnz 0x29c0c
029b99  65642E2020         and [cs:bx+si],ah
029b9e  49                 dec cx
029b9f  6E                 outsb
029ba0  204571             and [di+0x71],al
029ba3  7561               jnz 0x29c06
029ba5  6C                 insb
029ba6  6974792061         imul si,[si+0x79],word 0x6120
029bab  6E                 outsb
029bac  6420496E           and [fs:bx+di+0x6e],cl
029bb0  657175             gs jno 0x9c28
029bb3  61                 popa
029bb4  6C                 insb
029bb5  6974792C20         imul si,[si+0x79],word 0x202c
029bba  7468               jz 0x29c24
029bbc  69730A636F         imul si,[bp+di+0xa],word 0x6f63
029bc1  6C                 insb
029bc2  756D               jnz 0x29c31
029bc4  6E                 outsb
029bc5  20696E             and [bx+di+0x6e],ch
029bc8  646963617465       imul sp,[fs:bp+di+0x61],word 0x6574
029bce  7320               jnc 0x29bf0
029bd0  7768               ja 0x29c3a
029bd2  696368206F         imul sp,[bp+di+0x68],word 0x6f20
029bd7  7065               jo 0x29c3e
029bd9  7261               jc 0x29c3c
029bdb  7469               jz 0x29c46
029bdd  6F                 outsw
029bde  6E                 outsb
029bdf  7320               jnc 0x29c01
029be1  2020               and [bx+si],ah
029be3  2020               and [bx+si],ah
029be5  200A               and [bp+si],cl
029be7  2820               sub [bx+si],ah
029be9  0220               add ah,[bx+si]
029beb  0420               add al,0x20
029bed  06                 push es
029bee  2008               and [bx+si],cl
029bf0  2029               and [bx+di],ch
029bf2  207769             and [bx+0x69],dh
029bf5  6C                 insb
029bf6  6C                 insb
029bf7  206265             and [bp+si+0x65],ah
029bfa  207573             and [di+0x73],dh
029bfd  65642E2020         and [cs:bx+si],ah
029c02  2020               and [bx+si],ah
029c04  2020               and [bx+si],ah
029c06  2020               and [bx+si],ah
029c08  2020               and [bx+si],ah
029c0a  2020               and [bx+si],ah
029c0c  2020               and [bx+si],ah
029c0e  0A00               or al,[bx+si]
029c10  54                 push sp
029c11  686520             push word 0x2065
029c14  686967             push word 0x6769
029c17  686573             push word 0x7365
029c1a  7420               jz 0x29c3c
029c1c  6D                 insw
029c1d  756E               jnz 0x29c8d
029c1f  63682D             arpl [bx+si+0x2d],bp
029c22  61                 popa
029c23  626C65             bound bp,[si+0x65]
029c26  206E75             and [bp+0x75],ch
029c29  6D                 insw
029c2a  626572             bound sp,[di+0x72]
029c2d  206973             and [bx+di+0x73],ch
029c30  2000               and [bx+si],al
029c32  2E0028             add [cs:bx+si],ch
029c35  2000               and [bx+si],al
029c37  20062000           and [0x20],al
029c3b  203D               and [di],bh
029c3d  2000               and [bx+si],al
029c3f  2029               and [bx+di],ch
029c41  2000               and [bx+si],al
029c43  4D                 dec bp
029c44  6F                 outsw
029c45  64696679204F       imul sp,[fs:bp+0x79],word 0x4f20
029c4b  7468               jz 0x29cb5
029c4d  65723A             gs jc 0x9c8a
029c50  204D75             and [di+0x75],cl
029c53  6C                 insb
029c54  7469               jz 0x29cbf
029c56  706C               jo 0x29cc4
029c58  657300             gs jnc 0x9c5b
029c5b  43                 inc bx
029c5c  7572               jnz 0x29cd0
029c5e  7265               jc 0x29cc5
029c60  6E                 outsb
029c61  7420               jz 0x29c83
029c63  7461               jz 0x29cc6
029c65  7267               jc 0x29cce
029c67  657420             gs jz 0x9c8a
029c6a  7261               jc 0x29ccd
029c6c  6E                 outsb
029c6d  67653A20           cmp ah,[gs:eax]
029c71  0020               add [bx+si],ah
029c73  2D2000             sub ax,0x20
029c76  43                 inc bx
029c77  7572               jnz 0x29ceb
029c79  7265               jc 0x29ce0
029c7b  6E                 outsb
029c7c  7420               jz 0x29c9e
029c7e  6D                 insw
029c7f  61                 popa
029c80  782E               js 0x29cb0
029c82  206D75             and [di+0x75],ch
029c85  6C                 insb
029c86  7469               jz 0x29cf1
029c88  706C               jo 0x29cf6
029c8a  6965723A20         imul sp,[di+0x72],word 0x203a
029c8f  00456E             add [di+0x6e],al
029c92  7465               jz 0x29cf9
029c94  7220               jc 0x29cb6
029c96  7468               jz 0x29d00
029c98  65206D61           and [gs:di+0x61],ch
029c9c  782E               js 0x29ccc
029c9e  206D75             and [di+0x75],ch
029ca1  6C                 insb
029ca2  7469               jz 0x29d0d
029ca4  706C               jo 0x29d12
029ca6  6965723A00         imul sp,[di+0x72],word 0x3a
029cab  28416C             sub [bx+di+0x6c],al
029cae  6C                 insb
029caf  6F                 outsw
029cb0  7761               ja 0x29d13
029cb2  626C65             bound bp,[si+0x65]
029cb5  207261             and [bp+si+0x61],dh
029cb8  6E                 outsb
029cb9  67653A20           cmp ah,[gs:eax]
029cbd  3320               xor sp,[bx+si]
029cbf  2D2035             sub ax,0x3520
029cc2  3029               xor [bx+di],ch
029cc4  005479             add [si+0x79],dl
029cc7  7065               jo 0x29d2e
029cc9  206E75             and [bp+0x75],ch
029ccc  6D                 insw
029ccd  626572             bound sp,[di+0x72]
029cd0  2C20               sub al,0x20
029cd2  7468               jz 0x29d3c
029cd4  656E               gs outsb
029cd6  207072             and [bx+si+0x72],dh
029cd9  657373             gs jnc 0x9d4f
029cdc  20456E             and [di+0x6e],al
029cdf  7465               jz 0x29d46
029ce1  722E               jc 0x29d11
029ce3  0A4573             or al,[di+0x73]
029ce6  636170             arpl [bx+di+0x70],sp
029ce9  653A20             cmp ah,[gs:bx+si]
029cec  53                 push bx
029ced  657420             gs jz 0x9d10
029cf0  43                 inc bx
029cf1  6F                 outsw
029cf2  6E                 outsb
029cf3  7465               jz 0x29d5a
029cf5  6E                 outsb
029cf6  740A               jz 0x29d02
029cf8  004E65             add [bp+0x65],cl
029cfb  7720               ja 0x29d1d
029cfd  6D                 insw
029cfe  61                 popa
029cff  782E               js 0x29d2f
029d01  206D75             and [di+0x75],ch
029d04  6C                 insb
029d05  7469               jz 0x29d70
029d07  706C               jo 0x29d75
029d09  6965723A20         imul sp,[di+0x72],word 0x203a
029d0e  005072             add [bx+si+0x72],dl
029d11  657373             gs jnc 0x9d87
029d14  20456E             and [di+0x6e],al
029d17  7465               jz 0x29d7e
029d19  7220               jc 0x29d3b
029d1b  746F               jz 0x29d8c
029d1d  206163             and [bx+di+0x63],ah
029d20  636570             arpl [di+0x70],sp
029d23  742E               jz 0x29d53
029d25  0A4573             or al,[di+0x73]
029d28  636170             arpl [bx+di+0x70],sp
029d2b  653A20             cmp ah,[gs:bx+si]
029d2e  43                 inc bx
029d2f  61                 popa
029d30  6E                 outsb
029d31  63656C             arpl [di+0x6c],sp
029d34  206368             and [bp+di+0x68],ah
029d37  61                 popa
029d38  6E                 outsb
029d39  67650A00           or al,[gs:eax]
029d3d  53                 push bx
029d3e  656C               gs insb
029d40  65637420           arpl [gs:si+0x20],si
029d44  44                 inc sp
029d45  6966666963         imul sp,[bp+0x66],word 0x6369
029d4a  756C               jnz 0x29db8
029d4c  7479               jz 0x29dc7
029d4e  004375             add [bp+di+0x75],al
029d51  7272               jc 0x29dc5
029d53  656E               gs outsb
029d55  7420               jz 0x29d77
029d57  44                 inc sp
029d58  6966666963         imul sp,[bp+0x66],word 0x6369
029d5d  756C               jnz 0x29dcb
029d5f  7479               jz 0x29dda
029d61  3A00               cmp al,[bx+si]
029d63  43                 inc bx
029d64  686F6F             push word 0x6f6f
029d67  7365               jnc 0x29dce
029d69  206120             and [bx+di+0x20],ah
029d6c  6C                 insb
029d6d  657665             gs jna 0x9dd5
029d70  6C                 insb
029d71  3A00               cmp al,[bx+si]
029d73  4F                 dec di
029d74  7074               jo 0x29dea
029d76  696F6E7320         imul bp,[bx+0x6e],word 0x2073
029d7b  4D                 dec bp
029d7c  656E               gs outsb
029d7e  7500               jnz 0x29d80
029d80  53                 push bx
029d81  656C               gs insb
029d83  65637420           arpl [gs:si+0x20],si
029d87  48                 dec ax
029d88  61                 popa
029d89  6C                 insb
029d8a  6C                 insb
029d8b  206F66             and [bx+0x66],ch
029d8e  204661             and [bp+0x61],al
029d91  6D                 insw
029d92  65004368           add [gs:bp+di+0x68],al
029d96  6F                 outsw
029d97  6F                 outsw
029d98  7365               jnc 0x29dff
029d9a  206120             and [bx+di+0x20],ah
029d9d  48                 dec ax
029d9e  61                 popa
029d9f  6C                 insb
029da0  6C                 insb
029da1  206F66             and [bx+0x66],ch
029da4  204661             and [bp+0x61],al
029da7  6D                 insw
029da8  6520746F           and [gs:si+0x6f],dh
029dac  206572             and [di+0x72],ah
029daf  61                 popa
029db0  7365               jnc 0x29e17
029db2  3A00               cmp al,[bx+si]
029db4  4F                 dec di
029db5  7074               jo 0x29e2b
029db7  696F6E7320         imul bp,[bx+0x6e],word 0x2073
029dbc  4D                 dec bp
029dbd  656E               gs outsb
029dbf  7500               jnz 0x29dc1
029dc1  207965             and [bx+di+0x65],bh
029dc4  7320               jnc 0x29de6
029dc6  0020               add [bx+si],ah
029dc8  6E                 outsb
029dc9  6F                 outsw
029dca  2000               and [bx+si],al
029dcc  202D               and [di],ch
029dce  2D2D20             sub ax,0x202d
029dd1  0020               add [bx+si],ah
029dd3  2020               and [bx+si],ah
029dd5  2000               and [bx+si],al
029dd7  20696E             and [bx+di+0x6e],ch
029dda  206F72             and [bx+0x72],ch
029ddd  64657220           gs jc 0x9e01
029de1  0020               add [bx+si],ah
029de3  207261             and [bp+si+0x61],dh
029de6  6E                 outsb
029de7  646F               fs outsw
029de9  6D                 insw
029dea  2020               and [bx+si],ah
029dec  0020               add [bx+si],ah
029dee  0000               add [bx+si],al
029df0  0000               add [bx+si],al
029df2  E22A               loop 0x9e1e
029df4  3427               xor al,0x27
029df6  E72A               out 0x2a,ax
029df8  3427               xor al,0x27
029dfa  EC                 in al,dx
029dfb  2A34               sub dh,[si]
029dfd  27                 daa
029dfe  F1                 int1
029dff  2A34               sub dh,[si]
029e01  27                 daa
029e02  F62A               imul byte [bp+si]
029e04  3427               xor al,0x27
029e06  FB                 sti
029e07  2A34               sub dh,[si]
029e09  27                 daa
029e0a  002B               add [bp+di],ch
029e0c  3427               xor al,0x27
029e0e  052B34             add ax,0x342b
029e11  27                 daa
029e12  0A2B               or ch,[bp+di]
029e14  3427               xor al,0x27
029e16  0F2B34             movntps oword [si],xmm6
029e19  27                 daa
029e1a  142B               adc al,0x2b
029e1c  3427               xor al,0x27
029e1e  152B34             adc ax,0x342b
029e21  27                 daa
029e22  0000               add [bx+si],al
029e24  0000               add [bx+si],al
029e26  005043             add [bx+si+0x43],dl
029e29  58                 pop ax
029e2a  46                 inc si
029e2b  004254             add [bp+si+0x54],al
029e2e  4D                 dec bp
029e2f  50                 push ax
029e30  005343             add [bp+di+0x43],dl
029e33  50                 push ax
029e34  54                 push sp
029e35  004753             add [bx+0x53],al
029e38  4E                 dec si
029e39  44                 inc sp
029e3a  004144             add [bx+di+0x44],al
029e3d  4C                 dec sp
029e3e  49                 dec cx
029e3f  005053             add [bx+si+0x53],dl
029e42  4E                 dec si
029e43  44                 inc sp
029e44  004441             add [si+0x41],al
029e47  54                 push sp
029e48  41                 inc cx
029e49  00434F             add [bp+di+0x4f],al
029e4c  4E                 dec si
029e4d  46                 inc si
029e4e  004547             add [di+0x47],al
029e51  41                 inc cx
029e52  54                 push sp
029e53  0000               add [bx+si],al
029e55  0020               add [bx+si],ah
029e57  2020               and [bx+si],ah
029e59  2020               and [bx+si],ah
029e5b  50                 push ax
029e5c  6C                 insb
029e5d  6561               gs popa
029e5f  7365               jnc 0x29ec6
029e61  20696E             and [bx+di+0x6e],ch
029e64  7365               jnc 0x29ecb
029e66  7274               jc 0x29edc
029e68  0000               add [bx+si],al
029e6a  004E75             add [bp+0x75],cl
029e6d  6D                 insw
029e6e  626572             bound sp,[di+0x72]
029e71  204D75             and [di+0x75],cl
029e74  6E                 outsb
029e75  636865             arpl [bx+si+0x65],bp
029e78  7273               jc 0x29eed
029e7a  204469             and [si+0x69],al
029e7d  736B               jnc 0x29eea
029e7f  2031               and [bx+di],dh
029e81  2E004E75           add [cs:bp+0x75],cl
029e85  6D                 insw
029e86  626572             bound sp,[di+0x72]
029e89  204D75             and [di+0x75],cl
029e8c  6E                 outsb
029e8d  636865             arpl [bx+si+0x65],bp
029e90  7273               jc 0x29f05
029e92  204469             and [si+0x69],al
029e95  736B               jnc 0x29f02
029e97  2032               and [bp+si],dh
029e99  2E007468           add [cs:si+0x68],dh
029e9d  65204E75           and [gs:bp+0x75],cl
029ea1  6D                 insw
029ea2  626572             bound sp,[di+0x72]
029ea5  204D75             and [di+0x75],cl
029ea8  6E                 outsb
029ea9  636865             arpl [bx+si+0x65],bp
029eac  7273               jc 0x29f21
029eae  206469             and [si+0x69],ah
029eb1  736B               jnc 0x29f1e
029eb3  2E005072           add [cs:bx+si+0x72],dl
029eb7  6F                 outsw
029eb8  677261             jc 0x29f1c
029ebb  6D                 insw
029ebc  206578             and [di+0x78],ah
029ebf  69742C206E         imul si,[si+0x2c],word 0x6e20
029ec4  6F                 outsw
029ec5  7420               jz 0x29ee7
029ec7  656E               gs outsb
029ec9  6F                 outsw
029eca  7567               jnz 0x29f33
029ecc  68206D             push word 0x6d20
029ecf  656D               gs insw
029ed1  6F                 outsw
029ed2  7279               jc 0x29f4d
029ed4  20746F             and [si+0x6f],dh
029ed7  20636F             and [bp+di+0x6f],ah
029eda  6E                 outsb
029edb  7469               jz 0x29f46
029edd  6E                 outsb
029ede  7565               jnz 0x29f45
029ee0  2E005072           add [cs:bx+si+0x72],dl
029ee4  6F                 outsw
029ee5  677261             jc 0x29f49
029ee8  6D                 insw
029ee9  206578             and [di+0x78],ah
029eec  69742C206E         imul si,[si+0x2c],word 0x6e20
029ef1  6F                 outsw
029ef2  7420               jz 0x29f14
029ef4  656E               gs outsb
029ef6  6F                 outsw
029ef7  7567               jnz 0x29f60
029ef9  68206D             push word 0x6d20
029efc  656D               gs insw
029efe  6F                 outsw
029eff  7279               jc 0x29f7a
029f01  20746F             and [si+0x6f],dh
029f04  20636F             and [bp+di+0x6f],ah
029f07  6E                 outsb
029f08  7469               jz 0x29f73
029f0a  6E                 outsb
029f0b  7565               jnz 0x29f72
029f0d  2E0000             add [cs:bx+si],al
029f10  45                 inc bp
029f11  7272               jc 0x29f85
029f13  6F                 outsw
029f14  7220               jc 0x29f36
029f16  657870             gs js 0x9f89
029f19  61                 popa
029f1a  6E                 outsb
029f1b  64696E672069       imul bp,[fs:bp+0x67],word 0x6920
029f21  6D                 insw
029f22  61                 popa
029f23  67652E0000         add [cs:eax],al
029f28  0000               add [bx+si],al
029f2a  FF                 db 0xff
029f2b  FF                 db 0xff
029f2c  FF                 db 0xff
029f2d  FF00               inc word [bx+si]
029f2f  0000               add [bx+si],al
029f31  0001               add [bx+di],al
029f33  0000               add [bx+si],al
029f35  00FF               add bh,bh
029f37  FF00               inc word [bx+si]
029f39  0000               add [bx+si],al
029f3b  0000               add [bx+si],al
029f3d  0000               add [bx+si],al
029f3f  0000               add [bx+si],al
029f41  0000               add [bx+si],al
029f43  0000               add [bx+si],al
029f45  0000               add [bx+si],al
029f47  0000               add [bx+si],al
029f49  0000               add [bx+si],al
029f4b  0000               add [bx+si],al
029f4d  0000               add [bx+si],al
029f4f  0000               add [bx+si],al
029f51  0000               add [bx+si],al
029f53  0000               add [bx+si],al
029f55  0000               add [bx+si],al
029f57  0000               add [bx+si],al
029f59  0000               add [bx+si],al
029f5b  0000               add [bx+si],al
029f5d  0000               add [bx+si],al
029f5f  0000               add [bx+si],al
029f61  0000               add [bx+si],al
029f63  0000               add [bx+si],al
029f65  0000               add [bx+si],al
029f67  0000               add [bx+si],al
029f69  0000               add [bx+si],al
029f6b  0000               add [bx+si],al
029f6d  0000               add [bx+si],al
029f6f  0000               add [bx+si],al
029f71  0000               add [bx+si],al
029f73  0000               add [bx+si],al
029f75  0000               add [bx+si],al
029f77  0000               add [bx+si],al
029f79  0000               add [bx+si],al
029f7b  0000               add [bx+si],al
029f7d  0000               add [bx+si],al
029f7f  0000               add [bx+si],al
029f81  0000               add [bx+si],al
029f83  0000               add [bx+si],al
029f85  0000               add [bx+si],al
029f87  0000               add [bx+si],al
029f89  0000               add [bx+si],al
029f8b  0000               add [bx+si],al
029f8d  0000               add [bx+si],al
029f8f  0000               add [bx+si],al
029f91  0000               add [bx+si],al
029f93  0000               add [bx+si],al
029f95  0000               add [bx+si],al
029f97  0000               add [bx+si],al
029f99  0000               add [bx+si],al
029f9b  0000               add [bx+si],al
029f9d  0000               add [bx+si],al
029f9f  0000               add [bx+si],al
029fa1  0000               add [bx+si],al
029fa3  0000               add [bx+si],al
029fa5  0000               add [bx+si],al
029fa7  0000               add [bx+si],al
029fa9  0000               add [bx+si],al
029fab  0000               add [bx+si],al
029fad  0000               add [bx+si],al
029faf  0000               add [bx+si],al
029fb1  0000               add [bx+si],al
029fb3  0000               add [bx+si],al
029fb5  0000               add [bx+si],al
029fb7  0000               add [bx+si],al
029fb9  0000               add [bx+si],al
029fbb  0000               add [bx+si],al
029fbd  0000               add [bx+si],al
029fbf  0000               add [bx+si],al
029fc1  0000               add [bx+si],al
029fc3  0000               add [bx+si],al
029fc5  0000               add [bx+si],al
029fc7  0000               add [bx+si],al
029fc9  0000               add [bx+si],al
029fcb  0000               add [bx+si],al
029fcd  0000               add [bx+si],al
029fcf  0000               add [bx+si],al
029fd1  0000               add [bx+si],al
029fd3  0000               add [bx+si],al
029fd5  0000               add [bx+si],al
029fd7  0000               add [bx+si],al
029fd9  0000               add [bx+si],al
029fdb  0000               add [bx+si],al
029fdd  0000               add [bx+si],al
029fdf  0000               add [bx+si],al
029fe1  0000               add [bx+si],al
029fe3  0000               add [bx+si],al
029fe5  0000               add [bx+si],al
029fe7  0000               add [bx+si],al
029fe9  0000               add [bx+si],al
029feb  0000               add [bx+si],al
029fed  0000               add [bx+si],al
029fef  0000               add [bx+si],al
029ff1  0000               add [bx+si],al
029ff3  0000               add [bx+si],al
029ff5  0000               add [bx+si],al
029ff7  0000               add [bx+si],al
029ff9  0000               add [bx+si],al
029ffb  0000               add [bx+si],al
029ffd  0000               add [bx+si],al
029fff  0000               add [bx+si],al
02a001  0000               add [bx+si],al
02a003  0000               add [bx+si],al
02a005  0000               add [bx+si],al
02a007  0000               add [bx+si],al
02a009  0000               add [bx+si],al
02a00b  0000               add [bx+si],al
02a00d  0000               add [bx+si],al
02a00f  0000               add [bx+si],al
02a011  0000               add [bx+si],al
02a013  0000               add [bx+si],al
02a015  0000               add [bx+si],al
02a017  0000               add [bx+si],al
02a019  0000               add [bx+si],al
02a01b  0000               add [bx+si],al
02a01d  0000               add [bx+si],al
02a01f  0000               add [bx+si],al
02a021  0000               add [bx+si],al
02a023  0000               add [bx+si],al
02a025  0000               add [bx+si],al
02a027  0000               add [bx+si],al
02a029  0000               add [bx+si],al
02a02b  0000               add [bx+si],al
02a02d  0000               add [bx+si],al
02a02f  0000               add [bx+si],al
02a031  0000               add [bx+si],al
02a033  0000               add [bx+si],al
02a035  0000               add [bx+si],al
02a037  0000               add [bx+si],al
02a039  0000               add [bx+si],al
02a03b  0000               add [bx+si],al
02a03d  0000               add [bx+si],al
02a03f  0000               add [bx+si],al
02a041  0000               add [bx+si],al
02a043  0000               add [bx+si],al
02a045  0000               add [bx+si],al
02a047  0000               add [bx+si],al
02a049  0000               add [bx+si],al
02a04b  0000               add [bx+si],al
02a04d  0000               add [bx+si],al
02a04f  0000               add [bx+si],al
02a051  0000               add [bx+si],al
02a053  0000               add [bx+si],al
02a055  0000               add [bx+si],al
02a057  0000               add [bx+si],al
02a059  0000               add [bx+si],al
02a05b  0000               add [bx+si],al
02a05d  0000               add [bx+si],al
02a05f  0000               add [bx+si],al
02a061  0000               add [bx+si],al
02a063  0000               add [bx+si],al
02a065  0000               add [bx+si],al
02a067  0000               add [bx+si],al
02a069  0000               add [bx+si],al
02a06b  0000               add [bx+si],al
02a06d  0000               add [bx+si],al
02a06f  0000               add [bx+si],al
02a071  0000               add [bx+si],al
02a073  0000               add [bx+si],al
02a075  0000               add [bx+si],al
02a077  0000               add [bx+si],al
02a079  0000               add [bx+si],al
02a07b  0000               add [bx+si],al
02a07d  0000               add [bx+si],al
02a07f  0000               add [bx+si],al
02a081  0000               add [bx+si],al
02a083  0000               add [bx+si],al
02a085  0000               add [bx+si],al
02a087  0000               add [bx+si],al
02a089  0000               add [bx+si],al
02a08b  0000               add [bx+si],al
02a08d  0000               add [bx+si],al
02a08f  0000               add [bx+si],al
02a091  0000               add [bx+si],al
02a093  0000               add [bx+si],al
02a095  0000               add [bx+si],al
02a097  0000               add [bx+si],al
02a099  0000               add [bx+si],al
02a09b  0000               add [bx+si],al
02a09d  0000               add [bx+si],al
02a09f  0000               add [bx+si],al
02a0a1  0000               add [bx+si],al
02a0a3  0000               add [bx+si],al
02a0a5  0000               add [bx+si],al
02a0a7  0000               add [bx+si],al
02a0a9  0000               add [bx+si],al
02a0ab  0000               add [bx+si],al
02a0ad  0000               add [bx+si],al
02a0af  0000               add [bx+si],al
02a0b1  007044             add [bx+si+0x44],dh
02a0b4  6F                 outsw
02a0b5  4A                 dec dx
02a0b6  6F                 outsw
02a0b7  627300             bound si,[bp+di+0x0]
02a0ba  7046               jo 0x2a102
02a0bc  696E644A6F         imul bp,[bp+0x64],word 0x6f4a
02a0c1  6200               bound ax,[bx+si]
02a0c3  7041               jo 0x2a106
02a0c5  64644A             fs dec dx
02a0c8  6F                 outsw
02a0c9  6231               bound si,[bx+di]
02a0cb  007041             add [bx+si+0x41],dh
02a0ce  64644A             fs dec dx
02a0d1  6F                 outsw
02a0d2  6232               bound si,[bp+si]
02a0d4  007053             add [bx+si+0x53],dh
02a0d7  657445             gs jz 0xa11f
02a0da  7665               jna 0x2a141
02a0dc  6E                 outsb
02a0dd  7400               jz 0x2a0df
02a0df  7053               jo 0x2a134
02a0e1  65744A             gs jz 0xa12e
02a0e4  6F                 outsw
02a0e5  6200               bound ax,[bx+si]
02a0e7  0020               add [bx+si],ah
02a0e9  50                 push ax
02a0ea  43                 inc bx
02a0eb  58                 pop ax
02a0ec  205072             and [bx+si+0x72],dl
02a0ef  6F                 outsw
02a0f0  677261             jc 0x2a154
02a0f3  6D                 insw
02a0f4  6D                 insw
02a0f5  657227             gs jc 0xa11f
02a0f8  7320               jnc 0x2a11a
02a0fa  54                 push sp
02a0fb  6F                 outsw
02a0fc  6F                 outsw
02a0fd  6C                 insb
02a0fe  6B697420           imul bp,[bx+di+0x74],byte +0x20
02a102  332E3535           xor bp,[0x3535]
02a106  20436F             and [bp+di+0x6f],al
02a109  7079               jo 0x2a184
02a10b  7269               jc 0x2a176
02a10d  67687420           push word 0x2074
02a111  286329             sub [bp+di+0x29],ah
02a114  204765             and [bx+0x65],al
02a117  6E                 outsb
02a118  7573               jnz 0x2a18d
02a11a  204D69             and [di+0x69],cl
02a11d  63726F             arpl [bp+si+0x6f],si
02a120  7072               jo 0x2a194
02a122  6F                 outsw
02a123  677261             jc 0x2a187
02a126  6D                 insw
02a127  6D                 insw
02a128  696E672C20         imul bp,[bp+0x67],word 0x202c
02a12d  49                 dec cx
02a12e  6E                 outsb
02a12f  632E2031           arpl [0x3120],bp
02a133  3938               cmp [bx+si],di
02a135  382D               cmp [di],ch
02a137  3839               cmp [bx+di],bh
02a139  20416C             and [bx+di+0x6c],al
02a13c  6C                 insb
02a13d  205269             and [bp+si+0x69],dl
02a140  67687473           push word 0x7374
02a144  205265             and [bp+si+0x65],dl
02a147  7365               jnc 0x2a1ae
02a149  7276               jc 0x2a1c1
02a14b  65642E204368       and [cs:bp+di+0x68],al
02a151  7269               jc 0x2a1bc
02a153  7374               jnc 0x2a1c9
02a155  6F                 outsw
02a156  7068               jo 0x2a1c0
02a158  657220             gs jc 0xa17b
02a15b  41                 inc cx
02a15c  2E20486F           and [cs:bx+si+0x6f],cl
02a160  7761               ja 0x2a1c3
02a162  7264               jc 0x2a1c8
02a164  2000               and [bx+si],al
02a166  FF                 db 0xff
02a167  FF                 db 0xff
02a168  FF                 db 0xff
02a169  FF                 db 0xff
02a16a  FF                 db 0xff
02a16b  FF01               inc word [bx+di]
02a16d  0000               add [bx+si],al
02a16f  0000               add [bx+si],al
02a171  0000               add [bx+si],al
02a173  0000               add [bx+si],al
02a175  0000               add [bx+si],al
02a177  0000               add [bx+si],al
02a179  0000               add [bx+si],al
02a17b  0000               add [bx+si],al
02a17d  0000               add [bx+si],al
02a17f  0000               add [bx+si],al
02a181  0000               add [bx+si],al
02a183  0000               add [bx+si],al
02a185  0000               add [bx+si],al
02a187  0000               add [bx+si],al
02a189  0000               add [bx+si],al
02a18b  0000               add [bx+si],al
02a18d  0000               add [bx+si],al
02a18f  0000               add [bx+si],al
02a191  0000               add [bx+si],al
02a193  0000               add [bx+si],al
02a195  0000               add [bx+si],al
02a197  0000               add [bx+si],al
02a199  0000               add [bx+si],al
02a19b  0000               add [bx+si],al
02a19d  0000               add [bx+si],al
02a19f  0000               add [bx+si],al
02a1a1  0000               add [bx+si],al
02a1a3  0000               add [bx+si],al
02a1a5  0000               add [bx+si],al
02a1a7  0000               add [bx+si],al
02a1a9  0000               add [bx+si],al
02a1ab  0000               add [bx+si],al
02a1ad  0000               add [bx+si],al
02a1af  0000               add [bx+si],al
02a1b1  0000               add [bx+si],al
02a1b3  0000               add [bx+si],al
02a1b5  0000               add [bx+si],al
02a1b7  0000               add [bx+si],al
02a1b9  0000               add [bx+si],al
02a1bb  0000               add [bx+si],al
02a1bd  0000               add [bx+si],al
02a1bf  0000               add [bx+si],al
02a1c1  0000               add [bx+si],al
02a1c3  0000               add [bx+si],al
02a1c5  0000               add [bx+si],al
02a1c7  0000               add [bx+si],al
02a1c9  0000               add [bx+si],al
02a1cb  0000               add [bx+si],al
02a1cd  0000               add [bx+si],al
02a1cf  0000               add [bx+si],al
02a1d1  0000               add [bx+si],al
02a1d3  0000               add [bx+si],al
02a1d5  0000               add [bx+si],al
02a1d7  0000               add [bx+si],al
02a1d9  0000               add [bx+si],al
02a1db  0000               add [bx+si],al
02a1dd  0000               add [bx+si],al
02a1df  0000               add [bx+si],al
02a1e1  0000               add [bx+si],al
02a1e3  0000               add [bx+si],al
02a1e5  0000               add [bx+si],al
02a1e7  0000               add [bx+si],al
02a1e9  0000               add [bx+si],al
02a1eb  0000               add [bx+si],al
02a1ed  0000               add [bx+si],al
02a1ef  0000               add [bx+si],al
02a1f1  0000               add [bx+si],al
02a1f3  0000               add [bx+si],al
02a1f5  0000               add [bx+si],al
02a1f7  0000               add [bx+si],al
02a1f9  0000               add [bx+si],al
02a1fb  0000               add [bx+si],al
02a1fd  0000               add [bx+si],al
02a1ff  0000               add [bx+si],al
02a201  0000               add [bx+si],al
02a203  0000               add [bx+si],al
02a205  0000               add [bx+si],al
02a207  0000               add [bx+si],al
02a209  0000               add [bx+si],al
02a20b  0000               add [bx+si],al
02a20d  0000               add [bx+si],al
02a20f  0000               add [bx+si],al
02a211  0000               add [bx+si],al
02a213  0000               add [bx+si],al
02a215  0000               add [bx+si],al
02a217  0000               add [bx+si],al
02a219  0000               add [bx+si],al
02a21b  0000               add [bx+si],al
02a21d  0000               add [bx+si],al
02a21f  0000               add [bx+si],al
02a221  0000               add [bx+si],al
02a223  0000               add [bx+si],al
02a225  0000               add [bx+si],al
02a227  0000               add [bx+si],al
02a229  0000               add [bx+si],al
02a22b  0000               add [bx+si],al
02a22d  0000               add [bx+si],al
02a22f  0000               add [bx+si],al
02a231  0000               add [bx+si],al
02a233  0000               add [bx+si],al
02a235  0000               add [bx+si],al
02a237  0000               add [bx+si],al
02a239  0000               add [bx+si],al
02a23b  0000               add [bx+si],al
02a23d  0000               add [bx+si],al
02a23f  0000               add [bx+si],al
02a241  0000               add [bx+si],al
02a243  0000               add [bx+si],al
02a245  0000               add [bx+si],al
02a247  0000               add [bx+si],al
02a249  0000               add [bx+si],al
02a24b  0000               add [bx+si],al
02a24d  0000               add [bx+si],al
02a24f  0000               add [bx+si],al
02a251  0000               add [bx+si],al
02a253  0000               add [bx+si],al
02a255  0000               add [bx+si],al
02a257  0000               add [bx+si],al
02a259  0000               add [bx+si],al
02a25b  0000               add [bx+si],al
02a25d  0000               add [bx+si],al
02a25f  0000               add [bx+si],al
02a261  0000               add [bx+si],al
02a263  0000               add [bx+si],al
02a265  0000               add [bx+si],al
02a267  0000               add [bx+si],al
02a269  0000               add [bx+si],al
02a26b  0000               add [bx+si],al
02a26d  0000               add [bx+si],al
02a26f  0000               add [bx+si],al
02a271  0000               add [bx+si],al
02a273  0000               add [bx+si],al
02a275  0000               add [bx+si],al
02a277  0000               add [bx+si],al
02a279  0000               add [bx+si],al
02a27b  0000               add [bx+si],al
02a27d  0000               add [bx+si],al
02a27f  0000               add [bx+si],al
02a281  0000               add [bx+si],al
02a283  0000               add [bx+si],al
02a285  0000               add [bx+si],al
02a287  0000               add [bx+si],al
02a289  0000               add [bx+si],al
02a28b  0000               add [bx+si],al
02a28d  0000               add [bx+si],al
02a28f  0000               add [bx+si],al
02a291  0000               add [bx+si],al
02a293  0000               add [bx+si],al
02a295  0000               add [bx+si],al
02a297  0000               add [bx+si],al
02a299  0000               add [bx+si],al
02a29b  0000               add [bx+si],al
02a29d  0000               add [bx+si],al
02a29f  0000               add [bx+si],al
02a2a1  0000               add [bx+si],al
02a2a3  0000               add [bx+si],al
02a2a5  0000               add [bx+si],al
02a2a7  0000               add [bx+si],al
02a2a9  0000               add [bx+si],al
02a2ab  0000               add [bx+si],al
02a2ad  0000               add [bx+si],al
02a2af  0000               add [bx+si],al
02a2b1  0000               add [bx+si],al
02a2b3  0000               add [bx+si],al
02a2b5  0000               add [bx+si],al
02a2b7  0000               add [bx+si],al
02a2b9  0000               add [bx+si],al
02a2bb  0000               add [bx+si],al
02a2bd  0000               add [bx+si],al
02a2bf  0000               add [bx+si],al
02a2c1  0000               add [bx+si],al
02a2c3  0000               add [bx+si],al
02a2c5  0000               add [bx+si],al
02a2c7  0000               add [bx+si],al
02a2c9  0000               add [bx+si],al
02a2cb  0000               add [bx+si],al
02a2cd  0000               add [bx+si],al
02a2cf  0000               add [bx+si],al
02a2d1  0000               add [bx+si],al
02a2d3  0000               add [bx+si],al
02a2d5  0000               add [bx+si],al
02a2d7  0000               add [bx+si],al
02a2d9  0000               add [bx+si],al
02a2db  0000               add [bx+si],al
02a2dd  0000               add [bx+si],al
02a2df  0000               add [bx+si],al
02a2e1  0000               add [bx+si],al
02a2e3  0000               add [bx+si],al
02a2e5  0000               add [bx+si],al
02a2e7  0000               add [bx+si],al
02a2e9  0000               add [bx+si],al
02a2eb  0000               add [bx+si],al
02a2ed  0000               add [bx+si],al
02a2ef  0000               add [bx+si],al
02a2f1  0000               add [bx+si],al
02a2f3  0000               add [bx+si],al
02a2f5  0000               add [bx+si],al
02a2f7  0000               add [bx+si],al
02a2f9  0000               add [bx+si],al
02a2fb  0000               add [bx+si],al
02a2fd  0000               add [bx+si],al
02a2ff  0000               add [bx+si],al
02a301  0000               add [bx+si],al
02a303  0000               add [bx+si],al
02a305  0000               add [bx+si],al
02a307  0000               add [bx+si],al
02a309  0000               add [bx+si],al
02a30b  0000               add [bx+si],al
02a30d  0000               add [bx+si],al
02a30f  0000               add [bx+si],al
02a311  0000               add [bx+si],al
02a313  0000               add [bx+si],al
02a315  0000               add [bx+si],al
02a317  0000               add [bx+si],al
02a319  0000               add [bx+si],al
02a31b  0000               add [bx+si],al
02a31d  0000               add [bx+si],al
02a31f  0000               add [bx+si],al
02a321  0000               add [bx+si],al
02a323  0000               add [bx+si],al
02a325  0000               add [bx+si],al
02a327  0000               add [bx+si],al
02a329  0000               add [bx+si],al
02a32b  0000               add [bx+si],al
02a32d  0000               add [bx+si],al
02a32f  0000               add [bx+si],al
02a331  0000               add [bx+si],al
02a333  0000               add [bx+si],al
02a335  0000               add [bx+si],al
02a337  0000               add [bx+si],al
02a339  0000               add [bx+si],al
02a33b  0000               add [bx+si],al
02a33d  0000               add [bx+si],al
02a33f  0000               add [bx+si],al
02a341  0000               add [bx+si],al
02a343  0000               add [bx+si],al
02a345  0000               add [bx+si],al
02a347  0000               add [bx+si],al
02a349  0000               add [bx+si],al
02a34b  0000               add [bx+si],al
02a34d  0000               add [bx+si],al
02a34f  0000               add [bx+si],al
02a351  0000               add [bx+si],al
02a353  0000               add [bx+si],al
02a355  0000               add [bx+si],al
02a357  0000               add [bx+si],al
02a359  0000               add [bx+si],al
02a35b  0000               add [bx+si],al
02a35d  0000               add [bx+si],al
02a35f  0000               add [bx+si],al
02a361  0000               add [bx+si],al
02a363  0000               add [bx+si],al
02a365  0000               add [bx+si],al
02a367  0000               add [bx+si],al
02a369  0000               add [bx+si],al
02a36b  0000               add [bx+si],al
02a36d  0000               add [bx+si],al
02a36f  0000               add [bx+si],al
02a371  0000               add [bx+si],al
02a373  0000               add [bx+si],al
02a375  0000               add [bx+si],al
02a377  0000               add [bx+si],al
02a379  0000               add [bx+si],al
02a37b  0000               add [bx+si],al
02a37d  0000               add [bx+si],al
02a37f  0000               add [bx+si],al
02a381  0000               add [bx+si],al
02a383  0000               add [bx+si],al
02a385  0000               add [bx+si],al
02a387  0000               add [bx+si],al
02a389  0000               add [bx+si],al
02a38b  0000               add [bx+si],al
02a38d  0000               add [bx+si],al
02a38f  0000               add [bx+si],al
02a391  0000               add [bx+si],al
02a393  0000               add [bx+si],al
02a395  0000               add [bx+si],al
02a397  0000               add [bx+si],al
02a399  0000               add [bx+si],al
02a39b  0000               add [bx+si],al
02a39d  0000               add [bx+si],al
02a39f  0000               add [bx+si],al
02a3a1  0000               add [bx+si],al
02a3a3  0000               add [bx+si],al
02a3a5  0000               add [bx+si],al
02a3a7  0000               add [bx+si],al
02a3a9  0000               add [bx+si],al
02a3ab  0000               add [bx+si],al
02a3ad  0000               add [bx+si],al
02a3af  0000               add [bx+si],al
02a3b1  0000               add [bx+si],al
02a3b3  0000               add [bx+si],al
02a3b5  0000               add [bx+si],al
02a3b7  0000               add [bx+si],al
02a3b9  0000               add [bx+si],al
02a3bb  0000               add [bx+si],al
02a3bd  0000               add [bx+si],al
02a3bf  0000               add [bx+si],al
02a3c1  0000               add [bx+si],al
02a3c3  0000               add [bx+si],al
02a3c5  0000               add [bx+si],al
02a3c7  0000               add [bx+si],al
02a3c9  0000               add [bx+si],al
02a3cb  0000               add [bx+si],al
02a3cd  0000               add [bx+si],al
02a3cf  0000               add [bx+si],al
02a3d1  0000               add [bx+si],al
02a3d3  0000               add [bx+si],al
02a3d5  0000               add [bx+si],al
02a3d7  0000               add [bx+si],al
02a3d9  0000               add [bx+si],al
02a3db  0000               add [bx+si],al
02a3dd  0000               add [bx+si],al
02a3df  0000               add [bx+si],al
02a3e1  0000               add [bx+si],al
02a3e3  0000               add [bx+si],al
02a3e5  0000               add [bx+si],al
02a3e7  0000               add [bx+si],al
02a3e9  0000               add [bx+si],al
02a3eb  0000               add [bx+si],al
02a3ed  0000               add [bx+si],al
02a3ef  0000               add [bx+si],al
02a3f1  0000               add [bx+si],al
02a3f3  0000               add [bx+si],al
02a3f5  0000               add [bx+si],al
02a3f7  0000               add [bx+si],al
02a3f9  0000               add [bx+si],al
02a3fb  0000               add [bx+si],al
02a3fd  0000               add [bx+si],al
02a3ff  0000               add [bx+si],al
02a401  0000               add [bx+si],al
02a403  0000               add [bx+si],al
02a405  0000               add [bx+si],al
02a407  0000               add [bx+si],al
02a409  0000               add [bx+si],al
02a40b  0000               add [bx+si],al
02a40d  0000               add [bx+si],al
02a40f  0000               add [bx+si],al
02a411  0000               add [bx+si],al
02a413  0000               add [bx+si],al
02a415  0000               add [bx+si],al
02a417  0000               add [bx+si],al
02a419  0000               add [bx+si],al
02a41b  0000               add [bx+si],al
02a41d  0000               add [bx+si],al
02a41f  0000               add [bx+si],al
02a421  0000               add [bx+si],al
02a423  0000               add [bx+si],al
02a425  0000               add [bx+si],al
02a427  0000               add [bx+si],al
02a429  0000               add [bx+si],al
02a42b  0000               add [bx+si],al
02a42d  0000               add [bx+si],al
02a42f  0000               add [bx+si],al
02a431  0000               add [bx+si],al
02a433  0000               add [bx+si],al
02a435  0000               add [bx+si],al
02a437  0000               add [bx+si],al
02a439  0000               add [bx+si],al
02a43b  0000               add [bx+si],al
02a43d  0000               add [bx+si],al
02a43f  0000               add [bx+si],al
02a441  0000               add [bx+si],al
02a443  0000               add [bx+si],al
02a445  0000               add [bx+si],al
02a447  0000               add [bx+si],al
02a449  0000               add [bx+si],al
02a44b  0000               add [bx+si],al
02a44d  0000               add [bx+si],al
02a44f  0000               add [bx+si],al
02a451  0000               add [bx+si],al
02a453  0000               add [bx+si],al
02a455  0000               add [bx+si],al
02a457  0000               add [bx+si],al
02a459  0000               add [bx+si],al
02a45b  0000               add [bx+si],al
02a45d  0000               add [bx+si],al
02a45f  0000               add [bx+si],al
02a461  0000               add [bx+si],al
02a463  0000               add [bx+si],al
02a465  0000               add [bx+si],al
02a467  0000               add [bx+si],al
02a469  0000               add [bx+si],al
02a46b  0000               add [bx+si],al
02a46d  0000               add [bx+si],al
02a46f  0000               add [bx+si],al
02a471  0000               add [bx+si],al
02a473  0000               add [bx+si],al
02a475  0000               add [bx+si],al
02a477  0000               add [bx+si],al
02a479  0000               add [bx+si],al
02a47b  0000               add [bx+si],al
02a47d  0000               add [bx+si],al
02a47f  0000               add [bx+si],al
02a481  0000               add [bx+si],al
02a483  0000               add [bx+si],al
02a485  0000               add [bx+si],al
02a487  0000               add [bx+si],al
02a489  0000               add [bx+si],al
02a48b  0000               add [bx+si],al
02a48d  0000               add [bx+si],al
02a48f  0000               add [bx+si],al
02a491  0000               add [bx+si],al
02a493  0000               add [bx+si],al
02a495  0000               add [bx+si],al
02a497  0000               add [bx+si],al
02a499  0000               add [bx+si],al
02a49b  0000               add [bx+si],al
02a49d  0000               add [bx+si],al
02a49f  0000               add [bx+si],al
02a4a1  0000               add [bx+si],al
02a4a3  0000               add [bx+si],al
02a4a5  0000               add [bx+si],al
02a4a7  0000               add [bx+si],al
02a4a9  0000               add [bx+si],al
02a4ab  0000               add [bx+si],al
02a4ad  0000               add [bx+si],al
02a4af  0000               add [bx+si],al
02a4b1  0000               add [bx+si],al
02a4b3  0000               add [bx+si],al
02a4b5  0000               add [bx+si],al
02a4b7  0000               add [bx+si],al
02a4b9  0000               add [bx+si],al
02a4bb  0000               add [bx+si],al
02a4bd  0000               add [bx+si],al
02a4bf  0000               add [bx+si],al
02a4c1  0000               add [bx+si],al
02a4c3  0000               add [bx+si],al
02a4c5  0000               add [bx+si],al
02a4c7  0000               add [bx+si],al
02a4c9  0000               add [bx+si],al
02a4cb  0000               add [bx+si],al
02a4cd  0000               add [bx+si],al
02a4cf  0000               add [bx+si],al
02a4d1  0000               add [bx+si],al
02a4d3  0000               add [bx+si],al
02a4d5  0000               add [bx+si],al
02a4d7  0000               add [bx+si],al
02a4d9  0000               add [bx+si],al
02a4db  0000               add [bx+si],al
02a4dd  0000               add [bx+si],al
02a4df  0000               add [bx+si],al
02a4e1  0000               add [bx+si],al
02a4e3  0000               add [bx+si],al
02a4e5  0000               add [bx+si],al
02a4e7  0000               add [bx+si],al
02a4e9  0000               add [bx+si],al
02a4eb  0000               add [bx+si],al
02a4ed  0000               add [bx+si],al
02a4ef  0000               add [bx+si],al
02a4f1  0000               add [bx+si],al
02a4f3  0000               add [bx+si],al
02a4f5  0000               add [bx+si],al
02a4f7  0000               add [bx+si],al
02a4f9  0000               add [bx+si],al
02a4fb  0000               add [bx+si],al
02a4fd  0000               add [bx+si],al
02a4ff  0000               add [bx+si],al
02a501  0000               add [bx+si],al
02a503  0000               add [bx+si],al
02a505  0000               add [bx+si],al
02a507  0000               add [bx+si],al
02a509  0000               add [bx+si],al
02a50b  0000               add [bx+si],al
02a50d  0000               add [bx+si],al
02a50f  0000               add [bx+si],al
02a511  0000               add [bx+si],al
02a513  0000               add [bx+si],al
02a515  0000               add [bx+si],al
02a517  0000               add [bx+si],al
02a519  0000               add [bx+si],al
02a51b  0000               add [bx+si],al
02a51d  0000               add [bx+si],al
02a51f  0000               add [bx+si],al
02a521  0000               add [bx+si],al
02a523  0000               add [bx+si],al
02a525  0000               add [bx+si],al
02a527  0000               add [bx+si],al
02a529  0000               add [bx+si],al
02a52b  0000               add [bx+si],al
02a52d  0000               add [bx+si],al
02a52f  0000               add [bx+si],al
02a531  0000               add [bx+si],al
02a533  0000               add [bx+si],al
02a535  0000               add [bx+si],al
02a537  0000               add [bx+si],al
02a539  0000               add [bx+si],al
02a53b  0000               add [bx+si],al
02a53d  0000               add [bx+si],al
02a53f  0000               add [bx+si],al
02a541  0000               add [bx+si],al
02a543  0000               add [bx+si],al
02a545  0000               add [bx+si],al
02a547  0000               add [bx+si],al
02a549  0000               add [bx+si],al
02a54b  0000               add [bx+si],al
02a54d  0000               add [bx+si],al
02a54f  0000               add [bx+si],al
02a551  0000               add [bx+si],al
02a553  0000               add [bx+si],al
02a555  0000               add [bx+si],al
02a557  0000               add [bx+si],al
02a559  0000               add [bx+si],al
02a55b  0000               add [bx+si],al
02a55d  0000               add [bx+si],al
02a55f  0000               add [bx+si],al
02a561  0000               add [bx+si],al
02a563  0000               add [bx+si],al
02a565  0000               add [bx+si],al
02a567  0000               add [bx+si],al
02a569  0000               add [bx+si],al
02a56b  0000               add [bx+si],al
02a56d  0000               add [bx+si],al
02a56f  0000               add [bx+si],al
02a571  0000               add [bx+si],al
02a573  0000               add [bx+si],al
02a575  0000               add [bx+si],al
02a577  0000               add [bx+si],al
02a579  0000               add [bx+si],al
02a57b  0000               add [bx+si],al
02a57d  0000               add [bx+si],al
02a57f  0000               add [bx+si],al
02a581  0000               add [bx+si],al
02a583  0000               add [bx+si],al
02a585  0000               add [bx+si],al
02a587  0000               add [bx+si],al
02a589  0000               add [bx+si],al
02a58b  0000               add [bx+si],al
02a58d  0000               add [bx+si],al
02a58f  0000               add [bx+si],al
02a591  0000               add [bx+si],al
02a593  0000               add [bx+si],al
02a595  0000               add [bx+si],al
02a597  0000               add [bx+si],al
02a599  0000               add [bx+si],al
02a59b  0000               add [bx+si],al
02a59d  0000               add [bx+si],al
02a59f  0000               add [bx+si],al
02a5a1  0000               add [bx+si],al
02a5a3  0000               add [bx+si],al
02a5a5  0000               add [bx+si],al
02a5a7  0000               add [bx+si],al
02a5a9  0000               add [bx+si],al
02a5ab  0000               add [bx+si],al
02a5ad  0000               add [bx+si],al
02a5af  0000               add [bx+si],al
02a5b1  0000               add [bx+si],al
02a5b3  0000               add [bx+si],al
02a5b5  0000               add [bx+si],al
02a5b7  0000               add [bx+si],al
02a5b9  0000               add [bx+si],al
02a5bb  0000               add [bx+si],al
02a5bd  0000               add [bx+si],al
02a5bf  0000               add [bx+si],al
02a5c1  0000               add [bx+si],al
02a5c3  0000               add [bx+si],al
02a5c5  0000               add [bx+si],al
02a5c7  0000               add [bx+si],al
02a5c9  0000               add [bx+si],al
02a5cb  0000               add [bx+si],al
02a5cd  0000               add [bx+si],al
02a5cf  0000               add [bx+si],al
02a5d1  0000               add [bx+si],al
02a5d3  0000               add [bx+si],al
02a5d5  0000               add [bx+si],al
02a5d7  0000               add [bx+si],al
02a5d9  0000               add [bx+si],al
02a5db  0000               add [bx+si],al
02a5dd  0000               add [bx+si],al
02a5df  0000               add [bx+si],al
02a5e1  0000               add [bx+si],al
02a5e3  0000               add [bx+si],al
02a5e5  0000               add [bx+si],al
02a5e7  0000               add [bx+si],al
02a5e9  0000               add [bx+si],al
02a5eb  0000               add [bx+si],al
02a5ed  0000               add [bx+si],al
02a5ef  0000               add [bx+si],al
02a5f1  0000               add [bx+si],al
02a5f3  0000               add [bx+si],al
02a5f5  0000               add [bx+si],al
02a5f7  0000               add [bx+si],al
02a5f9  0000               add [bx+si],al
02a5fb  0000               add [bx+si],al
02a5fd  0000               add [bx+si],al
02a5ff  0000               add [bx+si],al
02a601  0000               add [bx+si],al
02a603  0000               add [bx+si],al
02a605  0000               add [bx+si],al
02a607  0000               add [bx+si],al
02a609  0000               add [bx+si],al
02a60b  0000               add [bx+si],al
02a60d  0000               add [bx+si],al
02a60f  0000               add [bx+si],al
02a611  0000               add [bx+si],al
02a613  0000               add [bx+si],al
02a615  0000               add [bx+si],al
02a617  0000               add [bx+si],al
02a619  0000               add [bx+si],al
02a61b  0000               add [bx+si],al
02a61d  0000               add [bx+si],al
02a61f  0000               add [bx+si],al
02a621  0000               add [bx+si],al
02a623  0000               add [bx+si],al
02a625  0000               add [bx+si],al
02a627  0000               add [bx+si],al
02a629  0000               add [bx+si],al
02a62b  0000               add [bx+si],al
02a62d  0000               add [bx+si],al
02a62f  0000               add [bx+si],al
02a631  0000               add [bx+si],al
02a633  0000               add [bx+si],al
02a635  0000               add [bx+si],al
02a637  0000               add [bx+si],al
02a639  0000               add [bx+si],al
02a63b  0000               add [bx+si],al
02a63d  0000               add [bx+si],al
02a63f  0000               add [bx+si],al
02a641  0000               add [bx+si],al
02a643  0000               add [bx+si],al
02a645  0000               add [bx+si],al
02a647  0000               add [bx+si],al
02a649  0000               add [bx+si],al
02a64b  0000               add [bx+si],al
02a64d  0000               add [bx+si],al
02a64f  0000               add [bx+si],al
02a651  0000               add [bx+si],al
02a653  0000               add [bx+si],al
02a655  0000               add [bx+si],al
02a657  0000               add [bx+si],al
02a659  0000               add [bx+si],al
02a65b  0000               add [bx+si],al
02a65d  0000               add [bx+si],al
02a65f  0000               add [bx+si],al
02a661  0000               add [bx+si],al
02a663  0000               add [bx+si],al
02a665  0000               add [bx+si],al
02a667  0000               add [bx+si],al
02a669  0000               add [bx+si],al
02a66b  0000               add [bx+si],al
02a66d  0000               add [bx+si],al
02a66f  0000               add [bx+si],al
02a671  0000               add [bx+si],al
02a673  0000               add [bx+si],al
02a675  0000               add [bx+si],al
02a677  0000               add [bx+si],al
02a679  0000               add [bx+si],al
02a67b  0000               add [bx+si],al
02a67d  0000               add [bx+si],al
02a67f  0000               add [bx+si],al
02a681  0000               add [bx+si],al
02a683  0000               add [bx+si],al
02a685  0000               add [bx+si],al
02a687  0000               add [bx+si],al
02a689  0000               add [bx+si],al
02a68b  0000               add [bx+si],al
02a68d  0000               add [bx+si],al
02a68f  0000               add [bx+si],al
02a691  0000               add [bx+si],al
02a693  0000               add [bx+si],al
02a695  0000               add [bx+si],al
02a697  0000               add [bx+si],al
02a699  0000               add [bx+si],al
02a69b  0000               add [bx+si],al
02a69d  0000               add [bx+si],al
02a69f  0000               add [bx+si],al
02a6a1  0000               add [bx+si],al
02a6a3  0000               add [bx+si],al
02a6a5  0000               add [bx+si],al
02a6a7  0000               add [bx+si],al
02a6a9  0000               add [bx+si],al
02a6ab  0000               add [bx+si],al
02a6ad  0000               add [bx+si],al
02a6af  0000               add [bx+si],al
02a6b1  0000               add [bx+si],al
02a6b3  0000               add [bx+si],al
02a6b5  0000               add [bx+si],al
02a6b7  0000               add [bx+si],al
02a6b9  0000               add [bx+si],al
02a6bb  0000               add [bx+si],al
02a6bd  0000               add [bx+si],al
02a6bf  0000               add [bx+si],al
02a6c1  0000               add [bx+si],al
02a6c3  0000               add [bx+si],al
02a6c5  0000               add [bx+si],al
02a6c7  0000               add [bx+si],al
02a6c9  0000               add [bx+si],al
02a6cb  0000               add [bx+si],al
02a6cd  0000               add [bx+si],al
02a6cf  0000               add [bx+si],al
02a6d1  0000               add [bx+si],al
02a6d3  0000               add [bx+si],al
02a6d5  0000               add [bx+si],al
02a6d7  0000               add [bx+si],al
02a6d9  0000               add [bx+si],al
02a6db  0000               add [bx+si],al
02a6dd  0000               add [bx+si],al
02a6df  0000               add [bx+si],al
02a6e1  0000               add [bx+si],al
02a6e3  0000               add [bx+si],al
02a6e5  0000               add [bx+si],al
02a6e7  0000               add [bx+si],al
02a6e9  0000               add [bx+si],al
02a6eb  0000               add [bx+si],al
02a6ed  0000               add [bx+si],al
02a6ef  0000               add [bx+si],al
02a6f1  0000               add [bx+si],al
02a6f3  0000               add [bx+si],al
02a6f5  0000               add [bx+si],al
02a6f7  0000               add [bx+si],al
02a6f9  0000               add [bx+si],al
02a6fb  0000               add [bx+si],al
02a6fd  0000               add [bx+si],al
02a6ff  0000               add [bx+si],al
02a701  0000               add [bx+si],al
02a703  0000               add [bx+si],al
02a705  0000               add [bx+si],al
02a707  0000               add [bx+si],al
02a709  0000               add [bx+si],al
02a70b  0000               add [bx+si],al
02a70d  0000               add [bx+si],al
02a70f  0000               add [bx+si],al
02a711  0000               add [bx+si],al
02a713  0000               add [bx+si],al
02a715  0000               add [bx+si],al
02a717  0000               add [bx+si],al
02a719  0000               add [bx+si],al
02a71b  0000               add [bx+si],al
02a71d  0000               add [bx+si],al
02a71f  0000               add [bx+si],al
02a721  0000               add [bx+si],al
02a723  0000               add [bx+si],al
02a725  0000               add [bx+si],al
02a727  0000               add [bx+si],al
02a729  0000               add [bx+si],al
02a72b  0000               add [bx+si],al
02a72d  0000               add [bx+si],al
02a72f  0000               add [bx+si],al
02a731  0000               add [bx+si],al
02a733  0000               add [bx+si],al
02a735  0000               add [bx+si],al
02a737  0000               add [bx+si],al
02a739  0000               add [bx+si],al
02a73b  0000               add [bx+si],al
02a73d  0000               add [bx+si],al
02a73f  0000               add [bx+si],al
02a741  0000               add [bx+si],al
02a743  0000               add [bx+si],al
02a745  0000               add [bx+si],al
02a747  0000               add [bx+si],al
02a749  0000               add [bx+si],al
02a74b  0000               add [bx+si],al
02a74d  0000               add [bx+si],al
02a74f  0000               add [bx+si],al
02a751  0000               add [bx+si],al
02a753  0000               add [bx+si],al
02a755  0000               add [bx+si],al
02a757  0000               add [bx+si],al
02a759  0000               add [bx+si],al
02a75b  0000               add [bx+si],al
02a75d  0000               add [bx+si],al
02a75f  0000               add [bx+si],al
02a761  0000               add [bx+si],al
02a763  0000               add [bx+si],al
02a765  0000               add [bx+si],al
02a767  0000               add [bx+si],al
02a769  0000               add [bx+si],al
02a76b  0000               add [bx+si],al
02a76d  0000               add [bx+si],al
02a76f  0000               add [bx+si],al
02a771  0000               add [bx+si],al
02a773  0000               add [bx+si],al
02a775  0000               add [bx+si],al
02a777  0000               add [bx+si],al
02a779  0000               add [bx+si],al
02a77b  0000               add [bx+si],al
02a77d  0000               add [bx+si],al
02a77f  0000               add [bx+si],al
02a781  0000               add [bx+si],al
02a783  0000               add [bx+si],al
02a785  0000               add [bx+si],al
02a787  0000               add [bx+si],al
02a789  0000               add [bx+si],al
02a78b  0000               add [bx+si],al
02a78d  0000               add [bx+si],al
02a78f  0000               add [bx+si],al
02a791  0000               add [bx+si],al
02a793  0000               add [bx+si],al
02a795  0000               add [bx+si],al
02a797  0000               add [bx+si],al
02a799  0000               add [bx+si],al
02a79b  0000               add [bx+si],al
02a79d  0000               add [bx+si],al
02a79f  0000               add [bx+si],al
02a7a1  0000               add [bx+si],al
02a7a3  0000               add [bx+si],al
02a7a5  0000               add [bx+si],al
02a7a7  0000               add [bx+si],al
02a7a9  0000               add [bx+si],al
02a7ab  0000               add [bx+si],al
02a7ad  0000               add [bx+si],al
02a7af  0000               add [bx+si],al
02a7b1  0000               add [bx+si],al
02a7b3  0000               add [bx+si],al
02a7b5  0000               add [bx+si],al
02a7b7  0000               add [bx+si],al
02a7b9  0000               add [bx+si],al
02a7bb  0000               add [bx+si],al
02a7bd  0000               add [bx+si],al
02a7bf  0000               add [bx+si],al
02a7c1  0000               add [bx+si],al
02a7c3  0000               add [bx+si],al
02a7c5  0000               add [bx+si],al
02a7c7  0000               add [bx+si],al
02a7c9  0000               add [bx+si],al
02a7cb  0000               add [bx+si],al
02a7cd  0000               add [bx+si],al
02a7cf  0000               add [bx+si],al
02a7d1  0000               add [bx+si],al
02a7d3  0000               add [bx+si],al
02a7d5  0000               add [bx+si],al
02a7d7  0000               add [bx+si],al
02a7d9  0000               add [bx+si],al
02a7db  0000               add [bx+si],al
02a7dd  0000               add [bx+si],al
02a7df  0000               add [bx+si],al
02a7e1  0000               add [bx+si],al
02a7e3  0000               add [bx+si],al
02a7e5  0000               add [bx+si],al
02a7e7  0000               add [bx+si],al
02a7e9  0000               add [bx+si],al
02a7eb  0000               add [bx+si],al
02a7ed  0000               add [bx+si],al
02a7ef  0000               add [bx+si],al
02a7f1  0000               add [bx+si],al
02a7f3  0000               add [bx+si],al
02a7f5  0000               add [bx+si],al
02a7f7  0000               add [bx+si],al
02a7f9  0000               add [bx+si],al
02a7fb  0000               add [bx+si],al
02a7fd  0000               add [bx+si],al
02a7ff  0000               add [bx+si],al
02a801  0000               add [bx+si],al
02a803  0000               add [bx+si],al
02a805  0000               add [bx+si],al
02a807  0000               add [bx+si],al
02a809  0000               add [bx+si],al
02a80b  0000               add [bx+si],al
02a80d  0000               add [bx+si],al
02a80f  0000               add [bx+si],al
02a811  0000               add [bx+si],al
02a813  0000               add [bx+si],al
02a815  0000               add [bx+si],al
02a817  0000               add [bx+si],al
02a819  0000               add [bx+si],al
02a81b  0000               add [bx+si],al
02a81d  0000               add [bx+si],al
02a81f  0000               add [bx+si],al
02a821  0000               add [bx+si],al
02a823  0000               add [bx+si],al
02a825  0000               add [bx+si],al
02a827  0000               add [bx+si],al
02a829  0000               add [bx+si],al
02a82b  0000               add [bx+si],al
02a82d  0000               add [bx+si],al
02a82f  0000               add [bx+si],al
02a831  0000               add [bx+si],al
02a833  0000               add [bx+si],al
02a835  0000               add [bx+si],al
02a837  0000               add [bx+si],al
02a839  0000               add [bx+si],al
02a83b  0000               add [bx+si],al
02a83d  0000               add [bx+si],al
02a83f  0000               add [bx+si],al
02a841  0000               add [bx+si],al
02a843  0000               add [bx+si],al
02a845  0000               add [bx+si],al
02a847  0000               add [bx+si],al
02a849  0000               add [bx+si],al
02a84b  0000               add [bx+si],al
02a84d  0000               add [bx+si],al
02a84f  0000               add [bx+si],al
02a851  0000               add [bx+si],al
02a853  0000               add [bx+si],al
02a855  0000               add [bx+si],al
02a857  0000               add [bx+si],al
02a859  0000               add [bx+si],al
02a85b  0000               add [bx+si],al
02a85d  0000               add [bx+si],al
02a85f  0000               add [bx+si],al
02a861  0000               add [bx+si],al
02a863  0000               add [bx+si],al
02a865  0000               add [bx+si],al
02a867  0000               add [bx+si],al
02a869  0000               add [bx+si],al
02a86b  0000               add [bx+si],al
02a86d  0000               add [bx+si],al
02a86f  0000               add [bx+si],al
02a871  0000               add [bx+si],al
02a873  0000               add [bx+si],al
02a875  0000               add [bx+si],al
02a877  0000               add [bx+si],al
02a879  0000               add [bx+si],al
02a87b  0000               add [bx+si],al
02a87d  0000               add [bx+si],al
02a87f  0000               add [bx+si],al
02a881  0000               add [bx+si],al
02a883  0000               add [bx+si],al
02a885  0000               add [bx+si],al
02a887  0000               add [bx+si],al
02a889  0000               add [bx+si],al
02a88b  0000               add [bx+si],al
02a88d  0000               add [bx+si],al
02a88f  0000               add [bx+si],al
02a891  0000               add [bx+si],al
02a893  0000               add [bx+si],al
02a895  0000               add [bx+si],al
02a897  0000               add [bx+si],al
02a899  0000               add [bx+si],al
02a89b  0000               add [bx+si],al
02a89d  0000               add [bx+si],al
02a89f  0000               add [bx+si],al
02a8a1  0000               add [bx+si],al
02a8a3  0000               add [bx+si],al
02a8a5  0000               add [bx+si],al
02a8a7  0000               add [bx+si],al
02a8a9  0000               add [bx+si],al
02a8ab  0000               add [bx+si],al
02a8ad  0000               add [bx+si],al
02a8af  0000               add [bx+si],al
02a8b1  0000               add [bx+si],al
02a8b3  0000               add [bx+si],al
02a8b5  0000               add [bx+si],al
02a8b7  0000               add [bx+si],al
02a8b9  0000               add [bx+si],al
02a8bb  0000               add [bx+si],al
02a8bd  0000               add [bx+si],al
02a8bf  0000               add [bx+si],al
02a8c1  0000               add [bx+si],al
02a8c3  0000               add [bx+si],al
02a8c5  0000               add [bx+si],al
02a8c7  0000               add [bx+si],al
02a8c9  0000               add [bx+si],al
02a8cb  0000               add [bx+si],al
02a8cd  0000               add [bx+si],al
02a8cf  0000               add [bx+si],al
02a8d1  0000               add [bx+si],al
02a8d3  0000               add [bx+si],al
02a8d5  0000               add [bx+si],al
02a8d7  0000               add [bx+si],al
02a8d9  0000               add [bx+si],al
02a8db  0000               add [bx+si],al
02a8dd  0000               add [bx+si],al
02a8df  0000               add [bx+si],al
02a8e1  0000               add [bx+si],al
02a8e3  0000               add [bx+si],al
02a8e5  0000               add [bx+si],al
02a8e7  0000               add [bx+si],al
02a8e9  0000               add [bx+si],al
02a8eb  0000               add [bx+si],al
02a8ed  0000               add [bx+si],al
02a8ef  0000               add [bx+si],al
02a8f1  0000               add [bx+si],al
02a8f3  0000               add [bx+si],al
02a8f5  0000               add [bx+si],al
02a8f7  0000               add [bx+si],al
02a8f9  0000               add [bx+si],al
02a8fb  0000               add [bx+si],al
02a8fd  0000               add [bx+si],al
02a8ff  0000               add [bx+si],al
02a901  0000               add [bx+si],al
02a903  0000               add [bx+si],al
02a905  0000               add [bx+si],al
02a907  0000               add [bx+si],al
02a909  0000               add [bx+si],al
02a90b  0000               add [bx+si],al
02a90d  0000               add [bx+si],al
02a90f  0000               add [bx+si],al
02a911  0000               add [bx+si],al
02a913  0000               add [bx+si],al
02a915  0000               add [bx+si],al
02a917  0000               add [bx+si],al
02a919  0000               add [bx+si],al
02a91b  0000               add [bx+si],al
02a91d  0000               add [bx+si],al
02a91f  0000               add [bx+si],al
02a921  0000               add [bx+si],al
02a923  0000               add [bx+si],al
02a925  0000               add [bx+si],al
02a927  0000               add [bx+si],al
02a929  0000               add [bx+si],al
02a92b  0000               add [bx+si],al
02a92d  0000               add [bx+si],al
02a92f  0000               add [bx+si],al
02a931  0000               add [bx+si],al
02a933  0000               add [bx+si],al
02a935  0000               add [bx+si],al
02a937  0000               add [bx+si],al
02a939  0000               add [bx+si],al
02a93b  0000               add [bx+si],al
02a93d  0000               add [bx+si],al
02a93f  0000               add [bx+si],al
02a941  0000               add [bx+si],al
02a943  0000               add [bx+si],al
02a945  0000               add [bx+si],al
02a947  0000               add [bx+si],al
02a949  0000               add [bx+si],al
02a94b  0000               add [bx+si],al
02a94d  0000               add [bx+si],al
02a94f  0000               add [bx+si],al
02a951  0000               add [bx+si],al
02a953  0000               add [bx+si],al
02a955  0000               add [bx+si],al
02a957  0000               add [bx+si],al
02a959  0000               add [bx+si],al
02a95b  0000               add [bx+si],al
02a95d  0000               add [bx+si],al
02a95f  0000               add [bx+si],al
02a961  0000               add [bx+si],al
02a963  0000               add [bx+si],al
02a965  0000               add [bx+si],al
02a967  0000               add [bx+si],al
02a969  0000               add [bx+si],al
02a96b  0000               add [bx+si],al
02a96d  0000               add [bx+si],al
02a96f  0000               add [bx+si],al
02a971  0000               add [bx+si],al
02a973  0000               add [bx+si],al
02a975  0000               add [bx+si],al
02a977  0000               add [bx+si],al
02a979  0000               add [bx+si],al
02a97b  0000               add [bx+si],al
02a97d  0000               add [bx+si],al
02a97f  0000               add [bx+si],al
02a981  0000               add [bx+si],al
02a983  0000               add [bx+si],al
02a985  0000               add [bx+si],al
02a987  0000               add [bx+si],al
02a989  0000               add [bx+si],al
02a98b  0000               add [bx+si],al
02a98d  0000               add [bx+si],al
02a98f  0000               add [bx+si],al
02a991  0000               add [bx+si],al
02a993  0000               add [bx+si],al
02a995  0000               add [bx+si],al
02a997  0000               add [bx+si],al
02a999  0000               add [bx+si],al
02a99b  0000               add [bx+si],al
02a99d  0000               add [bx+si],al
02a99f  0000               add [bx+si],al
02a9a1  0000               add [bx+si],al
02a9a3  0000               add [bx+si],al
02a9a5  0000               add [bx+si],al
02a9a7  0000               add [bx+si],al
02a9a9  0000               add [bx+si],al
02a9ab  0000               add [bx+si],al
02a9ad  0000               add [bx+si],al
02a9af  0000               add [bx+si],al
02a9b1  0000               add [bx+si],al
02a9b3  0000               add [bx+si],al
02a9b5  0000               add [bx+si],al
02a9b7  0000               add [bx+si],al
02a9b9  0000               add [bx+si],al
02a9bb  0000               add [bx+si],al
02a9bd  0000               add [bx+si],al
02a9bf  0000               add [bx+si],al
02a9c1  0000               add [bx+si],al
02a9c3  0000               add [bx+si],al
02a9c5  0000               add [bx+si],al
02a9c7  0000               add [bx+si],al
02a9c9  0000               add [bx+si],al
02a9cb  0000               add [bx+si],al
02a9cd  0000               add [bx+si],al
02a9cf  0000               add [bx+si],al
02a9d1  0000               add [bx+si],al
02a9d3  0000               add [bx+si],al
02a9d5  0000               add [bx+si],al
02a9d7  0000               add [bx+si],al
02a9d9  0000               add [bx+si],al
02a9db  0000               add [bx+si],al
02a9dd  0000               add [bx+si],al
02a9df  0000               add [bx+si],al
02a9e1  0000               add [bx+si],al
02a9e3  0000               add [bx+si],al
02a9e5  0000               add [bx+si],al
02a9e7  0000               add [bx+si],al
02a9e9  0000               add [bx+si],al
02a9eb  0000               add [bx+si],al
02a9ed  0000               add [bx+si],al
02a9ef  0000               add [bx+si],al
02a9f1  0000               add [bx+si],al
02a9f3  0000               add [bx+si],al
02a9f5  0000               add [bx+si],al
02a9f7  0000               add [bx+si],al
02a9f9  0000               add [bx+si],al
02a9fb  0000               add [bx+si],al
02a9fd  0000               add [bx+si],al
02a9ff  0000               add [bx+si],al
02aa01  0000               add [bx+si],al
02aa03  0000               add [bx+si],al
02aa05  0000               add [bx+si],al
02aa07  0000               add [bx+si],al
02aa09  0000               add [bx+si],al
02aa0b  0000               add [bx+si],al
02aa0d  0000               add [bx+si],al
02aa0f  08FF               or bh,bh
02aa11  FF                 db 0xff
02aa12  FF                 db 0xff
02aa13  FF                 db 0xff
02aa14  FF                 db 0xff
02aa15  FF00               inc word [bx+si]
02aa17  0000               add [bx+si],al
02aa19  00454D             add [di+0x4d],al
02aa1c  4D                 dec bp
02aa1d  58                 pop ax
02aa1e  58                 pop ax
02aa1f  58                 pop ax
02aa20  58                 pop ax
02aa21  0000               add [bx+si],al
02aa23  0000               add [bx+si],al
02aa25  0000               add [bx+si],al
02aa27  004347             add [bp+di+0x47],al
02aa2a  41                 inc cx
02aa2b  2033               and [bp+di],dh
02aa2d  3230               xor dh,[bx+si]
02aa2f  7832               js 0x2aa63
02aa31  3030               xor [bx+si],dh
02aa33  7834               js 0x2aa69
02aa35  2020               and [bx+si],ah
02aa37  2020               and [bx+si],ah
02aa39  2020               and [bx+si],ah
02aa3b  2000               and [bx+si],al
02aa3d  0402               add al,0x2
02aa3f  40                 inc ax
02aa40  01C8               add ax,cx
02aa42  0001               add [bx+di],al
02aa44  0100               add [bx+si],ax
02aa46  B80000             mov ax,0x0
02aa49  0100               add [bx+si],ax
02aa4b  0000               add [bx+si],al
02aa4d  0000               add [bx+si],al
02aa4f  0000               add [bx+si],al
02aa51  0000               add [bx+si],al
02aa53  0000               add [bx+si],al
02aa55  0000               add [bx+si],al
02aa57  0000               add [bx+si],al
02aa59  0000               add [bx+si],al
02aa5b  0000               add [bx+si],al
02aa5d  0000               add [bx+si],al
02aa5f  014347             add [bp+di+0x47],ax
02aa62  41                 inc cx
02aa63  20363430           and [0x3034],dh
02aa67  7832               js 0x2aa9b
02aa69  3030               xor [bx+si],dh
02aa6b  7832               js 0x2aa9f
02aa6d  2020               and [bx+si],ah
02aa6f  2020               and [bx+si],ah
02aa71  2020               and [bx+si],ah
02aa73  2000               and [bx+si],al
02aa75  06                 push es
02aa76  018002C8           add [bx+si-0x37fe],ax
02aa7a  0001               add [bx+di],al
02aa7c  0100               add [bx+si],ax
02aa7e  B80000             mov ax,0x0
02aa81  0200               add al,[bx+si]
02aa83  0000               add [bx+si],al
02aa85  0000               add [bx+si],al
02aa87  0000               add [bx+si],al
02aa89  0000               add [bx+si],al
02aa8b  0000               add [bx+si],al
02aa8d  0000               add [bx+si],al
02aa8f  0000               add [bx+si],al
02aa91  0000               add [bx+si],al
02aa93  0000               add [bx+si],al
02aa95  0000               add [bx+si],al
02aa97  024547             add al,[di+0x47]
02aa9a  41                 inc cx
02aa9b  2033               and [bp+di],dh
02aa9d  3230               xor dh,[bx+si]
02aa9f  7832               js 0x2aad3
02aaa1  3030               xor [bx+si],dh
02aaa3  7831               js 0x2aad6
02aaa5  362020             and [ss:bx+si],ah
02aaa8  2020               and [bx+si],ah
02aaaa  2020               and [bx+si],ah
02aaac  000D               add [di],cl
02aaae  014001             add [bx+si+0x1],ax
02aab1  C8000408           enter 0x400,0x8
02aab5  00A00020           add [bx+si+0x2000],ah
02aab9  0300               add ax,[bx+si]
02aabb  0000               add [bx+si],al
02aabd  0000               add [bx+si],al
02aabf  0000               add [bx+si],al
02aac1  0000               add [bx+si],al
02aac3  0000               add [bx+si],al
02aac5  0000               add [bx+si],al
02aac7  0000               add [bx+si],al
02aac9  0000               add [bx+si],al
02aacb  0000               add [bx+si],al
02aacd  0000               add [bx+si],al
02aacf  034547             add ax,[di+0x47]
02aad2  41                 inc cx
02aad3  20363430           and [0x3034],dh
02aad7  7832               js 0x2ab0b
02aad9  3030               xor [bx+si],dh
02aadb  7831               js 0x2ab0e
02aadd  362020             and [ss:bx+si],ah
02aae0  2020               and [bx+si],ah
02aae2  2020               and [bx+si],ah
02aae4  000E0180           add [0x8001],cl
02aae8  02C8               add cl,al
02aaea  0004               add [si],al
02aaec  0400               add al,0x0
02aaee  A00040             mov al,[0x4000]
02aaf1  0300               add ax,[bx+si]
02aaf3  0000               add [bx+si],al
02aaf5  0000               add [bx+si],al
02aaf7  0000               add [bx+si],al
02aaf9  0000               add [bx+si],al
02aafb  0000               add [bx+si],al
02aafd  0000               add [bx+si],al
02aaff  0000               add [bx+si],al
02ab01  0000               add [bx+si],al
02ab03  0000               add [bx+si],al
02ab05  0000               add [bx+si],al
02ab07  0445               add al,0x45
02ab09  47                 inc di
02ab0a  41                 inc cx
02ab0b  20363430           and [0x3034],dh
02ab0f  7833               js 0x2ab44
02ab11  353078             xor ax,0x7830
02ab14  3220               xor ah,[bx+si]
02ab16  2020               and [bx+si],ah
02ab18  2020               and [bx+si],ah
02ab1a  2020               and [bx+si],ah
02ab1c  000F               add [bx],cl
02ab1e  0180025E           add [bx+si+0x5e02],ax
02ab22  0101               add [bx+di],ax
02ab24  0200               add al,[bx+si]
02ab26  A00080             mov al,[0x8000]
02ab29  0000               add [bx+si],al
02ab2b  0000               add [bx+si],al
02ab2d  0000               add [bx+si],al
02ab2f  0000               add [bx+si],al
02ab31  0000               add [bx+si],al
02ab33  0000               add [bx+si],al
02ab35  0000               add [bx+si],al
02ab37  0000               add [bx+si],al
02ab39  0000               add [bx+si],al
02ab3b  0000               add [bx+si],al
02ab3d  0000               add [bx+si],al
02ab3f  054547             add ax,0x4745
02ab42  41                 inc cx
02ab43  20363430           and [0x3034],dh
02ab47  7833               js 0x2ab7c
02ab49  353078             xor ax,0x7830
02ab4c  31362020           xor [0x2020],si
02ab50  2020               and [bx+si],ah
02ab52  2020               and [bx+si],ah
02ab54  0010               add [bx+si],dl
02ab56  0180025E           add [bx+si+0x5e02],ax
02ab5a  0104               add [si],ax
02ab5c  0200               add al,[bx+si]
02ab5e  A00080             mov al,[0x8000]
02ab61  0300               add ax,[bx+si]
02ab63  0000               add [bx+si],al
02ab65  0000               add [bx+si],al
02ab67  0000               add [bx+si],al
02ab69  0000               add [bx+si],al
02ab6b  0000               add [bx+si],al
02ab6d  0000               add [bx+si],al
02ab6f  0000               add [bx+si],al
02ab71  0000               add [bx+si],al
02ab73  0000               add [bx+si],al
02ab75  0000               add [bx+si],al
02ab77  06                 push es
02ab78  56                 push si
02ab79  47                 inc di
02ab7a  41                 inc cx
02ab7b  20363430           and [0x3034],dh
02ab7f  7834               js 0x2abb5
02ab81  3830               cmp [bx+si],dh
02ab83  7832               js 0x2abb7
02ab85  2020               and [bx+si],ah
02ab87  2020               and [bx+si],ah
02ab89  2020               and [bx+si],ah
02ab8b  2000               and [bx+si],al
02ab8d  1101               adc [bx+di],ax
02ab8f  8002E0             add byte [bp+si],0xe0
02ab92  0101               add [bx+di],ax
02ab94  0100               add [bx+si],ax
02ab96  A00000             mov al,[0x0]
02ab99  0000               add [bx+si],al
02ab9b  0000               add [bx+si],al
02ab9d  0000               add [bx+si],al
02ab9f  0000               add [bx+si],al
02aba1  0000               add [bx+si],al
02aba3  0000               add [bx+si],al
02aba5  0000               add [bx+si],al
02aba7  0000               add [bx+si],al
02aba9  0000               add [bx+si],al
02abab  0000               add [bx+si],al
02abad  0000               add [bx+si],al
02abaf  07                 pop es
02abb0  56                 push si
02abb1  47                 inc di
02abb2  41                 inc cx
02abb3  20363430           and [0x3034],dh
02abb7  7834               js 0x2abed
02abb9  3830               cmp [bx+si],dh
02abbb  7831               js 0x2abee
02abbd  362020             and [ss:bx+si],ah
02abc0  2020               and [bx+si],ah
02abc2  2020               and [bx+si],ah
02abc4  0012               add [bp+si],dl
02abc6  018002E0           add [bx+si-0x1ffe],ax
02abca  0104               add [si],ax
02abcc  0100               add [bx+si],ax
02abce  A00000             mov al,[0x0]
02abd1  0400               add al,0x0
02abd3  0000               add [bx+si],al
02abd5  0000               add [bx+si],al
02abd7  0000               add [bx+si],al
02abd9  0000               add [bx+si],al
02abdb  0000               add [bx+si],al
02abdd  0000               add [bx+si],al
02abdf  0000               add [bx+si],al
02abe1  0000               add [bx+si],al
02abe3  0000               add [bx+si],al
02abe5  0000               add [bx+si],al
02abe7  085647             or [bp+0x47],dl
02abea  41                 inc cx
02abeb  2033               and [bp+di],dh
02abed  3230               xor dh,[bx+si]
02abef  7832               js 0x2ac23
02abf1  3030               xor [bx+si],dh
02abf3  7832               js 0x2ac27
02abf5  353620             xor ax,0x2036
02abf8  2020               and [bx+si],ah
02abfa  2020               and [bx+si],ah
02abfc  0013               add [bp+di],dl
02abfe  084001             or [bx+si+0x1],al
02ac01  C8000101           enter 0x100,0x1
02ac05  00A00000           add [bx+si+0x0],ah
02ac09  050000             add ax,0x0
02ac0c  0000               add [bx+si],al
02ac0e  0000               add [bx+si],al
02ac10  0000               add [bx+si],al
02ac12  0000               add [bx+si],al
02ac14  0000               add [bx+si],al
02ac16  0000               add [bx+si],al
02ac18  0000               add [bx+si],al
02ac1a  0000               add [bx+si],al
02ac1c  0000               add [bx+si],al
02ac1e  0009               add [bx+di],cl
02ac20  48                 dec ax
02ac21  657263             gs jc 0xac87
02ac24  756C               jnz 0x2ac92
02ac26  657320             gs jnc 0xac49
02ac29  37                 aaa
02ac2a  3230               xor dh,[bx+si]
02ac2c  7833               js 0x2ac61
02ac2e  3438               xor al,0x38
02ac30  7832               js 0x2ac64
02ac32  2020               and [bx+si],ah
02ac34  0000               add [bx+si],al
02ac36  01D0               add ax,dx
02ac38  025C01             add bl,[si+0x1]
02ac3b  0102               add [bp+si],ax
02ac3d  00B00080           add [bx+si-0x8000],dh
02ac41  0000               add [bx+si],al
02ac43  0000               add [bx+si],al
02ac45  0000               add [bx+si],al
02ac47  0000               add [bx+si],al
02ac49  0000               add [bx+si],al
02ac4b  0000               add [bx+si],al
02ac4d  0000               add [bx+si],al
02ac4f  0000               add [bx+si],al
02ac51  0000               add [bx+si],al
02ac53  0000               add [bx+si],al
02ac55  0000               add [bx+si],al
02ac57  0A5473             or dl,[si+0x73]
02ac5a  656E               gs outsb
02ac5c  672038             and [eax],bh
02ac5f  3030               xor [bx+si],dh
02ac61  7836               js 0x2ac99
02ac63  3030               xor [bx+si],dh
02ac65  7831               js 0x2ac98
02ac67  362020             and [ss:bx+si],ah
02ac6a  2020               and [bx+si],ah
02ac6c  0029               add [bx+di],ch
02ac6e  0120               add [bx+si],sp
02ac70  035802             add bx,[bx+si+0x2]
02ac73  0401               add al,0x1
02ac75  00A00000           add [bx+si+0x0],ah
02ac79  0400               add al,0x0
02ac7b  0000               add [bx+si],al
02ac7d  0000               add [bx+si],al
02ac7f  0000               add [bx+si],al
02ac81  0000               add [bx+si],al
02ac83  0000               add [bx+si],al
02ac85  0000               add [bx+si],al
02ac87  0000               add [bx+si],al
02ac89  0000               add [bx+si],al
02ac8b  0000               add [bx+si],al
02ac8d  0000               add [bx+si],al
02ac8f  0B5473             or dx,[si+0x73]
02ac92  656E               gs outsb
02ac94  672036             and [esi],dh
02ac97  3430               xor al,0x30
02ac99  7833               js 0x2acce
02ac9b  353078             xor ax,0x7830
02ac9e  3235               xor dh,[di]
02aca0  362020             and [ss:bx+si],ah
02aca3  2000               and [bx+si],al
02aca5  2D0880             sub ax,0x8008
02aca8  025E01             add bl,[bp+0x1]
02acab  0101               add [bx+di],ax
02acad  00A00000           add [bx+si+0x0],ah
02acb1  050000             add ax,0x0
02acb4  0000               add [bx+si],al
02acb6  0000               add [bx+si],al
02acb8  0000               add [bx+si],al
02acba  0000               add [bx+si],al
02acbc  0000               add [bx+si],al
02acbe  0000               add [bx+si],al
02acc0  0000               add [bx+si],al
02acc2  0000               add [bx+si],al
02acc4  0000               add [bx+si],al
02acc6  000C               add [si],cl
02acc8  54                 push sp
02acc9  7365               jnc 0x2ad30
02accb  6E                 outsb
02accc  672036             and [esi],dh
02accf  3430               xor al,0x30
02acd1  7834               js 0x2ad07
02acd3  3830               cmp [bx+si],dh
02acd5  7832               js 0x2ad09
02acd7  353620             xor ax,0x2036
02acda  2020               and [bx+si],ah
02acdc  002E0880           add [0x8008],ch
02ace0  02E0               add ah,al
02ace2  0101               add [bx+di],ax
02ace4  0100               add [bx+si],ax
02ace6  A00000             mov al,[0x0]
02ace9  050000             add ax,0x0
02acec  0000               add [bx+si],al
02acee  0000               add [bx+si],al
02acf0  0000               add [bx+si],al
02acf2  0000               add [bx+si],al
02acf4  0000               add [bx+si],al
02acf6  0000               add [bx+si],al
02acf8  0000               add [bx+si],al
02acfa  0000               add [bx+si],al
02acfc  0000               add [bx+si],al
02acfe  000D               add [di],cl
02ad00  54                 push sp
02ad01  7365               jnc 0x2ad68
02ad03  6E                 outsb
02ad04  672038             and [eax],bh
02ad07  3030               xor [bx+si],dh
02ad09  7836               js 0x2ad41
02ad0b  3030               xor [bx+si],dh
02ad0d  7832               js 0x2ad41
02ad0f  353620             xor ax,0x2036
02ad12  2020               and [bx+si],ah
02ad14  0030               add [bx+si],dh
02ad16  0820               or [bx+si],ah
02ad18  035802             add bx,[bx+si+0x2]
02ad1b  0101               add [bx+di],ax
02ad1d  00A00000           add [bx+si+0x0],ah
02ad21  050000             add ax,0x0
02ad24  0000               add [bx+si],al
02ad26  0000               add [bx+si],al
02ad28  0000               add [bx+si],al
02ad2a  0000               add [bx+si],al
02ad2c  0000               add [bx+si],al
02ad2e  0000               add [bx+si],al
02ad30  0000               add [bx+si],al
02ad32  0000               add [bx+si],al
02ad34  0000               add [bx+si],al
02ad36  000E5061           add [0x6150],cl
02ad3a  7261               jc 0x2ad9d
02ad3c  646973652038       imul si,[fs:bp+di+0x65],word 0x3820
02ad42  3030               xor [bx+si],dh
02ad44  7836               js 0x2ad7c
02ad46  3030               xor [bx+si],dh
02ad48  7831               js 0x2ad7b
02ad4a  362000             and [ss:bx+si],al
02ad4d  58                 pop ax
02ad4e  0120               add [bx+si],sp
02ad50  035802             add bx,[bx+si+0x2]
02ad53  0401               add al,0x1
02ad55  00A00000           add [bx+si+0x0],ah
02ad59  0400               add al,0x0
02ad5b  0000               add [bx+si],al
02ad5d  0000               add [bx+si],al
02ad5f  0000               add [bx+si],al
02ad61  0000               add [bx+si],al
02ad63  0000               add [bx+si],al
02ad65  0000               add [bx+si],al
02ad67  0000               add [bx+si],al
02ad69  0000               add [bx+si],al
02ad6b  0000               add [bx+si],al
02ad6d  0000               add [bx+si],al
02ad6f  0F506172           movmskps esp,xmm12
02ad73  61                 popa
02ad74  646973652038       imul si,[fs:bp+di+0x65],word 0x3820
02ad7a  3030               xor [bx+si],dh
02ad7c  7836               js 0x2adb4
02ad7e  3030               xor [bx+si],dh
02ad80  7832               js 0x2adb4
02ad82  2020               and [bx+si],ah
02ad84  005901             add [bx+di+0x1],bl
02ad87  2003               and [bp+di],al
02ad89  58                 pop ax
02ad8a  0201               add al,[bx+di]
02ad8c  0100               add [bx+si],ax
02ad8e  A00000             mov al,[0x0]
02ad91  0000               add [bx+si],al
02ad93  0000               add [bx+si],al
02ad95  0000               add [bx+si],al
02ad97  0000               add [bx+si],al
02ad99  0000               add [bx+si],al
02ad9b  0000               add [bx+si],al
02ad9d  0000               add [bx+si],al
02ad9f  0000               add [bx+si],al
02ada1  0000               add [bx+si],al
02ada3  0000               add [bx+si],al
02ada5  0000               add [bx+si],al
02ada7  105061             adc [bx+si+0x61],dl
02adaa  7261               jc 0x2ae0d
02adac  646973652036       imul si,[fs:bp+di+0x65],word 0x3620
02adb2  3430               xor al,0x30
02adb4  7834               js 0x2adea
02adb6  3030               xor [bx+si],dh
02adb8  7832               js 0x2adec
02adba  353600             xor ax,0x36
02adbd  5E                 pop si
02adbe  08800290           or [bx+si-0x6ffe],al
02adc2  0101               add [bx+di],ax
02adc4  0100               add [bx+si],ax
02adc6  A00000             mov al,[0x0]
02adc9  050000             add ax,0x0
02adcc  0000               add [bx+si],al
02adce  0000               add [bx+si],al
02add0  0000               add [bx+si],al
02add2  0000               add [bx+si],al
02add4  0000               add [bx+si],al
02add6  0000               add [bx+si],al
02add8  0000               add [bx+si],al
02adda  0000               add [bx+si],al
02addc  0000               add [bx+si],al
02adde  0011               add [bx+di],dl
02ade0  50                 push ax
02ade1  61                 popa
02ade2  7261               jc 0x2ae45
02ade4  646973652036       imul si,[fs:bp+di+0x65],word 0x3620
02adea  3430               xor al,0x30
02adec  7834               js 0x2ae22
02adee  3830               cmp [bx+si],dh
02adf0  7832               js 0x2ae24
02adf2  353600             xor ax,0x36
02adf5  5F                 pop di
02adf6  088002E0           or [bx+si-0x1ffe],al
02adfa  0101               add [bx+di],ax
02adfc  0100               add [bx+si],ax
02adfe  A00000             mov al,[0x0]
02ae01  050000             add ax,0x0
02ae04  0000               add [bx+si],al
02ae06  0000               add [bx+si],al
02ae08  0000               add [bx+si],al
02ae0a  0000               add [bx+si],al
02ae0c  0000               add [bx+si],al
02ae0e  0000               add [bx+si],al
02ae10  0000               add [bx+si],al
02ae12  0000               add [bx+si],al
02ae14  0000               add [bx+si],al
02ae16  0012               add [bp+si],dl
02ae18  56                 push si
02ae19  6964656F37         imul sp,[si+0x65],word 0x376f
02ae1e  2038               and [bx+si],bh
02ae20  3030               xor [bx+si],dh
02ae22  7836               js 0x2ae5a
02ae24  3030               xor [bx+si],dh
02ae26  7831               js 0x2ae59
02ae28  362020             and [ss:bx+si],ah
02ae2b  2000               and [bx+si],al
02ae2d  16                 push ss
02ae2e  0120               add [bx+si],sp
02ae30  035802             add bx,[bx+si+0x2]
02ae33  0401               add al,0x1
02ae35  00A00000           add [bx+si+0x0],ah
02ae39  0400               add al,0x0
02ae3b  0000               add [bx+si],al
02ae3d  0000               add [bx+si],al
02ae3f  0000               add [bx+si],al
02ae41  0000               add [bx+si],al
02ae43  0000               add [bx+si],al
02ae45  0000               add [bx+si],al
02ae47  0000               add [bx+si],al
02ae49  0000               add [bx+si],al
02ae4b  0000               add [bx+si],al
02ae4d  0000               add [bx+si],al
02ae4f  135669             adc dx,[bp+0x69]
02ae52  64656F             gs outsw
02ae55  37                 aaa
02ae56  20363430           and [0x3034],dh
02ae5a  7834               js 0x2ae90
02ae5c  3030               xor [bx+si],dh
02ae5e  7832               js 0x2ae92
02ae60  353620             xor ax,0x2036
02ae63  2000               and [bx+si],al
02ae65  1A08               sbb cl,[bx+si]
02ae67  800290             add byte [bp+si],0x90
02ae6a  0101               add [bx+di],ax
02ae6c  0100               add [bx+si],ax
02ae6e  A00000             mov al,[0x0]
02ae71  050000             add ax,0x0
02ae74  0000               add [bx+si],al
02ae76  0000               add [bx+si],al
02ae78  0000               add [bx+si],al
02ae7a  0000               add [bx+si],al
02ae7c  0000               add [bx+si],al
02ae7e  0000               add [bx+si],al
02ae80  0000               add [bx+si],al
02ae82  0000               add [bx+si],al
02ae84  0000               add [bx+si],al
02ae86  0014               add [si],dl
02ae88  56                 push si
02ae89  6964656F37         imul sp,[si+0x65],word 0x376f
02ae8e  20363430           and [0x3034],dh
02ae92  7834               js 0x2aec8
02ae94  3830               cmp [bx+si],dh
02ae96  7832               js 0x2aeca
02ae98  353620             xor ax,0x2036
02ae9b  2000               and [bx+si],al
02ae9d  1B08               sbb cx,[bx+si]
02ae9f  8002E0             add byte [bp+si],0xe0
02aea2  0101               add [bx+di],ax
02aea4  0100               add [bx+si],ax
02aea6  A00000             mov al,[0x0]
02aea9  050000             add ax,0x0
02aeac  0000               add [bx+si],al
02aeae  0000               add [bx+si],al
02aeb0  0000               add [bx+si],al
02aeb2  0000               add [bx+si],al
02aeb4  0000               add [bx+si],al
02aeb6  0000               add [bx+si],al
02aeb8  0000               add [bx+si],al
02aeba  0000               add [bx+si],al
02aebc  0000               add [bx+si],al
02aebe  0015               add [di],dl
02aec0  56                 push si
02aec1  6964656F37         imul sp,[si+0x65],word 0x376f
02aec6  2038               and [bx+si],bh
02aec8  3030               xor [bx+si],dh
02aeca  7836               js 0x2af02
02aecc  3030               xor [bx+si],dh
02aece  7832               js 0x2af02
02aed0  353620             xor ax,0x2036
02aed3  2000               and [bx+si],al
02aed5  1D0820             sbb ax,0x2008
02aed8  035802             add bx,[bx+si+0x2]
02aedb  0101               add [bx+di],ax
02aedd  00A00000           add [bx+si+0x0],ah
02aee1  050000             add ax,0x0
02aee4  0000               add [bx+si],al
02aee6  0000               add [bx+si],al
02aee8  0000               add [bx+si],al
02aeea  0000               add [bx+si],al
02aeec  0000               add [bx+si],al
02aeee  0000               add [bx+si],al
02aef0  0000               add [bx+si],al
02aef2  0000               add [bx+si],al
02aef4  0000               add [bx+si],al
02aef6  0035               add [di],dh
02aef8  2D2E07             sub ax,0x72e
02aefb  5B                 pop bx
02aefc  025757             add dl,[bx+0x57]
02aeff  0203               add al,[bp+di]
02af01  0000               add [bx+si],al
02af03  61                 popa
02af04  50                 push ax
02af05  52                 push dx
02af06  0F19061919         hint_nop8 word [0x1919]
02af0b  020D               add cl,[di]
02af0d  0B0C               or cx,[si]
02af0f  0000               add [bx+si],al
02af11  0000               add [bx+si],al
02af13  0000               add [bx+si],al
02af15  0000               add [bx+si],al
02af17  0000               add [bx+si],al
02af19  0000               add [bx+si],al
02af1b  0000               add [bx+si],al
02af1d  0000               add [bx+si],al
02af1f  0000               add [bx+si],al
02af21  0000               add [bx+si],al
02af23  0020               add [bx+si],ah
02af25  50                 push ax
02af26  43                 inc bx
02af27  58                 pop ax
02af28  205465             and [si+0x65],dl
02af2b  7874               js 0x2afa1
02af2d  2031               and [bx+di],dh
02af2f  2E3032             xor [cs:bp+si],dh
02af32  20436F             and [bp+di+0x6f],al
02af35  7079               jo 0x2afb0
02af37  7269               jc 0x2afa2
02af39  67687420           push word 0x2074
02af3d  286329             sub [bp+di+0x29],ah
02af40  204765             and [bx+0x65],al
02af43  6E                 outsb
02af44  7573               jnz 0x2afb9
02af46  204D69             and [di+0x69],cl
02af49  63726F             arpl [bp+si+0x6f],si
02af4c  7072               jo 0x2afc0
02af4e  6F                 outsw
02af4f  677261             jc 0x2afb3
02af52  6D                 insw
02af53  6D                 insw
02af54  696E672C20         imul bp,[bp+0x67],word 0x202c
02af59  49                 dec cx
02af5a  6E                 outsb
02af5b  632E2031           arpl [0x3120],bp
02af5f  3938               cmp [bx+si],di
02af61  382D               cmp [di],ch
02af63  3839               cmp [bx+di],bh
02af65  20416C             and [bx+di+0x6c],al
02af68  6C                 insb
02af69  205269             and [bp+si+0x69],dl
02af6c  67687473           push word 0x7374
02af70  205265             and [bp+si+0x65],dl
02af73  7365               jnc 0x2afda
02af75  7276               jc 0x2afed
02af77  65642E204368       and [cs:bp+di+0x68],al
02af7d  7269               jc 0x2afe8
02af7f  7374               jnc 0x2aff5
02af81  6F                 outsw
02af82  7068               jo 0x2afec
02af84  657220             gs jc 0xafa7
02af87  41                 inc cx
02af88  2E20486F           and [cs:bx+si+0x6f],cl
02af8c  7761               ja 0x2afef
02af8e  7264               jc 0x2aff4
02af90  2000               and [bx+si],al
02af92  0000               add [bx+si],al
02af94  0000               add [bx+si],al
02af96  0000               add [bx+si],al
02af98  0000               add [bx+si],al
02af9a  0000               add [bx+si],al
02af9c  0000               add [bx+si],al
02af9e  0000               add [bx+si],al
02afa0  0000               add [bx+si],al
02afa2  0000               add [bx+si],al
02afa4  0000               add [bx+si],al
02afa6  0000               add [bx+si],al
02afa8  0000               add [bx+si],al
02afaa  0000               add [bx+si],al
02afac  0000               add [bx+si],al
02afae  0000               add [bx+si],al
02afb0  0000               add [bx+si],al
02afb2  0000               add [bx+si],al
02afb4  0000               add [bx+si],al
02afb6  0000               add [bx+si],al
02afb8  0000               add [bx+si],al
02afba  0000               add [bx+si],al
02afbc  0000               add [bx+si],al
02afbe  0000               add [bx+si],al
02afc0  0000               add [bx+si],al
02afc2  0000               add [bx+si],al
02afc4  0000               add [bx+si],al
02afc6  0000               add [bx+si],al
02afc8  0000               add [bx+si],al
02afca  0000               add [bx+si],al
02afcc  0000               add [bx+si],al
02afce  0000               add [bx+si],al
02afd0  0000               add [bx+si],al
02afd2  0000               add [bx+si],al
02afd4  0000               add [bx+si],al
02afd6  0000               add [bx+si],al
02afd8  0000               add [bx+si],al
02afda  0000               add [bx+si],al
02afdc  0000               add [bx+si],al
02afde  0000               add [bx+si],al
02afe0  0000               add [bx+si],al
02afe2  0000               add [bx+si],al
02afe4  0000               add [bx+si],al
02afe6  0000               add [bx+si],al
02afe8  0000               add [bx+si],al
02afea  0000               add [bx+si],al
02afec  0000               add [bx+si],al
02afee  0000               add [bx+si],al
02aff0  0000               add [bx+si],al
02aff2  0000               add [bx+si],al
02aff4  0000               add [bx+si],al
02aff6  0000               add [bx+si],al
02aff8  0000               add [bx+si],al
02affa  0000               add [bx+si],al
02affc  0000               add [bx+si],al
02affe  0000               add [bx+si],al
02b000  0000               add [bx+si],al
02b002  0000               add [bx+si],al
02b004  0000               add [bx+si],al
02b006  0000               add [bx+si],al
02b008  0000               add [bx+si],al
02b00a  0000               add [bx+si],al
02b00c  0000               add [bx+si],al
02b00e  0000               add [bx+si],al
02b010  0000               add [bx+si],al
02b012  0000               add [bx+si],al
02b014  0000               add [bx+si],al
02b016  0000               add [bx+si],al
02b018  0000               add [bx+si],al
02b01a  0000               add [bx+si],al
02b01c  0000               add [bx+si],al
02b01e  0000               add [bx+si],al
02b020  0000               add [bx+si],al
02b022  0000               add [bx+si],al
02b024  0000               add [bx+si],al
02b026  0000               add [bx+si],al
02b028  0000               add [bx+si],al
02b02a  0000               add [bx+si],al
02b02c  0000               add [bx+si],al
02b02e  0000               add [bx+si],al
02b030  0000               add [bx+si],al
02b032  0000               add [bx+si],al
02b034  0000               add [bx+si],al
02b036  0000               add [bx+si],al
02b038  0000               add [bx+si],al
02b03a  0000               add [bx+si],al
02b03c  0000               add [bx+si],al
02b03e  0000               add [bx+si],al
02b040  0000               add [bx+si],al
02b042  0000               add [bx+si],al
02b044  0000               add [bx+si],al
02b046  0000               add [bx+si],al
02b048  0000               add [bx+si],al
02b04a  0000               add [bx+si],al
02b04c  0000               add [bx+si],al
02b04e  0000               add [bx+si],al
02b050  0000               add [bx+si],al
02b052  0000               add [bx+si],al
02b054  0000               add [bx+si],al
02b056  0000               add [bx+si],al
02b058  0000               add [bx+si],al
02b05a  0000               add [bx+si],al
02b05c  0000               add [bx+si],al
02b05e  0000               add [bx+si],al
02b060  0000               add [bx+si],al
02b062  0000               add [bx+si],al
02b064  0000               add [bx+si],al
02b066  0000               add [bx+si],al
02b068  0000               add [bx+si],al
02b06a  0000               add [bx+si],al
02b06c  0000               add [bx+si],al
02b06e  0000               add [bx+si],al
02b070  0000               add [bx+si],al
02b072  0000               add [bx+si],al
02b074  0000               add [bx+si],al
02b076  0000               add [bx+si],al
02b078  0000               add [bx+si],al
02b07a  0000               add [bx+si],al
02b07c  0000               add [bx+si],al
02b07e  0000               add [bx+si],al
02b080  0000               add [bx+si],al
02b082  0000               add [bx+si],al
02b084  0000               add [bx+si],al
02b086  0000               add [bx+si],al
02b088  0000               add [bx+si],al
02b08a  0000               add [bx+si],al
02b08c  0000               add [bx+si],al
02b08e  0000               add [bx+si],al
02b090  0000               add [bx+si],al
02b092  0000               add [bx+si],al
02b094  0000               add [bx+si],al
02b096  0000               add [bx+si],al
02b098  0000               add [bx+si],al
02b09a  0000               add [bx+si],al
02b09c  0000               add [bx+si],al
02b09e  0000               add [bx+si],al
02b0a0  0000               add [bx+si],al
02b0a2  0000               add [bx+si],al
02b0a4  0000               add [bx+si],al
02b0a6  0000               add [bx+si],al
02b0a8  0000               add [bx+si],al
02b0aa  0000               add [bx+si],al
02b0ac  0000               add [bx+si],al
02b0ae  0000               add [bx+si],al
02b0b0  0000               add [bx+si],al
02b0b2  0000               add [bx+si],al
02b0b4  0000               add [bx+si],al
02b0b6  0000               add [bx+si],al
02b0b8  0000               add [bx+si],al
02b0ba  0000               add [bx+si],al
02b0bc  0000               add [bx+si],al
02b0be  0000               add [bx+si],al
02b0c0  0000               add [bx+si],al
02b0c2  0000               add [bx+si],al
02b0c4  0000               add [bx+si],al
02b0c6  0000               add [bx+si],al
02b0c8  0000               add [bx+si],al
02b0ca  0000               add [bx+si],al
02b0cc  0000               add [bx+si],al
02b0ce  0000               add [bx+si],al
02b0d0  0000               add [bx+si],al
02b0d2  0000               add [bx+si],al
02b0d4  0000               add [bx+si],al
02b0d6  0000               add [bx+si],al
02b0d8  0000               add [bx+si],al
02b0da  0000               add [bx+si],al
02b0dc  0000               add [bx+si],al
02b0de  0000               add [bx+si],al
02b0e0  0000               add [bx+si],al
02b0e2  0000               add [bx+si],al
02b0e4  0000               add [bx+si],al
02b0e6  0000               add [bx+si],al
02b0e8  0000               add [bx+si],al
02b0ea  0000               add [bx+si],al
02b0ec  0000               add [bx+si],al
02b0ee  0000               add [bx+si],al
02b0f0  0000               add [bx+si],al
02b0f2  0000               add [bx+si],al
02b0f4  0000               add [bx+si],al
02b0f6  0000               add [bx+si],al
02b0f8  0000               add [bx+si],al
02b0fa  0000               add [bx+si],al
02b0fc  0000               add [bx+si],al
02b0fe  0000               add [bx+si],al
02b100  0000               add [bx+si],al
02b102  0000               add [bx+si],al
02b104  0000               add [bx+si],al
02b106  0000               add [bx+si],al
02b108  0000               add [bx+si],al
02b10a  0000               add [bx+si],al
02b10c  0000               add [bx+si],al
02b10e  0000               add [bx+si],al
02b110  0000               add [bx+si],al
02b112  0000               add [bx+si],al
02b114  0000               add [bx+si],al
02b116  0000               add [bx+si],al
02b118  0000               add [bx+si],al
02b11a  0000               add [bx+si],al
02b11c  0000               add [bx+si],al
02b11e  0000               add [bx+si],al
02b120  0000               add [bx+si],al
02b122  0000               add [bx+si],al
02b124  0000               add [bx+si],al
02b126  0000               add [bx+si],al
02b128  0000               add [bx+si],al
02b12a  0000               add [bx+si],al
02b12c  0000               add [bx+si],al
02b12e  0000               add [bx+si],al
02b130  0000               add [bx+si],al
02b132  0000               add [bx+si],al
02b134  0000               add [bx+si],al
02b136  0000               add [bx+si],al
02b138  0000               add [bx+si],al
02b13a  0000               add [bx+si],al
02b13c  0000               add [bx+si],al
02b13e  0000               add [bx+si],al
02b140  0000               add [bx+si],al
02b142  0000               add [bx+si],al
02b144  0000               add [bx+si],al
02b146  0000               add [bx+si],al
02b148  0000               add [bx+si],al
02b14a  0000               add [bx+si],al
02b14c  0000               add [bx+si],al
02b14e  0000               add [bx+si],al
02b150  0000               add [bx+si],al
02b152  0000               add [bx+si],al
02b154  0000               add [bx+si],al
02b156  0000               add [bx+si],al
02b158  0000               add [bx+si],al
02b15a  0000               add [bx+si],al
02b15c  0000               add [bx+si],al
02b15e  0000               add [bx+si],al
02b160  0000               add [bx+si],al
02b162  0000               add [bx+si],al
02b164  0000               add [bx+si],al
02b166  0000               add [bx+si],al
02b168  0000               add [bx+si],al
02b16a  0000               add [bx+si],al
02b16c  0000               add [bx+si],al
02b16e  0000               add [bx+si],al
02b170  0000               add [bx+si],al
02b172  0000               add [bx+si],al
02b174  0000               add [bx+si],al
02b176  0000               add [bx+si],al
02b178  0000               add [bx+si],al
02b17a  0000               add [bx+si],al
02b17c  0000               add [bx+si],al
02b17e  0000               add [bx+si],al
02b180  0000               add [bx+si],al
02b182  0000               add [bx+si],al
02b184  0000               add [bx+si],al
02b186  0000               add [bx+si],al
02b188  0000               add [bx+si],al
02b18a  0000               add [bx+si],al
02b18c  0000               add [bx+si],al
02b18e  0000               add [bx+si],al
02b190  0000               add [bx+si],al
02b192  0000               add [bx+si],al
02b194  0000               add [bx+si],al
02b196  0000               add [bx+si],al
02b198  0000               add [bx+si],al
02b19a  0000               add [bx+si],al
02b19c  0000               add [bx+si],al
02b19e  0000               add [bx+si],al
02b1a0  0000               add [bx+si],al
02b1a2  0000               add [bx+si],al
02b1a4  0000               add [bx+si],al
02b1a6  0000               add [bx+si],al
02b1a8  0000               add [bx+si],al
02b1aa  0000               add [bx+si],al
02b1ac  0000               add [bx+si],al
02b1ae  0000               add [bx+si],al
02b1b0  0000               add [bx+si],al
02b1b2  0000               add [bx+si],al
02b1b4  0000               add [bx+si],al
02b1b6  0000               add [bx+si],al
02b1b8  0000               add [bx+si],al
02b1ba  0000               add [bx+si],al
02b1bc  0000               add [bx+si],al
02b1be  0000               add [bx+si],al
02b1c0  0000               add [bx+si],al
02b1c2  0000               add [bx+si],al
02b1c4  0000               add [bx+si],al
02b1c6  0000               add [bx+si],al
02b1c8  0000               add [bx+si],al
02b1ca  0000               add [bx+si],al
02b1cc  0000               add [bx+si],al
02b1ce  0000               add [bx+si],al
02b1d0  0000               add [bx+si],al
02b1d2  0000               add [bx+si],al
02b1d4  0000               add [bx+si],al
02b1d6  0000               add [bx+si],al
02b1d8  0000               add [bx+si],al
02b1da  0000               add [bx+si],al
02b1dc  0000               add [bx+si],al
02b1de  0000               add [bx+si],al
02b1e0  0000               add [bx+si],al
02b1e2  0000               add [bx+si],al
02b1e4  0000               add [bx+si],al
02b1e6  0000               add [bx+si],al
02b1e8  0000               add [bx+si],al
02b1ea  0000               add [bx+si],al
02b1ec  0000               add [bx+si],al
02b1ee  0000               add [bx+si],al
02b1f0  0000               add [bx+si],al
02b1f2  0000               add [bx+si],al
02b1f4  0000               add [bx+si],al
02b1f6  0000               add [bx+si],al
02b1f8  0000               add [bx+si],al
02b1fa  0000               add [bx+si],al
02b1fc  0000               add [bx+si],al
02b1fe  0000               add [bx+si],al
02b200  0000               add [bx+si],al
02b202  0000               add [bx+si],al
02b204  0000               add [bx+si],al
02b206  0000               add [bx+si],al
02b208  0000               add [bx+si],al
02b20a  0000               add [bx+si],al
02b20c  0000               add [bx+si],al
02b20e  0000               add [bx+si],al
02b210  0000               add [bx+si],al
02b212  0000               add [bx+si],al
02b214  0000               add [bx+si],al
02b216  0000               add [bx+si],al
02b218  0000               add [bx+si],al
02b21a  0000               add [bx+si],al
02b21c  0000               add [bx+si],al
02b21e  0000               add [bx+si],al
02b220  0000               add [bx+si],al
02b222  0000               add [bx+si],al
02b224  0000               add [bx+si],al
02b226  0000               add [bx+si],al
02b228  0000               add [bx+si],al
02b22a  0000               add [bx+si],al
02b22c  0000               add [bx+si],al
02b22e  0000               add [bx+si],al
02b230  0000               add [bx+si],al
02b232  0000               add [bx+si],al
02b234  0000               add [bx+si],al
02b236  0000               add [bx+si],al
02b238  0000               add [bx+si],al
02b23a  0000               add [bx+si],al
02b23c  0000               add [bx+si],al
02b23e  0000               add [bx+si],al
02b240  0000               add [bx+si],al
02b242  0000               add [bx+si],al
02b244  0000               add [bx+si],al
02b246  0000               add [bx+si],al
02b248  0000               add [bx+si],al
02b24a  0000               add [bx+si],al
02b24c  0000               add [bx+si],al
02b24e  0000               add [bx+si],al
02b250  0000               add [bx+si],al
02b252  0000               add [bx+si],al
02b254  0000               add [bx+si],al
02b256  0000               add [bx+si],al
02b258  0000               add [bx+si],al
02b25a  0000               add [bx+si],al
02b25c  0000               add [bx+si],al
02b25e  0000               add [bx+si],al
02b260  0000               add [bx+si],al
02b262  0000               add [bx+si],al
02b264  0000               add [bx+si],al
02b266  0000               add [bx+si],al
02b268  0000               add [bx+si],al
02b26a  0000               add [bx+si],al
02b26c  0000               add [bx+si],al
02b26e  0000               add [bx+si],al
02b270  0000               add [bx+si],al
02b272  0000               add [bx+si],al
02b274  0000               add [bx+si],al
02b276  0000               add [bx+si],al
02b278  0000               add [bx+si],al
02b27a  0000               add [bx+si],al
02b27c  0000               add [bx+si],al
02b27e  0000               add [bx+si],al
02b280  0000               add [bx+si],al
02b282  0000               add [bx+si],al
02b284  0000               add [bx+si],al
02b286  0000               add [bx+si],al
02b288  0000               add [bx+si],al
02b28a  0000               add [bx+si],al
02b28c  0000               add [bx+si],al
02b28e  0000               add [bx+si],al
02b290  0000               add [bx+si],al
02b292  0000               add [bx+si],al
02b294  0000               add [bx+si],al
02b296  0000               add [bx+si],al
02b298  0000               add [bx+si],al
02b29a  0000               add [bx+si],al
02b29c  0000               add [bx+si],al
02b29e  0000               add [bx+si],al
02b2a0  0000               add [bx+si],al
02b2a2  0000               add [bx+si],al
02b2a4  0000               add [bx+si],al
02b2a6  0000               add [bx+si],al
02b2a8  0000               add [bx+si],al
02b2aa  0000               add [bx+si],al
02b2ac  0000               add [bx+si],al
02b2ae  0000               add [bx+si],al
02b2b0  0000               add [bx+si],al
02b2b2  0000               add [bx+si],al
02b2b4  0000               add [bx+si],al
02b2b6  0000               add [bx+si],al
02b2b8  0000               add [bx+si],al
02b2ba  0000               add [bx+si],al
02b2bc  0000               add [bx+si],al
02b2be  0000               add [bx+si],al
02b2c0  0000               add [bx+si],al
02b2c2  0000               add [bx+si],al
02b2c4  0000               add [bx+si],al
02b2c6  0000               add [bx+si],al
02b2c8  0000               add [bx+si],al
02b2ca  0000               add [bx+si],al
02b2cc  0000               add [bx+si],al
02b2ce  0000               add [bx+si],al
02b2d0  0000               add [bx+si],al
02b2d2  0000               add [bx+si],al
02b2d4  0000               add [bx+si],al
02b2d6  0000               add [bx+si],al
02b2d8  0000               add [bx+si],al
02b2da  0000               add [bx+si],al
02b2dc  0000               add [bx+si],al
02b2de  0000               add [bx+si],al
02b2e0  0000               add [bx+si],al
02b2e2  0000               add [bx+si],al
02b2e4  0000               add [bx+si],al
02b2e6  0000               add [bx+si],al
02b2e8  0000               add [bx+si],al
02b2ea  0000               add [bx+si],al
02b2ec  0000               add [bx+si],al
02b2ee  0000               add [bx+si],al
02b2f0  0000               add [bx+si],al
02b2f2  0000               add [bx+si],al
02b2f4  0000               add [bx+si],al
02b2f6  0000               add [bx+si],al
02b2f8  0000               add [bx+si],al
02b2fa  0000               add [bx+si],al
02b2fc  0000               add [bx+si],al
02b2fe  0000               add [bx+si],al
02b300  0000               add [bx+si],al
02b302  0000               add [bx+si],al
02b304  0000               add [bx+si],al
02b306  0000               add [bx+si],al
02b308  0000               add [bx+si],al
02b30a  0000               add [bx+si],al
02b30c  0000               add [bx+si],al
02b30e  0000               add [bx+si],al
02b310  0000               add [bx+si],al
02b312  0000               add [bx+si],al
02b314  0000               add [bx+si],al
02b316  0000               add [bx+si],al
02b318  0000               add [bx+si],al
02b31a  0000               add [bx+si],al
02b31c  0000               add [bx+si],al
02b31e  0000               add [bx+si],al
02b320  0000               add [bx+si],al
02b322  0000               add [bx+si],al
02b324  0000               add [bx+si],al
02b326  0000               add [bx+si],al
02b328  0000               add [bx+si],al
02b32a  0000               add [bx+si],al
02b32c  0000               add [bx+si],al
02b32e  0000               add [bx+si],al
02b330  0000               add [bx+si],al
02b332  0000               add [bx+si],al
02b334  0000               add [bx+si],al
02b336  0000               add [bx+si],al
02b338  0000               add [bx+si],al
02b33a  0000               add [bx+si],al
02b33c  0000               add [bx+si],al
02b33e  0000               add [bx+si],al
02b340  0000               add [bx+si],al
02b342  0000               add [bx+si],al
02b344  0000               add [bx+si],al
02b346  0000               add [bx+si],al
02b348  0000               add [bx+si],al
02b34a  0000               add [bx+si],al
02b34c  0000               add [bx+si],al
02b34e  0000               add [bx+si],al
02b350  0000               add [bx+si],al
02b352  0000               add [bx+si],al
02b354  0000               add [bx+si],al
02b356  0000               add [bx+si],al
02b358  0000               add [bx+si],al
02b35a  0000               add [bx+si],al
02b35c  0000               add [bx+si],al
02b35e  0000               add [bx+si],al
02b360  0000               add [bx+si],al
02b362  0000               add [bx+si],al
02b364  0000               add [bx+si],al
02b366  0000               add [bx+si],al
02b368  0000               add [bx+si],al
02b36a  0000               add [bx+si],al
02b36c  0000               add [bx+si],al
02b36e  0000               add [bx+si],al
02b370  0000               add [bx+si],al
02b372  0000               add [bx+si],al
02b374  0000               add [bx+si],al
02b376  0000               add [bx+si],al
02b378  0000               add [bx+si],al
02b37a  0000               add [bx+si],al
02b37c  0000               add [bx+si],al
02b37e  0000               add [bx+si],al
02b380  0000               add [bx+si],al
02b382  0000               add [bx+si],al
02b384  0000               add [bx+si],al
02b386  0000               add [bx+si],al
02b388  0000               add [bx+si],al
02b38a  0000               add [bx+si],al
02b38c  0000               add [bx+si],al
02b38e  0000               add [bx+si],al
02b390  0000               add [bx+si],al
02b392  FF                 db 0xff
02b393  FF                 db 0xff
02b394  FF                 db 0xff
02b395  FF00               inc word [bx+si]
02b397  00454D             add [di+0x4d],al
02b39a  4D                 dec bp
02b39b  58                 pop ax
02b39c  58                 pop ax
02b39d  58                 pop ax
02b39e  58                 pop ax
02b39f  0000               add [bx+si],al
02b3a1  0100               add [bx+si],ax
02b3a3  0100               add [bx+si],ax
02b3a5  0000               add [bx+si],al
02b3a7  0055AA             add [di-0x56],dl
02b3aa  FF                 db 0xff
02b3ab  FF                 db 0xff
02b3ac  FF00               inc word [bx+si]
02b3ae  0000               add [bx+si],al
02b3b0  0000               add [bx+si],al
02b3b2  0002               add [bp+si],al
02b3b4  010F               add [bx],cx
02b3b6  0000               add [bx+si],al
02b3b8  0004               add [si],al
02b3ba  0000               add [bx+si],al
02b3bc  0000               add [bx+si],al
02b3be  0000               add [bx+si],al
02b3c0  0000               add [bx+si],al
02b3c2  0000               add [bx+si],al
02b3c4  00FF               add bh,bh
02b3c6  FF00               inc word [bx+si]
02b3c8  0000               add [bx+si],al
02b3ca  0000               add [bx+si],al
02b3cc  0000               add [bx+si],al
02b3ce  0000               add [bx+si],al
02b3d0  0000               add [bx+si],al
02b3d2  0000               add [bx+si],al
02b3d4  0000               add [bx+si],al
02b3d6  0000               add [bx+si],al
02b3d8  0000               add [bx+si],al
02b3da  0000               add [bx+si],al
02b3dc  00FF               add bh,bh
02b3de  FF00               inc word [bx+si]
02b3e0  0000               add [bx+si],al
02b3e2  0000               add [bx+si],al
02b3e4  0000               add [bx+si],al
02b3e6  0000               add [bx+si],al
02b3e8  0000               add [bx+si],al
02b3ea  0000               add [bx+si],al
02b3ec  0000               add [bx+si],al
02b3ee  0000               add [bx+si],al
02b3f0  0000               add [bx+si],al
02b3f2  0000               add [bx+si],al
02b3f4  00FF               add bh,bh
02b3f6  FF00               inc word [bx+si]
02b3f8  0000               add [bx+si],al
02b3fa  0000               add [bx+si],al
02b3fc  0000               add [bx+si],al
02b3fe  0000               add [bx+si],al
02b400  0000               add [bx+si],al
02b402  0000               add [bx+si],al
02b404  0000               add [bx+si],al
02b406  0000               add [bx+si],al
02b408  0000               add [bx+si],al
02b40a  0000               add [bx+si],al
02b40c  00FF               add bh,bh
02b40e  FF00               inc word [bx+si]
02b410  0000               add [bx+si],al
02b412  0000               add [bx+si],al
02b414  0000               add [bx+si],al
02b416  0000               add [bx+si],al
02b418  0000               add [bx+si],al
02b41a  0000               add [bx+si],al
02b41c  0000               add [bx+si],al
02b41e  0000               add [bx+si],al
02b420  0000               add [bx+si],al
02b422  0000               add [bx+si],al
02b424  00FF               add bh,bh
02b426  FF00               inc word [bx+si]
02b428  0000               add [bx+si],al
02b42a  0000               add [bx+si],al
02b42c  0000               add [bx+si],al
02b42e  0000               add [bx+si],al
02b430  0000               add [bx+si],al
02b432  0000               add [bx+si],al
02b434  0000               add [bx+si],al
02b436  0000               add [bx+si],al
02b438  0000               add [bx+si],al
02b43a  0000               add [bx+si],al
02b43c  00FF               add bh,bh
02b43e  FF00               inc word [bx+si]
02b440  0000               add [bx+si],al
02b442  0000               add [bx+si],al
02b444  0000               add [bx+si],al
02b446  0000               add [bx+si],al
02b448  0000               add [bx+si],al
02b44a  0000               add [bx+si],al
02b44c  0000               add [bx+si],al
02b44e  0000               add [bx+si],al
02b450  0000               add [bx+si],al
02b452  0000               add [bx+si],al
02b454  00FF               add bh,bh
02b456  FF00               inc word [bx+si]
02b458  0000               add [bx+si],al
02b45a  0000               add [bx+si],al
02b45c  0000               add [bx+si],al
02b45e  0000               add [bx+si],al
02b460  0000               add [bx+si],al
02b462  0000               add [bx+si],al
02b464  0000               add [bx+si],al
02b466  0000               add [bx+si],al
02b468  0000               add [bx+si],al
02b46a  0000               add [bx+si],al
02b46c  00FF               add bh,bh
02b46e  FF00               inc word [bx+si]
02b470  0000               add [bx+si],al
02b472  0000               add [bx+si],al
02b474  0000               add [bx+si],al
02b476  0000               add [bx+si],al
02b478  0000               add [bx+si],al
02b47a  0000               add [bx+si],al
02b47c  0000               add [bx+si],al
02b47e  0000               add [bx+si],al
02b480  0000               add [bx+si],al
02b482  0000               add [bx+si],al
02b484  00FF               add bh,bh
02b486  FF00               inc word [bx+si]
02b488  0000               add [bx+si],al
02b48a  0000               add [bx+si],al
02b48c  0000               add [bx+si],al
02b48e  0000               add [bx+si],al
02b490  0000               add [bx+si],al
02b492  0000               add [bx+si],al
02b494  0000               add [bx+si],al
02b496  0000               add [bx+si],al
02b498  0000               add [bx+si],al
02b49a  0000               add [bx+si],al
02b49c  00FF               add bh,bh
02b49e  FF00               inc word [bx+si]
02b4a0  0000               add [bx+si],al
02b4a2  0000               add [bx+si],al
02b4a4  0000               add [bx+si],al
02b4a6  0000               add [bx+si],al
02b4a8  0000               add [bx+si],al
02b4aa  0000               add [bx+si],al
02b4ac  0000               add [bx+si],al
02b4ae  0000               add [bx+si],al
02b4b0  0000               add [bx+si],al
02b4b2  0000               add [bx+si],al
02b4b4  00FF               add bh,bh
02b4b6  FF00               inc word [bx+si]
02b4b8  0000               add [bx+si],al
02b4ba  0000               add [bx+si],al
02b4bc  0000               add [bx+si],al
02b4be  0000               add [bx+si],al
02b4c0  0000               add [bx+si],al
02b4c2  0000               add [bx+si],al
02b4c4  0000               add [bx+si],al
02b4c6  0000               add [bx+si],al
02b4c8  0000               add [bx+si],al
02b4ca  0000               add [bx+si],al
02b4cc  00FF               add bh,bh
02b4ce  FF00               inc word [bx+si]
02b4d0  0000               add [bx+si],al
02b4d2  0000               add [bx+si],al
02b4d4  0000               add [bx+si],al
02b4d6  0000               add [bx+si],al
02b4d8  0000               add [bx+si],al
02b4da  0000               add [bx+si],al
02b4dc  0000               add [bx+si],al
02b4de  0000               add [bx+si],al
02b4e0  0000               add [bx+si],al
02b4e2  0000               add [bx+si],al
02b4e4  00FF               add bh,bh
02b4e6  FF00               inc word [bx+si]
02b4e8  0000               add [bx+si],al
02b4ea  0000               add [bx+si],al
02b4ec  0000               add [bx+si],al
02b4ee  0000               add [bx+si],al
02b4f0  0000               add [bx+si],al
02b4f2  0000               add [bx+si],al
02b4f4  0000               add [bx+si],al
02b4f6  0000               add [bx+si],al
02b4f8  0000               add [bx+si],al
02b4fa  0000               add [bx+si],al
02b4fc  00FF               add bh,bh
02b4fe  FF00               inc word [bx+si]
02b500  0000               add [bx+si],al
02b502  0000               add [bx+si],al
02b504  0000               add [bx+si],al
02b506  0000               add [bx+si],al
02b508  0000               add [bx+si],al
02b50a  0000               add [bx+si],al
02b50c  0000               add [bx+si],al
02b50e  0000               add [bx+si],al
02b510  0000               add [bx+si],al
02b512  0000               add [bx+si],al
02b514  00FF               add bh,bh
02b516  FF00               inc word [bx+si]
02b518  0000               add [bx+si],al
02b51a  0000               add [bx+si],al
02b51c  0000               add [bx+si],al
02b51e  0000               add [bx+si],al
02b520  0000               add [bx+si],al
02b522  0000               add [bx+si],al
02b524  0000               add [bx+si],al
02b526  0000               add [bx+si],al
02b528  0000               add [bx+si],al
02b52a  0000               add [bx+si],al
02b52c  00FF               add bh,bh
02b52e  FF00               inc word [bx+si]
02b530  0000               add [bx+si],al
02b532  0000               add [bx+si],al
02b534  0000               add [bx+si],al
02b536  0000               add [bx+si],al
02b538  0000               add [bx+si],al
02b53a  0000               add [bx+si],al
02b53c  0000               add [bx+si],al
02b53e  0000               add [bx+si],al
02b540  0000               add [bx+si],al
02b542  0000               add [bx+si],al
02b544  00FF               add bh,bh
02b546  FF00               inc word [bx+si]
02b548  0000               add [bx+si],al
02b54a  0000               add [bx+si],al
02b54c  0000               add [bx+si],al
02b54e  0000               add [bx+si],al
02b550  0000               add [bx+si],al
02b552  0000               add [bx+si],al
02b554  0000               add [bx+si],al
02b556  0000               add [bx+si],al
02b558  0000               add [bx+si],al
02b55a  0000               add [bx+si],al
02b55c  00FF               add bh,bh
02b55e  FF00               inc word [bx+si]
02b560  0000               add [bx+si],al
02b562  0000               add [bx+si],al
02b564  0000               add [bx+si],al
02b566  0000               add [bx+si],al
02b568  0000               add [bx+si],al
02b56a  0000               add [bx+si],al
02b56c  0000               add [bx+si],al
02b56e  0000               add [bx+si],al
02b570  0000               add [bx+si],al
02b572  0000               add [bx+si],al
02b574  00FF               add bh,bh
02b576  FF00               inc word [bx+si]
02b578  0000               add [bx+si],al
02b57a  0000               add [bx+si],al
02b57c  0000               add [bx+si],al
02b57e  0000               add [bx+si],al
02b580  0000               add [bx+si],al
02b582  0000               add [bx+si],al
02b584  0000               add [bx+si],al
02b586  0000               add [bx+si],al
02b588  0000               add [bx+si],al
02b58a  0000               add [bx+si],al
02b58c  00FF               add bh,bh
02b58e  FF00               inc word [bx+si]
02b590  0000               add [bx+si],al
02b592  0000               add [bx+si],al
02b594  0000               add [bx+si],al
02b596  0000               add [bx+si],al
02b598  0000               add [bx+si],al
02b59a  0000               add [bx+si],al
02b59c  0000               add [bx+si],al
02b59e  0000               add [bx+si],al
02b5a0  0000               add [bx+si],al
02b5a2  0000               add [bx+si],al
02b5a4  00FF               add bh,bh
02b5a6  FF00               inc word [bx+si]
02b5a8  0000               add [bx+si],al
02b5aa  0000               add [bx+si],al
02b5ac  0000               add [bx+si],al
02b5ae  0000               add [bx+si],al
02b5b0  0000               add [bx+si],al
02b5b2  0000               add [bx+si],al
02b5b4  0000               add [bx+si],al
02b5b6  0000               add [bx+si],al
02b5b8  0000               add [bx+si],al
02b5ba  0000               add [bx+si],al
02b5bc  00FF               add bh,bh
02b5be  FF00               inc word [bx+si]
02b5c0  0000               add [bx+si],al
02b5c2  0000               add [bx+si],al
02b5c4  0000               add [bx+si],al
02b5c6  0000               add [bx+si],al
02b5c8  0000               add [bx+si],al
02b5ca  0000               add [bx+si],al
02b5cc  0000               add [bx+si],al
02b5ce  0000               add [bx+si],al
02b5d0  0000               add [bx+si],al
02b5d2  0000               add [bx+si],al
02b5d4  00FF               add bh,bh
02b5d6  FF00               inc word [bx+si]
02b5d8  0000               add [bx+si],al
02b5da  0000               add [bx+si],al
02b5dc  0000               add [bx+si],al
02b5de  0000               add [bx+si],al
02b5e0  0000               add [bx+si],al
02b5e2  0000               add [bx+si],al
02b5e4  0000               add [bx+si],al
02b5e6  0000               add [bx+si],al
02b5e8  0000               add [bx+si],al
02b5ea  0000               add [bx+si],al
02b5ec  00FF               add bh,bh
02b5ee  FF00               inc word [bx+si]
02b5f0  0000               add [bx+si],al
02b5f2  0000               add [bx+si],al
02b5f4  0000               add [bx+si],al
02b5f6  0000               add [bx+si],al
02b5f8  0000               add [bx+si],al
02b5fa  0000               add [bx+si],al
02b5fc  0000               add [bx+si],al
02b5fe  0000               add [bx+si],al
02b600  0000               add [bx+si],al
02b602  0000               add [bx+si],al
02b604  00FF               add bh,bh
02b606  FF00               inc word [bx+si]
02b608  0000               add [bx+si],al
02b60a  0000               add [bx+si],al
02b60c  0000               add [bx+si],al
02b60e  0000               add [bx+si],al
02b610  0000               add [bx+si],al
02b612  0000               add [bx+si],al
02b614  0000               add [bx+si],al
02b616  0000               add [bx+si],al
02b618  0000               add [bx+si],al
02b61a  0000               add [bx+si],al
02b61c  00FF               add bh,bh
02b61e  FF00               inc word [bx+si]
02b620  0000               add [bx+si],al
02b622  0000               add [bx+si],al
02b624  0000               add [bx+si],al
02b626  0000               add [bx+si],al
02b628  0000               add [bx+si],al
02b62a  0000               add [bx+si],al
02b62c  0000               add [bx+si],al
02b62e  0000               add [bx+si],al
02b630  0000               add [bx+si],al
02b632  0000               add [bx+si],al
02b634  00FF               add bh,bh
02b636  FF00               inc word [bx+si]
02b638  0000               add [bx+si],al
02b63a  0000               add [bx+si],al
02b63c  0000               add [bx+si],al
02b63e  0000               add [bx+si],al
02b640  0000               add [bx+si],al
02b642  0000               add [bx+si],al
02b644  0000               add [bx+si],al
02b646  0000               add [bx+si],al
02b648  0000               add [bx+si],al
02b64a  0000               add [bx+si],al
02b64c  00FF               add bh,bh
02b64e  FF00               inc word [bx+si]
02b650  0000               add [bx+si],al
02b652  0000               add [bx+si],al
02b654  0000               add [bx+si],al
02b656  0000               add [bx+si],al
02b658  0000               add [bx+si],al
02b65a  0000               add [bx+si],al
02b65c  0000               add [bx+si],al
02b65e  0000               add [bx+si],al
02b660  0000               add [bx+si],al
02b662  0000               add [bx+si],al
02b664  00FF               add bh,bh
02b666  FF00               inc word [bx+si]
02b668  0000               add [bx+si],al
02b66a  0000               add [bx+si],al
02b66c  0000               add [bx+si],al
02b66e  0000               add [bx+si],al
02b670  0000               add [bx+si],al
02b672  0000               add [bx+si],al
02b674  0000               add [bx+si],al
02b676  0000               add [bx+si],al
02b678  0000               add [bx+si],al
02b67a  0000               add [bx+si],al
02b67c  00FF               add bh,bh
02b67e  FF00               inc word [bx+si]
02b680  0000               add [bx+si],al
02b682  0000               add [bx+si],al
02b684  0000               add [bx+si],al
02b686  0000               add [bx+si],al
02b688  0000               add [bx+si],al
02b68a  0000               add [bx+si],al
02b68c  0000               add [bx+si],al
02b68e  0000               add [bx+si],al
02b690  0000               add [bx+si],al
02b692  0000               add [bx+si],al
02b694  00FF               add bh,bh
02b696  FF00               inc word [bx+si]
02b698  0000               add [bx+si],al
02b69a  0000               add [bx+si],al
02b69c  0000               add [bx+si],al
02b69e  0000               add [bx+si],al
02b6a0  0000               add [bx+si],al
02b6a2  0000               add [bx+si],al
02b6a4  0000               add [bx+si],al
02b6a6  0000               add [bx+si],al
02b6a8  0000               add [bx+si],al
02b6aa  0000               add [bx+si],al
02b6ac  00FF               add bh,bh
02b6ae  FF00               inc word [bx+si]
02b6b0  0000               add [bx+si],al
02b6b2  0000               add [bx+si],al
02b6b4  0000               add [bx+si],al
02b6b6  0000               add [bx+si],al
02b6b8  0000               add [bx+si],al
02b6ba  0000               add [bx+si],al
02b6bc  0000               add [bx+si],al
02b6be  0000               add [bx+si],al
02b6c0  0000               add [bx+si],al
02b6c2  0000               add [bx+si],al
02b6c4  00FF               add bh,bh
02b6c6  FF00               inc word [bx+si]
02b6c8  0000               add [bx+si],al
02b6ca  0000               add [bx+si],al
02b6cc  0000               add [bx+si],al
02b6ce  0000               add [bx+si],al
02b6d0  0000               add [bx+si],al
02b6d2  0000               add [bx+si],al
02b6d4  0000               add [bx+si],al
02b6d6  0000               add [bx+si],al
02b6d8  0000               add [bx+si],al
02b6da  0000               add [bx+si],al
02b6dc  00FF               add bh,bh
02b6de  FF00               inc word [bx+si]
02b6e0  0000               add [bx+si],al
02b6e2  0000               add [bx+si],al
02b6e4  0000               add [bx+si],al
02b6e6  0000               add [bx+si],al
02b6e8  0000               add [bx+si],al
02b6ea  0000               add [bx+si],al
02b6ec  0000               add [bx+si],al
02b6ee  0000               add [bx+si],al
02b6f0  0000               add [bx+si],al
02b6f2  0000               add [bx+si],al
02b6f4  00FF               add bh,bh
02b6f6  FF00               inc word [bx+si]
02b6f8  0000               add [bx+si],al
02b6fa  0000               add [bx+si],al
02b6fc  0000               add [bx+si],al
02b6fe  0000               add [bx+si],al
02b700  0000               add [bx+si],al
02b702  0000               add [bx+si],al
02b704  0000               add [bx+si],al
02b706  0000               add [bx+si],al
02b708  0000               add [bx+si],al
02b70a  0000               add [bx+si],al
02b70c  00FF               add bh,bh
02b70e  FF00               inc word [bx+si]
02b710  0000               add [bx+si],al
02b712  0000               add [bx+si],al
02b714  0000               add [bx+si],al
02b716  0000               add [bx+si],al
02b718  0000               add [bx+si],al
02b71a  0000               add [bx+si],al
02b71c  0000               add [bx+si],al
02b71e  0000               add [bx+si],al
02b720  0000               add [bx+si],al
02b722  0000               add [bx+si],al
02b724  00FF               add bh,bh
02b726  FF00               inc word [bx+si]
02b728  0000               add [bx+si],al
02b72a  0000               add [bx+si],al
02b72c  0000               add [bx+si],al
02b72e  0000               add [bx+si],al
02b730  0000               add [bx+si],al
02b732  0000               add [bx+si],al
02b734  0000               add [bx+si],al
02b736  0000               add [bx+si],al
02b738  0000               add [bx+si],al
02b73a  0000               add [bx+si],al
02b73c  00FF               add bh,bh
02b73e  FF00               inc word [bx+si]
02b740  0000               add [bx+si],al
02b742  0000               add [bx+si],al
02b744  0000               add [bx+si],al
02b746  0000               add [bx+si],al
02b748  0000               add [bx+si],al
02b74a  0000               add [bx+si],al
02b74c  0000               add [bx+si],al
02b74e  0000               add [bx+si],al
02b750  0000               add [bx+si],al
02b752  0000               add [bx+si],al
02b754  00FF               add bh,bh
02b756  FF00               inc word [bx+si]
02b758  0000               add [bx+si],al
02b75a  0000               add [bx+si],al
02b75c  0000               add [bx+si],al
02b75e  0000               add [bx+si],al
02b760  0000               add [bx+si],al
02b762  0000               add [bx+si],al
02b764  0000               add [bx+si],al
02b766  0000               add [bx+si],al
02b768  0000               add [bx+si],al
02b76a  0000               add [bx+si],al
02b76c  00FF               add bh,bh
02b76e  FF00               inc word [bx+si]
02b770  0000               add [bx+si],al
02b772  0000               add [bx+si],al
02b774  0000               add [bx+si],al
02b776  0000               add [bx+si],al
02b778  0000               add [bx+si],al
02b77a  0000               add [bx+si],al
02b77c  0000               add [bx+si],al
02b77e  0000               add [bx+si],al
02b780  0000               add [bx+si],al
02b782  0000               add [bx+si],al
02b784  00FF               add bh,bh
02b786  FF00               inc word [bx+si]
02b788  0000               add [bx+si],al
02b78a  0000               add [bx+si],al
02b78c  0000               add [bx+si],al
02b78e  0000               add [bx+si],al
02b790  0000               add [bx+si],al
02b792  0000               add [bx+si],al
02b794  0000               add [bx+si],al
02b796  0000               add [bx+si],al
02b798  0000               add [bx+si],al
02b79a  0000               add [bx+si],al
02b79c  00FF               add bh,bh
02b79e  FF00               inc word [bx+si]
02b7a0  0000               add [bx+si],al
02b7a2  0000               add [bx+si],al
02b7a4  0000               add [bx+si],al
02b7a6  0000               add [bx+si],al
02b7a8  0000               add [bx+si],al
02b7aa  0000               add [bx+si],al
02b7ac  0000               add [bx+si],al
02b7ae  0000               add [bx+si],al
02b7b0  0000               add [bx+si],al
02b7b2  0000               add [bx+si],al
02b7b4  00FF               add bh,bh
02b7b6  FF00               inc word [bx+si]
02b7b8  0000               add [bx+si],al
02b7ba  0000               add [bx+si],al
02b7bc  0000               add [bx+si],al
02b7be  0000               add [bx+si],al
02b7c0  0000               add [bx+si],al
02b7c2  0000               add [bx+si],al
02b7c4  0000               add [bx+si],al
02b7c6  0000               add [bx+si],al
02b7c8  0000               add [bx+si],al
02b7ca  0000               add [bx+si],al
02b7cc  00FF               add bh,bh
02b7ce  FF00               inc word [bx+si]
02b7d0  0000               add [bx+si],al
02b7d2  0000               add [bx+si],al
02b7d4  0000               add [bx+si],al
02b7d6  0000               add [bx+si],al
02b7d8  0000               add [bx+si],al
02b7da  0000               add [bx+si],al
02b7dc  0000               add [bx+si],al
02b7de  0000               add [bx+si],al
02b7e0  0000               add [bx+si],al
02b7e2  0000               add [bx+si],al
02b7e4  00FF               add bh,bh
02b7e6  FF00               inc word [bx+si]
02b7e8  0000               add [bx+si],al
02b7ea  0000               add [bx+si],al
02b7ec  0000               add [bx+si],al
02b7ee  0000               add [bx+si],al
02b7f0  0000               add [bx+si],al
02b7f2  0000               add [bx+si],al
02b7f4  0000               add [bx+si],al
02b7f6  0000               add [bx+si],al
02b7f8  0000               add [bx+si],al
02b7fa  0000               add [bx+si],al
02b7fc  00FF               add bh,bh
02b7fe  FF00               inc word [bx+si]
02b800  0000               add [bx+si],al
02b802  0000               add [bx+si],al
02b804  0000               add [bx+si],al
02b806  0000               add [bx+si],al
02b808  0000               add [bx+si],al
02b80a  0000               add [bx+si],al
02b80c  0000               add [bx+si],al
02b80e  0000               add [bx+si],al
02b810  0000               add [bx+si],al
02b812  0000               add [bx+si],al
02b814  00FF               add bh,bh
02b816  FF00               inc word [bx+si]
02b818  0000               add [bx+si],al
02b81a  0000               add [bx+si],al
02b81c  0000               add [bx+si],al
02b81e  0000               add [bx+si],al
02b820  0000               add [bx+si],al
02b822  0000               add [bx+si],al
02b824  0000               add [bx+si],al
02b826  0000               add [bx+si],al
02b828  0000               add [bx+si],al
02b82a  0000               add [bx+si],al
02b82c  00FF               add bh,bh
02b82e  FF00               inc word [bx+si]
02b830  0000               add [bx+si],al
02b832  0000               add [bx+si],al
02b834  0000               add [bx+si],al
02b836  0000               add [bx+si],al
02b838  0000               add [bx+si],al
02b83a  0000               add [bx+si],al
02b83c  0000               add [bx+si],al
02b83e  0000               add [bx+si],al
02b840  0000               add [bx+si],al
02b842  0000               add [bx+si],al
02b844  00FF               add bh,bh
02b846  FF00               inc word [bx+si]
02b848  0000               add [bx+si],al
02b84a  0000               add [bx+si],al
02b84c  0000               add [bx+si],al
02b84e  0000               add [bx+si],al
02b850  0000               add [bx+si],al
02b852  0000               add [bx+si],al
02b854  0000               add [bx+si],al
02b856  0000               add [bx+si],al
02b858  0000               add [bx+si],al
02b85a  0000               add [bx+si],al
02b85c  00FF               add bh,bh
02b85e  FF00               inc word [bx+si]
02b860  0000               add [bx+si],al
02b862  0000               add [bx+si],al
02b864  0000               add [bx+si],al
02b866  0000               add [bx+si],al
02b868  0000               add [bx+si],al
02b86a  0000               add [bx+si],al
02b86c  0000               add [bx+si],al
02b86e  0000               add [bx+si],al
02b870  0000               add [bx+si],al
02b872  0000               add [bx+si],al
02b874  0000               add [bx+si],al
02b876  43                 inc bx
02b877  47                 inc di
02b878  41                 inc cx
02b879  2033               and [bp+di],dh
02b87b  3230               xor dh,[bx+si]
02b87d  7832               js 0x2b8b1
02b87f  3030               xor [bx+si],dh
02b881  7834               js 0x2b8b7
02b883  2020               and [bx+si],ah
02b885  2020               and [bx+si],ah
02b887  2020               and [bx+si],ah
02b889  2000               and [bx+si],al
02b88b  0402               add al,0x2
02b88d  40                 inc ax
02b88e  01C8               add ax,cx
02b890  0001               add [bx+di],al
02b892  0100               add [bx+si],ax
02b894  B80000             mov ax,0x0
02b897  0100               add [bx+si],ax
02b899  0000               add [bx+si],al
02b89b  0000               add [bx+si],al
02b89d  014347             add [bp+di+0x47],ax
02b8a0  41                 inc cx
02b8a1  20363430           and [0x3034],dh
02b8a5  7832               js 0x2b8d9
02b8a7  3030               xor [bx+si],dh
02b8a9  7832               js 0x2b8dd
02b8ab  2020               and [bx+si],ah
02b8ad  2020               and [bx+si],ah
02b8af  2020               and [bx+si],ah
02b8b1  2000               and [bx+si],al
02b8b3  06                 push es
02b8b4  018002C8           add [bx+si-0x37fe],ax
02b8b8  0001               add [bx+di],al
02b8ba  0100               add [bx+si],ax
02b8bc  B80000             mov ax,0x0
02b8bf  0200               add al,[bx+si]
02b8c1  0000               add [bx+si],al
02b8c3  0000               add [bx+si],al
02b8c5  024547             add al,[di+0x47]
02b8c8  41                 inc cx
02b8c9  2033               and [bp+di],dh
02b8cb  3230               xor dh,[bx+si]
02b8cd  7832               js 0x2b901
02b8cf  3030               xor [bx+si],dh
02b8d1  7831               js 0x2b904
02b8d3  362020             and [ss:bx+si],ah
02b8d6  2020               and [bx+si],ah
02b8d8  2020               and [bx+si],ah
02b8da  000D               add [di],cl
02b8dc  014001             add [bx+si+0x1],ax
02b8df  C8000408           enter 0x400,0x8
02b8e3  00A00020           add [bx+si+0x2000],ah
02b8e7  0300               add ax,[bx+si]
02b8e9  0000               add [bx+si],al
02b8eb  0000               add [bx+si],al
02b8ed  034547             add ax,[di+0x47]
02b8f0  41                 inc cx
02b8f1  20363430           and [0x3034],dh
02b8f5  7832               js 0x2b929
02b8f7  3030               xor [bx+si],dh
02b8f9  7831               js 0x2b92c
02b8fb  362020             and [ss:bx+si],ah
02b8fe  2020               and [bx+si],ah
02b900  2020               and [bx+si],ah
02b902  000E0180           add [0x8001],cl
02b906  02C8               add cl,al
02b908  0004               add [si],al
02b90a  0400               add al,0x0
02b90c  A00040             mov al,[0x4000]
02b90f  0300               add ax,[bx+si]
02b911  0000               add [bx+si],al
02b913  0000               add [bx+si],al
02b915  0445               add al,0x45
02b917  47                 inc di
02b918  41                 inc cx
02b919  20363430           and [0x3034],dh
02b91d  7833               js 0x2b952
02b91f  353078             xor ax,0x7830
02b922  3220               xor ah,[bx+si]
02b924  2020               and [bx+si],ah
02b926  2020               and [bx+si],ah
02b928  2020               and [bx+si],ah
02b92a  000F               add [bx],cl
02b92c  0180025E           add [bx+si+0x5e02],ax
02b930  0101               add [bx+di],ax
02b932  0200               add al,[bx+si]
02b934  A00080             mov al,[0x8000]
02b937  0000               add [bx+si],al
02b939  0000               add [bx+si],al
02b93b  0000               add [bx+si],al
02b93d  054547             add ax,0x4745
02b940  41                 inc cx
02b941  20363430           and [0x3034],dh
02b945  7833               js 0x2b97a
02b947  353078             xor ax,0x7830
02b94a  31362020           xor [0x2020],si
02b94e  2020               and [bx+si],ah
02b950  2020               and [bx+si],ah
02b952  0010               add [bx+si],dl
02b954  0180025E           add [bx+si+0x5e02],ax
02b958  0104               add [si],ax
02b95a  0200               add al,[bx+si]
02b95c  A00080             mov al,[0x8000]
02b95f  0300               add ax,[bx+si]
02b961  0000               add [bx+si],al
02b963  0000               add [bx+si],al
02b965  06                 push es
02b966  56                 push si
02b967  47                 inc di
02b968  41                 inc cx
02b969  20363430           and [0x3034],dh
02b96d  7834               js 0x2b9a3
02b96f  3830               cmp [bx+si],dh
02b971  7832               js 0x2b9a5
02b973  2020               and [bx+si],ah
02b975  2020               and [bx+si],ah
02b977  2020               and [bx+si],ah
02b979  2000               and [bx+si],al
02b97b  1101               adc [bx+di],ax
02b97d  8002E0             add byte [bp+si],0xe0
02b980  0101               add [bx+di],ax
02b982  0100               add [bx+si],ax
02b984  A00000             mov al,[0x0]
02b987  0000               add [bx+si],al
02b989  0000               add [bx+si],al
02b98b  0000               add [bx+si],al
02b98d  07                 pop es
02b98e  56                 push si
02b98f  47                 inc di
02b990  41                 inc cx
02b991  20363430           and [0x3034],dh
02b995  7834               js 0x2b9cb
02b997  3830               cmp [bx+si],dh
02b999  7831               js 0x2b9cc
02b99b  362020             and [ss:bx+si],ah
02b99e  2020               and [bx+si],ah
02b9a0  2020               and [bx+si],ah
02b9a2  0012               add [bp+si],dl
02b9a4  018002E0           add [bx+si-0x1ffe],ax
02b9a8  0104               add [si],ax
02b9aa  0100               add [bx+si],ax
02b9ac  A00000             mov al,[0x0]
02b9af  0400               add al,0x0
02b9b1  0000               add [bx+si],al
02b9b3  0000               add [bx+si],al
02b9b5  085647             or [bp+0x47],dl
02b9b8  41                 inc cx
02b9b9  2033               and [bp+di],dh
02b9bb  3230               xor dh,[bx+si]
02b9bd  7832               js 0x2b9f1
02b9bf  3030               xor [bx+si],dh
02b9c1  7832               js 0x2b9f5
02b9c3  353620             xor ax,0x2036
02b9c6  2020               and [bx+si],ah
02b9c8  2020               and [bx+si],ah
02b9ca  0013               add [bp+di],dl
02b9cc  084001             or [bx+si+0x1],al
02b9cf  C8000101           enter 0x100,0x1
02b9d3  00A00000           add [bx+si+0x0],ah
02b9d7  050000             add ax,0x0
02b9da  0000               add [bx+si],al
02b9dc  0009               add [bx+di],cl
02b9de  48                 dec ax
02b9df  657263             gs jc 0xba45
02b9e2  756C               jnz 0x2ba50
02b9e4  657320             gs jnc 0xba07
02b9e7  37                 aaa
02b9e8  3230               xor dh,[bx+si]
02b9ea  7833               js 0x2ba1f
02b9ec  3438               xor al,0x38
02b9ee  7832               js 0x2ba22
02b9f0  2020               and [bx+si],ah
02b9f2  0000               add [bx+si],al
02b9f4  01D0               add ax,dx
02b9f6  025C01             add bl,[si+0x1]
02b9f9  0102               add [bp+si],ax
02b9fb  00B00080           add [bx+si-0x8000],dh
02b9ff  0000               add [bx+si],al
02ba01  0000               add [bx+si],al
02ba03  0000               add [bx+si],al
02ba05  0A5473             or dl,[si+0x73]
02ba08  656E               gs outsb
02ba0a  672038             and [eax],bh
02ba0d  3030               xor [bx+si],dh
02ba0f  7836               js 0x2ba47
02ba11  3030               xor [bx+si],dh
02ba13  7831               js 0x2ba46
02ba15  362020             and [ss:bx+si],ah
02ba18  2020               and [bx+si],ah
02ba1a  0029               add [bx+di],ch
02ba1c  0120               add [bx+si],sp
02ba1e  035802             add bx,[bx+si+0x2]
02ba21  0401               add al,0x1
02ba23  00A00000           add [bx+si+0x0],ah
02ba27  0400               add al,0x0
02ba29  0000               add [bx+si],al
02ba2b  0000               add [bx+si],al
02ba2d  0B5473             or dx,[si+0x73]
02ba30  656E               gs outsb
02ba32  672036             and [esi],dh
02ba35  3430               xor al,0x30
02ba37  7833               js 0x2ba6c
02ba39  353078             xor ax,0x7830
02ba3c  3235               xor dh,[di]
02ba3e  362020             and [ss:bx+si],ah
02ba41  2000               and [bx+si],al
02ba43  2D0880             sub ax,0x8008
02ba46  025E01             add bl,[bp+0x1]
02ba49  0101               add [bx+di],ax
02ba4b  00A00000           add [bx+si+0x0],ah
02ba4f  050000             add ax,0x0
02ba52  0000               add [bx+si],al
02ba54  000C               add [si],cl
02ba56  54                 push sp
02ba57  7365               jnc 0x2babe
02ba59  6E                 outsb
02ba5a  672036             and [esi],dh
02ba5d  3430               xor al,0x30
02ba5f  7834               js 0x2ba95
02ba61  3830               cmp [bx+si],dh
02ba63  7832               js 0x2ba97
02ba65  353620             xor ax,0x2036
02ba68  2020               and [bx+si],ah
02ba6a  002E0880           add [0x8008],ch
02ba6e  02E0               add ah,al
02ba70  0101               add [bx+di],ax
02ba72  0100               add [bx+si],ax
02ba74  A00000             mov al,[0x0]
02ba77  050000             add ax,0x0
02ba7a  0000               add [bx+si],al
02ba7c  000D               add [di],cl
02ba7e  54                 push sp
02ba7f  7365               jnc 0x2bae6
02ba81  6E                 outsb
02ba82  672038             and [eax],bh
02ba85  3030               xor [bx+si],dh
02ba87  7836               js 0x2babf
02ba89  3030               xor [bx+si],dh
02ba8b  7832               js 0x2babf
02ba8d  353620             xor ax,0x2036
02ba90  2020               and [bx+si],ah
02ba92  0030               add [bx+si],dh
02ba94  0820               or [bx+si],ah
02ba96  035802             add bx,[bx+si+0x2]
02ba99  0101               add [bx+di],ax
02ba9b  00A00000           add [bx+si+0x0],ah
02ba9f  050000             add ax,0x0
02baa2  0000               add [bx+si],al
02baa4  000E5061           add [0x6150],cl
02baa8  7261               jc 0x2bb0b
02baaa  646973652038       imul si,[fs:bp+di+0x65],word 0x3820
02bab0  3030               xor [bx+si],dh
02bab2  7836               js 0x2baea
02bab4  3030               xor [bx+si],dh
02bab6  7831               js 0x2bae9
02bab8  362000             and [ss:bx+si],al
02babb  58                 pop ax
02babc  0120               add [bx+si],sp
02babe  035802             add bx,[bx+si+0x2]
02bac1  0401               add al,0x1
02bac3  00A00000           add [bx+si+0x0],ah
02bac7  0400               add al,0x0
02bac9  0000               add [bx+si],al
02bacb  0000               add [bx+si],al
02bacd  0F506172           movmskps esp,xmm12
02bad1  61                 popa
02bad2  646973652038       imul si,[fs:bp+di+0x65],word 0x3820
02bad8  3030               xor [bx+si],dh
02bada  7836               js 0x2bb12
02badc  3030               xor [bx+si],dh
02bade  7832               js 0x2bb12
02bae0  2020               and [bx+si],ah
02bae2  005901             add [bx+di+0x1],bl
02bae5  2003               and [bp+di],al
02bae7  58                 pop ax
02bae8  0201               add al,[bx+di]
02baea  0100               add [bx+si],ax
02baec  A00000             mov al,[0x0]
02baef  0000               add [bx+si],al
02baf1  0000               add [bx+si],al
02baf3  0000               add [bx+si],al
02baf5  105061             adc [bx+si+0x61],dl
02baf8  7261               jc 0x2bb5b
02bafa  646973652036       imul si,[fs:bp+di+0x65],word 0x3620
02bb00  3430               xor al,0x30
02bb02  7834               js 0x2bb38
02bb04  3030               xor [bx+si],dh
02bb06  7832               js 0x2bb3a
02bb08  353600             xor ax,0x36
02bb0b  5E                 pop si
02bb0c  08800290           or [bx+si-0x6ffe],al
02bb10  0101               add [bx+di],ax
02bb12  0100               add [bx+si],ax
02bb14  A00000             mov al,[0x0]
02bb17  050000             add ax,0x0
02bb1a  0000               add [bx+si],al
02bb1c  0011               add [bx+di],dl
02bb1e  50                 push ax
02bb1f  61                 popa
02bb20  7261               jc 0x2bb83
02bb22  646973652036       imul si,[fs:bp+di+0x65],word 0x3620
02bb28  3430               xor al,0x30
02bb2a  7834               js 0x2bb60
02bb2c  3830               cmp [bx+si],dh
02bb2e  7832               js 0x2bb62
02bb30  353600             xor ax,0x36
02bb33  5F                 pop di
02bb34  088002E0           or [bx+si-0x1ffe],al
02bb38  0101               add [bx+di],ax
02bb3a  0100               add [bx+si],ax
02bb3c  A00000             mov al,[0x0]
02bb3f  050000             add ax,0x0
02bb42  0000               add [bx+si],al
02bb44  0012               add [bp+si],dl
02bb46  56                 push si
02bb47  6964656F37         imul sp,[si+0x65],word 0x376f
02bb4c  2038               and [bx+si],bh
02bb4e  3030               xor [bx+si],dh
02bb50  7836               js 0x2bb88
02bb52  3030               xor [bx+si],dh
02bb54  7831               js 0x2bb87
02bb56  362020             and [ss:bx+si],ah
02bb59  2000               and [bx+si],al
02bb5b  16                 push ss
02bb5c  0120               add [bx+si],sp
02bb5e  035802             add bx,[bx+si+0x2]
02bb61  0401               add al,0x1
02bb63  00A00000           add [bx+si+0x0],ah
02bb67  0400               add al,0x0
02bb69  0000               add [bx+si],al
02bb6b  0000               add [bx+si],al
02bb6d  135669             adc dx,[bp+0x69]
02bb70  64656F             gs outsw
02bb73  37                 aaa
02bb74  20363430           and [0x3034],dh
02bb78  7834               js 0x2bbae
02bb7a  3030               xor [bx+si],dh
02bb7c  7832               js 0x2bbb0
02bb7e  353620             xor ax,0x2036
02bb81  2000               and [bx+si],al
02bb83  1A08               sbb cl,[bx+si]
02bb85  800290             add byte [bp+si],0x90
02bb88  0101               add [bx+di],ax
02bb8a  0100               add [bx+si],ax
02bb8c  A00000             mov al,[0x0]
02bb8f  050000             add ax,0x0
02bb92  0000               add [bx+si],al
02bb94  0014               add [si],dl
02bb96  56                 push si
02bb97  6964656F37         imul sp,[si+0x65],word 0x376f
02bb9c  20363430           and [0x3034],dh
02bba0  7834               js 0x2bbd6
02bba2  3830               cmp [bx+si],dh
02bba4  7832               js 0x2bbd8
02bba6  353620             xor ax,0x2036
02bba9  2000               and [bx+si],al
02bbab  1B08               sbb cx,[bx+si]
02bbad  8002E0             add byte [bp+si],0xe0
02bbb0  0101               add [bx+di],ax
02bbb2  0100               add [bx+si],ax
02bbb4  A00000             mov al,[0x0]
02bbb7  050000             add ax,0x0
02bbba  0000               add [bx+si],al
02bbbc  0015               add [di],dl
02bbbe  56                 push si
02bbbf  6964656F37         imul sp,[si+0x65],word 0x376f
02bbc4  2038               and [bx+si],bh
02bbc6  3030               xor [bx+si],dh
02bbc8  7836               js 0x2bc00
02bbca  3030               xor [bx+si],dh
02bbcc  7832               js 0x2bc00
02bbce  353620             xor ax,0x2036
02bbd1  2000               and [bx+si],al
02bbd3  1D0820             sbb ax,0x2008
02bbd6  035802             add bx,[bx+si+0x2]
02bbd9  0101               add [bx+di],ax
02bbdb  00A00000           add [bx+si+0x0],ah
02bbdf  050000             add ax,0x0
02bbe2  0000               add [bx+si],al
02bbe4  0035               add [di],dh
02bbe6  2D2E07             sub ax,0x72e
02bbe9  5B                 pop bx
02bbea  025757             add dl,[bx+0x57]
02bbed  0203               add al,[bp+di]
02bbef  0000               add [bx+si],al
02bbf1  61                 popa
02bbf2  50                 push ax
02bbf3  52                 push dx
02bbf4  0F19061919         hint_nop8 word [0x1919]
02bbf9  020D               add cl,[di]
02bbfb  0B0C               or cx,[si]
02bbfd  0020               add [bx+si],ah
02bbff  50                 push ax
02bc00  43                 inc bx
02bc01  58                 pop ax
02bc02  204566             and [di+0x66],al
02bc05  6665637473         o32 arpl [gs:si+0x73],si
02bc0a  2031               and [bx+di],dh
02bc0c  2E3033             xor [cs:bp+di],dh
02bc0f  20436F             and [bp+di+0x6f],al
02bc12  7079               jo 0x2bc8d
02bc14  7269               jc 0x2bc7f
02bc16  67687420           push word 0x2074
02bc1a  286329             sub [bp+di+0x29],ah
02bc1d  204765             and [bx+0x65],al
02bc20  6E                 outsb
02bc21  7573               jnz 0x2bc96
02bc23  204D69             and [di+0x69],cl
02bc26  63726F             arpl [bp+si+0x6f],si
02bc29  7072               jo 0x2bc9d
02bc2b  6F                 outsw
02bc2c  677261             jc 0x2bc90
02bc2f  6D                 insw
02bc30  6D                 insw
02bc31  696E672C20         imul bp,[bp+0x67],word 0x202c
02bc36  49                 dec cx
02bc37  6E                 outsb
02bc38  632E2031           arpl [0x3120],bp
02bc3c  3938               cmp [bx+si],di
02bc3e  382D               cmp [di],ch
02bc40  3839               cmp [bx+di],bh
02bc42  20416C             and [bx+di+0x6c],al
02bc45  6C                 insb
02bc46  205269             and [bp+si+0x69],dl
02bc49  67687473           push word 0x7374
02bc4d  205265             and [bp+si+0x65],dl
02bc50  7365               jnc 0x2bcb7
02bc52  7276               jc 0x2bcca
02bc54  65642E204368       and [cs:bp+di+0x68],al
02bc5a  7269               jc 0x2bcc5
02bc5c  7374               jnc 0x2bcd2
02bc5e  6F                 outsw
02bc5f  7068               jo 0x2bcc9
02bc61  657220             gs jc 0xbc84
02bc64  41                 inc cx
02bc65  2E20486F           and [cs:bx+si+0x6f],cl
02bc69  7761               ja 0x2bccc
02bc6b  7264               jc 0x2bcd1
02bc6d  2000               and [bx+si],al
02bc6f  00F4               add ah,dh
02bc71  0100               add [bx+si],ax
02bc73  0000               add [bx+si],al
02bc75  0000               add [bx+si],al
02bc77  0000               add [bx+si],al
02bc79  0008               add [bx+si],cl
02bc7b  0000               add [bx+si],al
02bc7d  0000               add [bx+si],al
02bc7f  57                 push di
02bc80  6970652020         imul si,[bx+si+0x65],word 0x2020
02bc85  2020               and [bx+si],ah
02bc87  2020               and [bx+si],ah
02bc89  2020               and [bx+si],ah
02bc8b  2020               and [bx+si],ah
02bc8d  2020               and [bx+si],ah
02bc8f  2020               and [bx+si],ah
02bc91  2020               and [bx+si],ah
02bc93  0000               add [bx+si],al
02bc95  0000               add [bx+si],al
02bc97  0001               add [bx+di],al
02bc99  53                 push bx
02bc9a  706C               jo 0x2bd08
02bc9c  6974202020         imul si,[si+0x20],word 0x2020
02bca1  2020               and [bx+si],ah
02bca3  2020               and [bx+si],ah
02bca5  2020               and [bx+si],ah
02bca7  2020               and [bx+si],ah
02bca9  2020               and [bx+si],ah
02bcab  2020               and [bx+si],ah
02bcad  0000               add [bx+si],al
02bcaf  0000               add [bx+si],al
02bcb1  0002               add [bp+si],al
02bcb3  43                 inc bx
02bcb4  7275               jc 0x2bd2b
02bcb6  7368               jnc 0x2bd20
02bcb8  2020               and [bx+si],ah
02bcba  2020               and [bx+si],ah
02bcbc  2020               and [bx+si],ah
02bcbe  2020               and [bx+si],ah
02bcc0  2020               and [bx+si],ah
02bcc2  2020               and [bx+si],ah
02bcc4  2020               and [bx+si],ah
02bcc6  2000               and [bx+si],al
02bcc8  0000               add [bx+si],al
02bcca  0000               add [bx+si],al
02bccc  03536C             add dx,[bp+di+0x6c]
02bccf  6964652020         imul sp,[si+0x65],word 0x2020
02bcd4  2020               and [bx+si],ah
02bcd6  2020               and [bx+si],ah
02bcd8  2020               and [bx+si],ah
02bcda  2020               and [bx+si],ah
02bcdc  2020               and [bx+si],ah
02bcde  2020               and [bx+si],ah
02bce0  2000               and [bx+si],al
02bce2  0000               add [bx+si],al
02bce4  0000               add [bx+si],al
02bce6  0453               add al,0x53
02bce8  61                 popa
02bce9  6E                 outsb
02bcea  642020             and [fs:bx+si],ah
02bced  2020               and [bx+si],ah
02bcef  2020               and [bx+si],ah
02bcf1  2020               and [bx+si],ah
02bcf3  2020               and [bx+si],ah
02bcf5  2020               and [bx+si],ah
02bcf7  2020               and [bx+si],ah
02bcf9  2020               and [bx+si],ah
02bcfb  0000               add [bx+si],al
02bcfd  0000               add [bx+si],al
02bcff  0005               add [di],al
02bd01  44                 inc sp
02bd02  7269               jc 0x2bd6d
02bd04  7020               jo 0x2bd26
02bd06  2020               and [bx+si],ah
02bd08  2020               and [bx+si],ah
02bd0a  2020               and [bx+si],ah
02bd0c  2020               and [bx+si],ah
02bd0e  2020               and [bx+si],ah
02bd10  2020               and [bx+si],ah
02bd12  2020               and [bx+si],ah
02bd14  2000               and [bx+si],al
02bd16  0000               add [bx+si],al
02bd18  0000               add [bx+si],al
02bd1a  06                 push es
02bd1b  45                 inc bp
02bd1c  7870               js 0x2bd8e
02bd1e  6C                 insb
02bd1f  6F                 outsw
02bd20  64652020           and [gs:bx+si],ah
02bd24  2020               and [bx+si],ah
02bd26  2020               and [bx+si],ah
02bd28  2020               and [bx+si],ah
02bd2a  2020               and [bx+si],ah
02bd2c  2020               and [bx+si],ah
02bd2e  2000               and [bx+si],al
02bd30  0000               add [bx+si],al
02bd32  0000               add [bx+si],al
02bd34  07                 pop es
02bd35  44                 inc sp
02bd36  6961676F6E         imul sp,[bx+di+0x67],word 0x6e6f
02bd3b  61                 popa
02bd3c  6C                 insb
02bd3d  2020               and [bx+si],ah
02bd3f  2020               and [bx+si],ah
02bd41  2020               and [bx+si],ah
02bd43  2020               and [bx+si],ah
02bd45  2020               and [bx+si],ah
02bd47  2020               and [bx+si],ah
02bd49  0000               add [bx+si],al
02bd4b  0000               add [bx+si],al
02bd4d  0008               add [bx+si],cl
02bd4f  53                 push bx
02bd50  7069               jo 0x2bdbb
02bd52  7261               jc 0x2bdb5
02bd54  6C                 insb
02bd55  2020               and [bx+si],ah
02bd57  2020               and [bx+si],ah
02bd59  2020               and [bx+si],ah
02bd5b  2020               and [bx+si],ah
02bd5d  2020               and [bx+si],ah
02bd5f  2020               and [bx+si],ah
02bd61  2020               and [bx+si],ah
02bd63  0000               add [bx+si],al
02bd65  0000               add [bx+si],al
02bd67  0009               add [bx+di],cl
02bd69  52                 push dx
02bd6a  61                 popa
02bd6b  6E                 outsb
02bd6c  646F               fs outsw
02bd6e  6D                 insw
02bd6f  2020               and [bx+si],ah
02bd71  2020               and [bx+si],ah
02bd73  2020               and [bx+si],ah
02bd75  2020               and [bx+si],ah
02bd77  2020               and [bx+si],ah
02bd79  2020               and [bx+si],ah
02bd7b  2020               and [bx+si],ah
02bd7d  0000               add [bx+si],al
02bd7f  0000               add [bx+si],al
02bd81  0000               add [bx+si],al
02bd83  0000               add [bx+si],al
02bd85  0000               add [bx+si],al
02bd87  0000               add [bx+si],al
02bd89  0000               add [bx+si],al
02bd8b  0000               add [bx+si],al
02bd8d  0000               add [bx+si],al
02bd8f  0000               add [bx+si],al
02bd91  0000               add [bx+si],al
02bd93  0000               add [bx+si],al
02bd95  0000               add [bx+si],al
02bd97  0000               add [bx+si],al
02bd99  0000               add [bx+si],al
02bd9b  0000               add [bx+si],al
02bd9d  0000               add [bx+si],al
02bd9f  0000               add [bx+si],al
02bda1  0000               add [bx+si],al
02bda3  0000               add [bx+si],al
02bda5  0000               add [bx+si],al
02bda7  0000               add [bx+si],al
02bda9  0000               add [bx+si],al
02bdab  0000               add [bx+si],al
02bdad  009C1E50           add [si+0x501e],bl
02bdb1  56                 push si
02bdb2  B800F0             mov ax,0xf000
02bdb5  8ED8               mov ds,ax
02bdb7  803EFEFFFD         cmp byte [0xfffe],0xfd
02bdbc  7506               jnz 0x2bdc4
02bdbe  E462               in al,0x62
02bdc0  2401               and al,0x1
02bdc2  752E               jnz 0x2bdf2
02bdc4  B8702D             mov ax,0x2d70
02bdc7  8ED8               mov ds,ax
02bdc9  A0D600             mov al,[0xd6]
02bdcc  8A26D400           mov ah,[0xd4]
02bdd0  0E                 push cs
02bdd1  1F                 pop ds
02bdd2  833E810000         cmp word [0x81],byte +0x0
02bdd7  BE464A             mov si,0x4a46
02bdda  7408               jz 0x2bde4
02bddc  D934               fnstenv [si]
02bdde  9B8A04             wait mov al,[si]
02bde1  8A6402             mov ah,[si+0x2]
02bde4  F6C480             test ah,0x80
02bde7  7409               jz 0x2bdf2
02bde9  F6D0               not al
02bdeb  22C4               and al,ah
02bded  EA341F0000         jmp 0x0:0x1f34
02bdf2  5E                 pop si
02bdf3  58                 pop ax
02bdf4  1F                 pop ds
02bdf5  0E                 push cs
02bdf6  E80500             call 0x2bdfe
02bdf9  2EFF2E424A         jmp far [cs:0x4a42]
02bdfe  CF                 iret
02bdff  9B0000             wait add [bx+si],al
02be02  CB                 retf
02be03  008100E8           add [bx+di-0x1800],al
02be07  4A                 dec dx
02be08  3427               xor al,0x27
02be0a  82                 db 0x82
02be0b  00EF               add bh,ch
02be0d  4A                 dec dx
02be0e  3427               xor al,0x27
02be10  8300F8             add word [bx+si],byte -0x8
02be13  4A                 dec dx
02be14  3427               xor al,0x27
02be16  8400               test [bx+si],al
02be18  044B               add al,0x4b
02be1a  3427               xor al,0x27
02be1c  8500               test [bx+si],ax
02be1e  0D4B34             or ax,0x344b
02be21  27                 daa
02be22  8600               xchg al,[bx+si]
02be24  17                 pop ss
02be25  4B                 dec bx
02be26  3427               xor al,0x27
02be28  44                 inc sp
02be29  6F                 outsw
02be2a  6D                 insw
02be2b  61                 popa
02be2c  696E004465         imul bp,[bp+0x0],word 0x6544
02be31  6E                 outsb
02be32  6F                 outsw
02be33  726D               jc 0x2bea2
02be35  61                 popa
02be36  6C                 insb
02be37  004469             add [si+0x69],al
02be3a  7669               jna 0x2bea5
02be3c  6465206279         and [gs:bp+si+0x79],ah
02be41  2030               and [bx+si],dh
02be43  004F76             add [bx+0x76],cl
02be46  657266             gs jc 0xbeaf
02be49  6C                 insb
02be4a  6F                 outsw
02be4b  7700               ja 0x2be4d
02be4d  55                 push bp
02be4e  6E                 outsb
02be4f  64657266           gs jc 0xbeb9
02be53  6C                 insb
02be54  6F                 outsw
02be55  7700               ja 0x2be57
02be57  50                 push ax
02be58  61                 popa
02be59  7274               jc 0x2becf
02be5b  69616C206C         imul sp,[bx+di+0x6c],word 0x6c20
02be60  6F                 outsw
02be61  7373               jnc 0x2bed6
02be63  206F66             and [bx+0x66],ch
02be66  207072             and [bx+si+0x72],dh
02be69  65636973           arpl [gs:bx+di+0x73],bp
02be6d  696F6E0046         imul bp,[bx+0x6e],word 0x4600
02be72  6C                 insb
02be73  6F                 outsw
02be74  61                 popa
02be75  7469               jz 0x2bee0
02be77  6E                 outsb
02be78  6720706F           and [eax+0x6f],dh
02be7c  696E742065         imul bp,[bp+0x74],word 0x6520
02be81  7272               jc 0x2bef5
02be83  6F                 outsw
02be84  723A               jc 0x2bec0
02be86  2025               and [di],ah
02be88  732E               jnc 0x2beb8
02be8a  0A00               or al,[bx+si]
02be8c  FF                 db 0xff
02be8d  FF                 db 0xff
02be8e  7F7F               jg 0x2bf0f
02be90  FF                 db 0xff
02be91  FF                 db 0xff
02be92  FF                 db 0xff
02be93  FF                 db 0xff
02be94  FF                 db 0xff
02be95  FF                 db 0xff
02be96  EF                 out dx,ax
02be97  7FFF               jg 0x2be98
02be99  FF                 db 0xff
02be9a  FF                 db 0xff
02be9b  FF                 db 0xff
02be9c  FF                 db 0xff
02be9d  FF                 db 0xff
02be9e  FF                 db 0xff
02be9f  FF                 db 0xff
02bea0  FE                 db 0xfe
02bea1  7F00               jg 0x2bea3
02bea3  00C0               add al,al
02bea5  7F00               jg 0x2bea7
02bea7  0000               add [bx+si],al
02bea9  0000               add [bx+si],al
02beab  0000               add [bx+si],al
02bead  800100             add byte [bx+di],0x0
02beb0  0000               add [bx+si],al
02beb2  0000               add [bx+si],al
02beb4  0000               add [bx+si],al
02beb6  0000               add [bx+si],al
02beb8  0000               add [bx+si],al
02beba  803F00             cmp byte [bx],0x0
02bebd  0020               add [bx+si],ah
02bebf  41                 inc cx
02bec0  0000               add [bx+si],al
02bec2  C8420000           enter 0x42,0x0
02bec6  7A44               jpe 0x2bf0c
02bec8  00401C             add [bx+si+0x1c],al
02becb  46                 inc si
02becc  0050C3             add [bx+si-0x3d],dl
02becf  47                 inc di
02bed0  0024               add [si],ah
02bed2  7449               jz 0x2bf1d
02bed4  8096184B20         adc byte [bp+0x4b18],0x20
02bed9  BCBE4C             mov sp,0x4cbe
02bedc  0080E037           add [bx+si+0x37e0],al
02bee0  79C3               jns 0x2bea5
02bee2  41                 inc cx
02bee3  43                 inc bx
02bee4  9E                 sahf
02bee5  B570               mov ch,0x70
02bee7  2BA8ADC5           sub bp,[bx+si-0x3a53]
02beeb  9D                 popf
02beec  6940D5A6CF         imul ax,[bx+si-0x2b],word 0xcfa6
02bef1  FF491F             dec word [bx+di+0x1f]
02bef4  78C2               js 0x2beb8
02bef6  D340E0             rol word [bx+si-0x20],cl
02bef9  8CE9               mov cx,gs
02befb  80C947             or cl,0x47
02befe  BA93A8             mov dx,0xa893
02bf01  41                 inc cx
02bf02  8EDE               mov ds,si
02bf04  F9                 stc
02bf05  9D                 popf
02bf06  FB                 sti
02bf07  EB7E               jmp short 0xbf87
02bf09  AA                 stosb
02bf0a  51                 push cx
02bf0b  43                 inc bx
02bf0c  C7                 db 0xc7
02bf0d  91                 xchg ax,cx
02bf0e  0E                 push cs
02bf0f  A6                 cmpsb
02bf10  AE                 scasb
02bf11  A019E3             mov al,[0xe319]
02bf14  A34617             mov [0x1746],ax
02bf17  0C75               or al,0x75
02bf19  81867576C948       add word [bp+0x7675],0x48c9
02bf1f  4D                 dec bp
02bf20  E55D               in ax,0x5d
02bf22  3DC55D             cmp ax,0x5dc5
02bf25  3B8B9E92           cmp cx,[bp+di-0x6d62]
02bf29  5A                 pop dx
02bf2a  9B97               wait xchg ax,di
02bf2c  208A0252           and [bp+si+0x5202],cl
02bf30  60                 pusha
02bf31  C425               les sp,[di]
02bf33  7500               jnz 0x2bf35
02bf35  00807F00           add [bx+si+0x7f],al
02bf39  00807F00           add [bx+si+0x7f],al
02bf3d  0080FF00           add [bx+si+0xff],al
02bf41  00C0               add al,al
02bf43  7F00               jg 0x2bf45
02bf45  00C0               add al,al
02bf47  FF00               inc word [bx+si]
02bf49  0000               add [bx+si],al
02bf4b  0000               add [bx+si],al
02bf4d  0000               add [bx+si],al
02bf4f  0000               add [bx+si],al
02bf51  0000               add [bx+si],al
02bf53  0000               add [bx+si],al
02bf55  0020               add [bx+si],ah
02bf57  00F0               add al,dh
02bf59  7F73               jg 0x2bfce
02bf5b  7172               jno 0x2bfcf
02bf5d  7400               jz 0x2bf5f
02bf5f  0038               add [bx+si],bh
02bf61  4C                 dec sp
02bf62  3427               xor al,0x27
02bf64  3F                 aas
02bf65  4C                 dec sp
02bf66  3427               xor al,0x27
02bf68  44                 inc sp
02bf69  4C                 dec sp
02bf6a  3427               xor al,0x27
02bf6c  4D                 dec bp
02bf6d  4C                 dec sp
02bf6e  3427               xor al,0x27
02bf70  57                 push di
02bf71  4C                 dec sp
02bf72  3427               xor al,0x27
02bf74  5D                 pop bp
02bf75  4C                 dec sp
02bf76  3427               xor al,0x27
02bf78  44                 inc sp
02bf79  4F                 dec di
02bf7a  4D                 dec bp
02bf7b  41                 inc cx
02bf7c  49                 dec cx
02bf7d  4E                 dec si
02bf7e  005349             add [bp+di+0x49],dl
02bf81  4E                 dec si
02bf82  47                 inc di
02bf83  004F56             add [bx+0x56],cl
02bf86  45                 inc bp
02bf87  52                 push dx
02bf88  46                 inc si
02bf89  4C                 dec sp
02bf8a  4F                 dec di
02bf8b  57                 push di
02bf8c  00554E             add [di+0x4e],dl
02bf8f  44                 inc sp
02bf90  45                 inc bp
02bf91  52                 push dx
02bf92  46                 inc si
02bf93  4C                 dec sp
02bf94  4F                 dec di
02bf95  57                 push di
02bf96  00544C             add [si+0x4c],dl
02bf99  4F                 dec di
02bf9a  53                 push bx
02bf9b  53                 push bx
02bf9c  00504C             add [bx+si+0x4c],dl
02bf9f  4F                 dec di
02bfa0  53                 push bx
02bfa1  53                 push bx
02bfa2  0025               add [di],ah
02bfa4  733A               jnc 0x2bfe0
02bfa6  2025               and [di],ah
02bfa8  7320               jnc 0x2bfca
02bfaa  657272             gs jc 0xc01f
02bfad  6F                 outsw
02bfae  720A               jc 0x2bfba
02bfb0  0000               add [bx+si],al
02bfb2  0000               add [bx+si],al
02bfb4  0000               add [bx+si],al
02bfb6  0000               add [bx+si],al
02bfb8  0000               add [bx+si],al
02bfba  0000               add [bx+si],al
02bfbc  0013               add [bp+di],dl
02bfbe  0202               add al,[bp+si]
02bfc0  0405               add al,0x5
02bfc2  06                 push es
02bfc3  0808               or [bx+si],cl
02bfc5  0814               or [si],dl
02bfc7  150513             adc ax,0x1305
02bfca  FF160511           call [0x1105]
02bfce  02FF               add bh,bh
02bfd0  FF                 db 0xff
02bfd1  FF                 db 0xff
02bfd2  FF                 db 0xff
02bfd3  FF                 db 0xff
02bfd4  FF                 db 0xff
02bfd5  FF                 db 0xff
02bfd6  FF                 db 0xff
02bfd7  FF                 db 0xff
02bfd8  FF                 db 0xff
02bfd9  FF                 db 0xff
02bfda  FF                 db 0xff
02bfdb  FF05               inc word [di]
02bfdd  05FFFF             add ax,0xffff
02bfe0  FF                 db 0xff
02bfe1  FF                 db 0xff
02bfe2  FF                 db 0xff
02bfe3  FF                 db 0xff
02bfe4  FF                 db 0xff
02bfe5  FF                 db 0xff
02bfe6  FF                 db 0xff
02bfe7  FF                 db 0xff
02bfe8  FF                 db 0xff
02bfe9  FF                 db 0xff
02bfea  FF                 db 0xff
02bfeb  FF                 db 0xff
02bfec  FF                 db 0xff
02bfed  FF0F               dec word [bx]
02bfef  FF23               jmp [bp+di]
02bff1  02FF               add bh,bh
02bff3  0FFF               ud0
02bff5  FF                 db 0xff
02bff6  FF                 db 0xff
02bff7  FF13               call [bp+di]
02bff9  FF                 db 0xff
02bffa  FF02               inc word [bp+si]
02bffc  0205               add al,[di]
02bffe  0F02FF             lar di,di
02c001  FF                 db 0xff
02c002  FF13               call [bp+di]
02c004  FF                 db 0xff
02c005  FF                 db 0xff
02c006  FF                 db 0xff
02c007  FF                 db 0xff
02c008  FF                 db 0xff
02c009  FF                 db 0xff
02c00a  FF                 db 0xff
02c00b  FF23               jmp [bp+di]
02c00d  FF                 db 0xff
02c00e  FF                 db 0xff
02c00f  FF                 db 0xff
02c010  FF23               jmp [bp+di]
02c012  FF13               call [bp+di]
02c014  FF00               inc word [bx+si]
02c016  0F                 db 0x0f
02c017  003E240F           add [0xf24],bh
02c01b  003E240F           add [0xf24],bh
02c01f  003E2400           add [0x24],bh
02c023  0000               add [bx+si],al
02c025  0000               add [bx+si],al
02c027  0000               add [bx+si],al
02c029  0000               add [bx+si],al
02c02b  0000               add [bx+si],al
02c02d  0000               add [bx+si],al
02c02f  0000               add [bx+si],al
02c031  0000               add [bx+si],al
02c033  2020               and [bx+si],ah
02c035  2020               and [bx+si],ah
02c037  2020               and [bx+si],ah
02c039  2020               and [bx+si],ah
02c03b  2021               and [bx+di],ah
02c03d  2121               and [bx+di],sp
02c03f  2121               and [bx+di],sp
02c041  2020               and [bx+si],ah
02c043  2020               and [bx+si],ah
02c045  2020               and [bx+si],ah
02c047  2020               and [bx+si],ah
02c049  2020               and [bx+si],ah
02c04b  2020               and [bx+si],ah
02c04d  2020               and [bx+si],ah
02c04f  2020               and [bx+si],ah
02c051  2020               and [bx+si],ah
02c053  014040             add [bx+si+0x40],ax
02c056  40                 inc ax
02c057  40                 inc ax
02c058  40                 inc ax
02c059  40                 inc ax
02c05a  40                 inc ax
02c05b  40                 inc ax
02c05c  40                 inc ax
02c05d  40                 inc ax
02c05e  40                 inc ax
02c05f  40                 inc ax
02c060  40                 inc ax
02c061  40                 inc ax
02c062  40                 inc ax
02c063  0202               add al,[bp+si]
02c065  0202               add al,[bp+si]
02c067  0202               add al,[bp+si]
02c069  0202               add al,[bp+si]
02c06b  0202               add al,[bp+si]
02c06d  40                 inc ax
02c06e  40                 inc ax
02c06f  40                 inc ax
02c070  40                 inc ax
02c071  40                 inc ax
02c072  40                 inc ax
02c073  40                 inc ax
02c074  1414               adc al,0x14
02c076  1414               adc al,0x14
02c078  1414               adc al,0x14
02c07a  0404               add al,0x4
02c07c  0404               add al,0x4
02c07e  0404               add al,0x4
02c080  0404               add al,0x4
02c082  0404               add al,0x4
02c084  0404               add al,0x4
02c086  0404               add al,0x4
02c088  0404               add al,0x4
02c08a  0404               add al,0x4
02c08c  0404               add al,0x4
02c08e  40                 inc ax
02c08f  40                 inc ax
02c090  40                 inc ax
02c091  40                 inc ax
02c092  40                 inc ax
02c093  40                 inc ax
02c094  1818               sbb [bx+si],bl
02c096  1818               sbb [bx+si],bl
02c098  1818               sbb [bx+si],bl
02c09a  0808               or [bx+si],cl
02c09c  0808               or [bx+si],cl
02c09e  0808               or [bx+si],cl
02c0a0  0808               or [bx+si],cl
02c0a2  0808               or [bx+si],cl
02c0a4  0808               or [bx+si],cl
02c0a6  0808               or [bx+si],cl
02c0a8  0808               or [bx+si],cl
02c0aa  0808               or [bx+si],cl
02c0ac  0808               or [bx+si],cl
02c0ae  40                 inc ax
02c0af  40                 inc ax
02c0b0  40                 inc ax
02c0b1  40                 inc ax
02c0b2  2000               and [bx+si],al
02c0b4  0000               add [bx+si],al
02c0b6  0000               add [bx+si],al
02c0b8  0000               add [bx+si],al
02c0ba  0000               add [bx+si],al
02c0bc  0000               add [bx+si],al
02c0be  0000               add [bx+si],al
02c0c0  0000               add [bx+si],al
02c0c2  0000               add [bx+si],al
02c0c4  0000               add [bx+si],al
02c0c6  0000               add [bx+si],al
02c0c8  0000               add [bx+si],al
02c0ca  0000               add [bx+si],al
02c0cc  0000               add [bx+si],al
02c0ce  0000               add [bx+si],al
02c0d0  0000               add [bx+si],al
02c0d2  0000               add [bx+si],al
02c0d4  0000               add [bx+si],al
02c0d6  0000               add [bx+si],al
02c0d8  0000               add [bx+si],al
02c0da  0000               add [bx+si],al
02c0dc  0000               add [bx+si],al
02c0de  0000               add [bx+si],al
02c0e0  0000               add [bx+si],al
02c0e2  0000               add [bx+si],al
02c0e4  0000               add [bx+si],al
02c0e6  0000               add [bx+si],al
02c0e8  0000               add [bx+si],al
02c0ea  0000               add [bx+si],al
02c0ec  0000               add [bx+si],al
02c0ee  0000               add [bx+si],al
02c0f0  0000               add [bx+si],al
02c0f2  0000               add [bx+si],al
02c0f4  0000               add [bx+si],al
02c0f6  0000               add [bx+si],al
02c0f8  0000               add [bx+si],al
02c0fa  0000               add [bx+si],al
02c0fc  0000               add [bx+si],al
02c0fe  0000               add [bx+si],al
02c100  0000               add [bx+si],al
02c102  0000               add [bx+si],al
02c104  0000               add [bx+si],al
02c106  0000               add [bx+si],al
02c108  0000               add [bx+si],al
02c10a  0000               add [bx+si],al
02c10c  0000               add [bx+si],al
02c10e  0000               add [bx+si],al
02c110  0000               add [bx+si],al
02c112  0000               add [bx+si],al
02c114  0000               add [bx+si],al
02c116  0000               add [bx+si],al
02c118  0000               add [bx+si],al
02c11a  0000               add [bx+si],al
02c11c  0000               add [bx+si],al
02c11e  0000               add [bx+si],al
02c120  0000               add [bx+si],al
02c122  0000               add [bx+si],al
02c124  0000               add [bx+si],al
02c126  0000               add [bx+si],al
02c128  0000               add [bx+si],al
02c12a  0000               add [bx+si],al
02c12c  0000               add [bx+si],al
02c12e  0000               add [bx+si],al
02c130  0000               add [bx+si],al
02c132  0000               add [bx+si],al
02c134  0000               add [bx+si],al
02c136  0902               or [bp+si],ax
02c138  0000               add [bx+si],al
02c13a  0000               add [bx+si],al
02c13c  0000               add [bx+si],al
02c13e  0000               add [bx+si],al
02c140  0000               add [bx+si],al
02c142  0000               add [bx+si],al
02c144  0000               add [bx+si],al
02c146  F4                 hlt
02c147  4D                 dec bp
02c148  0000               add [bx+si],al
02c14a  0A02               or al,[bp+si]
02c14c  0100               add [bx+si],ax
02c14e  0000               add [bx+si],al
02c150  0000               add [bx+si],al
02c152  0000               add [bx+si],al
02c154  0000               add [bx+si],al
02c156  0000               add [bx+si],al
02c158  0000               add [bx+si],al
02c15a  084E00             or [bp+0x0],cl
02c15d  0002               add [bp+si],al
02c15f  0202               add al,[bp+si]
02c161  0000               add [bx+si],al
02c163  0000               add [bx+si],al
02c165  0000               add [bx+si],al
02c167  0000               add [bx+si],al
02c169  0000               add [bx+si],al
02c16b  0000               add [bx+si],al
02c16d  001C               add [si],bl
02c16f  4E                 dec si
02c170  0000               add [bx+si],al
02c172  43                 inc bx
02c173  0203               add al,[bp+di]
02c175  0000               add [bx+si],al
02c177  0000               add [bx+si],al
02c179  0000               add [bx+si],al
02c17b  0000               add [bx+si],al
02c17d  0000               add [bx+si],al
02c17f  0000               add [bx+si],al
02c181  0030               add [bx+si],dh
02c183  4E                 dec si
02c184  0000               add [bx+si],al
02c186  42                 inc dx
02c187  0204               add al,[si]
02c189  0000               add [bx+si],al
02c18b  0000               add [bx+si],al
02c18d  0000               add [bx+si],al
02c18f  0000               add [bx+si],al
02c191  0000               add [bx+si],al
02c193  0000               add [bx+si],al
02c195  00444E             add [si+0x4e],al
02c198  0000               add [bx+si],al
02c19a  0000               add [bx+si],al
02c19c  FF00               inc word [bx+si]
02c19e  0000               add [bx+si],al
02c1a0  0000               add [bx+si],al
02c1a2  0000               add [bx+si],al
02c1a4  0000               add [bx+si],al
02c1a6  0000               add [bx+si],al
02c1a8  0000               add [bx+si],al
02c1aa  58                 pop ax
02c1ab  4E                 dec si
02c1ac  0000               add [bx+si],al
02c1ae  0000               add [bx+si],al
02c1b0  FF00               inc word [bx+si]
02c1b2  0000               add [bx+si],al
02c1b4  0000               add [bx+si],al
02c1b6  0000               add [bx+si],al
02c1b8  0000               add [bx+si],al
02c1ba  0000               add [bx+si],al
02c1bc  0000               add [bx+si],al
02c1be  6C                 insb
02c1bf  4E                 dec si
02c1c0  0000               add [bx+si],al
02c1c2  0000               add [bx+si],al
02c1c4  FF00               inc word [bx+si]
02c1c6  0000               add [bx+si],al
02c1c8  0000               add [bx+si],al
02c1ca  0000               add [bx+si],al
02c1cc  0000               add [bx+si],al
02c1ce  0000               add [bx+si],al
02c1d0  0000               add [bx+si],al
02c1d2  804E0000           or byte [bp+0x0],0x0
02c1d6  0000               add [bx+si],al
02c1d8  FF00               inc word [bx+si]
02c1da  0000               add [bx+si],al
02c1dc  0000               add [bx+si],al
02c1de  0000               add [bx+si],al
02c1e0  0000               add [bx+si],al
02c1e2  0000               add [bx+si],al
02c1e4  0000               add [bx+si],al
02c1e6  94                 xchg ax,sp
02c1e7  4E                 dec si
02c1e8  0000               add [bx+si],al
02c1ea  0000               add [bx+si],al
02c1ec  FF00               inc word [bx+si]
02c1ee  0000               add [bx+si],al
02c1f0  0000               add [bx+si],al
02c1f2  0000               add [bx+si],al
02c1f4  0000               add [bx+si],al
02c1f6  0000               add [bx+si],al
02c1f8  0000               add [bx+si],al
02c1fa  A84E               test al,0x4e
02c1fc  0000               add [bx+si],al
02c1fe  0000               add [bx+si],al
02c200  FF00               inc word [bx+si]
02c202  0000               add [bx+si],al
02c204  0000               add [bx+si],al
02c206  0000               add [bx+si],al
02c208  0000               add [bx+si],al
02c20a  0000               add [bx+si],al
02c20c  0000               add [bx+si],al
02c20e  BC4E00             mov sp,0x4e
02c211  0000               add [bx+si],al
02c213  00FF               add bh,bh
02c215  0000               add [bx+si],al
02c217  0000               add [bx+si],al
02c219  0000               add [bx+si],al
02c21b  0000               add [bx+si],al
02c21d  0000               add [bx+si],al
02c21f  0000               add [bx+si],al
02c221  00D0               add al,dl
02c223  4E                 dec si
02c224  0000               add [bx+si],al
02c226  0000               add [bx+si],al
02c228  FF00               inc word [bx+si]
02c22a  0000               add [bx+si],al
02c22c  0000               add [bx+si],al
02c22e  0000               add [bx+si],al
02c230  0000               add [bx+si],al
02c232  0000               add [bx+si],al
02c234  0000               add [bx+si],al
02c236  E44E               in al,0x4e
02c238  0000               add [bx+si],al
02c23a  0000               add [bx+si],al
02c23c  FF00               inc word [bx+si]
02c23e  0000               add [bx+si],al
02c240  0000               add [bx+si],al
02c242  0000               add [bx+si],al
02c244  0000               add [bx+si],al
02c246  0000               add [bx+si],al
02c248  0000               add [bx+si],al
02c24a  F8                 clc
02c24b  4E                 dec si
02c24c  0000               add [bx+si],al
02c24e  0000               add [bx+si],al
02c250  FF00               inc word [bx+si]
02c252  0000               add [bx+si],al
02c254  0000               add [bx+si],al
02c256  0000               add [bx+si],al
02c258  0000               add [bx+si],al
02c25a  0000               add [bx+si],al
02c25c  0000               add [bx+si],al
02c25e  0C4F               or al,0x4f
02c260  0000               add [bx+si],al
02c262  0000               add [bx+si],al
02c264  FF00               inc word [bx+si]
02c266  0000               add [bx+si],al
02c268  0000               add [bx+si],al
02c26a  0000               add [bx+si],al
02c26c  0000               add [bx+si],al
02c26e  0000               add [bx+si],al
02c270  0000               add [bx+si],al
02c272  204F00             and [bx+0x0],cl
02c275  0000               add [bx+si],al
02c277  00FF               add bh,bh
02c279  0000               add [bx+si],al
02c27b  0000               add [bx+si],al
02c27d  0000               add [bx+si],al
02c27f  0000               add [bx+si],al
02c281  0000               add [bx+si],al
02c283  0000               add [bx+si],al
02c285  0034               add [si],dh
02c287  4F                 dec di
02c288  0000               add [bx+si],al
02c28a  0000               add [bx+si],al
02c28c  FF00               inc word [bx+si]
02c28e  0000               add [bx+si],al
02c290  0000               add [bx+si],al
02c292  0000               add [bx+si],al
02c294  0000               add [bx+si],al
02c296  0000               add [bx+si],al
02c298  0000               add [bx+si],al
02c29a  48                 dec ax
02c29b  4F                 dec di
02c29c  0000               add [bx+si],al
02c29e  0000               add [bx+si],al
02c2a0  FF00               inc word [bx+si]
02c2a2  0000               add [bx+si],al
02c2a4  0000               add [bx+si],al
02c2a6  0000               add [bx+si],al
02c2a8  0000               add [bx+si],al
02c2aa  0000               add [bx+si],al
02c2ac  0000               add [bx+si],al
02c2ae  5C                 pop sp
02c2af  4F                 dec di
02c2b0  0000               add [bx+si],al
02c2b2  0000               add [bx+si],al
02c2b4  FF00               inc word [bx+si]
02c2b6  0000               add [bx+si],al
02c2b8  0000               add [bx+si],al
02c2ba  0000               add [bx+si],al
02c2bc  0000               add [bx+si],al
02c2be  0000               add [bx+si],al
02c2c0  0000               add [bx+si],al
02c2c2  704F               jo 0x2c313
02c2c4  0120               add [bx+si],sp
02c2c6  0220               add ah,[bx+si]
02c2c8  0220               add ah,[bx+si]
02c2ca  04A0               add al,0xa0
02c2cc  02A0FFFF           add ah,[bx+si-0x1]
02c2d0  FF                 db 0xff
02c2d1  FF                 db 0xff
02c2d2  FF                 db 0xff
02c2d3  FF                 db 0xff
02c2d4  FF                 db 0xff
02c2d5  FF                 db 0xff
02c2d6  FF                 db 0xff
02c2d7  FF                 db 0xff
02c2d8  FF                 db 0xff
02c2d9  FF                 db 0xff
02c2da  FF                 db 0xff
02c2db  FF                 db 0xff
02c2dc  FF                 db 0xff
02c2dd  FF                 db 0xff
02c2de  FF                 db 0xff
02c2df  FF                 db 0xff
02c2e0  FF                 db 0xff
02c2e1  FF                 db 0xff
02c2e2  FF                 db 0xff
02c2e3  FF                 db 0xff
02c2e4  FF                 db 0xff
02c2e5  FF                 db 0xff
02c2e6  FF                 db 0xff
02c2e7  FF                 db 0xff
02c2e8  FF                 db 0xff
02c2e9  FF                 db 0xff
02c2ea  FF                 db 0xff
02c2eb  FF00               inc word [bx+si]
02c2ed  40                 inc ax
02c2ee  FF                 db 0xff
02c2ef  FF7072             push word [bx+si+0x72]
02c2f2  696E742073         imul bp,[bp+0x74],word 0x7320
02c2f7  63616E             arpl [bx+di+0x6e],sp
02c2fa  66203A             o32 and [bp+si],bh
02c2fd  20666C             and [bp+0x6c],ah
02c300  6F                 outsw
02c301  61                 popa
02c302  7469               jz 0x2c36d
02c304  6E                 outsb
02c305  6720706F           and [eax+0x6f],dh
02c309  696E742066         imul bp,[bp+0x74],word 0x6620
02c30e  6F                 outsw
02c30f  726D               jc 0x2c37e
02c311  61                 popa
02c312  7473               jz 0x2c387
02c314  206E6F             and [bp+0x6f],ch
02c317  7420               jz 0x2c339
02c319  6C                 insb
02c31a  696E6B6564         imul bp,[bp+0x6b],word 0x6465
02c31f  0D0A00             or ax,0xa
02c322  0D0028             or ax,0x2800
02c325  6E                 outsb
02c326  756C               jnz 0x2c394
02c328  6C                 insb
02c329  2900               sub [bx+si],ax
02c32b  3031               xor [bx+di],dh
02c32d  3233               xor dh,[bp+di]
02c32f  3435               xor al,0x35
02c331  3637               ss aaa
02c333  3839               cmp [bx+di],bh
02c335  41                 inc cx
02c336  42                 inc dx
02c337  43                 inc bx
02c338  44                 inc sp
02c339  45                 inc bp
02c33a  46                 inc si
02c33b  0014               add [si],dl
02c33d  1401               adc al,0x1
02c33f  1415               adc al,0x15
02c341  1414               adc al,0x14
02c343  1414               adc al,0x14
02c345  0200               add al,[bx+si]
02c347  1403               adc al,0x3
02c349  0414               add al,0x14
02c34b  0905               or [di],ax
02c34d  050505             add ax,0x505
02c350  050505             add ax,0x505
02c353  050514             add ax,0x1405
02c356  1414               adc al,0x14
02c358  1414               adc al,0x14
02c35a  1414               adc al,0x14
02c35c  1414               adc al,0x14
02c35e  1414               adc al,0x14
02c360  0F170F             movhps qword [bx],xmm1
02c363  0814               or [si],dl
02c365  1414               adc al,0x14
02c367  07                 pop es
02c368  1416               adc al,0x16
02c36a  1414               adc al,0x14
02c36c  1414               adc al,0x14
02c36e  1414               adc al,0x14
02c370  1414               adc al,0x14
02c372  140D               adc al,0xd
02c374  1414               adc al,0x14
02c376  1414               adc al,0x14
02c378  1414               adc al,0x14
02c37a  1414               adc al,0x14
02c37c  1414               adc al,0x14
02c37e  100A               adc [bp+si],cl
02c380  0F                 db 0x0f
02c381  0F                 db 0x0f
02c382  0F08               invd
02c384  0A14               or dl,[si]
02c386  1406               adc al,0x6
02c388  1412               adc al,0x12
02c38a  0B0E1414           or cx,[0x1414]
02c38e  1114               adc [si],dx
02c390  0C14               or al,0x14
02c392  140D               adc al,0xd
02c394  1414               adc al,0x14
02c396  1414               adc al,0x14
02c398  1414               adc al,0x14
02c39a  1400               adc al,0x0
02c39c  0000               add [bx+si],al
02c39e  0000               add [bx+si],al
02c3a0  0000               add [bx+si],al
02c3a2  0000               add [bx+si],al
02c3a4  0000               add [bx+si],al
02c3a6  0000               add [bx+si],al
02c3a8  0000               add [bx+si],al
02c3aa  0001               add [bx+di],al
02c3ac  00434F             add [bp+di+0x4f],al
02c3af  4D                 dec bp
02c3b0  50                 push ax
02c3b1  41                 inc cx
02c3b2  51                 push cx
02c3b3  0000               add [bx+si],al
02c3b5  0001               add [bx+di],al
02c3b7  0000               add [bx+si],al
02c3b9  001F               add [bx],bl
02c3bb  1C1F               sbb al,0x1f
02c3bd  1E                 push ds
02c3be  1F                 pop ds
02c3bf  1E                 push ds
02c3c0  1F                 pop ds
02c3c1  1F                 pop ds
02c3c2  1E                 push ds
02c3c3  1F                 pop ds
02c3c4  1E                 push ds
02c3c5  1F                 pop ds
02c3c6  0000               add [bx+si],al
02c3c8  1F                 pop ds
02c3c9  003B               add [bp+di],bh
02c3cb  005A00             add [bp+si+0x0],bl
02c3ce  7800               js 0x2c3d0
02c3d0  97                 xchg ax,di
02c3d1  00B500D4           add [di-0x2c00],dh
02c3d5  00F3               add bl,dh
02c3d7  0011               add [bx+di],dl
02c3d9  0130               add [bx+si],si
02c3db  014E01             add [bp+0x1],cx
02c3de  6D                 insw
02c3df  01AE6334           add [bp+0x3463],bp
02c3e3  27                 daa
02c3e4  B263               mov dl,0x63
02c3e6  3427               xor al,0x27
02c3e8  50                 push ax
02c3e9  46                 inc si
02c3ea  0000               add [bx+si],al
02c3ec  0100               add [bx+si],ax
02c3ee  54                 push sp
02c3ef  5A                 pop dx
02c3f0  004553             add [di+0x53],al
02c3f3  54                 push sp
02c3f4  004544             add [di+0x44],al
02c3f7  54                 push sp
02c3f8  0000               add [bx+si],al
02c3fa  F048               lock dec ax
02c3fc  0000               add [bx+si],al
02c3fe  0100               add [bx+si],ax
02c400  0000               add [bx+si],al
02c402  0000               add [bx+si],al
02c404  0000               add [bx+si],al
02c406  0000               add [bx+si],al
02c408  0000               add [bx+si],al
02c40a  0000               add [bx+si],al
02c40c  0000               add [bx+si],al
02c40e  0000               add [bx+si],al
02c410  0000               add [bx+si],al
02c412  0000               add [bx+si],al
02c414  0000               add [bx+si],al
02c416  0000               add [bx+si],al
02c418  0000               add [bx+si],al
02c41a  0000               add [bx+si],al
02c41c  0000               add [bx+si],al
02c41e  0000               add [bx+si],al
02c420  0000               add [bx+si],al
02c422  0000               add [bx+si],al
02c424  0000               add [bx+si],al
02c426  0000               add [bx+si],al
02c428  0000               add [bx+si],al
02c42a  0000               add [bx+si],al
02c42c  0000               add [bx+si],al
02c42e  0000               add [bx+si],al
02c430  0000               add [bx+si],al
02c432  0000               add [bx+si],al
02c434  0000               add [bx+si],al
02c436  0000               add [bx+si],al
02c438  0000               add [bx+si],al
02c43a  0000               add [bx+si],al
02c43c  0000               add [bx+si],al
02c43e  0000               add [bx+si],al
02c440  0000               add [bx+si],al
02c442  0000               add [bx+si],al
02c444  0000               add [bx+si],al
02c446  0000               add [bx+si],al
02c448  0000               add [bx+si],al
02c44a  0000               add [bx+si],al
02c44c  0000               add [bx+si],al
02c44e  0000               add [bx+si],al
02c450  0000               add [bx+si],al
02c452  0000               add [bx+si],al
02c454  0000               add [bx+si],al
02c456  0000               add [bx+si],al
02c458  0000               add [bx+si],al
02c45a  0000               add [bx+si],al
02c45c  0000               add [bx+si],al
02c45e  0000               add [bx+si],al
02c460  0000               add [bx+si],al
02c462  0000               add [bx+si],al
02c464  0000               add [bx+si],al
02c466  0000               add [bx+si],al
02c468  100A               adc [bp+si],cl
02c46a  0000               add [bx+si],al
02c46c  0000               add [bx+si],al
02c46e  0000               add [bx+si],al
02c470  0000               add [bx+si],al
02c472  0000               add [bx+si],al
02c474  005452             add [si+0x52],dl
02c477  49                 dec cx
02c478  50                 push ax
02c479  0000               add [bx+si],al
02c47b  0000               add [bx+si],al
02c47d  0000               add [bx+si],al
02c47f  0000               add [bx+si],al
02c481  0000               add [bx+si],al
02c483  004C49             add [si+0x49],cl
02c486  54                 push sp
02c487  54                 push sp
02c488  0000               add [bx+si],al
02c48a  0000               add [bx+si],al
02c48c  0000               add [bx+si],al
02c48e  0000               add [bx+si],al
02c490  0000               add [bx+si],al
02c492  005341             add [bp+di+0x41],dl
02c495  4E                 dec si
02c496  53                 push bx
02c497  0000               add [bx+si],al
02c499  0000               add [bx+si],al
02c49b  0000               add [bx+si],al
02c49d  0000               add [bx+si],al
02c49f  0000               add [bx+si],al
02c4a1  00474F             add [bx+0x4f],al
02c4a4  54                 push sp
02c4a5  48                 dec ax
02c4a6  0000               add [bx+si],al
02c4a8  0000               add [bx+si],al
02c4aa  0000               add [bx+si],al
02c4ac  0000               add [bx+si],al
02c4ae  0000               add [bx+si],al
02c4b0  005343             add [bp+di+0x43],dl
02c4b3  52                 push dx
02c4b4  49                 dec cx
02c4b5  0000               add [bx+si],al
02c4b7  0000               add [bx+si],al
02c4b9  0000               add [bx+si],al
02c4bb  0000               add [bx+si],al
02c4bd  0000               add [bx+si],al
02c4bf  005349             add [bp+di+0x49],dl
02c4c2  4D                 dec bp
02c4c3  50                 push ax
02c4c4  0000               add [bx+si],al
02c4c6  0000               add [bx+si],al
02c4c8  0000               add [bx+si],al
02c4ca  0000               add [bx+si],al
02c4cc  0000               add [bx+si],al
02c4ce  005453             add [si+0x53],dl
02c4d1  43                 inc bx
02c4d2  52                 push dx
02c4d3  0000               add [bx+si],al
02c4d5  0000               add [bx+si],al
02c4d7  0000               add [bx+si],al
02c4d9  0000               add [bx+si],al
02c4db  0000               add [bx+si],al
02c4dd  004C43             add [si+0x43],cl
02c4e0  4F                 dec di
02c4e1  4D                 dec bp
02c4e2  0000               add [bx+si],al
02c4e4  0000               add [bx+si],al
02c4e6  0000               add [bx+si],al
02c4e8  0000               add [bx+si],al
02c4ea  0000               add [bx+si],al
02c4ec  004555             add [di+0x55],al
02c4ef  52                 push dx
02c4f0  4F                 dec di
02c4f1  0000               add [bx+si],al
02c4f3  0000               add [bx+si],al
02c4f5  0000               add [bx+si],al
02c4f7  0000               add [bx+si],al
02c4f9  0000               add [bx+si],al
02c4fb  00424F             add [bp+si+0x4f],al
02c4fe  4C                 dec sp
02c4ff  44                 inc sp
02c500  0000               add [bx+si],al
02c502  0000               add [bx+si],al
02c504  0000               add [bx+si],al
02c506  0000               add [bx+si],al
02c508  0000               add [bx+si],al
02c50a  0000               add [bx+si],al
02c50c  0000               add [bx+si],al
02c50e  0000               add [bx+si],al
02c510  0000               add [bx+si],al
02c512  0000               add [bx+si],al
02c514  0000               add [bx+si],al
02c516  0000               add [bx+si],al
02c518  0000               add [bx+si],al
02c51a  0000               add [bx+si],al
02c51c  0000               add [bx+si],al
02c51e  0000               add [bx+si],al
02c520  0000               add [bx+si],al
02c522  0000               add [bx+si],al
02c524  0000               add [bx+si],al
02c526  0000               add [bx+si],al
02c528  0000               add [bx+si],al
02c52a  0000               add [bx+si],al
02c52c  0000               add [bx+si],al
02c52e  0000               add [bx+si],al
02c530  0000               add [bx+si],al
02c532  0000               add [bx+si],al
02c534  0000               add [bx+si],al
02c536  0000               add [bx+si],al
02c538  0000               add [bx+si],al
02c53a  0000               add [bx+si],al
02c53c  0000               add [bx+si],al
02c53e  0000               add [bx+si],al
02c540  0000               add [bx+si],al
02c542  0000               add [bx+si],al
02c544  0000               add [bx+si],al
02c546  0000               add [bx+si],al
02c548  0000               add [bx+si],al
02c54a  0000               add [bx+si],al
02c54c  0000               add [bx+si],al
02c54e  0000               add [bx+si],al
02c550  0000               add [bx+si],al
02c552  0000               add [bx+si],al
02c554  0000               add [bx+si],al
02c556  0000               add [bx+si],al
02c558  0000               add [bx+si],al
02c55a  0000               add [bx+si],al
02c55c  0000               add [bx+si],al
02c55e  0000               add [bx+si],al
02c560  0000               add [bx+si],al
02c562  0000               add [bx+si],al
02c564  0000               add [bx+si],al
02c566  0000               add [bx+si],al
02c568  0000               add [bx+si],al
02c56a  0000               add [bx+si],al
02c56c  0000               add [bx+si],al
02c56e  0000               add [bx+si],al
02c570  0000               add [bx+si],al
02c572  0000               add [bx+si],al
02c574  0000               add [bx+si],al
02c576  0000               add [bx+si],al
02c578  0000               add [bx+si],al
02c57a  0000               add [bx+si],al
02c57c  0000               add [bx+si],al
02c57e  0000               add [bx+si],al
02c580  0000               add [bx+si],al
02c582  0000               add [bx+si],al
02c584  0000               add [bx+si],al
02c586  0000               add [bx+si],al
02c588  0000               add [bx+si],al
02c58a  0000               add [bx+si],al
02c58c  0000               add [bx+si],al
02c58e  0000               add [bx+si],al
02c590  0000               add [bx+si],al
02c592  0000               add [bx+si],al
02c594  0000               add [bx+si],al
02c596  00A22900           add [bp+si+0x29],ah
02c59a  00A22900           add [bp+si+0x29],ah
02c59e  0000               add [bx+si],al
02c5a0  0000               add [bx+si],al
02c5a2  0000               add [bx+si],al
02c5a4  0000               add [bx+si],al
02c5a6  0000               add [bx+si],al
02c5a8  0000               add [bx+si],al
02c5aa  0000               add [bx+si],al
02c5ac  0000               add [bx+si],al
02c5ae  0000               add [bx+si],al
02c5b0  0000               add [bx+si],al
02c5b2  0000               add [bx+si],al
02c5b4  0000               add [bx+si],al
02c5b6  0000               add [bx+si],al
02c5b8  0000               add [bx+si],al
02c5ba  0000               add [bx+si],al
02c5bc  0000               add [bx+si],al
02c5be  0000               add [bx+si],al
02c5c0  0000               add [bx+si],al
02c5c2  0000               add [bx+si],al
02c5c4  0000               add [bx+si],al
02c5c6  0000               add [bx+si],al
02c5c8  0000               add [bx+si],al
02c5ca  0000               add [bx+si],al
02c5cc  0000               add [bx+si],al
02c5ce  0000               add [bx+si],al
02c5d0  0000               add [bx+si],al
02c5d2  0000               add [bx+si],al
02c5d4  0000               add [bx+si],al
02c5d6  0000               add [bx+si],al
02c5d8  0000               add [bx+si],al
02c5da  0000               add [bx+si],al
02c5dc  0000               add [bx+si],al
02c5de  0000               add [bx+si],al
02c5e0  0000               add [bx+si],al
02c5e2  0000               add [bx+si],al
02c5e4  0000               add [bx+si],al
02c5e6  0000               add [bx+si],al
02c5e8  0000               add [bx+si],al
02c5ea  0000               add [bx+si],al
02c5ec  0000               add [bx+si],al
02c5ee  0000               add [bx+si],al
02c5f0  0000               add [bx+si],al
02c5f2  0000               add [bx+si],al
02c5f4  0000               add [bx+si],al
02c5f6  0000               add [bx+si],al
02c5f8  5F                 pop di
02c5f9  52                 push dx
02c5fa  7252               jc 0x2c64e
02c5fc  0000               add [bx+si],al
02c5fe  0000               add [bx+si],al
02c600  0000               add [bx+si],al
02c602  0000               add [bx+si],al
02c604  0000               add [bx+si],al
02c606  0000               add [bx+si],al
02c608  0000               add [bx+si],al
02c60a  0000               add [bx+si],al
02c60c  0000               add [bx+si],al
02c60e  0100               add [bx+si],ax
02c610  0100               add [bx+si],ax
02c612  0000               add [bx+si],al
02c614  0000               add [bx+si],al
02c616  0000               add [bx+si],al
02c618  0000               add [bx+si],al
02c61a  0000               add [bx+si],al
02c61c  0000               add [bx+si],al
02c61e  0000               add [bx+si],al
02c620  0000               add [bx+si],al
02c622  0000               add [bx+si],al
02c624  0000               add [bx+si],al
02c626  0000               add [bx+si],al
02c628  0000               add [bx+si],al
02c62a  0000               add [bx+si],al
02c62c  0000               add [bx+si],al
02c62e  0000               add [bx+si],al
02c630  0000               add [bx+si],al
02c632  0000               add [bx+si],al
02c634  0000               add [bx+si],al
02c636  0000               add [bx+si],al
02c638  0000               add [bx+si],al
02c63a  0000               add [bx+si],al
02c63c  0000               add [bx+si],al
02c63e  0000               add [bx+si],al
02c640  0000               add [bx+si],al
02c642  0000               add [bx+si],al
02c644  0000               add [bx+si],al
02c646  0000               add [bx+si],al
02c648  0000               add [bx+si],al
02c64a  0000               add [bx+si],al
02c64c  0000               add [bx+si],al
02c64e  0000               add [bx+si],al
02c650  0000               add [bx+si],al
02c652  0000               add [bx+si],al
02c654  0000               add [bx+si],al
02c656  0000               add [bx+si],al
02c658  0000               add [bx+si],al
02c65a  0000               add [bx+si],al
02c65c  0000               add [bx+si],al
02c65e  0000               add [bx+si],al
02c660  0000               add [bx+si],al
02c662  0000               add [bx+si],al
02c664  06                 push es
02c665  004347             add [bp+di+0x47],al
02c668  41                 inc cx
02c669  0000               add [bx+si],al
02c66b  0000               add [bx+si],al
02c66d  0000               add [bx+si],al
02c66f  43                 inc bx
02c670  47                 inc di
02c671  41                 inc cx
02c672  0000               add [bx+si],al
02c674  0000               add [bx+si],al
02c676  0000               add [bx+si],al
02c678  0000               add [bx+si],al
02c67a  0000               add [bx+si],al
02c67c  0000               add [bx+si],al
02c67e  0000               add [bx+si],al
02c680  45                 inc bp
02c681  47                 inc di
02c682  41                 inc cx
02c683  56                 push si
02c684  47                 inc di
02c685  41                 inc cx
02c686  0000               add [bx+si],al
02c688  004547             add [di+0x47],al
02c68b  41                 inc cx
02c68c  56                 push si
02c68d  47                 inc di
02c68e  41                 inc cx
02c68f  0000               add [bx+si],al
02c691  0000               add [bx+si],al
02c693  0000               add [bx+si],al
02c695  0000               add [bx+si],al
02c697  0000               add [bx+si],al
02c699  004942             add [bx+di+0x42],cl
02c69c  4D                 dec bp
02c69d  3835               cmp [di],dh
02c69f  3134               xor [si],si
02c6a1  0000               add [bx+si],al
02c6a3  49                 dec cx
02c6a4  42                 inc dx
02c6a5  4D                 dec bp
02c6a6  3835               cmp [di],dh
02c6a8  3134               xor [si],si
02c6aa  0000               add [bx+si],al
02c6ac  0000               add [bx+si],al
02c6ae  0000               add [bx+si],al
02c6b0  0000               add [bx+si],al
02c6b2  0000               add [bx+si],al
02c6b4  48                 dec ax
02c6b5  45                 inc bp
02c6b6  52                 push dx
02c6b7  43                 inc bx
02c6b8  0000               add [bx+si],al
02c6ba  0000               add [bx+si],al
02c6bc  004845             add [bx+si+0x45],cl
02c6bf  52                 push dx
02c6c0  43                 inc bx
02c6c1  0000               add [bx+si],al
02c6c3  0000               add [bx+si],al
02c6c5  0000               add [bx+si],al
02c6c7  0000               add [bx+si],al
02c6c9  0000               add [bx+si],al
02c6cb  0000               add [bx+si],al
02c6cd  004154             add [bx+di+0x54],al
02c6d0  54                 push sp
02c6d1  0000               add [bx+si],al
02c6d3  0000               add [bx+si],al
02c6d5  0000               add [bx+si],al
02c6d7  41                 inc cx
02c6d8  54                 push sp
02c6d9  54                 push sp
02c6da  0000               add [bx+si],al
02c6dc  0000               add [bx+si],al
02c6de  0000               add [bx+si],al
02c6e0  0000               add [bx+si],al
02c6e2  0000               add [bx+si],al
02c6e4  0000               add [bx+si],al
02c6e6  0000               add [bx+si],al
02c6e8  50                 push ax
02c6e9  43                 inc bx
02c6ea  3332               xor si,[bp+si]
02c6ec  37                 aaa
02c6ed  3000               xor [bx+si],al
02c6ef  0000               add [bx+si],al
02c6f1  50                 push ax
02c6f2  43                 inc bx
02c6f3  3332               xor si,[bp+si]
02c6f5  37                 aaa
02c6f6  3000               xor [bx+si],al
02c6f8  0000               add [bx+si],al
02c6fa  0000               add [bx+si],al
02c6fc  0000               add [bx+si],al
02c6fe  0000               add [bx+si],al
02c700  0000               add [bx+si],al
02c702  0000               add [bx+si],al
02c704  0000               add [bx+si],al
02c706  0000               add [bx+si],al
02c708  0000               add [bx+si],al
02c70a  0000               add [bx+si],al
02c70c  0000               add [bx+si],al
02c70e  0000               add [bx+si],al
02c710  0000               add [bx+si],al
02c712  0000               add [bx+si],al
02c714  0000               add [bx+si],al
02c716  0000               add [bx+si],al
02c718  0000               add [bx+si],al
02c71a  0000               add [bx+si],al
02c71c  0000               add [bx+si],al
02c71e  0000               add [bx+si],al
02c720  0000               add [bx+si],al
02c722  0000               add [bx+si],al
02c724  0000               add [bx+si],al
02c726  0000               add [bx+si],al
02c728  0000               add [bx+si],al
02c72a  0000               add [bx+si],al
02c72c  0000               add [bx+si],al
02c72e  0000               add [bx+si],al
02c730  0000               add [bx+si],al
02c732  0000               add [bx+si],al
02c734  0000               add [bx+si],al
02c736  0000               add [bx+si],al
02c738  0000               add [bx+si],al
02c73a  0000               add [bx+si],al
02c73c  0000               add [bx+si],al
02c73e  0000               add [bx+si],al
02c740  0000               add [bx+si],al
02c742  0000               add [bx+si],al
02c744  0000               add [bx+si],al
02c746  0000               add [bx+si],al
02c748  0000               add [bx+si],al
02c74a  0000               add [bx+si],al
02c74c  0000               add [bx+si],al
02c74e  0000               add [bx+si],al
02c750  0000               add [bx+si],al
02c752  0000               add [bx+si],al
02c754  0000               add [bx+si],al
02c756  0000               add [bx+si],al
02c758  0000               add [bx+si],al
02c75a  0000               add [bx+si],al
02c75c  0000               add [bx+si],al
02c75e  0000               add [bx+si],al
02c760  0000               add [bx+si],al
02c762  0000               add [bx+si],al
02c764  0000               add [bx+si],al
02c766  0000               add [bx+si],al
02c768  0000               add [bx+si],al
02c76a  7878               js 0x2c7e4
02c76c  7878               js 0x2c7e6
02c76e  0000               add [bx+si],al
02c770  0000               add [bx+si],al
02c772  004E6F             add [bp+0x6f],cl
02c775  204572             and [di+0x72],al
02c778  726F               jc 0x2c7e9
02c77a  7200               jc 0x2c77c
02c77c  0000               add [bx+si],al
02c77e  0000               add [bx+si],al
02c780  0000               add [bx+si],al
02c782  0000               add [bx+si],al
02c784  0000               add [bx+si],al
02c786  0000               add [bx+si],al
02c788  0000               add [bx+si],al
02c78a  0000               add [bx+si],al
02c78c  0000               add [bx+si],al
02c78e  0000               add [bx+si],al
02c790  0000               add [bx+si],al
02c792  0000               add [bx+si],al
02c794  0000               add [bx+si],al
02c796  0000               add [bx+si],al
02c798  0000               add [bx+si],al
02c79a  0000               add [bx+si],al
02c79c  0000               add [bx+si],al
02c79e  0000               add [bx+si],al
02c7a0  0000               add [bx+si],al
02c7a2  0000               add [bx+si],al
02c7a4  0000               add [bx+si],al
02c7a6  0000               add [bx+si],al
02c7a8  0000               add [bx+si],al
02c7aa  0000               add [bx+si],al
02c7ac  0000               add [bx+si],al
02c7ae  0000               add [bx+si],al
02c7b0  0000               add [bx+si],al
02c7b2  0000               add [bx+si],al
02c7b4  0000               add [bx+si],al
02c7b6  0000               add [bx+si],al
02c7b8  0000               add [bx+si],al
02c7ba  0000               add [bx+si],al
02c7bc  0000               add [bx+si],al
02c7be  0000               add [bx+si],al
02c7c0  0000               add [bx+si],al
02c7c2  0000               add [bx+si],al
02c7c4  0000               add [bx+si],al
02c7c6  0000               add [bx+si],al
02c7c8  0000               add [bx+si],al
02c7ca  0000               add [bx+si],al
02c7cc  0000               add [bx+si],al
02c7ce  0000               add [bx+si],al
02c7d0  0000               add [bx+si],al
02c7d2  0000               add [bx+si],al
02c7d4  0000               add [bx+si],al
02c7d6  00FF               add bh,bh
02c7d8  FF                 db 0xff
02c7d9  FF                 db 0xff
02c7da  FF                 db 0xff
02c7db  FF                 db 0xff
02c7dc  FF                 db 0xff
02c7dd  FF                 db 0xff
02c7de  FF4261             inc word [bp+si+0x61]
02c7e1  64204D6F           and [fs:di+0x6f],cl
02c7e5  64650000           add [gs:bx+si],al
02c7e9  0000               add [bx+si],al
02c7eb  0000               add [bx+si],al
02c7ed  0000               add [bx+si],al
02c7ef  0000               add [bx+si],al
02c7f1  0000               add [bx+si],al
02c7f3  0000               add [bx+si],al
02c7f5  0000               add [bx+si],al
02c7f7  0000               add [bx+si],al
02c7f9  0000               add [bx+si],al
02c7fb  0000               add [bx+si],al
02c7fd  0000               add [bx+si],al
02c7ff  0000               add [bx+si],al
02c801  0000               add [bx+si],al
02c803  0000               add [bx+si],al
02c805  0000               add [bx+si],al
02c807  4E                 dec si
02c808  6F                 outsw
02c809  206572             and [di+0x72],ah
02c80c  726F               jc 0x2c87d
02c80e  7200               jc 0x2c810
02c810  284247             sub [bp+si+0x47],al
02c813  49                 dec cx
02c814  2920               sub [bx+si],sp
02c816  677261             jc 0x2c87a
02c819  7068               jo 0x2c883
02c81b  696373206E         imul sp,[bp+di+0x73],word 0x6e20
02c820  6F                 outsw
02c821  7420               jz 0x2c843
02c823  696E737461         imul bp,[bp+0x73],word 0x6174
02c828  6C                 insb
02c829  6C                 insb
02c82a  6564004772         add [fs:bx+0x72],al
02c82f  61                 popa
02c830  7068               jo 0x2c89a
02c832  6963732068         imul sp,[bp+di+0x73],word 0x6820
02c837  61                 popa
02c838  7264               jc 0x2c89e
02c83a  7761               ja 0x2c89d
02c83c  7265               jc 0x2c8a3
02c83e  206E6F             and [bp+0x6f],ch
02c841  7420               jz 0x2c863
02c843  64657465           gs jz 0xc8ac
02c847  637465             arpl [si+0x65],si
02c84a  64004465           add [fs:si+0x65],al
02c84e  7669               jna 0x2c8b9
02c850  636520             arpl [di+0x20],sp
02c853  647269             fs jc 0xc8bf
02c856  7665               jna 0x2c8bd
02c858  7220               jc 0x2c87a
02c85a  66696C65206E6F74   imul ebp,[si+0x65],dword 0x746f6e20
02c862  20666F             and [bp+0x6f],ah
02c865  756E               jnz 0x2c8d5
02c867  642028             and [fs:bx+si],ch
02c86a  00496E             add [bx+di+0x6e],cl
02c86d  7661               jna 0x2c8d0
02c86f  6C                 insb
02c870  6964206465         imul sp,[si+0x20],word 0x6564
02c875  7669               jna 0x2c8e0
02c877  636520             arpl [di+0x20],sp
02c87a  647269             fs jc 0xc8e6
02c87d  7665               jna 0x2c8e4
02c87f  7220               jc 0x2c8a1
02c881  66696C652028004E   imul ebp,[si+0x65],dword 0x4e002820
02c889  6F                 outsw
02c88a  7420               jz 0x2c8ac
02c88c  656E               gs outsb
02c88e  6F                 outsw
02c88f  7567               jnz 0x2c8f8
02c891  68206D             push word 0x6d20
02c894  656D               gs insw
02c896  6F                 outsw
02c897  7279               jc 0x2c912
02c899  20746F             and [si+0x6f],dh
02c89c  206C6F             and [si+0x6f],ch
02c89f  61                 popa
02c8a0  64206472           and [fs:si+0x72],ah
02c8a4  6976657200         imul si,[bp+0x65],word 0x72
02c8a9  4F                 dec di
02c8aa  7574               jnz 0x2c920
02c8ac  206F66             and [bx+0x66],ch
02c8af  206D65             and [di+0x65],ch
02c8b2  6D                 insw
02c8b3  6F                 outsw
02c8b4  7279               jc 0x2c92f
02c8b6  20696E             and [bx+di+0x6e],ch
02c8b9  207363             and [bp+di+0x63],dh
02c8bc  61                 popa
02c8bd  6E                 outsb
02c8be  206669             and [bp+0x69],ah
02c8c1  6C                 insb
02c8c2  6C                 insb
02c8c3  004F75             add [bx+0x75],cl
02c8c6  7420               jz 0x2c8e8
02c8c8  6F                 outsw
02c8c9  66206D65           o32 and [di+0x65],ch
02c8cd  6D                 insw
02c8ce  6F                 outsw
02c8cf  7279               jc 0x2c94a
02c8d1  20696E             and [bx+di+0x6e],ch
02c8d4  20666C             and [bp+0x6c],ah
02c8d7  6F                 outsw
02c8d8  6F                 outsw
02c8d9  64206669           and [fs:bp+0x69],ah
02c8dd  6C                 insb
02c8de  6C                 insb
02c8df  00466F             add [bp+0x6f],al
02c8e2  6E                 outsb
02c8e3  7420               jz 0x2c905
02c8e5  66696C65206E6F74   imul ebp,[si+0x65],dword 0x746f6e20
02c8ed  20666F             and [bp+0x6f],ah
02c8f0  756E               jnz 0x2c960
02c8f2  642028             and [fs:bx+si],ch
02c8f5  004E6F             add [bp+0x6f],cl
02c8f8  7420               jz 0x2c91a
02c8fa  656E               gs outsb
02c8fc  6F                 outsw
02c8fd  7567               jnz 0x2c966
02c8ff  68206D             push word 0x6d20
02c902  656D               gs insw
02c904  6F                 outsw
02c905  7279               jc 0x2c980
02c907  20746F             and [si+0x6f],dh
02c90a  206C6F             and [si+0x6f],ch
02c90d  61                 popa
02c90e  6420666F           and [fs:bp+0x6f],ah
02c912  6E                 outsb
02c913  7400               jz 0x2c915
02c915  49                 dec cx
02c916  6E                 outsb
02c917  7661               jna 0x2c97a
02c919  6C                 insb
02c91a  6964206772         imul sp,[si+0x20],word 0x7267
02c91f  61                 popa
02c920  7068               jo 0x2c98a
02c922  696373206D         imul sp,[bp+di+0x73],word 0x6d20
02c927  6F                 outsw
02c928  646520666F         and [gs:bp+0x6f],ah
02c92d  7220               jc 0x2c94f
02c92f  7365               jnc 0x2c996
02c931  6C                 insb
02c932  65637465           arpl [gs:si+0x65],si
02c936  64206472           and [fs:si+0x72],ah
02c93a  6976657200         imul si,[bp+0x65],word 0x72
02c93f  47                 inc di
02c940  7261               jc 0x2c9a3
02c942  7068               jo 0x2c9ac
02c944  6963732065         imul sp,[bp+di+0x73],word 0x6520
02c949  7272               jc 0x2c9bd
02c94b  6F                 outsw
02c94c  7200               jc 0x2c94e
02c94e  47                 inc di
02c94f  7261               jc 0x2c9b2
02c951  7068               jo 0x2c9bb
02c953  6963732049         imul sp,[bp+di+0x73],word 0x4920
02c958  2F                 das
02c959  4F                 dec di
02c95a  206572             and [di+0x72],ah
02c95d  726F               jc 0x2c9ce
02c95f  7200               jc 0x2c961
02c961  49                 dec cx
02c962  6E                 outsb
02c963  7661               jna 0x2c9c6
02c965  6C                 insb
02c966  696420666F         imul sp,[si+0x20],word 0x6f66
02c96b  6E                 outsb
02c96c  7420               jz 0x2c98e
02c96e  66696C6520280049   imul ebp,[si+0x65],dword 0x49002820
02c976  6E                 outsb
02c977  7661               jna 0x2c9da
02c979  6C                 insb
02c97a  696420666F         imul sp,[si+0x20],word 0x6f66
02c97f  6E                 outsb
02c980  7420               jz 0x2c9a2
02c982  6E                 outsb
02c983  756D               jnz 0x2c9f2
02c985  626572             bound sp,[di+0x72]
02c988  00496E             add [bx+di+0x6e],cl
02c98b  7661               jna 0x2c9ee
02c98d  6C                 insb
02c98e  6964205072         imul sp,[si+0x20],word 0x7250
02c993  696E746572         imul bp,[bp+0x74],word 0x7265
02c998  20496E             and [bx+di+0x6e],cl
02c99b  697469616C         imul si,[si+0x69],word 0x6c61
02c9a0  697A650050         imul di,[bp+si+0x65],word 0x5000
02c9a5  7269               jc 0x2ca10
02c9a7  6E                 outsb
02c9a8  7465               jz 0x2ca0f
02c9aa  7220               jc 0x2c9cc
02c9ac  4D                 dec bp
02c9ad  6F                 outsw
02c9ae  64756C             fs jnz 0xca1d
02c9b1  65204E6F           and [gs:bp+0x6f],cl
02c9b5  7420               jz 0x2c9d7
02c9b7  4C                 dec sp
02c9b8  696E6B6564         imul bp,[bp+0x6b],word 0x6465
02c9bd  00496E             add [bx+di+0x6e],cl
02c9c0  7661               jna 0x2ca23
02c9c2  6C                 insb
02c9c3  6964204669         imul sp,[si+0x20],word 0x6946
02c9c8  6C                 insb
02c9c9  65205665           and [gs:bp+0x65],dl
02c9cd  7273               jc 0x2ca42
02c9cf  696F6E204E         imul bp,[bx+0x6e],word 0x4e20
02c9d4  756D               jnz 0x2ca43
02c9d6  626572             bound sp,[di+0x72]
02c9d9  004772             add [bx+0x72],al
02c9dc  61                 popa
02c9dd  7068               jo 0x2ca47
02c9df  6963732065         imul sp,[bp+di+0x73],word 0x6520
02c9e4  7272               jc 0x2ca58
02c9e6  6F                 outsw
02c9e7  7220               jc 0x2ca09
02c9e9  2800               sub [bx+si],al
02c9eb  2900               sub [bx+si],ax
02c9ed  0D0A42             or ax,0x420a
02c9f0  47                 inc di
02c9f1  49                 dec cx
02c9f2  204572             and [di+0x72],al
02c9f5  726F               jc 0x2ca66
02c9f7  723A               jc 0x2ca33
02c9f9  204E6F             and [bp+0x6f],cl
02c9fc  7420               jz 0x2ca1e
02c9fe  696E206772         imul bp,[bp+0x20],word 0x7267
02ca03  61                 popa
02ca04  7068               jo 0x2ca6e
02ca06  696373206D         imul sp,[bp+di+0x73],word 0x6d20
02ca0b  6F                 outsw
02ca0c  64650D0A0D         gs or ax,0xd0a
02ca11  0A24               or ah,[si]
02ca13  000D               add [di],cl
02ca15  0A4247             or al,[bp+si+0x47]
02ca18  49                 dec cx
02ca19  204572             and [di+0x72],al
02ca1c  726F               jc 0x2ca8d
02ca1e  723A               jc 0x2ca5a
02ca20  204772             and [bx+0x72],al
02ca23  61                 popa
02ca24  7068               jo 0x2ca8e
02ca26  696373206E         imul sp,[bp+di+0x73],word 0x6e20
02ca2b  6F                 outsw
02ca2c  7420               jz 0x2ca4e
02ca2e  696E697469         imul bp,[bp+0x69],word 0x6974
02ca33  61                 popa
02ca34  6C                 insb
02ca35  697A656420         imul di,[bp+si+0x65],word 0x2064
02ca3a  287573             sub [di+0x73],dh
02ca3d  652027             and [gs:bx],ah
02ca40  696E697467         imul bp,[bp+0x69],word 0x6774
02ca45  7261               jc 0x2caa8
02ca47  7068               jo 0x2cab1
02ca49  27                 daa
02ca4a  290D               sub [di],cx
02ca4c  0A0D               or cl,[di]
02ca4e  0A24               or ah,[si]
02ca50  002E4247           add [0x4742],ch
02ca54  49                 dec cx
02ca55  002E4348           add [0x4843],ch
02ca59  52                 push dx
02ca5a  0000               add [bx+si],al
02ca5c  FF00               inc word [bx+si]
02ca5e  0000               add [bx+si],al
02ca60  0000               add [bx+si],al
02ca62  0000               add [bx+si],al
02ca64  00FF               add bh,bh
02ca66  0000               add [bx+si],al
02ca68  50                 push ax
02ca69  1E                 push ds
02ca6a  101F               adc [bx],bl
02ca6c  9B2422             wait and al,0x22
02ca6f  00B92321           add [bx+di+0x2123],bh
02ca73  2400               and al,0x0
02ca75  0003               add [bp+di],al
02ca77  00D4               add ah,dl
02ca79  2317               and dx,[bx]
02ca7b  03D4               add dx,sp
02ca7d  2313               and dx,[bp+di]
02ca7f  03D4               add dx,sp
02ca81  23262400           and sp,[0x24]
02ca85  00262400           add [0x24],ah
02ca89  00262400           add [0x24],ah
02ca8d  0000               add [bx+si],al
02ca8f  0000               add [bx+si],al
02ca91  0000               add [bx+si],al
02ca93  0000               add [bx+si],al
02ca95  0000               add [bx+si],al
02ca97  0000               add [bx+si],al
02ca99  0000               add [bx+si],al
02ca9b  0000               add [bx+si],al
02ca9d  0000               add [bx+si],al
02ca9f  0000               add [bx+si],al
02caa1  0000               add [bx+si],al
02caa3  0000               add [bx+si],al
02caa5  0000               add [bx+si],al
02caa7  0000               add [bx+si],al
02caa9  0000               add [bx+si],al
02caab  0000               add [bx+si],al
02caad  0000               add [bx+si],al
02caaf  0000               add [bx+si],al
02cab1  0000               add [bx+si],al
02cab3  0000               add [bx+si],al
02cab5  0000               add [bx+si],al
02cab7  0000               add [bx+si],al
02cab9  0000               add [bx+si],al
02cabb  0000               add [bx+si],al
02cabd  0000               add [bx+si],al
02cabf  0000               add [bx+si],al
02cac1  0000               add [bx+si],al
02cac3  0000               add [bx+si],al
02cac5  0000               add [bx+si],al
02cac7  0000               add [bx+si],al
02cac9  0000               add [bx+si],al
02cacb  0000               add [bx+si],al
02cacd  0000               add [bx+si],al
02cacf  0000               add [bx+si],al
02cad1  0000               add [bx+si],al
02cad3  0000               add [bx+si],al
02cad5  0000               add [bx+si],al
02cad7  0000               add [bx+si],al
02cad9  0000               add [bx+si],al
02cadb  0000               add [bx+si],al
02cadd  0000               add [bx+si],al
02cadf  0000               add [bx+si],al
02cae1  0000               add [bx+si],al
02cae3  0000               add [bx+si],al
02cae5  0000               add [bx+si],al
02cae7  0000               add [bx+si],al
02cae9  0000               add [bx+si],al
02caeb  0000               add [bx+si],al
02caed  0000               add [bx+si],al
02caef  0000               add [bx+si],al
02caf1  0000               add [bx+si],al
02caf3  0000               add [bx+si],al
02caf5  0000               add [bx+si],al
02caf7  0000               add [bx+si],al
02caf9  0000               add [bx+si],al
02cafb  0000               add [bx+si],al
02cafd  0000               add [bx+si],al
02caff  0000               add [bx+si],al
02cb01  0000               add [bx+si],al
02cb03  0000               add [bx+si],al
02cb05  0000               add [bx+si],al
02cb07  0000               add [bx+si],al
02cb09  0000               add [bx+si],al
02cb0b  0000               add [bx+si],al
02cb0d  0000               add [bx+si],al
02cb0f  0000               add [bx+si],al
02cb11  0000               add [bx+si],al
02cb13  0000               add [bx+si],al
02cb15  0000               add [bx+si],al
02cb17  0000               add [bx+si],al
02cb19  0000               add [bx+si],al
02cb1b  0000               add [bx+si],al
02cb1d  0000               add [bx+si],al
02cb1f  0000               add [bx+si],al
02cb21  0000               add [bx+si],al
02cb23  0000               add [bx+si],al
02cb25  0000               add [bx+si],al
02cb27  0000               add [bx+si],al
02cb29  0000               add [bx+si],al
02cb2b  0000               add [bx+si],al
02cb2d  0000               add [bx+si],al
02cb2f  0000               add [bx+si],al
02cb31  0000               add [bx+si],al
02cb33  0000               add [bx+si],al
02cb35  0000               add [bx+si],al
02cb37  0000               add [bx+si],al
02cb39  0000               add [bx+si],al
02cb3b  0000               add [bx+si],al
02cb3d  0000               add [bx+si],al
02cb3f  0000               add [bx+si],al
02cb41  0000               add [bx+si],al
02cb43  0000               add [bx+si],al
02cb45  0000               add [bx+si],al
02cb47  0000               add [bx+si],al
02cb49  0000               add [bx+si],al
02cb4b  0000               add [bx+si],al
02cb4d  0000               add [bx+si],al
02cb4f  0000               add [bx+si],al
02cb51  0000               add [bx+si],al
02cb53  0000               add [bx+si],al
02cb55  0000               add [bx+si],al
02cb57  0000               add [bx+si],al
02cb59  0000               add [bx+si],al
02cb5b  0000               add [bx+si],al
02cb5d  0000               add [bx+si],al
02cb5f  0000               add [bx+si],al
02cb61  0000               add [bx+si],al
02cb63  0000               add [bx+si],al
02cb65  0000               add [bx+si],al
02cb67  0000               add [bx+si],al
02cb69  0000               add [bx+si],al
02cb6b  0000               add [bx+si],al
02cb6d  0000               add [bx+si],al
02cb6f  0000               add [bx+si],al
02cb71  0000               add [bx+si],al
02cb73  0000               add [bx+si],al
02cb75  0000               add [bx+si],al
02cb77  0000               add [bx+si],al
02cb79  0000               add [bx+si],al
02cb7b  0000               add [bx+si],al
02cb7d  0000               add [bx+si],al
02cb7f  0000               add [bx+si],al
02cb81  0000               add [bx+si],al
02cb83  0000               add [bx+si],al
02cb85  0000               add [bx+si],al
02cb87  0000               add [bx+si],al
02cb89  0000               add [bx+si],al
02cb8b  0000               add [bx+si],al
02cb8d  0000               add [bx+si],al
02cb8f  0000               add [bx+si],al
02cb91  0000               add [bx+si],al
02cb93  0000               add [bx+si],al
02cb95  0000               add [bx+si],al
02cb97  0000               add [bx+si],al
02cb99  0000               add [bx+si],al
02cb9b  0000               add [bx+si],al
02cb9d  0000               add [bx+si],al
02cb9f  0000               add [bx+si],al
02cba1  0000               add [bx+si],al
02cba3  0000               add [bx+si],al
02cba5  0000               add [bx+si],al
02cba7  0000               add [bx+si],al
02cba9  0000               add [bx+si],al
02cbab  0000               add [bx+si],al
02cbad  0000               add [bx+si],al
02cbaf  0000               add [bx+si],al
02cbb1  0000               add [bx+si],al
02cbb3  0000               add [bx+si],al
02cbb5  0000               add [bx+si],al
02cbb7  0000               add [bx+si],al
02cbb9  0000               add [bx+si],al
02cbbb  0000               add [bx+si],al
02cbbd  0000               add [bx+si],al
02cbbf  0000               add [bx+si],al
02cbc1  0000               add [bx+si],al
02cbc3  0000               add [bx+si],al
02cbc5  0000               add [bx+si],al
02cbc7  0000               add [bx+si],al
02cbc9  0000               add [bx+si],al
02cbcb  0000               add [bx+si],al
02cbcd  0000               add [bx+si],al
02cbcf  0000               add [bx+si],al
02cbd1  0000               add [bx+si],al
02cbd3  0000               add [bx+si],al
02cbd5  0000               add [bx+si],al
02cbd7  0000               add [bx+si],al
02cbd9  0000               add [bx+si],al
02cbdb  0000               add [bx+si],al
02cbdd  0000               add [bx+si],al
02cbdf  0000               add [bx+si],al
02cbe1  0000               add [bx+si],al
02cbe3  0000               add [bx+si],al
02cbe5  0000               add [bx+si],al
02cbe7  0000               add [bx+si],al
02cbe9  0000               add [bx+si],al
02cbeb  0000               add [bx+si],al
02cbed  0000               add [bx+si],al
02cbef  0000               add [bx+si],al
02cbf1  0000               add [bx+si],al
02cbf3  0000               add [bx+si],al
02cbf5  0000               add [bx+si],al
02cbf7  0000               add [bx+si],al
02cbf9  0000               add [bx+si],al
02cbfb  0000               add [bx+si],al
02cbfd  0000               add [bx+si],al
02cbff  0000               add [bx+si],al
02cc01  0000               add [bx+si],al
02cc03  0000               add [bx+si],al
02cc05  0000               add [bx+si],al
02cc07  0000               add [bx+si],al
02cc09  0000               add [bx+si],al
02cc0b  0000               add [bx+si],al
02cc0d  0000               add [bx+si],al
02cc0f  0000               add [bx+si],al
02cc11  0000               add [bx+si],al
02cc13  0000               add [bx+si],al
02cc15  0000               add [bx+si],al
02cc17  0000               add [bx+si],al
02cc19  0000               add [bx+si],al
02cc1b  0000               add [bx+si],al
02cc1d  0000               add [bx+si],al
02cc1f  0000               add [bx+si],al
02cc21  0000               add [bx+si],al
02cc23  0000               add [bx+si],al
02cc25  0000               add [bx+si],al
02cc27  0000               add [bx+si],al
02cc29  0000               add [bx+si],al
02cc2b  0000               add [bx+si],al
02cc2d  0000               add [bx+si],al
02cc2f  0000               add [bx+si],al
02cc31  0000               add [bx+si],al
02cc33  0000               add [bx+si],al
02cc35  0000               add [bx+si],al
02cc37  0000               add [bx+si],al
02cc39  0000               add [bx+si],al
02cc3b  0000               add [bx+si],al
02cc3d  0000               add [bx+si],al
02cc3f  0000               add [bx+si],al
02cc41  0000               add [bx+si],al
02cc43  0000               add [bx+si],al
02cc45  0000               add [bx+si],al
02cc47  0000               add [bx+si],al
02cc49  0000               add [bx+si],al
02cc4b  0000               add [bx+si],al
02cc4d  0000               add [bx+si],al
02cc4f  0000               add [bx+si],al
02cc51  0000               add [bx+si],al
02cc53  0000               add [bx+si],al
02cc55  0000               add [bx+si],al
02cc57  0000               add [bx+si],al
02cc59  0000               add [bx+si],al
02cc5b  0000               add [bx+si],al
02cc5d  0000               add [bx+si],al
02cc5f  0000               add [bx+si],al
02cc61  0000               add [bx+si],al
02cc63  0000               add [bx+si],al
02cc65  0000               add [bx+si],al
02cc67  0000               add [bx+si],al
02cc69  0000               add [bx+si],al
02cc6b  0000               add [bx+si],al
02cc6d  0000               add [bx+si],al
02cc6f  0000               add [bx+si],al
02cc71  0000               add [bx+si],al
02cc73  0000               add [bx+si],al
02cc75  0000               add [bx+si],al
02cc77  0000               add [bx+si],al
02cc79  0000               add [bx+si],al
02cc7b  0000               add [bx+si],al
02cc7d  0000               add [bx+si],al
02cc7f  0000               add [bx+si],al
02cc81  0000               add [bx+si],al
02cc83  0000               add [bx+si],al
02cc85  0000               add [bx+si],al
02cc87  0000               add [bx+si],al
02cc89  0000               add [bx+si],al
02cc8b  0000               add [bx+si],al
02cc8d  0000               add [bx+si],al
02cc8f  0000               add [bx+si],al
02cc91  0000               add [bx+si],al
02cc93  0000               add [bx+si],al
02cc95  0000               add [bx+si],al
02cc97  0000               add [bx+si],al
02cc99  0000               add [bx+si],al
02cc9b  0000               add [bx+si],al
02cc9d  0000               add [bx+si],al
02cc9f  0000               add [bx+si],al
02cca1  0000               add [bx+si],al
02cca3  0000               add [bx+si],al
02cca5  0000               add [bx+si],al
02cca7  0000               add [bx+si],al
02cca9  0000               add [bx+si],al
02ccab  0000               add [bx+si],al
02ccad  0000               add [bx+si],al
02ccaf  0000               add [bx+si],al
02ccb1  0000               add [bx+si],al
02ccb3  0000               add [bx+si],al
02ccb5  0000               add [bx+si],al
02ccb7  0000               add [bx+si],al
02ccb9  0000               add [bx+si],al
02ccbb  0000               add [bx+si],al
02ccbd  0000               add [bx+si],al
02ccbf  0000               add [bx+si],al
02ccc1  0000               add [bx+si],al
02ccc3  0000               add [bx+si],al
02ccc5  0000               add [bx+si],al
02ccc7  0000               add [bx+si],al
02ccc9  0000               add [bx+si],al
02cccb  0000               add [bx+si],al
02cccd  0000               add [bx+si],al
02cccf  0000               add [bx+si],al
02ccd1  0000               add [bx+si],al
02ccd3  0000               add [bx+si],al
02ccd5  0000               add [bx+si],al
02ccd7  0000               add [bx+si],al
02ccd9  0000               add [bx+si],al
02ccdb  0000               add [bx+si],al
02ccdd  0000               add [bx+si],al
02ccdf  0000               add [bx+si],al
02cce1  0000               add [bx+si],al
02cce3  0000               add [bx+si],al
02cce5  0000               add [bx+si],al
02cce7  0000               add [bx+si],al
02cce9  0000               add [bx+si],al
02cceb  0000               add [bx+si],al
02cced  0000               add [bx+si],al
02ccef  0000               add [bx+si],al
02ccf1  0000               add [bx+si],al
02ccf3  0000               add [bx+si],al
02ccf5  0000               add [bx+si],al
02ccf7  0000               add [bx+si],al
02ccf9  0000               add [bx+si],al
02ccfb  0000               add [bx+si],al
02ccfd  0000               add [bx+si],al
02ccff  0000               add [bx+si],al
02cd01  0000               add [bx+si],al
02cd03  0000               add [bx+si],al
02cd05  0000               add [bx+si],al
02cd07  0000               add [bx+si],al
02cd09  0000               add [bx+si],al
02cd0b  0000               add [bx+si],al
02cd0d  0000               add [bx+si],al
02cd0f  0000               add [bx+si],al
02cd11  0000               add [bx+si],al
02cd13  0000               add [bx+si],al
02cd15  0000               add [bx+si],al
02cd17  0000               add [bx+si],al
02cd19  0000               add [bx+si],al
02cd1b  0000               add [bx+si],al
02cd1d  0000               add [bx+si],al
02cd1f  0000               add [bx+si],al
02cd21  0000               add [bx+si],al
02cd23  0000               add [bx+si],al
02cd25  0000               add [bx+si],al
02cd27  0000               add [bx+si],al
02cd29  0000               add [bx+si],al
02cd2b  0000               add [bx+si],al
02cd2d  0000               add [bx+si],al
02cd2f  0000               add [bx+si],al
02cd31  0000               add [bx+si],al
02cd33  0000               add [bx+si],al
02cd35  0000               add [bx+si],al
02cd37  0000               add [bx+si],al
02cd39  0000               add [bx+si],al
02cd3b  0000               add [bx+si],al
02cd3d  0000               add [bx+si],al
02cd3f  0000               add [bx+si],al
02cd41  0000               add [bx+si],al
02cd43  0000               add [bx+si],al
02cd45  0000               add [bx+si],al
02cd47  0000               add [bx+si],al
02cd49  0000               add [bx+si],al
02cd4b  0000               add [bx+si],al
02cd4d  0000               add [bx+si],al
02cd4f  0000               add [bx+si],al
02cd51  0000               add [bx+si],al
02cd53  0000               add [bx+si],al
02cd55  0000               add [bx+si],al
02cd57  0000               add [bx+si],al
02cd59  0000               add [bx+si],al
02cd5b  0000               add [bx+si],al
02cd5d  0000               add [bx+si],al
02cd5f  0000               add [bx+si],al
02cd61  0000               add [bx+si],al
02cd63  0000               add [bx+si],al
02cd65  0000               add [bx+si],al
02cd67  0000               add [bx+si],al
02cd69  0000               add [bx+si],al
02cd6b  0000               add [bx+si],al
02cd6d  0000               add [bx+si],al
02cd6f  0000               add [bx+si],al
02cd71  0000               add [bx+si],al
02cd73  0000               add [bx+si],al
02cd75  0000               add [bx+si],al
02cd77  0000               add [bx+si],al
02cd79  0000               add [bx+si],al
02cd7b  0000               add [bx+si],al
02cd7d  0000               add [bx+si],al
02cd7f  0000               add [bx+si],al
02cd81  0000               add [bx+si],al
02cd83  0000               add [bx+si],al
02cd85  0000               add [bx+si],al
02cd87  0000               add [bx+si],al
02cd89  0000               add [bx+si],al
02cd8b  0000               add [bx+si],al
02cd8d  0000               add [bx+si],al
02cd8f  0000               add [bx+si],al
02cd91  0000               add [bx+si],al
02cd93  0000               add [bx+si],al
02cd95  0000               add [bx+si],al
02cd97  0000               add [bx+si],al
02cd99  0000               add [bx+si],al
02cd9b  0000               add [bx+si],al
02cd9d  0000               add [bx+si],al
02cd9f  0000               add [bx+si],al
02cda1  0000               add [bx+si],al
02cda3  0000               add [bx+si],al
02cda5  0000               add [bx+si],al
02cda7  0000               add [bx+si],al
02cda9  0000               add [bx+si],al
02cdab  0000               add [bx+si],al
02cdad  0000               add [bx+si],al
02cdaf  0000               add [bx+si],al
02cdb1  0000               add [bx+si],al
02cdb3  0000               add [bx+si],al
02cdb5  0000               add [bx+si],al
02cdb7  0000               add [bx+si],al
02cdb9  0000               add [bx+si],al
02cdbb  0000               add [bx+si],al
02cdbd  0000               add [bx+si],al
02cdbf  0000               add [bx+si],al
02cdc1  0000               add [bx+si],al
02cdc3  0000               add [bx+si],al
02cdc5  0000               add [bx+si],al
02cdc7  0000               add [bx+si],al
02cdc9  0000               add [bx+si],al
02cdcb  0000               add [bx+si],al
02cdcd  0000               add [bx+si],al
02cdcf  0000               add [bx+si],al
02cdd1  0000               add [bx+si],al
02cdd3  0000               add [bx+si],al
02cdd5  0000               add [bx+si],al
02cdd7  0000               add [bx+si],al
02cdd9  0000               add [bx+si],al
02cddb  0000               add [bx+si],al
02cddd  0000               add [bx+si],al
02cddf  0000               add [bx+si],al
02cde1  0000               add [bx+si],al
02cde3  0000               add [bx+si],al
02cde5  0000               add [bx+si],al
02cde7  0000               add [bx+si],al
02cde9  0000               add [bx+si],al
02cdeb  0000               add [bx+si],al
02cded  0000               add [bx+si],al
02cdef  0000               add [bx+si],al
02cdf1  0000               add [bx+si],al
02cdf3  0000               add [bx+si],al
02cdf5  0000               add [bx+si],al
02cdf7  0000               add [bx+si],al
02cdf9  0000               add [bx+si],al
02cdfb  0000               add [bx+si],al
02cdfd  0000               add [bx+si],al
02cdff  0000               add [bx+si],al
02ce01  0000               add [bx+si],al
02ce03  0000               add [bx+si],al
02ce05  0000               add [bx+si],al
02ce07  0000               add [bx+si],al
02ce09  0000               add [bx+si],al
02ce0b  0000               add [bx+si],al
02ce0d  0000               add [bx+si],al
02ce0f  0000               add [bx+si],al
02ce11  0000               add [bx+si],al
02ce13  0000               add [bx+si],al
02ce15  0000               add [bx+si],al
02ce17  0000               add [bx+si],al
02ce19  0000               add [bx+si],al
02ce1b  0000               add [bx+si],al
02ce1d  0000               add [bx+si],al
02ce1f  0000               add [bx+si],al
02ce21  0000               add [bx+si],al
02ce23  0000               add [bx+si],al
02ce25  0000               add [bx+si],al
02ce27  0000               add [bx+si],al
02ce29  0000               add [bx+si],al
02ce2b  0000               add [bx+si],al
02ce2d  0000               add [bx+si],al
02ce2f  0000               add [bx+si],al
02ce31  0000               add [bx+si],al
02ce33  0000               add [bx+si],al
02ce35  0000               add [bx+si],al
02ce37  0000               add [bx+si],al
02ce39  0000               add [bx+si],al
02ce3b  0000               add [bx+si],al
02ce3d  0000               add [bx+si],al
02ce3f  0000               add [bx+si],al
02ce41  0000               add [bx+si],al
02ce43  0000               add [bx+si],al
02ce45  0000               add [bx+si],al
02ce47  0000               add [bx+si],al
02ce49  0000               add [bx+si],al
02ce4b  0000               add [bx+si],al
02ce4d  0000               add [bx+si],al
02ce4f  0000               add [bx+si],al
02ce51  0000               add [bx+si],al
02ce53  0000               add [bx+si],al
02ce55  0000               add [bx+si],al
02ce57  0000               add [bx+si],al
02ce59  0000               add [bx+si],al
02ce5b  0000               add [bx+si],al
02ce5d  0000               add [bx+si],al
02ce5f  0000               add [bx+si],al
02ce61  0000               add [bx+si],al
02ce63  0000               add [bx+si],al
02ce65  0000               add [bx+si],al
02ce67  0000               add [bx+si],al
02ce69  0000               add [bx+si],al
02ce6b  0000               add [bx+si],al
02ce6d  0000               add [bx+si],al
02ce6f  0000               add [bx+si],al
02ce71  0000               add [bx+si],al
02ce73  0000               add [bx+si],al
02ce75  0000               add [bx+si],al
02ce77  0000               add [bx+si],al
02ce79  0000               add [bx+si],al
02ce7b  0000               add [bx+si],al
02ce7d  0000               add [bx+si],al
02ce7f  0000               add [bx+si],al
02ce81  0000               add [bx+si],al
02ce83  0000               add [bx+si],al
02ce85  0000               add [bx+si],al
02ce87  0000               add [bx+si],al
02ce89  0000               add [bx+si],al
02ce8b  0000               add [bx+si],al
02ce8d  0000               add [bx+si],al
02ce8f  0000               add [bx+si],al
02ce91  0000               add [bx+si],al
02ce93  0000               add [bx+si],al
02ce95  0000               add [bx+si],al
02ce97  0000               add [bx+si],al
02ce99  0000               add [bx+si],al
02ce9b  0000               add [bx+si],al
02ce9d  0000               add [bx+si],al
02ce9f  0000               add [bx+si],al
02cea1  0000               add [bx+si],al
02cea3  0000               add [bx+si],al
02cea5  0000               add [bx+si],al
02cea7  0000               add [bx+si],al
02cea9  0000               add [bx+si],al
02ceab  0000               add [bx+si],al
02cead  0000               add [bx+si],al
02ceaf  0000               add [bx+si],al
02ceb1  0000               add [bx+si],al
02ceb3  0000               add [bx+si],al
02ceb5  0000               add [bx+si],al
02ceb7  0000               add [bx+si],al
02ceb9  0000               add [bx+si],al
02cebb  0000               add [bx+si],al
02cebd  0000               add [bx+si],al
02cebf  0000               add [bx+si],al
02cec1  0000               add [bx+si],al
02cec3  0000               add [bx+si],al
02cec5  0000               add [bx+si],al
02cec7  0000               add [bx+si],al
02cec9  0000               add [bx+si],al
02cecb  0000               add [bx+si],al
02cecd  0000               add [bx+si],al
02cecf  0000               add [bx+si],al
02ced1  0000               add [bx+si],al
02ced3  0000               add [bx+si],al
02ced5  0000               add [bx+si],al
02ced7  0000               add [bx+si],al
02ced9  0000               add [bx+si],al
02cedb  0000               add [bx+si],al
02cedd  0000               add [bx+si],al
02cedf  0000               add [bx+si],al
02cee1  0000               add [bx+si],al
02cee3  0000               add [bx+si],al
02cee5  0000               add [bx+si],al
02cee7  0000               add [bx+si],al
02cee9  0000               add [bx+si],al
02ceeb  0000               add [bx+si],al
02ceed  0000               add [bx+si],al
02ceef  0000               add [bx+si],al
02cef1  0000               add [bx+si],al
02cef3  0000               add [bx+si],al
02cef5  0000               add [bx+si],al
02cef7  0000               add [bx+si],al
02cef9  0000               add [bx+si],al
02cefb  0000               add [bx+si],al
02cefd  0000               add [bx+si],al
02ceff  0000               add [bx+si],al
02cf01  0000               add [bx+si],al
02cf03  0000               add [bx+si],al
02cf05  0000               add [bx+si],al
02cf07  0000               add [bx+si],al
02cf09  0000               add [bx+si],al
02cf0b  0000               add [bx+si],al
02cf0d  0000               add [bx+si],al
02cf0f  0000               add [bx+si],al
02cf11  0000               add [bx+si],al
02cf13  0000               add [bx+si],al
02cf15  0000               add [bx+si],al
02cf17  0000               add [bx+si],al
02cf19  0000               add [bx+si],al
02cf1b  0000               add [bx+si],al
02cf1d  0000               add [bx+si],al
02cf1f  0000               add [bx+si],al
02cf21  0000               add [bx+si],al
02cf23  0000               add [bx+si],al
02cf25  0000               add [bx+si],al
02cf27  0000               add [bx+si],al
02cf29  0000               add [bx+si],al
02cf2b  0000               add [bx+si],al
02cf2d  0000               add [bx+si],al
02cf2f  0000               add [bx+si],al
02cf31  0000               add [bx+si],al
02cf33  0000               add [bx+si],al
02cf35  0000               add [bx+si],al
02cf37  0000               add [bx+si],al
02cf39  0000               add [bx+si],al
02cf3b  0000               add [bx+si],al
02cf3d  0000               add [bx+si],al
02cf3f  0000               add [bx+si],al
02cf41  0000               add [bx+si],al
02cf43  0000               add [bx+si],al
02cf45  0000               add [bx+si],al
02cf47  0000               add [bx+si],al
02cf49  0000               add [bx+si],al
02cf4b  0000               add [bx+si],al
02cf4d  0000               add [bx+si],al
02cf4f  0000               add [bx+si],al
02cf51  0000               add [bx+si],al
02cf53  0000               add [bx+si],al
02cf55  0000               add [bx+si],al
02cf57  0000               add [bx+si],al
02cf59  0000               add [bx+si],al
02cf5b  0000               add [bx+si],al
02cf5d  0000               add [bx+si],al
02cf5f  0000               add [bx+si],al
02cf61  0000               add [bx+si],al
02cf63  0000               add [bx+si],al
02cf65  0000               add [bx+si],al
02cf67  0000               add [bx+si],al
02cf69  0000               add [bx+si],al
02cf6b  0000               add [bx+si],al
02cf6d  0000               add [bx+si],al
02cf6f  0000               add [bx+si],al
02cf71  0000               add [bx+si],al
02cf73  0000               add [bx+si],al
02cf75  0000               add [bx+si],al
02cf77  0000               add [bx+si],al
02cf79  0000               add [bx+si],al
02cf7b  0000               add [bx+si],al
02cf7d  0000               add [bx+si],al
02cf7f  0000               add [bx+si],al
02cf81  0000               add [bx+si],al
02cf83  0000               add [bx+si],al
02cf85  0000               add [bx+si],al
02cf87  0000               add [bx+si],al
02cf89  0000               add [bx+si],al
02cf8b  0000               add [bx+si],al
02cf8d  0000               add [bx+si],al
02cf8f  0000               add [bx+si],al
02cf91  0000               add [bx+si],al
02cf93  0000               add [bx+si],al
02cf95  0000               add [bx+si],al
02cf97  0000               add [bx+si],al
02cf99  0000               add [bx+si],al
02cf9b  0000               add [bx+si],al
02cf9d  0000               add [bx+si],al
02cf9f  0000               add [bx+si],al
02cfa1  0000               add [bx+si],al
02cfa3  0000               add [bx+si],al
02cfa5  0000               add [bx+si],al
02cfa7  0000               add [bx+si],al
02cfa9  0000               add [bx+si],al
02cfab  0000               add [bx+si],al
02cfad  0000               add [bx+si],al
02cfaf  0000               add [bx+si],al
02cfb1  0000               add [bx+si],al
02cfb3  0000               add [bx+si],al
02cfb5  0000               add [bx+si],al
02cfb7  0000               add [bx+si],al
02cfb9  0000               add [bx+si],al
02cfbb  0000               add [bx+si],al
02cfbd  0000               add [bx+si],al
02cfbf  0000               add [bx+si],al
02cfc1  0000               add [bx+si],al
02cfc3  0000               add [bx+si],al
02cfc5  0000               add [bx+si],al
02cfc7  0000               add [bx+si],al
02cfc9  0000               add [bx+si],al
02cfcb  0000               add [bx+si],al
02cfcd  0000               add [bx+si],al
02cfcf  0000               add [bx+si],al
02cfd1  0000               add [bx+si],al
02cfd3  0000               add [bx+si],al
02cfd5  0000               add [bx+si],al
02cfd7  0000               add [bx+si],al
02cfd9  0000               add [bx+si],al
02cfdb  0000               add [bx+si],al
02cfdd  0000               add [bx+si],al
02cfdf  0000               add [bx+si],al
02cfe1  0000               add [bx+si],al
02cfe3  0000               add [bx+si],al
02cfe5  0000               add [bx+si],al
02cfe7  0000               add [bx+si],al
02cfe9  0000               add [bx+si],al
02cfeb  0000               add [bx+si],al
02cfed  0000               add [bx+si],al
02cfef  0000               add [bx+si],al
02cff1  0000               add [bx+si],al
02cff3  0000               add [bx+si],al
02cff5  0000               add [bx+si],al
02cff7  0000               add [bx+si],al
02cff9  0000               add [bx+si],al
02cffb  0000               add [bx+si],al
02cffd  0000               add [bx+si],al
02cfff  0000               add [bx+si],al
02d001  0000               add [bx+si],al
02d003  0000               add [bx+si],al
02d005  0000               add [bx+si],al
02d007  0000               add [bx+si],al
02d009  0000               add [bx+si],al
02d00b  0000               add [bx+si],al
02d00d  0000               add [bx+si],al
02d00f  0000               add [bx+si],al
02d011  0000               add [bx+si],al
02d013  0000               add [bx+si],al
02d015  0000               add [bx+si],al
02d017  0000               add [bx+si],al
02d019  0000               add [bx+si],al
02d01b  0000               add [bx+si],al
02d01d  0000               add [bx+si],al
02d01f  0000               add [bx+si],al
02d021  0000               add [bx+si],al
02d023  0000               add [bx+si],al
02d025  0000               add [bx+si],al
02d027  0000               add [bx+si],al
02d029  0000               add [bx+si],al
02d02b  0000               add [bx+si],al
02d02d  0000               add [bx+si],al
02d02f  0000               add [bx+si],al
02d031  0000               add [bx+si],al
02d033  0000               add [bx+si],al
02d035  0000               add [bx+si],al
02d037  0000               add [bx+si],al
02d039  0000               add [bx+si],al
02d03b  0000               add [bx+si],al
02d03d  0000               add [bx+si],al
02d03f  0000               add [bx+si],al
02d041  0000               add [bx+si],al
02d043  0000               add [bx+si],al
02d045  0000               add [bx+si],al
02d047  0000               add [bx+si],al
02d049  0000               add [bx+si],al
02d04b  0000               add [bx+si],al
02d04d  0000               add [bx+si],al
02d04f  0000               add [bx+si],al
02d051  0000               add [bx+si],al
02d053  0000               add [bx+si],al
02d055  0000               add [bx+si],al
02d057  0000               add [bx+si],al
02d059  0000               add [bx+si],al
02d05b  0000               add [bx+si],al
02d05d  0000               add [bx+si],al
02d05f  0000               add [bx+si],al
02d061  0000               add [bx+si],al
02d063  0000               add [bx+si],al
02d065  0000               add [bx+si],al
02d067  0000               add [bx+si],al
02d069  0000               add [bx+si],al
02d06b  0000               add [bx+si],al
02d06d  0000               add [bx+si],al
02d06f  0000               add [bx+si],al
02d071  0000               add [bx+si],al
02d073  0000               add [bx+si],al
02d075  0000               add [bx+si],al
02d077  0000               add [bx+si],al
02d079  0000               add [bx+si],al
02d07b  0000               add [bx+si],al
02d07d  0000               add [bx+si],al
02d07f  0000               add [bx+si],al
02d081  0000               add [bx+si],al
02d083  0000               add [bx+si],al
02d085  0000               add [bx+si],al
02d087  0000               add [bx+si],al
02d089  0000               add [bx+si],al
02d08b  0000               add [bx+si],al
02d08d  0000               add [bx+si],al
02d08f  0000               add [bx+si],al
02d091  0000               add [bx+si],al
02d093  0000               add [bx+si],al
02d095  0000               add [bx+si],al
02d097  0000               add [bx+si],al
02d099  0000               add [bx+si],al
02d09b  0000               add [bx+si],al
02d09d  0000               add [bx+si],al
02d09f  0000               add [bx+si],al
02d0a1  0000               add [bx+si],al
02d0a3  0000               add [bx+si],al
02d0a5  0000               add [bx+si],al
02d0a7  0000               add [bx+si],al
02d0a9  0000               add [bx+si],al
02d0ab  0000               add [bx+si],al
02d0ad  0000               add [bx+si],al
02d0af  0000               add [bx+si],al
02d0b1  0000               add [bx+si],al
02d0b3  0000               add [bx+si],al
02d0b5  0000               add [bx+si],al
02d0b7  0000               add [bx+si],al
02d0b9  0000               add [bx+si],al
02d0bb  0000               add [bx+si],al
02d0bd  0000               add [bx+si],al
02d0bf  0000               add [bx+si],al
02d0c1  0000               add [bx+si],al
02d0c3  0000               add [bx+si],al
02d0c5  0000               add [bx+si],al
02d0c7  0000               add [bx+si],al
02d0c9  0000               add [bx+si],al
02d0cb  0000               add [bx+si],al
02d0cd  0000               add [bx+si],al
02d0cf  0000               add [bx+si],al
02d0d1  0000               add [bx+si],al
02d0d3  0000               add [bx+si],al
02d0d5  0000               add [bx+si],al
02d0d7  0000               add [bx+si],al
02d0d9  0000               add [bx+si],al
02d0db  0000               add [bx+si],al
02d0dd  0000               add [bx+si],al
02d0df  0000               add [bx+si],al
02d0e1  0000               add [bx+si],al
02d0e3  0000               add [bx+si],al
02d0e5  0000               add [bx+si],al
02d0e7  0000               add [bx+si],al
02d0e9  0000               add [bx+si],al
02d0eb  0000               add [bx+si],al
02d0ed  0000               add [bx+si],al
02d0ef  0000               add [bx+si],al
02d0f1  0000               add [bx+si],al
02d0f3  0000               add [bx+si],al
02d0f5  0000               add [bx+si],al
02d0f7  0000               add [bx+si],al
02d0f9  0000               add [bx+si],al
02d0fb  0000               add [bx+si],al
02d0fd  0000               add [bx+si],al
02d0ff  0000               add [bx+si],al
02d101  0000               add [bx+si],al
02d103  0000               add [bx+si],al
02d105  0000               add [bx+si],al
02d107  0000               add [bx+si],al
02d109  0000               add [bx+si],al
02d10b  0000               add [bx+si],al
02d10d  0000               add [bx+si],al
02d10f  0000               add [bx+si],al
02d111  0000               add [bx+si],al
02d113  0000               add [bx+si],al
02d115  0000               add [bx+si],al
02d117  0000               add [bx+si],al
02d119  0000               add [bx+si],al
02d11b  0000               add [bx+si],al
02d11d  0000               add [bx+si],al
02d11f  0000               add [bx+si],al
02d121  0000               add [bx+si],al
02d123  0000               add [bx+si],al
02d125  0000               add [bx+si],al
02d127  0000               add [bx+si],al
02d129  0000               add [bx+si],al
02d12b  0000               add [bx+si],al
02d12d  0000               add [bx+si],al
02d12f  0000               add [bx+si],al
02d131  0000               add [bx+si],al
02d133  0000               add [bx+si],al
02d135  0000               add [bx+si],al
02d137  0000               add [bx+si],al
02d139  0000               add [bx+si],al
02d13b  0000               add [bx+si],al
02d13d  0000               add [bx+si],al
02d13f  0000               add [bx+si],al
02d141  0000               add [bx+si],al
02d143  0000               add [bx+si],al
02d145  0000               add [bx+si],al
02d147  0000               add [bx+si],al
02d149  0000               add [bx+si],al
02d14b  0000               add [bx+si],al
02d14d  0000               add [bx+si],al
02d14f  0000               add [bx+si],al
02d151  0000               add [bx+si],al
02d153  0000               add [bx+si],al
02d155  0000               add [bx+si],al
02d157  0000               add [bx+si],al
02d159  0000               add [bx+si],al
02d15b  0000               add [bx+si],al
02d15d  0000               add [bx+si],al
02d15f  0000               add [bx+si],al
02d161  0000               add [bx+si],al
02d163  0000               add [bx+si],al
02d165  0000               add [bx+si],al
02d167  0000               add [bx+si],al
02d169  0000               add [bx+si],al
02d16b  0000               add [bx+si],al
02d16d  0000               add [bx+si],al
02d16f  0000               add [bx+si],al
02d171  0000               add [bx+si],al
02d173  0000               add [bx+si],al
02d175  0000               add [bx+si],al
02d177  0000               add [bx+si],al
02d179  0000               add [bx+si],al
02d17b  0000               add [bx+si],al
02d17d  0000               add [bx+si],al
02d17f  0000               add [bx+si],al
02d181  0000               add [bx+si],al
02d183  0000               add [bx+si],al
02d185  0000               add [bx+si],al
02d187  0000               add [bx+si],al
02d189  0000               add [bx+si],al
02d18b  0000               add [bx+si],al
02d18d  0000               add [bx+si],al
02d18f  0000               add [bx+si],al
02d191  0000               add [bx+si],al
02d193  0000               add [bx+si],al
02d195  0000               add [bx+si],al
02d197  0000               add [bx+si],al
02d199  0000               add [bx+si],al
02d19b  0000               add [bx+si],al
02d19d  0000               add [bx+si],al
02d19f  0000               add [bx+si],al
02d1a1  0000               add [bx+si],al
02d1a3  0000               add [bx+si],al
02d1a5  0000               add [bx+si],al
02d1a7  0000               add [bx+si],al
02d1a9  0000               add [bx+si],al
02d1ab  0000               add [bx+si],al
02d1ad  0000               add [bx+si],al
02d1af  0000               add [bx+si],al
02d1b1  0000               add [bx+si],al
02d1b3  0000               add [bx+si],al
02d1b5  0000               add [bx+si],al
02d1b7  0000               add [bx+si],al
02d1b9  0000               add [bx+si],al
02d1bb  0000               add [bx+si],al
02d1bd  0000               add [bx+si],al
02d1bf  0000               add [bx+si],al
02d1c1  0000               add [bx+si],al
02d1c3  0000               add [bx+si],al
02d1c5  0000               add [bx+si],al
02d1c7  0000               add [bx+si],al
02d1c9  0000               add [bx+si],al
02d1cb  0000               add [bx+si],al
02d1cd  0000               add [bx+si],al
02d1cf  0000               add [bx+si],al
02d1d1  0000               add [bx+si],al
02d1d3  0000               add [bx+si],al
02d1d5  0000               add [bx+si],al
02d1d7  0000               add [bx+si],al
02d1d9  0000               add [bx+si],al
02d1db  0000               add [bx+si],al
02d1dd  0000               add [bx+si],al
02d1df  0000               add [bx+si],al
02d1e1  0000               add [bx+si],al
02d1e3  0000               add [bx+si],al
02d1e5  0000               add [bx+si],al
02d1e7  0000               add [bx+si],al
02d1e9  0000               add [bx+si],al
02d1eb  0000               add [bx+si],al
02d1ed  0000               add [bx+si],al
02d1ef  0000               add [bx+si],al
02d1f1  0000               add [bx+si],al
02d1f3  0000               add [bx+si],al
02d1f5  0000               add [bx+si],al
02d1f7  0000               add [bx+si],al
02d1f9  0000               add [bx+si],al
02d1fb  0000               add [bx+si],al
02d1fd  0000               add [bx+si],al
02d1ff  0000               add [bx+si],al
02d201  0000               add [bx+si],al
02d203  0000               add [bx+si],al
02d205  0000               add [bx+si],al
02d207  0000               add [bx+si],al
02d209  0000               add [bx+si],al
02d20b  0000               add [bx+si],al
02d20d  0000               add [bx+si],al
02d20f  0000               add [bx+si],al
02d211  0000               add [bx+si],al
02d213  0000               add [bx+si],al
02d215  0000               add [bx+si],al
02d217  0000               add [bx+si],al
02d219  0000               add [bx+si],al
02d21b  0000               add [bx+si],al
02d21d  0000               add [bx+si],al
02d21f  0000               add [bx+si],al
02d221  0000               add [bx+si],al
02d223  0000               add [bx+si],al
02d225  0000               add [bx+si],al
02d227  0000               add [bx+si],al
02d229  0000               add [bx+si],al
02d22b  0000               add [bx+si],al
02d22d  0000               add [bx+si],al
02d22f  0000               add [bx+si],al
02d231  0000               add [bx+si],al
02d233  0000               add [bx+si],al
02d235  0000               add [bx+si],al
02d237  0000               add [bx+si],al
02d239  0000               add [bx+si],al
02d23b  0000               add [bx+si],al
02d23d  0000               add [bx+si],al
02d23f  0000               add [bx+si],al
02d241  0000               add [bx+si],al
02d243  0000               add [bx+si],al
02d245  0000               add [bx+si],al
02d247  0000               add [bx+si],al
02d249  0000               add [bx+si],al
02d24b  0000               add [bx+si],al
02d24d  0000               add [bx+si],al
02d24f  0000               add [bx+si],al
02d251  0000               add [bx+si],al
02d253  0000               add [bx+si],al
02d255  0000               add [bx+si],al
02d257  0000               add [bx+si],al
02d259  0000               add [bx+si],al
02d25b  0000               add [bx+si],al
02d25d  0000               add [bx+si],al
02d25f  0000               add [bx+si],al
02d261  0000               add [bx+si],al
02d263  0000               add [bx+si],al
02d265  0000               add [bx+si],al
02d267  0000               add [bx+si],al
02d269  0000               add [bx+si],al
02d26b  0000               add [bx+si],al
02d26d  0000               add [bx+si],al
02d26f  0000               add [bx+si],al
02d271  0000               add [bx+si],al
02d273  0000               add [bx+si],al
02d275  0000               add [bx+si],al
02d277  0000               add [bx+si],al
02d279  0000               add [bx+si],al
02d27b  0000               add [bx+si],al
02d27d  0000               add [bx+si],al
02d27f  0000               add [bx+si],al
02d281  0000               add [bx+si],al
02d283  0000               add [bx+si],al
02d285  0000               add [bx+si],al
02d287  0000               add [bx+si],al
02d289  0000               add [bx+si],al
02d28b  0000               add [bx+si],al
02d28d  0000               add [bx+si],al
02d28f  0000               add [bx+si],al
02d291  0000               add [bx+si],al
02d293  0000               add [bx+si],al
02d295  0000               add [bx+si],al
02d297  0000               add [bx+si],al
02d299  0000               add [bx+si],al
02d29b  0000               add [bx+si],al
02d29d  0000               add [bx+si],al
02d29f  0000               add [bx+si],al
02d2a1  0000               add [bx+si],al
02d2a3  0000               add [bx+si],al
02d2a5  0000               add [bx+si],al
02d2a7  0000               add [bx+si],al
02d2a9  0000               add [bx+si],al
02d2ab  0000               add [bx+si],al
02d2ad  0000               add [bx+si],al
02d2af  0000               add [bx+si],al
02d2b1  0000               add [bx+si],al
02d2b3  0000               add [bx+si],al
02d2b5  0000               add [bx+si],al
02d2b7  0000               add [bx+si],al
02d2b9  0000               add [bx+si],al
02d2bb  0000               add [bx+si],al
02d2bd  0000               add [bx+si],al
02d2bf  0000               add [bx+si],al
02d2c1  0000               add [bx+si],al
02d2c3  0000               add [bx+si],al
02d2c5  0000               add [bx+si],al
02d2c7  0000               add [bx+si],al
02d2c9  0000               add [bx+si],al
02d2cb  0000               add [bx+si],al
02d2cd  0000               add [bx+si],al
02d2cf  0000               add [bx+si],al
02d2d1  0000               add [bx+si],al
02d2d3  0000               add [bx+si],al
02d2d5  0000               add [bx+si],al
02d2d7  0000               add [bx+si],al
02d2d9  0000               add [bx+si],al
02d2db  0000               add [bx+si],al
02d2dd  0000               add [bx+si],al
02d2df  0000               add [bx+si],al
02d2e1  0000               add [bx+si],al
02d2e3  0000               add [bx+si],al
02d2e5  0000               add [bx+si],al
02d2e7  0000               add [bx+si],al
02d2e9  0000               add [bx+si],al
02d2eb  0000               add [bx+si],al
02d2ed  0000               add [bx+si],al
02d2ef  0000               add [bx+si],al
02d2f1  0000               add [bx+si],al
02d2f3  0000               add [bx+si],al
02d2f5  0000               add [bx+si],al
02d2f7  0000               add [bx+si],al
02d2f9  0000               add [bx+si],al
02d2fb  0000               add [bx+si],al
02d2fd  0000               add [bx+si],al
02d2ff  0000               add [bx+si],al
02d301  0000               add [bx+si],al
02d303  0000               add [bx+si],al
02d305  0000               add [bx+si],al
02d307  0000               add [bx+si],al
02d309  0000               add [bx+si],al
02d30b  0000               add [bx+si],al
02d30d  0000               add [bx+si],al
02d30f  0000               add [bx+si],al
02d311  0000               add [bx+si],al
02d313  0000               add [bx+si],al
02d315  0000               add [bx+si],al
02d317  0000               add [bx+si],al
02d319  0000               add [bx+si],al
02d31b  0000               add [bx+si],al
02d31d  0000               add [bx+si],al
02d31f  0000               add [bx+si],al
02d321  0000               add [bx+si],al
02d323  0000               add [bx+si],al
02d325  0000               add [bx+si],al
02d327  0000               add [bx+si],al
02d329  0000               add [bx+si],al
02d32b  0000               add [bx+si],al
02d32d  0000               add [bx+si],al
02d32f  0000               add [bx+si],al
02d331  0000               add [bx+si],al
02d333  0000               add [bx+si],al
02d335  0000               add [bx+si],al
02d337  0000               add [bx+si],al
02d339  0000               add [bx+si],al
02d33b  0000               add [bx+si],al
02d33d  0000               add [bx+si],al
02d33f  0000               add [bx+si],al
02d341  0000               add [bx+si],al
02d343  0000               add [bx+si],al
02d345  0000               add [bx+si],al
02d347  0000               add [bx+si],al
02d349  0000               add [bx+si],al
02d34b  0000               add [bx+si],al
02d34d  0000               add [bx+si],al
02d34f  0000               add [bx+si],al
02d351  0000               add [bx+si],al
02d353  0000               add [bx+si],al
02d355  0000               add [bx+si],al
02d357  0000               add [bx+si],al
02d359  0000               add [bx+si],al
02d35b  0000               add [bx+si],al
02d35d  0000               add [bx+si],al
02d35f  0000               add [bx+si],al
02d361  0000               add [bx+si],al
02d363  0000               add [bx+si],al
02d365  0000               add [bx+si],al
02d367  0000               add [bx+si],al
02d369  0000               add [bx+si],al
02d36b  0000               add [bx+si],al
02d36d  0000               add [bx+si],al
02d36f  0000               add [bx+si],al
02d371  0000               add [bx+si],al
02d373  0000               add [bx+si],al
02d375  0000               add [bx+si],al
02d377  0000               add [bx+si],al
02d379  0000               add [bx+si],al
02d37b  0000               add [bx+si],al
02d37d  0000               add [bx+si],al
02d37f  0000               add [bx+si],al
02d381  0000               add [bx+si],al
02d383  0000               add [bx+si],al
02d385  0000               add [bx+si],al
02d387  0000               add [bx+si],al
02d389  0000               add [bx+si],al
02d38b  0000               add [bx+si],al
02d38d  0000               add [bx+si],al
02d38f  0000               add [bx+si],al
02d391  0000               add [bx+si],al
02d393  0000               add [bx+si],al
02d395  0000               add [bx+si],al
02d397  0000               add [bx+si],al
02d399  0000               add [bx+si],al
02d39b  0000               add [bx+si],al
02d39d  0000               add [bx+si],al
02d39f  0000               add [bx+si],al
02d3a1  0000               add [bx+si],al
02d3a3  0000               add [bx+si],al
02d3a5  0000               add [bx+si],al
02d3a7  0000               add [bx+si],al
02d3a9  0000               add [bx+si],al
02d3ab  0000               add [bx+si],al
02d3ad  0000               add [bx+si],al
02d3af  0000               add [bx+si],al
02d3b1  0000               add [bx+si],al
02d3b3  0000               add [bx+si],al
02d3b5  0000               add [bx+si],al
02d3b7  0000               add [bx+si],al
02d3b9  0000               add [bx+si],al
02d3bb  0000               add [bx+si],al
02d3bd  0000               add [bx+si],al
02d3bf  0000               add [bx+si],al
02d3c1  0000               add [bx+si],al
02d3c3  0000               add [bx+si],al
02d3c5  0000               add [bx+si],al
02d3c7  0000               add [bx+si],al
02d3c9  0000               add [bx+si],al
02d3cb  0000               add [bx+si],al
02d3cd  0000               add [bx+si],al
02d3cf  0000               add [bx+si],al
02d3d1  0000               add [bx+si],al
02d3d3  0000               add [bx+si],al
02d3d5  0000               add [bx+si],al
02d3d7  0000               add [bx+si],al
02d3d9  0000               add [bx+si],al
02d3db  0000               add [bx+si],al
02d3dd  0000               add [bx+si],al
02d3df  0000               add [bx+si],al
02d3e1  0000               add [bx+si],al
02d3e3  0000               add [bx+si],al
02d3e5  0000               add [bx+si],al
02d3e7  0000               add [bx+si],al
02d3e9  0000               add [bx+si],al
02d3eb  0000               add [bx+si],al
02d3ed  0000               add [bx+si],al
02d3ef  0000               add [bx+si],al
02d3f1  0000               add [bx+si],al
02d3f3  0000               add [bx+si],al
02d3f5  0000               add [bx+si],al
02d3f7  0000               add [bx+si],al
02d3f9  0000               add [bx+si],al
02d3fb  0000               add [bx+si],al
02d3fd  0000               add [bx+si],al
02d3ff  0000               add [bx+si],al
02d401  0000               add [bx+si],al
02d403  0000               add [bx+si],al
02d405  0000               add [bx+si],al
02d407  0000               add [bx+si],al
02d409  0000               add [bx+si],al
02d40b  0000               add [bx+si],al
02d40d  0000               add [bx+si],al
02d40f  0000               add [bx+si],al
02d411  0000               add [bx+si],al
02d413  0000               add [bx+si],al
02d415  0000               add [bx+si],al
02d417  0000               add [bx+si],al
02d419  0000               add [bx+si],al
02d41b  0000               add [bx+si],al
02d41d  0000               add [bx+si],al
02d41f  0000               add [bx+si],al
02d421  0000               add [bx+si],al
02d423  0000               add [bx+si],al
02d425  0000               add [bx+si],al
02d427  0000               add [bx+si],al
02d429  0000               add [bx+si],al
02d42b  0000               add [bx+si],al
02d42d  0000               add [bx+si],al
02d42f  0000               add [bx+si],al
02d431  0000               add [bx+si],al
02d433  0000               add [bx+si],al
02d435  0000               add [bx+si],al
02d437  0000               add [bx+si],al
02d439  0000               add [bx+si],al
02d43b  0000               add [bx+si],al
02d43d  0000               add [bx+si],al
02d43f  0000               add [bx+si],al
02d441  0000               add [bx+si],al
02d443  0000               add [bx+si],al
02d445  0000               add [bx+si],al
02d447  0000               add [bx+si],al
02d449  0000               add [bx+si],al
02d44b  0000               add [bx+si],al
02d44d  0000               add [bx+si],al
02d44f  0000               add [bx+si],al
02d451  0000               add [bx+si],al
02d453  0000               add [bx+si],al
02d455  0000               add [bx+si],al
02d457  0000               add [bx+si],al
02d459  0000               add [bx+si],al
02d45b  0000               add [bx+si],al
02d45d  0000               add [bx+si],al
02d45f  0000               add [bx+si],al
02d461  0000               add [bx+si],al
02d463  0000               add [bx+si],al
02d465  0000               add [bx+si],al
02d467  0000               add [bx+si],al
02d469  0000               add [bx+si],al
02d46b  0000               add [bx+si],al
02d46d  0000               add [bx+si],al
02d46f  0000               add [bx+si],al
02d471  0000               add [bx+si],al
02d473  0000               add [bx+si],al
02d475  0000               add [bx+si],al
02d477  0000               add [bx+si],al
02d479  0000               add [bx+si],al
02d47b  0000               add [bx+si],al
02d47d  0000               add [bx+si],al
02d47f  0000               add [bx+si],al
02d481  0000               add [bx+si],al
02d483  0000               add [bx+si],al
02d485  0000               add [bx+si],al
02d487  0000               add [bx+si],al
02d489  0000               add [bx+si],al
02d48b  0000               add [bx+si],al
02d48d  0000               add [bx+si],al
02d48f  0000               add [bx+si],al
02d491  0000               add [bx+si],al
02d493  0000               add [bx+si],al
02d495  0000               add [bx+si],al
02d497  0000               add [bx+si],al
02d499  0000               add [bx+si],al
02d49b  0000               add [bx+si],al
02d49d  0000               add [bx+si],al
02d49f  0000               add [bx+si],al
02d4a1  0000               add [bx+si],al
02d4a3  0000               add [bx+si],al
02d4a5  0000               add [bx+si],al
02d4a7  0000               add [bx+si],al
02d4a9  0000               add [bx+si],al
02d4ab  0000               add [bx+si],al
02d4ad  0000               add [bx+si],al
02d4af  0000               add [bx+si],al
02d4b1  0000               add [bx+si],al
02d4b3  0000               add [bx+si],al
02d4b5  0000               add [bx+si],al
02d4b7  0000               add [bx+si],al
02d4b9  0000               add [bx+si],al
02d4bb  0000               add [bx+si],al
02d4bd  0000               add [bx+si],al
02d4bf  0000               add [bx+si],al
02d4c1  0000               add [bx+si],al
02d4c3  0000               add [bx+si],al
02d4c5  0000               add [bx+si],al
02d4c7  0000               add [bx+si],al
02d4c9  0000               add [bx+si],al
02d4cb  0000               add [bx+si],al
02d4cd  0000               add [bx+si],al
02d4cf  0000               add [bx+si],al
02d4d1  0000               add [bx+si],al
02d4d3  0000               add [bx+si],al
02d4d5  0000               add [bx+si],al
02d4d7  0000               add [bx+si],al
02d4d9  0000               add [bx+si],al
02d4db  0000               add [bx+si],al
02d4dd  0000               add [bx+si],al
02d4df  0000               add [bx+si],al
02d4e1  0000               add [bx+si],al
02d4e3  0000               add [bx+si],al
02d4e5  0000               add [bx+si],al
02d4e7  0000               add [bx+si],al
02d4e9  0000               add [bx+si],al
02d4eb  0000               add [bx+si],al
02d4ed  0000               add [bx+si],al
02d4ef  0000               add [bx+si],al
02d4f1  0000               add [bx+si],al
02d4f3  0000               add [bx+si],al
02d4f5  0000               add [bx+si],al
02d4f7  0000               add [bx+si],al
02d4f9  0000               add [bx+si],al
02d4fb  0000               add [bx+si],al
02d4fd  0000               add [bx+si],al
02d4ff  0000               add [bx+si],al
02d501  0000               add [bx+si],al
02d503  0000               add [bx+si],al
02d505  0000               add [bx+si],al
02d507  0000               add [bx+si],al
02d509  0000               add [bx+si],al
02d50b  0000               add [bx+si],al
02d50d  0000               add [bx+si],al
02d50f  0000               add [bx+si],al
02d511  0000               add [bx+si],al
02d513  0000               add [bx+si],al
02d515  0000               add [bx+si],al
02d517  0000               add [bx+si],al
02d519  0000               add [bx+si],al
02d51b  0000               add [bx+si],al
02d51d  0000               add [bx+si],al
02d51f  0000               add [bx+si],al
02d521  0000               add [bx+si],al
02d523  0000               add [bx+si],al
02d525  0000               add [bx+si],al
02d527  0000               add [bx+si],al
02d529  0000               add [bx+si],al
02d52b  0000               add [bx+si],al
02d52d  0000               add [bx+si],al
02d52f  0000               add [bx+si],al
02d531  0000               add [bx+si],al
02d533  0000               add [bx+si],al
02d535  0000               add [bx+si],al
02d537  0000               add [bx+si],al
02d539  0000               add [bx+si],al
02d53b  0000               add [bx+si],al
02d53d  0000               add [bx+si],al
02d53f  0000               add [bx+si],al
02d541  0000               add [bx+si],al
02d543  0000               add [bx+si],al
02d545  0000               add [bx+si],al
02d547  0000               add [bx+si],al
02d549  0000               add [bx+si],al
02d54b  0000               add [bx+si],al
02d54d  0000               add [bx+si],al
02d54f  0000               add [bx+si],al
02d551  0000               add [bx+si],al
02d553  0000               add [bx+si],al
02d555  0000               add [bx+si],al
02d557  0000               add [bx+si],al
02d559  0000               add [bx+si],al
02d55b  0000               add [bx+si],al
02d55d  0000               add [bx+si],al
02d55f  0000               add [bx+si],al
02d561  0000               add [bx+si],al
02d563  0000               add [bx+si],al
02d565  0000               add [bx+si],al
02d567  0000               add [bx+si],al
02d569  0000               add [bx+si],al
02d56b  0000               add [bx+si],al
02d56d  0000               add [bx+si],al
02d56f  0000               add [bx+si],al
02d571  0000               add [bx+si],al
02d573  0000               add [bx+si],al
02d575  0000               add [bx+si],al
02d577  0000               add [bx+si],al
02d579  0000               add [bx+si],al
02d57b  0000               add [bx+si],al
02d57d  0000               add [bx+si],al
02d57f  0000               add [bx+si],al
02d581  0000               add [bx+si],al
02d583  0000               add [bx+si],al
02d585  0000               add [bx+si],al
02d587  0000               add [bx+si],al
02d589  0000               add [bx+si],al
02d58b  0000               add [bx+si],al
02d58d  0000               add [bx+si],al
02d58f  0000               add [bx+si],al
02d591  0000               add [bx+si],al
02d593  0000               add [bx+si],al
02d595  0000               add [bx+si],al
02d597  0000               add [bx+si],al
02d599  0000               add [bx+si],al
02d59b  0000               add [bx+si],al
02d59d  0000               add [bx+si],al
02d59f  0000               add [bx+si],al
02d5a1  0000               add [bx+si],al
02d5a3  0000               add [bx+si],al
02d5a5  0000               add [bx+si],al
02d5a7  0000               add [bx+si],al
02d5a9  0000               add [bx+si],al
02d5ab  0000               add [bx+si],al
02d5ad  0000               add [bx+si],al
02d5af  0000               add [bx+si],al
02d5b1  0000               add [bx+si],al
02d5b3  0000               add [bx+si],al
02d5b5  0000               add [bx+si],al
02d5b7  0000               add [bx+si],al
02d5b9  0000               add [bx+si],al
02d5bb  0000               add [bx+si],al
02d5bd  0000               add [bx+si],al
02d5bf  0000               add [bx+si],al
02d5c1  0000               add [bx+si],al
02d5c3  0000               add [bx+si],al
02d5c5  0000               add [bx+si],al
02d5c7  0000               add [bx+si],al
02d5c9  0000               add [bx+si],al
02d5cb  0000               add [bx+si],al
02d5cd  0000               add [bx+si],al
02d5cf  0000               add [bx+si],al
02d5d1  0000               add [bx+si],al
02d5d3  0000               add [bx+si],al
02d5d5  0000               add [bx+si],al
02d5d7  0000               add [bx+si],al
02d5d9  0000               add [bx+si],al
02d5db  0000               add [bx+si],al
02d5dd  0000               add [bx+si],al
02d5df  0000               add [bx+si],al
02d5e1  0000               add [bx+si],al
02d5e3  0000               add [bx+si],al
02d5e5  0000               add [bx+si],al
02d5e7  0000               add [bx+si],al
02d5e9  0000               add [bx+si],al
02d5eb  0000               add [bx+si],al
02d5ed  0000               add [bx+si],al
02d5ef  0000               add [bx+si],al
02d5f1  0000               add [bx+si],al
02d5f3  0000               add [bx+si],al
02d5f5  0000               add [bx+si],al
02d5f7  0000               add [bx+si],al
02d5f9  0000               add [bx+si],al
02d5fb  0000               add [bx+si],al
02d5fd  0000               add [bx+si],al
02d5ff  0000               add [bx+si],al
02d601  0000               add [bx+si],al
02d603  0000               add [bx+si],al
02d605  0000               add [bx+si],al
02d607  0000               add [bx+si],al
02d609  0000               add [bx+si],al
02d60b  0000               add [bx+si],al
02d60d  0000               add [bx+si],al
02d60f  0000               add [bx+si],al
02d611  0000               add [bx+si],al
02d613  0000               add [bx+si],al
02d615  0000               add [bx+si],al
02d617  0000               add [bx+si],al
02d619  0000               add [bx+si],al
02d61b  0000               add [bx+si],al
02d61d  0000               add [bx+si],al
02d61f  0000               add [bx+si],al
02d621  0000               add [bx+si],al
02d623  0000               add [bx+si],al
02d625  0000               add [bx+si],al
02d627  0000               add [bx+si],al
02d629  0000               add [bx+si],al
02d62b  0000               add [bx+si],al
02d62d  0000               add [bx+si],al
02d62f  0000               add [bx+si],al
02d631  0000               add [bx+si],al
02d633  0000               add [bx+si],al
02d635  0000               add [bx+si],al
02d637  0000               add [bx+si],al
02d639  0000               add [bx+si],al
02d63b  0000               add [bx+si],al
02d63d  0000               add [bx+si],al
02d63f  0000               add [bx+si],al
02d641  0000               add [bx+si],al
02d643  0000               add [bx+si],al
02d645  0000               add [bx+si],al
02d647  0000               add [bx+si],al
02d649  0000               add [bx+si],al
02d64b  0000               add [bx+si],al
02d64d  0000               add [bx+si],al
02d64f  0000               add [bx+si],al
02d651  0000               add [bx+si],al
02d653  0000               add [bx+si],al
02d655  0000               add [bx+si],al
02d657  0000               add [bx+si],al
02d659  0000               add [bx+si],al
02d65b  0000               add [bx+si],al
02d65d  0000               add [bx+si],al
02d65f  0000               add [bx+si],al
02d661  0000               add [bx+si],al
02d663  0000               add [bx+si],al
02d665  0000               add [bx+si],al
02d667  0000               add [bx+si],al
02d669  0000               add [bx+si],al
02d66b  0000               add [bx+si],al
02d66d  0000               add [bx+si],al
02d66f  0000               add [bx+si],al
02d671  0000               add [bx+si],al
02d673  0000               add [bx+si],al
02d675  0000               add [bx+si],al
02d677  0000               add [bx+si],al
02d679  0000               add [bx+si],al
02d67b  0000               add [bx+si],al
02d67d  0000               add [bx+si],al
02d67f  0000               add [bx+si],al
02d681  0000               add [bx+si],al
02d683  0000               add [bx+si],al
02d685  0000               add [bx+si],al
02d687  0000               add [bx+si],al
02d689  0000               add [bx+si],al
02d68b  0000               add [bx+si],al
02d68d  0000               add [bx+si],al
02d68f  0000               add [bx+si],al
02d691  0000               add [bx+si],al
02d693  0000               add [bx+si],al
02d695  0000               add [bx+si],al
02d697  0000               add [bx+si],al
02d699  0000               add [bx+si],al
02d69b  0000               add [bx+si],al
02d69d  0000               add [bx+si],al
02d69f  0000               add [bx+si],al
02d6a1  0000               add [bx+si],al
02d6a3  0000               add [bx+si],al
02d6a5  0000               add [bx+si],al
02d6a7  0000               add [bx+si],al
02d6a9  0000               add [bx+si],al
02d6ab  0000               add [bx+si],al
02d6ad  0000               add [bx+si],al
02d6af  0000               add [bx+si],al
02d6b1  0000               add [bx+si],al
02d6b3  0000               add [bx+si],al
02d6b5  0000               add [bx+si],al
02d6b7  0000               add [bx+si],al
02d6b9  0000               add [bx+si],al
02d6bb  0000               add [bx+si],al
02d6bd  0000               add [bx+si],al
02d6bf  0000               add [bx+si],al
02d6c1  0000               add [bx+si],al
02d6c3  0000               add [bx+si],al
02d6c5  0000               add [bx+si],al
02d6c7  0000               add [bx+si],al
02d6c9  0000               add [bx+si],al
02d6cb  0000               add [bx+si],al
02d6cd  0000               add [bx+si],al
02d6cf  0000               add [bx+si],al
02d6d1  0000               add [bx+si],al
02d6d3  0000               add [bx+si],al
02d6d5  0000               add [bx+si],al
02d6d7  0000               add [bx+si],al
02d6d9  0000               add [bx+si],al
02d6db  0000               add [bx+si],al
02d6dd  0000               add [bx+si],al
02d6df  0000               add [bx+si],al
02d6e1  0000               add [bx+si],al
02d6e3  0000               add [bx+si],al
02d6e5  0000               add [bx+si],al
02d6e7  0000               add [bx+si],al
02d6e9  0000               add [bx+si],al
02d6eb  0000               add [bx+si],al
02d6ed  0000               add [bx+si],al
02d6ef  0000               add [bx+si],al
02d6f1  0000               add [bx+si],al
02d6f3  0000               add [bx+si],al
02d6f5  0000               add [bx+si],al
02d6f7  0000               add [bx+si],al
02d6f9  0000               add [bx+si],al
02d6fb  0000               add [bx+si],al
02d6fd  0000               add [bx+si],al
02d6ff  0000               add [bx+si],al
02d701  0000               add [bx+si],al
02d703  0000               add [bx+si],al
02d705  0000               add [bx+si],al
02d707  0000               add [bx+si],al
02d709  0000               add [bx+si],al
02d70b  0000               add [bx+si],al
02d70d  0000               add [bx+si],al
02d70f  0000               add [bx+si],al
02d711  0000               add [bx+si],al
02d713  0000               add [bx+si],al
02d715  0000               add [bx+si],al
02d717  0000               add [bx+si],al
02d719  0000               add [bx+si],al
02d71b  0000               add [bx+si],al
02d71d  0000               add [bx+si],al
02d71f  0000               add [bx+si],al
02d721  0000               add [bx+si],al
02d723  0000               add [bx+si],al
02d725  0000               add [bx+si],al
02d727  0000               add [bx+si],al
02d729  0000               add [bx+si],al
02d72b  0000               add [bx+si],al
02d72d  0000               add [bx+si],al
02d72f  0000               add [bx+si],al
02d731  0000               add [bx+si],al
02d733  0000               add [bx+si],al
02d735  0000               add [bx+si],al
02d737  0000               add [bx+si],al
02d739  0000               add [bx+si],al
02d73b  0000               add [bx+si],al
02d73d  0000               add [bx+si],al
02d73f  0000               add [bx+si],al
02d741  0000               add [bx+si],al
02d743  0000               add [bx+si],al
02d745  0000               add [bx+si],al
02d747  0000               add [bx+si],al
02d749  0000               add [bx+si],al
02d74b  0000               add [bx+si],al
02d74d  0000               add [bx+si],al
02d74f  0000               add [bx+si],al
02d751  0000               add [bx+si],al
02d753  0000               add [bx+si],al
02d755  0000               add [bx+si],al
02d757  0000               add [bx+si],al
02d759  0000               add [bx+si],al
02d75b  0000               add [bx+si],al
02d75d  0000               add [bx+si],al
02d75f  0000               add [bx+si],al
02d761  0000               add [bx+si],al
02d763  0000               add [bx+si],al
02d765  0000               add [bx+si],al
02d767  0000               add [bx+si],al
02d769  0000               add [bx+si],al
02d76b  0000               add [bx+si],al
02d76d  0000               add [bx+si],al
02d76f  0000               add [bx+si],al
02d771  0000               add [bx+si],al
02d773  0000               add [bx+si],al
02d775  0000               add [bx+si],al
02d777  0000               add [bx+si],al
02d779  0000               add [bx+si],al
02d77b  0000               add [bx+si],al
02d77d  0000               add [bx+si],al
02d77f  0000               add [bx+si],al
02d781  0000               add [bx+si],al
02d783  0000               add [bx+si],al
02d785  0000               add [bx+si],al
02d787  0000               add [bx+si],al
02d789  0000               add [bx+si],al
02d78b  0000               add [bx+si],al
02d78d  0000               add [bx+si],al
02d78f  0000               add [bx+si],al
02d791  0000               add [bx+si],al
02d793  0000               add [bx+si],al
02d795  0000               add [bx+si],al
02d797  0000               add [bx+si],al
02d799  0000               add [bx+si],al
02d79b  0000               add [bx+si],al
02d79d  0000               add [bx+si],al
02d79f  0000               add [bx+si],al
02d7a1  0000               add [bx+si],al
02d7a3  0000               add [bx+si],al
02d7a5  0000               add [bx+si],al
02d7a7  0000               add [bx+si],al
02d7a9  0000               add [bx+si],al
02d7ab  0000               add [bx+si],al
02d7ad  0000               add [bx+si],al
02d7af  0000               add [bx+si],al
02d7b1  0000               add [bx+si],al
02d7b3  0000               add [bx+si],al
02d7b5  0000               add [bx+si],al
02d7b7  0000               add [bx+si],al
02d7b9  0000               add [bx+si],al
02d7bb  0000               add [bx+si],al
02d7bd  0000               add [bx+si],al
02d7bf  0000               add [bx+si],al
02d7c1  0000               add [bx+si],al
02d7c3  0000               add [bx+si],al
02d7c5  0000               add [bx+si],al
02d7c7  0000               add [bx+si],al
02d7c9  0000               add [bx+si],al
02d7cb  0000               add [bx+si],al
02d7cd  0000               add [bx+si],al
02d7cf  0000               add [bx+si],al
02d7d1  0000               add [bx+si],al
02d7d3  0000               add [bx+si],al
02d7d5  0000               add [bx+si],al
02d7d7  0000               add [bx+si],al
02d7d9  0000               add [bx+si],al
02d7db  0000               add [bx+si],al
02d7dd  0000               add [bx+si],al
02d7df  0000               add [bx+si],al
02d7e1  0000               add [bx+si],al
02d7e3  0000               add [bx+si],al
02d7e5  0000               add [bx+si],al
02d7e7  0000               add [bx+si],al
02d7e9  0000               add [bx+si],al
02d7eb  0000               add [bx+si],al
02d7ed  0000               add [bx+si],al
02d7ef  00                 db 0x00
