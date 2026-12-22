execute as @a[scores={osp.cooldown=1..}] run scoreboard players remove @s osp.cooldown 1
execute as @a[gamemode=!spectator] at @s unless score @s osp.cooldown matches 1.. if block ~ ~-1 ~ minecraft:obsidian if block ~ ~ ~ #minecraft:standing_signs run function obsidian_sign_portals:teleport

execute as @a[tag=!on_lodestone,gamemode=!spectator] at @s if block ~ ~-1 ~ minecraft:lodestone if block ~ ~ ~ #minecraft:standing_signs run function obsidian_sign_portals:lodestone/enter
execute as @a[tag=on_lodestone] at @s unless block ~ ~ ~ #minecraft:standing_signs run tag @s remove on_lodestone

execute as @a[tag=!on_pad,gamemode=!spectator] at @s if block ~ ~-1 ~ minecraft:crying_obsidian if block ~ ~ ~ #minecraft:standing_signs run function obsidian_sign_portals:pad/enter
execute as @a[tag=on_pad] at @s unless block ~ ~ ~ #minecraft:standing_signs run tag @s remove on_pad
