# Macro arguments: $(dim), $(x), $(y), $(z) of the sign on the lodestone.

# Only an empty lodestone (no command storage entry for its position) is handled
$execute if data storage obsidian_sign_portals:data lodestones[{dim:"$(dim)",x:$(x),y:$(y),z:$(z)}] run return 0

# Copy the sign's ID, if it has one
data modify storage obsidian_sign_portals:tmp sign.id set from block ~ ~ ~ components."minecraft:custom_data".portal_id

# A sign with an existing ID. This must come before new_id, which gives the sign an ID.
execute if data storage obsidian_sign_portals:tmp sign.id run function obsidian_sign_portals:lodestone/existing_id with storage obsidian_sign_portals:tmp sign

# An empty sign (no existing ID) gets a new one
execute unless data storage obsidian_sign_portals:tmp sign.id run function obsidian_sign_portals:lodestone/new_id
