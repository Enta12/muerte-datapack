# @s = mort avec un choix Pacte en attente
scoreboard players enable @s pact
scoreboard players remove @s muerte.offer_t 1
execute if score @s muerte.offer_t matches ..0 run function muerte:pact/expire
