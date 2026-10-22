# Remet toute la partie à zéro (tags + scoreboards, y compris joueurs déconnectés)
# Usage : /function muerte:cleanup

function muerte:cleanup/run
tellraw @a {"text":"Muerte : état de la partie entièrement réinitialisé.","color":"green"}
