# Réactiver les triggers pour les participants inscrits
execute as @a[tag=muerte.participant] run scoreboard players enable @s invisible
execute as @a[tag=muerte.participant] run scoreboard players enable @s reclaim

# Décompte de start (coups pas encore comptés)
execute if score $match muerte.state matches 1 if score $grace muerte.time matches 1.. run function muerte:start/grace_tick

# Temps restant : décompte uniquement une fois la partie active
execute if score $match muerte.state matches 2 if score $time muerte.time matches 1.. run scoreboard players remove $time muerte.time 1

# Barre de boss synchronisée pendant toute la partie
execute if score $match muerte.state matches 1.. store result bossbar muerte:timer value run scoreboard players get $time muerte.time
execute if score $match muerte.state matches 1.. run bossbar set muerte:timer players @a[tag=muerte.participant]
