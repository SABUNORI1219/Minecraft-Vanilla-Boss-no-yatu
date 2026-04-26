# エフェクト
    particle campfire_cosy_smoke ~ ~-0.25 ~ 0.5 0.5 0.5 0.25 50
    particle flame ~ ~-0.25 ~ 0.5 0.5 0.5 0.25 100
# 威力セット＋爆発
    data modify entity @s ExplosionRadius set value 2.0b
    data merge entity @s {Fuse:0}