scoreboard players add @e[tag=ColorRotation] Range 1
execute store success score ColorRotation testt unless entity @e[type=armor_stand,tag=Box,tag=!ColorRotation]
execute store success score ColorRotationOff testt unless entity @e[type=armor_stand,tag=Box,tag=!ColorRotationOff]

execute if score ColorRotation testt matches 0 as @e[tag=Box,tag=!MovedUp] at @s if entity @e[tag=Box,distance=..0.75,tag=!MovedUp,tag=ColorRotation,scores={Range=1}] run tag @s add ColorRotation
execute if score ColorRotation testt matches 0 as @e[tag=Box,tag=!MovedUp] at @s positioned ~0.3 ~0.3 ~ if entity @e[tag=Box,distance=..0.75,tag=MovedUp,tag=ColorRotation,scores={Range=1}] run tag @s add ColorRotation
execute if score ColorRotation testt matches 0 as @e[tag=Box,tag=MovedUp] at @s positioned ~-0.3 ~-0.3 ~ if entity @e[tag=Box,distance=..0.75,tag=!MovedUp,tag=ColorRotation,scores={Range=1}] run tag @s add ColorRotation
execute if score ColorRotation testt matches 0 as @e[tag=Box,tag=MovedUp] at @s if entity @e[tag=Box,distance=..0.75,tag=MovedUp,tag=ColorRotation,scores={Range=1}] run tag @s add ColorRotation
execute if score ColorRotationOff testt matches 0 as @e[tag=Box,tag=!MovedUp] at @s if entity @e[tag=Box,distance=..0.75,tag=!MovedUp,tag=ColorRotationOff,scores={Range=33..}] run tag @s add ColorRotationOff
execute if score ColorRotationOff testt matches 0 as @e[tag=Box,tag=!MovedUp] at @s positioned ~0.3 ~0.3 ~ if entity @e[tag=Box,distance=..0.75,tag=MovedUp,tag=ColorRotationOff,scores={Range=33..}] run tag @s add ColorRotationOff
execute if score ColorRotationOff testt matches 0 as @e[tag=Box,tag=MovedUp] at @s positioned ~-0.3 ~-0.3 ~ if entity @e[tag=Box,distance=..0.75,tag=!MovedUp,tag=ColorRotationOff,scores={Range=33..}] run tag @s add ColorRotationOff
execute if score ColorRotationOff testt matches 0 as @e[tag=Box,tag=MovedUp] at @s if entity @e[tag=Box,distance=..0.75,tag=MovedUp,tag=ColorRotationOff,scores={Range=33..}] run tag @s add ColorRotationOff




execute if score Solving testt matches 1 as @e[tag=ColorRotation] run function minesweeper:color/color_rotation
execute if score Solving testt matches 0 as @e[tag=ColorRotation,tag=!Flag,tag=!Hit] run function minesweeper:color/color_rotation
execute as @e[tag=ColorRotation,tag=!ColorRotationOff] if score @s Range matches 32..36 run scoreboard players set @s Range 0 
execute as @e[tag=ColorRotation] if score @s Range matches 37.. run tag @s remove ColorRotation
execute as @e[tag=ColorRotationOff] if score @s Range matches 37.. run tag @s remove ColorRotationOff