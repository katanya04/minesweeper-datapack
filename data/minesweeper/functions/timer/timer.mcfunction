execute if score Game testt matches 1 run scoreboard players add Temp2 Timer 1
scoreboard players operation Temp2 Timer %= .60_seconds Timer
execute unless entity @e[tag=Wait] if score Temp2 Timer matches 0 run scoreboard players add .Minutes Timer 1
execute unless entity @e[tag=Wait] as @e[tag=Start,tag=!Dead,tag=!Win] if score Temp2 Timer matches 0 run tag @s add Wait
execute as @e[tag=Wait] if score Temp2 Timer matches 1.. run tag @s remove Wait
scoreboard players operation Temp3 Timer = Temp2 Timer
scoreboard players operation Temp3 Timer %= .10_seconds Timer
execute unless entity @e[tag=Wait2] if score Temp3 Timer matches 0 run scoreboard players add .Seconds_2 Timer 1
execute as @e[tag=!Wait2,tag=Start] if score Temp3 Timer matches 0 run tag @s add Wait2
execute as @e[tag=Wait2] if score Temp3 Timer matches 1.. run tag @s remove Wait2
execute if score .Seconds_2 Timer matches 6.. run scoreboard players set .Seconds_2 Timer 0

execute as @e[type=text_display,tag=TimerM] run scoreboard players operation @s Timer = .Minutes Timer
execute as @e[type=text_display,tag=TimerS2] run scoreboard players operation @s Timer = .Seconds_2 Timer
execute as @e[type=text_display,tag=TimerS1] run scoreboard players operation @s Timer = Temp3 Timer
execute as @e[type=text_display,tag=MinesweeperUIRight,tag=!Colon] run function minesweeper:timer/timer2

execute if score Game testt matches 1 run schedule function minesweeper:timer/timer 20t
