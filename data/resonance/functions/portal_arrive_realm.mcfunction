# @s 已经真的身处共鸣之境（维度校验通过后才调用）
# 落地点 64 格内复用已有门，否则自动新建一座 10 铁块门（复刻原版「对面自动生成门」）
execute at @s run function resonance:portal_ensure
# 对齐到门内。此时上下文自然就在目标维度，不再需要 execute in ... at @e 的复合写法
execute at @s at @e[type=minecraft:armor_stand,tag=res_portal,distance=..64,limit=1,sort=nearest] run tp @s ~ ~ ~
# 【v1.0.2】落地余韵：紫色粒子爆一下 + 低频嗡鸣，配合 travel 里给的反胃/暗场做画面淡出
execute at @s run particle minecraft:witch ~ ~1 ~ 1.2 1.2 1.2 0.15 30 force
execute at @s run particle minecraft:dragon_breath ~ ~1 ~ 0.8 0.8 0.8 0.10 14 force
playsound minecraft:block.conduit.activate master @s ~ ~ ~ 0.5 1.4
# 进维度时补一小群友善生物（内部有 40 格 limit，不会堆叠）
execute at @s run function resonance:spawn_passives
# 【v1.0.4】落地即按世界坐标网格扫描一次；不再在传送门旁 40 格「保底」放一座棱堡。
# 棱堡属于哪个网格由坐标决定，探索到那儿才会遇到它。
function resonance:bastion_first
# 【v1.0.7】落地瞬间把保底层换成共鸣土 / 共鸣石
execute at @s run function resonance:ensure_terrain
# 【v1.1.0】共鸣树苗 + 骨粉由 tick.mcfunction 在检测到玩家进入维度时直接发放
tellraw @s {"text":"[共鸣之境] 已抵达。另一侧已自动生成返回传送门，附近已补一群共鸣生物。共鸣棱堡按世界坐标网格散布，探索时会陆续遇到。先走出门解除冷却，再站回去即可返回。","color":"aqua"}
