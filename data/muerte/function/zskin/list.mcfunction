# Admin: skins, spawn chance and base weight
tellraw @s [{"text":"[Muerte] Zombies a skin : ","color":"yellow"},{"score":{"name":"#chance","objective":"muerte.zskin"},"color":"white"},{"text":" pour mille par zombie, poids de base ","color":"gray"},{"score":{"name":"#base","objective":"muerte.zskin"},"color":"white"}]
tellraw @s {"nbt":"zombie_skins","storage":"muerte:config","color":"gray"}
