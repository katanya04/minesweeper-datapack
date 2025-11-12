execute as @e[type=item_display,tag=Box] run function minesweeper:solver/remove_hit_box
scoreboard players reset Solved Timer
scoreboard players set Game testt 1
scoreboard players set GameandSolving testt 1
scoreboard players set Solving testt 0
execute if score .Difficulty Difficulty matches 0 run scoreboard players set Bombs Bombs 8
execute if score .Difficulty Difficulty matches 1 run scoreboard players set Bombs Bombs 20
execute if score .Difficulty Difficulty matches 2 run scoreboard players set Bombs Bombs 40
execute if score .Difficulty Difficulty matches 0 run scoreboard players set BoxesLeft testt 56
execute if score .Difficulty Difficulty matches 1 run scoreboard players set BoxesLeft testt 124
execute if score .Difficulty Difficulty matches 2 run scoreboard players set BoxesLeft testt 216
execute if score Debug testt matches 1 store result score Bombs Bombs if entity @e[type=item_display,tag=Bomb]
execute if score Debug testt matches 1 store result score BoxesLeft testt if entity @e[type=item_display,tag=NotBomb]
execute as @e[type=item_display,tag=Hit] at @s run function minesweeper:head/box_hit
execute if score Debug testt matches 1 run say Solved
execute run schedule function minesweeper:timer/timer 20t