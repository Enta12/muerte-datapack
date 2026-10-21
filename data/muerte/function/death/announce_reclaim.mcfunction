# @s = victime — $(slot) $(cause) — format 1.21.5+ (click_event)

$tellraw @a[tag=muerte.participant] [{"selector":"@s","color":"red"},{"text":" est mort (","color":"gray"},{"text":"$(cause)","color":"white"},{"text":") — ","color":"gray"},{"text":"[Reclamer]","color":"green","bold":true,"click_event":{"action":"run_command","command":"/trigger reclaim set $(slot)"},"hover_event":{"action":"show_text","value":{"text":"Prendre le point (5 min)","color":"green"}}}]
