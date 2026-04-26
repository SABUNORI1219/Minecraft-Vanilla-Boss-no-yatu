# 置き換え
    item replace entity @s weapon.mainhand with bow{Enchantments:[{id:"power",lvl:5s},{id:"flame",lvl:1s},{id:"punch",lvl:2s}],Unbreakable:1b}
    tag @s remove weapon_replaced
# バックステップ
    execute if score @s default_cooldown_2 matches 0 run function wailing_warrior:boss_skill/default/backstep
# 固定
    tag @s add bow_replaced
# クールダウン
    scoreboard players set @s replace_cooldown 60