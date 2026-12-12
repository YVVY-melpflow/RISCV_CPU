# 符号拡張がされないことの確認，演算結果が rd レジスタに保存されていること
addi x1, x0, -1 # x1 = -1
srli x2, x1, 29 # x2 = 7
srli x3, x2,  1 # x3 = 3
srli x4, x3,  2 # x4 = 0
addi x5, x0,  1 # x5 = 1
slli x6, x5, 31 # x6 = -2147483648
srli x7, x6,  1 # x7 = 1073741824
srli x8, x7, 30 # x8 = 1
