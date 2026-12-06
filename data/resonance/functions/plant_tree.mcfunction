# 【v1.1.0】便捷命令：手持共鸣树苗时，在视线前方 3 格地面直接生成一棵完整共鸣树。
# 【v1.1.1 注】这是独立的调试/便捷命令：它仍会生成一棵完整共鸣树方块。
# 正常玩法是「右键种树苗 → 手持骨粉对准 → 树苗消失、直接收 5 共鸣树木头 + 20 共鸣树树叶」，
# 那条路径在 sapling_grow_do.mcfunction，不会再长树方块。
execute as @a[nbt={SelectedItem:{id:"resonance:resonance_sapling"}}] at @s anchored eyes positioned ^ ^ ^3 positioned ~ 4 ~ run function resonance:resonance_tree
