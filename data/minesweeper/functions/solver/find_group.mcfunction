execute if score Debug testt matches 1 run tellraw @a [{"text":"Score to check: "},{"score":{"name":"@s","objective":"Count"}},{"text":"\n"}]
scoreboard players operation .Temp Count = .Group Count
scoreboard players set .Result Count 1
execute unless score .Group Count matches 0 run function minesweeper:solver/power_2b
scoreboard players operation .Temp2 Count = @s Count
scoreboard players operation .Temp2 Count /= .Result Count
scoreboard players operation .Temp2 Count %= .2 Count
execute if score .Flag Count matches 1 if score .Temp2 Count matches 1 run tag @s add Selected