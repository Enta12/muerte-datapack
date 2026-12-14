# Admin : ajouter une variante. Usage :
# /function muerte:zskin/add {id:"enta12",player:"Enta12",weight:1,texture:"muerte:entity/zombie/enta12",model:"wide",health:100}
# texture = assets/<namespace>/textures/<chemin>.png du resource pack ; model = wide (bras 4 px) ou slim (3 px).
$data modify storage muerte:config zombie_skins append value {id:"$(id)",player:"$(player)",weight:$(weight),texture:"$(texture)",model:"$(model)",health:$(health)}
$tellraw @s {"text":"[Muerte] Variante de zombie ajoutee : $(id)","color":"green"}
