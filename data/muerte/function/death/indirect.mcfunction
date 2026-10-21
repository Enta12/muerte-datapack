# @s = mort sans tueur direct — fenetre de reclaim 5 min (6000 ticks)

scoreboard players add $next muerte.slot 1
scoreboard players operation @s muerte.slot = $next muerte.slot
scoreboard players set @s muerte.reclaim_t 6000
tag @s add muerte.reclaimable

execute unless score @s muerte.cause matches 1..5 run scoreboard players set @s muerte.cause 4

# Jaune = bossbar / locator ; selector = couleur du joueur
execute if score @s muerte.cause matches 1 run tellraw @a[tag=muerte.participant] [{"text":"[Muerte] ","color":"yellow"},{"selector":"@s"},{"text":" est mort (chute).","color":"yellow"}]
execute if score @s muerte.cause matches 2 run tellraw @a[tag=muerte.participant] [{"text":"[Muerte] ","color":"yellow"},{"selector":"@s"},{"text":" est mort (lave).","color":"yellow"}]
execute if score @s muerte.cause matches 3 run tellraw @a[tag=muerte.participant] [{"text":"[Muerte] ","color":"yellow"},{"selector":"@s"},{"text":" est mort (feu).","color":"yellow"}]
execute if score @s muerte.cause matches 4 run tellraw @a[tag=muerte.participant] [{"text":"[Muerte] ","color":"yellow"},{"selector":"@s"},{"text":" est mort (piege).","color":"yellow"}]
execute if score @s muerte.cause matches 5 run tellraw @a[tag=muerte.participant] [{"text":"[Muerte] ","color":"yellow"},{"selector":"@s"},{"text":" est mort (noyade).","color":"yellow"}]

function muerte:death/announce_button

title @a[tag=muerte.participant] actionbar [{"text":"Reclaim 5 min : ","color":"yellow"},{"selector":"@s"},{"text":" — clique ou /trigger reclaim","color":"yellow"}]
