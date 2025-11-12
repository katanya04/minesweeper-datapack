execute as @e[type=armor_stand,tag=Box,nbt=!{ArmorItems:[{},{},{},{id:"minecraft:player_head",Count:1b}]}] run function minesweeper:themes/theme_change
execute as @s run schedule function minesweeper:miscellaneous/clear_head 1t
advancement revoke @s only minesweeper:box_head