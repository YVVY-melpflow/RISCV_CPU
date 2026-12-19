# ADD テスト
addi x1, x0,  2047 # x1 =  2047
addi x2, x0, -2048 # x2 = -2048
addi x3, x0,     1 # x3 =     1
add  x4, x2, x1    # x4 =    -1
add  x5, x4, x3    # x4 =     0
addi x0, x0,     0 # x0 =     0
addi x0, x0,     0 # x0 =     0
addi x0, x0,     0 # x0 =     0
