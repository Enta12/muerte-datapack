# @s = gagnant — écrit muerte:temp.portrait (pseudo) via fill_player_head

kill @e[type=item_display,tag=muerte.name_tmp]
execute at @s run summon item_display ~ ~ ~ {Tags:["muerte.name_tmp"],view_range:0f}
execute as @s run loot replace entity @e[type=item_display,tag=muerte.name_tmp,limit=1] contents loot muerte:player_head
data modify storage muerte:temp portrait set from entity @e[type=item_display,tag=muerte.name_tmp,limit=1] item.components."minecraft:profile".name
kill @e[type=item_display,tag=muerte.name_tmp]
