# 正×正，正×負，負×正，負×負の比較
addi  x1, x0,  10 # x1 =  10
sltiu x2, x1,  20 # x2 =   1
sltiu x3, x1,  10 # x3 =   0
sltiu x4, x1,   5 # x4 =   0
sltiu x5, x1,  -1 # x5 =   1
addi  x6, x0, -10 # x6 = -10
sltiu x7, x6,  10 # x7 =   0
sltiu x8, x6, -15 # x8 =   0
