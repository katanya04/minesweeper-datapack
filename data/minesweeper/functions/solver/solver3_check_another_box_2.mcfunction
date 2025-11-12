execute if score Debug testt matches 1 run tellraw @a [{"text":"Score to check new box: "},{"score":{"name":"@s","objective":"Count"}}]
execute if score Debug testt matches 1 run tellraw @a [{"text":"Score to compare: "},{"score":{"name":".TotalCount","objective":"Count"}},{"text":"\n"}]


scoreboard players set .Group Count 0

execute store result score .Temp2 Count run scoreboard players operation .Temp Count = @s Count
execute store result score .TempTotal2 Count run scoreboard players operation .TempTotal Count = .Total.Count Count
execute if score Debug testt matches 1 run tellraw @a [{"text":"Temp2: "},{"score":{"name":".Temp2","objective":"Count"}}]
execute if score Debug testt matches 1 run tellraw @a [{"text":"TempTotal2: "},{"score":{"name":".TempTotal2","objective":"Count"}}]
scoreboard players operation .Temp2 Count %= .2 Count
scoreboard players operation .TempTotal2 Count %= .2 Count
scoreboard players set Success Count 0
execute store success score Success Count if score .Temp2 Count matches 1 if score .TempTotal2 Count matches 0

execute if score Debug testt matches 1 if score Success Count matches 1 run tellraw @a {"text": "Success"}
execute if score Success Count matches 1 run tag @s add Selected
execute if score Success Count matches 0 unless score .Temp Count matches 0 run function minesweeper:solver/solver3_check_another_box_2_2