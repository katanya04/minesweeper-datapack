scoreboard players add Bombs Bombs 1
execute if entity @s[tag=!Flag] run tag @s add temp
execute if score Theme_frnow testt matches 0 if entity @s[tag=Flag] run data modify entity @s item.tag set value {SkullOwner:{Id:[I;1129703160,-102480703,-1986299039,868985166],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYzdmMWVhMjZlYTVlNjg1YjJmMmY4NzY0OTAxYmU5MTRmZTM1NTU5Y2IxZWNiMWVmMzRiN2U0NmFiYzhlZTU0MCJ9fX0="}]}}}
execute if score Theme_frnow testt matches 1 if entity @s[tag=Flag] run data modify entity @s item.tag set value {SkullOwner:{Id:[I;1859912692,1910066376,-2043482960,-1942992270],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNWZkZTNiZmNlMmQ4Y2I3MjRkZTg1NTZlNWVjMjFiN2YxNWY1ODQ2ODRhYjc4NTIxNGFkZDE2NGJlNzYyNGIifX19"}]}}}
execute if score Theme_frnow testt matches 2 if entity @s[tag=Flag] run data modify entity @s item.tag set value {SkullOwner:{Id:[I;2036210392,-563261732,-1581953430,-1392278525],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODQ0OWI5MzE4ZTMzMTU4ZTY0YTQ2YWIwZGUxMjFjM2Q0MDAwMGUzMzMyYzE1NzQ5MzJiM2M4NDlkOGZhMGRjMiJ9fX0="}]}}}
execute if score Theme_frnow testt matches 0 if entity @s[tag=!Flag] run data modify entity @s item.tag set value {SkullOwner:{Id:[I;1008091529,406146849,-1144028264,1835961545],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzg0YTdmY2IyNDc0MDZlMzUzYTM2ZTU1NmFkMTk1NzhjM2ViZTRlMTU1ODFkYjEwNmQxNWE1Y2I5ZGFkIn19fQ=="}]}}}
execute if score Theme_frnow testt matches 1 if entity @s[tag=!Flag] run data modify entity @s item.tag set value {SkullOwner:{Id:[I;-1024329682,-1741340100,-1251772938,-1130206805],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzgzZmQzZDExOTUzOWEyNDI1ZjdkYzczMzNkNDJmYWQ2OTRlNjJmNWY0Mzg4MjM1MjQ3MzE5ZDU5NjNkNTY3NyJ9fX0="}]}}}
execute if score Theme_frnow testt matches 2 if entity @s[tag=!Flag] run data modify entity @s item.tag set value {SkullOwner:{Id:[I;1747646241,1637633955,-1811917092,-911114840],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODBhZjVmNTcyZjFlNTQyNWJlZjkyNzUyODA3NmY3YjBiNzU1ZmQyYmY1Mjk3YWNkY2U1N2E2NWJkYjg4YjljOCJ9fX0="}]}}}
tag @s remove Flag
execute if entity @s[tag=temp] run tag @s add Flag
execute if entity @s[tag=temp] run scoreboard players remove Bombs Bombs 2
tag @s remove temp
scoreboard players operation Bombs.1 Bombs = Bombs Bombs
scoreboard players operation Bombs.2 Bombs = Bombs Bombs
scoreboard players operation Bombs3 Bombs = Bombs Bombs
execute unless score Bombs Bombs matches ..-1 as @e[type=text_display,tag=MinesweeperUILeft,tag=!Colon] run function minesweeper:timer/timer2