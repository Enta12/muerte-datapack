# macro : n — serie du Pacte (gen de la Cellule), puis remplace l'objet tenu par sa version a jour
$execute store result storage muerte:temp sale.s int 1 run scoreboard players get #c$(n) muerte.gen
execute if items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b}] run data modify storage muerte:temp sale.slot set value "weapon.mainhand"
execute unless items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b}] run data modify storage muerte:temp sale.slot set value "weapon.offhand"
function muerte:pact/restyle with storage muerte:temp sale
