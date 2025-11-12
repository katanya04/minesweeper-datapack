execute as @e[tag=TagsSet] run scoreboard players add FirstHit Timer 1

function minesweeper:solver/solver2 

function minesweeper:solver/solver3

execute store result score Bombs Bombs if entity @e[tag=Bomb,tag=!Flag]

execute if score Bombs Bombs matches 1 run function minesweeper:solver/solver4
execute unless entity @e[tag=Box,tag=!Hit,tag=!Flag,tag=!Checked] if score PossibleSolution Bombs matches 1 run tag @e[tag=Bomb] add Flag
execute store result score Flags Bombs if entity @e[tag=Flag]

execute unless entity @e[tag=NotBomb,tag=!Hit] run tag @e[tag=Start,tag=Solving] add PossibleMap
execute unless entity @e[tag=Bomb,tag=!Flag] unless entity @e[tag=NotBomb,tag=Flag] run tag @e[tag=Start,tag=Solving] add PossibleMap
execute if score Difficulty Difficulty matches 0 if score FirstHit Timer matches 15.. unless entity @e[tag=PossibleMap] run tag @e[tag=Start,tag=Solving] add NotPossibleMap
execute if score Difficulty Difficulty matches 1 if score FirstHit Timer matches 20.. unless entity @e[tag=PossibleMap] run tag @e[tag=Start,tag=Solving] add NotPossibleMap
execute if score Difficulty Difficulty matches 2 if score FirstHit Timer matches 35.. unless entity @e[tag=PossibleMap] run tag @e[tag=Start,tag=Solving] add NotPossibleMap
execute if score FirstHit Timer matches 5.. unless entity @e[tag=Flag] run tag @e[tag=Start,tag=Solving] add NotPossibleMap
execute if score FirstHit Timer matches 10.. if score FirstHit Timer > Flags Bombs run tag @e[tag=Start,tag=Solving] add NotPossibleMap

execute if entity @e[tag=NotPossibleMap] run function minesweeper:solver/reset_solver
execute if entity @e[tag=PossibleMap] run function minesweeper:solver/remove_hit