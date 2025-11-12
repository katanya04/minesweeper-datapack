execute if entity @s[tag=TagsSet] run scoreboard players remove BoxesLeft testt 1
scoreboard players set NumberActions Timer 0

execute as @e[type=item_display,tag=Box,tag=Hit,tag=NotBomb] at @s if entity @e[type=item_display,tag=Box,tag=!Hit,tag=!Flag,distance=..1] run function minesweeper:solver/solver

execute if score NumberActions Timer matches 0 run function minesweeper:solver/solver_last_boxes

execute if score Reset Timer matches 1 as @e[type=item_display,tag=Box] run function minesweeper:solver/reset_solver
execute if score Reset Timer matches 1 as @e[type=item_display,tag=FirstHit] at @s run function minesweeper:solver/set_tags
execute unless score Reset Timer matches 1 if score BoxesLeft testt matches 0 run scoreboard players set Solved Timer 1
execute unless score Reset Timer matches 1 if score Bombs Bombs matches 0 run scoreboard players set Solved Timer 1

execute if score Debug testt matches 1 run say cycle

execute if score NumberActions Timer matches 0 run scoreboard players set Reset Timer 1

execute if score Solved Timer matches 1 run schedule function minesweeper:timer/timer 20t
execute if score Solved Timer matches 1 run function minesweeper:solver/remove_hit
execute if score Solving testt matches 1 unless score Solved Timer matches 1 unless score Debug testt matches 1 run schedule function minesweeper:solver/main 1t
execute if score Debug testt matches 1 run tellraw @a [{"text":"BoxesLeft: "},{"score":{"name":"BoxesLeft","objective":"testt"}},{"text":"\n"}]
execute if score Debug testt matches 1 run tellraw @a [{"text":"Bombs: "},{"score":{"name":"Bombs","objective":"Bombs"}},{"text":"\n"}]
