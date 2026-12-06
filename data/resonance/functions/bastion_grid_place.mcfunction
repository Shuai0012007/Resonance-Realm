# 执行位置 = 网格候选点（at 探针），@s = 探针。
# 1) 必须在某个玩家 96 格内：函数只能 fill / setblock 已加载区块
#    （1.16.5 默认 view-distance=10 即 160 格；建筑本身再占 ±16 格，96 格仍很安全。
#     若服务器把 view-distance 调到 6 以下，把这里的 96 改回 64~80）
# 2) 不与任何玩家 32 格内：不会贴着脸凭空冒出一座建筑
# 3) 不压在传送门上：不埋掉落地的 10 铁块门
# 4) 48 格内已有棱堡标记则跳过：坐标是确定性的，同一处不会被反复生成
execute if entity @a[distance=..96,limit=1] unless entity @a[distance=..32,limit=1] unless entity @e[type=minecraft:armor_stand,tag=res_portal,distance=..24,limit=1] unless entity @e[type=minecraft:armor_stand,tag=res_bastion,distance=..48,limit=1] run function resonance:bastion_build
