# 敌对 2/4：共鸣幻翼（飞行，俯冲攻击）。40 格斜向、y=9 留出飞行高度
execute at @s run summon minecraft:phantom ~-32 9 ~24 {Tags:["res_mob","res_hostile","res_phantom"],DeathLootTable:"resonance:entities/resonance_phantom",CustomName:'{"text":"共鸣幻翼","color":"light_purple","bold":true}',CustomNameVisible:1b,Size:2,Health:30.0f,Attributes:[{Name:"generic.maxHealth",Base:30.0d}]}
