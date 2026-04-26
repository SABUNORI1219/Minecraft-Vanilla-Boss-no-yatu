#cooldown
execute as @e[tag=boss3] if score @s default_cooldown_2 matches 1.. run scoreboard players remove @s default_cooldown_2 1
#pounce
execute as @e[tag=boss3] at @s if entity @e[type=#wailing_warrior:enemy_2,distance=2.5..4] if predicate wailing_warrior:default_skill_2 run function wailing_warrior:boss_skill/default/pounce
#backstep
execute as @e[tag=boss3] at @s if entity @e[type=#wailing_warrior:enemy_2,distance=..2] if predicate wailing_warrior:default_skill_2 run function wailing_warrior:boss_skill/default/backstep