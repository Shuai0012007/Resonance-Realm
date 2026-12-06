# @s 已经真的身处主世界
execute at @s run function resonance:portal_ensure
execute at @s at @e[type=minecraft:armor_stand,tag=res_portal,distance=..64,limit=1,sort=nearest] run tp @s ~ ~ ~
execute at @s run particle minecraft:witch ~ ~1 ~ 1.0 1.0 1.0 0.12 20 force
playsound minecraft:block.end_gateway.spawn master @s ~ ~ ~ 0.7 1.1
tellraw @s {"text":"[共鸣之境] 已返回主世界。先走出门解除冷却，之后可再次穿越。","color":"aqua"}
