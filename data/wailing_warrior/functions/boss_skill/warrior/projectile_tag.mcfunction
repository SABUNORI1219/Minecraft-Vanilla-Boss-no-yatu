# 自分の矢以外
    execute as @s[type=arrow] at @s if entity @e[tag=boss3,distance=..2.5,limit=1,sort=nearest] run tag @s add dont_parry
# タグ付け
    tag @s add tried
# データゲット
    execute as @s[type=#wailing_warrior:motion_projectile,tag=!dont_parry,tag=!launch_Potion,nbt=!{inGround:1b}] if predicate wailing_warrior:projectile_chance run function wailing_warrior:boss_skill/warrior/invert_motion
    execute as @s[type=#wailing_warrior:power_projectile,tag=!launch_TNT] if predicate wailing_warrior:projectile_chance run function wailing_warrior:boss_skill/warrior/invert_power