scoreboard players add .GroupPrint Count 1
execute store result score .TempPrint2 Count run scoreboard players operation .TempPrint Count /= .2 Count

scoreboard players operation .TempPrint2 Count %= .2 Count
execute if score .TempPrint2 Count matches 1 store result storage minesweeper:debug TempGroupsInDecimal int 1 run scoreboard players get .GroupPrint Count
execute if score .TempPrint2 Count matches 1 run data modify storage minesweeper:debug GroupsInDecimal append from storage minesweeper:debug TempGroupsInDecimal
execute unless score .TempPrint Count matches 0 run function minesweeper:solver/debug_get_groups