execute if entity @s[tag=Button1] run summon minecraft:interaction ~ ~-0.25 ~ {width:0.5f,height:0.5f,Tags:["Button1_Hitbox","Button_Hitbox","MinesweeperUI","MinesweeperUILeft"]}
execute if entity @s[tag=Button2] run summon minecraft:interaction ~ ~-0.25 ~ {width:0.5f,height:0.5f,Tags:["Button2_Hitbox","Button_Hitbox","MinesweeperUI","MinesweeperUILeft"]}
execute if entity @s[tag=Button3] run summon minecraft:interaction ~ ~-0.25 ~ {width:0.5f,height:0.5f,Tags:["Button3_Hitbox","Button_Hitbox","MinesweeperUI","MinesweeperUILeft"]}
execute if entity @s[tag=Button6] run summon minecraft:interaction ~ ~ ~ {width:0.7f,height:0.15f,Tags:["Button6_Hitbox","Button_Hitbox","MinesweeperUI","MinesweeperUIRight"]}
execute if entity @s[tag=Button5] run summon minecraft:interaction ~ ~ ~ {width:0.7f,height:0.15f,Tags:["Button5_Hitbox","Button_Hitbox","MinesweeperUI","MinesweeperUIRight"]}
execute if entity @s[tag=Button4] run summon minecraft:interaction ~ ~ ~ {width:0.7f,height:0.15f,Tags:["Button4_Hitbox","Button_Hitbox","MinesweeperUI","MinesweeperUIRight"]}
execute if entity @s[tag=Head] run summon minecraft:interaction ~ ~-0.25 ~ {width:0.5f,height:0.5f,Tags:["Head_Hitbox","Button_Hitbox","MinesweeperUI"]}
execute if entity @s[tag=Head] run tag @s remove MinesweeperUI