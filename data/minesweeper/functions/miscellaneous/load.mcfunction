 
 # minecraft:load
 scoreboard objectives add Bombs dummy
 scoreboard objectives add BombNear dummy
 scoreboard objectives add Box_Count dummy
 scoreboard objectives add BoxInteraction minecraft.custom:minecraft.talked_to_villager
 scoreboard objectives add Timer dummy
 scoreboard players set 20_ticks Timer 20
 scoreboard players set 60_seconds Timer 60
 scoreboard players set 10_seconds Timer 10
 scoreboard players set 1 Bombs 10
 scoreboard players set 2 Bombs 100
 scoreboard objectives add Difficulty dummy
 scoreboard players add Difficulty Difficulty 0
 scoreboard objectives add testt dummy
 scoreboard objectives add Range dummy
 scoreboard objectives add BoxNear dummy
 scoreboard objectives add CouldBeBombNear dummy
 scoreboard objectives add UnknownBomb dummy
 scoreboard objectives add BoxTemp dummy
 scoreboard objectives add SpecialFlag dummy
 execute unless entity @e[tag=Start] run scoreboard players set Solve testt 1
 execute unless entity @e[tag=Start] run scoreboard players set Theme testt 0
 execute unless entity @e[tag=Start] run scoreboard players set Theme_frnow testt 0
 execute unless entity @e[tag=Start] run scoreboard players set Theme_change testt 0
 execute as @a unless entity @e[tag=Start] run tellraw @s [{"text":"[Minesweeper.exe]","bold":true},{"text":" To start a minesweeper game, write /function minesweeper:start","bold":false}]
 team add ms_false_flag
 team modify ms_false_flag color red