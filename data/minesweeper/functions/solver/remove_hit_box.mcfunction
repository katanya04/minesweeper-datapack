scoreboard players reset @s SpecialFlag
scoreboard players reset @s BoxNear
scoreboard players reset @s BombTemp
scoreboard players reset @s CouldBeBombNear
scoreboard players reset @s UnknownBomb
tag @s remove Hitted
tag @s remove Hit
tag @s remove Flag
execute at @s store result score @s BombNear if entity @e[tag=Bomb,distance=..1]
execute if entity @s[tag=FirstHit] run tag @s add Hit
execute if entity @s[tag=FirstHit] run tag @s remove FirstHit
execute if entity @s[tag=TagsSet] run tag @s remove TagsSet
execute if score Theme_change testt matches 0 run replaceitem entity @s armor.head player_head{Minesweeper:1,SkullOwner:{Id:[I;1129703160,-102480703,-1986299039,868985166],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYzdmMWVhMjZlYTVlNjg1YjJmMmY4NzY0OTAxYmU5MTRmZTM1NTU5Y2IxZWNiMWVmMzRiN2U0NmFiYzhlZTU0MCJ9fX0="}]}}} 1
execute if score Theme_change testt matches 1 run replaceitem entity @s armor.head player_head{Minesweeper:1,SkullOwner:{Id:[I;1859912692,1910066376,-2043482960,-1942992270],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNWZkZTNiZmNlMmQ4Y2I3MjRkZTg1NTZlNWVjMjFiN2YxNWY1ODQ2ODRhYjc4NTIxNGFkZDE2NGJlNzYyNGIifX19"}]}}} 1
execute if score Theme_change testt matches 2 run replaceitem entity @s armor.head player_head{Minesweeper:1,SkullOwner:{Id:[I;2036210392,-563261732,-1581953430,-1392278525],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODQ0OWI5MzE4ZTMzMTU4ZTY0YTQ2YWIwZGUxMjFjM2Q0MDAwMGUzMzMyYzE1NzQ5MzJiM2M4NDlkOGZhMGRjMiJ9fX0="}]}}} 1