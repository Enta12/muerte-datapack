# @s = tueur — arme en main principale au moment du kill (heuristique)
execute if items entity @s weapon.mainhand minecraft:mace run function muerte:ach/try {id:"w_mace"}
execute if items entity @s weapon.mainhand minecraft:trident run function muerte:ach/try {id:"w_trident"}
execute if items entity @s weapon.mainhand minecraft:bow run function muerte:ach/try {id:"w_bow"}
execute if items entity @s weapon.mainhand minecraft:crossbow if score @s muerte.fw_t matches 1.. run function muerte:ach/try {id:"w_firework"}
execute if items entity @s weapon.mainhand minecraft:crossbow unless score @s muerte.fw_t matches 1.. run function muerte:ach/try {id:"w_crossbow"}
execute if items entity @s weapon.mainhand #minecraft:axes run function muerte:ach/try {id:"w_axe"}
execute if items entity @s weapon.mainhand #minecraft:swords run function muerte:ach/try {id:"w_sword"}
execute unless items entity @s weapon.mainhand * run function muerte:ach/try {id:"w_fist"}
function muerte:ach/w_lance
