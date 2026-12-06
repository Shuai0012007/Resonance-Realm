# 共鸣粒子（每 5 刻一次）。刻意不用任何原版传送门粒子
# 同样因为函数标签默认在主世界执行，这里用玩家作锚点切进其所在维度：
# 主世界的门和共鸣之境里的返回门都能显示粒子，distance=..8 只渲染附近的门
execute as @a at @s as @e[type=minecraft:armor_stand,tag=res_portal,distance=..8] at @s run particle minecraft:witch ~0.5 ~1 ~ 0.8 1.2 0.12 0.02 10 force
execute as @a at @s as @e[type=minecraft:armor_stand,tag=res_portal,distance=..8] at @s run particle minecraft:soul_fire_flame ~0.5 ~1.2 ~ 0.8 1.0 0.12 0.01 4 force
