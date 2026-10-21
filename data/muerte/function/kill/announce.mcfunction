# $(ck) couleur tueur — $(cv) couleur victime

$tellraw @a[tag=muerte.participant,tag=!muerte._killer] [{"selector":"@a[tag=muerte._killer,limit=1]","color":"#$(ck)"},{"text":" a tue ","color":"yellow"},{"selector":"@a[tag=muerte._victim,limit=1]","color":"#$(cv)"},{"text":" (+1).","color":"yellow"}]
