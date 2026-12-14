# Admin : variantes de zombie et probabilite
tellraw @s [{"text":"[Muerte] Zombies a skin : ","color":"yellow"},{"score":{"name":"#chance","objective":"muerte.zskin"},"color":"white"},{"text":" pour mille par zombie","color":"gray"}]
tellraw @s {"nbt":"zombie_skins","storage":"muerte:config","color":"gray"}
