advancement revoke @s only minesweeper:right_click
execute as @e[distance=..10,type=interaction,tag=BoxHitBox] if data entity @s interaction run function minesweeper:box_hit/flag_set
