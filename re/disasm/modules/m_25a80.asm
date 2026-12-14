025a80  005E8B             add [bp-0x75],bl
025a83  E55D               in ax,0x5d
025a85  CB                 retf
025a86  8B0E8D00           mov cx,[0x8d]
025a8a  8B1E8B00           mov bx,[0x8b]
025a8e  8B169100           mov dx,[0x91]
025a92  A18F00             mov ax,[0x8f]
025a95  9AE7230000         call 0x0:0x23e7
025a9a  7508               jnz 0x25aa4
025a9c  33D2               xor dx,dx
025a9e  33C0               xor ax,ax
025aa0  EB1E               jmp short 0x5ac0
025aa2  EB1C               jmp short 0x5ac0
025aa4  8B169100           mov dx,[0x91]
025aa8  A18F00             mov ax,[0x8f]
025aab  8B0E8D00           mov cx,[0x8d]
025aaf  8B1E8B00           mov bx,[0x8b]
025ab3  9A1B260000         call 0x0:0x261b
025ab8  05F8FF             add ax,0xfff8
025abb  83D2FF             adc dx,byte -0x1
025abe  EB00               jmp short 0x5ac0
