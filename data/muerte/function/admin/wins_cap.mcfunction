# Admin : plafond de l'exposant de la prime. Usage : /function muerte:admin/wins_cap {value:6}  (6 -> 64 pieces max)
$scoreboard players set #cap muerte.wins $(value)
$tellraw @s {"text":"[Muerte] Prime plafonnee a 2^$(value) pieces.","color":"green"}
