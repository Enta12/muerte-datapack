# @s = joueur — macro : id, name, coins. Une seule fois par joueur et par monde.
# En partie : pieces mises en attente, versees apres la fin. Hors partie : versees tout de suite (tick).
# Mode test : aucun Succes
execute if score $dry muerte.state matches 1 run return fail
$execute if score @s muerte.a_$(id) matches 1.. run return fail
$scoreboard players set @s muerte.a_$(id) 1
$scoreboard players add @s muerte.ach_coins $(coins)
$tellraw @s [{"text":"[Succes] ","color":"gold","bold":true},{"text":"$(name)","color":"yellow","bold":true},{"text":" — +$(coins) piece(s) netherite","color":"gray"}]
$title @s actionbar [{"text":"Succes debloque : ","color":"gold"},{"text":"$(name)","color":"yellow","bold":true}]
execute at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.7 0.4 0.3 30
