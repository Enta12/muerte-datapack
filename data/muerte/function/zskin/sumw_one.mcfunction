# Macro: $(player). Reads the weight of muerte:zskin e when it belongs to that player.
$execute if data storage muerte:zskin e{player:"$(player)"} store result score #t muerte.zskin run data get storage muerte:zskin e.weight
