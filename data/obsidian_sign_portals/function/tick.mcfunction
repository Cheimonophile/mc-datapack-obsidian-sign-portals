execute as @a[scores={osp.cooldown=1..}] run scoreboard players remove @s osp.cooldown 1
execute as @a at @s unless score @s osp.cooldown matches 1.. if block ~ ~-1 ~ minecraft:obsidian if block ~ ~ ~ #minecraft:standing_signs run function obsidian_sign_portals:teleport
