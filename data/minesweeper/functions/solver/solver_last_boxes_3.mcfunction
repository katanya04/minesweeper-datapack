execute store result score @s UnknownBomb if entity @e[type=item_display,tag=Bomb,tag=!Flag,distance=..1]
scoreboard players operation .TempBomb Bombs -= @s UnknownBomb
tag @e[type=item_display,tag=Box,tag=!Hit,tag=!Flag,distance=..1] add NotThis