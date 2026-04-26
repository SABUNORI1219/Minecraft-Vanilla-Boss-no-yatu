# Motionデータゲット
    execute rotated as @s positioned 0.0 0.0 0.0 run summon area_effect_cloud ^ ^ ^-1 {Tags:["Motion_Data"]}
    data modify entity @s Motion set from entity @e[tag=Motion_Data,limit=1,sort=nearest] Pos
    kill @e[tag=Motion_Data]
# エフェクト
    particle sweep_attack ~ ~ ~ 0.1 0.1 0.1 0.02 1
    playsound entity.player.attack.sweep master @a ~ ~ ~ 1 1