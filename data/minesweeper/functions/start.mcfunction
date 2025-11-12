execute store result score int testt run clone ~3 ~1 ~5 ~-14 ~ ~-5 ~-14 ~ ~-5 filtered air force
execute store result score bool testt run execute unless entity @e[tag=Start]
execute if score int testt matches ..395 run tellraw @s [{"text":"[Minesweeper.exe]","bold":true},{"text":" There isn't enough space here!","color":"red","bold":false},{"text":"\nPlease, leave a 11x2x14 empty area ","bold":false}]
execute if score int testt matches 396 if score bool testt matches 0 run tellraw @s [{"text":"[Minesweeper.exe]","bold":true},{"text":" Minesweeper.exe is already running elsewhere, please close the program before opening another.","bold":false}]
execute unless score dif_test testt matches 0 if score int testt matches 396 if score bool testt matches 1 run function minesweeper:start/build/build
