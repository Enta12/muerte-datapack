# @s = joueur, meme dimension que le lieu — #dir : 0 N, 1 NE, 2 E, 3 SE, 4 S, 5 SO, 6 O, 7 NO (+Z = sud, +X = est)
execute store result score #px muerte.coli run data get entity @s Pos[0]
execute store result score #pz muerte.coli run data get entity @s Pos[2]
execute store result score #dx muerte.coli run data get storage muerte:match endplace.x
execute store result score #dz muerte.coli run data get storage muerte:match endplace.z
scoreboard players operation #dx muerte.coli -= #px muerte.coli
scoreboard players operation #dz muerte.coli -= #pz muerte.coli

scoreboard players operation #ax muerte.coli = #dx muerte.coli
scoreboard players operation #az muerte.coli = #dz muerte.coli
execute if score #ax muerte.coli matches ..-1 run scoreboard players operation #ax muerte.coli *= #m1 muerte.fog
execute if score #az muerte.coli matches ..-1 run scoreboard players operation #az muerte.coli *= #m1 muerte.fog
scoreboard players operation #ax2 muerte.coli = #ax muerte.coli
scoreboard players operation #ax2 muerte.coli += #ax muerte.coli
scoreboard players operation #az2 muerte.coli = #az muerte.coli
scoreboard players operation #az2 muerte.coli += #az muerte.coli

# Distance approchee : grand + petit / 2
scoreboard players operation #big muerte.coli = #ax muerte.coli
scoreboard players operation #big muerte.coli > #az muerte.coli
scoreboard players operation #small muerte.coli = #ax muerte.coli
scoreboard players operation #small muerte.coli < #az muerte.coli
scoreboard players set #two muerte.coli 2
scoreboard players operation #small muerte.coli /= #two muerte.coli
scoreboard players operation #big muerte.coli += #small muerte.coli

# Direction (8 points)
scoreboard players set #diag muerte.coli 1
execute if score #az2 muerte.coli < #ax muerte.coli run scoreboard players set #diag muerte.coli 0
execute if score #ax2 muerte.coli < #az muerte.coli run scoreboard players set #diag muerte.coli 0
execute if score #az2 muerte.coli < #ax muerte.coli if score #dx muerte.coli matches 1.. run scoreboard players set #dir muerte.coli 2
execute if score #az2 muerte.coli < #ax muerte.coli if score #dx muerte.coli matches ..0 run scoreboard players set #dir muerte.coli 6
execute if score #ax2 muerte.coli < #az muerte.coli if score #dz muerte.coli matches ..-1 run scoreboard players set #dir muerte.coli 0
execute if score #ax2 muerte.coli < #az muerte.coli if score #dz muerte.coli matches 0.. run scoreboard players set #dir muerte.coli 4
execute if score #diag muerte.coli matches 1 if score #dx muerte.coli matches 1.. if score #dz muerte.coli matches ..-1 run scoreboard players set #dir muerte.coli 1
execute if score #diag muerte.coli matches 1 if score #dx muerte.coli matches 1.. if score #dz muerte.coli matches 0.. run scoreboard players set #dir muerte.coli 3
execute if score #diag muerte.coli matches 1 if score #dx muerte.coli matches ..0 if score #dz muerte.coli matches 0.. run scoreboard players set #dir muerte.coli 5
execute if score #diag muerte.coli matches 1 if score #dx muerte.coli matches ..0 if score #dz muerte.coli matches ..-1 run scoreboard players set #dir muerte.coli 7

execute if score #big muerte.coli matches ..6 run return run tellraw @s [{"text":"[Muerte] Tu es juste la ! / You're right there!","color":"light_purple","bold":true}]

tellraw @s [{"text":"[Muerte] ","color":"yellow"},{"nbt":"endplace.name_fr","storage":"muerte:match","color":"white"},{"text":" : environ ","color":"gray"},{"score":{"name":"#big","objective":"muerte.coli"},"color":"light_purple","bold":true},{"text":" blocs / blocks, direction ","color":"gray"}]
execute if score #dir muerte.coli matches 0 run tellraw @s {"text":"  Nord / North (N)","color":"white"}
execute if score #dir muerte.coli matches 1 run tellraw @s {"text":"  Nord-Est / North-East (NE)","color":"white"}
execute if score #dir muerte.coli matches 2 run tellraw @s {"text":"  Est / East (E)","color":"white"}
execute if score #dir muerte.coli matches 3 run tellraw @s {"text":"  Sud-Est / South-East (SE)","color":"white"}
execute if score #dir muerte.coli matches 4 run tellraw @s {"text":"  Sud / South (S)","color":"white"}
execute if score #dir muerte.coli matches 5 run tellraw @s {"text":"  Sud-Ouest / South-West (SO / SW)","color":"white"}
execute if score #dir muerte.coli matches 6 run tellraw @s {"text":"  Ouest / West (O / W)","color":"white"}
execute if score #dir muerte.coli matches 7 run tellraw @s {"text":"  Nord-Ouest / North-West (NO / NW)","color":"white"}
execute at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 1 1.4
