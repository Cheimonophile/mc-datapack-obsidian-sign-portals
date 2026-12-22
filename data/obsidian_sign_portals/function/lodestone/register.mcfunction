# Points tmp sign.id at the sign's location, dimension, and direction
function obsidian_sign_portals:lodestone/sign_yaw
data modify storage obsidian_sign_portals:data lodestones append from storage obsidian_sign_portals:tmp sign

tellraw @s [{"text":"[Obsidian Sign Portals] Lodestone registered as portal ID ","color":"gray"},{"storage":"obsidian_sign_portals:tmp","nbt":"sign.id","color":"aqua"}]
