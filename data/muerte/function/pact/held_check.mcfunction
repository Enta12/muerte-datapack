# @s = Pacte holder (tag muerte.pactholder), each tick: refreshes the seal when a Pacte is taken in hand.
execute if items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b}] unless score @s muerte.pact_held matches 1 run function muerte:pact/refresh
execute if items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b}] run scoreboard players set @s muerte.pact_held 1
execute unless items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b}] run scoreboard players set @s muerte.pact_held 0
