# @s = Pacte shop priest (villager), at @s. He stays a real, visible desert cleric: the team
# muerte.shop_balca is read by ETF (coins-texture, optifine/random/entity/villager/villager.properties)
# to give him the Balca skin. Without ETF he is a vanilla desert cleric.
tag @s add muerte.shop_skin2
team join muerte.shop_balca @s
data modify entity @s VillagerData merge value {type:"minecraft:desert",profession:"minecraft:cleric"}
# Clean-up of the earlier mannequin version (invisible villager + mannequin)
effect clear @s minecraft:invisibility
kill @e[type=minecraft:mannequin,tag=muerte.shop_skin,distance=..2]
