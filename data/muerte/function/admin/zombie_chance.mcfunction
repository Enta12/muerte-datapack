# Admin : probabilite qu'un zombie qui apparait en partie ait un skin, en pour mille (0 a 1000).
# Usage : /function muerte:admin/zombie_chance {value:20}  (20 = 2 %)
$scoreboard players set #chance muerte.zskin $(value)
execute if score #chance muerte.zskin matches ..-1 run scoreboard players set #chance muerte.zskin 0
execute if score #chance muerte.zskin matches 1001.. run scoreboard players set #chance muerte.zskin 1000
$tellraw @s {"text":"[Muerte] Zombies a skin : $(value) pour mille par zombie apparu en partie.","color":"green"}
