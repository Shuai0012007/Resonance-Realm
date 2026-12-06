# 入门物资：10 铁块 + 打火石 + 共鸣传送门核心 + 锻造材料
give @s minecraft:iron_block 10
give @s minecraft:flint_and_steel{CustomModelData:7301,display:{Name:'{"text":"共鸣火花","color":"aqua","italic":false}'}} 1
give @s resonance:resonance_portal_core 1
give @s minecraft:iron_ingot{CustomModelData:7306,display:{Name:'{"text":"共鸣晶锭","color":"aqua","italic":false}'}} 6
give @s minecraft:prismarine_shard{CustomModelData:7302,display:{Name:'{"text":"共鸣碎片","color":"aqua","italic":false}'}} 3
tellraw @s {"text":"[共鸣之境] 用 10 个铁块搭 4×5 门框（四角留空），手持打火石走进门框引燃；共鸣传送门核心为独立注册的装饰方块（jar 版右键不点火，点火请手持打火石走进铁框）。","color":"aqua"}
