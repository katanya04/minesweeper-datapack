execute as @e[type=item_display,tag=Head] at @s run function minesweeper:start/build/rebuild

execute if score Theme_change testt matches 1 as @e[type=item_display,tag=Box] at @s run function minesweeper:color/color_rotation_general

execute if score Debug testt matches 1 as @a[predicate=minesweeper:debug,limit=1] at @s as @e[type=item_display,tag=Box,distance=..30] run function minesweeper:miscellaneous/debug
