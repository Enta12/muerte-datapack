# @s = joueur — aide dans sa langue (muerte.lang : 0/absent = francais, 1 = anglais)
execute unless score @s muerte.wins matches 0.. run scoreboard players set @s muerte.wins 0
execute unless score @s muerte.lang matches 1 run function muerte:help/fr
execute if score @s muerte.lang matches 1 run function muerte:help/en
playsound minecraft:ui.button.click player @s ~ ~ ~ 0.5 1
