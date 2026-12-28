# XOR テスト + x0 へのライトとリード
addi x1, x0,  7 # x1 =  7
addi x2, x0, -2 # x2 = -2
addi x3, x0,  5 # x3 =  5
xor  x4, x2, x1 # x4 = -7
xor  x5, x1, x3 # x5 =  2
xor  x0, x2, x3 # x0 = -5 (not written)
xor  x6, x0, x2 # x6 = -2
add  x0, x0, x0 # x0 =  0
