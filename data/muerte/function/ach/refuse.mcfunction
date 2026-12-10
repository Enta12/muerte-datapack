# macro : id, ach — reserve aux ops
$execute as @a if score @s muerte.id matches $(id) run function muerte:ach/refuse_one {ach:"$(ach)"}
