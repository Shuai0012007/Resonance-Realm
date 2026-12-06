# 引燃：清掉打火石可能点出的火，门内保持空气，生成共鸣之门标记
fill ~-1 ~ ~-1 ~1 ~2 ~1 minecraft:air replace minecraft:fire
fill ~-1 ~ ~-1 ~1 ~2 ~1 minecraft:air replace minecraft:soul_fire
summon minecraft:armor_stand ~ ~ ~ {Tags:["res_portal"],Invisible:1b,Marker:1b,NoGravity:1b,Small:1b,Invulnerable:1b,Silent:1b,CustomName:'{"text":"共鸣之门","color":"aqua"}'}
playsound minecraft:block.beacon.activate master @a[distance=..16] ~ ~ ~ 1 1.2
playsound minecraft:block.conduit.activate master @a[distance=..16] ~ ~ ~ 0.6 0.8
tellraw @s {"text":"[共鸣之境] 传送门已引燃！站在门内约 4 秒即可穿越（视角会逐渐被共鸣漩涡覆盖）。","color":"aqua"}
