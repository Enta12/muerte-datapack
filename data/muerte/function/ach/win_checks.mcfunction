# @s = gagnant (appele par end/go avant le nettoyage)
function muerte:ach/try {id:"win"}
execute unless entity @s[tag=muerte.armored] run function muerte:ach/try {id:"naked"}

execute if items entity @s armor.head minecraft:netherite_helmet run function muerte:ach/try {id:"w_netherite"}
execute if items entity @s armor.chest minecraft:netherite_chestplate run function muerte:ach/try {id:"w_netherite"}
execute if items entity @s armor.legs minecraft:netherite_leggings run function muerte:ach/try {id:"w_netherite"}
execute if items entity @s armor.feet minecraft:netherite_boots run function muerte:ach/try {id:"w_netherite"}

# 0,5 coeur : Health x10 <= 10
execute store result score #hp muerte.coli run data get entity @s Health 10
execute if score #hp muerte.coli matches ..10 run function muerte:ach/try {id:"w_halfheart"}

# Speedrun : moins de 20 min (temps restant >= 72000 - 24000)
execute if score $time muerte.time matches 48000.. run function muerte:ach/try {id:"speedrun"}

execute if score @s muerte.kills matches 0 run function muerte:ach/try {id:"pacifist"}
execute if entity @s[tag=muerte.revenant] run function muerte:ach/try {id:"revenant"}

# Exterminateur : au moins 3 participants et kills >= participants - 1
scoreboard players operation #k muerte.coli = @s muerte.kills
scoreboard players operation #n muerte.coli = $count muerte.participants
scoreboard players remove #n muerte.coli 1
execute if score $count muerte.participants matches 3.. if score #k muerte.coli >= #n muerte.coli run function muerte:ach/try {id:"exterminator"}
