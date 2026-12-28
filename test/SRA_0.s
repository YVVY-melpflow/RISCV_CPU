# SRA テスト + x0 へのライトとリード
addi x1, x0, 30 # x1 =  30
addi x2, x0, -3 # x2 =  -3
addi x3, x0, 32 # x3 =  32
sra  x4, x2, x1 # x4 =  -1
sra  x5, x1, x3 # x5 =  30
sra  x0, x1, x3 # x0 =  30 (not written)
sra  x6, x0, x1 # x6 =   0
add  x0, x0, x0 # x0 =   0
