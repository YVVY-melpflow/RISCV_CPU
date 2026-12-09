# 演算結果が rd レジスタに保存されていること
addi  x1, x0,  10 # x1 =  10
sltiu x2, x1,  20 # x2 =   1
addi  x3, x2,  10 # x3 =  11
sltiu x4, x3,  11 # x4 =   0
addi  x5, x0, -10 # x5 = -10
sltiu x6, x5, -5  # x6 =   1
addi  x7, x6, -10 # x7 =  -9
sltiu x8, x5, -15 # x8 =   0
