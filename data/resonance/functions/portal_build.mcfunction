# 自动搭建一座标准 10 铁块门（4 宽 × 5 高，四角留空，门内 2×3 空气）
# 执行位置 = 门内左下格。左右柱各 3 块 + 上下边各 2 块 = 10 块
fill ~ ~ ~ ~1 ~2 ~ minecraft:air
fill ~-1 ~ ~ ~-1 ~2 ~ minecraft:iron_block
fill ~2 ~ ~ ~2 ~2 ~ minecraft:iron_block
fill ~ ~-1 ~ ~1 ~-1 ~ minecraft:iron_block
fill ~ ~3 ~ ~1 ~3 ~ minecraft:iron_block
fill ~ ~ ~ ~1 ~2 ~ minecraft:air
summon minecraft:armor_stand ~ ~ ~ {Tags:["res_portal"],Invisible:1b,Marker:1b,NoGravity:1b,Small:1b,Invulnerable:1b,Silent:1b,CustomName:'{"text":"共鸣之门","color":"aqua"}'}
