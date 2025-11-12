tag @s[tag=Bomb] remove Bomb
tag @s[tag=NotBomb] remove NotBomb
tag @s[tag=Flag] remove Flag
tag @s[tag=Box,tag=!FirstHit] remove Hit
tag @s[tag=Box] remove Hitted
tag @s[tag=Checked] remove Checked
tag @s[tag=TagsSet] remove TagsSet
tag @s[tag=CouldBeBomb] remove CouldBeBomb
tag @s[tag=CouldBeBombCenter] remove CouldBeBombCenter
scoreboard players reset @s BombNear
scoreboard players reset @s BoxNear
scoreboard players reset @s UnknownBomb
tag @e[tag=Start] remove NotPossibleMap
scoreboard players reset @s Count
team leave @s