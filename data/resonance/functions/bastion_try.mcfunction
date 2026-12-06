# 【v1.0.4 兼容入口】旧的「35% predicate 尝试」已废除，转发到世界坐标网格扫描。
# 现在概率只由 (gx,gz) 的哈希与 #chance 决定，和调用次数无关。
execute as @a[nbt={Dimension:"resonance:resonance_realm"},limit=1] at @s run function resonance:bastion_scan
