# 正×正，正×負，負×正，負×負の比較
addi x1, x0,  10 # x1 =  10
slti x2, x1,  20 # x2 =   1
slti x3, x1,  10 # x3 =   0
slti x4, x1,   5 # x4 =   0
slti x5, x1,  -1 # x5 =   0
addi x6, x0, -10 # x6 = -10
slti x7, x6,  10 # x7 =   1
slti x8, x6, -15 # x8 =   0
