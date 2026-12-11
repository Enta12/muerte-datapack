# Admin : mettre la partie en pause (chrono, decompte, Brume, Colisee, reclaims gels ;
# kills et morts ignores, participants invulnerables et sans degats)
# Usage : /function muerte:admin/pause
execute unless score $match muerte.state matches 1..2 run tellraw @s {"text":"[Muerte] Pause impossible : aucune partie en cours (ou deja en pause).","color":"red"}
execute unless score $match muerte.state matches 1..2 run return fail

scoreboard players operation $paused muerte.state = $match muerte.state
scoreboard players set $match muerte.state 3
tellraw @a[tag=muerte.participant] {"text":"[Muerte] Partie en pause par un admin.","color":"yellow","bold":true}
tellraw @s {"text":"[Muerte] Pause. Reprendre : /function muerte:admin/resume","color":"gray"}
execute as @a[tag=muerte.participant] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 1 0.6
