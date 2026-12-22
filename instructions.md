Base structure and IDs
- [x] Player steps on an empty lodestone (no command storage entry for its position) with a sign on top
  - [x] If the sign is empty (no existing id)
      - [x] Sign gets gets new NBT data ID
      - [x] Command Storage points that ID at the location, dimension, and direction, of the sign on the lodestone
  - [x] If the sign is not empty (has an existing id)
    - [x] if command storage already has coords for that ID
      - [x] Error message that you can't recalibrate a lodestone to an existing ID if the old lodestone still exists
    - [x] else
      - [x] Command storage ID is updated to the new location, dimension, and direction of the sign on the lodestone
- [x] Player steps on a full lodestone (has a command storage entry for its position) with a sign on top
  - [x] If the sign is empty
    - [x] The sign gains the ID of the lodestone
  - [x] If the sign is not empty
    - [x] If the ID of the sign and the lodestone don't match
      - [x] Error message that you can't recalibrate a full lodestone
    - [x] if the ID of the sign and the lodestone match
      - [x] No message
- [x] Every 10 ticks, a loop over command storage checks each registered lodestone whose chunk is loaded
  - [x] If the block there is no longer a lodestone, its ID is removed from command storage

Sign Duplication
- [x] Place an empty sign on a registered lodestone and step into it. The sign gets the lodestone's ID
- [x] To remove the the ID from a sign, just craft it with a new crafting recipe.

Visibility
- [x] Always show the signs ID when you hover over the sign in inventory

Teleportation
- [x] When a player steps on a crying obsidian with a sign with the ID on top of it, the player teleports to the top of the loadstone that has the sign on it, facing the same direction as the sign.
  - [x] If the sign's ID isn't in command storage (its lodestone was broken), show a "Destination no longer exists" message instead



Technical Notes
- [x] Sign IDs will be preserved with dropped loot tables.
- [x] Command storage keeps one `lodestones` list. Each entry holds an ID and its sign's location, dimension, and direction: `{id, dim, x, y, z, yaw}`
  - [x] Search it by ID when teleporting
  - [x] Search it by position to tell whether a lodestone is registered, and which ID it has
- [x] The lodestone and crying obsidian checks run every tick, but only act when a player's feet first enter the sign. Otherwise a sign with a removed ID would repeat its message 20 times a second.
  - [x] When a check fires, tag the player (`on_lodestone` or `on_pad`). Skip tagged players, and remove the tag once their feet leave the sign. Stepping back into the sign fires the check again.
    ```mcfunction
    # tick: act only when a player isn't already marked as on a pad
    execute as @a[tag=!on_pad] at @s if block ~ ~-1 ~ minecraft:crying_obsidian if block ~ ~ ~ #minecraft:standing_signs run function ns:pad/enter
    # clear the mark once their feet leave the sign
    execute as @a[tag=on_pad] at @s unless block ~ ~ ~ #minecraft:standing_signs run tag @s remove on_pad
    ```

Other Notes
- We're not protecting the block above where the player teleports.  If they spawn in a block and die, then they spawn in a block and die