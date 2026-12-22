# Runs as and at a player whose feet just entered a sign on top of a lodestone.
# The sign is at ~ ~ ~ and the lodestone at ~ ~-1 ~.
tag @s add on_lodestone

# The sign's dimension and block position identify the lodestone
data remove storage obsidian_sign_portals:tmp sign
data modify storage obsidian_sign_portals:tmp sign.dim set from entity @s Dimension
data modify storage obsidian_sign_portals:tmp sign.x set from block ~ ~ ~ x
data modify storage obsidian_sign_portals:tmp sign.y set from block ~ ~ ~ y
data modify storage obsidian_sign_portals:tmp sign.z set from block ~ ~ ~ z

function obsidian_sign_portals:lodestone/check with storage obsidian_sign_portals:tmp sign
