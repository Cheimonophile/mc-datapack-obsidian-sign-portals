execute as @a[scores={bp.cooldown=1..}] run scoreboard players remove @s bp.cooldown 1
execute as @a at @s unless score @s bp.cooldown matches 1.. if block ~ ~-1 ~ minecraft:obsidian if block ~ ~ ~ #minecraft:standing_signs run function block_portals:teleport
