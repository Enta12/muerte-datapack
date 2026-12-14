# Admin : ajouter une variante. Usage :
# /function muerte:zskin/add {id:"enta12",player:"Enta12",weight:1,health:100}
# id = lettres minuscules/chiffres/_ ; la texture se declare dans coins-texture :
# optifine/random/entity/zombie/zombie.properties (teams.N=muerte.zs_<id>, skins.N=<id>.png).
$team add muerte.zs_$(id)
$data modify storage muerte:config zombie_skins append value {id:"$(id)",player:"$(player)",weight:$(weight),health:$(health)}
$tellraw @s {"text":"[Muerte] Variante de zombie ajoutee : $(id)","color":"green"}
