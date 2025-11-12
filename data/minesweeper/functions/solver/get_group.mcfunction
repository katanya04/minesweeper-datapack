scoreboard players set .Group Count 0

execute store result score .Temp2 Count run scoreboard players operation .Temp Count = @s Count

scoreboard players operation .Temp2 Count %= .2 Count
execute if score .Temp2 Count matches 0 unless score .Temp Count matches 0 run function minesweeper:solver/get_group_b