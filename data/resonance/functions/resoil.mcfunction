# 【v1.0.9】手动补救：把身边地表统一换成共鸣土 / 共鸣石，并顺带刷新共鸣树与树叶。
# 自动路径：传送落地 + 每 100 刻 slow_tick 都会跑，一般不需要手动执行。
#
# 守卫改成读执行者自身的 Dimension NBT：不依赖 location_check 谓词，
# 因此不会踩 1.16.5「执行位置区块未加载时 dimension 判定失败」的坑（MC-161354）。
# 主世界的草方块 / 泥土绝不会被改动；@s 不存在时（控制台执行）静默跳过。
execute if entity @s[nbt={Dimension:"resonance:resonance_realm"}] run function resonance:ensure_terrain
tellraw @s {"text":"[共鸣之境] 附近地表已按保底层替换为共鸣土 / 共鸣石（仅在共鸣之境内生效）。想种树请手持共鸣树苗右键共鸣土，再用骨粉催熟。","color":"aqua"}
