# 行循环：把当前网格坐标 (#pgx+#dgx, #pgz+#dgz) 交给 cell 判定
scoreboard players operation #gx res_grid = #pgx res_grid
scoreboard players operation #gx res_grid += #dgx res_grid
scoreboard players operation #gz res_grid = #pgz res_grid
scoreboard players operation #gz res_grid += #dgz res_grid
function resonance:bastion_grid_cell
# 【v1.1.0】共鸣树簇网格判定已整体停用：树改为玩家用共鸣树苗 + 骨粉亲手种。
scoreboard players add #dgz res_grid 1
execute if score #dgz res_grid matches ..1 run function resonance:bastion_grid_row
