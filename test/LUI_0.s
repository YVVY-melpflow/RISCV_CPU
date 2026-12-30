# LUI テスト + x0 へのライトとリード
lui  x1, 1       # x1 =  4096
lui  x2, 2       # x2 =  8192
lui  x3, 1048575 # x3 = -4096
lui  x0, 4       # x0 = 16384 (not written)
add  x1, x1, x0  # x1 =  4096 
add  x0, x0, x0  # x0 =     0
add  x0, x0, x0  # x0 =     0
add  x0, x0, x0  # x0 =     0
