# @s = vivant — arbalete chargee d'une fusee : fenetre de 10 s pour le succes « Feu d'artifice »
execute if items entity @s weapon.* minecraft:crossbow[minecraft:charged_projectiles~{projectiles:{contains:[{items:"minecraft:firework_rocket"}]}}] run scoreboard players set @s muerte.fw_t 200
