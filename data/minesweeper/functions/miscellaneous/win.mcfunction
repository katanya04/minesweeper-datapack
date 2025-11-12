scoreboard players set Game testt 0
scoreboard players set GameandSolving testt 0
scoreboard players set Win testt 1
tellraw @p [{"text":"[Minesweeper.exe]","bold":true},{"text":" You Win!","color":"green","clickEvent":{"action":"run_command","value":"/function minesweeper:miscellaneous/secret_prize"}},{"text":"\nTime used: ","bold":false},{"score":{"name":".Minutes","objective":"Timer"}},{"text":":"},{"score":{"name":".Seconds_2","objective":"Timer"}},{"score":{"name":"Temp3","objective":"Timer"}},{"text":" -- ","bold":false},{"text":"Difficulty: ","bold":false},{"score":{"name":".Difficulty","objective":"Difficulty"}}]
execute as @e[type=item_display,tag=Head] at @s run summon firework_rocket ~ ~ ~ {FireworksItem:{id:firework_rocket,Count:1,tag:{Fireworks:{Explosions:[{Type:2,Colors:[I;16711680]},{Type:2,Colors:[I;16252672]},{Type:2,Colors:[I;65297]},{Type:2,Colors:[I;255]}]}}}}
execute as @e[distance=..15,type=interaction,tag=BoxHitBox] run kill @s
execute as @e[type=item_display,tag=Bomb,tag=!Flag] run function minesweeper:raycast/hit1