# 同一刻多条分支都可能命中；已有门则跳过，避免重复生成
execute unless entity @e[type=minecraft:armor_stand,tag=res_portal,distance=..3,limit=1] run function resonance:portal_do_ignite
