# @s = 临时坐标探针。写进 Pos 的三个元素（列表已有元素，execute store entity 可以直接替换）。
execute store result entity @s Pos[0] double 1 run scoreboard players get #px res_grid
execute store result entity @s Pos[1] double 1 run scoreboard players get #py res_grid
execute store result entity @s Pos[2] double 1 run scoreboard players get #pz res_grid
# 新开一条 execute 链，at @s 才会读到刚写入的坐标
execute at @s run function resonance:bastion_grid_place
kill @s
