# Admin : etat courant
# $match : 0 arretee, 1 decompte, 2 en cours, 3 pause
tellraw @s {"text":"[Muerte] Etat","color":"yellow","bold":true}
execute if score $match muerte.state matches 0 run tellraw @s {"text":" • Partie : arretee","color":"gray"}
execute if score $match muerte.state matches 1 run tellraw @s {"text":" • Partie : decompte","color":"gray"}
execute if score $match muerte.state matches 2 run tellraw @s {"text":" • Partie : en cours","color":"gray"}
execute if score $match muerte.state matches 3 run tellraw @s {"text":" • Partie : EN PAUSE","color":"yellow"}
execute if score $dry muerte.state matches 1 run tellraw @s {"text":" • Mode TEST (dry-run) : actif","color":"light_purple"}
tellraw @s [{"text":" • Inscrits : ","color":"gray"},{"score":{"name":"$count","objective":"muerte.participants"},"color":"white"},{"text":" — vivants : ","color":"gray"},{"score":{"name":"$alive","objective":"muerte.participants"},"color":"white"}]
tellraw @s [{"text":" • Temps restant (ticks) : ","color":"gray"},{"score":{"name":"$time","objective":"muerte.time"},"color":"white"}]
tellraw @s [{"text":" • Plafond de la prime : 2^","color":"gray"},{"score":{"name":"#cap","objective":"muerte.wins"},"color":"white"},{"text":" pieces","color":"gray"}]
