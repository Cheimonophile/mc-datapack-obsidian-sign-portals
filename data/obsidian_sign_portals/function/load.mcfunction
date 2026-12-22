scoreboard objectives add osp.tmp dummy
schedule function obsidian_sign_portals:destination/loop 10t replace
tellraw @a {"text":"[Obsidian Sign Portals] loaded","color":"gray"}
