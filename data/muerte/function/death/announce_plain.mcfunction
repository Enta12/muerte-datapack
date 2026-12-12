# @s = victime — $(color) — mort dont la cause n'est pas connue : pas de motif affiche
$tellraw @a[tag=muerte.participant] [{text:"[Muerte] ",color:"yellow"},{selector:"@s",color:"\u0023$(color)"},{text:" est mort.",color:"yellow"}]
