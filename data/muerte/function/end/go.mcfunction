# @s = gagnant (participant en survie, partie en cours)

tag @s add muerte.winner

# Succes du gagnant (pieces versees apres le nettoyage)
function muerte:ach/try {id:"win",name:"Survivant",coins:3}
execute unless entity @s[tag=muerte.armored] run function muerte:ach/try {id:"naked",name:"À poil",coins:4}

# Colisee encore en cours a la fin : les deux duellistes touchent 1 piece netherite
execute unless score $dry muerte.state matches 1 if score $phase muerte.coli matches 1..2 run scoreboard players add @a[tag=muerte.duelist] muerte.ach_coins 1
execute if score $phase muerte.coli matches 1..2 run tellraw @a[tag=muerte.duelist] {"text":"[Colisee] La partie s'acheve : +1 piece netherite pour le duel.","color":"gold"}

# Baux des Pactes : -1 partie
execute unless score $dry muerte.state matches 1 run function muerte:pact/lease_all

# 1–2. Titre avec le nom du gagnant
title @a[tag=muerte.participant] times 10 70 20
title @a[tag=muerte.participant] title [{"selector":"@a[tag=muerte.winner,limit=1]","color":"gold","bold":true}]
title @a[tag=muerte.participant] subtitle {"text":"a gagne l'Ile de la Muerte !","color":"yellow"}

# Son + particules de victoire
execute at @s run playsound minecraft:ui.toast.challenge_complete master @a[tag=muerte.participant] ~ ~ ~ 1 1
execute at @s run playsound minecraft:entity.player.levelup master @a[tag=muerte.participant] ~ ~ ~ 1 0.8
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.6 1 0.6 0.15 100
execute at @s run particle minecraft:firework ~ ~1.2 ~ 0.8 0.8 0.8 0.05 50

# 3. Tout le monde sur le gagnant, repasse en survie
gamemode survival @a[tag=muerte.participant]
tp @a[tag=muerte.participant] @s

# Effet de résurrection pour ceux qui étaient morts (totem : particules + son)
execute as @a[tag=muerte.dead] at @s run function muerte:end/resurrect

# Pseudo du gagnant pour coins:winner + portraits des pièces
function muerte:end/resolve_name
execute unless data storage muerte:temp portrait run tellraw @a[tag=muerte.participant] {"text":"[Muerte] Impossible de lire le pseudo du gagnant — victoire coins non enregistree.","color":"red"}
execute if data storage muerte:temp portrait run tellraw @a[tag=muerte.participant] [{"text":"[Muerte] Victoire : ","color":"gray"},{"nbt":"portrait","storage":"muerte:temp","color":"gold"}]

# Portrait figé pour les pièces par kill (coins:* réécrit coins:temp)
data remove storage muerte:reward portrait
data modify storage muerte:reward portrait set from storage muerte:temp portrait

# Serie de victoires (prime sur le gagnant a la partie suivante) — pas en mode test
execute unless score $dry muerte.state matches 1 run function muerte:bounty/streak
execute if score $dry muerte.state matches 1 run tellraw @a[tag=muerte.participant] {"text":"[Muerte] Partie TEST : aucune piece, aucun Succes, aucune victoire ni serie enregistree.","color":"light_purple"}

# 4. Enregistrer le gagnant (meme appel que /function coins:winner {portrait:"..."})
execute unless score $dry muerte.state matches 1 if data storage muerte:temp portrait run function coins:winner with storage muerte:temp

# 5a. Gagnant : 1 pièce par participant (nombre de joueurs)
execute store result storage muerte:temp count int 1 run scoreboard players get $count muerte.participants
execute unless score $dry muerte.state matches 1 run function coins:draw with storage muerte:temp

# 5b. Tout le monde (gagnant compris) : 1 pièce par kill
execute unless score $dry muerte.state matches 1 if data storage muerte:reward portrait run function muerte:end/reward_kills

# 6. Récap kills (haut → bas) + nombre de participants
function muerte:end/recap
tellraw @a[tag=muerte.participant] [{"text":"Participants : ","color":"gray"},{"score":{"name":"$count","objective":"muerte.participants"},"color":"white"}]

# 7. Nettoyage (inscrits, spectateurs, invisibilité, bossbar, actionbar, reclaim, kills)
title @a[tag=muerte.participant] actionbar {"text":""}
tag @s remove muerte.winner
function muerte:cleanup/run
