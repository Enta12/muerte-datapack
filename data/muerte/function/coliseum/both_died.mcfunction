scoreboard players set @a[tag=muerte.duelist] muerte.deaths 0
tag @a remove muerte._loser
scoreboard players set $phase muerte.coli 3
tellraw @a[tag=muerte.participant] {"text":"[Colisee] Les deux duellistes sont tombes : personne ne revient.","color":"gray"}
