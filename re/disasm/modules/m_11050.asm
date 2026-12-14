011050  D215               rcl byte [di],cl
011052  44                 inc sp
011053  44                 inc sp
011054  8BE5               mov sp,bp
011056  5D                 pop bp
011057  CB                 retf
011058  CB                 retf
011059  9A2F000511         call 0x1105:0x2f
01105e  B80100             mov ax,0x1
011061  50                 push ax
011062  B80200             mov ax,0x2
011065  50                 push ax
011066  9A43045216         call 0x1652:0x443
01106b  83C404             add sp,byte +0x4
01106e  B80200             mov ax,0x2
011071  50                 push ax
011072  B86400             mov ax,0x64
011075  50                 push ax
011076  9A14055216         call 0x1652:0x514
01107b  83C404             add sp,byte +0x4
01107e  CB                 retf
01107f  CB                 retf
