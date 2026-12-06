clear @s minecraft:prismarine_shard{CustomModelData:7302} 3
clear @s minecraft:diamond_sword 1
give @s minecraft:diamond_sword{CustomModelData:7303,display:{Name:'{"text":"共鸣之刃","color":"aqua","italic":false}'},Enchantments:[{id:"minecraft:sharpness",lvl:5s},{id:"minecraft:unbreaking",lvl:3s},{id:"minecraft:looting",lvl:2s}]} 1
tellraw @s {"text":"[共鸣工坊] 共鸣之刃 已锻成。","color":"green"}
