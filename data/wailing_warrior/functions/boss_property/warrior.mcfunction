#ボスと同時に死
execute as @e[tag=boss4] at @s unless entity @e[tag=boss3] run function wailing_warrior:death_boss/warrior
#ボスバー変動
execute as @e[tag=boss3] store result score @s warrior_health run data get entity @s Health 1
execute as @e[tag=boss3] at @s store result bossbar minecraft:warrior value run data get entity @s Health 1
execute as @e[tag=boss3] at @s run bossbar set minecraft:warrior name [{"text":"⚔ 嘆きの戦士 ⚔ ","color":"dark_aqua","bold":true},{"text":"- ","color":"gray","bold":false},{"text":"< ","color":"dark_purple","bold":false},{"score":{"name":"@s","objective":"warrior_health"},"color":"gray","bold":false},{"text":"/","color":"gray","bold":false},{"text":"1000","color":"gray","bold":false},{"text":" >","color":"dark_purple","bold":false}]