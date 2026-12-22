# Runs at the sign on a full lodestone (has a command storage entry for its position).
# Macro arguments: that entry's $(id), $(dim), $(x), $(y), $(z), $(yaw).

# An empty sign gains the lodestone's ID
$execute unless data storage obsidian_sign_portals:tmp sign.id run data modify block ~ ~ ~ components."minecraft:custom_data".portal_id set value $(id)
$execute unless data storage obsidian_sign_portals:tmp sign.id run tellraw @s [{"text":"[Obsidian Sign Portals] Sign given portal ID ","color":"gray"},{"text":"$(id)","color":"aqua"}]

# A sign with a different ID can't recalibrate a full lodestone
$execute if data storage obsidian_sign_portals:tmp sign.id unless data storage obsidian_sign_portals:tmp sign{id:$(id)} run tellraw @s [{"text":"[Obsidian Sign Portals] Can't recalibrate this lodestone: it's already portal ID $(id), and this sign is portal ID ","color":"red"},{"storage":"obsidian_sign_portals:tmp","nbt":"sign.id","color":"red"}]

# A sign with the same ID needs no message
