# @s = spectateur — passe au vivant suivable suivant (ignore muerte.invisible)

scoreboard players set #next muerte.id 0
scoreboard players set #has_next muerte.id 0
scoreboard players set #wrap muerte.id 0
scoreboard players set #has_wrap muerte.id 0

tag @s add muerte._spec
execute as @a[tag=muerte.alive,tag=!muerte.invisible] run function muerte:death/cycle_as_candidate
tag @s remove muerte._spec

execute if score #has_next muerte.id matches 1 run scoreboard players operation @s muerte.follow = #next muerte.id
execute unless score #has_next muerte.id matches 1 if score #has_wrap muerte.id matches 1 run scoreboard players operation @s muerte.follow = #wrap muerte.id

# Laisse le client quitter l'ancien /spectate avant de coller la nouvelle vision
scoreboard players set @s muerte.attach_cd 5
