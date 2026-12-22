# Runs as and at a player whose feet just entered a sign on top of a #obsidian_sign_portals:portal_base block (obsidian or crying obsidian).
tag @s add on_pad

# The sign's ID; a sign without one does nothing
data remove storage obsidian_sign_portals:tmp pad
data modify storage obsidian_sign_portals:tmp pad.id set from block ~ ~ ~ components."minecraft:custom_data".portal_id
execute if data storage obsidian_sign_portals:tmp pad.id run function obsidian_sign_portals:pad/teleport with storage obsidian_sign_portals:tmp pad
