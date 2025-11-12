 
 # minecraft:load
 scoreboard objectives add Bombs dummy
 scoreboard objectives add BombNear dummy
 scoreboard objectives add Timer dummy
 scoreboard players set .60_seconds Timer 60
 scoreboard players set .10_seconds Timer 10
 scoreboard players set .1 Bombs 10
 scoreboard players set .2 Bombs 100
 scoreboard objectives add Difficulty dummy
 scoreboard players add .Difficulty Difficulty 0
 scoreboard objectives add testt dummy
 scoreboard objectives add Range dummy
 scoreboard objectives add BoxNear dummy
 scoreboard objectives add UnknownBomb dummy
 scoreboard objectives add Count dummy
 scoreboard players set .2 Count 2
 scoreboard players add Solve testt 0
 execute unless score .Count Count matches -2147483648..2147483647 run scoreboard players set .Count Count 0
 execute as @a unless entity @e[type=marker,tag=Start] run tellraw @s [{"text":"[Minesweeper.exe]","bold":true},{"text":" To start a minesweeper game, write /function minesweeper:start","bold":false}]
 team add ms_false_flag
 team modify ms_false_flag color red