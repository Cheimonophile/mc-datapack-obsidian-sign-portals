execute as @a[tag=!on_destination,gamemode=!spectator] at @s if block ~ ~-1 ~ #obsidian_sign_portals:destination_base if block ~ ~ ~ #minecraft:standing_signs run function obsidian_sign_portals:destination/enter
execute as @a[tag=on_destination] at @s unless block ~ ~ ~ #minecraft:standing_signs run tag @s remove on_destination

execute as @a[tag=!on_pad,gamemode=!spectator] at @s if block ~ ~-1 ~ #obsidian_sign_portals:portal_base if block ~ ~ ~ #minecraft:standing_signs run function obsidian_sign_portals:pad/enter
execute as @a[tag=on_pad] at @s unless block ~ ~ ~ #minecraft:standing_signs run tag @s remove on_pad
