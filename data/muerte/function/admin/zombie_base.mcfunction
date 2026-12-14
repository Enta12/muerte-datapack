# Admin: base weight added to every player's deaths when drawing a skin (default 0 = strictly proportional;
# a positive value lets players with few or no deaths appear more often). /function muerte:admin/zombie_base {value:1}
$scoreboard players set #base muerte.zskin $(value)
execute if score #base muerte.zskin matches ..-1 run scoreboard players set #base muerte.zskin 0
$tellraw @s {"text":"[Muerte] Poids de base des skins de zombie : $(value).","color":"green"}
