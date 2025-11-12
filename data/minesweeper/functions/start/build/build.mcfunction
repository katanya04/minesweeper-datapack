scoreboard players set Ticks Timer 0
scoreboard players set Seconds Timer 0
scoreboard players set Temp2 Timer 0
scoreboard players set Temp3 Timer 0
scoreboard players set .Seconds_2 Timer 0
scoreboard players set .Minutes Timer 0
scoreboard players set Exit testt 0
scoreboard players set .Difficulty Difficulty 0
scoreboard players set Game testt 0
scoreboard players set Solving testt 1
scoreboard players set GameandSolving testt 1
tellraw @s [{"text":"[Minesweeper.exe]","bold":true},{"text":" Loading","bold":false}]
execute at @s align xyz positioned ~0.5 ~2.5 ~0.5 run function minesweeper:start/build/build_entities