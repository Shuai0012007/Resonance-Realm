# 【v1.1.1】执行位置 = 射线命中的共鸣树苗方块。
# 守卫：树苗脚下必须是本模组独立注册的共鸣土，即「已种下去的树苗」。
#   · 主世界 / 下界 / 末地：脚下是草/土/岩 → 不触发（只认种在共鸣土上的）；
#   · 棱堡台地 / 门框 / 玩家建筑上的装饰方块 → 自动跳过；
#   · 方块注册失败时地表仍是原版泥土 → 静默跳过，不刷红字。
execute if entity @s[tag=!res_grown] if block ~ ~-1 ~ resonance:resonance_soil run function resonance:sapling_grow
