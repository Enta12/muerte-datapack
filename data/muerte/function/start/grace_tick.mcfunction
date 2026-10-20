# Une tick du décompte avant que les coups comptent ($grace sur muerte.time)

scoreboard players remove $grace muerte.time 1

execute if score $grace muerte.time matches 100 run title @a[tag=muerte.participant] title {"text":"5","color":"green","bold":true}
execute if score $grace muerte.time matches 100 run title @a[tag=muerte.participant] subtitle {"text":""}

execute if score $grace muerte.time matches 80 run title @a[tag=muerte.participant] title {"text":"4","color":"green","bold":true}
execute if score $grace muerte.time matches 60 run title @a[tag=muerte.participant] title {"text":"3","color":"yellow","bold":true}
execute if score $grace muerte.time matches 40 run title @a[tag=muerte.participant] title {"text":"2","color":"gold","bold":true}
execute if score $grace muerte.time matches 20 run title @a[tag=muerte.participant] title {"text":"1","color":"red","bold":true}

execute if score $grace muerte.time matches 0 run function muerte:start/go
