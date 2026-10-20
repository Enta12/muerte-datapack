# Scoreboards de la partie
scoreboard objectives add muerte.kills dummy
scoreboard objectives add muerte.participants dummy
scoreboard objectives add muerte.time dummy
scoreboard objectives add muerte.sneak dummy
scoreboard objectives add muerte.state dummy

# Triggers (invisibilité / reclaim)
scoreboard objectives add invisible trigger
scoreboard objectives add reclaim trigger

# État : 0 = arrêtée, 1 = en cours (ne pas écraser un reload mid-partie)
execute unless score $match muerte.state matches 0.. run scoreboard players set $match muerte.state 0

# Temps restant (ticks) : 72000 (1 h) au start — ne pas écraser mid-partie
execute unless score $time muerte.time matches 0.. run scoreboard players set $time muerte.time 0
