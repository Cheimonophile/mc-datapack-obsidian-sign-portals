# Every 10 ticks, remove registered destinations that have been broken.
# Works through a copy of the list, so entries can be removed from the real one during the pass.
data modify storage obsidian_sign_portals:tmp queue set from storage obsidian_sign_portals:data lodestones
execute if data storage obsidian_sign_portals:tmp queue[0] run function obsidian_sign_portals:destination/loop_entry with storage obsidian_sign_portals:tmp queue[0]

schedule function obsidian_sign_portals:destination/loop 10t replace
