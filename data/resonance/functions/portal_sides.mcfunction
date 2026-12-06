# 左右边框校验：门内 2 列，玩家可能站在任一列；门面可朝 X 或 Z
# X 走向（门面朝 Z）：左柱 x-1 / 右柱 x+2，或 左柱 x-2 / 右柱 x+1
execute if block ~-1 ~ ~ minecraft:iron_block if block ~2 ~ ~ minecraft:iron_block run function resonance:portal_ignite
execute if block ~-2 ~ ~ minecraft:iron_block if block ~1 ~ ~ minecraft:iron_block run function resonance:portal_ignite
# Z 走向（门面朝 X）
execute if block ~ ~ ~-1 minecraft:iron_block if block ~ ~ ~2 minecraft:iron_block run function resonance:portal_ignite
execute if block ~ ~ ~-2 minecraft:iron_block if block ~ ~ ~1 minecraft:iron_block run function resonance:portal_ignite
