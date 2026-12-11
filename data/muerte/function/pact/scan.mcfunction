# @s = participant vivant (hors esprit) — memorise le Pacte valide tenu en main (id de Cellule)
tag @s remove muerte.pact
scoreboard players set @s muerte.pact_cell 0
execute unless items entity @s weapon.* minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b}] run return 0
scoreboard players set #i muerte.cell 1
function muerte:pact/scan_next
execute if score @s muerte.pact_cell matches 1.. run tag @s add muerte.pact
