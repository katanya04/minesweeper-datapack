tag @e[distance=..1,type=item_display,tag=Box] add NotBomb
execute if score .Difficulty Difficulty matches 0 as @e[type=item_display,tag=Box,tag=!NotBomb,sort=random,limit=8] run tag @s add Bomb
execute if score .Difficulty Difficulty matches 1 as @e[type=item_display,tag=Box,tag=!NotBomb,sort=random,limit=20] run tag @s add Bomb
execute if score .Difficulty Difficulty matches 2 as @e[type=item_display,tag=Box,tag=!NotBomb,sort=random,limit=40] run tag @s add Bomb
execute as @e[type=item_display,tag=Box] at @s run function minesweeper:solver/set_tags2 
execute if score Solve testt matches 1 run tag @s add TagsSet
tag @s add Hit
scoreboard players set .Count Count 0
scoreboard players reset Reset Timer
execute if score .Difficulty Difficulty matches 0 run scoreboard players set Bombs Bombs 8
execute if score .Difficulty Difficulty matches 1 run scoreboard players set Bombs Bombs 20
execute if score .Difficulty Difficulty matches 2 run scoreboard players set Bombs Bombs 40
execute if score .Difficulty Difficulty matches 0 run scoreboard players set BoxesLeft testt 56
execute if score .Difficulty Difficulty matches 1 run scoreboard players set BoxesLeft testt 124
execute if score .Difficulty Difficulty matches 2 run scoreboard players set BoxesLeft testt 216
execute if score Solve testt matches 0 as @e[type=marker,tag=Start] run function minesweeper:solver/remove_hit