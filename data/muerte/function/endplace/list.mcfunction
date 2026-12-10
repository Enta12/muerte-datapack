execute store result score #n muerte.time run data get storage muerte:endplaces list
tellraw @s [{"text":"[Muerte] Lieux de la Fin : ","color":"yellow"},{"score":{"name":"#n","objective":"muerte.time"},"color":"white"}]
tellraw @s {"nbt":"list","storage":"muerte:endplaces","color":"gray"}
