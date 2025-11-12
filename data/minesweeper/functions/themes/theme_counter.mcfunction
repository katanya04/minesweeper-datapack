execute if score @s testt matches 1 if score Theme testt matches 2 store success score 50_chance testt if predicate minesweeper:50_chance
execute if score @s testt matches 24 run scoreboard players operation Theme_change testt = Theme testt
execute if score @s testt matches 25 as @e[tag=ChangeTheme] run function minesweeper:themes/theme_change
execute if score @s testt matches 30 run scoreboard players operation Theme_frnow testt = Theme_change testt
execute if score @s testt matches 30.. run scoreboard players reset @e[tag=Head] testt