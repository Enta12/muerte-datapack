# Chaque tick pendant la pause : rien ne compte, personne ne peut etre blesse
scoreboard players set @a[scores={muerte.pk=1..}] muerte.pk 0
scoreboard players set @a[scores={muerte.deaths=1..}] muerte.deaths 0
effect give @a[tag=muerte.participant,tag=!muerte.dead] minecraft:resistance 2 4 true
effect give @a[tag=muerte.participant,tag=!muerte.dead] minecraft:weakness 2 255 true
title @a[tag=muerte.participant] actionbar {"text":"PAUSE","color":"yellow","bold":true}
