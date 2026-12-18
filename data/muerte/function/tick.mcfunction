# Après cleanup : retirer les tags des joueurs qui se reconnectent (scores déjà reset *)
execute as @a unless score @s muerte.meta = $epoch muerte.meta run function muerte:cleanup/strip_player

# Réactiver les triggers pour les participants inscrits
execute as @a[tag=muerte.participant] run scoreboard players enable @s invisible
execute as @a[tag=muerte.participant] run scoreboard players enable @s reclaim
execute as @a[tag=muerte.participant] run scoreboard players enable @s endtp

# /trigger endtp : le dernier vivant se téléporte au point de fin
execute as @a[tag=muerte.participant,scores={endtp=1..}] run function muerte:endpoint/from_trigger

# /trigger invisible : bascule suivable / non suivable
execute as @a[tag=muerte.participant,scores={invisible=1..}] run function muerte:invisible/toggle

# /trigger reclaim : feedback meme hors partie
execute as @a[tag=muerte.participant,scores={reclaim=1..}] run function muerte:reclaim/from_trigger

# /trigger help : aide bilingue (disponible pour tout le monde, partie ou non)
scoreboard players enable @a help
execute as @a[scores={help=1..}] run function muerte:help/trigger

# Pause admin : tout est gele (les autres blocs ne tournent que pour state 1 ou 2)
execute if score $match muerte.state matches 3 run function muerte:admin/pause_tick

# Décompte de start (coups pas encore comptés)
execute if score $match muerte.state matches 1 if score $grace muerte.time matches 1.. run function muerte:start/grace_tick

# Pendant le décompte : ignorer kills / morts (les coups ne comptent pas)
execute if score $match muerte.state matches 1 as @a[scores={muerte.pk=1..}] run scoreboard players set @s muerte.pk 0
execute if score $match muerte.state matches 1 as @a[scores={muerte.deaths=1..}] run scoreboard players set @s muerte.deaths 0

# Marquer les morts de cette tick avant que kill/direct n'efface deaths
execute if score $match muerte.state matches 2 as @a[tag=muerte.alive,scores={muerte.deaths=1..}] run tag @s add muerte.died_now

# Cause (chute / lave / feu / …) pour le message de reclaim uniquement
execute if score $match muerte.state matches 2 as @a[tag=muerte.died_now] run function muerte:death/detect_cause

# Mort causee par un Avatar : kill pour son proprietaire, Succes secret pour la victime
execute if score $match muerte.state matches 2 unless entity @a[scores={muerte.pk=1..}] as @a[tag=muerte.died_now,tag=!muerte.kill_taken] at @s run function muerte:avatar/credit

# Kills directs d'abord : si Minecraft crédite un tueur (pk), c'est un kill
# (arme flamme / Fire Aspect inclus — pas de reclaim)
execute if score $match muerte.state matches 2 as @a[tag=muerte.participant,tag=!muerte.duelist,scores={muerte.pk=1..}] run function muerte:kill/direct

# Sans tueur crédité : mort environnementale → reclaim (cause 1–3, 5)
execute if score $match muerte.state matches 2 as @a[tag=muerte.died_now,tag=!muerte.kill_taken] if score @s muerte.cause matches 1..3 run tag @s add muerte.force_indirect
execute if score $match muerte.state matches 2 as @a[tag=muerte.died_now,tag=!muerte.kill_taken] if score @s muerte.cause matches 5..7 run tag @s add muerte.force_indirect

# Mort : son + passage spectateur (directe ou indirecte)
execute if score $match muerte.state matches 2 as @a[tag=muerte.died_now] run function muerte:death/handle

# Spectateurs verrouillés sur un vivant
execute if score $match muerte.state matches 2 as @a[tag=muerte.dead,tag=!muerte.duelist] run function muerte:death/spectator_tick

# Fenêtres de reclaim : 5 min puis point perdu
execute if score $match muerte.state matches 2 as @a[tag=muerte.reclaimable] run function muerte:reclaim/tick_one

# Temps restant : décompte uniquement une fois la partie active
execute if score $match muerte.state matches 2 if score $time muerte.time matches 1.. run scoreboard players remove $time muerte.time 1

# Barre de boss synchronisée pendant toute la partie
execute if score $match muerte.state matches 1.. store result bossbar muerte:timer value run scoreboard players get $time muerte.time
execute if score $match muerte.state matches 1.. run bossbar set muerte:timer players @a[tag=muerte.participant]

# ---------------- Brume : participants vivants hors Colisee / esprits
execute if score $match muerte.state matches 2 if score $r muerte.fog matches 1.. as @a[tag=muerte.alive,tag=!muerte.spirit] at @s run function muerte:border/check

# ---------------- Lieu de la Fin : revele a T-10 min, ouvert a 0, premier arrive gagne
execute if score $match muerte.state matches 2 if score $time muerte.time matches ..12000 unless score $revealed muerte.state matches 1 run function muerte:endplace/reveal
execute if score $match muerte.state matches 2 if score $time muerte.time matches 0 unless score $endopen muerte.state matches 1 unless score $endwon muerte.state matches 1 run function muerte:endplace/open
execute if score $revealed muerte.state matches 1 as @e[type=minecraft:marker,tag=muerte.endmark] at @s run function muerte:endplace/fx
execute if score $revealed muerte.state matches 1 as @e[type=minecraft:armor_stand,tag=muerte.endmark,tag=!muerte.wpset] run function muerte:endplace/waypoint
execute if score $match muerte.state matches 2 if score $endopen muerte.state matches 1 as @e[type=minecraft:marker,tag=muerte.endmark,limit=1] at @s as @a[tag=muerte.alive,tag=!muerte.spirit,distance=..3,limit=1,sort=nearest] run function muerte:endplace/win

# ---------------- Colisee
execute if score $match muerte.state matches 2 if score $phase muerte.coli matches 1.. run function muerte:coliseum/tick
execute if score $phase muerte.coli matches 3.. as @a[tag=muerte.duelist] run function muerte:coliseum/release

# ---------------- Succes
# Armure portee pendant la partie (Succes « A poil »)
execute if score $match muerte.state matches 1..2 as @a[tag=muerte.participant,tag=!muerte.armored] if items entity @s armor.* * run tag @s add muerte.armored
# Potions lancees (Succes « Alchimiste », heuristique : kill dans les 10 s)
execute as @a[tag=muerte.participant,scores={muerte.sp=1..}] run function muerte:ach/potion_thrown
execute as @a[tag=muerte.participant,scores={muerte.lp=1..}] run function muerte:ach/potion_thrown
execute as @a[scores={muerte.potion_t=1..}] run scoreboard players remove @s muerte.potion_t 1
# /trigger claim : Succes manuel
scoreboard players enable @a claim
execute as @a[scores={claim=1..}] run function muerte:ach/claim
# Paiement des pieces (toutes les 5 s) : hors partie, ou pour les non-participants
execute store result score #g muerte.coli run time query gametime
scoreboard players operation #g muerte.coli %= #100 muerte.coli
execute if score #g muerte.coli matches 0 as @a[scores={muerte.ach_coins=1..}] unless score $match muerte.state matches 1..3 run function muerte:ach/pay
execute if score #g muerte.coli matches 0 as @a[tag=!muerte.participant,scores={muerte.ach_coins=1..}] run function muerte:ach/pay

# ---------------- Pacte / Esprit / Boutique
execute if score $match muerte.state matches 2 as @a[tag=muerte.pactholder,tag=muerte.alive,tag=!muerte.spirit] run function muerte:pact/scan
execute as @e[type=minecraft:interaction,tag=muerte.shop] at @s if data entity @s interaction run function muerte:shop/click
# Shop priest: Balca skin team (read by ETF) set once, also on counters created earlier
execute as @e[type=minecraft:villager,tag=muerte.shop_villager,tag=!muerte.shop_skin2] at @s run function muerte:shop/skin

# ---------------- Succes natifs : suivis par tick
execute if score $match muerte.state matches 2 as @a[tag=muerte.alive] run function muerte:ach/fw_scan
execute as @a[scores={muerte.fw_t=1..}] run scoreboard players remove @s muerte.fw_t 1
execute if score $match muerte.state matches 2 as @a[tag=muerte.alive] at @s if entity @e[type=minecraft:tnt,distance=..10] run scoreboard players set @s muerte.tnt_t 4
execute as @a[scores={muerte.tnt_t=1..}] run scoreboard players remove @s muerte.tnt_t 1
execute if score $match muerte.state matches 2 as @a[tag=muerte.alive] if items entity @s weapon.mainhand #muerte:music_discs run function muerte:ach/disc_hold
execute if score $match muerte.state matches 2 as @a[tag=muerte.participant,scores={muerte.rec=1..}] run function muerte:ach/disc_play
execute unless score $match muerte.state matches 2 as @a[scores={muerte.rec=1..}] run scoreboard players set @s muerte.rec 0
execute as @a[tag=muerte.pact_tp] run function muerte:pact/late_check

# Pseudo cache sous une tete / un crane
execute as @a[tag=muerte.participant,scores={muerte.id=1..}] run function muerte:nametag/update

# Pactes de Balca : etat du sceau verifie quand le Pacte est pris en main, a l'arrivee dans l'inventaire
# (avancement interne) et par un balayage de securite toutes les 5 minutes (plus chaque seconde)
execute as @a[tag=muerte.pactholder] run function muerte:pact/held_check
execute store result score #g muerte.coli run time query gametime
scoreboard players operation #g muerte.coli %= #6000 muerte.coli
execute if score #g muerte.coli matches 0 as @a run function muerte:pact/refresh

# Esprits : particules quand ils bougent
execute as @a[tag=muerte.spirit,tag=muerte.alive] if score @s muerte.walk matches 1.. at @s run particle minecraft:soul ~ ~0.1 ~ 0.25 0.05 0.25 0.01 3
execute as @a[tag=muerte.spirit,tag=muerte.alive] if score @s muerte.sprint matches 1.. at @s run particle minecraft:soul_fire_flame ~ ~0.1 ~ 0.25 0.05 0.25 0.01 4
scoreboard players set @a[tag=muerte.spirit] muerte.walk 0
scoreboard players set @a[tag=muerte.spirit] muerte.sprint 0

# ---------------- Avatars: shop counter (buy, then send to an end place), transformation animation
execute as @e[type=minecraft:zombie,tag=muerte.av_anim] at @s run function muerte:avatar/anim
execute as @e[type=minecraft:interaction,tag=muerte.shop_avatar] at @s if data entity @s interaction run function muerte:avatar/click
