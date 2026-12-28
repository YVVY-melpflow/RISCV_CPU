# SUB テスト + x0 へのライトとリード
addi x1, x0,  27 # x1 =  27
addi x2, x0, -28 # x2 = -28
addi x3, x0,   1 # x3 =   1
sub  x4, x2,  x1 # x4 = -55
sub  x5, x4,  x3 # x5 = -56
sub  x0, x1,  x3 # x0 =  26 (not written)
sub  x6, x0,  x2 # x6 =  28
sub  x0, x0,  x0 # x0 =   0
