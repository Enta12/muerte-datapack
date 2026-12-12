# @s = gagnant — écrit muerte:temp.portrait (pseudo) via fill_player_head
# Loot table au format 26.3 (type / modifier), voir loot_table/player_head.json
# La tete est mise dans la main d'un support temporaire (jamais un objet au sol) :
# sinon le gagnant la ramassait dans son inventaire.

data remove storage muerte:temp portrait
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["muerte.headtmp"],Invisible:1b,Marker:1b,NoGravity:1b,Silent:1b,Invulnerable:1b}
loot replace entity @e[type=minecraft:armor_stand,tag=muerte.headtmp,limit=1] weapon.mainhand loot muerte:player_head
execute as @e[type=minecraft:armor_stand,tag=muerte.headtmp,limit=1] run function muerte:end/read_head
