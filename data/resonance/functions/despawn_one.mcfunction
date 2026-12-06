# 无痕移除：先把战利品表换成空表，避免 despawn 时掉一地物品；再 kill
# 用本模组自己的空表，不引用也不覆盖任何 data/minecraft/ 文件
data merge entity @s {DeathLootTable:"resonance:empty"}
kill @s
