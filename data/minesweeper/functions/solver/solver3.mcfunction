
execute as @e[tag=NotBomb,tag=Hit] at @s unless score @s BombNear matches 0 store result score @s BoxNear if entity @e[tag=Box,tag=!Hit,distance=..1,tag=!Flag]
execute as @e[tag=NotBomb,tag=Hit] at @s unless score @s BombNear matches 0 store result score @s UnknownBomb if entity @e[tag=Bomb,tag=!Flag,distance=..1]

execute as @e[tag=Box,tag=Hit,scores={UnknownBomb=1,BoxNear=2},limit=1,sort=random] at @s run tag @e[tag=Box,tag=!Hit,distance=..1,tag=!Flag,limit=2,sort=nearest] add CouldBeBomb


execute as @e[tag=Box,tag=Hit] at @s if entity @e[tag=CouldBeBomb,distance=..1] store result score @s CouldBeBombNear if entity @e[tag=CouldBeBomb,distance=..1]

execute as @e[tag=Box,tag=Hit] at @s if entity @s[scores={UnknownBomb=0}] if entity @e[tag=CouldBeBomb,distance=..1] run tag @e[tag=CouldBeBomb,distance=..1] remove CouldBeBomb

execute as @e[tag=Box,tag=Hit] at @s if entity @s[scores={UnknownBomb=1}] if score @s CouldBeBombNear matches 2 if entity @e[tag=Bomb,tag=CouldBeBomb,distance=..1] run tag @e[tag=!Flag,tag=Box,tag=!Hit,tag=!CouldBeBomb,distance=..1] add Hit
execute as @e[tag=Box,tag=Hit] at @s if entity @s[scores={UnknownBomb=2..}] if score @s CouldBeBombNear matches 2 if entity @e[tag=Bomb,tag=CouldBeBomb,distance=..1] store result score @s BoxTemp if entity @e[tag=!Flag,tag=!Hit,tag=Box,tag=!CouldBeBomb,distance=..1]
execute as @e[tag=Box,tag=Hit] at @s if entity @s[scores={UnknownBomb=2..}] if score @s CouldBeBombNear matches 2 if entity @e[tag=Bomb,tag=CouldBeBomb,distance=..1] if score @s UnknownBomb > @s BoxTemp run tag @e[tag=Box,tag=!Hit,distance=..1,tag=!CouldBeBomb,tag=!Flag] add Flag
execute as @e[tag=CouldBeBomb] run tag @s remove CouldBeBomb
