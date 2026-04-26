    bossbar set minecraft:warrior visible false
    particle end_rod ~ ~-0.5 ~ 0.01 0.01 0.01 0.15 30
    particle explosion ~ ~-0.5 ~ 0.1 0.1 0.1 0.02 1
    particle sculk_soul ~ ~-0.5 ~ 0.01 0.01 0.01 0.15 50
    playsound entity.enderman.death master @a ~ ~-0.5 ~ 1 0.5
    execute as @a at @s run playsound entity.player.levelup master @s ~ ~ ~ 1 1
    execute as @a run scoreboard players operation @s received_damage_2 /= #10 received_damage_2
    execute as @a run scoreboard players operation @s gave_damage_2 /= #10 gave_damage_2
    execute as @a run scoreboard players operation @s walk_way_2 /= #100 walk_way_2
    execute as @a run scoreboard players operation @s dash_way_2 /= #100 dash_way_2
    execute as @a run scoreboard players operation @s walk_way_2 += @s dash_way_2
    tellraw @a [{"text":"--======","color":"green","bold":true},{"text":"統計","color":"green","bold":true,"underlined":true},{"text":"======--","color":"green","bold":true,"underlined":false}]
    execute as @a at @s run tellraw @s [{"text":"・死亡した回数\n   ","color":"gray"},{"score":{"name":"@s","objective":"death_2"},"color":"green","bold":true},{"text":"回","color":"green","bold":true}]
    execute as @a at @s run tellraw @s [{"text":"・残り体力\n   ","color":"gray"},{"score":{"name":"@s","objective":"player_health_2"},"color":"green","bold":true},{"text":"HP","color":"green","bold":true}]
    execute as @a at @s run tellraw @s [{"text":"・受けた総ダメージ\n   ","color":"gray"},{"score":{"name":"@s","objective":"received_damage_2"},"color":"green","bold":true},{"text":"ダメージ","color":"green","bold":true}]
    execute as @a at @s run tellraw @s [{"text":"・与えた総ダメージ\n   ","color":"gray"},{"score":{"name":"@s","objective":"gave_damage_2"},"color":"green","bold":true},{"text":"ダメージ","color":"green","bold":true}]
    execute as @a at @s run tellraw @s [{"text":"・盾を使用した回数\n   ","color":"gray"},{"score":{"name":"@s","objective":"used_shield_2"},"color":"green","bold":true},{"text":"回","color":"green","bold":true}]
    execute as @a at @s run tellraw @s [{"text":"・ステーキを食べた回数\n   ","color":"gray"},{"score":{"name":"@s","objective":"used_steak_2"},"color":"green","bold":true},{"text":"回","color":"green","bold":true}]
    execute as @a at @s run tellraw @s [{"text":"・総移動距離\n   ","color":"gray"},{"score":{"name":"@s","objective":"walk_way_2"},"color":"green","bold":true},{"text":"m","color":"green","bold":true}]
    execute as @a at @s run tellraw @s {"text":"※ダメージ及び残り体力はハート単位ではなく数字単位","color":"red"}
    execute as @a at @s run tellraw @s {"text":"※プレイヤーの弓矢のダメージは計算されていません","color":"red"}
    tellraw @a [{"text":"⚔ 嘆きの戦士 ⚔","color":"dark_aqua","bold":true},{"text":"を討伐しました！","color":"green","bold":false}]
    kill @s