# Resource pack : Pacte de Balca

Quatre etats du sceau, un modele chacun : `muerte:pact_neuf`, `pact_fissure`, `pact_effrite`, `pact_mourant`
(bail 4, 3, 2, 1). Textures 14x15 fournies par Baptiste dans `assets/muerte/textures/item/`.

Integration : copie le dossier `assets/muerte/` dans le resource pack des pieces (coins-texture, meme
`pack.mcmeta`), puis en jeu `/function muerte:pact/use_pack`. Sans resource pack le Pacte garde l'apparence d'un
totem (`muerte:config pact_models`). Les Pactes deja vendus se mettent a jour au debut de la partie suivante.
