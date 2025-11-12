execute store result score int testt run clone ~-1 ~ ~5 ~-14 ~-2 ~-5 ~-14 ~-2 ~-5 filtered air force
execute store result score bool testt run execute unless entity @e[tag=Start]
execute store result score dif_test testt run difficulty
execute if score int testt matches ..461 run tellraw @s [{"text":"[Minesweeper.exe]","bold":true},{"text":" There isn't enough space here!","color":"red","bold":false},{"text":"\nPlease, leave a 11x3x14 empty area ","bold":false}]
execute if score int testt matches 462 if score bool testt matches 0 run tellraw @s [{"text":"[Minesweeper.exe]","bold":true},{"text":" Minesweeper.exe is already running elsewhere, please close the program before opening another.","bold":false}]
execute unless score dif_test testt matches 0 if score int testt matches 462 if score bool testt matches 1 run function minesweeper:start/build/build
execute if score dif_test testt matches 0 if score int testt matches 462 if score bool testt matches 1 run tellraw @s [{"text":"[Minesweeper.exe]","bold":true},{"text":" You need to change difficulty to something else than peaceful.","bold":false}]