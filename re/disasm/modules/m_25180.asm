025180  C0EB00             shr bl,byte 0x0
025183  5E                 pop si
025184  5D                 pop bp
025185  CB                 retf
025186  55                 push bp
025187  8BEC               mov bp,sp
025189  B81A25             mov ax,0x251a
02518c  50                 push ax
02518d  B88901             mov ax,0x189
025190  50                 push ax
025191  1E                 push ds
025192  B8084E             mov ax,0x4e08
025195  50                 push ax
025196  FF7608             push word [bp+0x8]
025199  FF7606             push word [bp+0x6]
02519c  16                 push ss
02519d  8D460A             lea ax,[bp+0xa]
