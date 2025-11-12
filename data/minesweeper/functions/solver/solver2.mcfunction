execute as @e[tag=NotBomb,tag=Hit] at @s unless score @s BombNear matches 0 store result score @s UnknownBomb if entity @e[tag=Bomb,tag=!Flag,distance=..1]

#Basic patterns
execute as @e[tag=Box,tag=Hit] at @s unless score @s BombNear matches 0 store result score @s BoxNear if entity @e[tag=Box,tag=!Hit,distance=..1,tag=!Flag]
execute as @e[tag=Box,tag=Hit] at @s if score @s UnknownBomb = @s BoxNear run tag @e[tag=Box,tag=!Hit,distance=..1] add Flag
execute as @e[tag=Box,tag=Hit] at @s if score @s UnknownBomb matches 0 run tag @e[tag=Box,tag=!Flag,distance=..1] add Hit