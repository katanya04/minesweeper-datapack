kill @e[tag=BoxHitBox]
kill @e[tag=Box]
kill @e[tag=Start]
schedule clear minesweeper:solver/main
scoreboard players set Start Start 0
scoreboard players reset @e BombNear
scoreboard players set Seconds Timer 0
scoreboard players set Ticks Timer 0
scoreboard players set Temp2 Timer 0
scoreboard players set .Minutes Timer 0
scoreboard players set Temp3 Timer 0
scoreboard players set .Seconds_2 Timer 0
scoreboard players set Bombs Bombs 0
scoreboard players set PossibleSolution Bombs 0
execute as @e[type=item_display,tag=Head] at @s positioned ~ ~-1 ~ run function minesweeper:start/start_button_set_entites
scoreboard players operation Bombs.1 Bombs = Bombs Bombs
scoreboard players operation Bombs.2 Bombs = Bombs Bombs
scoreboard players operation Bombs3 Bombs = Bombs Bombs

execute as @e[type=text_display,tag=TimerM] run scoreboard players set @s Timer 0
execute as @e[type=text_display,tag=TimerS2] run scoreboard players set @s Timer 0
execute as @e[type=text_display,tag=TimerS1] run scoreboard players set @s Timer 0

execute as @e[type=text_display,tag=MinesweeperUI,tag=!Colon] run function minesweeper:timer/timer2

scoreboard players set Game testt 0
scoreboard players set Solving testt 1
scoreboard players set GameandSolving testt 1
scoreboard players set Win testt 0
scoreboard players set Dead testt 0



execute if score Theme_change testt matches 0 run data modify entity @e[type=minecraft:item_display,tag=Head,limit=1] item.tag set value {SkullOwner:{Id:[I;433764394,735201315,-1841363483,38148071],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNGJmYWYyOGVkMTc1ZmFjZmM0MzE2MjEzZmY4NjlkZTc4NDYxNjk1ZmUzNTlkNjNkNjM0ZTk4ZDlhODk4MWEifX19"}]}}}
execute if score Theme_change testt matches 1 run data modify entity @e[type=minecraft:item_display,tag=Head,limit=1] item.tag set value {SkullOwner:{Id:[I;143756067,1673152646,-1332782686,1907955061],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDU4NjUzNmRmOTMwNmNjMWFjNmY0OTg5NDRiNDVmOGEwYmUyMDRmMzc4NmQ5ZGFiNzIxMWQ1YWRjY2JlNjkyIn19fQ=="}]}}}
execute if score Theme_change testt matches 2 if score 50_chance testt matches 0 run data modify entity @e[type=minecraft:item_display,tag=Head,limit=1] item.tag set value {SkullOwner:{Id:[I;-1843371252,-1873392824,-1652468280,-1678996976],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNmJlODU1MjJiYjljYWI2MzE5ZjIwMGJjMWI1YTkzYzBlMzcxZDE5ZmVmNTI4MDc3MjQ1NTBhNDdjOTAyN2QxNiJ9fX0="}]}}}
execute if score Theme_change testt matches 2 if score 50_chance testt matches 1 run data modify entity @e[type=minecraft:item_display,tag=Head,limit=1] item.tag set value {SkullOwner:{Id:[I;1567587167,1618954226,-1204787441,-1359528711],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNmM4NWI0M2MwYmU3YmE1ZDliMmViZDYwMzRhY2M5Mjk2MGU1NDAyOTYyZjg4NTBjZDA0MmFhYjU4YzgxY2IwYiJ9fX0="}]}}}


advancement revoke @s only minesweeper:head_hit
function minesweeper:start/build/build_boxes