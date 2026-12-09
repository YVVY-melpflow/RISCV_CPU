# ゼロレジスタに結果は保存されず，常に 0 が読みだされること
sltiu x0, x0,  10 # x0 = 1 (not written)
sltiu x1, x0,   1 # x1 = 1
addi  x1, x0,  10 # x1 = 10
sltiu x0, x1, -10 # x0 = 1 (not written)
sltiu x1, x0,   1 # x1 = 1
addi  x0, x0,   0 # x0 = 0
addi  x0, x0,   0 # x0 = 0
addi  x0, x0,   0 # x0 = 0
