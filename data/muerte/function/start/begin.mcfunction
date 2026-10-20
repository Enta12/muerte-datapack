# Mise en place au start : jour, scores, bossbar, décompte

execute in minecraft:overworld run time set day

# Kills de la partie à zéro (+ compteurs de détection)
scoreboard players set @a[tag=muerte.participant] muerte.kills 0
scoreboard players set @a[tag=muerte.participant] muerte.pk 0
scoreboard players set @a[tag=muerte.participant] muerte.deaths 0
tag @a remove muerte.kill_taken

# Nombre de participants enregistré (recompte des inscrits connectés)
scoreboard players set $count muerte.participants 0
execute as @a[tag=muerte.participant] run scoreboard players add $count muerte.participants 1

# Temps restant : 1 heure (72000 ticks)
scoreboard players set $time muerte.time 72000

# État : décompte (les coups ne comptent pas encore)
scoreboard players set $match muerte.state 1

# Barre de boss — temps restant
bossbar remove muerte:timer
bossbar add muerte:timer {"text":"Temps restant","color":"yellow"}
bossbar set muerte:timer color yellow
bossbar set muerte:timer style progress
bossbar set muerte:timer max 72000
bossbar set muerte:timer value 72000
bossbar set muerte:timer visible true
bossbar set muerte:timer players @a[tag=muerte.participant]

# Titre d'annonce, puis décompte 5 s (géré dans tick via $grace)
title @a[tag=muerte.participant] times 5 15 5
title @a[tag=muerte.participant] title {"text":"Île de la Muerte","color":"gold","bold":true}
title @a[tag=muerte.participant] subtitle {"text":"La partie commence…","color":"gray"}

# 120 ticks = 1 s d'annonce + 5 s de décompte (5→1), puis go
scoreboard players set $grace muerte.time 120
