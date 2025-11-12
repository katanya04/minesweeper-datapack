execute as @e[type=item_display,tag=Box] at @s run function minesweeper:solver/set_tags2 
execute if score Solve testt matches 1 run tag @s add TagsSet
tag @s add Hit
scoreboard players set .Count Count 0
scoreboard players reset Reset Timer
execute if score Solve testt matches 0 as @e[type=marker,tag=Start] run function minesweeper:solver/remove_hit