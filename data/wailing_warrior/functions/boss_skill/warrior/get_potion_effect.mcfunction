# タグ付け
    tag @s add got_potion
# ランダム
    summon area_effect_cloud ~ ~ ~ {Tags:["rnd_effect"]}
    execute store result score @s rnd_potion run data get entity @e[tag=rnd_effect,limit=1,sort=nearest] UUID[0]
    scoreboard players operation @s rnd_potion %= #3 rnd_potion
# 場合分け
    execute if entity @s[scores={rnd_potion=0}] run data merge entity @s {CustomPotionEffects:[{Id:9,Amplifier:0,Duration:300,ShowParticles:1b,ShowIcon:1b}]}
    execute if entity @s[scores={rnd_potion=1}] run data merge entity @s {CustomPotionEffects:[{Id:15,Amplifier:0,Duration:160,ShowParticles:1b,ShowIcon:1b}]}
    execute if entity @s[scores={rnd_potion=2}] run data merge entity @s {CustomPotionEffects:[{Id:17,Amplifier:2,Duration:300,ShowParticles:1b,ShowIcon:1b}]}
# タグ分類
    execute if entity @s[scores={rnd_potion=0}] run tag @s add effect_1
    execute if entity @s[scores={rnd_potion=1}] run tag @s add effect_2
    execute if entity @s[scores={rnd_potion=2}] run tag @s add effect_3