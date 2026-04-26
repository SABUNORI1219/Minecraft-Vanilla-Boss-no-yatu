particle cloud ~ ~ ~ 0.3 0.3 0.3 0.1 10
playsound entity.horse.jump master @a ~ ~ ~ 1 1
data modify entity @s Motion set from entity @e[tag=move2,limit=1,sort=nearest] Pos
kill @e[tag=move2]
data modify entity @s Motion[1] set value 0.4
scoreboard players set @s default_cooldown_2 30