# Supprime les comptoirs a moins de 4 blocs
kill @e[type=minecraft:interaction,tag=muerte.shop,distance=..4]
kill @e[type=minecraft:text_display,tag=muerte.shop_label,distance=..6]
tellraw @s {"text":"[Muerte] Comptoir supprime.","color":"yellow"}
