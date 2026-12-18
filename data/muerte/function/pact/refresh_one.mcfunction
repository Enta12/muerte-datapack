# macro : rn (Cellule) — traite les Pactes de la Cellule rn dans l'inventaire de @s :
#  - valides (cellule vendue, bonne serie) : mis a jour si l'etat du sceau est perime (refresh_do)
#  - perimes (bail fini, ou cellule revendue sous une autre serie) : remplaces par un « Sceau brise » inerte
$execute store result score #tot muerte.cell run clear @s minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b,muerte_cell:$(rn)}] 0
execute unless score #tot muerte.cell matches 1.. run return 0
data modify storage muerte:temp sale set value {}
data modify storage muerte:temp sale.n set from storage muerte:temp rn
scoreboard players set #ok muerte.cell 0
$execute if score #c$(rn) muerte.cell matches 3 store result storage muerte:temp sale.s int 1 run scoreboard players get #c$(rn) muerte.gen
$execute if score #c$(rn) muerte.cell matches 3 store result storage muerte:temp sale.l int 1 run scoreboard players get #c$(rn) muerte.lease
execute if data storage muerte:temp sale.s run function muerte:pact/count_ok with storage muerte:temp sale
# Tout est valide : simple mise a jour d'etat
execute if score #ok muerte.cell = #tot muerte.cell run return run function muerte:pact/refresh_do with storage muerte:temp sale
# Sinon : on retire tous les Pactes de cette Cellule, on rend le valide a jour et on donne des sceaux brises
scoreboard players operation #tot muerte.cell -= #ok muerte.cell
execute store result storage muerte:temp sale.dead int 1 run scoreboard players get #tot muerte.cell
function muerte:pact/clear_cell with storage muerte:temp sale
execute if score #ok muerte.cell matches 1.. run function muerte:pact/fill_state with storage muerte:temp sale
execute if score #ok muerte.cell matches 1.. run function muerte:shop/give with storage muerte:temp sale
function muerte:pact/give_dead with storage muerte:temp sale
playsound minecraft:entity.item.break player @s ~ ~ ~ 1 0.8
