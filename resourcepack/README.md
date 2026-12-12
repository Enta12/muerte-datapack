# Resource pack : Pacte de Balca (placeholder)

Quatre etats du sceau, un modele chacun : `muerte:pact_neuf`, `pact_fissure`, `pact_effrite`, `pact_mourant`
(bail 4, 3, 2, 1). Les textures sont des **placeholders generes** par `tools/gen_pact_textures.py` : remplace
les PNG de `assets/muerte/textures/item/` (memes noms) par de vraies textures.

Integration : copie le dossier `assets/muerte/` dans le resource pack des pieces (coins-texture, meme
`pack.mcmeta`), puis en jeu `/function muerte:pact/use_pack`. Sans resource pack le Pacte garde l'apparence d'un
totem (`muerte:config pact_models`). Les Pactes deja vendus se mettent a jour au debut de la partie suivante.
