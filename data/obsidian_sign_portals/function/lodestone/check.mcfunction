# Macro arguments: $(dim), $(x), $(y), $(z) of the sign on the lodestone.

# Only an empty lodestone (no command storage entry for its position) is handled
$execute if data storage obsidian_sign_portals:data lodestones[{dim:"$(dim)",x:$(x),y:$(y),z:$(z)}] run return 0

# An empty sign (no existing ID) gets a new one
execute unless data block ~ ~ ~ components."minecraft:custom_data".portal_id run function obsidian_sign_portals:lodestone/new_id
