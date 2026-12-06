# 友善生物：先过 mob cap（友善 <=10、总数留出 3 只余量），再看 40 格局部密度
# 1.16.5 没有 return 命令，所以用 unless 转发到真正的生成函数
function resonance:res_mobcap
execute if score #total res_cap matches ..24 if score #passive res_cap matches ..7 unless entity @e[tag=res_passive,distance=..40,limit=1] run function resonance:spawn_passives_do
