# @s = mort avec pact >= 1 : 1 = Esprit, 2 = spectateur
scoreboard players operation #choice muerte.cell = @s pact
scoreboard players set @s pact 0
execute unless entity @s[tag=muerte.pact_offer] run return fail
execute unless score $match muerte.state matches 2 run return fail

execute if score #choice muerte.cell matches 2 run tag @s remove muerte.pact_offer
execute if score #choice muerte.cell matches 2 run tellraw @s {"text":"[Pacte] Tu restes spectateur.","color":"gray"}
execute if score #choice muerte.cell matches 1 run function muerte:pact/spirit
