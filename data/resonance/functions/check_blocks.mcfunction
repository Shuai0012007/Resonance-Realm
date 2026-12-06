# ===== 【v1.0.7】/function resonance:check_blocks —— 复检方块是否真的注册 =====
# 用 minecraft:air 做反向判断，避免把未知的 resonance: ID 再次写进 if block 里。
# 注册失败时 setblock 会在聊天里报红字；下面会给出明确的排查指引。
setblock 0 200 0 resonance:resonance_soil
execute unless block 0 200 0 minecraft:air run tellraw @s {"text":"[共鸣之境] ✓ 共鸣方块注册成功：Registry.BLOCK 可解析 resonance:resonance_soil，地表自愈会正常生效","color":"green"}
execute if block 0 200 0 minecraft:air run tellraw @s {"text":"[共鸣之境] ✗ 共鸣方块未注册！请查看 latest.log 里 [ResonanceRealm/Blocks] 开头的行（会写明是哪一步失败）。维度地表已用原版 stone/dirt 保底，不会只剩基岩。","color":"red"}
setblock 0 200 0 minecraft:air
