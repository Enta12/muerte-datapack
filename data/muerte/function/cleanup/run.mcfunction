# Remet toute la partie à zéro (sans message)
# Appelé par muerte:cleanup et muerte:end

# Reset pendant une pause : retirer les effets de pause
execute if score $match muerte.state matches 3 run effect clear @a[tag=muerte.participant] minecraft:resistance
execute if score $match muerte.state matches 3 run effect clear @a[tag=muerte.participant] minecraft:weakness
execute if score $match muerte.state matches 3 run title @a actionbar {"text":""}

# Nouvelle génération : les joueurs déco gardent l'ancienne → purge à la reconnexion
scoreboard players add $epoch muerte.meta 1

# Scoreboards (online + offline). muerte.meta volontairement exclu (epoch / gen).
scoreboard players reset * muerte.kills
scoreboard players reset * muerte.participants
scoreboard players reset * muerte.time
scoreboard players reset * muerte.state
scoreboard players reset * muerte.pk
scoreboard players reset * muerte.bonus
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
scoreboard players reset * endtp

scoreboard players reset * muerte.killer
scoreboard players reset * muerte.claims
scoreboard players reset * muerte.wolf
scoreboard players reset * muerte.tnt_t
scoreboard players reset * muerte.odd
scoreboard players reset * muerte.fw_t
scoreboard players reset * muerte.rec
scoreboard players reset * muerte.target
scoreboard players reset * muerte.pact_cell
scoreboard players reset * muerte.potion_t
scoreboard players reset * muerte.sp
scoreboard players reset * muerte.lp
# Brume : jauge des joueurs connectes seulement (muerte.fog contient aussi la config)
scoreboard players reset @a muerte.fog
# Series de victoires (muerte.wins) et langue (muerte.lang) : jamais purgees
# Succes : muerte.ach_coins n'est jamais purge (pieces en attente) ; les succes sont des advancements, conserves a vie

# Couleurs hex d'inscription (chemin {} = racine du storage)
data modify storage muerte:hues {} set value {}

# Colisee, Lieu de la Fin
scoreboard players set $phase muerte.coli 0
scoreboard players set $n muerte.coli 0
scoreboard players set $t muerte.coli 0
execute if data storage muerte:match endplace.dim run function muerte:endplace/unforce with storage muerte:match endplace
kill @e[tag=muerte.endmark]
kill @e[tag=muerte.headtmp]
data remove storage muerte:match endplace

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

# Avatars : retires a la fin de la partie (le mannequin disparait avec eux)
execute as @e[type=minecraft:zombie,tag=muerte.avatar] at @s run tp @s ~ -300 ~
