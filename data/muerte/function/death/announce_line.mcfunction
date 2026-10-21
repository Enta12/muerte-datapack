# @s = victime — $(color) $(cause)

$tellraw @a[tag=muerte.participant] [{"text":"[Muerte] ","color":"yellow"},{"selector":"@s","color":"#$(color)"},{"text":" est mort ($(cause)).","color":"yellow"}]
