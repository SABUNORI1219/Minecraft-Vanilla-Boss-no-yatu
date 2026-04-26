# 発射準備
    tag @s remove converted
    execute facing entity @p feet run tp ^ ^ ^
    item replace entity @s weapon.mainhand with dispenser
    effect give @s slowness 2 255 true
# TNT召喚
    execute anchored eyes run summon creeper ^ ^ ^0.5 {Tags:["launch_TNT"],Invulnerable:1b,Silent:1b}
    execute anchored eyes run particle cloud ^ ^ ^0.5 0.01 0.01 0.01 0.15 10
    execute anchored eyes run playsound entity.shulker.shoot master @a ^ ^ ^0.5 1 1
# Motionデータ呼び出し
    execute anchored eyes rotated as @s positioned 0.0 0.0 0.0 run summon area_effect_cloud ^ ^ ^2 {Tags:["TNT_Motion"]}
    data modify entity @e[tag=launch_TNT,limit=1,sort=nearest] Motion set from entity @e[tag=TNT_Motion,limit=1,sort=nearest] Pos
    kill @e[tag=TNT_Motion]
# クールダウン追加
    scoreboard players set @s launch_cooldown 200
    tag @s add prepared
# 装備戻るまで
    scoreboard players set @s convert_to_bow 30