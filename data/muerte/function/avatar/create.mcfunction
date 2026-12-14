# @s = acheteur (at @s). Macro : $(player) de la variante. Pose l'avatar : immobile, invulnerable
# et sans IA dans le Hub (il ne peut donc pas attaquer), mais il ramasse l'equipement jete.
$summon minecraft:zombie ~ ~ ~ {Tags:["muerte.avatar","muerte.zrolled","muerte._new"],NoAI:1b,Invulnerable:1b,CanPickUpLoot:1b,PersistenceRequired:1b,CustomNameVisible:1b,CustomName:{text:"Avatar de $(player)",color:"light_purple"}}
execute as @e[type=minecraft:zombie,tag=muerte._new,limit=1] at @s run function muerte:avatar/setup
