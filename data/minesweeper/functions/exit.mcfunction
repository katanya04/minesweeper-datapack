scoreboard players set Game testt 0
scoreboard players set Solving testt 0
scoreboard players set GameandSolving testt 0
scoreboard players set Win testt 0
scoreboard players set Dead testt 0
execute as @e[tag=Exit] run scoreboard players add @s Timer 1
execute as @e[tag=Exit] if entity @e[tag=Box] run tag @e[tag=BoxHitBox] add KillThis
execute as @e[tag=Start] unless entity @e[tag=Exit] at @s run tag @e[tag=Box,limit=1,sort=nearest] add Exit
execute as @e[tag=Exit] run data modify entity @s item.tag set value {SkullOwner:{Id:[I;445530079,-342143821,-1470764385,-69344009],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzVkMDk2ZjhjNjhlZWMyYTcwMWQxZDVkMmQzMDdjMjdmOGRjYmU4Mzc5ZDAwNTI4YmZiMjg2NGM2NjRjMSJ9fX0="}]}}}
execute as @e[tag=Box] at @s if entity @e[tag=Box,distance=..0.75,scores={Timer=3}] run tag @s add Exit
execute as @e[tag=Box] at @s positioned ~0.3 ~0.3 ~ if entity @e[tag=Box,distance=..0.75,scores={Timer=3}] run tag @s add Exit
execute as @e[tag=Exit] at @s if score @s Timer matches 6 run particle minecraft:explosion ~ ~1 ~
execute as @e[tag=Exit] at @s if score @s Timer matches 6 run playsound minecraft:entity.generic.explode master @a[distance=..8] ~ ~ ~ 0.3 1.3 0.3
execute as @e[tag=KillThis] at @s run tp ~ ~-256 ~
execute as @e[tag=KillThis] at @s run kill @s
execute as @e[tag=Exit] if score @s Timer matches 8.. run tag @s add KillThis
execute unless entity @e[tag=Box] as @e[tag=MinesweeperUI] run tag @s add KillThis
execute unless entity @e[tag=MinesweeperUI] as @e[tag=Head] at @s run fill ~-2 ~ ~-5 ~11 ~-1 ~5 air
execute as @e[tag=Head] unless entity @e[tag=MinesweeperUI] at @s if block ~ ~-1 ~ air run kill @s
execute unless entity @e[tag=Head] as @e[tag=Start] run kill @s 
execute unless entity @e[tag=Start] run scoreboard players set Start Start 0
execute unless entity @e[tag=Start] run scoreboard players set .Difficulty Difficulty 0
execute unless entity @e[tag=Start] run scoreboard players set Theme_frnow testt 0
execute unless entity @e[tag=Start] run scoreboard players set Theme testt 0
execute unless entity @e[tag=Start] run scoreboard players set Theme_change testt 0
execute if entity @e[tag=Start] run schedule function minesweeper:exit 1t