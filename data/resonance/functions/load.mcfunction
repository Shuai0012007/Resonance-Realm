# 共鸣之境 / 初始化 (v1.1.0)
scoreboard objectives add res_timer dummy
scoreboard objectives add res_slow dummy
scoreboard objectives add res_tmp dummy
scoreboard objectives add res_dir dummy
scoreboard objectives add res_wave dummy
scoreboard objectives add res_site dummy
scoreboard objectives add res_cap dummy
scoreboard objectives add res_x dummy
scoreboard objectives add res_z dummy
scoreboard objectives add res_lx dummy
scoreboard objectives add res_lz dummy
scoreboard objectives add res_dx dummy
scoreboard objectives add res_dz dummy
scoreboard objectives add res_portal_time dummy
scoreboard objectives add res_forge trigger
# 【v1.0.4】棱堡网格专用计分项（旧的 res_site / res_lx / res_lz / res_dx / res_dz 保留仅为兼容旧存档，已不再写入）
scoreboard objectives add res_grid dummy
scoreboard players set #global res_timer 0
scoreboard players set #global res_slow 0
# ===== 【v1.0.4】共鸣棱堡「世界坐标区块网格」参数：改这里就能调密度与概率 =====
# grid_size：每 N 个区块（16N 格）一个网格单元；越小棱堡越多（默认 8 = 每 128 格一个网格）
# separation：相邻网格候选点至少相隔 N 个区块；必须 < grid_size，否则 span=0 会出问题
# chance：每个网格单元的命中概率（0..100），所有网格单元完全一致，与玩家/传送门/尝试次数无关
scoreboard players set #grid_size res_grid 8
scoreboard players set #separation res_grid 3
scoreboard players operation #span res_grid = #grid_size res_grid
scoreboard players operation #span res_grid -= #separation res_grid
scoreboard players set #chance res_grid 80
# 哈希 / 坐标常量（实现细节，不建议改）
scoreboard players set #ha res_grid 73856093
scoreboard players set #hb res_grid 19349663
scoreboard players set #hc res_grid 83492791
scoreboard players set #salt res_grid 10387312
scoreboard players set #salt2 res_grid 4213871
scoreboard players set #mod100 res_grid 100
scoreboard players set #mod8 res_grid 8
scoreboard players set #mod64 res_grid 64
scoreboard players set #mod512 res_grid 512
scoreboard players set #c16 res_grid 16
scoreboard players set #minus1 res_grid -1
scoreboard players set #py res_grid 5
# 【v1.1.0】共鸣树簇网格参数 / 生成计数已全部移除：维度不再自动生成任何树。
# 树的唯一来源是玩家手里的 resonance:resonance_sapling（进入维度自动发放）。
tellraw @a {"text":"[共鸣之境] v1.1.1 已加载：进维度发共鸣树苗 + 骨粉；种在共鸣土上后，手持骨粉对准树苗右键，树苗消失并获得 5 个共鸣树木头 + 20 个共鸣树树叶。/function resonance:give_saplings 补领，/function resonance:diagnose 自查","color":"aqua"}
