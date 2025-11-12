execute positioned ~ ~-0.3 ~ as @e[distance=..0.1,type=item_display,limit=1,sort=nearest,tag=Box,tag=!Hit,tag=!Hitted,tag=!Flag] at @s run function minesweeper:head/box_hit
execute if score Win testt matches 1 on attacker run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 2
execute if score Dead testt matches 1 on attacker run playsound minecraft:entity.generic.explode master @s ~ ~ ~ 0.4 1
data remove entity @s attack