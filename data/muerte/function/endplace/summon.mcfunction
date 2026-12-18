# macro : dim x y z ix iz — marqueur (detection / particules) + support du waypoint (locator bar) + chunk charge
$execute in $(dim) run forceload add $(ix) $(iz)
$execute in $(dim) run summon minecraft:marker $(x) $(y) $(z) {Tags:["muerte.endmark"]}
$execute in $(dim) run summon minecraft:armor_stand $(x) $(y) $(z) {Tags:["muerte.endmark"],Invisible:1b,Marker:1b,NoGravity:1b,Silent:1b,Invulnerable:1b}
# The waypoint attributes are applied by tick.mcfunction once the stand is loaded (tag muerte.wpset):
# right after the summon the chunk may not be ticking yet, so an immediate @e would miss the stand.
