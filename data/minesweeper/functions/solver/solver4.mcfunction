execute as @e[tag=NotBomb,tag=Hit] at @s unless score @s BombNear matches 0 store result score @s UnknownBomb if entity @e[tag=Bomb,tag=!Flag,distance=..1]
execute as @e[tag=Box,tag=!Hit,tag=!Flag,tag=!Checked,limit=1,sort=random] unless entity @e[tag=SpecialFlag] run tag @s add SpecialFlag
execute as @e[tag=Box,tag=Hit,scores={UnknownBomb=1}] at @s store result score @s SpecialFlag if entity @e[tag=Bomb,tag=SpecialFlag,distance=..1]
execute as @e[tag=Box,tag=Hit,scores={UnknownBomb=1}] at @s run scoreboard players operation @s UnknownBomb -= @s SpecialFlag
execute unless entity @e[tag=Box,scores={UnknownBomb=1..}] run scoreboard players add PossibleSolution Bombs 1
execute if entity @e[tag=Box,scores={UnknownBomb=1..}] run scoreboard players add PossibleSolution Bombs 0
execute as @e[tag=SpecialFlag] run tag @s add Checked
execute as @e[tag=SpecialFlag] run tag @s remove SpecialFlag