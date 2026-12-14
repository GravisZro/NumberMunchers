025ed0  EB00               jmp short 0x5ed2
025ed2  5D                 pop bp
025ed3  CB                 retf
025ed4  B006               mov al,0x6
025ed6  50                 push ax
025ed7  FF365C50           push word [0x505c]
025edb  FF365D50           push word [0x505d]
025edf  FF365E50           push word [0x505e]
025ee3  FF365F50           push word [0x505f]
025ee7  B000               mov al,0x0
025ee9  50                 push ax
025eea  9A24005626         call 0x2656:0x24
025eef  8A165C50           mov dl,[0x505c]
025ef3  8A365D50           mov dh,[0x505d]
025ef7  B402               mov ah,0x2
025ef9  B700               mov bh,0x0
025efb  9A8C240000         call 0x0:0x248c
