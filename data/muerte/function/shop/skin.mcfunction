# @s = pretre de la boutique (villageois), at @s. Le villageois reste le vrai PNJ (invisible), un mannequin
# vanilla a la skin du resource pack (assets/muerte/textures/entity/shop/balca.png, 64x64) se place sur lui.
# Meme principe que les zombies a skin (zskin). Le clic passe toujours par l'interaction (plus large que le mannequin).
tag @s add muerte.shop_skinned
effect give @s minecraft:invisibility infinite 0 true
summon minecraft:mannequin ~ ~ ~ {Tags:["muerte.shop_skin","muerte.shop_skin_new"],profile:{texture:"muerte:entity/shop/balca",model:"wide"},hide_description:1b,immovable:1b,Invulnerable:1b,NoGravity:1b,Silent:1b}
execute as @e[type=minecraft:mannequin,tag=muerte.shop_skin_new,distance=..0.5] run tp @s ~ ~ ~ ~ ~
tag @e[type=minecraft:mannequin,tag=muerte.shop_skin_new] remove muerte.shop_skin_new
