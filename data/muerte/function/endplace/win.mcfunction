# @s = premier participant vivant arrive au Lieu de la Fin
# Comme avant : un message cliquable propose de se teleporter au point de fin ; le clic
# (endpoint/from_trigger) lance la fin de partie (resurrection, pieces netherite, fermeture).
scoreboard players set $endopen muerte.state 0
scoreboard players set $endwon muerte.state 1
function muerte:ach/try {id:"endplace_win"}
tellraw @a[tag=muerte.participant] [{"selector":"@s","color":"gold","bold":true},{"text":" a atteint le Lieu de la Fin !","color":"light_purple"}]
tag @s add muerte.endwinner
# Pas de point de fin defini : la partie se termine tout de suite
execute unless data storage muerte:endpoint dim run function muerte:end/go
execute unless data storage muerte:endpoint dim run return 0
tellraw @s [{"text":"[Muerte] ","color":"yellow"},{"text":"Tu as gagne ! ","color":"gold"},{"text":"[Se teleporter au point final]","color":"light_purple","bold":true,"underlined":true,"click_event":{"action":"run_command","command":"trigger endtp"},"hover_event":{"action":"show_text","value":"Te teleporter au point de fin"}}]
execute at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.5
