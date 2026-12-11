# Isolee : le tag #minecraft:spears n'existe que dans les versions recentes (lance)
execute if items entity @s weapon.mainhand #minecraft:spears run function muerte:ach/try {id:"w_lance"}
