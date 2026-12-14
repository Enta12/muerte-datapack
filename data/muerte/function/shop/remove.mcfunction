# Supprime les comptoirs a moins de 4 blocs (pretre, zone d'interaction et ancienne etiquette)
kill @e[type=minecraft:interaction,tag=muerte.shop,distance=..4]
kill @e[type=minecraft:villager,tag=muerte.shop_villager,distance=..4]
kill @e[type=minecraft:mannequin,tag=muerte.shop_skin,distance=..4]
kill @e[type=minecraft:text_display,tag=muerte.shop_label,distance=..6]
tellraw @s {"text":"[Muerte] Comptoir supprime.","color":"yellow"}
kill @e[type=minecraft:interaction,tag=muerte.shop_avatar,distance=..4]
kill @e[type=minecraft:villager,tag=muerte.shop_avatar_villager,distance=..4]
