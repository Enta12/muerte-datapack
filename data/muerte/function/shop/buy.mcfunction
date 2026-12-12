# @s = acheteur. 1 Pacte = 1 Cellule prete. Un seul Pacte a la fois.

data modify storage muerte:temp sale set value {}
scoreboard players set #found muerte.cell 0
scoreboard players set #i muerte.cell 1
function muerte:shop/find_next
execute unless score #found muerte.cell matches 1.. run title @s actionbar {"text":"Rupture de stock : aucune Cellule prete","color":"red"}
execute unless score #found muerte.cell matches 1.. run playsound minecraft:entity.villager.no master @s ~ ~ ~ 1 1
execute unless score #found muerte.cell matches 1.. run return fail

execute if items entity @s container.* minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b}] run tellraw @s {"text":"[Boutique] Tu as deja un Pacte.","color":"red"}
execute if items entity @s container.* minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b}] run return fail
execute if items entity @s weapon.offhand minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b}] run tellraw @s {"text":"[Boutique] Tu as deja un Pacte.","color":"red"}
execute if items entity @s weapon.offhand minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b}] run return fail

execute store result score #have muerte.cell run clear @s minecraft:netherite_ingot[minecraft:custom_data~{coins:1b,type:"netherite"}] 0
execute if score #have muerte.cell < #price muerte.cell run tellraw @s [{"text":"[Boutique] Il faut ","color":"red"},{"score":{"name":"#price","objective":"muerte.cell"},"color":"white"},{"text":" piece(s) netherite.","color":"red"}]
execute if score #have muerte.cell < #price muerte.cell run playsound minecraft:entity.villager.no master @s ~ ~ ~ 1 1
execute if score #have muerte.cell < #price muerte.cell run return fail

# Paiement
execute store result storage muerte:temp sale.price int 1 run scoreboard players get #price muerte.cell
function muerte:shop/pay with storage muerte:temp sale

# Vente : Cellule liee au Pacte, bail de 4 parties, nouveau numero de serie
execute store result storage muerte:temp sale.n int 1 run scoreboard players get #found muerte.cell
function muerte:shop/mark_sold with storage muerte:temp sale
data modify storage muerte:temp sale.model set from storage muerte:config pact_model
function muerte:shop/give with storage muerte:temp sale

title @s actionbar {"text":"Pacte de Balca acquis. Tiens-le en main quand tu meurs.","color":"light_purple"}
execute at @s run playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 1 0.8
execute at @s run particle minecraft:enchant ~ ~1 ~ 0.5 0.8 0.5 0.5 40
