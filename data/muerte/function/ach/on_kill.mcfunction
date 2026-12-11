# @s = tueur (kill direct), tag muerte._victim sur la victime
execute unless score $fb muerte.state matches 1 run function muerte:ach/try {id:"firstblood"}
scoreboard players set $fb muerte.state 1

function muerte:ach/weapon

# Dernier rire : tueur encore en vie avec au plus 0,5 coeur (Health x10 <= 10)
execute unless entity @s[tag=muerte.died_now] store result score #hp muerte.coli run data get entity @s Health 10
execute unless entity @s[tag=muerte.died_now] if score #hp muerte.coli matches 1..10 run function muerte:ach/try {id:"lastlaugh"}

# Kamikaze : le tueur meurt dans la meme tick que sa victime
execute if entity @s[tag=muerte.died_now] run function muerte:ach/try {id:"kamikaze"}
execute if entity @s[tag=muerte.died_now] as @a[tag=muerte._victim] run function muerte:ach/try {id:"kamikaze"}
