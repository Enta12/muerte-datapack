# Marque la Cellule {id} prete a la vente : consomme la tete de wither squelette tenue en main (farm survie).
# Usage : /function muerte:cell/seal {id:1}   (la Cellule doit etre « a remplir »)
$scoreboard players set #idchk muerte.cell $(id)
execute unless score #idchk muerte.cell matches 1..16 run tellraw @s {"text":"[Muerte] Cellule : id entre 1 et 16.","color":"red"}
execute unless score #idchk muerte.cell matches 1..16 run return fail
$execute unless score #c$(id) muerte.cell matches 1 run tellraw @s {"text":"[Muerte] La Cellule $(id) n'est pas « a remplir » (cell/set d'abord, ou elle est deja prete / vendue).","color":"red"}
$execute unless score #c$(id) muerte.cell matches 1 run return fail
execute unless items entity @s weapon.mainhand minecraft:wither_skeleton_skull run tellraw @s {"text":"[Muerte] Tiens une tete de wither squelette en main (elle doit venir du farm).","color":"red"}
execute unless items entity @s weapon.mainhand minecraft:wither_skeleton_skull run return fail

clear @s minecraft:wither_skeleton_skull 1
$scoreboard players set #c$(id) muerte.cell 2
$tellraw @s {"text":"[Muerte] Cellule $(id) prete : le Pacte est en vente.","color":"green"}
playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 1 1
