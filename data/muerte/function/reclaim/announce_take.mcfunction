# @s = victime — $(ck) $(cv)

$tellraw @a[tag=muerte.participant] [{selector:"@a[tag=muerte._claimer,limit=1]",color:"\u0023$(ck)"},{text:" a reclame la mort de ",color:"yellow"},{selector:"@s",color:"\u0023$(cv)"},{text:" — Total : ",color:"yellow"},{score:{name:"#msg",objective:"muerte.kills"},color:"white"}]
title @a[tag=muerte.participant] actionbar {text:"+1 reclaim",color:"yellow"}
