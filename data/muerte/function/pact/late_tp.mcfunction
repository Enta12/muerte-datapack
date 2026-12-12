# macro : n — tp dans la Cellule n (coordonnees gardees dans muerte:cells)
$data modify storage muerte:temp cell set from storage muerte:cells c$(n)
function muerte:cell/tp with storage muerte:temp cell
