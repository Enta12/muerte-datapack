# @s = mort sans tueur direct — fenetre de reclaim 5 min (6000 ticks)
# Pas de click_event : un composant invalide empeche toute la fonction de charger (1.21.5+)

scoreboard players add $next muerte.slot 1
scoreboard players operation @s muerte.slot = $next muerte.slot
scoreboard players set @s muerte.reclaim_t 6000
tag @s add muerte.reclaimable

execute unless score @s muerte.cause matches 1..5 run scoreboard players set @s muerte.cause 4

# Annonce unique, format identique aux tellraw qui marchent deja dans le pack
execute if score @s muerte.cause matches 1 run tellraw @a [{"text":"[Muerte] ","color":"gold"},{"selector":"@s","color":"red"},{"text":" est mort (chute). /trigger reclaim","color":"yellow"}]
execute if score @s muerte.cause matches 2 run tellraw @a [{"text":"[Muerte] ","color":"gold"},{"selector":"@s","color":"red"},{"text":" est mort (lave). /trigger reclaim","color":"yellow"}]
execute if score @s muerte.cause matches 3 run tellraw @a [{"text":"[Muerte] ","color":"gold"},{"selector":"@s","color":"red"},{"text":" est mort (feu). /trigger reclaim","color":"yellow"}]
execute if score @s muerte.cause matches 4 run tellraw @a [{"text":"[Muerte] ","color":"gold"},{"selector":"@s","color":"red"},{"text":" est mort (piege). /trigger reclaim","color":"yellow"}]
execute if score @s muerte.cause matches 5 run tellraw @a [{"text":"[Muerte] ","color":"gold"},{"selector":"@s","color":"red"},{"text":" est mort (noyade). /trigger reclaim","color":"yellow"}]

title @a actionbar [{"text":"Reclaim 5 min : ","color":"green"},{"selector":"@s","color":"red"},{"text":" — /trigger reclaim","color":"gray"}]
