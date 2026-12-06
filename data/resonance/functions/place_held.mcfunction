# 【v1.0.6】便捷放置：手持任一共鸣方块时，在视线前方 3 格、y=4 放一块（也可直接右键手动放置）。
# 现在判定的是真正的方块物品 ID，不再是 CustomModelData 样品。
execute as @a[nbt={SelectedItem:{id:"resonance:resonance_log"}}] at @s anchored eyes positioned ^ ^ ^3 positioned ~ 4 ~ run setblock ~ ~ ~ resonance:resonance_log
execute as @a[nbt={SelectedItem:{id:"resonance:resonance_planks"}}] at @s anchored eyes positioned ^ ^ ^3 positioned ~ 4 ~ run setblock ~ ~ ~ resonance:resonance_planks
execute as @a[nbt={SelectedItem:{id:"resonance:resonance_leaves"}}] at @s anchored eyes positioned ^ ^ ^3 positioned ~ 4 ~ run setblock ~ ~ ~ resonance:resonance_leaves
execute as @a[nbt={SelectedItem:{id:"resonance:resonance_soil"}}] at @s anchored eyes positioned ^ ^ ^3 positioned ~ 4 ~ run setblock ~ ~ ~ resonance:resonance_soil
execute as @a[nbt={SelectedItem:{id:"resonance:resonance_stone"}}] at @s anchored eyes positioned ^ ^ ^3 positioned ~ 4 ~ run setblock ~ ~ ~ resonance:resonance_stone
execute as @a[nbt={SelectedItem:{id:"resonance:resonance_sapling"}}] at @s anchored eyes positioned ^ ^ ^3 positioned ~ 4 ~ run setblock ~ ~ ~ resonance:resonance_sapling
