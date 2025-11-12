scoreboard players operation .TempResult Count = .Result Count

execute if score Debug testt matches 1 run tellraw @a [{"text":"CurCountBefore: "},{"score":{"name":".CurrentCount","objective":"Count"}}]

scoreboard players operation .TempCurCount Count = @s Count
function minesweeper:solver/power_with_temp_group
scoreboard players operation .TempCurCount Count /= .Result Count
scoreboard players operation .Current.Count Count = .TempCurCount Count

execute if score Debug testt matches 1 run tellraw @a [{"text":"CurCountAfter: "},{"score":{"name":".CurrentCount","objective":"Count"}}]

scoreboard players operation .Result Count = .TempResult Count