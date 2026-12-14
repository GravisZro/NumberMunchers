024b00  EB00               jmp short 0x4b02
024b02  5D                 pop bp
024b03  CB                 retf
024b04  55                 push bp
024b05  8BEC               mov bp,sp
024b07  56                 push si
024b08  8B7606             mov si,[bp+0x6]
024b0b  0BF6               or si,si
024b0d  7C05               jl 0x24b14
024b0f  83FE14             cmp si,byte +0x14
024b12  7C0B               jl 0x24b1f
024b14  B80600             mov ax,0x6
024b17  50                 push ax
024b18  9A04003B24         call 0x243b:0x4
024b1d  EB13               jmp short 0x4b32
024b1f  8BDE               mov bx,si
024b21  D1E3               shl bx,1
024b23  C787844FFFFF       mov word [bx+0x4f84],0xffff
024b29  56                 push si
024b2a  9A0500B324         call 0x24b3:0x5
024b2f  59                 pop cx
