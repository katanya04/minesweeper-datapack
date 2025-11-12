execute if entity @s[tag=!Bomb] run tag @s add NotBomb
execute store result score @s BombNear if entity @e[tag=Bomb,distance=..1]