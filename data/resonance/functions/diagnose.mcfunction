# /function resonance:diagnose —— 传送失败时自查
tellraw @s ["",{"text":"[共鸣之境] 你当前的维度: ","color":"aqua"},{"nbt":"Dimension","entity":"@s","color":"yellow"}]
execute at @s if entity @e[type=minecraft:armor_stand,tag=res_portal,distance=..4,limit=1] run tellraw @s {"text":"[共鸣之境] 附近 4 格内有已激活的共鸣之门 ✓","color":"green"}
execute at @s unless entity @e[type=minecraft:armor_stand,tag=res_portal,distance=..4,limit=1] run tellraw @s {"text":"[共鸣之境] 附近 4 格内没有门标记（需先点火）。","color":"yellow"}
# 若维度未加载，下面这条会在聊天里报红错；能正常显示绿色文字即说明维度已注册
execute in resonance:resonance_realm run tellraw @s {"text":"[共鸣之境] 维度 resonance:resonance_realm 可解析 ✓","color":"green"}
execute at @s if entity @e[tag=res_mob,distance=..48,limit=1] run tellraw @s {"text":"[共鸣之境] 附近 48 格内已有共鸣生物（友善 + 敌对）✓ 击杀会掉共鸣物资","color":"green"}
execute at @s unless entity @e[tag=res_mob,distance=..48,limit=1] run tellraw @s {"text":"[共鸣之境] 附近暂无共鸣生物；可用 /function resonance:spawn_wave 或 spawn_passives 生成。","color":"yellow"}
# 【v1.0.3】生物上限与建筑自查
function resonance:res_mobcap
tellraw @s ["",{"text":"[共鸣之境] 生物上限：敌对 ","color":"aqua"},{"score":{"name":"#hostile","objective":"res_cap"},"color":"yellow"},{"text":"/24  友善 ","color":"aqua"},{"score":{"name":"#passive","objective":"res_cap"},"color":"yellow"},{"text":"/10  总计 ","color":"aqua"},{"score":{"name":"#total","objective":"res_cap"},"color":"yellow"},{"text":"/28","color":"aqua"}]
execute at @s if entity @e[type=minecraft:armor_stand,tag=res_bastion,distance=..160,limit=1] run tellraw @s {"text":"[共鸣之境] 160 格内已有共鸣棱堡 ✓（本模组原创建筑）","color":"green"}
execute at @s unless entity @e[type=minecraft:armor_stand,tag=res_bastion,distance=..160,limit=1] run tellraw @s {"text":"[共鸣之境] 附近暂无棱堡：继续探索新区块，或 /function resonance:bastion_first 立刻扫描一次网格。","color":"yellow"}
tellraw @s ["",{"text":"[共鸣之境] 棱堡网格：每 ","color":"aqua"},{"score":{"name":"#grid_size","objective":"res_grid"},"color":"yellow"},{"text":" 区块一个网格，命中率 ","color":"aqua"},{"score":{"name":"#chance","objective":"res_grid"},"color":"yellow"},{"text":"%；维度内不自动生成共鸣树","color":"aqua"}]
tellraw @s {"text":"[共鸣之境] 独立注册方块：共鸣原木 / 木板 / 树叶 / 共鸣土 / 共鸣石头 / 共鸣树苗（真 Registry ID，原创贴图/模型/战利品表；/function resonance:give_blocks 领取）","color":"green"}
tellraw @s {"text":"[共鸣之境] 地表：原版 stone/dirt 保底层 + 自动替换（ensure_terrain）→ 共鸣土/共鸣石；/function resonance:resoil 可手动补","color":"green"}
tellraw @s {"text":"[共鸣之境] 共鸣树：自动树林已停用；进维度发 8 棵共鸣树苗 + 8 份骨粉，右键种在共鸣土上，手持骨粉对准已种下的树苗右键即可收获 5 共鸣树木头 + 20 共鸣树树叶（树苗消失，不再生成树方块）","color":"green"}
tellraw @s {"text":"[共鸣之境] 树苗没发？/function resonance:give_saplings 补领；调试用一键生成树方块 /function resonance:plant_tree；方块注册复检 /function resonance:check_blocks","color":"yellow"}
function resonance:check_blocks
tellraw @s {"text":"[共鸣之境] 维度内史莱姆：已禁止（每刻清除，含分裂体，不掉粘液球）；主世界 / 下界不受影响","color":"green"}
tellraw @s {"text":"[共鸣之境] 若上一条是红色报错 / 没出现绿色 ✓：说明维度未加载，请新建存档或退出重开世界。","color":"gray"}
