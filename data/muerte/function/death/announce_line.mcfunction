# @s = victime — $(color) $(cause)

$tellraw @a[tag=muerte.participant] [{text:"[Muerte] ",color:"yellow"},{selector:"@s",color:"\u0023$(color)"},{text:" est mort ($(cause)).",color:"yellow"}]
