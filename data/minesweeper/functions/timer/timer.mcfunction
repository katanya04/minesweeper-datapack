execute store result score Temp Timer run scoreboard players add Ticks Timer 1
scoreboard players operation Temp Timer %= 20_ticks Timer
execute if score Temp Timer matches 0 store result score Temp2 Timer run scoreboard players add Seconds Timer 1
scoreboard players operation Temp2 Timer %= 60_seconds Timer
execute unless entity @e[tag=Wait] if score Temp2 Timer matches 0 run scoreboard players add Minutes Timer 1
execute unless entity @e[tag=Wait] as @e[tag=Start,tag=!Dead,tag=!Win] if score Temp2 Timer matches 0 run tag @s add Wait
execute as @e[tag=Wait] if score Temp2 Timer matches 1.. run tag @s remove Wait
scoreboard players operation Temp3 Timer = Temp2 Timer
scoreboard players operation Temp3 Timer %= 10_seconds Timer
execute unless entity @e[tag=Wait2] if score Temp3 Timer matches 0 run scoreboard players add Seconds_2 Timer 1
execute as @e[tag=!Wait2,tag=Start] if score Temp3 Timer matches 0 run tag @s add Wait2
execute as @e[tag=Wait2] if score Temp3 Timer matches 1.. run tag @s remove Wait2
execute if score Seconds_2 Timer matches 6.. run scoreboard players set Seconds_2 Timer 0

execute store result score Bombs Bombs if entity @e[tag=Bomb]
execute store result score BombsTemp Bombs if entity @e[tag=Flag]
scoreboard players operation Bombs Bombs -= BombsTemp Bombs

scoreboard players operation Bombs1 Bombs = Bombs Bombs
scoreboard players operation Bombs2 Bombs = Bombs Bombs
scoreboard players operation Bombs3 Bombs = Bombs Bombs
execute store result score @e[type=item_frame,tag=BombCount1] Timer run scoreboard players operation Bombs1 Bombs %= 1 Bombs
execute store result score @e[type=item_frame,tag=BombCount2] Timer run scoreboard players operation Bombs2 Bombs /= 1 Bombs
execute store result score @e[type=item_frame,tag=BombCount3] Timer run scoreboard players operation Bombs3 Bombs /= 2 Bombs

execute as @e[type=item_frame,tag=TimerM] run scoreboard players operation @s Timer = Minutes Timer
execute as @e[type=item_frame,tag=TimerS2] run scoreboard players operation @s Timer = Seconds_2 Timer
execute as @e[type=item_frame,tag=TimerS1] run scoreboard players operation @s Timer = Temp3 Timer
