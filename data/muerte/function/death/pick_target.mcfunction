# @s = spectateur — choisit le vivant suivable au plus petit id

scoreboard players set @s muerte.follow 0
scoreboard players set #found muerte.id 0
scoreboard players set #pick muerte.id 0
execute as @a[tag=muerte.alive,tag=!muerte.invisible] run function muerte:death/pick_min
execute if score #found muerte.id matches 1 run scoreboard players operation @s muerte.follow = #pick muerte.id
