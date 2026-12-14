# Active les modeles du resource pack (coins-texture, assets/muerte : muerte:pact_neuf, _fissure, _effrite, _mourant)
data modify storage muerte:config pact_models set value {s4:"muerte:pact_neuf",s3:"muerte:pact_fissure",s2:"muerte:pact_effrite",s1:"muerte:pact_mourant"}
tellraw @s {"text":"[Muerte] Modeles du Pacte : resource pack active (les Pactes existants se mettent a jour au prochain debut de partie).","color":"green"}
