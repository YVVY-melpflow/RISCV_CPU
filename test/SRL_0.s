# SRL テスト + x0 へのライトとリード
addi x1, x0, 30 # x1 =  30
addi x2, x0, -3 # x2 =  -3
addi x3, x0,  2 # x3 =   2
srl  x4, x2, x1 # x4 =   3
srl  x5, x1, x3 # x5 =   7
srl  x0, x1, x4 # x0 =   3 (not written)
srl  x6, x0, x3 # x6 =   0
add  x0, x0, x0 # x0 =   0
