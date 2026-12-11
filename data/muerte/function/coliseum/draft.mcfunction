# @s = participant qui vient de mourir (Colisee actif, >= 4 participants, aucun duel encore) — 2 premiers morts
execute unless data storage muerte:coliseum a.dim run return fail
execute unless data storage muerte:coliseum b.dim run return fail

tag @s add muerte.duelist
scoreboard players add $n muerte.coli 1
execute if score $n muerte.coli matches 1 run tellraw @s {"text":"[Colisee] Tu es le premier duelliste : attends la prochaine mort.","color":"gold"}
execute if score $n muerte.coli matches 2 run function muerte:coliseum/start
