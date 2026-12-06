# 【v1.0.4 已弃用】旧的「累计位移 128 格才触发一次」追踪；改为世界坐标网格扫描。
# 现在原地挂机不会冒出新建筑，探索到新网格才会遇到本就属于那里的棱堡。
execute as @a[nbt={Dimension:"resonance:resonance_realm"},limit=1] at @s run function resonance:bastion_scan
