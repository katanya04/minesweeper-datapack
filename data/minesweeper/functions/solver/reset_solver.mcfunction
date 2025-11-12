scoreboard players set FirstHit Timer 0
tag @e[tag=Bomb] remove Bomb
tag @e[tag=NotBomb] remove NotBomb
tag @e[tag=Flag] remove Flag
tag @e[tag=Box,tag=!FirstHit] remove Hit
tag @e[tag=Box] remove Hitted
tag @e[tag=Checked] remove Checked
tag @e[tag=SpecialFlag] remove SpecialFlag
tag @e[tag=TagsSet] remove TagsSet
scoreboard players reset @e[tag=Box] BombNear
scoreboard players reset @e[tag=Box] SpecialFlag
scoreboard players reset @e[tag=Box] BoxNear
scoreboard players reset @e[tag=Box] BombTemp
scoreboard players reset @e[tag=Box] CouldBeBombNear
scoreboard players reset @e[tag=Box] UnknownBomb
tag @e[tag=Start] remove NotPossibleMap
