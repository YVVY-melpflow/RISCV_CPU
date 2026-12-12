# 符号拡張がされることの確認，演算結果が rd レジスタに保存されていること
addi x1, x0, -1 # x1 = -1
srai x2, x1, 29 # x2 = -1
srai x3, x2,  1 # x3 = -1
srai x4, x3,  2 # x4 = -1
addi x5, x0,  7 # x5 = 7
srai x6, x5,  2 # x6 = 1
slli x7, x6, 31 # x7 = -2147483648
srai x8, x7, 31 # x8 = -1
