execute if entity @s[tag=Button_Hitbox] run data modify entity @s Age set value -2500
execute if entity @s[tag=Button_Hitbox] run effect give @s invisibility 10000 1 true
execute if entity @s[type=zombie] run effect give @s invisibility 10000 1 true
effect give @s instant_health 100 1 true