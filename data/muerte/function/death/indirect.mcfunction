# @s = mort sans tueur direct — fenetre de reclaim 5 min (6000 ticks)

scoreboard players add $next muerte.slot 1
scoreboard players operation @s muerte.slot = $next muerte.slot
scoreboard players set @s muerte.reclaim_t 6000
tag @s add muerte.reclaimable

execute unless score @s muerte.cause matches 1..5 run scoreboard players set @s muerte.cause 4

# Annonce texte (sans click_event — ne doit jamais etre silencieuse)
execute if score @s muerte.cause matches 1 run tellraw @a[tag=muerte.participant] [{"selector":"@s","color":"red"},{"text":" est mort (chute). Tape /trigger reclaim","color":"gray"}]
execute if score @s muerte.cause matches 2 run tellraw @a[tag=muerte.participant] [{"selector":"@s","color":"red"},{"text":" est mort (lave). Tape /trigger reclaim","color":"gray"}]
execute if score @s muerte.cause matches 3 run tellraw @a[tag=muerte.participant] [{"selector":"@s","color":"red"},{"text":" est mort (feu). Tape /trigger reclaim","color":"gray"}]
execute if score @s muerte.cause matches 4 run tellraw @a[tag=muerte.participant] [{"selector":"@s","color":"red"},{"text":" est mort (piege). Tape /trigger reclaim","color":"gray"}]
execute if score @s muerte.cause matches 5 run tellraw @a[tag=muerte.participant] [{"selector":"@s","color":"red"},{"text":" est mort (noyade). Tape /trigger reclaim","color":"gray"}]

# Bouton separe (si click_event est rejete, l'annonce ci-dessus reste)
tellraw @a[tag=muerte.participant] [{"text":"[Reclamer le point]","color":"green","bold":true,"click_event":{"action":"run_command","command":"/trigger reclaim"},"hover_event":{"action":"show_text","value":{"text":"Prendre le point (5 min)","color":"green"}}}]

title @a[tag=muerte.participant] actionbar [{"selector":"@s","color":"red"},{"text":" — reclaim 5 min","color":"green"}]
