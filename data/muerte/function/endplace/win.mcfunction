# @s = premier participant vivant arrive au Lieu de la Fin
scoreboard players set $endopen muerte.state 0
function muerte:ach/try {id:"endplace_win"}
tellraw @a[tag=muerte.participant] [{"selector":"@s","color":"gold","bold":true},{"text":" a atteint le Lieu de la Fin !","color":"light_purple"}]
function muerte:end/go
