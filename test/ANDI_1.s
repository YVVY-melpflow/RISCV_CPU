# 演算結果が rd レジスタに保存されていること
addi x1, x0, 255 # x1 = 255
andi x2, x1,  10 # x2 =  10
andi x3, x2,   8 # x3 =   8
andi x4, x3,  -1 # x4 =   8
addi x5, x0,  -1 # x5 =  -1
andi x6, x5,  -2 # x6 =  -2
andi x7, x6, 255 # x7 = 254
andi x8, x7,  23 # x8 =  22
