execute as @e[type=item_display,tag=Box,tag=Hit] run tag @s remove Hit
execute as @e[type=item_display,tag=Box,tag=Hitted] run tag @s remove Hitted
execute as @e[type=item_display,tag=Box,tag=Flag] run tag @s remove Flag
scoreboard players set Game testt 0
scoreboard players set Solving testt 1
scoreboard players set Solve testt 1
execute if score .Difficulty Difficulty matches 0 run scoreboard players set Bombs Bombs 8
execute if score .Difficulty Difficulty matches 1 run scoreboard players set Bombs Bombs 20
execute if score .Difficulty Difficulty matches 2 run scoreboard players set Bombs Bombs 40
execute if score .Difficulty Difficulty matches 0 run scoreboard players set BoxesLeft testt 56
execute if score .Difficulty Difficulty matches 1 run scoreboard players set BoxesLeft testt 124
execute if score .Difficulty Difficulty matches 2 run scoreboard players set BoxesLeft testt 216
execute as @e[type=item_display,tag=Box] run scoreboard players reset @s Count
execute as @e[type=item_display,tag=Box] run team leave @s
scoreboard players set .Count Count 0
tag @e[type=item_display,tag=CouldBeBomb] remove CouldBeBomb
tag @e[type=item_display,tag=Selected] remove Selected
tag @e[type=item_display,tag=FirstSelect] remove FirstSelect
tag @e[type=item_display,tag=CheckedBox] remove CheckedBox
tag @e[type=item_display,tag=CouldBeBombCenter] remove CouldBeBombCenter
tag @e[type=item_display,tag=TagsSet] remove TagsSet
tag @e[type=item_display,tag=FirstHit] remove FirstHit
scoreboard players set DEBUG Bombs 0