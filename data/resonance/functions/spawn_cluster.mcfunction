# 【v1.0.6】在面前放置独立注册的共鸣晶簇（真方块 ID，不再是音符盒状态变体）
execute at @s run setblock ^ ^ ^2 resonance:resonance_cluster
tellraw @s {"text":"[共鸣之境] 共鸣晶簇 已放置（独立注册方块 + 原创模型/贴图）。","color":"aqua"}
