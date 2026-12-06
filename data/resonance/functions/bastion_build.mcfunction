# ===== 共鸣棱堡 / Resonance Bastion =====
# 本模组原创建筑：悬浮同心回廊 + 八棱水晶主塔 + 四角斜切哨塔 + 外围晶簇台地。
# 不是原版任何结构（村庄/要塞/下界堡垒/末地城/前哨站/林地府邸/海底神殿/神殿/雪屋/矿井/废弃传送门…），
# 不使用 jigsaw / structure_block，也不引用任何 minecraft: 结构 ID。
# 维度 flat generator 的 structures 留空，所以新维度里 0 个原版结构。
# 【v1.0.4】执行位置由「世界坐标区块网格」的哈希候选点给出，与玩家 / 传送门位置无关。
# 执行位置 = 建筑中心；平台面 y=5（地形顶面 y=4），玩家站 y=6。
#
# 1) 19x19 基座 + 中央 5x5 紫珀地坪
fill ~-9 5 ~-9 ~9 5 ~9 minecraft:prismarine_bricks
fill ~-3 5 ~-3 ~3 5 ~3 minecraft:purpur_block
# 2) 一圈铁块矮护栏（呼应 10 铁块传送门），四角灵魂灯
fill ~-9 6 ~-9 ~9 6 ~-9 minecraft:iron_block
fill ~-9 6 ~9 ~9 6 ~9 minecraft:iron_block
fill ~-9 6 ~-9 ~-9 6 ~9 minecraft:iron_block
fill ~9 6 ~-9 ~9 6 ~9 minecraft:iron_block
fill ~-1 6 ~9 ~1 7 ~9 minecraft:air
setblock ~-9 7 ~-9 minecraft:soul_lantern
setblock ~9 7 ~-9 minecraft:soul_lantern
setblock ~-9 7 ~9 minecraft:soul_lantern
setblock ~9 7 ~9 minecraft:soul_lantern
# 3) 八棱主塔：三层空心，逐层收缩 7x7 -> 5x5 -> 3x3
fill ~-3 6 ~-3 ~3 9 ~3 minecraft:purpur_block hollow
fill ~-2 10 ~-2 ~2 12 ~2 minecraft:purpur_block hollow
fill ~-1 13 ~-1 ~1 14 ~1 minecraft:purpur_pillar hollow
fill ~-1 6 ~3 ~1 7 ~3 minecraft:air
setblock ~0 7 ~-3 minecraft:sea_lantern
setblock ~0 7 ~3 minecraft:sea_lantern
setblock ~-3 7 ~0 minecraft:sea_lantern
setblock ~3 7 ~0 minecraft:sea_lantern
# 4) 四角斜切哨塔（3x3 空心柱 + 顶灯）
fill ~6 6 ~6 ~8 11 ~8 minecraft:purpur_pillar hollow
fill ~-8 6 ~6 ~-6 11 ~8 minecraft:purpur_pillar hollow
fill ~6 6 ~-8 ~8 11 ~-6 minecraft:purpur_pillar hollow
fill ~-8 6 ~-8 ~-6 11 ~-6 minecraft:purpur_pillar hollow
setblock ~7 12 ~7 minecraft:sea_lantern
setblock ~-7 12 ~7 minecraft:sea_lantern
setblock ~7 12 ~-7 minecraft:sea_lantern
setblock ~-7 12 ~-7 minecraft:sea_lantern
# 5) y=10 悬空回廊：主塔连四角塔（本作的标志性造型）
fill ~3 10 ~-1 ~7 10 ~1 minecraft:iron_block
fill ~-7 10 ~-1 ~-3 10 ~1 minecraft:iron_block
fill ~-1 10 ~3 ~1 10 ~7 minecraft:iron_block
fill ~-1 10 ~-7 ~1 10 ~-3 minecraft:iron_block
#    【v1.0.6】回廊中央一格铺独立注册的共鸣木板，铁块护栏保留，铁框 + 木板路面
fill ~3 10 ~0 ~7 10 ~0 resonance:resonance_planks
fill ~-7 10 ~0 ~-3 10 ~0 resonance:resonance_planks
fill ~0 10 ~3 ~0 10 ~7 resonance:resonance_planks
fill ~0 10 ~-7 ~0 10 ~-3 resonance:resonance_planks
# 6) 塔顶悬浮共鸣水晶：信标 + 海晶灯 + 共鸣晶簇 + 末地烛
setblock ~0 15 ~0 minecraft:beacon
setblock ~0 16 ~0 minecraft:sea_lantern
setblock ~0 17 ~0 resonance:resonance_cluster
setblock ~0 18 ~0 minecraft:end_rod
# 7) 外围 4 组晶簇台地，打破「一马平川」的超平坦感
#    【v1.0.6】台地主体/脚下都用独立注册的共鸣石头与共鸣土（真方块 ID）
fill ~-13 5 ~-2 ~-11 6 ~0 resonance:resonance_stone
setblock ~-12 7 ~-1 resonance:resonance_cluster
fill ~11 5 ~-2 ~13 6 ~0 resonance:resonance_stone
setblock ~12 7 ~-1 resonance:resonance_cluster
fill ~-2 5 ~-13 ~0 6 ~-11 resonance:resonance_stone
setblock ~-1 7 ~-12 resonance:resonance_cluster
fill ~-2 5 ~11 ~0 6 ~13 resonance:resonance_stone
setblock ~-1 7 ~12 resonance:resonance_cluster
fill ~-13 4 ~-2 ~-11 4 ~0 resonance:resonance_soil
fill ~11 4 ~-2 ~13 4 ~0 resonance:resonance_soil
fill ~-2 4 ~-13 ~0 4 ~-11 resonance:resonance_soil
fill ~-2 4 ~11 ~0 4 ~13 resonance:resonance_soil
# 8) 战利品箱 + 去重标记（网格系统靠这个标记做 48 格去重，别删）
setblock ~0 6 ~0 minecraft:chest{LootTable:"resonance:chests/resonance_bastion"}
summon minecraft:armor_stand ~0 6 ~0 {Tags:["res_bastion"],Invisible:1b,Marker:1b,NoGravity:1b,Small:1b,Invulnerable:1b,Silent:1b,CustomName:'{"text":"共鸣棱堡","color":"aqua"}'}
# 9) 轻微落地音。去掉逐座聊天提示：网格一次可能命中多座，原版村庄也不会弹提示。
playsound minecraft:block.beacon.activate master @a[distance=..48] ~ ~ ~ 0.5 1.2
