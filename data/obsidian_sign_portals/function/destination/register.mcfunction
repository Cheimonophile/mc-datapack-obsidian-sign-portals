# Points tmp sign.id at the sign's location, dimension, and direction.
# Registered destinations live in the storage list "lodestones"; saved worlds hold them under that name.
function obsidian_sign_portals:destination/sign_yaw
data modify storage obsidian_sign_portals:data lodestones append from storage obsidian_sign_portals:tmp sign

tellraw @s [{"text":"[Obsidian Sign Portals] Destination registered as portal ID ","color":"gray"},{"storage":"obsidian_sign_portals:tmp","nbt":"sign.id","color":"aqua"}]
