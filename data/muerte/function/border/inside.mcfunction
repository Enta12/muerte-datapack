# @s = dans l'ile : la jauge de brume redescend vite
execute if score @s muerte.fog matches 1.. run scoreboard players remove @s muerte.fog 3
execute if score @s muerte.fog matches ..-1 run scoreboard players set @s muerte.fog 0
