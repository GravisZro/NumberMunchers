0239f0  B80100             mov ax,0x1
0239f3  50                 push ax
0239f4  9A0D010000         call 0x0:0x10d
0239f9  59                 pop cx
0239fa  8BE5               mov sp,bp
0239fc  5D                 pop bp
0239fd  CB                 retf
0239fe  9A                 db 0x9a
0239ff  8A                 db 0x8a
