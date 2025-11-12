scoreboard players set Ticks Timer 0
scoreboard players set Seconds Timer 0
scoreboard players set Temp2 Timer 0
scoreboard players set Temp Timer 0
scoreboard players set Temp3 Timer 0
scoreboard players set Seconds_2 Timer 0
scoreboard players set Minutes Timer 0
scoreboard players set Exit testt 0
scoreboard players set @s BoxInteraction 0
scoreboard players set Difficulty Difficulty 0
scoreboard players set Game testt 0
scoreboard players set Solving testt 1
scoreboard players set GameandSolving testt 1
tellraw @s [{"text":"[Minesweeper.exe]","bold":true},{"text":" Loaded","bold":false}]
execute align xyz run tp @s ~0.5 ~ ~0.5
function minesweeper:start/build/build_entities