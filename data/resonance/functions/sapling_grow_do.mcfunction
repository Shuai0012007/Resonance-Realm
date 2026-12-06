# 【v1.1.1】执行位置 = 已种下、且脚下是共鸣土的共鸣树苗方块。
#
# 实机反馈：手持骨粉对准树苗时「树苗瞬间消失，却没有长出树」。
# 根因就在旧版本函数：第一句 `setblock ~ ~ ~ minecraft:air` 无条件把树苗清成空气，
# 成树则挂在后面 `execute positioned ~ ~-1 ~ run function resonance:resonance_tree` 上；
# 1.16.5 的通用 Block 不实现 Fertilizable，骨粉右键返回 PASS、没有任何原生施肥事件兜底，
# 这条嵌套链一旦没把方块放回原坐标，玩家看到的就是「只剩消失」。
#
# 按新需求改成确定性的收获行为：树苗仍然瞬间消失，但直接把成熟产物发进背包，
# 不再调用 resonance:resonance_tree —— 不生成任何树干/树冠方块，彻底没有「冒树」的不确定性。
#   resonance:resonance_log    ×5    共鸣树木头
#   resonance:resonance_leaves ×20   共鸣树树叶
# 幂等锁：树苗一旦变成空气，本刻剩余的射线距离检查与下个 5 刻扫描都找不到
#         `resonance:resonance_sapling`，不会重复发物品；res_grown 标签是第二重保险。
setblock ~ ~ ~ minecraft:air
give @s resonance:resonance_log 5
give @s resonance:resonance_leaves 20
tellraw @s {"text":"[共鸣之境] 共鸣树苗已成熟：获得 5 个共鸣树木头 + 20 个共鸣树树叶。","color":"green"}
# 生存模式消耗 1 个原版骨粉（创造模式与原版一致，不消耗）
execute unless entity @s[gamemode=creative] run clear @s minecraft:bone_meal 1
