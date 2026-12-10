# Admin : fixer la serie d'un joueur. Usage : /function muerte:admin/wins_set {player:"Pseudo",value:3}
$scoreboard players set $(player) muerte.wins $(value)
$tellraw @s {"text":"[Muerte] Serie de $(player) : $(value)","color":"green"}
