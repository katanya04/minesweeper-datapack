tag @s add Checking
scoreboard players set raycastt testt 0
execute as @p[tag=this] store success score raycast testt if predicate minesweeper:looking_at
execute if score raycast testt matches 1 as @e[distance=..0.001,type=item_display,tag=Box,tag=!Hitted,tag=!Hit] run function minesweeper:raycast/hit1
tag @s remove Checking