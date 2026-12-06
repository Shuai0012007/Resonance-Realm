# 【v1.0.4 已弃用】旧的「玩家 40 格外 4 个方位轮换」放置逻辑已删除。
# 这正是「建筑都堆在玩家 / 传送门附近」的根源；现在选址由世界坐标网格决定。
execute as @a[nbt={Dimension:"resonance:resonance_realm"},limit=1] at @s run function resonance:bastion_scan
