data modify storage block_portals:tp x set string block ~ ~ ~ front_text.messages[1] 1 -1
data modify storage block_portals:tp y set string block ~ ~ ~ front_text.messages[2] 1 -1
data modify storage block_portals:tp z set string block ~ ~ ~ front_text.messages[3] 1 -1
scoreboard players set @s bp.cooldown 60

execute if data storage block_portals:tp {x:""} run tellraw @s [{"text":"[Block Portals] Sign line 2 (X) is empty.","color":"red"}]
execute if data storage block_portals:tp {y:""} run tellraw @s [{"text":"[Block Portals] Sign line 3 (Y) is empty.","color":"red"}]
execute if data storage block_portals:tp {z:""} run tellraw @s [{"text":"[Block Portals] Sign line 4 (Z) is empty.","color":"red"}]
execute if data storage block_portals:tp {x:""} run return 0
execute if data storage block_portals:tp {y:""} run return 0
execute if data storage block_portals:tp {z:""} run return 0

playsound minecraft:entity.enderman.teleport master @a ~ ~ ~ 1 1
particle minecraft:portal ~ ~1 ~ 0.5 1 0.5 0.05 30

function block_portals:do_tp with storage block_portals:tp
