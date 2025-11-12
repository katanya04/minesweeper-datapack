#Join boxes
#Make them have {item:...,tag:{MinesweeperSolver:[x,...],...},...}
tag @e[type=item_display,tag=Box,tag=!Hit,distance=..1,tag=!Flag] add CouldBeBomb
function minesweeper:solver/power_2
execute as @e[type=item_display,tag=Box,tag=!Hit,distance=..1,tag=!Flag] run scoreboard players operation @s Count += .Result Count
execute if score Debug testt matches 1 as @e[type=item_display,tag=Box,tag=!Hit,distance=..1,tag=!Flag] run function minesweeper:solver/debug_print_groups
#execute as @e[tag=Box,tag=CouldBeBomb,distance=..1] run tellraw @a {"nbt":"item.tag.MinesweeperSolver","entity":"@s","interpret":false}

#tellraw @a {"text":" \n"}
scoreboard players operation @s Bombs = .Count Count
tag @s add CouldBeBombCenter
scoreboard players add .Count Count 1