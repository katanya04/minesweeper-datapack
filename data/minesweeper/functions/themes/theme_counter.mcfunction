execute if score ThemeTimer testt matches 1 if score Theme testt matches 2 store success score 50_chance testt if predicate minesweeper:50_chance
execute if score ThemeTimer testt matches 24 run scoreboard players operation Theme_change testt = Theme testt
execute if score ThemeTimer testt matches 25 as @e[type=item_display,tag=Box] run function minesweeper:themes/theme_change
execute if score ThemeTimer testt matches 25 as @e[type=item_display,tag=MinesweeperUI] run function minesweeper:themes/change_ui
execute if score ThemeTimer testt matches 25 as @e[type=item_display,tag=Head] run function minesweeper:head/head
execute if score ThemeTimer testt matches 30 run scoreboard players operation Theme_frnow testt = Theme_change testt
execute if score ThemeTimer testt matches 30.. unless score Theme_change testt matches 1 as @e[type=item_display,tag=Box] run scoreboard players reset @s Range
execute if score ThemeTimer testt matches 30.. unless score Theme_change testt matches 1 as @e[type=item_display,tag=ColorRotation] run tag @s remove ColorRotation
execute if score ThemeTimer testt matches 30.. if score Theme_change testt matches 1 as @e[type=marker,tag=Start,tag=Finished] at @s run tag @e[distance=..1,type=item_display,tag=Box,limit=1,sort=nearest] add ColorRotation
execute if score ThemeTimer testt matches 30.. if score Theme_change testt matches 1 if score GameandSolving testt matches 0 as @e[type=marker,tag=Start,tag=Finished] at @s run tag @e[distance=..1,type=item_display,tag=Box,limit=1,sort=nearest] add ColorRotationOff
execute if score ThemeTimer testt matches 30.. run scoreboard players reset ThemeTimer testt
