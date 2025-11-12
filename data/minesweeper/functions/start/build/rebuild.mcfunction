execute if score TotalBoxes testt matches 64 store result score Head1 testt run fill ~-2 ~-1 ~-3 ~7 ~-1 ~3 stone replace air
execute if score TotalBoxes testt matches 64 if score Head1 testt matches 1.. positioned ~8 ~ ~ align xyz positioned ~0.5 ~ ~0.5 run function minesweeper:start/build/build_blocks
execute if score TotalBoxes testt matches 144 store result score Head1 testt run fill ~-2 ~-1 ~-4 ~9 ~-1 ~4 stone replace air
execute if score TotalBoxes testt matches 144 if score Head1 testt matches 1.. positioned ~10 ~ ~ align xyz positioned ~0.5 ~ ~0.5 run function minesweeper:start/build/build_blocks2
execute if score TotalBoxes testt matches 256 store result score Head1 testt run fill ~-2 ~-1 ~-5 ~11 ~-1 ~5 stone replace air
execute if score TotalBoxes testt matches 256 if score Head1 testt matches 1.. positioned ~12 ~ ~ align xyz positioned ~0.5 ~ ~0.5 run function minesweeper:start/build/build_blocks3
