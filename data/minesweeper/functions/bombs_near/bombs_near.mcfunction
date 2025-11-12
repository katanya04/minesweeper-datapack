execute if score Theme_frnow testt matches 0 run function minesweeper:bombs_near/bombs_near_theme0/bombs_near_theme0
execute if score Theme_frnow testt matches 1 run function minesweeper:bombs_near/bombs_near_theme1/bombs_near_theme1
execute if score Theme_frnow testt matches 2 run function minesweeper:bombs_near/bombs_near_theme2/bombs_near_theme2
scoreboard players remove BoxesLeft testt 1
execute if score Theme_frnow testt matches 2 run data modify entity @s Rotation set value [90f,90f]
execute if score BoxesLeft testt matches 0 run function minesweeper:miscellaneous/win