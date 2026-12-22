# Macro arguments: one destination entry, $(id), $(dim), $(x), $(y), $(z), $(yaw).

# If its chunk is loaded and the block under the sign is no longer a #obsidian_sign_portals:destination_base block, remove its ID
$execute in $(dim) positioned $(x) $(y) $(z) if loaded ~ ~ ~ unless block ~ ~-1 ~ #obsidian_sign_portals:destination_base run data remove storage obsidian_sign_portals:data lodestones[{id:$(id)}]

# Move on to the next entry
data remove storage obsidian_sign_portals:tmp queue[0]
execute if data storage obsidian_sign_portals:tmp queue[0] run function obsidian_sign_portals:destination/loop_entry with storage obsidian_sign_portals:tmp queue[0]
