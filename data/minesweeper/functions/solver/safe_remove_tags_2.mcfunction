#10101 ---> 10101/8 * 4 (=1000) + 01
#  ^ delete that one, example group 2

scoreboard players operation .Temp2 Count = .Result Count
scoreboard players operation .Temp2 Count *= .2 Count

scoreboard players operation .Temp3 Count = @s Count
scoreboard players operation .Temp3 Count /= .Temp2 Count
scoreboard players operation .Temp3 Count *= .Result Count
execute if score Debug testt matches 1 run tellraw @a [{"text":"Temp3: "},{"score":{"name":".Temp3","objective":"Count"}}]

scoreboard players operation .Temp4 Count = @s Count
scoreboard players operation .Temp4 Count %= .Result Count
execute if score Debug testt matches 1 run tellraw @a [{"text":"Temp4: "},{"score":{"name":".Temp4","objective":"Count"}}]

scoreboard players operation .Temp3 Count += .Temp4 Count
scoreboard players operation @s Count = .Temp3 Count
execute if score Debug testt matches 1 run tellraw @a [{"text":"Score: "},{"score":{"name":"@s","objective":"Count"}}]

execute if entity @s[tag=FirstSelect] run function minesweeper:solver/safe_remove_tags_2_3

execute if score @s Count matches 0 run tag @s remove CouldBeBomb
execute if score @s Count matches 0 run scoreboard players reset @s Count

