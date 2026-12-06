# 【v1.0.4】手动补建入口：在指定世界坐标放一座棱堡（不做网格概率判定）。
# 用法（务必带 in，否则会建在主世界）：
#   /execute in resonance:resonance_realm positioned X 5 Z run function resonance:bastion_at
# 仍遵守 48 格去重与「不压传送门」；执行位置 = 建筑中心。
execute unless entity @e[type=minecraft:armor_stand,tag=res_bastion,distance=..48,limit=1] unless entity @e[type=minecraft:armor_stand,tag=res_portal,distance=..24,limit=1] run function resonance:bastion_build
