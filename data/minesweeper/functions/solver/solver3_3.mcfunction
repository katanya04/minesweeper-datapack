scoreboard players reset .Current.Count Count
function minesweeper:solver/solver3_2
execute unless score .Current.Count Count matches 2.. run function minesweeper:solver/solver3_2_redo_new_box