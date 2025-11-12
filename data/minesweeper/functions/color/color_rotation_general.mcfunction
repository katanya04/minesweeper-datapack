scoreboard players add @s[tag=ColorRotation] Range 1

execute if entity @e[distance=..0.75,type=item_display,tag=Box,tag=ColorRotation,scores={Range=1}] run tag @s add ColorRotation
execute if entity @e[distance=..0.75,type=item_display,tag=Box,tag=ColorRotationOff,scores={Range=33..}] run tag @s add ColorRotationOff



execute if score Solving testt matches 1 as @s[tag=ColorRotation] run function minesweeper:color/color_rotation
execute if score Solving testt matches 0 as @s[tag=ColorRotation,tag=!Flag,tag=!Hit] run function minesweeper:color/color_rotation
execute if score GameandSolving testt matches 0 run scoreboard players set @s[tag=ColorRotationOff,tag=!ColorRotation] Range 33
execute as @s[tag=ColorRotation,tag=!ColorRotationOff] if score @s Range matches 32..36 run scoreboard players set @s Range 0 
execute as @s[tag=ColorRotation] if score @s Range matches 37.. run tag @s remove ColorRotation
execute as @s[tag=ColorRotationOff] if score @s Range matches 37.. run tag @s remove ColorRotationOff