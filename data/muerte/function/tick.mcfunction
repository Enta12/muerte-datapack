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

# Décompte de start (coups pas encore comptés)
execute if score $match muerte.state matches 1 if score $grace muerte.time matches 1.. run function muerte:start/grace_tick

# Pendant le décompte : ignorer kills / morts (les coups ne comptent pas)
execute if score $match muerte.state matches 1 as @a[scores={muerte.pk=1..}] run scoreboard players set @s muerte.pk 0
execute if score $match muerte.state matches 1 as @a[scores={muerte.deaths=1..}] run scoreboard players set @s muerte.deaths 0

# Marquer les morts de cette tick avant que kill/direct n'efface deaths
execute if score $match muerte.state matches 2 as @a[tag=muerte.alive,scores={muerte.deaths=1..}] run tag @s add muerte.died_now

# Cause (chute / lave / feu / …) pour le message de reclaim uniquement
execute if score $match muerte.state matches 2 as @a[tag=muerte.died_now] run function muerte:death/detect_cause

# Kills directs d'abord : si Minecraft crédite un tueur (pk), c'est un kill
# (arme flamme / Fire Aspect inclus — pas de reclaim)
execute if score $match muerte.state matches 2 as @a[tag=muerte.participant,scores={muerte.pk=1..}] run function muerte:kill/direct

# Sans tueur crédité : mort environnementale → reclaim (cause 1–3, 5)
execute if score $match muerte.state matches 2 as @a[tag=muerte.died_now,tag=!muerte.kill_taken] if score @s muerte.cause matches 1..3 run tag @s add muerte.force_indirect
execute if score $match muerte.state matches 2 as @a[tag=muerte.died_now,tag=!muerte.kill_taken] if score @s muerte.cause matches 5 run tag @s add muerte.force_indirect

# Mort : son + passage spectateur (directe ou indirecte)
execute if score $match muerte.state matches 2 as @a[tag=muerte.died_now] run function muerte:death/handle

# Spectateurs verrouillés sur un vivant
execute if score $match muerte.state matches 2 as @a[tag=muerte.dead] run function muerte:death/spectator_tick

# Fenêtres de reclaim : 5 min puis point perdu
execute if score $match muerte.state matches 2 as @a[tag=muerte.reclaimable] run function muerte:reclaim/tick_one

# Temps restant : décompte uniquement une fois la partie active
execute if score $match muerte.state matches 2 if score $time muerte.time matches 1.. run scoreboard players remove $time muerte.time 1

# Barre de boss synchronisée pendant toute la partie
execute if score $match muerte.state matches 1.. store result bossbar muerte:timer value run scoreboard players get $time muerte.time
execute if score $match muerte.state matches 1.. run bossbar set muerte:timer players @a[tag=muerte.participant]
