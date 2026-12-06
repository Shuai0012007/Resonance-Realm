# 【v1.0.4】手动 / 落地入口：立刻按世界坐标网格扫描一次（3x3 网格单元）
# 不再是「首次进维度就在传送门旁 40 格保底放一座」；
# 仍然走同一套确定性坐标哈希、同一个 #chance、同样的去重 / 避让玩家 / 避让传送门判定。
# 锚定维度内玩家，保证从聊天栏手动 /function 时探针也生成在共鸣之境、而不是主世界。
execute as @a[nbt={Dimension:"resonance:resonance_realm"},limit=1] at @s run function resonance:bastion_scan
