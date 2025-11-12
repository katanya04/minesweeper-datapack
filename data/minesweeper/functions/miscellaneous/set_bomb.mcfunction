execute if entity @s[tag=!Bomb] run tag @s add temp
execute if entity @s[tag=Bomb] run data modify entity @s item.tag set value {SkullOwner:{Id:[I;1129703160,-102480703,-1986299039,868985166],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYzdmMWVhMjZlYTVlNjg1YjJmMmY4NzY0OTAxYmU5MTRmZTM1NTU5Y2IxZWNiMWVmMzRiN2U0NmFiYzhlZTU0MCJ9fX0="}]}}}
tag @s remove Bomb
tag @s add NotBomb
execute if entity @s[tag=temp] run tag @s add Bomb
execute if entity @s[tag=temp] run tag @s remove NotBomb
tag @s remove temp
execute as @e[type=item_display,tag=Box,distance=..3] at @s store result score @s BombNear if entity @e[tag=Bomb,distance=..1]
execute if entity @s[tag=Bomb] run tellraw @a {"text": "bomb"}
execute if entity @s[tag=!Bomb] run tellraw @a {"text": "Notbomb"}