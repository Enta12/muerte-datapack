# Admin: chance (per mille, 0-1000) that a spawned zombie gets a skin, in or out of a game.
# /function muerte:admin/zombie_chance {value:20}  (20 = 2 %)
$scoreboard players set #chance muerte.zskin $(value)
execute if score #chance muerte.zskin matches ..-1 run scoreboard players set #chance muerte.zskin 0
execute if score #chance muerte.zskin matches 1001.. run scoreboard players set #chance muerte.zskin 1000
$tellraw @s {"text":"[Muerte] Zombies a skin : $(value) pour mille par zombie apparu.","color":"green"}
