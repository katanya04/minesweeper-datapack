execute if score Game testt matches 1 run tag @s add Hit
execute if entity @s[tag=NotBomb,tag=!Hitted] if score Game testt matches 1 run function minesweeper:bombs_near/bombs_near
execute if score Solving testt matches 1 run tag @s add FirstHit

#Debug remove entity @e[type=item_display,tag=Bomb]
execute if entity @s[tag=FirstHit] unless entity @s[tag=TagsSet] unless entity @e[type=item_display,tag=Bomb] run function minesweeper:solver/set_tags
#execute if entity @s[tag=FirstHit] unless entity @s[tag=TagsSet] if score Debug testt matches 1 if entity @e[type=item_display,tag=Bomb] run function minesweeper:solver/debug_set_tags

execute if entity @s[tag=Bomb] if score Game testt matches 1 unless score Dead testt matches 1 run function minesweeper:bomb/first_bomb

execute if score Game testt matches 1 if entity @s[scores={BombNear=0}] as @e[distance=..1,type=item_display,tag=NotBomb,tag=!Hit,tag=!Hitted,tag=!Flag] at @s run function minesweeper:head/box_hit

execute if score Solving testt matches 1 if score Solve testt matches 1 if entity @s[tag=TagsSet] run function minesweeper:solver/prev
