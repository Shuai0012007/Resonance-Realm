# 统计当前存在的共鸣生物数量。if entity 的 result = 匹配实体数，store 直接存进计分板。
# 上限（可在 spawn_wave / spawn_passives 的 matches 里改）：
#   #hostile <= 24   #passive <= 10   #total <= 28
execute store result score #hostile res_cap if entity @e[tag=res_hostile]
execute store result score #passive res_cap if entity @e[tag=res_passive]
execute store result score #total res_cap if entity @e[tag=res_mob]
