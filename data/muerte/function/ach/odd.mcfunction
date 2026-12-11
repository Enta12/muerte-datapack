# @s = mort — muerte.odd : 1 cactus, 2 baies, 3 magma, 4 feu de camp, 5 gel, 6 foudre, 7 vide, 8 etouffement, 9 faim
execute if score @s muerte.odd matches 1 run function muerte:ach/try {id:"odd_cactus"}
execute if score @s muerte.odd matches 2 run function muerte:ach/try {id:"odd_berry"}
execute if score @s muerte.odd matches 3 run function muerte:ach/try {id:"odd_magma"}
execute if score @s muerte.odd matches 4 run function muerte:ach/try {id:"odd_campfire"}
execute if score @s muerte.odd matches 5 run function muerte:ach/try {id:"odd_freeze"}
execute if score @s muerte.odd matches 6.. run function muerte:ach/try {id:"odd_misc"}
