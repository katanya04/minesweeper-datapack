tag @s add Flag
scoreboard players remove Bombs Bombs 1
scoreboard players add NumberActions Timer 1
execute if entity @s[tag=CouldBeBomb,scores={Count=0..}] run function minesweeper:solver/safe_remove_tags
tag @s remove CouldBeBomb

execute if entity @s[tag=NotBomb] run scoreboard players set DEBUG Bombs 1