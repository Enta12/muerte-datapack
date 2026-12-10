# macro : n — supprime le Pacte au sol de la Cellule n ; #k = nombre supprime
$execute store result score #k muerte.cell run kill @e[type=minecraft:item,limit=1,nbt={Item:{id:"minecraft:echo_shard",components:{"minecraft:custom_data":{muerte_cell:$(n)}}}}]
