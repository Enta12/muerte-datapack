# macro : n — message RP sur la duree de vie du sceau (bail de 4 parties)
$tellraw @s [{"text":"[Pacte de Balca] ","color":"light_purple","bold":true},{"text":"Le sceau veille encore ","color":"gray","italic":true},{"score":{"name":"#c$(n)","objective":"muerte.lease"},"color":"gold"},{"text":" nuit(s) sur 4 ; chaque partie l'use, puis il s'eteint.","color":"gray","italic":true}]
