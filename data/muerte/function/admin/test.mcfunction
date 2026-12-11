# Admin : demarrer une partie TEST (dry-run) — aucune piece, aucun Succes, aucune victoire
# enregistree, aucun bail de Pacte consomme. Tout le reste fonctionne comme une vraie partie.
# Usage : /function muerte:admin/test
scoreboard players set $dry muerte.state 1
function muerte:start
# start refuse (deja lancee / aucun inscrit) : on ne laisse pas le drapeau en l'air
execute unless score $match muerte.state matches 1.. run scoreboard players set $dry muerte.state 0
execute if score $dry muerte.state matches 1 run bossbar set muerte:timer name {"text":"[TEST] Temps restant","color":"light_purple"}
execute if score $dry muerte.state matches 1 run tellraw @a[tag=muerte.participant] {"text":"[Muerte] Partie TEST : aucune piece, aucun Succes, aucune victoire enregistree.","color":"light_purple"}
