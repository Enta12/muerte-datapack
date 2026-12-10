# @s = esprit qui vient de tuer sa cible : redevient joueur normal, tete retiree
tag @s remove muerte.spirit
function muerte:ach/try {id:"vengeful"}
tag @s add muerte.hub
scoreboard players set @s muerte.target 0
execute if items entity @s armor.head minecraft:wither_skeleton_skull run item replace entity @s armor.head with minecraft:air
gamemode survival @s
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.8 0.4 0.4 60
execute at @s run playsound minecraft:item.totem.use master @a[tag=muerte.participant] ~ ~ ~ 1 1
title @s title {"text":"Vengeance !","color":"gold","bold":true}
title @s subtitle {"text":"Tu es de nouveau un joueur normal","color":"gray"}
tellraw @a[tag=muerte.participant] [{"selector":"@s","color":"white"},{"text":" s'est venge et redevient un joueur normal.","color":"gold"}]
