# @s = gagnant (participant en survie, partie en cours)

tag @s add muerte.winner

# 1–2. Titre avec le nom du gagnant
title @a[tag=muerte.participant] times 10 70 20
title @a[tag=muerte.participant] title [{"selector":"@a[tag=muerte.winner,limit=1]","color":"gold","bold":true}]
title @a[tag=muerte.participant] subtitle {"text":"a gagne l'Ile de la Muerte !","color":"yellow"}

# 3. Tout le monde sur le gagnant, repasse en survie
gamemode survival @a[tag=muerte.participant]
tp @a[tag=muerte.participant] @s

# count draw = participants + kills du gagnant (avant nettoyage)
scoreboard players operation #draw muerte.kills = $count muerte.participants
scoreboard players operation #draw muerte.kills += @s muerte.kills
execute store result storage muerte:temp count int 1 run scoreboard players get #draw muerte.kills

# Pseudo du gagnant pour coins:winner
function muerte:end/resolve_name

# 4–5. Récompense coin-datapack (ne pas réécrire coins:*)
function coins:winner with storage muerte:temp
function coins:draw with storage muerte:temp

# 6. Récap kills (haut → bas) + nombre de participants
function muerte:end/recap
tellraw @a[tag=muerte.participant] [{"text":"Participants : ","color":"gray"},{"score":{"name":"$count","objective":"muerte.participants"},"color":"white"}]

# 7. Nettoyage (inscrits, spectateurs, invisibilité, bossbar, actionbar, reclaim, kills)
title @a[tag=muerte.participant] actionbar {"text":""}
tag @s remove muerte.winner
function muerte:cleanup/run
