# 【v1.1.0】直接发一份「共鸣树苗 + 原版骨粉」。
# 自动调用：tick.mcfunction 检测到玩家身处共鸣之境且首次进入（tag 去重，任何进入方式都覆盖）。
# 手动补领：/function resonance:give_saplings
give @s resonance:resonance_sapling 8
give @s minecraft:bone_meal 8
tag @s add res_saplings_given
tellraw @s {"text":"[共鸣之境] 已发放 8 棵共鸣树苗 + 8 份骨粉。把树苗右键种在共鸣土上，手持骨粉对准已种下的树苗右键/准心对准，即可收获 5 个共鸣树木头 + 20 个共鸣树树叶。补领：/function resonance:give_saplings","color":"aqua"}
