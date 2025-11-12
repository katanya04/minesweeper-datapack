#Check case with min and max nº of bombs, if the action done is the same, do it
scoreboard players set check1 Timer 0
scoreboard players set check2 Timer 0
scoreboard players set check3 Timer 0
scoreboard players set check4 Timer 0
execute store success score check1 Timer if score @s UnknownBomb = @s BoxNear
execute store success score check2 Timer if score @s UnknownBomb matches ..0
execute store success score check3 Timer if score UnknownBombSecond UnknownBomb = @s BoxNear
execute store success score check4 Timer if score UnknownBombSecond UnknownBomb matches ..0

execute if score Debug testt matches 1 run tellraw @a [{"text":"check 1, 2, 3 and 4:"},{"score":{"name":"check1","objective":"Timer"}},{"text":", "},{"score":{"name":"check2","objective":"Timer"}},{"text":", "},{"score":{"name":"check3","objective":"Timer"}},{"text":", "},{"score":{"name":"check4","objective":"Timer"}}]

execute store result score check1 Timer if score check1 Timer = check3 Timer if score check1 Timer matches 1 as @e[type=item_display,tag=Box,tag=!Hit,tag=!Flag,distance=..1,tag=!Selected] run function minesweeper:solver/flag
execute store result score check2 Timer if score check2 Timer = check4 Timer if score check2 Timer matches 1 as @e[type=item_display,tag=Box,tag=!Flag,tag=!Hit,distance=..1,tag=!Selected] run function minesweeper:solver/hit

scoreboard players operation check1 Timer += check2 Timer