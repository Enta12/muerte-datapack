# @s = gagnant (tag muerte.winner), appele par end/go hors mode test.
# Serie consecutive : +1 pour le gagnant, 0 pour les autres participants. Les absents gardent la leur.
execute unless score @s muerte.wins matches 0.. run scoreboard players set @s muerte.wins 0
scoreboard players add @s muerte.wins 1
scoreboard players set @a[tag=muerte.participant,tag=!muerte.winner] muerte.wins 0
execute if score @s muerte.wins matches 2.. run tellraw @a[tag=muerte.participant] [{"selector":"@s","color":"gold","bold":true},{"text":" enchaine ","color":"yellow"},{"score":{"name":"@s","objective":"muerte.wins"},"color":"white","bold":true},{"text":" victoires ! / is on a ","color":"yellow"},{"score":{"name":"@s","objective":"muerte.wins"},"color":"white","bold":true},{"text":"-win streak!","color":"yellow"}]
