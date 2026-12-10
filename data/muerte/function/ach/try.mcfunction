# @s = joueur — macro : id (les autres arguments eventuels sont ignores)
# Accorde le succes natif muerte:<id> (sans effet s'il est deja obtenu). La recompense (pieces)
# est la fonction muerte:ach/coins_<palier> declaree dans l'advancement.
$advancement grant @s only muerte:$(id)
