scoreboard players operation .TempBomb Bombs = Bombs Bombs
execute as @e[type=item_display,tag=Box,tag=CouldBeBombCenter] at @s run function minesweeper:solver/solver_last_boxes_2
execute if score .TempBomb Bombs matches ..0 as @e[type=item_display,tag=Box,tag=!NotThis,tag=!Flag,tag=!Hit] at @s run function minesweeper:solver/hit
tag @e[type=item_display,tag=Box,tag=NotThis] remove NotThis