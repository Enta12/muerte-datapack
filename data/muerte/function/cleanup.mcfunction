# Remet toute la partie à zéro (tags + scoreboards, y compris joueurs déconnectés)
# Usage : /function muerte:cleanup

# Nouvelle génération : les joueurs déco gardent l'ancienne → purge à la reconnexion
scoreboard players add $epoch muerte.meta 1

# Scoreboards (online + offline). muerte.meta volontairement exclu (epoch / gen).
scoreboard players reset * muerte.kills
scoreboard players reset * muerte.participants
scoreboard players reset * muerte.time
scoreboard players reset * muerte.state
scoreboard players reset * muerte.pk
scoreboard players reset * muerte.deaths
scoreboard players reset * muerte.id
scoreboard players reset * muerte.follow
scoreboard players reset * muerte.sneak
scoreboard players reset * muerte.sneak_was
scoreboard players reset * muerte.attach_cd
scoreboard players reset * muerte.cause
scoreboard players reset * muerte.reclaim_t
scoreboard players reset * muerte.slot
scoreboard players reset * invisible
scoreboard players reset * reclaim

# Couleurs hex d'inscription (chemin {} = racine du storage)
data modify storage muerte:hues {} set value {}

# Faux joueurs d'état
scoreboard players set $match muerte.state 0
scoreboard players set $time muerte.time 0
scoreboard players set $grace muerte.time 0
scoreboard players set $next muerte.id 0
scoreboard players set $next muerte.slot 0
scoreboard players set $count muerte.participants 0
scoreboard players set $alive muerte.participants 0

# Tags des joueurs connectés (+ survival si spectateur)
execute as @a run function muerte:cleanup/strip_player

# Ancres de limbo spectateur (plus aucune cible suivable)
kill @e[type=marker,tag=muerte.lock]

# Barre de boss
bossbar remove muerte:timer

tellraw @a {"text":"Muerte : état de la partie entièrement réinitialisé.","color":"green"}
