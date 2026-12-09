# 演算結果が rd レジスタに保存されていること
ori x1, x0,     1 # x1 =     1
ori x2, x1,   188 # x2 =   189
ori x3, x2,   255 # x3 =   255
ori x4, x3,    -1 # x4 =    -1
ori x5, x0, -2048 # x5 = -2048
ori x6, x5,    -3 # x6 =    -3
ori x7, x6,     2 # x7 =    -1
ori x8, x7,     1 # x8 =     0
