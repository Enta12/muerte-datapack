# Admin : reprendre une partie en pause
# Usage : /function muerte:admin/resume
execute unless score $match muerte.state matches 3 run tellraw @s {"text":"[Muerte] Reprise impossible : la partie n'est pas en pause.","color":"red"}
execute unless score $match muerte.state matches 3 run return fail

scoreboard players operation $match muerte.state = $paused muerte.state
scoreboard players set $paused muerte.state 0
effect clear @a[tag=muerte.participant] minecraft:resistance
effect clear @a[tag=muerte.participant] minecraft:weakness
scoreboard players set @a muerte.pk 0
scoreboard players set @a muerte.deaths 0
title @a[tag=muerte.participant] actionbar {"text":""}
tellraw @a[tag=muerte.participant] {"text":"[Muerte] La partie reprend !","color":"green","bold":true}
execute as @a[tag=muerte.participant] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 1 1.4
