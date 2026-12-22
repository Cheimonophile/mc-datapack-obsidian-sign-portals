# Macro argument: $(id) of the sign on the pad.

# Its destination was broken
$execute unless data storage obsidian_sign_portals:data lodestones[{id:$(id)}] run return run tellraw @s {"text":"[Obsidian Sign Portals] Destination no longer exists.","color":"red"}

$function obsidian_sign_portals:pad/go with storage obsidian_sign_portals:data lodestones[{id:$(id)}]
