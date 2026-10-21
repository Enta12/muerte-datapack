# Bouton cliquable isole : si ce fichier ne charge pas, l'annonce texte reste OK
# Format 1.21.5+ : click_event + command (plus clickEvent/value)

tellraw @a[tag=muerte.participant] [{"text":"[Reclamer le point]","color":"green","bold":true,"underlined":true,"click_event":{"action":"run_command","command":"trigger reclaim"},"hover_event":{"action":"show_text","value":"Prendre le point (5 min)"}}]
