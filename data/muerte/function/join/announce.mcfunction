# @s = inscrit — $(color) RRGGBB — \u0023 evite le commentaire #

$tellraw @a[tag=muerte.participant,tag=!muerte._joiner] [{text:"[Muerte] ",color:"yellow"},{selector:"@s",color:"\u0023$(color)"},{text:" s'est inscrit.",color:"yellow"}]
