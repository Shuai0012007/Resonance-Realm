# 【v1.0.2】站门视角特效：模拟下界传送门那种「屏幕被漩涡糊住」的观感
# @s = 站在门内 40..79 刻的玩家，执行位置 at @s（含玩家朝向）。
# ^ ^ ^ 是局部坐标，调用处已 anchored eyes，粒子从眼睛出发、跟着人物朝向转 —— 和原版一致。
# 末尾的 @s 是 viewers：每个玩家只看到自己视角的漩涡，不会糊到别人屏幕上。
# 刻意不碰任何 shader / 后处理：Sodium 会替换渲染管线，改 shader 必然冲突；
# 也不使用任何 portal 粒子或音效事件，全部用女巫/诡异孢子/灵魂/龙息粒子 + 药水效果。
particle minecraft:witch ^ ^ ^0.55 0.50 0.50 0.08 0.30 14 force @s
particle minecraft:warped_spore ^ ^ ^0.85 0.60 0.60 0.08 0.20 8 force @s
particle minecraft:soul ^ ^ ^0.70 0.35 0.35 0.05 0.15 5 force @s
# 越接近传送越密，最后 20 刻加入视角扭曲（反胃）与短暗场
execute if score @s res_portal_time matches 60..79 run particle minecraft:dragon_breath ^ ^ ^0.40 0.35 0.35 0.06 0.35 10 force @s
execute if score @s res_portal_time matches 60..79 run effect give @s minecraft:nausea 2 0 true
execute if score @s res_portal_time matches 72..79 run effect give @s minecraft:blindness 2 0 true
