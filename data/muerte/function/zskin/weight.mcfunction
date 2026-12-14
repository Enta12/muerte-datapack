# Macro : $(weight) $(player) de la variante courante. Resultat dans #w.
scoreboard players set #d muerte.zskin 0
$scoreboard players set #w muerte.zskin $(weight)
$execute if score $(player) muerte.zdeaths matches 0.. run scoreboard players operation #d muerte.zskin = $(player) muerte.zdeaths
scoreboard players operation #w muerte.zskin += #d muerte.zskin
