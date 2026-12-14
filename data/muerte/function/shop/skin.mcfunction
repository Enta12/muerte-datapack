# @s = pretre de la boutique (villageois), at @s. Il reste un vrai villageois visible ; l'equipe
# muerte.shop_balca est lue par ETF (coins-texture, optifine/random/entity/villager/villager.properties)
# pour lui donner le skin Balca. Sans ETF : villageois vanilla.
# Profession none + biome plaine : aucune couche de profession/biome ne se dessine par-dessus le skin.
tag @s add muerte.shop_skinned
team join muerte.shop_balca @s
data modify entity @s VillagerData merge value {type:"minecraft:plains",profession:"minecraft:none"}
# Migration de l'ancienne version (mannequin + villageois invisible)
effect clear @s minecraft:invisibility
kill @e[type=minecraft:mannequin,tag=muerte.shop_skin,distance=..2]
