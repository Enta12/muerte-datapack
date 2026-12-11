tellraw @s {"text":"════ Muerte Island — Help ════","color":"gold","bold":true}
tellraw @s {"text":"Hunger games on an island: eliminate the others and be the last one alive (or the first to reach the End Place once the timer hits zero).","color":"gray"}
tellraw @s [{"text":" • ","color":"gray"},{"text":"/trigger invisible","color":"white","click_event":{"action":"suggest_command","command":"/trigger invisible"}},{"text":": toggle whether spectators can follow you.","color":"gray"}]
tellraw @s [{"text":" • ","color":"gray"},{"text":"/trigger reclaim","color":"white","click_event":{"action":"suggest_command","command":"/trigger reclaim"}},{"text":": claim the point of an accidental death (fall, lava, fire, mist...). First come first served, 5 min max.","color":"gray"}]
tellraw @s [{"text":" • ","color":"gray"},{"text":"/trigger endtp","color":"white","click_event":{"action":"suggest_command","command":"/trigger endtp"}},{"text":": last survivor, teleport to the final point.","color":"gray"}]
tellraw @s [{"text":" • ","color":"gray"},{"text":"/trigger pact","color":"white"},{"text":": pick Spirit when you die holding a Pact (Hub shop, netherite coins).","color":"gray"}]
tellraw @s [{"text":" • ","color":"gray"},{"text":"/trigger claim","color":"white","click_event":{"action":"suggest_command","command":"/trigger claim"}},{"text":": claim the \"Architect\" achievement (approved by an admin).","color":"gray"}]
tellraw @s {"text":"Mist: stay on the island. Cross the border and you die in 15 s.","color":"gray"}
tellraw @s {"text":"Coins: 1 netherite coin per kill, paid at the end of the match. The winner gets one per participant.","color":"gray"}
tellraw @s [{"text":"Bounty: killing the previous match's winner pays 2^wins coins (1 -> 2, 2 -> 4, 3 -> 8...). Each consecutive win adds one; the streak drops to 0 if you play a match without winning. Your streak: ","color":"gold"},{"score":{"name":"@s","objective":"muerte.wins"},"color":"white","bold":true}]
tellraw @s [{"text":"Langue : ","color":"gray"},{"text":"[Français]","color":"aqua","bold":true,"click_event":{"action":"run_command","command":"/trigger help set 3"}}]
