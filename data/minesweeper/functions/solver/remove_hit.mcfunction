execute as @e[type=armor_stand,tag=Box] run function minesweeper:solver/remove_hit_box
scoreboard players set @a BoxInteraction 0
execute as @e[tag=Start] run tag @s remove Solving
execute as @e[tag=Start] run tag @s remove PossibleMap
scoreboard players set Game testt 1
scoreboard players set GameandSolving testt 1
scoreboard players set Solving testt 0