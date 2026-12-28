# SLL テスト + x0 へのライトとリード
addi x1, x0,  2 # x1 =   2
addi x2, x0, -2 # x2 =  -2
addi x3, x0, 32 # x3 =  32
sll  x4, x2, x1 # x4 =  -8
sll  x5, x1, x3 # x5 =   2
sll  x0, x4, x1 # x0 = -32 (not written)
sll  x6, x0, x3 # x6 =   0
add  x0, x0, x0 # x0 =   0
