scoreboard players set check1 Timer 0
scoreboard players set check2 Timer 0
scoreboard players set check3 Timer 0
scoreboard players set check4 Timer 0

execute as @s[scores={BombNear=0}] as @e[distance=..1,type=item_display,tag=NotBomb,tag=!Hit] run function minesweeper:solver/hit

execute as @s[scores={BombNear=1..}] store result score UnknownBombSecond UnknownBomb store result score @s UnknownBomb if entity @e[type=item_display,tag=Bomb,tag=!Flag,distance=..1]
execute as @s[scores={BombNear=1..}] store result score @s BoxNear if entity @e[type=item_display,tag=Box,tag=!Hit,distance=..1,tag=!Flag]

execute as @s[scores={BombNear=1..}] run function minesweeper:solver/solver2 

execute if score check1 Timer matches 0 as @s[scores={BombNear=1..}] run function minesweeper:solver/solver3
