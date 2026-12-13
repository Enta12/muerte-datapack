# Resource pack : Pacte de Balca et pretre

Quatre etats du sceau, un modele chacun : `muerte:pact_neuf`, `pact_fissure`, `pact_effrite`, `pact_mourant`
(bail 4, 3, 2, 1). Textures 14x15 fournies par Baptiste dans `assets/muerte/textures/item/`.

Pretre de la boutique : `assets/minecraft/textures/entity/villager/profession/cleric.png` remplace la tenue de
**tous** les villageois clercs du monde (un resource pack ne peut pas cibler seulement le pretre).

Integration : copie le dossier `assets/muerte/` dans le resource pack des pieces (coins-texture, meme
`pack.mcmeta`), puis en jeu `/function muerte:pact/use_pack`. Sans resource pack le Pacte garde l'apparence d'un
totem (`muerte:config pact_models`). Les Pactes deja vendus se mettent a jour au debut de la partie suivante.
