$execute unless score #c$(n) muerte.cell matches 1.. run return 0
$tellraw @a[tag=muerte.admin] [{"text":" Cellule $(n) : etat ","color":"gray"},{"score":{"name":"#c$(n)","objective":"muerte.cell"},"color":"white"},{"text":", bail ","color":"gray"},{"score":{"name":"#c$(n)","objective":"muerte.lease"},"color":"white"}]
