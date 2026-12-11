# @s = participant vivant (hors esprit / duelliste), at @s — Brume carree, overworld uniquement
# #d = distance au bord : <= 0 dedans, > 0 dehors

execute unless dimension minecraft:overworld run return fail

execute store result score #px muerte.fog run data get entity @s Pos[0]
execute store result score #pz muerte.fog run data get entity @s Pos[2]
scoreboard players operation #dx muerte.fog = #px muerte.fog
scoreboard players operation #dx muerte.fog -= $cx muerte.fog
scoreboard players operation #dz muerte.fog = #pz muerte.fog
scoreboard players operation #dz muerte.fog -= $cz muerte.fog
execute if score #dx muerte.fog matches ..-1 run scoreboard players operation #dx muerte.fog *= #m1 muerte.fog
execute if score #dz muerte.fog matches ..-1 run scoreboard players operation #dz muerte.fog *= #m1 muerte.fog
scoreboard players operation #d muerte.fog = #dx muerte.fog
scoreboard players operation #d muerte.fog > #dz muerte.fog
scoreboard players operation #d muerte.fog -= $r muerte.fog

# Succes « Brumeux » : retour dans l'ile apres plus de 10 s de brume
execute if score #d muerte.fog matches ..0 if score @s muerte.fog matches 200.. run function muerte:ach/try {id:"brumeux"}

# Hors de l'ile apres un retour du Colisee / d'un Esprit : exempte jusqu'a la premiere entree dans l'ile
execute if entity @s[tag=muerte.hub] if score #d muerte.fog matches ..0 run tag @s remove muerte.hub
execute if entity @s[tag=muerte.hub] run return 0

# Horloge : 1 tick sur 20 pour les sons / messages
execute store result score #t muerte.fog run time query gametime
scoreboard players operation #t muerte.fog %= #20 muerte.fog

execute if score #d muerte.fog matches ..-11 run function muerte:border/inside
execute if score #d muerte.fog matches -10..0 run function muerte:border/warn
execute if score #d muerte.fog matches 1.. run function muerte:border/outside
