schedule clear minesweeper:themes/theme_general
execute unless score Theme testt = Theme_frnow testt at @e[type=item_display,tag=Box] run execute positioned ~ ~0.5 ~ run particle dust 0.780 0.780 0.780 3 ~ ~ ~ 0 0 0 1 0 normal
execute unless score Theme testt = Theme_frnow testt run scoreboard players add ThemeTimer testt 1
function minesweeper:themes/theme_counter
execute unless score Theme testt = Theme_frnow testt run schedule function minesweeper:themes/theme_general 1t