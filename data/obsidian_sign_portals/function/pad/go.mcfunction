# Macro arguments: the destination's entry, $(id), $(dim), $(x), $(y), $(z), $(yaw).
playsound minecraft:entity.enderman.teleport master @a ~ ~ ~ 1 1
particle minecraft:portal ~ ~1 ~ 0.5 1 0.5 0.05 30

# Stand on top of the destination, facing the way its sign faces
$execute in $(dim) run tp @s $(x) $(y) $(z) $(yaw) 0

# Arriving in the destination sign isn't stepping into it, so the destination check skips this player until they leave it
tag @s add on_destination

execute at @s run playsound minecraft:entity.enderman.teleport master @a ~ ~ ~ 1 1
execute at @s run particle minecraft:portal ~ ~1 ~ 0.5 1 0.5 0.05 30
