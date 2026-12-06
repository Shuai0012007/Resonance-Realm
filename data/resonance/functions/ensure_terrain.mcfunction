# ===== 【v1.0.7】共鸣之境地表自愈（幂等） =====
# 背景：v1.0.6 把 flat layers 直接写成 resonance:*，一旦 Java 侧注册失败，
#       Registry.BLOCK.get(未知ID) 返回默认空气 → 4 层全空 → 只剩基岩，函数里的
#       setblock resonance:* 也全失败（建筑只剩原版方块）。
# 修复：世界生成用原版 stone/dirt 做「保底层」（一定能解析），这里把玩家周围地表
#       幂等地替换成本模组独立注册的共鸣石 / 共鸣土。注册成功时玩家所见即共鸣土；
#       注册失败时这些命令报红字，但原版地形完好，绝不会退化成只剩基岩。
# 安全性：只 replace 指定方块，绝不 replace 空气，也不动 y=5 以上的建筑与玩家放置物。
# 范围固定：玩家周围 32 格、y=1..4；每 100 刻一次 + 传送落地时一次，开销恒定。
fill ~-32 4 ~-32 ~32 4 ~32 resonance:resonance_soil replace minecraft:dirt
fill ~-32 4 ~-32 ~32 4 ~32 resonance:resonance_soil replace minecraft:grass_block
fill ~-32 4 ~-32 ~32 4 ~32 resonance:resonance_soil replace minecraft:podzol
fill ~-32 1 ~-32 ~32 3 ~32 resonance:resonance_stone replace minecraft:stone
fill ~-32 1 ~-32 ~32 3 ~32 resonance:resonance_stone replace minecraft:dirt
#
# 【v1.1.0】自动补种已移除：本函数只负责地表，树完全交给玩家手里的共鸣树苗与骨粉。
