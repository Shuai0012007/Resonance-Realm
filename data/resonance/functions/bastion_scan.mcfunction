# ===== 共鸣棱堡 / 世界坐标区块网格扫描入口 (v1.0.4) =====
# @s = 共鸣之境内的玩家，at @s。由 slow_tick 每 100 刻、落地时、或手动调用执行一次。
# 选址完全由「世界坐标的区块网格 + 坐标哈希」决定，与玩家走过多少路、传送门在哪、尝试过几次都无关。
# 和原版村庄一样：每个网格单元只有一个确定性候选点，所有单元用同一个命中概率。
execute store result score #bx res_grid run data get entity @s Pos[0]
execute store result score #bz res_grid run data get entity @s Pos[2]
# 区块坐标。1.16.5 计分板的 /= 是向下取整（floorDiv）、%= 返回非负余数，
# 所以负坐标不用额外修正，floor(-17 / 16) 会自动得到 -2。
scoreboard players operation #cx res_grid = #bx res_grid
scoreboard players operation #cx res_grid /= #c16 res_grid
scoreboard players operation #cz res_grid = #bz res_grid
scoreboard players operation #cz res_grid /= #c16 res_grid
# 网格坐标 = floor(区块坐标 / grid_size)
scoreboard players operation #pgx res_grid = #cx res_grid
scoreboard players operation #pgx res_grid /= #grid_size res_grid
scoreboard players operation #pgz res_grid = #cz res_grid
scoreboard players operation #pgz res_grid /= #grid_size res_grid
# 扫描玩家所在网格 + 相邻 8 个网格（3x3）。只有落在已加载区块里的候选点才会被实例化。
scoreboard players set #dgx res_grid -1
function resonance:bastion_grid_col
