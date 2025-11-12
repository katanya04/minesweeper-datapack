#"Complex" patterns

#UnknownBomb: number of bombs near the box that have not been flagged yet.
#BoxNear:     number of unhitted boxes near the bomb that have not been flagged yet.


#Check if joined boxes 
scoreboard players reset .Total.Count Count
execute if entity @e[distance=..1,type=item_display,tag=CouldBeBomb] run function minesweeper:solver/solver3_3
execute as @e[distance=..1,type=item_display,tag=CheckedBox] run tag @s remove CheckedBox

#Reset scores
execute store result score UnknownBombSecond UnknownBomb store result score @s UnknownBomb if entity @e[type=item_display,tag=Bomb,tag=!Flag,distance=..1]
execute store result score @s BoxNear if entity @e[type=item_display,tag=Box,tag=!Hit,distance=..1,tag=!Flag]

#Join boxes
execute if entity @s[tag=!CouldBeBombCenter] if score @s BoxNear matches 2.. run function minesweeper:solver/solver3_set_tags