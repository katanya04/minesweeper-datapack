data modify storage minesweeper:debug GroupsInDecimal set value []

scoreboard players set .GroupPrint Count 0

execute store result score .TempPrint2 Count run scoreboard players operation .TempPrint Count = @s Count

scoreboard players operation .TempPrint2 Count %= .2 Count
execute if score .TempPrint2 Count matches 1 store result storage minesweeper:debug TempGroupsInDecimal int 1 run scoreboard players get .GroupPrint Count
execute if score .TempPrint2 Count matches 1 run data modify storage minesweeper:debug GroupsInDecimal append from storage minesweeper:debug TempGroupsInDecimal
execute unless score .TempPrint Count matches 0 run function minesweeper:solver/debug_get_groups

kill @e[distance=..0.5,type=text_display,tag=AAA,limit=1,sort=nearest]
execute as @s at @s positioned ~ ~0.5 ~ unless entity @e[type=text_display,tag=AAA,distance=..0.1] summon text_display run data merge entity @s {billboard:"vertical",Tags:["AAA"],Rotation:[90f,90f],text:'{"nbt":"GroupsInDecimal","storage":"minesweeper:debug","interpret":false}',transformation:{scale:[0.5f,0.5f,0.5f]}}
tellraw @a {"nbt":"GroupsInDecimal","storage":"minesweeper:debug"}