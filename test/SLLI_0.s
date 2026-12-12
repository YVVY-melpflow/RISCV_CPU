# オーバーフロー現象の確認，演算結果が rd レジスタに保存されていること
addi x1, x0,  1 # x1 = 1
slli x2, x1,  2 # x2 = 4
slli x3, x2, 29 # x3 = -2147483648
slli x4, x3,  1 # x4 = 0
addi x5, x0, -1 # x5 = -1
slli x6, x5,  2 # x6 = -4
slli x7, x6,  2 # x7 = -16
slli x8, x7,  0 # x8 = -16
