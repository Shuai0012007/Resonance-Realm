# 框架校验：4 宽 5 高，玩家脚下一格与头顶上方第 3 格为铁块（上下边框）
execute if block ~ ~-1 ~ minecraft:iron_block if block ~ ~3 ~ minecraft:iron_block run function resonance:portal_sides
