# @s = 站在已激活门内满 80 刻的玩家
scoreboard players set @s res_portal_time 0
tag @s add res_cooldown
playsound minecraft:entity.enderman.teleport master @a ~ ~ ~ 1 1.2
playsound minecraft:block.end_gateway.spawn master @s ~ ~ ~ 1.0 0.9
# 【v1.0.2】落地后残留一小段视角扭曲 + 暗场，模拟原版穿越后画面淡出
effect give @s minecraft:nausea 3 0 true
effect give @s minecraft:blindness 2 0 true
# v1.0.1 修复：先把「出发维度」快照进计分板，再按快照分支。
# 旧版是连续两条 Dimension NBT 判断：第一条把玩家送进维度后，第二条会立刻成立，
# 同一刻又把人送回主世界 —— 表现为「提示传送成功，人却还在主世界」。
# 计分板在传送后不会随维度变化，因此两个分支天然互斥。
scoreboard players set @s res_dir 0
execute if entity @s[nbt={Dimension:"minecraft:overworld"}] run scoreboard players set @s res_dir 1
execute if entity @s[nbt={Dimension:"resonance:resonance_realm"}] run scoreboard players set @s res_dir 2
execute if score @s res_dir matches 1 run function resonance:portal_to_realm
execute if score @s res_dir matches 2 run function resonance:portal_to_overworld
execute if score @s res_dir matches 0 run tellraw @s {"text":"[共鸣之境] 传送未执行：你不在主世界或共鸣之境。本模组传送门只在这两个维度之间生效。","color":"yellow"}
