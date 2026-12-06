# 模拟原版 despawn / 区块卸载规则（只对带 res_mob 标签的本模组生物生效）
# 1) 128 格外无任何玩家 -> 立即无痕移除（对应原版 >128 硬 despawn / 区块卸载）
execute as @e[tag=res_mob] at @s unless entity @a[distance=..128] run function resonance:despawn_one
# 2) 32~128 格 -> 敌对生物按概率消失（原版 hostile 的随机 despawn）
execute as @e[tag=res_hostile] at @s unless entity @a[distance=..32] if predicate resonance:despawn_hostile run function resonance:despawn_one
# 3) 32~128 格 -> 友善生物极低概率消失，防止长期在不同落点累积（比原版 passive 更严格）
execute as @e[tag=res_passive] at @s unless entity @a[distance=..32] if predicate resonance:despawn_passive run function resonance:despawn_one
# 4) 刷新全局计数，供下一次生成判定使用
function resonance:res_mobcap
