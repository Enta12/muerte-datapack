# Admin : retirer toutes les variantes (plus aucun zombie a skin ne apparait)
data modify storage muerte:config zombie_skins set value []
tellraw @s {"text":"[Muerte] Variantes de zombie videes.","color":"green"}
