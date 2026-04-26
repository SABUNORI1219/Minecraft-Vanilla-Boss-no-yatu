# random
    summon area_effect_cloud ~ ~ ~ {Tags:["rnd_weapon"]}
    execute store result score @s replace_weapon run data get entity @e[tag=rnd_weapon,limit=1,sort=nearest] UUID[0]
    scoreboard players operation @s replace_weapon %= #2 replace_weapon
# 場合分け
    execute as @e[scores={replace_weapon=0}] run item replace entity @s weapon.mainhand with netherite_axe{Enchantments:[{id:"sharpness",lvl:5s}],Unbreakable:1b}
    execute as @e[scores={replace_weapon=1}] run item replace entity @s weapon.mainhand with trident{Enchantments:[{id:"frost_walker",lvl:2s}],Unbreakable:1b}
# とびかかり
    execute if score @s default_cooldown_2 matches 0 run function wailing_warrior:boss_skill/default/pounce
# タグ除去
    tag @s remove bow_replaced
# 固定
    tag @s add weapon_replaced
# クールダウン
    scoreboard players set @s replace_cooldown 60 