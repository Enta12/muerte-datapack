# @s = dernier participant vivant : message cliquable pour se téléporter au point de fin
# (le clic passe par /trigger endtp : un joueur sans permission ne peut pas lancer /function)

execute unless data storage muerte:endpoint dim run return fail

tellraw @s [{"text":"[Muerte] ","color":"yellow"},{"text":"Tu es le dernier survivant ! ","color":"gold"},{"text":"[Se teleporter au point final]","color":"light_purple","bold":true,"underlined":true,"click_event":{"action":"run_command","command":"trigger endtp"},"hover_event":{"action":"show_text","value":"Te teleporter au point de fin"}}]
execute at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.5
