# 【v1.1.1】共鸣树苗「骨粉收获」入口 —— 全链路零 Mixin、零 Java 改动。
#
# 调用点（两条，最终都汇到本函数）：
#   a) tick.mcfunction 每 5 刻：玩家手持 minecraft:bone_meal 时执行（主路径，100% 可靠）；
#   b) data/resonance/advancements/bone_meal_sapling.json 的隐藏进度奖励：
#      当游戏判定「手持骨粉对共鸣树苗产生了有效互动」时额外触发一次。
#
# 体感 = 鼠标准心对准已种下的共鸣树苗、手持骨粉右键 → 树苗瞬间消失 →
#        背包收到 5 个共鸣树木头 + 20 个共鸣树树叶（v1.1.1 起不再生成树方块）。
#
# 为什么用「视线扫描」代理右键：1.16.5 的通用 Block 不实现 Fertilizable，
# 骨粉对它右键返回 ActionResult.PASS —— 既不递增 minecraft.used 统计，
# 也不一定触发 item_used_on_block 进度，是一次接近静默的交互。
# 每 5 刻（0.25 秒）从眼睛沿视线扫描，玩家右键后几乎同帧命中，观感就是「右键即生效」。
#
# 射线：沿视线 0.5~5.0 格步进；每个距离检查 3 个垂直层，兼容平视 / 低头 / 略微抬头。
# res_grown 标签保证一次扫描最多触发一次，tag 在函数末尾移除。
# —— 视线 0.5 格 ——
execute anchored eyes positioned ^ ^ ^0.5 if entity @s[tag=!res_grown] if block ~ ~ ~ resonance:resonance_sapling run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^0.5 if entity @s[tag=!res_grown] if block ~ ~-1 ~ resonance:resonance_sapling positioned ~ ~-1 ~ run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^0.5 if entity @s[tag=!res_grown] if block ~ ~-2 ~ resonance:resonance_sapling positioned ~ ~-2 ~ run function resonance:sapling_hit
# —— 视线 1.0 格 ——
execute anchored eyes positioned ^ ^ ^1.0 if entity @s[tag=!res_grown] if block ~ ~ ~ resonance:resonance_sapling run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^1.0 if entity @s[tag=!res_grown] if block ~ ~-1 ~ resonance:resonance_sapling positioned ~ ~-1 ~ run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^1.0 if entity @s[tag=!res_grown] if block ~ ~-2 ~ resonance:resonance_sapling positioned ~ ~-2 ~ run function resonance:sapling_hit
# —— 视线 1.5 格 ——
execute anchored eyes positioned ^ ^ ^1.5 if entity @s[tag=!res_grown] if block ~ ~ ~ resonance:resonance_sapling run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^1.5 if entity @s[tag=!res_grown] if block ~ ~-1 ~ resonance:resonance_sapling positioned ~ ~-1 ~ run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^1.5 if entity @s[tag=!res_grown] if block ~ ~-2 ~ resonance:resonance_sapling positioned ~ ~-2 ~ run function resonance:sapling_hit
# —— 视线 2.0 格 ——
execute anchored eyes positioned ^ ^ ^2.0 if entity @s[tag=!res_grown] if block ~ ~ ~ resonance:resonance_sapling run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^2.0 if entity @s[tag=!res_grown] if block ~ ~-1 ~ resonance:resonance_sapling positioned ~ ~-1 ~ run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^2.0 if entity @s[tag=!res_grown] if block ~ ~-2 ~ resonance:resonance_sapling positioned ~ ~-2 ~ run function resonance:sapling_hit
# —— 视线 2.5 格 ——
execute anchored eyes positioned ^ ^ ^2.5 if entity @s[tag=!res_grown] if block ~ ~ ~ resonance:resonance_sapling run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^2.5 if entity @s[tag=!res_grown] if block ~ ~-1 ~ resonance:resonance_sapling positioned ~ ~-1 ~ run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^2.5 if entity @s[tag=!res_grown] if block ~ ~-2 ~ resonance:resonance_sapling positioned ~ ~-2 ~ run function resonance:sapling_hit
# —— 视线 3.0 格 ——
execute anchored eyes positioned ^ ^ ^3.0 if entity @s[tag=!res_grown] if block ~ ~ ~ resonance:resonance_sapling run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^3.0 if entity @s[tag=!res_grown] if block ~ ~-1 ~ resonance:resonance_sapling positioned ~ ~-1 ~ run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^3.0 if entity @s[tag=!res_grown] if block ~ ~-2 ~ resonance:resonance_sapling positioned ~ ~-2 ~ run function resonance:sapling_hit
# —— 视线 3.5 格 ——
execute anchored eyes positioned ^ ^ ^3.5 if entity @s[tag=!res_grown] if block ~ ~ ~ resonance:resonance_sapling run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^3.5 if entity @s[tag=!res_grown] if block ~ ~-1 ~ resonance:resonance_sapling positioned ~ ~-1 ~ run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^3.5 if entity @s[tag=!res_grown] if block ~ ~-2 ~ resonance:resonance_sapling positioned ~ ~-2 ~ run function resonance:sapling_hit
# —— 视线 4.0 格 ——
execute anchored eyes positioned ^ ^ ^4.0 if entity @s[tag=!res_grown] if block ~ ~ ~ resonance:resonance_sapling run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^4.0 if entity @s[tag=!res_grown] if block ~ ~-1 ~ resonance:resonance_sapling positioned ~ ~-1 ~ run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^4.0 if entity @s[tag=!res_grown] if block ~ ~-2 ~ resonance:resonance_sapling positioned ~ ~-2 ~ run function resonance:sapling_hit
# —— 视线 4.5 格 ——
execute anchored eyes positioned ^ ^ ^4.5 if entity @s[tag=!res_grown] if block ~ ~ ~ resonance:resonance_sapling run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^4.5 if entity @s[tag=!res_grown] if block ~ ~-1 ~ resonance:resonance_sapling positioned ~ ~-1 ~ run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^4.5 if entity @s[tag=!res_grown] if block ~ ~-2 ~ resonance:resonance_sapling positioned ~ ~-2 ~ run function resonance:sapling_hit
# —— 视线 5.0 格 ——
execute anchored eyes positioned ^ ^ ^5.0 if entity @s[tag=!res_grown] if block ~ ~ ~ resonance:resonance_sapling run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^5.0 if entity @s[tag=!res_grown] if block ~ ~-1 ~ resonance:resonance_sapling positioned ~ ~-1 ~ run function resonance:sapling_hit
execute anchored eyes positioned ^ ^ ^5.0 if entity @s[tag=!res_grown] if block ~ ~-2 ~ resonance:resonance_sapling positioned ~ ~-2 ~ run function resonance:sapling_hit
# 本次扫描结束，清标记；顺手撤销补充触发用的隐藏进度，保证下次右键还能再触发。
tag @s remove res_grown
advancement revoke @s only resonance:bone_meal_sapling
