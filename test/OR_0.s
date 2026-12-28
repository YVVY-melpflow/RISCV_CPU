# OR テスト + x0 へのライトとリード
addi x1, x0, 27 # x1 = 27
addi x2, x0, -2 # x2 = -2
addi x3, x0,  5 # x3 =  5
or   x4, x2, x1 # x4 = -1
or   x5, x1, x3 # x5 = 31
or   x0, x2, x3 # x0 = -1 (not written)
or   x6, x0, x1 # x6 = 27
add  x0, x0, x0 # x0 =  0
