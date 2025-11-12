scoreboard players set Game testt 0
scoreboard players set GameandSolving testt 0
scoreboard players set Dead testt 1
tag @s add Hitted
execute if score Theme_frnow testt matches 0 run replaceitem entity @s armor.head player_head{Minesweeper:1,SkullOwner:{Id:[I;1399677914,-162839738,-2030380922,1883733573],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMTI2ZTZlYjYyNDliYjEzOWM4MTIyODU2YmE0YzA4NTRlMTQwMGY3ZTA2MGYyM2UwYzQ0NWNhNTg2YjFhY2RiNSJ9fX0="}]}}} 1
execute if score Theme_frnow testt matches 1 run replaceitem entity @s armor.head player_head{Minesweeper:1,SkullOwner:{Id:[I;276787257,-1315749472,-1168264632,249377983],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZWJmZDE5ODRjN2U0OGQxN2U0OGZlZDQxODY0ZGQ0NTkxYzU0NWYyMmRkYzMzYjVkNDYwOTVmMGE1MmM2YjRjMyJ9fX0="}]}}} 1
execute if score Theme_frnow testt matches 2 run replaceitem entity @s armor.head player_head{Minesweeper:1,SkullOwner:{Id:[I;-114192879,-1597551363,-2050413784,1390520496],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZjJjZWIzOWRkNGRlMjRhN2FkZmUyOTFhM2EwY2ZjN2NmNGY2NDVkZTU5YjYwM2ZjZmUwNmM2YjVhMDZlMjYifX19"}]}}} 1
tag @s add FirstBombHit
particle explosion ~ ~2 ~
execute as @e[type=armor_stand,tag=Bomb,tag=!Hit] at @s run function minesweeper:bomb/bombs
tellraw @p [{"text":"[Minesweeper.exe]","bold":true},{"text":" You Lose!","color":"red","clickEvent":{"action":"run_command","value":"/function minesweeper:miscellaneous/secret_prize2"}},{"text":"\nTime used: ","bold":false},{"score":{"name":"Minutes","objective":"Timer"}},{"text":":"},{"score":{"name":"Seconds_2","objective":"Timer"}},{"score":{"name":"Temp3","objective":"Timer"}},{"text":" -- ","bold":false},{"text":"Difficulty: ","bold":false},{"score":{"name":"Difficulty","objective":"Difficulty"}}]
team join ms_false_flag @e[type=armor_stand,tag=Box,tag=Flag,tag=NotBomb]