#Add Hit tag to boxes
execute as @e[type=wandering_trader,tag=BoxHitBox,nbt={HurtTime:10s}] at @s if score Game testt matches 1 run tag @e[type=armor_stand,tag=Box,tag=!Hit,tag=!Hitted,tag=!Flag,limit=1,sort=nearest,distance=..0.3] add Hit
#Change box icon when hitted
execute if score Game testt matches 1 as @e[type=armor_stand,tag=NotBomb,tag=Hit,tag=!Hitted] at @s run function minesweeper:bombs_near/bombs_near
#Hitting a mine
execute if score Game testt matches 1 as @e[tag=Bomb,tag=Hit] unless entity @e[tag=Bomb,tag=Hitted] run function minesweeper:bomb/first_bomb 
#Win
execute if score Game testt matches 1 unless entity @e[tag=NotBomb,tag=!Hitted] run function minesweeper:miscellaneous/win
#Timer and bomb counter
execute if score Game testt matches 1 if entity @e[tag=Hitted] run function minesweeper:timer/timer
execute unless score Minutes Timer matches 10.. as @e[type=item_frame,tag=MinesweeperUI] run function minesweeper:timer/timer2
#Flags
scoreboard players set @a Range 40
execute if score GameandSolving testt matches 1 as @a at @s anchored eyes run function minesweeper:raycast/ray
execute as @e[type=armor_stand,tag=Flag] if score Solving testt matches 0 run function minesweeper:flag/flag_head
execute as @e[team=ms_false_flag] run effect give @s glowing 3 1 true
#Head 
execute as @e[type=armor_stand,tag=Head] run function minesweeper:head/head
#Bees always baby and button hitboxes always invisible
execute as @e[tag=MinesweeperUI] run function minesweeper:miscellaneous/ui
#Rebuild in case of missing block
execute store result score Boxes testt if entity @e[tag=Box]
execute if score Boxes testt matches 64 as @e[tag=Head] at @s unless entity @e[type=armor_stand,tag=Stop] store result score Head1 testt run clone ~-2 ~-1 ~-3 ~7 ~1 ~3 ~-2 ~-1 ~-3 filtered air force
execute if score Boxes testt matches 64 unless score Head1 testt matches 69 as @e[tag=Head] at @s positioned ~8 ~1 ~ align xyz positioned ~0.5 ~ ~0.5 run function minesweeper:start/build/build_blocks
execute if score Boxes testt matches 144 as @e[tag=Head] at @s unless entity @e[type=armor_stand,tag=Stop] store result score Head1 testt run clone ~-2 ~-1 ~-4 ~9 ~1 ~4 ~-2 ~-1 ~-4 filtered air force
execute if score Boxes testt matches 144 unless score Head1 testt matches 107 as @e[tag=Head] at @s positioned ~10 ~1 ~ align xyz positioned ~0.5 ~ ~0.5 run function minesweeper:start/build/build_blocks2
execute if score Boxes testt matches 256 as @e[tag=Head] at @s unless entity @e[type=armor_stand,tag=Stop] store result score Head1 testt run clone ~-2 ~-1 ~-5 ~11 ~1 ~5 ~-2 ~-1 ~-5 filtered air force
execute if score Boxes testt matches 256 unless score Head1 testt matches 153 as @e[tag=Head] at @s positioned ~12 ~1 ~ align xyz positioned ~0.5 ~ ~0.5 run function minesweeper:start/build/build_blocks3
#First hit
execute if score Solving testt matches 1 unless entity @e[type=armor_stand,tag=Box,tag=FirstHit] as @e[type=wandering_trader,tag=BoxHitBox,nbt={HurtTime:10s}] at @s run tag @e[type=armor_stand,tag=Box,limit=1,sort=nearest] add FirstHit
execute as @e[type=armor_stand,tag=FirstHit] unless entity @s[tag=TagsSet] at @s run function minesweeper:solver/set_tags
execute if score Game testt matches 0 as @e[type=armor_stand,tag=Box,tag=Hit,scores={BombNear=0},tag=!MovedUp] if entity @e[type=armor_stand,tag=Start,tag=!PossibleMap,tag=!NotPossibleMap] if entity @e[type=armor_stand,tag=TagsSet] at @s run tag @e[type=armor_stand,tag=NotBomb,distance=..1] add Hit
execute if score Game testt matches 0 as @e[type=armor_stand,tag=Box,tag=Hit,scores={BombNear=0},tag=MovedUp] if entity @e[type=armor_stand,tag=Start,tag=!PossibleMap,tag=!NotPossibleMap] if entity @e[type=armor_stand,tag=TagsSet] at @s positioned ~-0.3 ~-0.3 ~ run tag @e[type=armor_stand,tag=NotBomb,distance=..1] add Hit
execute if score Game testt matches 1 as @e[type=armor_stand,tag=Box,tag=Hit,scores={BombNear=0},tag=!MovedUp] if entity @e[type=armor_stand,tag=Start,tag=!PossibleMap,tag=!NotPossibleMap] at @s run tag @e[type=armor_stand,tag=NotBomb,distance=..1] add Hit
execute if score Game testt matches 1 as @e[type=armor_stand,tag=Box,tag=Hit,scores={BombNear=0},tag=MovedUp] if entity @e[type=armor_stand,tag=Start,tag=!PossibleMap,tag=!NotPossibleMap] at @s positioned ~-0.3 ~-0.3 ~ run tag @e[type=armor_stand,tag=NotBomb,distance=..1] add Hit
execute if score Solving testt matches 1 if score Solve testt matches 1 if entity @e[tag=TagsSet] run function minesweeper:solver/solver
#Frames always displaying item in correct position
execute as @e[type=item_frame,tag=MinesweeperUI] run data modify entity @s ItemRotation set value 6b
#Themes
execute if score Theme testt matches -1.. run function minesweeper:themes/theme_general
execute as @e[type=armor_stand,tag=Box,tag=!Hitted,tag=!MovedDown,tag=MovedUp] at @s run function minesweeper:themes/move_down
execute if score Theme_change testt matches 0 as @e[type=armor_stand,tag=Box,tag=!MovedDown,tag=MovedUp] at @s run function minesweeper:themes/move_down
execute if score Theme_change testt matches 1.. as @e[type=armor_stand,tag=Box,tag=Hitted,tag=!MovedUp] at @s run function minesweeper:themes/move_up
#Color theme rotation
execute as @e[type=armor_stand,tag=Start,tag=Finished] at @s if score Theme_change testt matches 1 unless entity @e[tag=ColorRotation] run tag @e[tag=Box,limit=1,sort=nearest] add ColorRotation
execute as @e[type=armor_stand,tag=Start,tag=Finished] at @s if score Theme_change testt matches 1 if score GameandSolving testt matches 0 unless entity @e[tag=ColorRotationOff] run tag @e[tag=Box,limit=1,sort=nearest] add ColorRotationOff

execute unless score Theme_change testt matches 1 run scoreboard players reset @e[tag=Box] Range
execute if score Theme_change testt matches 1 run function minesweeper:color/color_rotation_general
execute unless score Theme_change testt matches 1 run tag @e[tag=ColorRotation] remove ColorRotation
#Wandering trader teleport
execute if score GameandSolving testt matches 1 as @e[type=wandering_trader,tag=BoxHitBox] at @s run function minesweeper:raycast/boxhitbox
execute as @e[tag=Box] if score GameandSolving testt matches 0 run data modify entity @s Marker set value 1b
execute as @e[tag=Box] at @s unless entity @e[tag=BoxHitBox,tag=Main,distance=..0.5] if score GameandSolving testt matches 1 run data modify entity @s Marker set value 0b 
execute as @e[tag=KillThis] at @s run tp ~ ~-256 ~
execute as @e[tag=KillThis] at @s run kill @s
execute as @a if score @s BoxInteraction matches 1.. as @e[tag=Box] at @s if entity @e[tag=BoxHitBox,distance=..0.3] run data modify entity @s Marker set value 0b