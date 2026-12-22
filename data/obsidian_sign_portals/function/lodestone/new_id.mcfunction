# Take the next ID from the counter in storage (the first ID is 1)
execute store result score #id osp.tmp run data get storage obsidian_sign_portals:data last_id
scoreboard players add #id osp.tmp 1
execute store result storage obsidian_sign_portals:data last_id int 1 run scoreboard players get #id osp.tmp

# Write it onto the sign
data modify block ~ ~ ~ components."minecraft:custom_data".portal_id set from storage obsidian_sign_portals:data last_id

# Point the ID at the sign's location, dimension, and direction
data modify storage obsidian_sign_portals:tmp sign.id set from storage obsidian_sign_portals:data last_id
function obsidian_sign_portals:lodestone/sign_yaw
data modify storage obsidian_sign_portals:data lodestones append from storage obsidian_sign_portals:tmp sign

tellraw @s [{"text":"[Obsidian Sign Portals] Lodestone registered as portal ID ","color":"gray"},{"score":{"name":"#id","objective":"osp.tmp"},"color":"aqua"}]
