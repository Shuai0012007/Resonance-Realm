# 【v1.1.1】执行位置 = 共鸣树苗方块。骨粉生效反馈 + 触发概率判定。
# 保留原版骨粉的 happy_villager 绿色粒子；概率写在 predicates/sapling_bonemeal_chance.json，
# 默认 1.0（对准即稳定收获）。通过后进入 sapling_grow_do：树苗消失 → 发 5 原木 + 20 树叶。
tag @s add res_grown
particle minecraft:happy_villager ~ ~0.5 ~ 0.30 0.30 0.30 0.05 12
execute if predicate resonance:sapling_bonemeal_chance run function resonance:sapling_grow_do
