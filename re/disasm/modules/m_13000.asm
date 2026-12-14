013000  7410               jz 0x13012
013002  EB2A               jmp short 0x302e
013004  C746FE0100         mov word [bp-0x2],0x1
013009  EB2A               jmp short 0x3035
01300b  C746FE0200         mov word [bp-0x2],0x2
013010  EB23               jmp short 0x3035
013012  EB21               jmp short 0x3035
013014  837EFE01           cmp word [bp-0x2],byte +0x1
013018  7405               jz 0x1301f
01301a  C746FE0100         mov word [bp-0x2],0x1
01301f  EB14               jmp short 0x3035
013021  837EFE02           cmp word [bp-0x2],byte +0x2
013025  7405               jz 0x1302c
013027  C746FE0200         mov word [bp-0x2],0x2
01302c  EB07               jmp short 0x3035
01302e  C746900100         mov word [bp-0x70],0x1
013033  EB00               jmp short 0x3035
013035  837E9000           cmp word [bp-0x70],byte +0x0
013039  7503               jnz 0x1303e
01303b  E969FF             jmp 0x22fa7
01303e  807E931B           cmp byte [bp-0x6d],0x1b
013042  7410               jz 0x13054
013044  837E8E01           cmp word [bp-0x72],byte +0x1
013048  7506               jnz 0x13050
01304a  C6469359           mov byte [bp-0x6d],0x59
01304e  EB04               jmp short 0x3054
