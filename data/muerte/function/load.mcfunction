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
# Trigger du bouton « se téléporter au point final » (dernier vivant)
scoreboard objectives add endtp trigger

# Mort indirecte : cause (1 chute / 2 lave / 3 feu / 4 piege / 5 noyade), timer, slot
scoreboard objectives add muerte.cause dummy
scoreboard objectives add muerte.reclaim_t dummy
scoreboard objectives add muerte.slot dummy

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

# Epoch de cleanup : synchroniser les joueurs déjà connectés (évite une purge au /reload)
execute unless score $epoch muerte.meta matches 1.. run scoreboard players set $epoch muerte.meta 1
execute as @a unless score @s muerte.meta = $epoch muerte.meta run scoreboard players operation @s muerte.meta = $epoch muerte.meta

# ---- Brume (bordure lore), Lieu de la Fin, Colisee, Succes, Pacte / Cellules / Boutique
scoreboard objectives add muerte.fog dummy
scoreboard objectives add muerte.coli dummy
scoreboard objectives add muerte.cell dummy
scoreboard objectives add muerte.lease dummy
scoreboard objectives add muerte.gen dummy
scoreboard objectives add muerte.killer dummy
scoreboard objectives add muerte.target dummy
scoreboard objectives add muerte.pact_cell dummy
scoreboard objectives add muerte.pact_held dummy
scoreboard objectives add muerte.walk minecraft.custom:minecraft.walk_one_cm
scoreboard objectives add muerte.sprint minecraft.custom:minecraft.sprint_one_cm
scoreboard players set #6000 muerte.coli 6000
# One-time sweep: tag current Pacte holders
execute as @a run function muerte:pact/refresh
scoreboard objectives add muerte.potion_t dummy
scoreboard objectives add muerte.sp minecraft.used:minecraft.splash_potion
scoreboard objectives add muerte.lp minecraft.used:minecraft.lingering_potion
scoreboard objectives add muerte.ach_coins dummy
scoreboard objectives add claim trigger

# ---- Aide, langue, series de victoires (prime), mode test
scoreboard objectives add help trigger
scoreboard objectives add muerte.lang dummy
scoreboard objectives add muerte.wins dummy
scoreboard objectives add muerte.bonus dummy
# Plafond de l'exposant de la prime : 2^6 = 64 pieces max (modifiable, ne pas ecraser)
execute unless score #cap muerte.wins matches 1.. run scoreboard players set #cap muerte.wins 6

# Constantes
scoreboard players set #m1 muerte.fog -1
scoreboard players set #20 muerte.fog 20
scoreboard players set #20 muerte.coli 20
scoreboard players set #40 muerte.coli 40
scoreboard players set #100 muerte.coli 100

# Etat du Colisee (ne pas ecraser mid-partie) ; prix du Pacte ; modele du Pacte
execute unless score $phase muerte.coli matches 0.. run scoreboard players set $phase muerte.coli 0
execute unless score $n muerte.coli matches 0.. run scoreboard players set $n muerte.coli 0
execute unless score #price muerte.cell matches 1.. run scoreboard players set #price muerte.cell 3
execute unless data storage muerte:config pact_model run data modify storage muerte:config pact_model set value "minecraft:totem_of_undying"
# Un modele par etat du sceau (4 neuf, 3 fissure, 2 effrite, 1 mourant) ; totem tant que le resource pack manque
execute unless data storage muerte:config pact_models run data modify storage muerte:config pact_models set value {s4:"minecraft:totem_of_undying",s3:"minecraft:totem_of_undying",s2:"minecraft:totem_of_undying",s1:"minecraft:totem_of_undying"}

# Succes natifs (advancements muerte:*) : compteurs et detections
scoreboard objectives add muerte.claims dummy
scoreboard objectives add muerte.wolf dummy
scoreboard objectives add muerte.tnt_t dummy
scoreboard objectives add muerte.odd dummy
scoreboard objectives add muerte.fw_t dummy
scoreboard objectives add muerte.rec minecraft.custom:minecraft.play_record

# ---- Skin zombies (one team per skin, read by the ETF client mod)
scoreboard objectives add muerte.zskin dummy
# Skin odds use the vanilla scoreboard "Deaths" (deathCount criterion), created here if the world has none
scoreboard objectives add Deaths deathCount
# Chance in per mille that a spawned zombie gets a skin, in or out of a game (do not overwrite)
execute unless score #chance muerte.zskin matches 0.. run scoreboard players set #chance muerte.zskin 20
# Base weight added to each player's deaths when drawing a skin (do not overwrite). Default 0:
# odds are strictly proportional to deaths (200 deaths vs 1 death = 200 times more likely)
execute unless score #base muerte.zskin matches 0.. run scoreboard players set #base muerte.zskin 0
scoreboard players set #1000 muerte.zskin 1000
scoreboard players set #4 muerte.zskin 4
# Registered skins: id, player (name), weight, optional health and equipment. Texture: coins-texture (ETF)
execute unless data storage muerte:config zombie_skins run data modify storage muerte:config zombie_skins set value [{id:"enta12",player:"Enta12",weight:1},{id:"yasuu19",player:"Yasuu19",weight:1},{id:"l0knar",player:"L0knar",weight:1},{id:"nicoliche",player:"nicoliche",weight:1}]
# One-time migration: skins used to carry a health field (100); now health is an optional override
execute unless data storage muerte:config zskin_v2 run data remove storage muerte:config zombie_skins[].health
data modify storage muerte:config zskin_v2 set value 1b
# One-time migration: the old default base weight 1 flattened the odds; strict proportionality is the default now
execute unless data storage muerte:config zskin_v3 run scoreboard players set #base muerte.zskin 0
data modify storage muerte:config zskin_v3 set value 1b
function muerte:zskin/init_teams
# Pacte shop priest team (ETF skin in coins-texture)
team add muerte.shop_balca
# Avatar shop villager team (ETF skin in coins-texture); also covers counters created earlier
team add muerte.shop_avatar
team join muerte.shop_avatar @e[type=minecraft:villager,tag=muerte.shop_avatar_villager]

# ---- Avatars (a zombie bought by a player at the Avatar shop); owner = muerte.avatar id; price in netherite coins
scoreboard objectives add muerte.owner dummy
# Per-player avatar id (persistent, never reset); $nextav is the counter
scoreboard objectives add muerte.avatar dummy
scoreboard objectives add muerte.avtimer dummy
execute unless score $nextav muerte.zskin matches 0.. run scoreboard players set $nextav muerte.zskin 0
execute unless score #aprice muerte.cell matches 1.. run scoreboard players set #aprice muerte.cell 3
