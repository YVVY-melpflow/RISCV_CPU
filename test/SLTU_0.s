# SLTU テスト + x0 へのライトとリード
addi x1, x0,  27 # x1 =  27
addi x2, x0, -28 # x2 = -28
addi x3, x0,  15 # x3 =  15
sltu x4, x2,  x1 # x4 =   0
sltu x5, x1,  x2 # x5 =   1
sltu x0, x3,  x1 # x0 =   1 (not written)
sltu x6, x0,  x5 # x6 =   1
add  x0, x0,  x0 # x0 =   0
