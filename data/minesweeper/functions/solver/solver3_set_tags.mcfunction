scoreboard players set Repeated Bombs 0
execute store result score NumberEntities Bombs run tag @e[type=item_display,tag=Box,tag=!Hit,distance=..1,tag=!Flag] add CouldBeBombPrev
execute as @e[type=item_display,tag=Box,tag=CouldBeBombCenter,distance=..3] unless score Repeated Bombs matches 1 at @s run function minesweeper:solver/solver3_set_tags_2
tag @e[type=item_display,tag=Box,tag=!Hit,distance=..1,tag=!Flag] remove CouldBeBombPrev
execute unless score Repeated Bombs matches 1 run function minesweeper:solver/solver3_set_tags_3