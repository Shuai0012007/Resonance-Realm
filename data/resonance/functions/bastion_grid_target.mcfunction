# 候选区块 -> 世界坐标：区块中心 (16*cc+8) 再加 0..7 格哈希抖动，避免永远落在区块正中
scoreboard players operation #jx res_grid = #h2 res_grid
scoreboard players operation #jx res_grid %= #mod8 res_grid
scoreboard players operation #jz res_grid = #h2 res_grid
scoreboard players operation #jz res_grid /= #mod8 res_grid
scoreboard players operation #jz res_grid %= #mod8 res_grid
scoreboard players operation #px res_grid = #ccx res_grid
scoreboard players operation #px res_grid *= #c16 res_grid
scoreboard players add #px res_grid 8
scoreboard players operation #px res_grid += #jx res_grid
scoreboard players operation #pz res_grid = #ccz res_grid
scoreboard players operation #pz res_grid *= #c16 res_grid
scoreboard players add #pz res_grid 8
scoreboard players operation #pz res_grid += #jz res_grid
# 1.16.5 的函数没有宏，无法把计分板数值直接写进坐标，用临时盔甲架做「坐标探针」：
# 先把探针 Pos 改成目标坐标，再 execute at 它，就能在任意世界坐标跑 bastion_build。
summon minecraft:armor_stand ~ ~ ~ {Tags:["res_bastion_probe"],Invisible:1b,Marker:1b,NoGravity:1b,Small:1b,Silent:1b}
execute as @e[type=minecraft:armor_stand,tag=res_bastion_probe,distance=..2,limit=1,sort=nearest] run function resonance:bastion_grid_probe
