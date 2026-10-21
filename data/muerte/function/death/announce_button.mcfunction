# Bouton cliquable isole — format 1.21.5+ click_event

tellraw @a[tag=muerte.participant] [{"text":"[Reclamer le point]","color":"yellow","bold":true,"underlined":true,"click_event":{"action":"run_command","command":"trigger reclaim"},"hover_event":{"action":"show_text","value":"Prendre le point (5 min)"}}]
