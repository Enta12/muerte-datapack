# @s = mort sans tueur direct — fenetre de reclaim 5 min (6000 ticks)

scoreboard players add $next muerte.slot 1
scoreboard players operation @s muerte.slot = $next muerte.slot
scoreboard players set @s muerte.reclaim_t 6000
tag @s add muerte.reclaimable

execute unless score @s muerte.cause matches 1..7 run scoreboard players set @s muerte.cause 4

function muerte:color/to_temp
execute if score @s muerte.cause matches 1 run data modify storage muerte:temp cause set value "chute"
execute if score @s muerte.cause matches 2 run data modify storage muerte:temp cause set value "lave"
execute if score @s muerte.cause matches 3 run data modify storage muerte:temp cause set value "feu"
execute if score @s muerte.cause matches 5 run data modify storage muerte:temp cause set value "noyade"
execute if score @s muerte.cause matches 6 run data modify storage muerte:temp cause set value "brume"
execute if score @s muerte.cause matches 7 run data modify storage muerte:temp cause set value "explosion"
# Cause 4 = « inconnue » (valeur par defaut, pas un vrai piege) : aucun motif affiche
execute unless score @s muerte.cause matches 4 run function muerte:death/announce_line with storage muerte:temp
execute if score @s muerte.cause matches 4 run function muerte:death/announce_plain with storage muerte:temp

function muerte:death/announce_button

title @a[tag=muerte.participant] actionbar [{"text":"Reclaim 5 min — clique ou /trigger reclaim","color":"yellow"}]
