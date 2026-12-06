# 共鸣工坊：/trigger res_forge 消耗 3 个共鸣碎片 + 对应钻石工具升级
scoreboard players set @s res_forge 0
execute store result score @s res_tmp run clear @s minecraft:prismarine_shard{CustomModelData:7302} 0
execute if score @s res_tmp matches 3.. if entity @s[nbt={Inventory:[{id:"minecraft:diamond_sword"}]}] run function resonance:forge_blade
execute if score @s res_tmp matches 3.. if entity @s[nbt={Inventory:[{id:"minecraft:diamond_pickaxe"}]}] run function resonance:forge_pickaxe
execute if score @s res_tmp matches 3.. if entity @s[nbt={Inventory:[{id:"minecraft:diamond_axe"}]}] run function resonance:forge_axe
tellraw @s {"text":"[共鸣工坊] 配方：3×共鸣碎片 + 钻石剑/镐/斧 -> 共鸣之刃 / 共鸣镐 / 共鸣战斧","color":"aqua"}
