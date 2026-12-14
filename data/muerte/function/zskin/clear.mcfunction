# Admin: unregister every skin (no more skin zombies spawn)
data modify storage muerte:config zombie_skins set value []
tellraw @s {"text":"[Muerte] Skins de zombie vides.","color":"green"}
