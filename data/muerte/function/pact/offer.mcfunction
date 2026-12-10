# @s = participant mort tenant un Pacte valide en main (tag muerte.pact, muerte.pact_cell = Cellule)
# Le Pacte reste au sol (volable) tant qu'il n'est pas utilise.
tag @s add muerte.pact_offer
scoreboard players set @s muerte.offer_t 600
scoreboard players set @s pact 0
tellraw @s [{"text":"[Pacte] ","color":"light_purple","bold":true},{"text":"Tu avais un Pacte. ","color":"white"},{"text":"[Revenir en Esprit]","color":"green","bold":true,"underlined":true,"click_event":{"action":"run_command","command":"trigger pact set 1"},"hover_event":{"action":"show_text","value":"Reapparaitre dans ta Cellule (30 s pour choisir)"}},{"text":"  "},{"text":"[Rester spectateur]","color":"gray","bold":true,"underlined":true,"click_event":{"action":"run_command","command":"trigger pact set 2"}}]
execute at @s run playsound minecraft:block.beacon.activate master @s ~ ~ ~ 1 0.6
