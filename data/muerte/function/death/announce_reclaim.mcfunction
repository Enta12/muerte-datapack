# @s = victime — $(slot) $(cause)

$tellraw @a[tag=muerte.participant] [{"selector":"@s","color":"red"},{"text":" est mort (","color":"gray"},{"text":"$(cause)","color":"white"},{"text":") — ","color":"gray"},{"text":"[Réclamer]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger reclaim set $(slot)"},"hoverEvent":{"action":"show_text","contents":{"text":"Prendre le point (10 s)","color":"green"}}}]
