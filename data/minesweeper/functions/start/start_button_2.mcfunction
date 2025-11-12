execute positioned ~12 ~1 ~ align xyz positioned ~0.5 ~ ~0.5 run function minesweeper:start/build/build_blocks3
execute positioned ~ ~1 ~ align xyz positioned ~0.5 ~ ~0.5 if entity @e[type=item_frame,tag=BombCount1,limit=1,sort=nearest,distance=1..2] as @e[tag=MinesweeperUILeft] at @s run tp ~ ~ ~2
execute positioned ~ ~1 ~ align xyz positioned ~0.5 ~ ~0.5 if entity @e[type=item_frame,tag=TimerM,limit=1,sort=nearest,distance=1..2] as @e[tag=MinesweeperUIRight] at @s run tp ~ ~ ~-2
execute positioned ~ ~1 ~ align xyz positioned ~0.5 ~ ~0.5 if entity @e[type=item_frame,tag=BombCount1,limit=1,sort=nearest,distance=2..3] as @e[tag=MinesweeperUILeft] at @s run tp ~ ~ ~1
execute positioned ~ ~1 ~ align xyz positioned ~0.5 ~ ~0.5 if entity @e[type=item_frame,tag=TimerM,limit=1,sort=nearest,distance=2..3] as @e[tag=MinesweeperUIRight] at @s run tp ~ ~ ~-1
scoreboard players set Bombs Bombs 40
execute at @e[tag=TimerS2,limit=1,sort=nearest] run summon minecraft:armor_stand ~1.315 ~-0.47125 ~-0.695 {NoGravity:1b,Silent:1b,Invulnerable:1b,Marker:1b,Invisible:1b,Tags:["Start","Wait","Wait2"]}