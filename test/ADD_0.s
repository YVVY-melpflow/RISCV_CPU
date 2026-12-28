# ADD テスト + x0 へのライトとリード
addi x1, x0,  27 # x1 =  27
addi x2, x0, -28 # x2 = -28
addi x3, x0,   1 # x3 =   1
add  x4, x2,  x1 # x4 =  -1
add  x5, x4,  x3 # x5 =   0
add  x0, x1,  x3 # x0 =  28 (not written)
add  x6, x0,  x2 # x6 = -28
add  x0, x0,  x0 # x0 =   0
