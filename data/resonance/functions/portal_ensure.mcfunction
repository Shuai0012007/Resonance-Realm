# 目标维度落地点 64 格内已有共鸣之门则复用，否则新建（复刻原版「对面自动生成门」）
execute unless entity @e[type=minecraft:armor_stand,tag=res_portal,distance=..64,limit=1] run function resonance:portal_build
