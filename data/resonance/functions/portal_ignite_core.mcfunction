# 由「共鸣传送门核心」方块右键调用：跳过手持检测，直接验证框架并点火
execute if block ~ ~-1 ~ minecraft:iron_block if block ~ ~3 ~ minecraft:iron_block run function resonance:portal_sides
