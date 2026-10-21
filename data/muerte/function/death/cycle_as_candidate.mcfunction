# @s = candidat vivant suivable — calcule #next (id > follow) et #wrap (plus petit id)

# Plus petit id global (reprise de cycle)
execute if score #has_wrap muerte.id matches 0 run scoreboard players operation #wrap muerte.id = @s muerte.id
execute if score #has_wrap muerte.id matches 1 if score @s muerte.id < #wrap muerte.id run scoreboard players operation #wrap muerte.id = @s muerte.id
scoreboard players set #has_wrap muerte.id 1

# Plus petit id strictement supérieur au follow du spectateur
execute if score @s muerte.id > @a[tag=muerte._spec,limit=1] muerte.follow if score #has_next muerte.id matches 0 run scoreboard players operation #next muerte.id = @s muerte.id
execute if score @s muerte.id > @a[tag=muerte._spec,limit=1] muerte.follow if score #has_next muerte.id matches 1 if score @s muerte.id < #next muerte.id run scoreboard players operation #next muerte.id = @s muerte.id
execute if score @s muerte.id > @a[tag=muerte._spec,limit=1] muerte.follow run scoreboard players set #has_next muerte.id 1
