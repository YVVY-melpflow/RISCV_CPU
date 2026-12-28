# AND テスト + x0 へのライトとリード
addi x1, x0, 27 # x1 = 27
addi x2, x0, -2 # x2 = -2
addi x3, x0,  3 # x3 =  3
and  x4, x2, x1 # x4 = 26
and  x5, x4, x3 # x5 =  2
and  x0, x1, x3 # x0 =  3 (not written)
and  x6, x0, x3 # x6 =  0
add  x0, x0, x0 # x0 =  0
