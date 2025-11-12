execute as @s[type=text_display,tag=BombCount1] store result score @s Timer run scoreboard players operation Bombs.1 Bombs %= .1 Bombs
execute as @s[type=text_display,tag=BombCount2] store result score @s Timer run scoreboard players operation Bombs.2 Bombs /= .1 Bombs
execute as @s[type=text_display,tag=BombCount3] store result score @s Timer run scoreboard players operation Bombs3 Bombs /= .2 Bombs

execute if score @s Timer matches 0 run data modify entity @s text set value '{"text":"0","color":"dark_red"}'
execute if score @s Timer matches 1 run data modify entity @s text set value '{"text":"1","color":"dark_red"}'
execute if score @s Timer matches 2 run data modify entity @s text set value '{"text":"2","color":"dark_red"}'
execute if score @s Timer matches 3 run data modify entity @s text set value '{"text":"3","color":"dark_red"}'
execute if score @s Timer matches 4 run data modify entity @s text set value '{"text":"4","color":"dark_red"}'
execute if score @s Timer matches 5 run data modify entity @s text set value '{"text":"5","color":"dark_red"}'
execute if score @s Timer matches 6 run data modify entity @s text set value '{"text":"6","color":"dark_red"}'
execute if score @s Timer matches 7 run data modify entity @s text set value '{"text":"7","color":"dark_red"}'
execute if score @s Timer matches 8 run data modify entity @s text set value '{"text":"8","color":"dark_red"}'
execute if score @s Timer matches 9 run data modify entity @s text set value '{"text":"9","color":"dark_red"}'