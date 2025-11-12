#Basic patterns

#UnknownBomb: number of bombs near the box that have not been flagged yet.
#BoxNear:     number of unhitted boxes near the bomb that have not been flagged yet.
scoreboard players set DEBUG Bombs 0

execute store success score check1 Timer if score @s UnknownBomb = @s BoxNear as @e[type=item_display,tag=Box,tag=!Hit,tag=!Flag,distance=..1,tag=!Selected] run function minesweeper:solver/flag
execute store success score check2 Timer if score @s UnknownBomb matches ..0 as @e[type=item_display,tag=Box,tag=!Flag,tag=!Hit,distance=..1,tag=!Selected] run function minesweeper:solver/hit
execute if score DEBUG Bombs matches 1 run tellraw @p {"text":"ERROR","color":"red"}

scoreboard players operation check1 Timer += check2 Timer