# Scoreboards de la partie
scoreboard objectives add muerte.kills dummy
scoreboard objectives add muerte.participants dummy
scoreboard objectives add muerte.time dummy
scoreboard objectives add muerte.state dummy
scoreboard objectives add muerte.pk playerKillCount
scoreboard objectives add muerte.deaths deathCount

# Identifiants pour le suivi spectateur + détection d'accroupissement
scoreboard objectives add muerte.id dummy
scoreboard objectives add muerte.follow dummy
scoreboard objectives remove muerte.sneak
scoreboard objectives add muerte.sneak minecraft.custom:minecraft.sneak_time
scoreboard objectives add muerte.sneak_was dummy
scoreboard objectives add muerte.attach_cd dummy

# Génération de purge (cleanup) — ne pas reset * ici
scoreboard objectives add muerte.meta dummy

# Triggers (invisibilité / reclaim)
scoreboard objectives add invisible trigger
scoreboard objectives add reclaim trigger

# Mort indirecte : cause (1 chute / 2 lave / 3 feu / 4 piege / 5 noyade), timer, slot
scoreboard objectives add muerte.cause dummy
scoreboard objectives add muerte.reclaim_t dummy
scoreboard objectives add muerte.slot dummy

# Couleur locator (0-7) — posee en externe entre join et start, appliquee au start
scoreboard objectives add muerte.hue dummy

# État : 0 = arrêtée, 1 = décompte, 2 = en cours (ne pas écraser un reload mid-partie)
execute unless score $match muerte.state matches 0.. run scoreboard players set $match muerte.state 0

# Temps restant (ticks) : 72000 (1 h) au start — ne pas écraser mid-partie
# $grace (même objectif) : ticks restants du décompte avant que les coups comptent
execute unless score $time muerte.time matches 0.. run scoreboard players set $time muerte.time 0
execute unless score $grace muerte.time matches 0.. run scoreboard players set $grace muerte.time 0

# Prochain id joueur pour le suivi spectateur
execute unless score $next muerte.id matches 0.. run scoreboard players set $next muerte.id 0

# Prochain slot de reclaim (boutons chat)
execute unless score $next muerte.slot matches 0.. run scoreboard players set $next muerte.slot 0

# Couleurs locator bar / chat (meme palette que /waypoint)
team add muerte.yellow
team modify muerte.yellow color yellow
team add muerte.gold
team modify muerte.gold color gold
team add muerte.aqua
team modify muerte.aqua color aqua
team add muerte.green
team modify muerte.green color green
team add muerte.red
team modify muerte.red color red
team add muerte.purple
team modify muerte.purple color light_purple
team add muerte.blue
team modify muerte.blue color blue
team add muerte.white
team modify muerte.white color white

# Epoch de cleanup : synchroniser les joueurs déjà connectés (évite une purge au /reload)
execute unless score $epoch muerte.meta matches 1.. run scoreboard players set $epoch muerte.meta 1
execute as @a unless score @s muerte.meta = $epoch muerte.meta run scoreboard players operation @s muerte.meta = $epoch muerte.meta
