# 【v1.1.0】共鸣树实体搭建 —— 成熟后只由「共鸣原木 + 共鸣树叶」构成。
# 全部使用本模组独立注册的方块 ID（真 Registry.BLOCK 条目），不引用任何 minecraft:oak* 数据。
#
# 与 v1.0.8 的差别：去掉了树顶树苗、树旁幼株、树根两块共鸣石这些装饰，
# 让「树苗 → 催熟 → 原木 + 树叶」和原版树木的构成一致；树形仍由本项目函数自己定义
# （不是 minecraft:oak / trees_forest 等原版 configured feature）。
# 所有树冠一律 `replace minecraft:air`：只往空气里放，中心原木完整保留，
# 也不覆盖棱堡、门框与玩家放置物。
# 执行位置 = 树根地表方块（共鸣土 y=4）；树干 y=+1..+5，树冠 y=+4..+8。
# 1) 根部：只把脚下 1 格统一成共鸣土（对齐原版 force_dirt 的粒度，不铺 3×3）
setblock ~ ~ ~ resonance:resonance_soil
# 2) 树干：5 格共鸣原木
fill ~ ~1 ~ ~ ~5 ~ resonance:resonance_log
# 3) 树冠：球状分层收缩，只填空气，中心原木完整保留
fill ~-2 ~4 ~-2 ~2 ~4 ~2 resonance:resonance_leaves replace minecraft:air
fill ~-2 ~5 ~-2 ~2 ~5 ~2 resonance:resonance_leaves replace minecraft:air
fill ~-1 ~6 ~-1 ~1 ~6 ~1 resonance:resonance_leaves replace minecraft:air
fill ~-1 ~7 ~-1 ~1 ~7 ~1 resonance:resonance_leaves replace minecraft:air
fill ~ ~8 ~ ~ ~8 ~ resonance:resonance_leaves replace minecraft:air
