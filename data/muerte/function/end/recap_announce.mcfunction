# $(c) — ligne de récap pour @a[tag=muerte._line]

$tellraw @a[tag=muerte.participant] [{selector:"@a[tag=muerte._line,limit=1]",color:"\u0023$(c)"},{text:" — ",color:"gray"},{score:{name:"#msg",objective:"muerte.kills"},color:"white"},{text:" kills",color:"yellow"}]
