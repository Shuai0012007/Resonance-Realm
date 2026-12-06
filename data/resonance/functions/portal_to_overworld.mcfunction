# 共鸣之境 -> 主世界。对称机制，同样走传送门
effect give @s minecraft:slow_falling 8 0 true
execute in minecraft:overworld run tp @s ~ 64 ~
execute if entity @s[nbt={Dimension:"minecraft:overworld"}] run function resonance:portal_arrive_overworld
execute unless entity @s[nbt={Dimension:"minecraft:overworld"}] run tag @s remove res_cooldown
execute unless entity @s[nbt={Dimension:"minecraft:overworld"}] run tellraw @s {"text":"[共鸣之境] 返回失败：玩家未回到主世界。用 /function resonance:diagnose 自查。","color":"red"}
