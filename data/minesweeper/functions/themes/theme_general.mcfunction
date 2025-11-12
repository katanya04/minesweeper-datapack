execute unless score Theme testt = Theme_frnow testt as @e[type=armor_stand,tag=Box] at @s run function minesweeper:themes/theme_dust
execute unless score Theme testt = Theme_frnow testt run scoreboard players add @e[tag=Head] testt 1
execute if score Theme testt = Theme_frnow testt run scoreboard players reset Theme testt
execute as @e[type=armor_stand,tag=Head] run function minesweeper:themes/theme_counter