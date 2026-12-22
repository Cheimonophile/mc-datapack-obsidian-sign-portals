# Macro arguments: $(id) of the sign, plus $(dim), $(x), $(y), $(z) of the sign on the lodestone.

# The ID already points at another lodestone that still exists
$execute if data storage obsidian_sign_portals:data lodestones[{id:$(id)}] run return run tellraw @s {"text":"[Obsidian Sign Portals] Can't register this lodestone as portal ID $(id): another lodestone already has that ID. Break the old lodestone first.","color":"red"}

# Otherwise the ID moves to this lodestone
function obsidian_sign_portals:lodestone/register
