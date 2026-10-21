# @s — quitte muerte.i<id> sans toucher au waypoint

team leave @s
execute store result storage muerte:temp id int 1 run scoreboard players get @s muerte.id
function muerte:color/leave_team_macro with storage muerte:temp
