clear @s minecraft:prismarine_shard{CustomModelData:7302} 3
clear @s minecraft:diamond_pickaxe 1
give @s minecraft:diamond_pickaxe{CustomModelData:7304,display:{Name:'{"text":"共鸣镐","color":"aqua","italic":false}'},Enchantments:[{id:"minecraft:efficiency",lvl:5s},{id:"minecraft:fortune",lvl:3s},{id:"minecraft:unbreaking",lvl:3s}]} 1
tellraw @s {"text":"[共鸣工坊] 共鸣镐 已锻成。","color":"green"}
