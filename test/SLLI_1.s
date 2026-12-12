# ゼロレジスタに結果は保存されず，常に 0 が読みだされること
addi x1, x0, 16 # x1 = 16
slli x0, x1,  2 # x0 = 64  (not written)
slli x1, x0,  1 # x1 = 0
addi x0, x0,  0 # x0 = 0
addi x0, x0,  0 # x0 = 0
addi x0, x0,  0 # x0 = 0
addi x0, x0,  0 # x0 = 0
addi x0, x0,  0 # x0 = 0
