execute store result score #n muerte.time run data get storage muerte:places list
tellraw @s [{"text":"[Muerte] Lieux enregistres : ","color":"yellow"},{"score":{"name":"#n","objective":"muerte.time"},"color":"white"}]
tellraw @s {"nbt":"list[].id","storage":"muerte:places","color":"gray","separator":", "}
