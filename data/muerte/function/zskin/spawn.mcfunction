# @s = zombie choisi, a sa position. muerte:zskin v = variante tiree par zskin/pick.
# Le zombie reste un vrai zombie visible. Sa variante est marquee par l'equipe muerte.zs_<id> :
# le mod client ETF (Entity Texture Features) lit cette equipe et applique le skin (coins-texture,
# optifine/random/entity/zombie/zombie.properties). Sans ETF : zombie vanilla.
tag @s add muerte.skin
function muerte:zskin/spawn_m with storage muerte:zskin v
