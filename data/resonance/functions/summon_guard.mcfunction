# 敌对 1/4：共鸣守卫（自定义命名/装备/属性/药水的尸壳变体）
# DeathLootTable 指向本模组自己的表，因此只有我们召唤的变体掉共鸣物资，原版尸壳不受影响。
# 【v1.0.3】生成点 ~28 格（>=24 最小刷怪距离、<=48 稳在模拟距离内），y=5 落地；
# 去掉常驻标记，让原版 hostile 自身的距离 despawn 也生效（双保险）。
execute at @s run summon minecraft:husk ~28 5 ~ {Tags:["res_mob","res_hostile","res_guard"],DeathLootTable:"resonance:entities/resonance_guard",CustomName:'{"text":"共鸣守卫","color":"aqua","bold":true}',CustomNameVisible:1b,CanPickUpLoot:0b,Health:40.0f,Attributes:[{Name:"generic.maxHealth",Base:40.0d},{Name:"generic.movementSpeed",Base:0.28d}],ArmorItems:[{id:"minecraft:diamond_helmet",Count:1b},{id:"minecraft:diamond_chestplate",Count:1b},{id:"minecraft:diamond_leggings",Count:1b},{id:"minecraft:diamond_boots",Count:1b}],HandItems:[{id:"minecraft:iron_sword",Count:1b},{}],ActiveEffects:[{Id:1b,Amplifier:1b,Duration:999999,ShowParticles:0b},{Id:11b,Amplifier:0b,Duration:999999,ShowParticles:0b}]}
