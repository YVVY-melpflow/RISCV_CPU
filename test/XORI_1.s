# 演算結果が rd レジスタに保存されていること
xori x1, x0, 255 # x1 = 255
xori x2, x1,   3 # x2 = 252
xori x3, x2,   8 # x3 = 244
xori x4, x0,  -1 # x4 =  -1
xori x5, x4,  -1 # x5 =   0
xori x6, x5,  -2 # x6 =  -2
xori x7, x6,  -1 # x7 =   1
xori x8, x7,  23 # x8 =  22
