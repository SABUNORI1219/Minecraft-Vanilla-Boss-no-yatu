# 置き換え
    execute as @e[tag=boss3] if score @s replace_cooldown matches 1.. run scoreboard players remove @s replace_cooldown 1
    execute as @e[tag=boss3,tag=!bow_replaced] at @s if entity @e[type=#wailing_warrior:enemy_2,limit=1,sort=nearest,distance=2.6..] if score @s replace_cooldown matches 0 run function wailing_warrior:boss_skill/warrior/replace_bow
    execute as @e[tag=boss3,tag=!weapon_replaced] at @s if entity @e[type=#wailing_warrior:enemy_2,limit=1,sort=nearest,distance=..2.5] if score @s replace_cooldown matches 0 run function wailing_warrior:boss_skill/warrior/random_weapon
# 飛翔物跳ね返し
    execute as @e[type=#wailing_warrior:projectile,tag=!tried,tag=!levi_bullet] at @s if entity @e[tag=boss3,distance=..4] run function wailing_warrior:boss_skill/warrior/projectile_tag
# 射た矢がポーション効果付きになる
    execute as @e[tag=dont_parry] at @s if entity @s[tag=!got_potion] run function wailing_warrior:boss_skill/warrior/get_potion_effect
# 匠発射
    execute as @e[tag=boss3] if score @s launch_cooldown matches 1.. run scoreboard players remove @s launch_cooldown 1
    execute as @e[tag=boss3,tag=!prepared] at @s if predicate wailing_warrior:prepare_launch unless entity @e[type=#wailing_warrior:enemy_2,limit=1,sort=nearest,distance=..7.5] run function wailing_warrior:boss_skill/warrior/launch_tnt
    execute as @e[tag=boss3] at @s if score @s convert_to_bow matches 1.. run scoreboard players remove @s convert_to_bow 1
    execute as @e[tag=boss3,tag=!converted] if score @s convert_to_bow matches 0 run function wailing_warrior:boss_skill/warrior/convert_to_bow
# 匠地面に着いたら爆発
    execute as @e[tag=launch_TNT] at @s if entity @s[nbt={OnGround:1b}] run function wailing_warrior:boss_skill/warrior/creeper_land