# Cree le comptoir de la Boutique des Esprits a la position du joueur (interaction + etiquette).
# Prix : score #price muerte.cell (defaut 3 pieces netherite) — /scoreboard players set #price muerte.cell N
execute unless entity @s[type=player] run return fail
summon minecraft:interaction ~ ~ ~ {Tags:["muerte.shop"],width:1.0f,height:1.5f,response:true}
summon minecraft:text_display ~ ~1.7 ~ {Tags:["muerte.shop_label"],billboard:"center",text:[{text:"Pacte de l'Esprit\n",color:"light_purple",bold:true},{text:"Clic droit : acheter\n",color:"gray"},{text:"Paiement : pieces netherite",color:"dark_gray"}]}
tellraw @s {"text":"[Muerte] Comptoir cree.","color":"green"}
