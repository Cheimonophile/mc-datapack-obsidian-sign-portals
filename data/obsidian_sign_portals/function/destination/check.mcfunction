# Macro arguments: $(dim), $(x), $(y), $(z) of the sign on the destination.

# A full destination (has a command storage entry for its position), with that entry as macro arguments
$execute if data storage obsidian_sign_portals:data lodestones[{dim:"$(dim)",x:$(x),y:$(y),z:$(z)}] run function obsidian_sign_portals:destination/full with storage obsidian_sign_portals:data lodestones[{dim:"$(dim)",x:$(x),y:$(y),z:$(z)}]

# An empty destination (no command storage entry for its position)
$execute unless data storage obsidian_sign_portals:data lodestones[{dim:"$(dim)",x:$(x),y:$(y),z:$(z)}] run function obsidian_sign_portals:destination/empty
