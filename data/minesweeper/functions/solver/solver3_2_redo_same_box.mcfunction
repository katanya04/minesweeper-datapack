scoreboard players operation .Temp Count = .Current.Count Count
execute if score Debug testt matches 1 run tellraw @a {"text": "redo same box"}
execute store result score UnknownBombSecond UnknownBomb store result score @s UnknownBomb if entity @e[type=item_display,tag=Bomb,tag=!Flag,distance=..1]
execute store result score @s BoxNear if entity @e[type=item_display,tag=Box,tag=!Hit,distance=..1,tag=!Flag]
function minesweeper:solver/solver3_2