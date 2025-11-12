advancement revoke @s only minesweeper:left_click
schedule clear minesweeper:head/boxhitbox_unhit
schedule function minesweeper:head/boxhitbox_unhit 10t

scoreboard players set HittedBox testt 1
execute as @e[type=item_display,tag=Head] at @s run function minesweeper:head/head
execute as @e[distance=..10,type=interaction,tag=BoxHitBox] if data entity @s attack at @s run function minesweeper:box_hit/hit_set