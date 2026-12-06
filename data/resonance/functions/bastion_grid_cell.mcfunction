# 输入 #gx,#gz（网格坐标）→ 输出唯一且确定的候选区块 (#ccx,#ccz) + 一次统一概率判定。
# 注意：这里没有 Random、没有 predicate、没有玩家位移，只有整数坐标哈希；
# 同一个 (gx,gz) 在任何存档、任何时刻、任何玩家身上结果都一样 —— 这就是「概率一致」。
#
# 哈希 1：决定候选区块在网格内的偏移（村庄 spacing / separation 的函数层等价实现）
scoreboard players operation #h1 res_grid = #gx res_grid
scoreboard players operation #h1 res_grid *= #ha res_grid
scoreboard players operation #t res_grid = #gz res_grid
scoreboard players operation #t res_grid *= #hb res_grid
scoreboard players operation #h1 res_grid += #t res_grid
scoreboard players operation #h1 res_grid += #salt res_grid
execute if score #h1 res_grid matches ..-1 run scoreboard players operation #h1 res_grid *= #minus1 res_grid
# 偏移范围 0..span-1（span = grid_size - separation），保证相邻网格的候选点至少相隔 separation+1 个区块
scoreboard players operation #ox res_grid = #h1 res_grid
scoreboard players operation #ox res_grid %= #span res_grid
scoreboard players operation #oz res_grid = #h1 res_grid
scoreboard players operation #oz res_grid /= #span res_grid
scoreboard players operation #oz res_grid %= #span res_grid
# 候选区块坐标
scoreboard players operation #ccx res_grid = #gx res_grid
scoreboard players operation #ccx res_grid *= #grid_size res_grid
scoreboard players operation #ccx res_grid += #ox res_grid
scoreboard players operation #ccz res_grid = #gz res_grid
scoreboard players operation #ccz res_grid *= #grid_size res_grid
scoreboard players operation #ccz res_grid += #oz res_grid
#
# 哈希 2：每个网格单元用同一个 #chance 判定，同时提供候选点内的小抖动
scoreboard players operation #h2 res_grid = #gx res_grid
scoreboard players operation #h2 res_grid *= #hb res_grid
scoreboard players operation #t res_grid = #gz res_grid
scoreboard players operation #t res_grid *= #hc res_grid
scoreboard players operation #h2 res_grid += #t res_grid
scoreboard players operation #h2 res_grid += #salt2 res_grid
execute if score #h2 res_grid matches ..-1 run scoreboard players operation #h2 res_grid *= #minus1 res_grid
scoreboard players operation #roll res_grid = #h2 res_grid
scoreboard players operation #roll res_grid %= #mod100 res_grid
# roll < chance  <=>  chance - roll >= 1（用 matches，避免依赖任何版本的 if score 比较符）
scoreboard players operation #diff res_grid = #chance res_grid
scoreboard players operation #diff res_grid -= #roll res_grid
execute if score #diff res_grid matches 1.. run function resonance:bastion_grid_target
