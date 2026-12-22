# Runs at the sign on an empty lodestone (no command storage entry for its position).

# A sign with an existing ID. This must come before new_id, which gives the sign an ID.
execute if data storage obsidian_sign_portals:tmp sign.id run function obsidian_sign_portals:lodestone/existing_id with storage obsidian_sign_portals:tmp sign

# An empty sign (no existing ID) gets a new one
execute unless data storage obsidian_sign_portals:tmp sign.id run function obsidian_sign_portals:lodestone/new_id
