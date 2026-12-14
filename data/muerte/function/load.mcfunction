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

# ---- Zombies a skin (equipe par variante, lue par ETF cote client)
scoreboard objectives add muerte.zskin dummy
# Morts sur l'ile par joueur (nom), cumulees entre les parties : ne pas reset
scoreboard objectives add muerte.zdeaths dummy
# Probabilite en pour mille, par zombie qui apparait en partie (ne pas ecraser)
execute unless score #chance muerte.zskin matches 0.. run scoreboard players set #chance muerte.zskin 20
execute unless score $next muerte.zskin matches 0.. run scoreboard players set $next muerte.zskin 0
# Variantes : id, player (nom du joueur), weight, health, equipment optionnel. Texture : ETF dans coins-texture
execute unless data storage muerte:config zombie_skins run data modify storage muerte:config zombie_skins set value [{id:"enta12",player:"Enta12",weight:1,health:100}]

# ---- Avatars (zombie transforme par un joueur) : proprietaire = muerte.id ; prix en pieces netherite
scoreboard objectives add muerte.owner dummy
# Id d'avatar du joueur (persistant, jamais reset) ; $nextav = compteur
scoreboard objectives add muerte.avatar dummy
scoreboard objectives add muerte.avtimer dummy
scoreboard players set #4 muerte.zskin 4
execute unless score $nextav muerte.zskin matches 0.. run scoreboard players set $nextav muerte.zskin 0
execute unless score #aprice muerte.cell matches 1.. run scoreboard players set #aprice muerte.cell 3

# Equipes ETF des variantes par defaut (une equipe par variante : muerte.zs_<id>)
team add muerte.zs_enta12
# Migration : anciens mannequins / zombies invisibles de la version mannequin
kill @e[type=minecraft:mannequin,tag=muerte.zskin_m]
effect clear @e[type=minecraft:zombie,tag=muerte.skin] minecraft:invisibility
attribute @e[type=minecraft:zombie,tag=muerte.skin] minecraft:scale base reset

team add muerte.shop_balca
