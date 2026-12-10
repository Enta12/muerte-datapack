# macro : id (muerte.id du demandeur), ach — reserve aux ops (permission de /function)
$execute as @a if score @s muerte.id matches $(id) run function muerte:ach/approve_one {ach:"$(ach)"}
