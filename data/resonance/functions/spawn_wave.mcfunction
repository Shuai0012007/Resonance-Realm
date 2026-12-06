# @s = 共鸣之境内的玩家，at @s。每 240 刻轮换一种敌对生物；第 1 轮额外补友善生物
# 【v1.0.3】先刷新计数，再按 mob cap 判定；满了就静默跳过（与原版「超过上限停止生成」一致）
function resonance:res_mobcap
scoreboard players add @s res_wave 1
execute if score @s res_wave matches 5.. run scoreboard players set @s res_wave 1
# 敌对 <=24、总 <=28 才允许生成 1 只
execute if score #total res_cap matches ..27 if score #hostile res_cap matches ..23 run function resonance:spawn_wave_do
execute if score @s res_wave matches 1 run function resonance:spawn_passives
