$tellraw @s [{"text":"[Obsidian Sign Portals] Teleporting to ","color":"gray"},{"text":"$(x) $(y) $(z)","color":"aqua"}]
$tp @s $(x) $(y) $(z)
playsound minecraft:entity.enderman.teleport master @a ~ ~ ~ 1 1
particle minecraft:portal ~ ~1 ~ 0.5 1 0.5 0.05 30
