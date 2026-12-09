# 符号拡張された即値との演算結果が得られること
xori  x1, x0,     5 # x1 =   5
xori  x2, x1,    11 # x2 =  14
xori  x3, x1,    -1 # x3 =  -6
xori  x4, x0, -2048 # x4 = -2048
xori  x5, x4,     2 # x5 = -2046
xori  x6, x4,    -1 # x6 = 2047
xori  x7, x0,  1024 # x7 = 1024
xori  x8, x7,     0 # x8 = 1024
