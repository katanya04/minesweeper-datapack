scoreboard players set .Result Count 1
scoreboard players operation .Temp Count = .tempGroup Count
execute unless score .Temp Count matches 0 run function minesweeper:solver/power_b