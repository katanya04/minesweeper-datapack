tag @s add Hit
scoreboard players remove BoxesLeft testt 1
scoreboard players add NumberActions Timer 1
execute if entity @s[tag=CouldBeBomb,scores={Count=0..}] run function minesweeper:solver/safe_remove_tags
tag @s remove CouldBeBomb

execute if entity @s[tag=Bomb] run scoreboard players set DEBUG Bombs 1