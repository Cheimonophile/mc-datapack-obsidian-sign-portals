scoreboard objectives add osp.cooldown dummy
scoreboard objectives add osp.tmp dummy
schedule function obsidian_sign_portals:lodestone/loop 10t replace
tellraw @a {"text":"[Obsidian Sign Portals] loaded","color":"gray"}
