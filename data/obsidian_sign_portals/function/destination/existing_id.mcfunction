# Macro arguments: $(id) of the sign, plus $(dim), $(x), $(y), $(z) of the sign on the destination.

# The ID already points at another destination that still exists
$execute if data storage obsidian_sign_portals:data lodestones[{id:$(id)}] run return run tellraw @s {"text":"[Obsidian Sign Portals] Can't register this destination as portal ID $(id): another destination already has that ID. Break the old one first.","color":"red"}

# Otherwise the ID moves to this destination
function obsidian_sign_portals:destination/register
