execute if score Solve testt matches 1 run tag @e[tag=Box,distance=..1] add NotBomb
execute if score Difficulty Difficulty matches 0 as @e[tag=Box,tag=!NotBomb,sort=random,limit=8] run tag @s add Bomb
execute if score Difficulty Difficulty matches 1 as @e[tag=Box,tag=!NotBomb,sort=random,limit=20] run tag @s add Bomb
execute if score Difficulty Difficulty matches 2 as @e[tag=Box,tag=!NotBomb,sort=random,limit=40] run tag @s add Bomb
execute as @e[type=armor_stand,tag=Box] at @s run function minesweeper:solver/set_tags2 
execute if score Solve testt matches 1 run tag @s add TagsSet
tag @s add Hit
execute if score Solve testt matches 0 as @e[type=armor_stand,tag=Solving] run function minesweeper:solver/remove_hit