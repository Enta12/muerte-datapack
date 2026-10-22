# @s = gagnant — écrit muerte:temp.portrait (pseudo) via fill_player_head
# Loot table au format 26.3 (type / modifier), voir loot_table/player_head.json

data remove storage muerte:temp portrait
execute at @s run loot spawn ~ ~ ~ loot muerte:player_head
execute at @s as @e[type=item,distance=..1.5,limit=1,sort=nearest,nbt={Item:{id:"minecraft:player_head"}}] run function muerte:end/read_head
