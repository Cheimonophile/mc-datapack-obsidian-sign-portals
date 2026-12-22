# Sets tmp sign.yaw to the direction the sign at ~ ~ ~ faces, as a player yaw in degrees
# (0 = south, 90 = west, 180 = north, 270 = east). Signs have 16 rotations, 22.5 degrees apart.
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=0] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 0.0f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=1] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 22.5f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=2] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 45.0f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=3] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 67.5f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=4] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 90.0f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=5] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 112.5f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=6] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 135.0f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=7] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 157.5f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=8] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 180.0f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=9] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 202.5f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=10] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 225.0f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=11] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 247.5f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=12] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 270.0f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=13] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 292.5f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=14] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 315.0f
execute if block ~ ~ ~ #minecraft:standing_signs[rotation=15] run data modify storage obsidian_sign_portals:tmp sign.yaw set value 337.5f
