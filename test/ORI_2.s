# ゼロレジスタに結果は保存されず，常に 0 が読みだされること
addi x1, x0, 255 # x1 = 255
ori  x0, x1,  15 # x0 = 255  (not written)
ori  x1, x0,   1 # x1 = 1
addi x0, x0,   0 # x0 = 0
addi x0, x0,   0 # x0 = 0
addi x0, x0,   0 # x0 = 0
addi x0, x0,   0 # x0 = 0
addi x0, x0,   0 # x0 = 0
