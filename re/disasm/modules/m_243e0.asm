0243e0  8BC6               mov ax,si
0243e2  A37F00             mov [0x7f],ax
0243e5  B8FFFF             mov ax,0xffff
0243e8  EB00               jmp short 0x43ea
0243ea  5E                 pop si
0243eb  5D                 pop bp
0243ec  CA0200             retf 0x2
0243ef  CB                 retf
0243f0  55                 push bp
0243f1  8BEC               mov bp,sp
0243f3  EB0C               jmp short 0x4401
0243f5  8B1EE24C           mov bx,[0x4ce2]
0243f9  D1E3               shl bx,1
0243fb  D1E3               shl bx,1
0243fd  FF9F2863           call far [bx+0x6328]
024401  A1E24C             mov ax,[0x4ce2]
024404  FF0EE24C           dec word [0x4ce2]
024408  0BC0               or ax,ax
02440a  75E9               jnz 0x243f5
02440c  FF1ED64C           call far [0x4cd6]
024410  FF1EDA4C           call far [0x4cda]
024414  FF1EDE4C           call far [0x4cde]
024418  FF7606             push word [bp+0x6]
02441b  9A0D010000         call 0x0:0x10d
024420  59                 pop cx
024421  5D                 pop bp
024422  CB                 retf
024423  55                 push bp
024424  8BEC               mov bp,sp
024426  833EE24C20         cmp word [0x4ce2],byte +0x20
02442b  7505               jnz 0x24432
02442d  B80100             mov ax,0x1
024430  EB1E               jmp short 0x4450
024432  8B5608             mov dx,[bp+0x8]
024435  8B4606             mov ax,[bp+0x6]
024438  8B1EE24C           mov bx,[0x4ce2]
02443c  D1E3               shl bx,1
02443e  D1E3               shl bx,1
024440  89972A63           mov [bx+0x632a],dx
024444  89872863           mov [bx+0x6328],ax
024448  FF06E24C           inc word [0x4ce2]
02444c  33C0               xor ax,ax
02444e  EB00               jmp short 0x4450
