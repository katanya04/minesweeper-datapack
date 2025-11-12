function minesweeper:solver/get_group
function minesweeper:solver/power
#.Group Count now contains current group to check
#.Result Count now contains 2^group
execute if score Debug testt matches 1 run tellraw @a [{"text":"Group to delete: "},{"score":{"name":".Group","objective":"Count"}}]
execute if score Debug testt matches 1 run tellraw @a [{"text":"2^group: "},{"score":{"name":".Result","objective":"Count"}}]
execute if score Debug testt matches 1 run tellraw @a [{"text":"Count: "},{"score":{"name":"@s","objective":"Count"}},{"text":"\n"}]
scoreboard players remove .Count Count 1
execute if score .tempGroup Count >= .Group Count run scoreboard players remove .tempGroup Count 1
execute as @e[type=item_display,tag=Box,tag=CouldBeBombCenter] if score @s Bombs = .Group Count run function minesweeper:solver/safe_remove_tags_2_2
execute as @e[type=item_display,tag=Box,tag=CouldBeBombCenter] if score @s Bombs > .Group Count run scoreboard players remove @s Bombs 1

execute as @e[type=item_display,tag=Box,tag=CouldBeBomb] if score @s Count >= .Result Count run function minesweeper:solver/safe_remove_tags_2
execute if score Debug testt matches 1 run tellraw @a [{"text":"Count2: "},{"score":{"name":"@s","objective":"Count"}},{"text":"\n"}]

execute if score @s Count matches 1.. run function minesweeper:solver/safe_remove_tags