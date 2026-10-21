# @s = participant qui a fait /trigger invisible

scoreboard players set @s invisible 0

execute store success score #was_inv muerte.id if entity @s[tag=muerte.invisible]
execute if score #was_inv muerte.id matches 1 run function muerte:invisible/go_visible
execute if score #was_inv muerte.id matches 0 run function muerte:invisible/go_invisible
