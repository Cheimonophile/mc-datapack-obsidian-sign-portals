execute as @a[tag=!on_lodestone,gamemode=!spectator] at @s if block ~ ~-1 ~ #obsidian_sign_portals:lodestone_base if block ~ ~ ~ #minecraft:standing_signs run function obsidian_sign_portals:lodestone/enter
execute as @a[tag=on_lodestone] at @s unless block ~ ~ ~ #minecraft:standing_signs run tag @s remove on_lodestone

execute as @a[tag=!on_pad,gamemode=!spectator] at @s if block ~ ~-1 ~ #obsidian_sign_portals:portal_base if block ~ ~ ~ #minecraft:standing_signs run function obsidian_sign_portals:pad/enter
execute as @a[tag=on_pad] at @s unless block ~ ~ ~ #minecraft:standing_signs run tag @s remove on_pad
