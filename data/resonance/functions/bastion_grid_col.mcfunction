# 列循环：dgx = -1..1（配合 bastion_grid_row 的 dgz = -1..1，共 9 个网格）
scoreboard players set #dgz res_grid -1
function resonance:bastion_grid_row
scoreboard players add #dgx res_grid 1
execute if score #dgx res_grid matches ..1 run function resonance:bastion_grid_col
