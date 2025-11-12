summon snowball ~0.01 ~0.5 ~0.01 {Item:{id:"minecraft:player_head",Count:1b,tag:{SkullOwner:{Id:[I;660239614,-471577857,-2036176669,-73981737],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYjM3MWU0ZTFjZjZhMWEzNmZkYWUyNzEzN2ZkOWI4NzQ4ZTYxNjkyOTk5MjVmOWFmMmJlMzAxZTU0Mjk4YzczIn19fQ=="}]}}}}}
tag @s add Hit
execute if score Theme_frnow testt matches 2 run data modify entity @s Rotation set value [90f,90f]
execute if score Theme_frnow testt matches 0 run data modify entity @s item set value {id:"minecraft:player_head",Count:1b,tag:{SkullOwner:{Id:[I;445530079,-342143821,-1470764385,-69344009],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzVkMDk2ZjhjNjhlZWMyYTcwMWQxZDVkMmQzMDdjMjdmOGRjYmU4Mzc5ZDAwNTI4YmZiMjg2NGM2NjRjMSJ9fX0="}]}}}}
execute if score Theme_frnow testt matches 1 run data modify entity @s item set value {id:"minecraft:player_head",Count:1b,tag:{SkullOwner:{Id:[I;-786483975,557270912,-1378314098,262222383],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMzM2NzdiNGY2OGViOGEyODk4Njg3YjFmOTBlYWZiYWE0Zjk1NmM2MWU5NGU2YTIzODZiNjJlOGQ5OWJmZDAyMyJ9fX0="}]}}}}
execute if score Theme_frnow testt matches 1 run data modify entity @s transformation.scale set value [1.18f,1.18f,1.18f]
execute if score Theme_frnow testt matches 2 run data modify entity @s item set value {id:"minecraft:creeper_head",Count:1b,tag:{}}
data modify entity @s transformation.scale set value [1.25f,1.25f,1.25f]
particle explosion ~ ~ ~
tag @s add Hitted