# Mise en place au start : jour, scores, bossbar, décompte

execute in minecraft:overworld run time set day

# Kills de la partie à zéro (+ compteurs de détection)
scoreboard players set @a[tag=muerte.participant] muerte.kills 0
scoreboard players set @a[tag=muerte.participant] muerte.pk 0
scoreboard players set @a[tag=muerte.participant] muerte.deaths 0
tag @a remove muerte.kill_taken
tag @a remove muerte.reclaimable
tag @a remove muerte.force_indirect
scoreboard players set @a muerte.cause 0
scoreboard players set @a muerte.reclaim_t 0
scoreboard players set @a muerte.slot 0
scoreboard players set $next muerte.slot 0
scoreboard players set @a[tag=muerte.participant] reclaim 0

# Spectateurs / vivants / invisibilité de la partie précédente
tag @a remove muerte.dead
tag @a remove muerte.alive
tag @a remove muerte.died_now
tag @a remove muerte.invisible
scoreboard players set @a muerte.follow 0
scoreboard players set @a muerte.sneak_was 0
scoreboard players set @a muerte.sneak 0
scoreboard players set @a muerte.attach_cd 0
scoreboard players set @a[tag=muerte.participant] invisible 0
effect clear @a[tag=muerte.participant] minecraft:blindness
kill @e[type=marker,tag=muerte.lock]
execute as @a[tag=muerte.participant] unless score @s muerte.id matches 1.. run function muerte:death/assign_id

# Brume, Colisee, Pacte, Lieu de la Fin : remise a zero de la partie precedente
tag @a remove muerte.armored
tag @a remove muerte.place_armed
tag @a remove muerte.pl_near
tag @a remove muerte.revenant
scoreboard players set @a muerte.claims 0
scoreboard players set @a muerte.fw_t 0
scoreboard players set @a muerte.tnt_t 0
tag @a remove muerte.hub
tag @a remove muerte.spirit
tag @a remove muerte.duelist
tag @a remove muerte.pact
tag @a remove muerte.pact_wait
tag @a remove muerte.pact_tp
execute as @a[tag=muerte.participant] run function muerte:pact/refresh
tag @a remove muerte.brume_death
tag @a remove muerte.bountied
scoreboard players set @a[tag=muerte.participant] muerte.bonus 0
scoreboard players set $paused muerte.state 0
scoreboard players set @a muerte.fog 0
scoreboard players set @a muerte.killer 0
scoreboard players set @a muerte.target 0
scoreboard players set @a muerte.potion_t 0
scoreboard players set $phase muerte.coli 0
scoreboard players set $n muerte.coli 0
scoreboard players reset $revealed muerte.state
scoreboard players reset $endopen muerte.state
scoreboard players reset $endwon muerte.state
execute if data storage muerte:match endplace.dim run function muerte:endplace/unforce with storage muerte:match endplace
kill @e[tag=muerte.endmark]

# Nombre de participants enregistré (recompte des inscrits connectés)
scoreboard players set $count muerte.participants 0
execute as @a[tag=muerte.participant] run scoreboard players add $count muerte.participants 1

# Temps restant : 1 heure (72000 ticks)
scoreboard players set $time muerte.time 72000

# État : décompte (les coups ne comptent pas encore)
scoreboard players set $match muerte.state 1
function zskin:island_on

# Barre de boss — temps restant
bossbar remove muerte:timer
bossbar add muerte:timer {"text":"Temps restant","color":"yellow"}
bossbar set muerte:timer color yellow
# Jaune = meme accent que les messages [Muerte] / locator
bossbar set muerte:timer style progress
bossbar set muerte:timer max 72000
bossbar set muerte:timer value 72000
bossbar set muerte:timer visible true
bossbar set muerte:timer players @a[tag=muerte.participant]

# Titre d'annonce, puis décompte 5 s (géré dans tick via $grace)
title @a[tag=muerte.participant] times 5 15 5
title @a[tag=muerte.participant] title {"text":"Île de la Muerte","color":"gold","bold":true}
title @a[tag=muerte.participant] subtitle {"text":"La partie commence…","color":"gray"}

# Son de début (spawn wither — plus net qu'un son de dragon)
execute as @a[tag=muerte.participant] at @s run playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 0.6 1

# 120 ticks = 1 s d'annonce + 5 s de décompte (5→1), puis go
scoreboard players set $grace muerte.time 120
