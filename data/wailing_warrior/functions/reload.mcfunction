say データパック(嘆きの戦士)をリロードしました
# ボスデータ用
scoreboard objectives add warrior_health dummy
scoreboard objectives add default_cooldown_2 dummy
scoreboard objectives add potion_cooldown dummy
scoreboard objectives add launch_cooldown dummy
scoreboard objectives add convert_to_bow dummy
scoreboard objectives add replace_weapon dummy
scoreboard players set #2 replace_weapon 2
scoreboard objectives add replace_cooldown dummy
scoreboard objectives add rnd_potion dummy
scoreboard players set #3 rnd_potion 3
bossbar add minecraft:warrior "a"
bossbar set minecraft:warrior color purple
bossbar set minecraft:warrior style notched_10
bossbar set minecraft:warrior max 1000
# 統計用
scoreboard objectives add used_shield_2 minecraft.used:minecraft.shield
scoreboard objectives add death_2 deathCount
scoreboard objectives add player_health_2 health
scoreboard objectives add received_damage_2 minecraft.custom:minecraft.damage_taken
scoreboard objectives add gave_damage_2 minecraft.custom:minecraft.damage_dealt
scoreboard objectives add used_steak_2 minecraft.used:minecraft.cooked_beef
scoreboard objectives add walk_way_2 minecraft.custom:minecraft.walk_one_cm
scoreboard objectives add dash_way_2 minecraft.custom:minecraft.sprint_one_cm
scoreboard players set #10 received_damage_2 10
scoreboard players set #10 gave_damage_2 10
scoreboard players set #100 walk_way_2 100
scoreboard players set #100 dash_way_2 100
# 読み込み用
forceload add 0 0 0 0