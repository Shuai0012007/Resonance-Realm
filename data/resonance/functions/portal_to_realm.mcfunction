# 主世界 -> 共鸣之境。坐标 1:1，不做 8 倍缩放
effect give @s minecraft:slow_falling 6 0 true
# 用最简形式跨维度传送：不依赖任何实体选择器。
# 旧版写成 execute in ... positioned ... at @e[tag=res_portal] run tp，一旦目标维度里
# 找不到门标记，整条命令静默不执行，但后面的 tellraw 照样报成功 —— 第二个隐患。
execute in resonance:resonance_realm run tp @s ~ 5 ~
# 只有真的到了目标维度才继续；否则明确报红字，绝不假装成功
execute if entity @s[nbt={Dimension:"resonance:resonance_realm"}] run function resonance:portal_arrive_realm
# 失败时解除冷却，否则维度修好后玩家站在门里也不会重试
execute unless entity @s[nbt={Dimension:"resonance:resonance_realm"}] run tag @s remove res_cooldown
execute unless entity @s[nbt={Dimension:"resonance:resonance_realm"}] run tellraw @s {"text":"[共鸣之境] 传送失败：维度 resonance:resonance_realm 未加载。请把本 mod 放进 mods/ 后【新建存档】或【退出并重新打开世界】（维度只在世界加载时读取，/reload 无效）。用 /function resonance:diagnose 自查。","color":"red"}
