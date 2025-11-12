execute if score Debug testt matches 1 if entity @e[distance=..1,type=item_display,tag=CouldBeBomb,tag=Selected] run tellraw @a [{"text":"Group 3: "},{"score":{"name":".Group","objective":"Count"}},{"text":"\n"}]
execute unless entity @e[distance=..1,type=item_display,tag=CouldBeBomb,tag=Selected] as @e[distance=..1,type=item_display,tag=CouldBeBomb,limit=1,tag=!Selected,sort=random,scores={Count=1..}] run tag @s add Selected
execute as @e[distance=..1,type=item_display,tag=Selected] run tag @s add FirstSelect
execute as @e[distance=..1,type=item_display,tag=Selected] run tag @s add CheckedBox
execute if score Debug testt matches 1 run tellraw @a {"text": "First selected:"}
execute if score Debug testt matches 1 as @e[distance=..5,type=item_display,tag=Selected,tag=FirstSelect] at @s run function minesweeper:solver/debug_print_groups

execute unless score .Current.Count Count matches 0.. as @e[distance=..1,type=item_display,tag=CouldBeBomb,tag=Selected,limit=1] run function minesweeper:solver/get_group
execute if score .Current.Count Count matches 0.. as @e[distance=..1,type=item_display,tag=FirstSelect,limit=1] run function minesweeper:solver/get_group_b
scoreboard players operation .Current.Count Count = .Temp Count
#.Group Count now contains current group to check
#.Current.Count Count now contains 101100 --> 1011
execute if score Debug testt matches 1 run tellraw @a [{"text":"Current Count: "},{"score":{"name":".CurrentCount","objective":"Count"}},{"text":"\n"}]
execute if score Debug testt matches 1 run tellraw @a [{"text":"Current group: "},{"score":{"name":".Group","objective":"Count"}},{"text":"\n"}]

scoreboard players set .Flag Count 1
function minesweeper:solver/power
execute as @e[distance=..5,type=item_display,tag=CouldBeBomb,tag=!Selected] if score @s Count >= .Result Count run function minesweeper:solver/find_group
#Now, the tag selected contains all boxes that are joined together.
execute if score Debug testt matches 1 as @e[distance=..5,type=item_display,tag=Selected,tag=FirstSelect] at @s run function minesweeper:solver/debug_print_groups
execute if score Debug testt matches 1 as @e[distance=..5,type=item_display,tag=Selected,tag=!FirstSelect] at @s run function minesweeper:solver/debug_print_groups

execute store result score NotTouching Bombs store result score Touching Bombs if entity @e[distance=..1,type=item_display,tag=CouldBeBomb,tag=Selected]
execute store result score Total Bombs if entity @e[distance=..5,type=item_display,tag=CouldBeBomb,tag=Selected]
scoreboard players operation NotTouching Bombs -= Total Bombs
execute as @e[distance=..5,type=item_display,tag=CouldBeBombCenter] if score @s Bombs = .Group Count at @s store result score TouchingMin Bombs store result score BombsInCenter Bombs if entity @e[type=item_display,tag=Bomb,tag=!Flag,distance=..1]
scoreboard players operation TouchingMin Bombs += NotTouching Bombs
execute if score TouchingMin Bombs matches ..-1 run scoreboard players set TouchingMin Bombs 0
#UnkBomb, BoxNear, Touching (Selected distance <= 1), Total (Selected), NotTouching (Selected-SelectedTouching... reverse order), BombsInCenter (UnkBomb of the box that created these joined boxes)

execute if score Debug testt matches 1 run tellraw @a [{"text":"Nº of boxes: "},{"score":{"name":"Total","objective":"Bombs"}}]
execute if score Debug testt matches 1 run tellraw @a [{"text":"UnkB: "},{"score":{"name":"@s","objective":"UnknownBomb"}}]
execute if score Debug testt matches 1 run tellraw @a [{"text":"UnkB2: "},{"score":{"name":"UnknownBombSecond","objective":"UnknownBomb"}},{"text":"\n"}]

execute if score Debug testt matches 1 run tellraw @a [{"text":"BombsInCenter: "},{"score":{"name":"BombsInCenter","objective":"Bombs"}}]
execute if score Debug testt matches 1 run tellraw @a [{"text":"TouchMin: "},{"score":{"name":"TouchingMin","objective":"Bombs"}},{"text":"\n"}]

scoreboard players operation @s UnknownBomb -= BombsInCenter Bombs
execute unless score Touching Bombs = Total Bombs run scoreboard players operation UnknownBombSecond UnknownBomb -= TouchingMin Bombs
scoreboard players operation @s BoxNear -= Touching Bombs

execute if score Debug testt matches 1 run tellraw @a [{"text":"UnkB: "},{"score":{"name":"@s","objective":"UnknownBomb"}}]
execute if score Debug testt matches 1 run tellraw @a [{"text":"UnkB2: "},{"score":{"name":"UnknownBombSecond","objective":"UnknownBomb"}}]
execute if score Debug testt matches 1 run tellraw @a [{"text":"Nº of boxes: "},{"score":{"name":"@s","objective":"BoxNear"}},{"text":"\n"}]

scoreboard players operation .tempGroup Count = .Group Count

execute if score Touching Bombs = Total Bombs run function minesweeper:solver/solver2
execute unless score Touching Bombs = Total Bombs run function minesweeper:solver/solver3_2_2

tag @e[distance=..5,type=item_display,tag=Selected,tag=!FirstSelect] remove Selected

scoreboard players operation .Group Count = .tempGroup Count

#Redo with new group
execute if score Debug testt matches 1 run tellraw @a [{"text":"Current Count 2: "},{"score":{"name":".CurrentCount","objective":"Count"}},{"text":"\n"}]
execute if score Debug testt matches 1 run tellraw @a [{"text":"Group 2: "},{"score":{"name":".Group","objective":"Count"}},{"text":"\n"}]

execute if score .Current.Count Count matches 2.. run function minesweeper:solver/solver3_2_redo_same_box