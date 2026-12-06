# 共鸣之境 / 每刻逻辑 (v1.0.4)
# 1) 维度内常驻增益（与传送门逻辑互相独立）
execute as @a[nbt={Dimension:"resonance:resonance_realm"}] run effect give @s minecraft:speed 3 1 true
execute as @a[nbt={Dimension:"resonance:resonance_realm"}] run effect give @s minecraft:jump_boost 3 0 true
# 2) 个人计时器（维度内刷怪节奏）：每 240 刻轮换一种敌对生物，并补一波友善生物
execute as @a run scoreboard players add @s res_timer 1
execute as @a[nbt={Dimension:"resonance:resonance_realm"},scores={res_timer=240..}] at @s run function resonance:spawn_wave
execute as @a[scores={res_timer=240..}] run scoreboard players set @s res_timer 0
# 3) 全局 5 刻节拍：传送门粒子 + 骨粉催熟检测（0.25 秒一次，开销恒定）
scoreboard players add #global res_timer 1
execute if score #global res_timer matches 5.. run function resonance:portal_particles
# 【v1.1.0】手持原版骨粉的玩家，每 5 刻沿视线找一次共鸣树苗 → 催熟（函数层等价模拟）
execute if score #global res_timer matches 5.. as @a[nbt={SelectedItem:{id:"minecraft:bone_meal"}}] at @s run function resonance:sapling_bonemeal
execute if score #global res_timer matches 5.. run scoreboard players set #global res_timer 0
# 【v1.1.0】进入共鸣之境直接发一份共鸣树苗 + 骨粉：NBT 判定（实机已证实生效），tag 去重，
# 无论用传送门、/tp 还是 /execute in 进维度都会发；手动补领 /function resonance:give_saplings
execute as @a[nbt={Dimension:"resonance:resonance_realm"},tag=!res_saplings_given] run function resonance:give_saplings
# 3b) 全局 100 刻慢节拍：生物 despawn / 上限统计 / 棱堡网格扫描
scoreboard players add #global res_slow 1
execute if score #global res_slow matches 100.. run function resonance:slow_tick
execute if score #global res_slow matches 100.. run scoreboard players set #global res_slow 0
# 3c) 【v1.0.4】新维度禁止史莱姆：每刻清除共鸣之境内的史莱姆（含分裂体），不留粘液球。
#     execute in 把上下文切进维度；at @s + in_realm 谓词再对实体位置二次确认，主世界史莱姆不受影响。
execute in resonance:resonance_realm positioned 0 5 0 as @e[type=minecraft:slime] at @s if predicate resonance:in_realm run function resonance:slime_remove
# 4) 点火：手持打火石 + 站在 10 铁块门框内 + 近处没有已激活的门
execute as @a[nbt={SelectedItem:{id:"minecraft:flint_and_steel"}}] at @s unless block ~ ~ ~ minecraft:iron_block run function resonance:portal_frame_check
# 5) 站门计时（4 秒 = 80 刻，与下界传送门一致）；离开门清零
execute as @a[tag=!res_cooldown] at @s if entity @e[type=minecraft:armor_stand,tag=res_portal,distance=..1.6,limit=1] run scoreboard players add @s res_portal_time 1
execute as @a[tag=!res_cooldown] at @s unless entity @e[type=minecraft:armor_stand,tag=res_portal,distance=..1.6,limit=1] run scoreboard players set @s res_portal_time 0
# 6) 冷却：传送落地后必须走出门一次，才能再次被传送（避免在两侧来回弹）
execute as @a[tag=res_cooldown] at @s unless entity @e[type=minecraft:armor_stand,tag=res_portal,distance=..1.6,limit=1] run tag @s remove res_cooldown
# 7) 【v1.0.2】站门 40 刻起：跟随视角的紫色粒子漩涡 + 反胃扭曲 + 短暗场
# anchored eyes 让 ^ ^ ^ 从眼睛出发（默认从脚底），漩涡才会糊在视野正中
execute as @a[tag=!res_cooldown,scores={res_portal_time=40..79}] at @s anchored eyes run function resonance:portal_vision
# 8) 传送预告音（恰好第 60 刻响一次）
execute as @a[tag=!res_cooldown,scores={res_portal_time=60}] at @s run playsound minecraft:block.end_gateway.spawn master @s ~ ~ ~ 0.7 1.3
# 9) 计时满 -> 穿越
execute as @a[scores={res_portal_time=80..}] at @s run function resonance:portal_travel
# 10) 共鸣工坊触发器（/trigger res_forge）
execute as @a[scores={res_forge=1..}] run function resonance:forge
execute as @a run scoreboard players enable @s res_forge
