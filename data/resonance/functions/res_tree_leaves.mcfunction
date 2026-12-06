# 【v1.1.0】只补树冠：树干已在、但树叶缺失时由 resonance:resonance_tree 调用。
# 全部 `replace minecraft:air`：只往空气里放树叶，绝不覆盖树干、地表、建筑或玩家放置物。
# 顺手把旧版被 5×5 树冠吞掉的 y=+4/+5 两格树干中心还原成共鸣原木（新树这里本来就是原木）。
setblock ~ ~4 ~ resonance:resonance_log
setblock ~ ~5 ~ resonance:resonance_log
fill ~-2 ~4 ~-2 ~2 ~4 ~2 resonance:resonance_leaves replace minecraft:air
fill ~-2 ~5 ~-2 ~2 ~5 ~2 resonance:resonance_leaves replace minecraft:air
fill ~-1 ~6 ~-1 ~1 ~6 ~1 resonance:resonance_leaves replace minecraft:air
fill ~-1 ~7 ~-1 ~1 ~7 ~1 resonance:resonance_leaves replace minecraft:air
fill ~ ~8 ~ ~ ~8 ~ resonance:resonance_leaves replace minecraft:air
