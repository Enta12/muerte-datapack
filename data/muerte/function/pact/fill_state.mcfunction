# macro : n (Cellule) — remplit muerte:temp sale.state / sale.msg / sale.model selon le bail restant du sceau
# 4 = neuf, 3 = fissure, 2 = effrite, 1 = mourant (derniere partie). Modeles : muerte:config pact_models.s<N>.
$scoreboard players operation #l muerte.cell = #c$(n) muerte.lease
execute store result storage muerte:temp sale.l int 1 run scoreboard players get #l muerte.cell
execute if score #l muerte.cell matches 4.. run data modify storage muerte:temp sale.state set value "Sceau neuf"
execute if score #l muerte.cell matches 4.. run data modify storage muerte:temp sale.msg set value "Le sceau est neuf : Balca t'ecoute."
execute if score #l muerte.cell matches 4.. run data modify storage muerte:temp sale.model set from storage muerte:config pact_models.s4
execute if score #l muerte.cell matches 3 run data modify storage muerte:temp sale.state set value "Sceau fissuré"
execute if score #l muerte.cell matches 3 run data modify storage muerte:temp sale.msg set value "Le sceau est fissuré : Balca t'ecoute encore."
execute if score #l muerte.cell matches 3 run data modify storage muerte:temp sale.model set from storage muerte:config pact_models.s3
execute if score #l muerte.cell matches 2 run data modify storage muerte:temp sale.state set value "Sceau effrité"
execute if score #l muerte.cell matches 2 run data modify storage muerte:temp sale.msg set value "Le sceau s'effrite : Balca s'eloigne."
execute if score #l muerte.cell matches 2 run data modify storage muerte:temp sale.model set from storage muerte:config pact_models.s2
execute if score #l muerte.cell matches ..1 run data modify storage muerte:temp sale.state set value "Sceau mourant"
execute if score #l muerte.cell matches ..1 run data modify storage muerte:temp sale.msg set value "Le sceau se meurt : c'est sa derniere partie."
execute if score #l muerte.cell matches ..1 run data modify storage muerte:temp sale.model set from storage muerte:config pact_models.s1
