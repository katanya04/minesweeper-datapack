execute as @e[type=item_display,tag=Box] run function minesweeper:miscellaneous/reset_boxes
scoreboard players set Win testt 0
scoreboard players set Dead testt 0
scoreboard players set Game testt 1
scoreboard players set GameandSolving testt 1
scoreboard players set Solving testt 0
execute if score .Difficulty Difficulty matches 0 run scoreboard players set Bombs Bombs 8
execute if score .Difficulty Difficulty matches 1 run scoreboard players set Bombs Bombs 20
execute if score .Difficulty Difficulty matches 2 run scoreboard players set Bombs Bombs 40
scoreboard players operation Bombs.1 Bombs = Bombs Bombs
scoreboard players operation Bombs.2 Bombs = Bombs Bombs
scoreboard players operation Bombs3 Bombs = Bombs Bombs
execute as @e[type=text_display,tag=TimerM] run scoreboard players set @s Timer 0
execute as @e[type=text_display,tag=TimerS2] run scoreboard players set @s Timer 0
execute as @e[type=text_display,tag=TimerS1] run scoreboard players set @s Timer 0
scoreboard players set Seconds Timer 0
scoreboard players set Ticks Timer 0
scoreboard players set Temp2 Timer 0
scoreboard players set .Minutes Timer 0
scoreboard players set Temp3 Timer 0
scoreboard players set .Seconds_2 Timer 0
execute as @e[type=text_display,tag=MinesweeperUI,tag=!Colon] run function minesweeper:timer/timer2