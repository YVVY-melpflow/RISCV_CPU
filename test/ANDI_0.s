# 符号拡張された即値との演算結果が得られること
addi x1, x0, 255 # x1 = 255
andi x2, x1,   7 # x2 =   7
andi x3, x1,  -1 # x3 = 255
addi x4, x0,  -1 # x4 = -1
andi x5, x4,  -2 # x5 = -2
andi x6, x4,   3 # x6 = 3
addi x0, x0,   0 # x0 = 0
addi x0, x0,   0 # x0 = 0
