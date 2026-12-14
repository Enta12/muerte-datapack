data modify storage muerte:temp scan set from storage muerte:places list
function muerte:place/scan_next
# A player standing on a place when the game starts (e.g. teleported there by the previous
# winner) must not get its Succes for free: they are armed only once outside every place.
tag @a[tag=muerte.alive,tag=!muerte.pl_near] add muerte.place_armed
tag @a remove muerte.pl_near
function muerte:place/check_all
