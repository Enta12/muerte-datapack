# Comme endplace/add, avec un nom FR / EN affiche aux joueurs.
# Usage : /function muerte:endplace/add_named {name_fr:"Ruines du nord",name_en:"Northern ruins"}
function muerte:endplace/add
$data modify storage muerte:endplaces list[-1].name_fr set value "$(name_fr)"
$data modify storage muerte:endplaces list[-1].name_en set value "$(name_en)"
