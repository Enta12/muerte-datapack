# @s = chosen zombie. muerte:zskin v = the variant drawn by zskin/pick.
# The zombie stays a real, visible zombie. Its variant is marked by the team muerte.zs_<id>:
# the ETF client mod (Entity Texture Features) reads that team and applies the skin from the
# resource pack (coins-texture, optifine/random/entity/zombie/zombie.properties).
# Without ETF players just see a vanilla zombie.
tag @s add muerte.skin
function muerte:zskin/spawn_m with storage muerte:zskin v
