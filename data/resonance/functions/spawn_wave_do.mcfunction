# 生成点全部落在玩家 24~48 格环形带内：
#   >=24 格 = 原版刷怪最小距离（不会贴脸生成）
#   <=48 格 = 远小于 1.16.5 默认模拟距离（view-distance 10 -> 160 格），稳稳在已加载区块内
# y 一律用绝对坐标，避免玩家站在城堡高处时把生物刷到天上
execute if score @s res_wave matches 1 at @s run function resonance:summon_guard
execute if score @s res_wave matches 2 at @s run function resonance:summon_phantom
execute if score @s res_wave matches 3 at @s run function resonance:summon_blaze
execute if score @s res_wave matches 4 at @s run function resonance:summon_pillager
