# 每 100 刻（5 秒）执行一次：生物维护 + 世界坐标区块网格棱堡扫描
# 100 刻既能贴近原版 despawn 的随机检查节奏，也把命令开销压到最低。
#
# 关键坑：#minecraft:tick 函数标签由服务器执行，默认上下文在【主世界】，
# 直接写 @e 会选不到共鸣之境里的实体，所以一律用维度内玩家作锚点 at @s。
# limit=1 保证生物维护每 100 刻只跑一次；网格扫描则按玩家各自执行（同一候选点靠标记去重，不会重复生成）。
execute as @a[nbt={Dimension:"resonance:resonance_realm"},limit=1] at @s run function resonance:res_mob_maintenance
# 【v1.0.4】按世界坐标网格扫描 3x3 个网格单元，取代旧的「玩家累计位移 128 格 + 35% 随机」
execute as @a[nbt={Dimension:"resonance:resonance_realm"}] at @s run function resonance:bastion_scan
# 【v1.0.7】地表自愈：幂等替换保底层（共鸣土 / 共鸣石），不自动生成任何树。
execute as @a[nbt={Dimension:"resonance:resonance_realm"}] at @s run function resonance:ensure_terrain
