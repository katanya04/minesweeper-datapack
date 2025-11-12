scoreboard players operation .Total.Count Count += @e[distance=..5,type=item_display,tag=CouldBeBomb,tag=FirstSelect,limit=1] Count
execute if score Debug testt matches 1 run tellraw @a {"text": "redo new box"}
execute if score Debug testt matches 1 run tellraw @a [{"text":"Current Count 2: "},{"score":{"name":".TotalCount","objective":"Count"}},{"text":"\n"}]

tag @e[distance=..5,type=item_display,tag=CouldBeBomb,tag=Selected] remove Selected
tag @e[distance=..5,type=item_display,tag=CouldBeBomb,tag=FirstSelect] remove FirstSelect

scoreboard players set Success Count 0
execute as @e[distance=..1,type=item_display,tag=CouldBeBomb,tag=!CheckedBox,scores={Count=1..}] run function minesweeper:solver/solver3_check_another_box
#.Group Count contains group to check next, in the @e[tag=Selected] (there's only one Selected)
execute if score Debug testt matches 1 run tellraw @a {"text": "new box next"}
execute if score Success Count matches 1 store result score UnknownBombSecond UnknownBomb store result score @s UnknownBomb if entity @e[type=item_display,tag=Bomb,tag=!Flag,distance=..1]
execute if score Success Count matches 1 store result score @s BoxNear if entity @e[type=item_display,tag=Box,tag=!Hit,distance=..1,tag=!Flag]
execute if score Success Count matches 1 run function minesweeper:solver/solver3_3