data modify storage muerte:coliseum on set value 1b
execute unless data storage muerte:coliseum a.dim run tellraw @s {"text":"[Muerte] Colisee active, mais le point a n'est pas defini (coliseum/set_a).","color":"gold"}
execute unless data storage muerte:coliseum b.dim run tellraw @s {"text":"[Muerte] Colisee active, mais le point b n'est pas defini (coliseum/set_b).","color":"gold"}
tellraw @s {"text":"[Muerte] Colisee active (4 participants minimum).","color":"green"}
