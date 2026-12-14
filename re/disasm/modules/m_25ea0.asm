025ea0  EB09               jmp short 0x5eab
025ea2  50                 push ax
025ea3  9A04003B24         call 0x243b:0x4
025ea8  99                 cwd
025ea9  EB00               jmp short 0x5eab
025eab  8BE5               mov sp,bp
025ead  5D                 pop bp
025eae  CB                 retf
025eaf  55                 push bp
025eb0  8BEC               mov bp,sp
025eb2  B81A25             mov ax,0x251a
025eb5  50                 push ax
025eb6  B88901             mov ax,0x189
025eb9  50                 push ax
025eba  FF7608             push word [bp+0x8]
025ebd  FF7606             push word [bp+0x6]
025ec0  FF760C             push word [bp+0xc]
025ec3  FF760A             push word [bp+0xa]
025ec6  16                 push ss
025ec7  8D460E             lea ax,[bp+0xe]
025eca  50                 push ax
025ecb  9A2F004725         call 0x2547:0x2f
